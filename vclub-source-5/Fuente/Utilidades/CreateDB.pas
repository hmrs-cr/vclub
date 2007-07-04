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


{ $Id: CreateDB.pas,v 1.3 2007/06/28 01:05:00 ranametal Exp $ }


interface
uses
  SysUtils, Classes, ZConnection, ZSqlProcessor, ZDataset, ZDbcIntfs,
  ZPlainSqLite3, Dialogs;

type
  TDBEngine = (dbeSQLite, dbeMySQL);
  TVCTables = (vctAlquiladas, vctAutoriza, vctClientes, vctConta, vctDeudas,
               vctFormatos, vctPeliculas, vctVistas);
  TVCTriggers = (vctOnUpdatePeliculaId, vctOnUpdateClienteId);

  TDBCreator = class(TObject)
  private
    FDBEngine: TDBEngine;
    FHostName, FUserName,
    FPassword, FDatabaseName: string;
    FSQLConnection: TZConnection;
    FSQLiteOverrideCreateDB: Boolean;
    function GetDatabaseExits: Boolean;
  public
    property DBEngine: TDBEngine read FDBEngine write FDBEngine;
    property HostName: string read FHostName write FHostName;
    property UserName: string read FUserName write FUserName;
    property Password: string read FPassword write FPassword;
    property DatabaseName: string read FDatabaseName write FDatabaseName;
    property SQLiteOverrideCreateDB: Boolean read FSQLiteOverrideCreateDB write FSQLiteOverrideCreateDB;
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

    constructor Create(aDBEngine: TDBEngine; const aDatabaseName: string = '';
      const aHostName: string = ''; const aUserName: string = '';
      const aPassword: string = '');
    destructor Destroy; override;
  end;


const
  sZeosDriverSQLite = 'sqlite-3';
  sZeosDriverMySQL = 'mysql-5';
  ZeozDriverNames: array[TDBEngine] of String = (sZeosDriverSQLite, sZeosDriverMySQL);

