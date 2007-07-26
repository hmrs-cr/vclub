program pdx2sqlc;

{$APPTYPE CONSOLE}

uses
  SysUtils, Classes, DBTables,
  PdxDataToSQLData in 'PdxDataToSQLData.pas';

function DatabaseHasTables(const Database: string): Boolean;
var
  StrList: TStringList;
begin
  with TDatabase.Create(nil) do
  try
    DriverName := 'STANDARD';
    DatabaseName := sPdxDatabaseName;
    Params.Values['PATH'] := Database;
    Connected := True;
    StrList := TStringList.Create;
    try
      GetTableNames(StrList);
      Result := StrList.Count > 0;
    finally
      StrList.Free;
    end;
  finally
    Free;
  end;
end;

procedure Main;
var
  PdxDatabaseDir, DestDir: string;
begin
  PdxDatabaseDir := ParamStr(1);
  DestDir := ParamStr(2);

  if PdxDatabaseDir = '' then
    raise Exception.Create('Falta el directorio de la base de datos paradox');

  if DestDir = '' then
    raise Exception.Create('Falta el directorio destino');

  if not DatabaseHasTables(PdxDatabaseDir) then
    raise Exception.Create('La base de datos no contiene tablas');

  with TPdx2SQLConverter.Create(PdxDatabaseDir) do
  try
    if not DirectoryExists(DestDir) then
      ForceDirectories(DestDir);
    ExportDatabase(DestDir);
  finally
    Free;
  end;
end;

begin
  try
    Main;
  except
     on E: Exception do
     begin
       Writeln(E.Message);
       Halt(1);
     end;
  end;
end.
