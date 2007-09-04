unit CreateDB;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2007  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

    This program is free software; you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation; either version 2 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111, USA.
}


{ $Id: CreateDB.pas,v 1.16 2007/08/24 19:37:05 ranametal Exp $ }


interface
uses
  Windows, SysUtils, Classes, ZConnection, ZSqlProcessor, ZDataset, ZDbcIntfs,
  Dialogs;

type
  TVCTables = (vctAlquiladas, vctAutoriza, vctClientes, vctConta, vctDeudas,
               vctFormatos, vctPeliculas, vctVistas, vctSettings);
  TVCTriggers = (vctOnUpdateClienteId, vctOnUpdatePeliculaId);

  TVClubSQLDataDefinitionScript = class(TObject)
  private
    FSQLScript: TStrings;
  public
    property FullScript: TStrings read FSQLScript;
    function GetCreateTriggerScript(const Trigger: TVCTriggers): string;
    function GetTriggerExecBodyScript(const Trigger: TVCTriggers): string;
    function GetCreateTableScript(const Table: TVCTables): string;
    constructor Create;
    destructor Destroy; override;
  end;

  TDBCreator = class(TObject)
  private
    FHostName, FUserName,
    FPassword, FDatabaseName: string;
    FSQLConnection: TZConnection;
    FTableList: TStrings;
    FCatalogList: TStrings;
    FDBEngineEmbeded: Boolean;
    FSQLDDScript: TVClubSQLDataDefinitionScript;
    function GetDatabaseExits: Boolean;
    procedure ExecuteSQLScriptError(Processor: TZSQLProcessor;
      StatementIndex: Integer; E: Exception;
       var ErrorHandleAction: TZErrorHandleAction);
  public
    property HostName: string read FHostName write FHostName;
    property UserName: string read FUserName write FUserName;
    property Password: string read FPassword write FPassword;
    property DatabaseName: string read FDatabaseName write FDatabaseName;
    property DatabaseExists: Boolean read GetDatabaseExits;

    procedure CreateDatabase;
    procedure DeleteDatabase;

    function TableExists(const Table: TVCTables): Boolean;
    procedure CreateTable(const VCTable: TVCTables);
    procedure CreateTables;
    procedure CreateTriggers;

    { Ejecuta una solo sentencia SQL }
    procedure ExecuteSQLQuery(const aSQL: string);
    { Ejecuta un conjunto de sentencias SQL }
    procedure ExecuteSQLScript(const aSQL: string);

    constructor Create(DBEngineEmbeded: Boolean; Properties: TStrings;
      const aDatabaseName: string = '';  const aHostName: string = '';
        const aUserName: string = '';  const aPassword: string = '');
    destructor Destroy; override;
  end;


const
  sZeosDriverMySQLEmbded = 'mysqld-5';
  sZeosDriverMySQL = 'mysql-5';
  sCreateDBBegin = '-- CREATEDB BEGIN';
  sCreateDBEnd = '-- CREATEDB END';
  sCreateTableBegin = '-- TABLE %s BEGIN';
  sCreateTableEnd = '-- TABLE END';

  sCreateTriggerBegin = '-- TRIGGER %d BEGIN';
  sCreateTriggerEnd = '-- TRIGGER END';

const
  sSQLCreateDataBase = 'CREATE DATABASE IF NOT EXISTS %s;';
  sSQLBeginTransaction = 'BEGIN;';
  sSQLEndTransaction = 'COMMIT;';


  VClubTableNames: array[TVCTables] of string = ('Alquiladas', 'Autoriza',
    'Clientes', 'Conta', 'Deudas', 'Formatos', 'Peliculas', 'Vistas', 'Settings');


implementation

uses ZAbstractRODataset, ExceptionHandler, HMRegistry, UOpciones;

{ TVClubSQLDataDefinitionScript }

function TVClubSQLDataDefinitionScript.GetCreateTriggerScript(const Trigger: TVCTriggers): string;
var
  C, I: Integer;
begin
  Result := '';
  I := FSQLScript.IndexOf(Format(sCreateTriggerBegin, [Ord(Trigger) + 1]));
  if I < 0 then
    Exit;

  for C := I + 1 to FSQLScript.Count - 1 do
  begin
    if AnsiSameText(sCreateTriggerEnd, FSQLScript[C]) then
      Break;
    Result := Result + FSQLScript[C] + sLineBreak;
  end;