const
  sSQLCreateDataBase = 'CREATE DATABASE IF NOT EXISTS %s;';
  sSQLBeginTransaction = 'BEGIN;';
  sSQLEndTransaction = 'COMMIT;';

  sSSQLCreateTableAlquiladas =
    'CREATE TABLE IF NOT EXISTS Alquiladas (' + sLineBreak +
    'Id VARCHAR(32)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'PeliculaId VARCHAR(16)  NULL,' + sLineBreak +
    'Fecha TIMESTAMP  NULL,' + sLineBreak +
    'Devolucion DATE  NULL,' + sLineBreak +
    'Precio FLOAT  NULL,' + sLineBreak +
    'Pagada BOOLEAN  NULL,' + sLineBreak +
    'MultaCancelada BOOLEAN  NULL,' + sLineBreak +
    'DeudaId INTEGER  NULL,' + sLineBreak +
    'ContaId INTEGER  NULL,' + sLineBreak +
    'Cortesia BOOLEAN  NULL,' + sLineBreak +
    'Selected BOOLEAN  NULL,' + sLineBreak +
    'MultaSelected BOOLEAN  NULL,' + sLineBreak +
    'ContaIds TEXT  NULL);' + sLineBreak +

    'CREATE INDEX IF NOT EXISTS AlquiladasByPeliId ON Alquiladas(PeliculaId  ASC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS AlquiladasByCliId ON Alquiladas(ClienteId  ASC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS AlquiladasByDeudaId ON Alquiladas(DeudaId  ASC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS AlquiladasByFecha ON Alquiladas(Fecha  DESC);';

  sSQLCreateTableAutoriza =
    'CREATE TABLE IF NOT EXISTS Autoriza (' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'Nombre VARCHAR(64)  NULL,' + sLineBreak +
    'Cedula VARCHAR(32)  NULL,' + sLineBreak +
    'Relacion VARCHAR(32)  NULL);'  + sLineBreak +

    'CREATE INDEX IF NOT EXISTS AutorizaByCliId ON Autoriza(ClienteId  ASC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS AutorizaByNombre ON Autoriza(Nombre  ASC);';

  sSQLCreateTableClientes =
    'CREATE TABLE IF NOT EXISTS Clientes (' + sLineBreak +
    'Carned VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Nombre VARCHAR(64)  NULL,' + sLineBreak +
    'Direccion VARCHAR(128)  NULL,' + sLineBreak +
    'Telefono VARCHAR(64)  NULL,' + sLineBreak +
    'Cedula VARCHAR(32)  NULL,' + sLineBreak +
    'Email VARCHAR(64)  NULL,' + sLineBreak +
    'Nacimiento DATE  NULL,' + sLineBreak +
    'AltamenteMoroso BOOLEAN  NULL,' + sLineBreak +
    'CortesiaCount INTEGER  NULL,' + sLineBreak +
    'AnuladasCount INTEGER  NULL,' + sLineBreak +
    'Notas TEXT  NULL);' + sLineBreak +

    'CREATE INDEX IF NOT EXISTS ClientesByNombre ON Clientes(Nombre  ASC);';

  sSQLCreateTableConta =
    'CREATE TABLE IF NOT EXISTS Conta (' + sLineBreak +
    'Id INTEGER  NULL PRIMARY KEY,' + sLineBreak +
    'Fecha DATE  NULL,' + sLineBreak +
    'Hora TIME  NULL,' + sLineBreak +
    'CarnedCliente VARCHAR(16)  NULL,' + sLineBreak +
    'Ingreso FLOAT  NULL,' + sLineBreak +
    'Consepto VARCHAR(48)  NULL);' + sLineBreak +

    'CREATE INDEX IF NOT EXISTS ContaByFechaHora ON Conta(Fecha  DESC,Hora  DESC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS ContaByCliId ON Conta(CarnedCliente  ASC);';


  sSQLCreateTableDeudas =
    'CREATE TABLE IF NOT EXISTS Deudas (' + sLineBreak +
    'Id INTEGER  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Fecha DATE  NULL,' + sLineBreak +
    'Hora TIME  NULL,' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'Monto FLOAT  NULL,' + sLineBreak +
    'Consepto VARCHAR(48)  NULL,' + sLineBreak +
    'Selected BOOLEAN  NULL);' + sLineBreak +

    'CREATE INDEX IF NOT EXISTS DeudasByFechaHora ON Deudas(Fecha  DESC, Hora DESC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS DeudasByClienteId ON Deudas(ClienteId  ASC);';

  sSQLCrateTableFormatos =
    'CREATE TABLE IF NOT EXISTS Formatos (' + sLineBreak +
    'Formato VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Multa FLOAT  NULL);';

  sSQLCreateTablePeliculas =
    'CREATE TABLE IF NOT EXISTS Peliculas (' + sLineBreak +
    'Codigo VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Titulo VARCHAR(64)  NULL,' + sLineBreak +
    'Genero VARCHAR(16)  NULL,' + sLineBreak +
    'Formato VARCHAR(8)  NULL,' + sLineBreak +
    'Duracion VARCHAR(8)  NULL,' + sLineBreak +
    'Precio FLOAT  NULL,' + sLineBreak +
    'Copias INTEGER  NULL,' + sLineBreak +
    'Disponible INTEGER  NULL,' + sLineBreak +
    'Ano VARCHAR(8)  NULL,' + sLineBreak +
    'Actor VARCHAR(32)  NULL,' + sLineBreak +
    'Director VARCHAR(32)  NULL,' + sLineBreak +
    'Notas TEXT  NULL);' + sLineBreak +

    'CREATE INDEX IF NOT EXISTS PeliculasByTitulo ON Peliculas(Titulo  ASC);' + sLineBreak +
    'CREATE INDEX IF NOT EXISTS PeliculasByGenero ON Peliculas(Genero  ASC);';


  sSQLCreteTableVistas =
    'CREATE TABLE IF NOT EXISTS Vistas (' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'PeliculaId VARCHAR(16)  NULL,' + sLineBreak +
    'LastDate DATE  NULL,' + sLineBreak +
    'Count INTEGER  NULL,' + sLineBreak +
    'LastReturn DATE  NULL,' + sLineBreak +
    'PRIMARY KEY (ClienteId,PeliculaId));';


  sSQLCreteTriggerOnUpdatePeliculaId =
    'CREATE TRIGGER OnUpdatePeliculaId AFTER UPDATE OF Codigo ON Peliculas' + sLineBreak +
    'FOR EACH ROW BEGIN' + sLineBreak +
    '  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;' + sLineBreak +
    '  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;' + sLineBreak +
    'END;';

  sSQLCreteTriggerOnUpdateClienteId =
    'CREATE TRIGGER OnUpdateClienteId AFTER UPDATE OF Carned ON Clientes' + sLineBreak +
    'FOR EACH ROW BEGIN' + sLineBreak +
    '  UPDATE Alquiladas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Autoriza SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Conta SET CarnedCliente = NEW.Carned WHERE CarnedCliente = OLD.Carned;' + sLineBreak +
    '  UPDATE Deudas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Vistas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    'END;';


  VClubTableNames: array[TVCTables] of string = ('Alquiladas', 'Autoriza',
    'Clientes', 'Conta', 'Deudas', 'Formatos', 'Peliculas', 'Vistas');
  SQLCreateTables: array[TVCTables] of string =
     (sSSQLCreateTableAlquiladas, sSQLCreateTableAutoriza, sSQLCreateTableClientes,
      sSQLCreateTableConta, sSQLCreateTableDeudas, sSQLCrateTableFormatos,
      sSQLCreateTablePeliculas, sSQLCreteTableVistas);

  SQLCreateTriggers: array[TVCTriggers] of string =
      (sSQLCreteTriggerOnUpdatePeliculaId, sSQLCreteTriggerOnUpdateClienteId);


