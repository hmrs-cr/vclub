unit HMRegistry;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2004  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{
  Implementa un objeto que lea las opciones de configuración del programa sin importar donde
  estas se encuentren (archivos .ini o registro de Windows), esto para facilitar portar 
  VClub a Linux :)
}

{ $Id: HMRegistry.pas,v 1.1 2007/06/20 23:05:38 ranametal Exp $ }

interface

{$I Config.inc}

uses
   Windows, SysUtils, Classes, Graphics, Menus, controls, DBGrids, IniFiles
   {$IFNDEF VCLUB_USE_INIFILES},Registry{$ENDIF};

type
  THMRegistry = class(TObject)
  private
    FIniFile: TCustomIniFile;
  public
    //  Retornan Def si el valor no existe o se produce un error
    function ReadBool(const Name: string; const Def: Boolean): Boolean;
    function ReadDateTime(const Name: string; const Def: TDateTime): TDateTime;
    function ReadInteger(const Name: string; const Def: Integer): Integer;
    function ReadString(const Name, Def: string): string;
    function ReadFloat(const Name: string; Default: Double): Double;

    // Lee/escribe los datos de la fuente. Retornan True si la operación es
    // exitosa.
    function ReadFont(const Name: String; Value: TFont): Boolean;
    function WriteFont(const Name: String; Value: TFont): Boolean;

    function ValueExists(const Name: String): Boolean;

    // Retornan True si la escritura fue exitosa.
    function WriteBool(const Name: string; Value: Boolean): Boolean;
    function WriteDateTime(const Name: string; Value: TDateTime): Boolean;
    function WriteInteger(const Name: string; Value: Integer): Boolean;
    function WriteString(const Name, Value: string): Boolean;
    function WriteFloat(const Name: string; Value: Double): Boolean;

    procedure ReadMRU(Root: TMenuItem);
    procedure WriteMRU(Root: TMenuItem);

    // Lee/escribe la configuración de las DBGrid's
    // Retornan True si la operación fue existosa.
    function ReadDBGrid(const Name: string; DBGrid: TDBGrid): Boolean;
    function WriteDBGrid(const Name: string; DBGrid: TDBGrid): Boolean;

    constructor Create;
    destructor Destroy; override;
  end;

const
{$IFNDEF VCLUB_USE_INIFILES}
  regKey = 'Software\HM Software\VClub\v5';
{$ENDIF}  
  MaxMRU = 7;

function Reg: THMRegistry;
function WriteXOption(const Name, Value: String; WriteOnlyIfNoExists: Boolean = False): Boolean;
function ReadXOption(const Name: string; const Default: string = ''): string;
implementation

uses UPrinsipal, HMUtils;

var
  AReg: THMREgistry = nil;

function GetIniFileName: string;
begin
  {TODO: El archivo ini debe estar en el home del usuario, Esto será solo en Linux ya
   que en Güindos siempre pero siempre se  debe compilar sin VCLUB_USE_INIFILES}
  Result := ChangeFileExt(ParamStr(0), '.ini');
end;

function ReadXOption(const Name: string; const Default: string = ''): string;
begin
  try
{$IFDEF VCLUB_USE_INIFILES}
   with TIniFile.Create(GetIniFileName) do
   try
     Result := ReadString('Global', Name, Default);
   finally
     Free;
   end;
{$ELSE}
    with TRegistry.Create do
    try
      RootKey := HKEY_LOCAL_MACHINE;
      if OpenKeyReadOnly(regKey) and ValueExists(Name) then
        Result := ReadString(Name)
      else
        Result := Default;
    finally
      Free;
    end;
{$ENDIF}
  except
    Result := Default;
  end;
end;

function WriteXOption(const Name, Value: String; WriteOnlyIfNoExists: Boolean = False): Boolean;
begin
  Result := True;
  try
{$IFDEF VCLUB_USE_INIFILES}
   with TIniFile.Create(GetIniFileName) do
   try
     WriteString('Global', Name, Value);
   finally
     Free;
   end;
{$ELSE}
    with TRegistry.Create do
    try
      RootKey := HKEY_LOCAL_MACHINE;

      if (WriteOnlyIfNoExists) and (OpenKeyReadOnly(regKey) and ValueExists(Name)) then
        Exit;

      CloseKey;
      if OpenKey(regKey, True) then
        WriteString(Name, Value);
    finally
      Free;
    end;
{$ENDIF}
  except
    Result := False;
  end;
