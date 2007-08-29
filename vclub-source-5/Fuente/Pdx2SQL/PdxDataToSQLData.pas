unit PdxDataToSQLData;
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

{ Define un objeto que convierte datos de una base de datos de HM VClub BDE a una
  base de datos de HM VClub MySQL }

{ $Id: PdxDataToSQLData.pas,v 1.2 2007/08/07 21:58:37 ranametal Exp $ }

interface
uses
  Windows, SysUtils, Classes, DB, DBTables, ConvertSQLUtils;

type
  TExportTableEvent = procedure(Sender: TObject; const TableName: string;
    const TableIndex, TableCount: Integer) of object;

  TExportRecordEvent = procedure(Sender: TObject; const TableName: string;
    const RecNo, RecordCount: Integer; var SQLStatament: string) of object;

  TPdx2SQLConverter = class(TObject)
  private
    FPdxTable: TTable;
    FPdxDatabase: TDatabase;
    FPdxTableList: TStrings;
    FOnExportTable: TExportTableEvent;
    FOnExportRecord: TExportRecordEvent;
  public
    property OnExportTable: TExportTableEvent read FOnExportTable write FOnExportTable;
    property OnExportRecord: TExportRecordEvent read FOnExportRecord write FOnExportRecord;
    property PdxTables: TStrings read FPdxTableList;

    constructor Create(const aPdxDatabaseName: string);
    destructor Destroy; override;

    procedure ExportTable(const TableName, DestDir: string);
    procedure ExportDatabase(const DestDir: string);
  end;

const
  sPdxDatabaseName = 'PdxDatabase';
  sSQLBeginTransaction = 'BEGIN;';
  sSQLEndTransaction = 'COMMIT;';
  

implementation
uses
  IniFiles;

{ TPdx2SQLConverter }

constructor TPdx2SQLConverter.Create(const aPdxDatabaseName: string);
begin
  FPdxDatabase := TDatabase.Create(nil);
  FPdxDatabase.Params.Values['PATH'] := aPdxDatabaseName;
  FPdxDatabase.DriverName := 'STANDARD';
  FPdxDatabase.DatabaseName := sPdxDatabaseName;
  FPdxDatabase.Connected := True;

  FPdxTable := TTable.Create(nil);
  FPdxTable.DatabaseName := sPdxDatabaseName;

  FPdxTableList := TStringList.Create;
  FPdxDatabase.GetTableNames(FPdxTableList);
end;

destructor TPdx2SQLConverter.Destroy;
begin
  FPdxTableList.Free;
  FPdxTable.Free;
  FPdxDatabase.Free;
  inherited Destroy;
end;

procedure TPdx2SQLConverter.ExportDatabase(const DestDir: string);
var
  C: Integer;
  S: string;
begin
  for C := 0 to FPdxTableList.Count - 1 do
  begin
    if Assigned(FOnExportTable) then
      FOnExportTable(Self, FPdxTableList[C], C, FPdxTableList.Count);
    ExportTable(FPdxTableList[C], DestDir);
  end;

  // Se Exporta el contador de factura
  with TIniFile.Create(IncludeTrailingPathDelimiter(FPdxDatabase.Directory) +
     'settings.conf') do
  try
    with TFileStream.Create(IncludeTrailingPathDelimiter(DestDir) +
      'Settings' + sVCLubSQLExt, fmCreate) do
    try
      C := ReadInteger('FactSetttings', 'FactConta', 0);
      S := Format(sInsertInto, ['Settings', 'OptName, OptValue',
        '''FactCount'', ''' + IntToStr(C) + '''' ]);
      Write(PChar(S)^, Length(S));
    finally
      Free;
    end;
  finally
    Free;
  end;
end;

procedure TPdx2SQLConverter.ExportTable(const TableName, DestDir: string);

  function GetHeader: string;
  begin
     Result := '';
  end;

  function PdxField2SQLField(PdxField: string): string;
  begin
    Result := PdxField;
    if SameText(PdxField, 'E-mail') then
      Result := 'Email'
    else if SameText(PdxField, 'Fecha de nacimiento') then
      Result := 'Nacimiento'
    else if SameText(PdxField, 'Actor principal') then
      Result := 'Actor'
    else if SameText(PdxField, 'Año') then
      Result := 'Ano';
  end;

var
  PdxField: TField;
  ColumnNames, ColumnValues,
  SQLStatament: string;
  C, RecordCount: Integer;
  FileStream: TFileStream;

  procedure WriteToFile(const S: string);
  begin
    FileStream.Write(PChar(S)^, Length(S));
  end;

begin
  FPdxTable.Close;
  FPdxTable.TableName := TableName;
  FPdxTable.Open;
  RecordCount := FPdxTable.RecordCount;

  if RecordCount = 0 then
    Exit;
  
  FileStream := TFileStream.Create(IncludeTrailingPathDelimiter(DestDir) +
    ChangeFileExt(TableName, sVCLubSQLExt), fmCreate);
  try
    WriteToFile(GetHeader);

    ColumnNames := GetColNamesList(FPdxTable, True);

    WriteToFile(sSQLBeginTransaction + sLineBreak);
    FPdxTable.First;
    while not FPdxTable.Eof do
    begin
      ColumnValues := '';
      for C := 0 to FPdxTable.FieldCount - 1 do
      begin
        PdxField := FPdxTable.Fields[C];
        if (PdxField.FieldKind = fkData) and NotInRemovedFields(PdxField) then
        begin
          if SameText(ExtractFileName(FPdxTable.TableName), 'Alquiladas') and
              SameText(PdxField.FieldName, 'Id') then
            // Alquildas.Id es ahora un campo entero autoincrementado,
            // ya no se usa el hash MD5 como Id de la tabla Alquiladas  
            ColumnValues := ColumnValues + 'NULL'
          else
            ColumnValues := ColumnValues + GetFiledValueAsSQL(PdxField);
          if C <> FPdxTable.FieldCount - 1 then
            ColumnValues := ColumnValues + ColDelim;
        end;
      end;
      TrimLastColDelim(ColumnValues);
      SQLStatament := Format(sInsertInto,
        [TableName, ColumnNames, ColumnValues]) + sLineBreak;

      if Assigned(FOnExportRecord) then
        FOnExportRecord(Self, TableName, FPdxTable.RecNo,
          RecordCount, SQLStatament);

      WriteToFile(SQLStatament);
      FPdxTable.Next;
    end;
    WriteToFile(sSQLEndTransaction);
  finally
    FileStream.Free;
  end;
end;

end.
