unit UOnlineUpdate;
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
                                
{ $Id: UOnlineUpdate.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

{$I Config.inc}       

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, VClubConsts;

type
  TOnlineUpdateFrm = class(TForm)
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    StaticText3: TStaticText;
    Edit1: TEdit;
    Edit2: TEdit;
    StaticText4: TStaticText;
    DonloadBtn: TButton;
    ChangesBtn: TButton;
    Button3: TButton;
    Panel1: TPanel;
    Label2: TLabel;
    IconImg: TImage;
    Bevel1: TBevel;
    Label3: TLabel;
    Label4: TLabel;
    procedure Go2URL(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  private
    procedure HMCloseUpdateWindow(var Msg: TMessage); message HM_CLOSE_UPDATE_WINDOW;
    procedure HMShowUpdateWindow(var Msg: TMessage); message HM_SHOW_UPDATE_WINDOW;
  public
    { Public declarations }
  end;

  TConnectionType = (ctDontConnect, ctAutoConnect, ctAsk4Connection);

var
  OnlineUpdateFrm: TOnlineUpdateFrm;

const
{$IFDEF VCLUB_USE_INDY}
  HTTPClientId = 'Indy';
{$ELSE}
  HTTPClientId = 'WinInet';
{$ENDIF}
  sAgentName = 'Mozilla/3.0 (compatible; ' + 'HM VClub ' + Version +
    ' ' + SCustomBuildID + '; ' + HTTPClientId + ')';

procedure CheckForUpdate(const ConnectionType: TConnectionType = ctAutoConnect);
procedure CheckForUpdateNewProc(const ConnectionType: TConnectionType = ctAutoConnect);
function ConnectionType2Str(const ConnectionType: TConnectionType): string;
function Str2ConnectionType(const S: string): TConnectionType;
function UpdateWindowExists(const AMessage: UINT = 0): Boolean;
implementation

{$R *.dfm}

{$IF VerPreRelease > '0'}
  {$MESSAGE WARN 'Compilando con VerPreRelease > 0'}
{$IFEND}

uses
{$IFDEF VCLUB_USE_INDY}
  IdHTTP,
{$ELSE}
  WinInet,
{$ENDIF}
  HMConsts, HMUtils, ShellAPI, UPrinsipal, UWaitFrm, TypInfo, HMRegistry;

procedure CheckOnlineUpdateEnabled;
begin
  if ReadXOption('OnlineUpdateDisabled', '0') = '1' then
  begin
    //ErrorDlg(sOnlineUpdateDisabled);
    Abort;
  end;
end;

function UpdateWindowExists(const AMessage: UINT = 0): Boolean;
var
  Handle: HWND;
begin
  Handle := FindWindow(sUpdateFormClassName, nil);
  Result := IsWindow(Handle);
  if Result and (AMessage <> 0) then
    SendMessage(Handle, AMessage, 0, 0);
end;

procedure CheckForUpdateNewProc(const ConnectionType: TConnectionType = ctAutoConnect);
begin
  if not UpdateWindowExists(HM_SHOW_UPDATE_WINDOW) then
  begin
    CheckOnlineUpdateEnabled;
    ExecAndWait(Format('"%s" /CheckForUpdate %s',
      [ParamStr(0), ConnectionType2Str(ConnectionType)]), SW_NORMAL, False);
  end;
end;

function ConnectionType2Str(const ConnectionType: TConnectionType): string;
begin
  Result := GetEnumName(TypeInfo(TConnectionType), Ord(ConnectionType));
end;

function Str2ConnectionType(const S: string): TConnectionType;
begin
  Result := TConnectionType(GetEnumValue(TypeInfo(TConnectionType), S));
end;

var
  SayYes2Question: Boolean;

function DownloadFileToStream(const sURL: string; Stream: TStream;
  const ConnectionType: TConnectionType): DWord;
var
  IsConnected: Boolean;

  function GetAgentName: string;
  const
    sMacroShit = 'Microsoft';
  begin
    Result := sAgentName +  ' ' +  Trim(StringReplace(GetCurrentVersionInfo('ProductName'),
     sMacroShit, '',  [rfReplaceAll, rfIgnoreCase]));
  end;

  function CheckIfConnectedAndAskIfNot: Boolean;
  begin
    Result := True;
    if (not IsConnected) then
    begin
       SayYes2Question := (PreguntaDlg(SAsk4UpdateConnection) = mrYes);
       Result := SayYes2Question;
     end;
  end;

{$IFDEF VCLUB_USE_INDY}
begin
  with TIdHTTP.Create(nil) do
  try
    Result := 0;

    IsConnected := Connected;
    case ConnectionType of
      ctDontConnect: if not IsConnected then
                     Exit;
      ctAutoConnect: { NADA };
      ctAsk4Connection: if not CheckIfConnectedAndAskIfNot then
                         Exit;
    end;

    Result := Stream.Size;
    Request.UserAgent := GetAgentName;
    Get(sURL, Stream);
    Result := Stream.Size - Result;
  finally
    Free;
  end;
end;
{$ELSE}

  procedure CheckValidHandle(const InternetHandle: HINTERNET);
  begin
    if not Assigned(InternetHandle) then
      Abort;
  end;

  procedure CloseHandle(const InternetHandle: HINTERNET);
  begin
    if Assigned(InternetHandle) then
      InternetCloseHandle(InternetHandle);
  end;

const
  BuffSize = 512;
var
  InternetHandle, UrlHandle: HINTERNET;
  Buffer: array[0..BuffSize] of Byte;
  Flags, BytesRead: DWord;
begin
  Result := 0;

  IsConnected := InternetGetConnectedState(@Flags, 0);
  case ConnectionType of
    ctDontConnect: if not IsConnected then
                     Exit;
    ctAutoConnect: { NADA };
    ctAsk4Connection: if not CheckIfConnectedAndAskIfNot  then
                         Exit;
  end;

  if InternetAttemptConnect(0) <> ERROR_SUCCESS then
    Abort;

  InternetHandle := nil;
  UrlHandle := nil;
  try
    InternetHandle := InternetOpen(PChar(GetAgentName), INTERNET_OPEN_TYPE_PRECONFIG,
      nil, nil, 0);
    CheckValidHandle(InternetHandle);

    UrlHandle := InternetOpenUrl(InternetHandle, PChar(sURL), nil, 0,
      INTERNET_FLAG_RELOAD, 0);
    CheckValidHandle(UrlHandle);

    repeat
      FillChar(Buffer, BuffSize, 0);
      InternetReadFile(UrlHandle, @Buffer, BuffSize, BytesRead);
      if BytesRead > 0 then
      begin
        Stream.Write(Buffer, BytesRead);
        Result := Result + BytesRead;
      end;
    until BytesRead = 0;
  finally
    CloseHandle(UrlHandle);
    CloseHandle(InternetHandle);
  end;
end;
{$ENDIF}

procedure DownloadFileToStringList(const sURL: string; Strings: TStrings;
  const ConnectionType: TConnectionType);
var
  MemStream: TMemoryStream;
  I: Integer;
begin
  Screen.Cursor := crHourGlass;
  MemStream := TMemoryStream.Create;
  try
    I := DownloadFileToStream(sURL, MemStream, ConnectionType);
    if I = 0 then
      Abort;
    MemStream.Position := 0;
    Strings.LoadFromStream(MemStream);
  finally
    MemStream.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure CheckForUpdate(const ConnectionType: TConnectionType = ctAutoConnect);

  function GetURL: string;
  const
    sURL = '?vermay=%s&vermin=%s&verrev=%s&prerelease=%s&custombuild=%s';
  begin
    Result := UpdateURL + Format(sURL, [VerMayor, VerMinor, VerRevision,
      VerPrerelease, SCustomBuildID]);
  end;

const
{$IFDEF VCLUB_DEBUG}
  DebugDownloadURL = 'http://localhost/download.php';
{$ENDIF}

  sMustUpdate = 'MustUpdate';
    sMustUpdateNo = 'No';
    sMustUpdateYes = 'Yes';

  sVerMay = 'VerMay';
  sVerMin = 'VerMin';
  sVerRev = 'VerRev';
  sVersion = 'Version';
  sDownloadURL = 'DownloadURL';
var
  Strings: TStrings;
  S: string;
begin
  CheckOnlineUpdateEnabled;
  Application.CreateForm(TOnlineUpdateFrm, OnlineUpdateFrm);
  try
    try
      if VC2MainForm <> nil then
        VC2MainForm.UpdStd(SSearchUpdate);
      Strings := TStringList.Create;
      try
        DownloadFileToStringList(GetURL, Strings, ConnectionType);

        if Strings.Text = '' then
          Abort;

        S := Strings.Values[sMustUpdate];
        if S = '' then
          Abort;

        if SameText(S, sMustUpdateYes) then
        begin
          OnlineUpdateFrm.Edit1.Text := VClubConsts.Version;
          OnlineUpdateFrm.Edit2.Text := Strings.Values[sVersion];
          OnlineUpdateFrm.DonloadBtn.Hint := Strings.Values[sDownloadURL];
          OnlineUpdateFrm.ChangesBtn.Hint := ChangesURL;

{$IFDEF VCLUB_DEBUG}
          OnlineUpdateFrm.DonloadBtn.Hint := DebugDownloadURL;
{$ENDIF}

          if (OnlineUpdateFrm.DonloadBtn.Hint = '') or (OnlineUpdateFrm.Edit2.Text = '') then
            Abort;

          OnlineUpdateFrm.ShowModal;
        end else
          if (ConnectionType = ctAutoConnect) or
            ((ConnectionType = ctAsk4Connection) and SayYes2Question) then
          begin
            SendMessage(OnlineUpdateFrm.Handle, HM_SHOW_UPDATE_WINDOW, 0, 0);
            InfoDlg(SNoNewVersion);
          end;
      finally
        Strings.Free;
      end;
    except
      if (ConnectionType = ctAutoConnect) or
        ((ConnectionType = ctAsk4Connection) and SayYes2Question) then
      begin
        SendMessage(OnlineUpdateFrm.Handle, HM_SHOW_UPDATE_WINDOW, 0, 0);
        ErrorDlg(SCantDownloadVerInfo);
      end;
    end;
  finally
    FreeAndNil(OnlineUpdateFrm);
  end;
  if VC2MainForm <> nil then
    VC2MainForm.UpdStd('');
end;

procedure TOnlineUpdateFrm.Go2URL(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(TButton(Sender).Hint), nil, nil, SW_NORMAL);
  Application.Minimize;
end;

procedure TOnlineUpdateFrm.FormCreate(Sender: TObject);
begin
  IconImg.Picture.Icon.Handle := LoadIcon(HInstance, 'WORLD');
  if Application.MainForm = nil then
    Application.Title := Caption;
end;

procedure TOnlineUpdateFrm.FormShow(Sender: TObject);
begin
  ForceForegroundWindow(Application.Handle);
end;

procedure TOnlineUpdateFrm.HMCloseUpdateWindow(var Msg: TMessage);
begin
  Application.Terminate;
end;

procedure TOnlineUpdateFrm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.WinClassName := sUpdateFormClassName;
end;

procedure TOnlineUpdateFrm.HMShowUpdateWindow(var Msg: TMessage);
begin
  if IsIconic(Application.Handle) then
    Application.Restore
  else
  begin
    Application.BringToFront;
    FormShow(Self);
  end;
end;

end.
