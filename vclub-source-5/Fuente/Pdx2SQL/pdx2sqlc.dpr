program pdx2sqlc;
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

{ Interface de linea de comandos para el exportador de datos de BDE a MySQL }

{ $Id: pdx2sqlc.dpr,v 1.1 2007/08/04 00:46:03 ranametal Exp $ }

{$APPTYPE CONSOLE}

uses
  SysUtils, Classes, DBTables,
  PdxDataToSQLData in 'PdxDataToSQLData.pas';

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

  with TPdx2SQLConverter.Create(PdxDatabaseDir) do
  try
    if PdxTables.Count = 0 then
      raise Exception.Create('La base de datos no contiene tablas');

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
