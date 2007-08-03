unit ConvertSQLUtils;

interface
uses
  Windows, SysUtils, DB;

const
  InvalidCharsSQLLength = 3;
  InvalidSQLChars: array[1..InvalidCharsSQLLength] of string  =       ('''',    #13,   #10);
  ScapedInvalidSQLChars: array[1..InvalidCharsSQLLength] of string =  ('''''', '#13', '#10');
  ColDelim = ', ';

const
  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = 'yyyy-mm-dd hh:nn:ss';

function ScapeInvalidSQLChars(const S: string;
  Reverse: Boolean = False): string;
function GetFiledValueAsSQL(Field: TField): string;
function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
function Date2SQLDate(const Date: TDateTime): string;
function Time2SQLTime(const Date: TDateTime): string;
function DateTime2SQLDateTime(const Date: TDateTime): string;
procedure TrimLastColDelim(var S: string);
implementation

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

function ScapeInvalidSQLChars(const S: string;
  Reverse: Boolean = False): string;
var
  C: Integer;
  OldStr, NewStr: string;
begin
  Result := S;
  for C := 1 to InvalidCharsSQLLength do
  begin
    if Reverse then
    begin
      OldStr := ScapedInvalidSQLChars[C];
      NewStr := InvalidSQLChars[C];
    end else
    begin
      OldStr := InvalidSQLChars[C];
      NewStr := ScapedInvalidSQLChars[C];
    end;
    Result := StringReplace(Result, OldStr, NewStr, [rfReplaceAll]);
  end;
end;

function GetFiledValueAsSQL(Field: TField): string;
begin
  if Field.IsNull then
    Result := 'NULL'
  else
  case Field.DataType of
    ftFloat, ftCurrency: Result := Format('''%s''', [MyFloat2Str(Field.AsFloat)]);
    ftBoolean:
       if Field.AsBoolean then
         Result :=  '''Y'''
       else
         Result :=  '''N''';
    ftDate:
      Result := Format('''%s''', [Date2SQLDate(Field.AsDateTime)]);
    ftTime:
      Result := Format('''%s''', [Time2SQLTime(Field.AsDateTime)]);
    ftDateTime, ftTimeStamp:
      Result := Format('''%s''', [DateTime2SQLDateTime(Field.AsDateTime)]);
  else
    Result := Format('''%s''',  [ScapeInvalidSQLChars(Field.AsString)]);
  end;
end;

function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
var
  FormatSettings: TFormatSettings;
begin
  GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
  FormatSettings.DecimalSeparator := DecimalSeparator;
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

end.
