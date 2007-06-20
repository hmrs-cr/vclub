unit InstanceControl;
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


{ Control de instancias }

{ $Id: InstanceControl.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface
uses
  Windows, Messages, SysUtils, Classes, Controls, Forms, VClubConsts;

var
  InstForm: TObject = nil;
  ApplicationRunning: Boolean = False;

const
  SShutDownDone = 'ShutDownDone';
  SCrashCount = 'CrashCount';

function AppCorriendo(const AbortOnMultInst: Boolean): Boolean;
function CheckShutDownDone: Boolean;
procedure SetShutDownDone(const Value: Boolean);
procedure RunDBRebuilder;
implementation
uses
 HMConsts,  HMUtils, UModulo, UPrinsipal, UWaitFrm, URestore, UOpciones, HMRegistry;

procedure RunDBRebuilder;
var
  CommandLine: String;
begin
  CommandLine := '"' + ExtractFilePath(ParamStr(0)) + 'Reconstructor.exe" /ac';
  ExecAndWait(CommandLine, SW_NORMAL);
end;

type
  TInstCtrl = class(TObject)
  private
    FHandle: HWnd;
    FObjectInstance: Pointer;
    procedure WndProc(var Msg: TMessage);
  public
    constructor Create;
    destructor Destroy; override;
  end;

var
  WinClass: TWndClass = (
    style: 0;
    lpfnWndProc: @DefWindowProc;
    cbClsExtra: 0;
    cbWndExtra: 0;
    hInstance: 0;
    hIcon: 0;
    hCursor: 0;
    hbrBackground: 0;
    lpszMenuName: nil;
    lpszClassName: nil);


constructor TInstCtrl.Create;
var
  TempClass: TWndClass;
begin
{$WARNINGS OFF}
  FObjectInstance := MakeObjectInstance(WndProc);
{$WARNINGS ON}
  WinClass.lpszClassName := PChar(HMAppInstCtrlClassName);
  if not GetClassInfo(HInstance, WinClass.lpszClassName, TempClass) then
  begin
    WinClass.hInstance := HInstance;
    Windows.RegisterClass(WinClass);
  end;
  FHandle := CreateWindow(WinClass.lpszClassName, PChar(HMAppInstCtrlTitle),
    WS_POPUP or WS_CAPTION or WS_CLIPSIBLINGS, GetSystemMetrics(SM_CXSCREEN) div 2,
    GetSystemMetrics(SM_CYSCREEN) div 2, 0, 0, 0, 0, HInstance, nil);
  SetWindowLong(FHandle, GWL_WNDPROC, Longint(FObjectInstance));
end;

destructor TInstCtrl.Destroy;
begin
  if IsWindow(FHandle) then
    DestroyWindow(FHandle);
{$WARNINGS OFF}
  if Assigned(FObjectInstance) then
    FreeObjectInstance(FObjectInstance);
{$WARNINGS ON}    
end;

procedure TInstCtrl.WndProc(var Msg: TMessage);

  procedure RestoreApp;
  begin
    if IsIconic(Application.Handle) then
      Application.Restore
    else begin
      Application.BringToFront;
      ForceForegroundWindow(Application.Handle);
    end;
  end;

var
  CopyDataStruct: PCopyDataStruct;
begin
  case Msg.Msg of
    HM_RESTAURAR:
      RestoreApp;

    WM_CLOSE:
      if Assigned(Application.MainForm)  then
        Application.MainForm.Close;

    HM_ABORTAPP:
      Application.Terminate;

    HM_INIT_RESTORE_DATA:
      InitRestoringData;

    HM_RESTORING_TABLE:
      UpdateWaitForm(GetMsgFromTableId(Msg.WParam));

    HM_END_RESTORE_DATA:
      EndRestoringData(True);

    WM_COPYDATA:
    begin
      RestoreApp;
      CopyDataStruct := PCopyDataStruct(Msg.LParam);
      case CopyDataStruct^.dwData of
        wmcopySecondInstCmds:
          ParseCommandLine(GetWMCOPYDataString(CopyDataStruct));
        wmcopyShowRestoreForm:
          ShowRestoreForm(GetWMCOPYDataString(CopyDataStruct));
      end;
    end;
  end;
end;

function AppCorriendo(const AbortOnMultInst: Boolean): Boolean;
var
  InstCtrlHandle: HWND;
  Cmds: TStrings;
  C: Integer;
begin
   InstCtrlHandle := FindWindow(PChar(HMAppInstCtrlClassName),
     PChar(HMAppInstCtrlTitle));
   Result := IsWindow(InstCtrlHandle);
   if Result and AbortOnMultInst then
   begin
      PostMessage(InstCtrlHandle, HM_RESTAURAR, 0,  0);
      Cmds := TStringList.Create;
      try
        for C := 1 to ParamCount do
          Cmds.Add(ParamStr(C));
        SendWMCOPYMessage(InstCtrlHandle, wmcopySecondInstCmds, PChar(Cmds.Text),
          Length(Cmds.Text));
      finally
        Cmds.Free;
      end;
   end else
     if InstForm = nil then InstForm := TInstCtrl.Create;
end;

function CheckShutDownDone: Boolean;
begin
  Result := False;
  try
    Result := Reg.ReadBool(SShutDownDone, True);
    Reg.WriteBool(SShutDownDone, False);
    if not Result then
    begin
      Reg.WriteInteger(SCrashCount, Reg.ReadInteger(SCrashCount, 0) + 1);
      if (AtencionDlg(SNoShutDownDone, mbAtencionPregunta) = mrYes) then
        RunDBRebuilder;
    end;
  except
    Application.HandleException(Application);
  end;
end;

procedure SetShutDownDone(const Value: Boolean);
begin
  try
    Reg.WriteBool(SShutDownDone, Value);
  except
    Application.HandleException(Application);
  end;
end;

initialization
finalization
  try
    if ApplicationRunning then
      SetShutDownDone(True);
    FreeAndNil(InstForm);
  except
  end;
end.