end;

function Reg: THMRegistry;
begin
  if AReg = nil then
    AReg := THMRegistry.Create;
  Result := AReg;
end;

function ExtractSectionName(const S: string): string;
var
  I: Integer;
begin
  I := Pos('|', S);
  if I = 0 then
{$IFDEF VCLUB_USE_INIFILES}
    Result := 'Global'
{$ELSE}
    Result := ''
{$ENDIF}
  else
    Result := Copy(S, 1, I - 1);
end;

function ExtractValueName(const S: string): string;
var
  I: Integer;
begin
  I := Pos('|', S);
  if I = 0 then
    Result := S
  else
    Result := Copy(S, I + 1, Maxint);
end;

{ THMREgistry }
                             
constructor THMRegistry.Create;
begin
{$IFDEF VCLUB_USE_INIFILES}
  FIniFile := TIniFile.Create(GetIniFileName);
{$ELSE}
  if FileExists(GetIniFileName) then
    FIniFile := TIniFile.Create(GetIniFileName)
  else
    FIniFile := TRegistryIniFile.Create(regKey);
{$ENDIF}
end;

destructor THMRegistry.Destroy;
begin
  FIniFile.Free;
  inherited Destroy;
end;

function THMRegistry.ReadBool(const Name: string; const Def: Boolean): Boolean;
begin
  try
    Result := FIniFile.ReadBool(ExtractSectionName(Name), ExtractValueName(Name), Def);
  except
    Result := Def;
  end;
end;

function THMRegistry.ReadDateTime(const Name: string; Const Def: TDateTime): TDateTime;
begin
  try
    Result := FIniFile.ReadDateTime(ExtractSectionName(Name), ExtractValueName(Name), Def);
  except
    Result := Def;
  end;
end;

function THMRegistry.ReadInteger(const Name: string; const Def: Integer): Integer;
begin
  try
    Result := FIniFile.ReadInteger(ExtractSectionName(Name), ExtractValueName(Name), Def);
  except
    Result := Def;
  end;
end;

function THMRegistry.ReadString(const Name, Def: string): string;
begin
  try
    Result := FIniFile.ReadString(ExtractSectionName(Name), ExtractValueName(Name), Def);
  except
    Result := Def;
  end;
end;

function THMRegistry.ReadFont(const Name: String; Value: TFont): Boolean;
var
  FontData: TFontData;
  Stream: TMemoryStream;
begin
  Result := True;
  try
    Stream := TMemoryStream.Create;
    try
      FIniFile.ReadBinaryStream(ExtractSectionName(Name), ExtractValueName(Name), Stream);
      Stream.Position := 0;
      Stream.ReadBuffer(FontData, SizeOf(TFontData));
    finally
      Stream.Free;
    end;
    with FontData do
    begin
      Value.Color := TColor(Handle);
      Value.Height := Height;
      Value.Pitch := Pitch;
      Value.Style := Style;
      Value.Charset := Charset;
      Value.Name := Name;
    end;
  except
    Result := False;
  end;
end;

function THMRegistry.WriteFont(const Name: String; Value: TFont): Boolean;
var
  FontData: TFontData;
  Stream: TMemoryStream;  
begin
  Result := True;
  try
    with Value do
    begin
      FontData.Handle := Color;
      FontData.Height := Height;
      FontData.Pitch := Pitch;
      FontData.Style := Style;
      FontData.Charset := Charset;
      FontData.Name := Name;
    end;
    Stream := TMemoryStream.Create;
    try
      Stream.WriteBuffer(FontData, SizeOf(TFontData));
      Stream.Position := 0;
      FIniFile.WriteBinaryStream(ExtractSectionName(Name), ExtractValueName(Name), Stream)
    finally
      Stream.Free;
    end;
  except
    Result := False;
  end;
end;

