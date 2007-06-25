unit ExceptionHandler;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2005  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{ Manejador de errores y excepciones }

{ $Id: ExceptionHandler.pas,v 1.1 2007/06/20 23:05:38 ranametal Exp $ }

interface
uses
  SysUtils, Classes, Forms;

type
  EVClubSilentException = class(Exception);

  TExceptionHandler = class(TObject)
  private
    FSaveOnException: TExceptionEvent;
    procedure ApplicationException(Sender: TObject; E: Exception);
  public
    constructor Create;
    destructor Destroy; override;
  end;

var
  ExceptionHandlerObject: TExceptionHandler = nil;

const
  SLogDateFormat = 'dd/MM/yyyy hh:mm:ss AMPM';

procedure HandleException(Sender: TObject; E: Exception);
function ExceptionLogFileName: string;
procedure CreateExceptionLogFile;
procedure LogToFile(const S, FileName: string);
procedure RaiseSilentException(E: Exception);
implementation

procedure RaiseSilentException(E: Exception);
begin  
  raise EVClubSilentException.Create(E.ClassName + ': ' + E.Message);
end;

procedure LogToFile(const S, FileName: string);
var
  FileMode: Word;
  LogLine: string;
begin
  if FileExists(FileName) then
    FileMode := fmOpenWrite or fmShareDenyWrite
  else
    FileMode := fmCreate;
  with TFileStream.Create(FileName, FileMode) do
  try
    Seek(0, soFromEnd);
    LogLine := S + sLineBreak;
    Write(PChar(LogLine)^, Length(LogLine));
  finally
    Free;
  end;
end;

procedure HandleException(Sender: TObject; E: Exception);
var
  CurrentDateTime: TDateTime;

  procedure LogException;
  const
    SExceptionLogFormat = '%s %s %s "%s"';

    function GetMessage: string;
    begin
      Result := StringReplace(E.Message, #13, '#13', [rfReplaceAll]);
      Result := StringReplace(Result, #10, '#10', [rfReplaceAll]);
    end;

    function GetSenderName: string;
    begin
      if Sender <> nil then
      begin
        Result := Sender.ClassName;
        if Sender is TComponent then
          Result := TComponent(Sender).Name + ':' + Result;
      end else
        Result := 'NULL';
    end;

  var
    S: String;
  begin
    S := Format(SExceptionLogFormat, [FormatDateTime(SLogDateFormat, CurrentDateTime),
      GetSenderName, E.ClassName, GetMessage]);
    LogToFile(S, ExceptionLogFileName);
  end;

var
  ShowException: Boolean;
begin
  try
    CurrentDateTime := Now;
    ShowException := True;

  { No se por que pero en ciertas ocasiones al cerrar el programa tblAlquiladas
    lanza una EConvertError sin que aparentemente altere el funcionamiento del
    programa, solo se  muestra el incomodo mensaje de error. Lo que se hace aquí
    es ignorar esta excepción y no mostrar el mensaje, solo se loggea al
    registro silenciosamente.                                                  }

    { Ya no es cierto porque se usan los ZeosDBO en lugar de BDE }
    {if ((E is EConvertError) and (Sender is TZTable) and
      (TZTable(Sender).Name = 'tblAlquiladas')) then
        begin
          ShowException := False;
          E.Message := '*' + E.Message;
        end;}

{   También se usa EVClubSilentException para ignorar el mensaje de error y solo
    loggear el mensaje al registro. Esto es para errores comunes que lo único
    que hacen es incomodar al usuario con el mensaje de error.                 }
    if ShowException and (E is EVClubSilentException) then
      ShowException := False;

    if ShowException then
      Application.ShowException(E);

    LogException;
  except
    Application.ShowException(E);
  end;
end;

var
  FExceptionLogFileName: string = '';

function ExceptionLogFileName: string;
const
  SExceptionLogFileName = 'exception.log';
begin
  if FExceptionLogFileName = '' then
    FExceptionLogFileName := ExtractFilePath(ParamStr(0)) + SExceptionLogFileName;
  Result := FExceptionLogFileName;
end;

procedure CreateExceptionLogFile;
begin
  with TFileStream.Create(FExceptionLogFileName, fmCreate) do
    Free;
end;

{ TExeptionHandler }

procedure TExceptionHandler.ApplicationException(Sender: TObject;
  E: Exception);
begin
  HandleException(Sender, E);
end;

constructor TExceptionHandler.Create;
begin
  FSaveOnException := Application.OnException;
  Application.OnException := ApplicationException;
end;

destructor TExceptionHandler.Destroy;
begin
  Application.OnException := FSaveOnException;
  inherited Destroy;
end;

initialization
  try
    ExceptionHandlerObject := TExceptionHandler.Create;
  except
    // Imposible que ocurran excepciones aqui pero por si las moscas...
    FreeAndNil(ExceptionHandlerObject);
  end;
finalization
  try FreeAndNil(ExceptionHandlerObject); except end;
end.
