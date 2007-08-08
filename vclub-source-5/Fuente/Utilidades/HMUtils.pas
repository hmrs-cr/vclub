unit HMUtils;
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

{ Rutinas utilitarias variadas }

{ $Id: HMUtils.pas,v 1.14 2007/08/03 20:22:01 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Registry, StdCtrls, ExtCtrls, ComCtrls, ShellAPI, VClubConsts, CreateDB;

type
  EHMDateTimeException = class(Exception)
  private
    FCorrectDate: TDateTime;
  public
    property CorrectDate: TDateTime read FCorrectDate;
    constructor CreateDate(const Msg: string; const ACorrectDate: TDateTime);
  end;
  
const
  keyFolders = 'Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders\';

  // ID de las tablas cuande se restauran por la liena de comandos
  FotosTID = 10;

  mbPregunta = MB_ICONQUESTION or MB_YESNO;
  mbPreguntaDefBtn2 = mbPregunta or MB_DEFBUTTON2;
  mbPreguntaCancelar = MB_ICONQUESTION or MB_YESNOCANCEL;
  mbError = MB_ICONERROR or MB_OK;
  mbAtencion = MB_ICONEXCLAMATION or MB_OK;
  mbAtencionPregunta = MB_ICONEXCLAMATION or MB_YESNO;
  mbInformacion = MB_ICONINFORMATION or MB_OK;
  mbInfoPregunta = MB_ICONINFORMATION or MB_YESNO;

var
  IsWinNT, IsWinXP, IsWin2K: Boolean;
  IsWin95, IsWin98, IsWinME: Boolean;
  StartTickCount: DWORD;

var
  CheckWidth, CheckHeight: Integer;

  VClubTempDir: string;

//procedure InitFont(Ctrl: TWinControl);
Function SeleccionarFuente(Const Fuente: TFont): Boolean;
Function SeleccionarColor(Var AColor: TColor): Boolean;
Function PreguntaDlg(Const Msg: String; Flags: Integer = mbPregunta): Integer;
Function ErrorDlg(Const Msg: String; Flags: Integer = mbError): Integer;
Function AtencionDlg(Const Msg: String; Flags: Integer = mbAtencion): Integer;
Function InfoDlg(Const Msg: String; Flags: Integer = mbInformacion): Integer;
Function TextoEn(Const SubStr, S: String): Boolean;
Function MismoDir(Const S1, S2: String): Boolean;
//function RandStr(const Dig: Integer; Formato: String = ''): String;
//Function Strs: String;
Function DifDias(Const F1, F2: TDateTime; Const PermitirNegativo: Boolean = False): Integer;
Procedure NoNegativo(Var I: Integer);
Function EsNumero(Const S: String): Boolean;
Procedure CrearAccesoDirecto(Const Archivo, Parametros, GuardarEn,
  Desc: string);
procedure PrintStrings(const Strings: TStrings; const AFont: TFont = nil;
  const ToFileName: string = '');
Function Porcentaje(Const Numero: Extended; Const Porcentage: Double): Extended;
Function Aniversario(Const Fecha: TDate): Boolean;
Procedure Llamar(Const Nombre, Numero: String);
function SelectDirectory(const Caption: string; var Directory: string): Boolean;
Procedure DelayDeleteFile(Const FileName: String; Times: Byte);
Function TempPath: String;
procedure ExtraerRecurso(const ResName: String; ResType: PChar; const FileName: String);
procedure ExtraerIcono(const ResName: String; const FileName: String);
Procedure BorrarArchivos(const Dir: String);
Function TempFileName(const Path: String): String;
Function TempDir(const Borrar: Boolean = True): String;
function WinDir: String;
function UserName: String;
function SysDir: String;
Function IncPunto(const S: String): String;
Function GetShellFolder(Const Folder: String): String;
function StrToFloatDef(const S: String; Def: Extended): Extended;
function MyStrToFloat(const S: string): Extended;
function FormatNum(const Valor: Extended): String;
procedure SaveAsJpg(const SrcImg, DestJpg: String; const X, Y: Integer);

function InputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean;

Procedure Encrypt(Var Buffer; Const Size: Integer; Key: Word);
Procedure Decrypt(Var Buffer; Const Size: Integer; Key: Word);
Function EncryptStr(Const S: String; Key: Word): String;
Function DecryptStr(Const S: String; Key: Word): String;

function GetMsgFromTableId(const TableId: TVCTables): String;
function SeleccionarFecha(var Fecha: TDate): Boolean;

function MD5OfString(const Str: string): string;
function MD5OfBuffer(const Buffer; Len: Cardinal): string;

function MyDeleteFile(const FileName: String): Boolean;

function DiskSerie(Drive: Char = #0): DWord;

function VClubExePath: String;
function VClubWorkPath: string;

function FileOperation(const From, _To: String; const Operation: UINT; const
  Flags: FILEOP_FLAGS = 0): Boolean;

function ShellIconIndex(const FileName: String): Integer;
//procedure FixXPToolBarButtons(Component: TComponent);

procedure WriteSystemInfo(const FileName: string);

function SendWMCOPYMessage(Handle: HWND; msgID: DWord; Data: Pointer; Length: DWord): LResult;
function GetWMCOPYDataString(CopyDataStruct: PCopyDataStruct): string;

procedure InitRestoringData;
procedure EndRestoringData(const Succes: Boolean);

function ExecAndWait(const CommandLine: string; const ShowCmd: Integer;
  WaitTruly: Boolean = True): DWORD;
function MiliToStr(const Milli: Cardinal; const Ceros: Boolean = True) : String;
procedure DrawCheckBox(const ACanvas: TCanvas; const ARect: TRect; const Checked: Boolean);

procedure SetAnyFileAttry(const FileName: string);
procedure SetSysHidenFileAttry(const FileName: string);

// Calcula un hash de 32 bits (una alternativa al hash MD5 de 64 bits)
function GetCRC32(const Buf; BufSize: Cardinal): Longint;
function GetCurrentVersionInfo(const KeyName: string): string;

function ForceForegroundWindow(WindowHandle: HWND): Boolean;
procedure ErrorFatal(const ErrMsj: string = '');

function Date(Check4ValidDate: Boolean = True): TDateTime;
function Now(Check4ValidDate: Boolean = True): TDateTime;
implementation
uses
  UPrinsipal, UModulo, Consts, SysConst, HMConsts, ActiveX,
  ComObj, ShlObj, Printers, DB, ZDataSet, Jpeg, IniFiles, UInputQuery, UWaitFrm,
  USeleccionarFecha, MD5, UOpciones, URestore, PermUtils, HMRegistry,
  InstanceControl, Themes, DateUtils;



{ EHMDateTimeException }

constructor EHMDateTimeException.CreateDate(const Msg: string;
  const ACorrectDate: TDateTime);
begin
  inherited Create(Msg);
  FCorrectDate := ACorrectDate;
end;

const
  sLastDate = 'LastDate';
  sLastDateNew = 'LastDateNew';
  sLastTickCount = 'LastTickCount';
  sDisableDateChecking = 'DisableDateChecking';

const
  MilliSecRangeDiff = 5 * 60 * 1000 { 5 minitos };

function SetSystemDateTime(const ADate: TDateTime): Boolean;
var
  SysTime: TSystemTime;
begin
  with SysTime do
    DecodeDateTime(ADate, wYear, wMonth, wDay, wHour, wMinute,
      wSecond, wMilliseconds);
  Result := SetLocalTime(SysTime);
end;

procedure RaiseDateTimeException(const ErrMsj: string;
  const ADate: TDateTime);
begin
  raise EHMDateTimeException.CreateDate(Format(ErrMsj,
    [FormatDateTime(LongDateFormat + ' ' + LongTimeFormat, ADate)]), ADate);
end;

function SpanOfMilliSecs(const ANow, AThen: Cardinal): Cardinal;
begin
  if ANow < AThen then
    Result := AThen - ANow
  else
    Result := ANow - AThen;
end;

var
  DisableDateChecking: Boolean;

procedure InternalCheckValidDate(const aDate: TDateTime);

  procedure UpdateRegDates;
  begin
    Reg.WriteDateTime(sLastDateNew, aDate);
    Reg.WriteInteger(sLastTickCount, GetTickCount);
    Reg.WriteDateTime(sLastDate, aDate);
  end;

var
  LastDate, LastDateNew: TDateTime;
  R, DateDiff, TickDiff, LastTickCount: Cardinal;
begin
  if DisableDateChecking then
    Exit;

  LastDate := Reg.ReadDateTime(sLastDate, 0);
  if LastDate = 0 then
  begin
    UpdateRegDates;
    Exit;
  end;

  { Chekea por atraso en fecha }
  if (LastDate > aDate) then
    RaiseDateTimeException('Se detectó un cambio en la fecha. La fecha ' +
      'actual es más antigua a la fecha real por favor restaure la fecha a su valor correcto. ' +
        'Su valor correcto es: %s', LastDate);

  { Checkea por adelanto en fecha }
  LastTickCount := Reg.ReadInteger(sLastTickCount, 0);
  LastDateNew := Reg.ReadDateTime(sLastDateNew, LastDate);
  if LastTickCount > 0 then
  begin
    TickDiff := GetTickCount - LastTickCount;
    DateDiff := MilliSecondsBetween(aDate, LastDateNew);
    R := SpanOfMilliSecs(TickDiff, DateDiff);
    if R > MilliSecRangeDiff then
      RaiseDateTimeException('Se detectó un cambio en la fecha. La fecha ' +
      'actual es más reciente que la fecha real por favor restaure la fecha a su valor correcto. ' +
        'Su valor correcto es: %s', LastDate);
  end;
  UpdateRegDates;
  //ShowMessage(IntToStr(R));
end;

procedure CheckValidDate(var ADate: TDateTime);
begin
  try
    InternalCheckValidDate(aDate);
  except
    on E: EHMDateTimeException do
    begin
      if PreguntaDlg(E.Message + sLineBreak + sLineBreak +
        '¿Desea que HM VClub haga el ajuste de fecha automaticamente?') = mrYes then
      begin
        if SetSystemDateTime(E.CorrectDate) then
          ADate := SysUtils.Now
        else
          raise Exception.Create('No se pudo restaurar la fecha y hora.');
      end else
        raise;
    end else
      raise;
  end;
end;

function Date(Check4ValidDate: Boolean = True): TDateTime;
begin
  Result := SysUtils.Now;
  if Check4ValidDate then
    CheckValidDate(Result);
  Result := Trunc(Result);
end;

function Now(Check4ValidDate: Boolean = True): TDateTime;
begin
  Result := SysUtils.Now;
  if Check4ValidDate then
    CheckValidDate(Result);
end;

procedure ErrorFatal(const ErrMsj: string = '');
var
  S: string;
begin
  if ErrMsj <> '' then
    S := ErrMsj + slineBreak + sLineBreak + SErrorFatal
  else
    S := SErrorFatal;
  ErrorDlg(S);
  Halt(1);
end;

function ForceForegroundWindow(WindowHandle: HWND): Boolean;
var
  CurWnd: HWND;
begin
  CurWnd := GetForegroundWindow;
  Result := False;
  if GetWindowThreadProcessId(CurWnd, nil) <> GetCurrentThreadId then
  begin
    AttachThreadInput(GetWindowThreadProcessId(CurWnd, nil),
      GetCurrentThreadId, True);
    Result := SetForegroundWindow(WindowHandle);
    AttachThreadInput(GetWindowThreadProcessId(CurWnd, nil),
      GetCurrentThreadId, False);
  end;
end;

// Rutinas para cacular un hash de 32 bits
// tomado de Inno Setup (c)2004 Jordan Russell
// http://jrsoftware.org/
var
  CRC32TableInited: BOOL;
  CRC32Table: array[Byte] of Longint;

procedure InitCRC32Table;
var
  CRC: Longint;
  I, N: Integer;
begin
  for I := 0 to 255 do begin
    CRC := I;
    for N := 0 to 7 do begin
      if Odd(CRC) then
        CRC := (CRC shr 1) xor Longint($EDB88320)
      else
        CRC := CRC shr 1;
    end;
    Crc32Table[I] := CRC;
  end;
end;

function UpdateCRC32(CurCRC: Longint; const Buf; BufSize: Cardinal): Longint;
var
  P: ^Byte;
begin
  if not CRC32TableInited then begin
    InitCRC32Table;
    InterlockedExchange(Integer(CRC32TableInited), Ord(True));
  end;
  P := @Buf;
  while BufSize <> 0 do begin
    CurCRC := CRC32Table[Lo(CurCRC) xor P^] xor (CurCRC shr 8);
    Dec(BufSize);
    Inc(P);
  end;
  Result := CurCRC;
end;

function GetCRC32(const Buf; BufSize: Cardinal): Longint;
begin
  Result := UpdateCRC32(Longint($FFFFFFFF), Buf, BufSize) xor Longint($FFFFFFFF);
end;

{$WARNINGS OFF}
procedure SetSysHidenFileAttry(const FileName: string);
begin
  FileSetAttr(FileName, faSysFile or faHidden);
end;

procedure SetAnyFileAttry(const FileName: string);
begin
  FileSetAttr(FileName, FileGetAttr(FileName) and
    not (SysUtils.faSysFile or SysUtils.faHidden or SysUtils.faReadOnly));
end;
{$WARNINGS ON}

procedure DrawCheckBox(const ACanvas: TCanvas; const ARect: TRect; const Checked: Boolean);
var
  uState: UINT;
  ElementDetails: TThemedElementDetails;
begin
   if ThemeServices.ThemesEnabled then
   begin
    if Checked then
      ElementDetails := ThemeServices.GetElementDetails(tbCheckBoxCheckedNormal)
    else
      ElementDetails := ThemeServices.GetElementDetails(tbCheckBoxUncheckedNormal);
    ThemeServices.DrawElement(ACanvas.Handle, ElementDetails, ARect);
  end else
  begin
    uState := DFCS_BUTTONCHECK;
    if Checked then
      uState := uState or DFCS_CHECKED;
    DrawFrameControl(ACanvas.Handle, ARect, DFC_BUTTON, uState)
  end;
end;

function MiliToStr(const Milli: Cardinal; const Ceros: Boolean = True) : String;
var
  Horas, Segundos, Minutos : Cardinal;
begin
  Segundos := Milli div 1000;
  Minutos :=  Segundos div 60;
  Horas := Minutos div 60;
  Minutos := Minutos mod 60;
  Segundos := Segundos mod 60;
  if Ceros then
    Result := Format('%.2d:%.2d:%.2d', [Horas, Minutos, Segundos])
  else
    Result := Format('%.2d:%.2d', [Minutos, Segundos]);
end;

function ExecAndWait(const CommandLine: string; const ShowCmd: Integer;
  WaitTruly: Boolean = True): DWORD;
var
  StartupInfo: TStartupInfo;
  ProcessInfo: TProcessInformation;
begin
  FillChar(StartupInfo, SizeOf(TStartupInfo), 0);
  StartupInfo.cb := SizeOf(TStartupInfo);
  StartupInfo.dwFlags := STARTF_USESHOWWINDOW;
  StartupInfo.wShowWindow := ShowCmd;
  if not CreateProcess(nil, PChar(CommandLine), nil, nil, False, 0, nil, nil,
    StartupInfo, ProcessInfo) then RaiseLastOSError;
  CloseHandle(ProcessInfo.hThread);
  if WaitTruly then
  begin                          
    repeat
       GetExitCodeProcess(ProcessInfo.hProcess, Result);
       Sleep(128);
    until Result <> STILL_ACTIVE;
    CloseHandle(ProcessInfo.hProcess);
  end else
    Result := ProcessInfo.hProcess;
end;

procedure InitRestoringData;
var
  C : Integer;
begin
  for C := 0 to Screen.FormCount - 1 do
    Screen.Forms[C].Enabled := False;
  if Assigned(Modulo) then
    Modulo.DisableAllControls;
  if Assigned(VC2MainForm) then
    VC2MainForm.UpdStd(SRestaurando2);
  Screen.Cursor := crHourGlass;
  InitWaitForm(SRestoringDataCaption, SWaitWhileRestoringData, 'RESPICON');
end;


procedure EndRestoringData(const Succes: Boolean);
var
  C: Integer;
begin
  EndWaitForm;
  Screen.Cursor := crDefault;
  for C := 0 to Screen.FormCount - 1 do
    Screen.Forms[C].Enabled := True;
  if Assigned(VC2MainForm) then
    VC2MainForm.UpdStd('');
  if Assigned(Modulo) then
  begin
    Modulo.EnableAllControls;
    Modulo.RefreshAllDataSets;
    if Succes then
      InfoDlg(SRestoreDone);
  end;
end;

function GetWMCOPYDataString(CopyDataStruct: PCopyDataStruct): string;
begin
  with CopyDataStruct^ do
    SetString(Result, PChar(lpData), cbData);
end;

function SendWMCOPYMessage(Handle: HWND; msgID: DWord; Data: Pointer; Length: DWord): LResult;
var
  CopyDataStruct: TCopyDataStruct;
begin
  CopyDataStruct.dwData := msgID;
  CopyDataStruct.cbData := Length;
  CopyDataStruct.lpData := Data;
  Result := SendMessage(Handle, WM_COPYDATA, wParam(Application.Handle),
    lParam(@CopyDataStruct));
end;

function GetVerInfo(const De: String; App: String = ''): String;
{Se pueden pedir los siguientes datos:
  CompanyName
  FileDescription
  FileVersion
  InternalName
  LegalCopyright
  OriginalFilename
  ProductName
  ProductVersion  }
Type
  PaLeerBuffer = Array [0..MAX_PATH] of Char;
Var
  Size, Size2 : DWord;
  Pt, Pt2     : Pointer;
  Idioma      : String;
Begin
  if App = '' then
    App := ParamStr(0);

  Result := '';
  Size := GetFileVersionInfoSize(PChar(App), Size2);
  if Size > 0 then
  begin
    GetMem(Pt, Size);
    try
      GetFileVersionInfo(PChar(App), 0, Size, Pt);
      {Obtenemos la cadena de translacion, requerida para obtener el resto
           de datos del Versioninfo}
      VerQueryValue(Pt, '\VarFileInfo\Translation', Pt2, Size2);
      Idioma := IntToHex(DWord(Pt2^), 8);
      {Le damos la vuelta (Es windows, que quieres...}
      Idioma := Copy(Idioma, 5, 4) + Copy(Idioma, 1, 4);
      {Pedimos la info requerida...}
      VerQueryValue(Pt, Pchar('\StringFileInfo\' +  Idioma + '\' + De),
        Pt2, Size2);

      if Size2 > 0 then
         Result := Copy(PaLeerBuffer(Pt2^), 1, Size2)
    finally
      FreeMem(Pt);
    end;
  end;
end;

function GetCurrentVersionInfo(const KeyName: string): string;
var
 SubKey: string;
begin
 with TRegistry.Create do
 try
   RootKey := HKEY_LOCAL_MACHINE;
   if Win32Platform = VER_PLATFORM_WIN32_NT then
     SubKey := 'SOFTWARE\Microsoft\Windows NT\CurrentVersion'
   else
     SubKey := 'SOFTWARE\Microsoft\Windows\CurrentVersion';
   try
     if OpenKeyReadOnly(SubKey) then
       Result := ReadString(KeyName)
     else
       Result := '';
   except
     Result := '';
   end;
 finally
   Free;
 end;
end;

procedure WriteSystemInfo(const FileName: string);

  function GetConditionalSymbols: string;
  begin
    Result := '' +
      {$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}
        'VCLUB_CUSTOM_BUILD_VIDEO_CENTRO,' +
      {$ENDIF}
      {$IFDEF VCLUB_BACK_DOOR}
        'VCLUB_BACK_DOOR,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_SYNEDIT}
        'VCLUB_USE_SYNEDIT,' +
      {$ENDIF}
      {$IFDEF VCLUB_NEW_SYNEDIT}
        'VCLUB_NEW_SYNEDIT,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_TOOLS}
        'VCLUB_USE_TOOLS,' +
      {$ENDIF}
      {$IFDEF VCLUB_VCL_GROUPBOX}
        'VCLUB_VCL_GROUPBOX,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_ESTADISTICAS}
        'VCLUB_USE_ESTADISTICAS,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_SUPERUSER}
        'VCLUB_USE_SUPERUSER,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_INIFILES}
        'VCLUB_USE_INIFILES,' +
      {$ENDIF}
      {$IFDEF VCLUB_OFFICIAL_BUILD}
        'VCLUB_OFFICIAL_BUILD,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_INDY}
        'VCLUB_USE_INDY,' +
      {$ENDIF}
      {$IFDEF VCLUB_USE_UK}
        'VCLUB_USE_UK,' +
      {$ENDIF}
(*      {$IFDEF }
        ',' +
      {$ENDIF}
      {$IFDEF }
        ',' +
      {$ENDIF}
      {$IFDEF }
        ',' +
      {$ENDIF}*)
      '';
  end;

   function FormatBytes(const Bytes: DWORD): string;
   begin
     Result := Format('%d - [%dMB]', [Bytes, (Bytes div 1024) div 1024]);
   end;

var
  P, Env: PChar;
  TickCount: DWord;
  Rc, C: Integer;
  VarName, VarVal: string;
  MemoryStatus : TMemoryStatus;
const
   PlataformIdStr: array[VER_PLATFORM_WIN32s..VER_PLATFORM_WIN32_NT] of string =
     ('WIN32s', 'WIN32_WINDOWS', 'WIN32_NT');
   BootModes: array[0..2] of string = ('Normal', 'Fail-Safe', 'Fail-Safe-Network');
   SOsInfoSec = 'OSInfo';
   SEnviroment = 'Enviroment';
   SDataInfo = 'DataInfo';
   SVClubInfoSec = 'ProgramInfo';
   sMySQLInfoSec = 'MySQLInfo';
   SMemInfoSec = 'MemInfo';
begin
  with TIniFile.Create(FileName) do
  try
    WriteString(SOsInfoSec, 'Win32Platform', PlataformIdStr[Win32Platform]);
    WriteString(SOsInfoSec, 'VersionNumber', Format('%d.%d.%d', [Win32MajorVersion,
      Win32MinorVersion, Win32BuildNumber]));
    WriteString(SOsInfoSec, 'Win32CSDVersion', Win32CSDVersion);
    WriteString(SOsInfoSec, 'ProductName', GetCurrentVersionInfo('ProductName'));
    WriteString(SOsInfoSec, 'RegisteredOwner', GetCurrentVersionInfo('RegisteredOwner'));
    WriteString(SOsInfoSec, 'RegisteredOrganization', GetCurrentVersionInfo('RegisteredOrganization'));
    WriteString(SOsInfoSec, 'WinDir', WinDir);
    WriteString(SOsInfoSec, 'SysDir', SysDir);
    WriteString(SOsInfoSec, 'UserName', UserName);
    WriteBool(SOsInfoSec, 'IsUserAdmin', IsAdminLoggedOn);
    WriteBool(SOsInfoSec, 'IsPowerUser', IsPowerUserLoggedOn);
    WriteString(SOsInfoSec, 'DateTime', DateTimeToStr(Now));
    WriteString(SOSInfoSec, 'BootMode', BootModes[GetSystemMetrics(SM_CLEANBOOT)]);
    WriteInteger(SOSInfoSec, 'MonitorCount', Screen.MonitorCount);
    WriteInteger(SOSInfoSec, 'ScreenX', Screen.Width);
    WriteInteger(SOSInfoSec, 'ScreenY', Screen.Height);

    TickCount := GetTickCount;
    WriteString(SOSInfoSec, 'TickCount', Format('%d - [%s]', [TickCount, MiliToStr(TickCount)]));

    MemoryStatus.dwLength := SizeOf(TMemoryStatus);
    GlobalMemoryStatus(MemoryStatus);
    with MemoryStatus do
    begin
      WriteInteger(SMemInfoSec, 'MemoryLoad', dwMemoryLoad);
      WriteString(SMemInfoSec, 'TotalPhys', FormatBytes(dwTotalPhys));
      WriteString(SMemInfoSec, 'AvailPhys', FormatBytes(dwAvailPhys));
      WriteString(SMemInfoSec, 'TotalPageFile', FormatBytes(dwTotalPageFile));
      WriteString(SMemInfoSec, 'AvailPageFile', FormatBytes(dwAvailPageFile));
      WriteString(SMemInfoSec, 'TotalVirtual', FormatBytes(dwTotalVirtual));
      WriteString(SMemInfoSec, 'AvailVirtual', FormatBytes(dwAvailVirtual));
    end;


     Env := GetEnvironmentStrings;
     try
       P := Env;
       repeat
         VarName := Copy(P, 1, Pos('=', P) - 1);
         if VarName = '' then
           VarName := 'NONAME';
         VarVal := Copy(P, Pos('=', P) + 1, MAXINT);
         if VarVal = '' then
           VarVal := 'NOVAL';
         WriteString(SEnviroment, VarName, VarVal);
         Inc(P, StrLen(P) + 1);
       until P^ = #0;
     finally
       FreeEnvironmentStrings(Env);
     end;

    if Modulo <> nil then
    begin
      for C := 0 to Modulo.ComponentCount - 1 do
        if Modulo.Components[C] is TZTable then
        with TZTable(Modulo.Components[C]) do
        begin
          WriteString(SDataInfo, TableName,
            Format('%d [%d]', [Ord(Active), Modulo.GetRecordCount(TableName)]));
        end;
      for C := 0 to Modulo.ComponentCount - 1 do
        if Modulo.Components[C] is TDataSet then
        with TDataSet(Modulo.Components[C]) do
        begin
          if Active then Rc := RecordCount else Rc := 0;
          WriteString(SDataInfo, Name,
            Format('%d [%d]', [Ord(Active), Rc]));
        end;
    end;

    WriteString(SVClubInfoSec, 'ProductName', NombreProd);
    WriteString(SVClubInfoSec, 'ProductVersion', Version);
    WriteString(SVClubInfoSec, 'FileVersion', GetVerInfo('FileVersion'));
    if Modulo <> nil then
      WriteString(SVClubInfoSec, 'DataDir', Modulo.DatabaseDirectory)
    else
      WriteString(SVClubInfoSec, 'DataDir', SValorNoAccesible);
    WriteString(SVClubInfoSec, 'WorkPath', VClubWorkPath);
    WriteString(SVClubInfoSec, 'ExeName', ParamStr(0));
{$WARNINGS OFF}
    WriteString(SVClubInfoSec, 'CommandLine', CmdLine);
{$WARNINGS ON}
    WriteString(SVClubInfoSec, 'CustomBuildOwner', SCustomBuild);
    TickCount := GetTickCount - StartTickCount;
    WriteString(SVClubInfoSec, 'TickCount', Format('%d - [%s]', [TickCount, MiliToStr(TickCount)]));

    WriteString(SVClubInfoSec, 'ConditionalSymbols', GetConditionalSymbols);

    WriteString(sMySQLInfoSec, 'HostName', Modulo.DBConnection.HostName);
    WriteString(sMySQLInfoSec, 'UserName', Modulo.DBConnection.User);
    WriteString(sMySQLInfoSec, 'DataBaseName', Modulo.DBConnection.Database);
    UpdateFile;
  finally
    Free;
  end;
end;


(*procedure FixXPToolBarButtons(Component: TComponent);
var
  X, C: Integer;
begin
{$IFDEF VCLUB_USE_THEME_MANAGER}
  if not UseThemeManager then
{$ENDIF}
  begin
    if not IsWinXP then Exit;
    // Esto es para arreglar un "bug" en los botones de la barra de heramientas que
    // es causado por la VCL cuando se usa en WinXP
    for C := 0 to Component.ComponentCount - 1 do
      if Component.Components[C] is TToolbar then
      with TToolbar(Component.Components[C]) do
      for X := 0 to ButtonCount - 1 do
      begin
        // Si el boton tiene el estilo tbsDropDown y se quita csCaptureMouse por
        // algun estraño motivo no se ejecuta el evento OnClick del boton.
        if Buttons[X].Style <> tbsDropDown then
          Buttons[X].ControlStyle := Buttons[X].ControlStyle - [csCaptureMouse];
      end;
  end;
end; *)


function ShellIconIndex(const FileName: String): Integer;
var
  SHInfo: TSHFileInfo;
begin
  if FileExists(FileName) then
    SHGetFileInfo(PChar(FileName), 0, SHInfo, SizeOf(TSHFileInfo), SHGFI_SYSICONINDEX)
  else
    SHGetFileInfo(PChar(FileName), FILE_ATTRIBUTE_NORMAL, SHInfo, SizeOf(TSHFileInfo),
       SHGFI_SYSICONINDEX or SHGFI_USEFILEATTRIBUTES);
  Result := SHInfo.iIcon;
end;

{function CommonAppDataDir: string;

  function GetPath: String;
  const
    CSIDL_COMMON_APPDATA = $0023;
    CSIDL_FLAG_CREATE = $8000;
    SHGFP_TYPE_CURRENT = 0;
  var
    SHFolderDLLHandle: THandle;
    Buf: array[0..MAX_PATH-1] of Char;
    SHGetFolderPathFunc: function(hwndOwner: HWND; nFolder: Integer;
      hToken: THandle; dwFlags: DWORD; pszPath: PAnsiChar): HRESULT; stdcall;
  begin
    Result := WinDir;
    SHFolderDLLHandle := SafeLoadLibrary('shfolder.dll', SEM_NOOPENFILEERRORBOX);
    try
      if (SHFolderDLLHandle = 0) then Exit;
      @SHGetFolderPathFunc := GetProcAddress(SHFolderDLLHandle, 'SHGetFolderPathA');
      if SUCCEEDED(SHGetFolderPathFunc(0, CSIDL_COMMON_APPDATA or CSIDL_FLAG_CREATE,
         0, SHGFP_TYPE_CURRENT, Buf)) then  Result := Buf
    finally
      if SHFolderDLLHandle <> 0 then
        FreeLibrary(SHFolderDLLHandle);
    end;
  end;
begin
  try
    if IsWinNT then
      Result := GetPath
    else
      Result := WinDir;
  except
    Result := WinDir;
  end;
end;}

function FileOperation(const From, _To: String; const Operation: UINT; const
  Flags: FILEOP_FLAGS = 0): Boolean;
var
  FileOp: TSHFileOpStruct;
begin
    EnableWindow(Application.Handle, False);
    try
      FillChar(FileOp, SizeOf(TSHFileOpStruct), 0);
      if Screen.ActiveCustomForm <> nil then
        FileOp.Wnd := Screen.ActiveCustomForm.Handle
      else
        FileOp.Wnd := Application.Handle;
      FileOp.fFlags := Flags;
      FileOp.wFunc := Operation;
      FileOp.pFrom := PChar(From+#0);
      FileOp.pTo := PChar(_To+#0);
      Result := (ShellAPI.SHFileOperation(FileOp) = 0) and (not FileOp.fAnyOperationsAborted);
    finally
      EnableWindow(Application.Handle, True);
    end;
end;


function MyDeleteFile(const FileName: String): Boolean;
begin
{$WARNINGS OFF}
  FileSetAttr(FileName, faAnyFile);
  Result := DeleteFile(FileName);
  if Result then Exit;
  FileSetAttr(FileName, 0);
{$WARNINGS ON}  
  Result := DeleteFile(FileName);
end;

function MD5OfString(const Str: string): string;
begin
  Result := MD5DigestToString(MD5Buf(PChar(Str)^, Length(Str)));
end;

function MD5OfBuffer(const Buffer; Len: Cardinal): string;
begin
  Result := MD5DigestToString(MD5Buf(Buffer, Len));
end;

function SeleccionarFecha(var Fecha: TDate): Boolean;
begin
  with TSeleccionarFechaFrm.Create(Application) do
  try
    MonthCalendar1.Date := Fecha;
    Result := ShowModal = mrOk;
    if Result then
      Fecha := MonthCalendar1.Date;
  finally
    Free;
  end;
end;

function GetMsgFromTableId(const TableId: TVCTables): String;
begin
  Result := '';
  case TableId of
    vctClientes: Result := SResClientes;
    vctPeliculas: Result := SResPelis;
    vctAlquiladas: Result := SResAlqui;
    vctConta: Result := SResConta;
    vctAutoriza: Result := SResAutoriza;
    vctVistas: Result := SResVistas;
    vctDeudas: Result := SResDeudas;
    vctFormatos: Result := SResFormatos;
  else
    if Ord(TableId) = FotosTID then
       Result := sResFotos
  end;
end;

Function EncryptStr(Const S: String; Key: Word): String;
Begin
  Result := S;
  Encrypt(PChar(Result)^, Length(S), Key);
end;

Function DecryptStr(Const S: String; Key: Word): String;
Begin
  Result := S;
  Decrypt(PChar(Result)^, Length(S), Key);
end;


Const
   C1 = 1235;
   C2 = 3219;


Procedure Encrypt(Var Buffer; Const Size: Integer; Key: Word);
Var
  A1, A2: PChar;
  I: Integer;
Begin
  GetMem(A1, Size);
  GetMem(A2, Size);
  try
    Move(Buffer, A1^, Size);
    For I := 0 to Size - 1 do
    Begin
      A2[I] := Char(Byte(A1[I]) xor (Key shr 8));
      Key := (Byte(A2[I]) + Key) * C1 + C2;
    end;
    Move(A2^, Buffer, Size);
  finally
    FreeMem(A1);
    FreeMem(A2);
  end;
end;

Procedure Decrypt(Var Buffer; Const Size: Integer; Key: Word);
Var
  A1, A2: PChar;
  I: Integer;
Begin
  GetMem(A1, Size);
  GetMem(A2, Size);
  try
    Move(Buffer, A1^, Size);
    For I := 0 to Size - 1 do
    Begin
      A2[I] := Char(Byte(A1[I]) xor (Key shr 8));
      Key := (Byte(A1[I]) + Key) * C1 + C2;
    end;
    Move(A2^, Buffer, Size);
  finally
    FreeMem(A1);
    FreeMem(A2);
  end;
end; 

function InputQuery(const ACaption, Prompt: String; var S: String;
  const PasswordChar: Char = #0): Boolean;
begin
  with TInputQueryFrm.Create(Application) do
  try
    Edit1.Text := S;
    Edit1.PasswordChar := PasswordChar;
    Caption := ACaption;
    Label1.Caption := Prompt;
    Result := ShowModal = mrOK;
    if Result then S := Edit1.Text;
  finally
    Free;
  end;
end;

procedure SaveAsJpg(const SrcImg, DestJpg: String; const X, Y: Integer);
var
  Picture: TPicture;
  Bmp: TBitmap;
  Jpg: TJPEGImage;
begin
    Bmp := TBitmap.Create;
    try
      Picture := TPicture.Create;
      try
        Picture.LoadFromFile(SrcImg);
        if (X < Picture.Width) or (Y < Picture.Height) then
        begin
          Bmp.Width := X;
          Bmp.Height := Y;
        end else
        begin
          Bmp.Width := Picture.Width;
          Bmp.Height := Picture.Height;
        end;
        Bmp.Canvas.StretchDraw(Bmp.Canvas.ClipRect, Picture.Graphic);
      finally
        Picture.Free;
      end;
      Jpg := TJPEGImage.Create;
      try
        Jpg.CompressionQuality := 60;
        Jpg.Assign(Bmp);
        Jpg.SaveToFile(DestJpg);
      finally
        Jpg.Free;
      end;
    finally
      Bmp.Free;
    end;
end;

function FormatNum(const Valor: Extended): String;
begin
  Result := FloatToStrF(Valor, ffCurrency, 15, CurrencyDecimals);
end;

function MyStrToFloat(const S: string): Extended;
var
  FormatSettings: TFormatSettings;
  StartChar, LastChar: PChar;
begin
  if S = '' then
  begin
    Result := 0;
    Exit;
  end;
  
  GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
  FormatSettings.DecimalSeparator := '.';
  // Localisa el primer caracter  que no sea un digito numerico
  // Esto con tal de "adivinar" cual es el caracter usado como
  // punto decimal
  StartChar := PChar(S);
  LastChar := AnsiLastChar(S);
  if LastChar <> nil then
    while LastChar <> StartChar do
    begin
      if not (LastChar^ in ['0'..'9']) then
      begin
        FormatSettings.DecimalSeparator := LastChar^;
        Break;
      end;
      Dec(LastChar);
    end;
  Result := StrToFloat(S, FormatSettings);
end;

function StrToFloatDef(const S: String; Def: Extended): Extended;
begin
  if not TextToFloat(PChar(S), Result, fvExtended) then
    Result := Def;
end;

Function GetShellFolder(Const Folder: String): String;
Begin
  With TRegistry.Create do
  Try
    RootKey := HKEY_CURRENT_USER;
    if OpenKeyReadOnly(keyFolders) then
      Result := ReadString(Folder) else Result := '';
  Finally
    Free;
  end;
end;

const STmpPref = 'VC4';

Function TempDir(const Borrar: Boolean = True): String;
Var
  Buf: Array[0..MAX_PATH] of Char;
begin
  GetTempFileName(PChar(TempPath), STmpPref, 0, Buf);
  if Borrar then DeleteFile(Buf);
  Result := ChangeFileExt(Buf, '');
  ForceDirectories(Result);
end;

function UserName: String;
var
  Buf: array[0..255] of Char;
  BufSize: DWORD;
begin
  BufSize := SizeOf(Buf);
  if GetUserName(Buf, BufSize) then
    Result := Buf
  else
    Result := '';
end;

function WinDir: String;
begin
  SetLength(Result, MAX_PATH);
  SetLength(Result, GetWindowsDirectory(PChar(Result), MAX_PATH));
end;

function SysDir: String;
begin
  SetLength(Result, MAX_PATH);
  SetLength(Result, GetSystemDirectory(PChar(Result), MAX_PATH));
end;

Function TempFileName(const Path: String): String;
Var
  Buf: Array[0..MAX_PATH] of Char;
begin
   GetTempFileName(PChar(Path), STmpPref, 0, Buf);
   Result := Buf;
end;

procedure BorrarArchivos(const Dir: String);
var
  F: TSearchRec;
  Found: Integer;
Begin
  Found := FindFirst(IncludeTrailingPathDelimiter(Dir) + '*.*', faAnyFile, F);
  while Found = 0 do
  begin
    if (F.Name <> '.') and (F.Name <> '..') then
      DeleteFile(IncludeTrailingPathDelimiter(Dir) + F.Name);
    Found := FindNext(F);
  end;
  FindClose(F);
end;

procedure ExtraerRecurso(const ResName: String; ResType: PChar; const FileName: String);
Var
  ResStr: TResourceStream;
Begin
  ResStr := TResourceStream.Create(HInstance, ResName, ResType);
  try
    with TFileStream.Create(FileName, fmCreate) do
    try
      CopyFrom(ResStr, 0);
    finally
      Free;
    end;
  finally
    ResStr.Free;
  end;
end;

procedure ExtraerIcono(const ResName: String; const FileName: String);
begin
  with TIcon.Create do
  try
    Handle := LoadIcon(HInstance, PChar(ResName));
    SaveToFile(FileName);
  finally
    Free;
  end;
end;

Function TempPath: String;
Begin
  SetLength(Result, MAX_PATH);
  SetLength(Result, GetTempPath(MAX_PATH, PChar(Result)));
end;

Procedure DelayDeleteFile(Const FileName: String; Times: Byte);
Begin
  while (not DeleteFile(FileName)) and (Times > 0) do
  Begin
    Sleep(250);
    Dec(Times);
  end;
end;

 { Para evitar el uso de 'FileCtrl' copié las tres funciones y el resultado fue
   3K menos en el ejecutable!!!}

function SelectDirCB(Wnd: HWND; uMsg: UINT; lParam, lpData: LPARAM): Integer stdcall;
begin
  if (uMsg = BFFM_INITIALIZED) and (lpData <> 0) then
    SendMessage(Wnd, BFFM_SETSELECTION, Integer(True), lpdata);
  result := 0;
end;

function SelectDirectory(const Caption: string; var Directory: string): Boolean;
const
  BIF_UAHINT = $100;
  BIF_NONEWFOLDERBUTTON = $200;
  BIF_NEWDIALOGSTYLE = $0040;
var
  WindowList: Pointer;
  BrowseInfo: TBrowseInfo;
  Buffer: PChar;
  ItemIDList: PItemIDList;
  ShellMalloc: IMalloc;
  CurFrm: TForm;
begin
  Result := False;
  if not DirectoryExists(Directory) then
    Directory := '';
  FillChar(BrowseInfo, SizeOf(BrowseInfo), 0);
  if (ShGetMalloc(ShellMalloc) = S_OK) and (ShellMalloc <> nil) then
  begin
    Buffer := ShellMalloc.Alloc(MAX_PATH);
    try
      with BrowseInfo do
      begin
        CurFrm := Screen.ActiveForm;
        if Assigned(CurFrm) then
          hwndOwner := CurFrm.Handle
        else
          hwndOwner := Application.Handle;
        pidlRoot := nil;
        pszDisplayName := Buffer;
        lpszTitle := PChar(Caption);
        ulFlags := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE or BIF_UAHINT;
        if Directory <> '' then
        begin
          lpfn := SelectDirCB;
          lParam := Integer(PChar(Directory));
        end;
      end;
      WindowList := DisableTaskWindows(0);
      try
        ItemIDList := ShBrowseForFolder(BrowseInfo);
      finally
        EnableTaskWindows(WindowList);
      end;
      Result :=  ItemIDList <> nil;
      if Result then
      begin
        ShGetPathFromIDList(ItemIDList, Buffer);
        ShellMalloc.Free(ItemIDList);
        Directory := Buffer;
      end;
    finally
      ShellMalloc.Free(Buffer);
    end;
  end;
end; 

Procedure Llamar(Const Nombre, Numero: String);
Type
  ELlamada = Exception;

Var
  Tapi: THandle;
  C: Cardinal;
  Num: String;
  TapiRequestMakeCall: Function (lpszDestAddress, lpszAppName,
      lpszCalledParty, lpszComment: LPCSTR): DWORD; stdcall;

  Procedure Error(Const Msg: String);
  Begin
    Raise ELlamada.Create(Msg);
  end;

Begin
  Num := '';
  Tapi := LoadLibrary('TAPI32.DLL');
  if Tapi = 0 then Error(SNoTapi);
  Try
    TapiRequestMakeCall := GetProcAddress(Tapi, 'tapiRequestMakeCall');
    if @TapiRequestMakeCall = nil then Error(SNoFunc);

    For C := 1 to Length(Numero) do
      if EsNumero(Numero[C]) then Num := Num + Numero[C];

    TapiRequestMakeCall(PChar(Num), nil, PChar(Nombre), nil);
  Finally
    FreeLibrary(Tapi);
  end;
end;

Function Aniversario(Const Fecha: TDate): Boolean;
Var
  Nada, Mes, Dia, CMes, CDia: Word;
Begin
  DecodeDate(Date, Nada, Mes, Dia);
  DecodeDate(Fecha, Nada, CMes, CDia);
  Result := (CMes = Mes) and (CDia = Dia);
end;



Function Porcentaje(Const Numero: Extended; Const Porcentage: Double): Extended;
Begin
  Result := Porcentage * (Numero / 100);
end;

procedure PrintStrings(Const Strings: TStrings; Const AFont: TFont = nil;
  const ToFileName: string = '');
var
  TF: Text;
  C: Integer;
Begin
  if AFont <> nil then
    Printer.Canvas.Font := AFont;
  if ToFileName <> '' then
    AssignFile(TF, ToFileName)
  else
    AssignPrn(TF);
  Try
    ReWrite(TF);
    For C := 0 to Strings.Count - 1 do
     WriteLn(TF, Strings[C]);
  Finally
    CloseFile(TF);
  end;
  if ToFileName <> '' then
    ShellExecute(0, nil, PChar(ToFileName), nil, nil, SW_NORMAL);
end;

Procedure CrearAccesoDirecto(Const Archivo, Parametros, GuardarEn,
  Desc: string);
var
  Objeto: IUnknown;
  UnSlink: IShellLink;
  FicheroP: IPersistFile;
  WFichero: WideString;
begin
  if not DirectoryExists(ExtractFileDir(GuardarEn)) then
    ForceDirectories(ExtractFileDir(GuardarEn));
  Objeto := CreateComObject(CLSID_ShellLink);
  UnSlink := Objeto as IShellLink;
  FicheroP := Objeto as IPersistFile;
  with UnSlink do
    begin
      SetArguments(PChar(Parametros));
      SetPath(PChar(Archivo));
      SetWorkingDirectory(PChar(ExtractFilePath(Archivo)));
      SetDescription(PChar(Desc));
    end;
  WFichero := ChangeFileExt(GuardarEn, '.lnk');
  FicheroP.Save(PWChar(WFichero), False);
end;


  (*$HINTS OFF*)
Function EsNumero(Const S: String): Boolean;
Var
  Error, N: Integer;
Begin
  Val(S, N, Error);
  Result := Error = 0;
end;
  (*$HINTS ON*)

Procedure NoNegativo(Var I: Integer);
Begin
  if I < 0 then I := 0;
end;

Function DifDias(Const F1, F2: TDateTime; Const PermitirNegativo: Boolean = False): Integer;
Begin
  Result := DateTimeToTimeStamp(F1).Date - DateTimeToTimeStamp(F2).Date;
  if not PermitirNegativo then NoNegativo(Result);
end;

{Function Strs: String;
Var
  C: Byte;
Begin
  Result := '';
  For C := 255 Downto 1 do
    Result := Result + Char(C);
end;

function RandStr(const Dig: Integer; Formato: String = ''): String;
var
  C, N: Integer;
begin
  if Formato = '' then
    Formato := Strs;
  SetLength(Result, Dig);
  Randomize;
  for C := 1 to Length(Result) do
  begin
    N := Random(Length(Formato));
    if N = 0 then N := Length(Formato);
    Result[C] := Formato[N];
  end;
end;}

function MismoDir(const S1, S2: String): Boolean;
begin
 Result := AnsiSameText(S1, S2);
end;


Function TextoEn(Const SubStr, S: String): Boolean;
Begin
  Result := Pos(UpperCase(SubStr), UpperCase(S)) > 0;
end;

Function IncPunto(const S: String): String;
begin
  Result := S;
  if (Result <> '') and (not(AnsiLastChar(Result)^ in SignPunt)) then
   Result := Result + '.';
end;

function InternalMessageBox(const Msg, Title: string; Flags: Integer): Integer;
begin
  Screen.Cursor := crDefault;
  Result := Application.MessageBox(PChar(Msg), PChar(Title), Flags);
end;

function PreguntaDlg(Const Msg: String; Flags: Integer = mbPregunta): Integer;
begin
  Result := InternalMessageBox(Msg, SMsgDlgConfirm, Flags);
end;

function ErrorDlg(Const Msg: String; Flags: Integer = mbError): Integer;
begin
  Result := InternalMessageBox(Msg, SMsgDlgError, Flags);
end;

function AtencionDlg(Const Msg: String; Flags: Integer = mbAtencion): Integer;
begin
  Result := InternalMessageBox(Msg, SMsgDlgWarning, Flags);
end;

function InfoDlg(Const Msg: String; Flags: Integer = mbInformacion): Integer;
begin
  Result := InternalMessageBox(Msg, SMsgDlgInformation, Flags);
end;

function SeleccionarFuente(const Fuente: TFont): Boolean;
begin
  with TFontDialog.Create(nil) do
  try
    Font.Assign(Fuente);
    Result := Execute;
    if Result then Fuente.Assign(Font);
  finally
    Free;
  end;
end;

Function SeleccionarColor(Var AColor: TColor): Boolean;
Begin
  With TColorDialog.Create(nil) do
  Try
    Color := AColor;
    Result := Execute;
    if Result then AColor := Color;
  Finally
    Free;
  end;
end;

function DiskSerie(Drive: Char = #0): DWord;
var
  N: Cardinal;
begin
  if Drive = #0 then Drive := ParamStr(0)[1];
  GetVolumeInformation(PChar(Drive + ':\'), nil, 0, @Result, N, N, nil, 0);
end;

//*******
var FVClubWorkPath: string = '';
function VClubWorkPath: string;

  function GetVClubWorkPath: string;
  begin
    Result := ReadXOption(SOWorkDir, '');
    if (Result = '') or (not DirectoryExists(Result)) then
      Result := VClubExePath;
    Result := IncludeTrailingPathDelimiter(Result);
  end;

begin
  if FVClubWorkPath = '' then
    FVClubWorkPath := GetVClubWorkPath;
  Result := FVClubWorkPath;
end;

var FVClubExePath: String = '';
function VClubExePath: String;
begin
  if FVClubExePath = '' then
    FVClubExePath := ExtractFilePath(ParamStr(0));
  Result := FVClubExePath;
end;

procedure GetCheckWidth;
begin
  with TBitmap.Create do
  try
    Handle := LoadBitmap(0, PChar(32759));
    CheckWidth := Width div 4;
    CheckHeight := Height div 3;
  finally
    Free;
  end;
end;

initialization
  StartTickCount := GetTickCount;
  try
    Reg.WriteInteger(sLastTickCount, StartTickCount);
    Reg.WriteDateTime(sLastDateNew, SysUtils.Now);
    DisableDateChecking := Reg.ReadBool(sDisableDateChecking,
    {$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}False{$ELSE}True{$ENDIF});
  except { NADA } end;
  IsWinNT := (Win32Platform = VER_PLATFORM_WIN32_NT);
  IsWinXP := IsWinNT and ((Win32MajorVersion > 5) or ((Win32MajorVersion = 5)
    and (Win32MinorVersion >= 1)));
  IsWin2K := IsWinNT and (Win32MajorVersion = 5) and (Win32MinorVersion = 0);
  IsWin95 := (not IsWinNT) and (Win32MajorVersion = 4) and (Win32MinorVersion = 0);
  IsWin98 := (not IsWinNT) and (Win32MajorVersion = 4) and (Win32MinorVersion in [1, 10]);
  IsWinME := (not IsWinNT) and (Win32MajorVersion = 4) and (Win32MinorVersion in [9, 90]);
  GetCheckWidth;
  VClubTempDir := TempDir;
finalization
try
  if DirectoryExists(VClubTempDir) then
  begin
    FileOperation(VClubTempDir, '', FO_DELETE, FOF_SILENT or FOF_NOCONFIRMATION);
  end;
except end
end.
