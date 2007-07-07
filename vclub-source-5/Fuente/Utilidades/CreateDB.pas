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


{ $Id: CreateDB.pas,v 1.7 2007/07/06 22:33:19 ranametal Exp $ }


interface
uses
  Windows, SysUtils, Classes, ZConnection, ZSqlProcessor, ZDataset, ZDbcIntfs,
  Dialogs;

type
  TVCTables = (vctAlquiladas, vctAutoriza, vctClientes, vctConta, vctDeudas,
               vctFormatos, vctPeliculas, vctVistas);
  TVCTriggers = (vctOnUpdatePeliculaId, vctOnUpdateClienteId);

  TDBCreator = class(TObject)
  private
    FHostName, FUserName,
    FPassword, FDatabaseName: string;
    FSQLConnection: TZConnection;
    FSQLScript: TStrings;
    FTableList: TStrings;
    FCatalogList: TStrings;
    function GetDatabaseExits: Boolean;
    procedure GetSQLScript(Strings: TStrings);
    function GetCreateTableScript(const Table: TVCTables): string;
  public
    property HostName: string read FHostName write FHostName;
    property UserName: string read FUserName write FUserName;
    property Password: string read FPassword write FPassword;
    property DatabaseName: string read FDatabaseName write FDatabaseName;
    property DatabaseExists: Boolean read GetDatabaseExits;

    function TableExists(const Table: TVCTables): Boolean;

    procedure CreateDatabase;
    procedure DeleteDatabase;
    procedure CreateTable(const VCTable: TVCTables);
    procedure CreateTrigger(const VCTrigger: TVCTriggers);
    procedure CreateTables;
    procedure CreateTriggers;

    procedure ExecuteQueryResult(const aSQL: string);
    procedure ExecuteQueryNoResult(const aSQL: string);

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

const
  sSQLCreateDataBase = 'CREATE DATABASE IF NOT EXISTS %s;';
  sSQLBeginTransaction = 'BEGIN;';
  sSQLEndTransaction = 'COMMIT;';


  VClubTableNames: array[TVCTables] of string = ('Alquiladas', 'Autoriza',
    'Clientes', 'Conta', 'Deudas', 'Formatos', 'Peliculas', 'Vistas');


implementation

uses ZAbstractRODataset;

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

    // En caso de que aDatabaseName sea un nombre de archivo
    if DBEngineEmbeded then
      FSQLConnection.Protocol := sZeosDriverMySQLEmbded
    else
      FSQLConnection.Protocol := sZeosDriverMySQL;
    FSQLConnection.Properties.Assign(Properties);
    FSQLConnection.User := FUserName;
    FSQLConnection.HostName := FHostName;
    FSQLConnection.Database := FDatabaseName;
    FSQLConnection.Password := FPassword;

    FSQLScript := TStringList.Create;
    GetSQLScript(FSQLScript);
end;

procedure TDBCreator.CreateDatabase;
var
  FSaveDatabaseName: string;
begin
  FSaveDataBaseName := FSQLConnection.Database;
  if FSQLConnection.Connected then
    FSQLConnection.Disconnect;
  FSQLConnection.Database := 'mysql';
  try
    ExecuteQueryNoResult(Format(sSQLCreateDataBase, [FDatabaseName]));
  finally
    FSQLConnection.Database := FSaveDataBaseName;
    if FSQLConnection.Connected then
      FSQLConnection.Disconnect;
  end;
end;

procedure TDBCreator.CreateTable(const VCTable: TVCTables);
begin
  ExecuteQueryNoResult(GetCreateTableScript(VCTable));
end;

procedure TDBCreator.CreateTables;
var
  S: string;
  Table: TVCTables;
begin
  for Table := Low(TVCTables) to High(TVCTables) do
    S := S + GetCreateTableScript(Table) + sLineBreak;
  ExecuteQueryNoResult(S);
end;

procedure TDBCreator.CreateTrigger(const VCTrigger: TVCTriggers);
begin
  { Por implementar }
end;

procedure TDBCreator.CreateTriggers;
begin
  { Por implementar }
end;

procedure TDBCreator.DeleteDatabase;
begin
   ExecuteQueryNoResult(Format('DROP DATABASE %s;', [FDatabaseName]));
end;

destructor TDBCreator.Destroy;
begin
  FSQLConnection.Free;
  FSQLScript.Free;
  FTableList.Free;
  FCatalogList.Free;
  inherited Destroy;
end;

procedure TDBCreator.ExecuteQueryNoResult(const aSQL: string);
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;
  with TZSQLProcessor.Create(nil) do
  try
    Connection := FSQLConnection;
    Script.Text := aSQL;
    Execute;
  finally
    Free;
  end;
end;

procedure TDBCreator.ExecuteQueryResult(const aSQL: string);
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;
  with TZQuery.Create(nil) do
  try
    Connection := FSQLConnection;
    SQL.Text := aSQL;
    Open;
  finally
    Free;
  end;
end;

function TDBCreator.GetCreateTableScript(const Table: TVCTables): string;
var
  TableName: string;
  I, C: Integer;
begin
  Result := '';
  TableName := Format(sCreateTableBegin, [VClubTableNames[Table]]);

  I := FSQLScript.IndexOf(TableName);
  if I < 0 then
    Exit;

  with TStringList.Create do
  try
    for C := I + 1 to FSQLScript.Count - 1 do
    begin
      if AnsiSameText(sCreateTableEnd, FSQLScript[C]) then
        Break;
      Add(FSQLScript[C]);
    end;
    Result := Text;
  finally
    Free;
  end;
end;

function TDBCreator.GetDatabaseExits: Boolean;
var
  I: Integer;
  FSaveDatabaseName: string;
begin
  if FCatalogList = nil then
  begin
    FSaveDataBaseName := FSQLConnection.Database;
    if FSQLConnection.Connected then
      FSQLConnection.Disconnect;
    FSQLConnection.Database := 'mysql';
    FSQLConnection.Connect;
    try
      FCatalogList := TStringList.Create;
      FSQLConnection.GetCatalogNames(FCatalogList);
    finally
      FSQLConnection.Database := FSaveDataBaseName;
      if FSQLConnection.Connected then
        FSQLConnection.Disconnect;
    end;
  end;
  Result := TStringList(FCatalogList).Find(FDatabaseName, I);
end;

procedure TDBCreator.GetSQLScript(Strings: TStrings);
Var
  ResStr: TResourceStream;
begin
  ResStr := TResourceStream.Create(HInstance, 'SQLScript', RT_RCDATA);
  try
    Strings.LoadFromStream(ResStr);
  finally
    ResStr.Free;
  end;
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
    FSQLConnection.GetTableNames('', FTableList);
  end;
  Result := TStringList(FTableList).Find(VClubTableNames[Table], I);
end;

end.