function THMRegistry.ValueExists(const Name: String): Boolean;
begin
  Result := FIniFile.ValueExists(ExtractSectionName(Name), ExtractValueName(Name));
end;

function THMRegistry.WriteBool(const Name: string; Value: Boolean): Boolean;
begin
  Result := True;
  try
    FIniFile.WriteBool(ExtractSectionName(Name), ExtractValueName(Name), Value);
  except
    Result := False;
  end;
end;

function THMRegistry.WriteDateTime(const Name: string; Value: TDateTime): Boolean;
begin
  Result := True;
  try
    FIniFile.WriteDateTime(ExtractSectionName(Name), ExtractValueName(Name), Value);
  except
    Result := False;
  end;
end;

function THMRegistry.WriteInteger(const Name: string; Value: Integer): Boolean;
begin
  Result := True;
  try
    FIniFile.WriteInteger(ExtractSectionName(Name), ExtractValueName(Name), Value);
  except
    Result := False;
  end;
end;

function THMRegistry.WriteString(const Name, Value: string): Boolean;
begin
  Result := True;
  try
    FIniFile.WriteString(ExtractSectionName(Name), ExtractValueName(Name), Value);
  except
    Result := False;
  end;
end;

function THMRegistry.ReadFloat(const Name: string;
  Default: Double): Double;
begin
  try
    Result := FIniFile.ReadFloat(ExtractSectionName(Name), ExtractValueName(Name), Default);
  except
    // Para compativilidad con las versiones anteriores donde algunos
    // valores que antes eran enteros son ahora de punto flotante.
    Result := ReadInteger(Name, Round(Default));
  end;
end;

function THMRegistry.WriteFloat(const Name: string; Value: Double): Boolean;
begin
  Result := True;
  try
    FIniFile.WriteFloat(ExtractSectionName(Name), ExtractValueName(Name), Value);
  except
    Result := False;
  end;    
end;

procedure THMRegistry.ReadMRU(Root: TMenuItem);
var
  C: Integer;
  S: String;
begin
  Root.Clear;
  for C := MaxMRU - 1 downto 0 do
  begin
    S := FIniFile.ReadString('SQLMRU', 'MRU' + IntToStr(C), '');
    if (S <> '') and FileExists(S) then
      VC2MainForm.AddToMRU(S);
  end;
end;

procedure THMRegistry.WriteMRU(Root: TMenuItem);
var
  C: Integer;
begin
  for C := 0 to Root.Count - 1 do
   FIniFile.WriteString('SQLMRU', 'MRU' +  IntToStr(C), Root.Items[C].Caption);
end;

type
  TGridProps = Record
    Color: TColor;
    Opciones: TDBGridOptions;
  end;

function THMRegistry.ReadDBGrid(const Name: string; DBGrid: TDBGrid): Boolean;
var
  MemStream: TMemoryStream;
  Opciones: TGridProps;
begin
  Result := True;
  try
    MemStream := TMemoryStream.Create;
    try
      FIniFile.ReadBinaryStream(ExtractSectionName(Name), ExtractValueName(Name), MemStream);
      MemStream.Position := 0;
      DBGrid.Columns.LoadFromStream(MemStream);
      MemStream.Read(Opciones, SizeOf(Opciones));
    finally
      MemStream.Free;
    end;
    DBGrid.Color := Opciones.Color;
    DBGrid.Options := Opciones.Opciones;
  except
    Result := False;
  end;
end;

function THMRegistry.WriteDBGrid(const Name: string; DBGrid: TDBGrid): Boolean;
var
  MemStream: TMemoryStream;
  Opciones: TGridProps;
begin
  Result := True;
  try
    Opciones.Color := DBGrid.Color;
    Opciones.Opciones := DBGrid.Options;
    MemStream := TMemoryStream.Create;
    try
      DBGrid.Columns.SaveToStream(MemStream);
      MemStream.Write(Opciones, SizeOf(Opciones));
      MemStream.Position := 0;
      FIniFile.WriteBinaryStream(ExtractSectionName(Name), ExtractValueName(Name), MemStream);
    finally
      MemStream.Free;
    end;
  except
    Result := False;
  end;
end;

initialization
finalization
  FreeAndNil(AReg);
end.