end;

function TVClubSQLDataDefinitionScript.GetCreateTableScript(const Table: TVCTables): string;
var
  TableName: string;
  I, C: Integer;
begin
  Result := '';
  TableName := Format(sCreateTableBegin, [VClubTableNames[Table]]);

  I := FSQLScript.IndexOf(TableName);
  if I < 0 then
    Exit;

  for C := I + 1 to FSQLScript.Count - 1 do
  begin
    if AnsiSameText(sCreateTableEnd, FSQLScript[C]) then
      Break;
    Result := Result + FSQLScript[C] + sLineBreak;
  end;
end;

constructor TVClubSQLDataDefinitionScript.Create;
var
  ResStr: TStream;
begin
  ResStr := TResourceStream.Create(HInstance, 'SQLScript', RT_RCDATA);
  try
    FSQLScript := TStringList.Create;
    FSQLScript.LoadFromStream(ResStr);
  finally
    ResStr.Free;
  end;
end;

destructor TVClubSQLDataDefinitionScript.Destroy;
begin
  FSQLScript.Free;
  inherited Destroy;
end;

function TVClubSQLDataDefinitionScript.GetTriggerExecBodyScript(
  const Trigger: TVCTriggers): string;
const
  sStartBodyTriggerLine = 'FOR EACH ROW BEGIN';
  sEndBodyTriggerLone = 'END';
var
  I: Integer;
begin
  with TStringList.Create do
  try
    Text := GetCreateTriggerScript(Trigger);
    I := IndexOf(sStartBodyTriggerLine);
    if I > -1 then
    begin
      while (Strings[0] <> sStartBodyTriggerLine) do
        Delete(0);
      Delete(0); // Borra la linea que contiene sStartBodyTriggerLine
      I := IndexOf(sEndBodyTriggerLone);
      if I > -1 then
      begin
        while (Strings[Count - 1] <> sEndBodyTriggerLone) do
          Delete(Count - 1);
        Delete(Count - 1); // Borra la linea que contiene sEndBodyTriggerLone
      end else
        Text := '';
    end else
      Text := '';

    Result := Text;
  finally
    Free;
  end;
end;

{ TDBCreator }

constructor TDBCreator.Create(DBEngineEmbeded: Boolean; Properties: TStrings;
  const aDatabaseName: string = '';  const aHostName: string = '';
    const aUserName: string = '';  const aPassword: string = '');
begin
    FSQLConnection := TZConnection.Create(nil);

    FDatabaseName := aDatabaseName;
    FHostName := aHostName;
    FUserName := aUserName;
    FPassword := aPassword;

    FDBEngineEmbeded := DBEngineEmbeded;
    if DBEngineEmbeded then
      FSQLConnection.Protocol := sZeosDriverMySQLEmbded
    else
      FSQLConnection.Protocol := sZeosDriverMySQL;
    FSQLConnection.Properties.Assign(Properties);
    FSQLConnection.User := FUserName;
    FSQLConnection.HostName := FHostName;
    FSQLConnection.Database := FDatabaseName;
    FSQLConnection.Password := FPassword;

    FSQLDDScript := TVClubSQLDataDefinitionScript.Create;
end;

procedure TDBCreator.CreateDatabase;
var
  FSaveDatabaseName: string;
begin
  { TODO: Arreglar aqui para que se evitar el error de no poder conectarse a mysql }
  FSaveDataBaseName := FSQLConnection.Database;
  if FSQLConnection.Connected then
    FSQLConnection.Disconnect;
  FSQLConnection.Database := 'mysql';
  try
    ExecuteSQLScript(Format(sSQLCreateDataBase, [FDatabaseName]));
  finally
    FSQLConnection.Database := FSaveDataBaseName;
    if FSQLConnection.Connected then
      FSQLConnection.Disconnect;
  end;
end;

procedure TDBCreator.CreateTable(const VCTable: TVCTables);
begin
  ExecuteSQLScript(FSQLDDScript.GetCreateTableScript(VCTable));
end;

procedure TDBCreator.CreateTables;
var
  S: string;
  Table: TVCTables;
begin
  S := '';
  for Table := Low(TVCTables) to High(TVCTables) do
    S := S + FSQLDDScript.GetCreateTableScript(Table) + sLineBreak;
  ExecuteSQLScript(S);
