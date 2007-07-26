unit PdxDataToSQLData;

interface
uses
  Windows, SysUtils, Classes, DB, DBTables;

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
begin
  for C := 0 to FPdxTableList.Count - 1 do
  begin
    if Assigned(FOnExportTable) then
      FOnExportTable(Self, FPdxTableList[C], C, FPdxTableList.Count);
    ExportTable(FPdxTableList[C], DestDir);
  end;
end;

procedure TPdx2SQLConverter.ExportTable(const TableName, DestDir: string);

const
  ColDelim = ', ';
  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = SSQLDateFormat + ' ' + SSQLTimeFormat;

  function Date2SQLDate(const Date: TDateTime): string;
  begin
    Result := FormatDateTime(SSQLDateFormat, Date);
  end;

  function Time2SQLTime(const Date: TDateTime): string;
  begin
    Result := FormatDateTime(SSQLTimeFormat, Date);
  end;

  function DateTime2SQLDateTime(const Date: TDateTime): string;
  begin
    Result := FormatDateTime(SSQLDateTimeFormat, Date);
  end;

  function MyFloat2Str(const F: Double): string;
  var
    FormatSettings: TFormatSettings;
  begin
    GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
    FormatSettings.DecimalSeparator := '.';
    Result := Format('%f', [F], FormatSettings);
  end;

  procedure TrimLastColDelim(var S: string);

    function HaveLastColDelim: Boolean;
    var
      Last: PChar;
    begin
      Result := False;
      if Length(S) >= Length(ColDelim) then
      begin
        Last := AnsiLastChar(S) - Length(ColDelim) + 1;
        Result := Last = ColDelim;
      end;
    end;

  begin
    if HaveLastColDelim then
      SetLength(S, Length(S) - Length(ColDelim));
  end;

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

  function NotInRemovedFields(Field: TField): Boolean;
  begin
    Result := True;
    if (Field.DataType = ftBoolean) and
      (SameText(Field.FieldName, 'Selected') or
       SameText(Field.FieldName, 'MultaSelected'))then
         Result := False;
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
    ChangeFileExt(TableName, '.vcsql'), fmCreate);
  try
    WriteToFile(GetHeader);
    
    ColumnNames := '';
    for C := 0 to FPdxTable.FieldCount - 1 do
    begin
      PdxField := FPdxTable.Fields[C];
      if (PdxField.FieldKind = fkData) and NotInRemovedFields(PdxField) then
      begin
        ColumnNames := ColumnNames + PdxField2SQLField(PdxField.FieldName);
        if C < FPdxTable.FieldCount - 1 then
          ColumnNames := ColumnNames + ColDelim;
      end;
    end;
    TrimLastColDelim(ColumnNames);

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
          if PdxField.IsNull then
            ColumnValues := ColumnValues + 'NULL'
          else
          case PdxField.DataType of
            ftFloat, ftCurrency: ColumnValues := ColumnValues + Format('''%s''', [MyFloat2Str(PdxField.AsFloat)]);
            ftBoolean:
               if PdxField.AsBoolean then
                 ColumnValues := ColumnValues +  '''Y'''
               else
                 ColumnValues := ColumnValues +  '''N''';
            ftDate:
              ColumnValues := ColumnValues + Format('''%s''', [Date2SQLDate(PdxField.AsDateTime)]);
            ftTime:
              ColumnValues := ColumnValues + Format('''%s''', [Time2SQLTime(PdxField.AsDateTime)]);
            ftDateTime, ftTimeStamp:
              ColumnValues := ColumnValues + Format('''%s''', [DateTime2SQLDateTime(PdxField.AsDateTime)]);
          else
            ColumnValues:= ColumnValues + Format('''%s''',
              [StringReplace(PdxField.AsString, '''', '''''', [rfReplaceAll])]);
          end;
          if C <> FPdxTable.FieldCount - 1 then
            ColumnValues := ColumnValues + ColDelim;
        end;
      end;
      TrimLastColDelim(ColumnValues);
      SQLStatament := Format('INSERT INTO %s (%s) VALUES(%s);',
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