implementation

uses ZAbstractRODataset;

{ TDBCreator }

constructor TDBCreator.Create(aDBEngine: TDBEngine; const aDatabaseName: string = '';
      const aHostName: string = ''; const aUserName: string = '';
      const aPassword: string = '');
begin
    FSQLiteOverrideCreateDB := True;
    
    FSQLConnection := TZConnection.Create(nil);

    FDBEngine := aDBEngine;
    FDatabaseName := aDatabaseName;
    FHostName := aHostName;
    FUserName := aUserName;
    FPassword := aPassword;

    // En caso de que aDatabaseName sea un nombre de archivo
    if FDBEngine = dbeMySQL then
     FDatabaseName := ChangeFileExt(ExtractFileName(aDatabaseName), '');

    FSQLConnection.Protocol := ZeozDriverNames[FDBEngine];
    FSQLConnection.User := FUserName;
    FSQLConnection.HostName := FHostName;
    FSQLConnection.Database := FDatabaseName;
    FSQLConnection.Password := FPassword;
end;

procedure TDBCreator.CreateDatabase;
var
  FSaveDatabaseName: string;
begin
  case FDBEngine of
    dbeSQLite:
      begin
        if (not FSQLiteOverrideCreateDB) and GetDatabaseExits then
          Exit;
          
        try ForceDirectories(ExtractFileDir(FDatabaseName)); except end;
        with TFileStream.Create(FDatabaseName, fmCreate) do
        try
          { nada }
        finally
          Free;
        end;
      end;
    dbeMySQL:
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
  end;
end;

procedure TDBCreator.CreateTable(const VCTable: TVCTables);
begin
  ExecuteQueryNoResult(SQLCreateTables[VCTable]);
end;

procedure TDBCreator.CreateTables;
var
  S: string;
  Table: TVCTables;
begin
  for Table := Low(TVCTables) to High(TVCTables) do
    S := S + SQLCreateTables[Table] + sLineBreak;
  ExecuteQueryNoResult(S);
end;

procedure TDBCreator.CreateTrigger(const VCTrigger: TVCTriggers);
begin
  ExecuteQueryNoResult(SQLCreateTriggers[VCTrigger]);
end;

procedure TDBCreator.CreateTriggers;
var
  S: string;
  Trigger: TVCTriggers;
begin
  for Trigger := Low(TVCTriggers) to High(TVCTriggers) do
    S := S + SQLCreateTriggers[Trigger] + sLineBreak;
  try
    ExecuteQueryNoResult(S);
  except
    on E: EZSQLException do
    begin
       { TODO : Soporte para MySQL }
       if E.ErrorCode = SQLITE_ERROR then
       begin
         ExecuteQueryResult(SQLCreateTriggers[vctOnUpdatePeliculaId]);
         ExecuteQueryResult(SQLCreateTriggers[vctOnUpdateClienteId]);
       end else
         raise;
    end else
      raise;
  end;
end;

procedure TDBCreator.DeleteDatabase;
begin
  case FDBEngine of
    dbeSQLite: DeleteFile(FDatabaseName);
    dbeMySQL: ExecuteQueryNoResult(Format('DROP DATABASE %s;', [FDatabaseName]));
  end;
end;

destructor TDBCreator.Destroy;
begin
  FSQLConnection.Free;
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

function TDBCreator.GetDatabaseExits: Boolean;
begin
  Result := False;
  case FDBEngine of
    dbeSQLite: Result := FileExists(FDatabaseName);
    dbeMySQL:
      begin
        try
          if not FSQLConnection.Connected then
            FSQLConnection.Connect;
        except
          { Nada }
        end;
        Result := FSQLConnection.Connected;
      end;
  end;
end;

function TDBCreator.TableExists(const Table: TVCTables): Boolean;
var
  TableList: TStringList;
  I: Integer;
begin
  if not FSQLConnection.Connected then
    FSQLConnection.Connect;

  TableList := TStringList.Create;
  try
    FSQLConnection.GetTableNames('', TableList);
    Result := TableList.Find(VClubTableNames[Table], I);
  finally
    TableList.Free;
  end;
end;

end.