end;

procedure TDBCreator.CreateTriggers;
var
  Trigger: TVCTriggers;
begin
  { Los triggers en MySQL Embedded causan un monton de problemas
    asi que mejor no usarlos }
  if not Reg.ReadBool(srDBUseManualTriggers, FDBEngineEmbeded) then
    for Trigger := Low(TVCTriggers) to High(TVCTriggers) do
      ExecuteSQLQuery(FSQLDDScript.GetCreateTriggerScript(Trigger));
end;

procedure TDBCreator.DeleteDatabase;
begin
   ExecuteSQLScript(Format('DROP DATABASE %s;', [FDatabaseName]));
end;

destructor TDBCreator.Destroy;
begin
  FSQLConnection.Free;
  FTableList.Free;
  FCatalogList.Free;
  FSQLDDScript.Free;
  inherited Destroy;
end;

procedure TDBCreator.ExecuteSQLScript(const aSQL: string);
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;
  with TZSQLProcessor.Create(nil) do
  try
    Name := 'DBCreatorSQLProcessor';
    Connection := FSQLConnection;
    OnError := ExecuteSQLScriptError;
    Script.Text := aSQL;
    Execute;
  finally
    Free;
  end;
end;

procedure TDBCreator.ExecuteSQLQuery(const aSQL: string);
var
  SQLQuery: TZReadOnlyQuery;
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;
  SQLQuery := TZReadOnlyQuery.Create(nil);
  try
    try
      SQLQuery.Name := 'DBCreatorSQLQuery';
      SQLQuery.Connection := FSQLConnection;
      SQLQuery.SQL.Text := aSQL;
      SQLQuery.ExecSQL;
    except
      on E: Exception do
        HandleException(SQLQuery, E, True);
    end;
  finally
    SQLQuery.Free;
  end;
end;

function TDBCreator.GetDatabaseExits: Boolean;
var
  I: Integer;
  FSaveDatabaseName: string;

begin
  if FCatalogList = nil then
  begin
    if FSQLConnection.Connected then
      FSQLConnection.Disconnect;

    FSaveDataBaseName := FSQLConnection.Database;
    try
      FSQLConnection.Database := 'mysql';
      try
        FSQLConnection.Connect;
      except
        { Es posible que no se logre conectar al base de datos mysql
          esto pasa por lo general cuando se conecta a un servidor mysql remoto }
      end;

      if FSQLConnection.Connected then
      begin
        try
          FCatalogList := TStringList.Create;
          TStringList(FCatalogList).Sorted := True;
          FSQLConnection.GetCatalogNames(FCatalogList);
        finally
          FSQLConnection.Database := FSaveDataBaseName;
          if FSQLConnection.Connected then
            FSQLConnection.Disconnect;
        end;
      end;
    finally
      FSQLConnection.Database := FSaveDataBaseName;
    end;

    // Si FCatalogList sigue siendo nulo significa que no se pudo conectar
    // a la base de datos mysql
    if FCatalogList = nil then
    begin
      try
        FSQLConnection.Connect;
      except
        { Si no se logra conectar a mysql entonses se intenta conectar a
           a la base de datos configura, si la conexion es exitosa se asume
           que la base de datos existe y si no se logra conectar se asume que
           no existe.
           NOTA: Esto debe hacerse de una manera mas eficiente }
      end;
      FCatalogList := TStringList.Create;
      TStringList(FCatalogList).Sorted := True;
      FSQLConnection.GetCatalogNames(FCatalogList);
    end;
  end;
  Result := TStringList(FCatalogList).Find(FDatabaseName, I);
end;


function TDBCreator.TableExists(const Table: TVCTables): Boolean;
var
  I: Integer;
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;

  if FTableList = nil then
  begin
    FTableList := TStringList.Create;
    TStringList(FTableList).Sorted := True;
    FSQLConnection.GetTableNames('', FTableList);
  end;
  Result := TStringList(FTableList).Find(VClubTableNames[Table], I);
end;


procedure TDBCreator.ExecuteSQLScriptError(Processor: TZSQLProcessor;
  StatementIndex: Integer; E: Exception; var ErrorHandleAction: TZErrorHandleAction);
begin
  ErrorHandleAction := eaSkip;
  HandleException(Processor, E, True);
end;

end.
