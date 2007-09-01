unit ConvertSQLUtils;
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

{ Utilidades para convertir de datos a texto compatible con MySQL }

{ $Id: ConvertSQLUtils.pas,v 1.5 2007/08/29 00:45:16 ranametal Exp $ }

interface
uses
  Windows, SysUtils, DB;

const
  sScapetReturn = '$\r';
  sScapetNewLine = '$\n';
  InvalidCharsSQLLength = 3;
  InvalidSQLChars: array[1..InvalidCharsSQLLength] of string  =       ('''',    #13,   #10);
  ScapedInvalidSQLChars: array[1..InvalidCharsSQLLength] of string =  ('''''', sScapetNewLine, sScapetReturn);
  ColDelim = ', ';
  sStart1LineComment = '--';
  Start1LineCommentLength = Length(sStart1LineComment);

const
  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = 'yyyy-mm-dd hh:nn:ss';
  sVCLubSQLExt = '.vcsql';

  sInsertInto = 'INSERT INTO %s (%s) VALUES(%s);';

function RestoreNewLines(const S: string): string;
function ScapeInvalidSQLChars(const S: string): string; 
function GetFiledValueAsSQL(Field: TField): string;
function MyFloat2Str(const F: Double;
  DecimalSeparator: Char = '.'): string;
function Date2SQLDate(const Date: TDateTime): string;
function Time2SQLTime(const Date: TDateTime): string;
function DateTime2SQLDateTime(const Date: TDateTime): string;
procedure TrimLastColDelim(var S: string);
function GetColNamesList(DataSet: TDataSet;
  UseNotInRemovedFields: Boolean = False;
  TranslateOldFieldNames: Boolean = False): string;
function NotInRemovedFields(Field: TField): Boolean;
implementation

function NotInRemovedFields(Field: TField): Boolean;
begin
  Result := True;
  if (Field.DataType = ftBoolean) and
    (SameText(Field.FieldName, 'Selected') or
     SameText(Field.FieldName, 'MultaSelected'))then
       Result := False;
end;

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

function RestoreNewLines(const S: string): string;
begin
  Result := StringReplace(S, sScapetNewLine, #13, [rfReplaceAll]);
  Result := StringReplace(Result, sScapetReturn, #10, [rfReplaceAll]);
end;

function ScapeInvalidSQLChars(const S: string): string; overload;
var
  C: Integer;
begin
  Result := S;
  for C := 1 to InvalidCharsSQLLength do
    Result := StringReplace(Result, InvalidSQLChars[C],
      ScapedInvalidSQLChars[C], [rfReplaceAll]);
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

function GetColNamesList(DataSet: TDataSet;
  UseNotInRemovedFields: Boolean = False;
  TranslateOldFieldNames: Boolean = False): string;
var
  C: Integer;
  Field: TField;

  procedure AddColdelim;
  begin
      if C < DataSet.FieldCount - 1 then
        Result := Result + ColDelim;
  end;

  function TranslateFieldNameIfNeeded(PdxField: string): string;
  begin
    Result := PdxField;
    if TranslateOldFieldNames then
    begin
      if SameText(PdxField, 'E-mail') then
        Result := 'Email'
      else if SameText(PdxField, 'Fecha de nacimiento') then
        Result := 'Nacimiento'
      else if SameText(PdxField, 'Actor principal') then
        Result := 'Actor'
      else if SameText(PdxField, 'Año') then
        Result := 'Ano';
    end;
  end;


begin
  Result := '';
  for C := 0 to DataSet.FieldCount - 1 do
  begin
    Field := DataSet.Fields[C];
    if Field.FieldKind = fkData then
    begin
      if UseNotInRemovedFields then
      begin
        if NotInRemovedFields(Field) then
        begin
          Result := Result +  TranslateFieldNameIfNeeded(Field.FieldName);
          AddColdelim;
        end;
      end else
      begin
        Result := Result +  TranslateFieldNameIfNeeded(Field.FieldName);
        AddColdelim;
      end;
    end;
  end;
  TrimLastColDelim(Result);
end;

end.
