unit UCopia;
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

{ Manejo de copias de seguridad de la base de datos, así como también restauración de datos }

{ $Id: UCopia.pas,v 1.11 2007/08/04 00:41:16 ranametal Exp $ }


interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Buttons, StdCtrls, ComCtrls, HMUtils, ActnList, DB,
  ZDataSet, UModulo;

type
  TCopiaFrm = class(TForm)
    PagCtrl: TPageControl;
    pagCopiar: TTabSheet;
    pagRestaurar: TTabSheet;
    pagInformacion: TTabSheet;
    GroupBox1: TGroupBox;
    CClientes: TCheckBox;
    CPeliculas: TCheckBox;
    CAlquiladas: TCheckBox;
    CopiarBtn: TButton;
    RestaurarBtn: TButton;
    GroupBox2: TGroupBox;
    RClientes: TCheckBox;
    RPeliculas: TCheckBox;
    RAlquiladas: TCheckBox;
    Label3: TLabel;
    FechasLst: TListView;
    TblsList: TListBox;
    Label4: TLabel;
    Ayuda: TButton;
    Button1: TButton;
    Label5: TLabel;
    Bevel1: TBevel;
    GroupBox3: TGroupBox;
    DirDestino: TEdit;
    DirDestBtn: TButton;
    GroupBox4: TGroupBox;
    ComprimidosChk: TCheckBox;
    GroupBox5: TGroupBox;
    ResAutoCopy: TCheckBox;
    GroupBox6: TGroupBox;
    DirFont: TEdit;
    DirFontBtn: TButton;
    CIngresos: TCheckBox;
    ActionList1: TActionList;
    ConfigCmd: TAction;
    CHistorial: TCheckBox;
    RHistorial: TCheckBox;
    RIngresos: TCheckBox;
    NewGroupBox2: TGroupBox;
    AgregarChk: TRadioButton;
    ReplaseChk: TRadioButton;
    CopiarStatusBar: TStatusBar;
    RestaurarStatusBar: TStatusBar;
    TblsRestList: TListBox;
    StaticText1: TLabel;
    Bevel2: TBevel;
    RDeudas: TCheckBox;
    CDeudas: TCheckBox;
    CopyImagesChk: TCheckBox;
    RestoreFotosChk: TCheckBox;
    procedure ResAutoCopyClick(Sender: TObject);
    procedure acCopiarExecute(Sender: TObject);
    procedure acRestaurarExecute(Sender: TObject);
    procedure DirDestBtnClick(Sender: TObject);
    procedure DirFontBtnClick(Sender: TObject);
    procedure PagCtrlChange(Sender: TObject);
    procedure EnableCopiarBtn(Sender: TObject);
    procedure EnableRestaurarBtn(Sender: TObject);
    procedure AyudaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ConfigCmdExecute(Sender: TObject);
  private
    FTablasRestauradas: String;
    CopilerFileName, SaveDir: String;
    Function Copiar(const Dir: String): Boolean;
    Procedure CopiarComprimido;
    function Restaurar(const Dir: String): Boolean;
    procedure WriteRegData;
    function GetMode: TRestoreMode;
  public
    { Public declarations }
  end;


Const
   SUltimaM = 'Respaldo|UltimaManual';
   SUltimaA = 'Respaldo|UltimaAuto';
   SCopiadas = 'Respaldo|Copiadas';
   SRestauradas = 'Respaldo|Restauradas';
//   SRespDir = 'Respaldo|RespDir';
   SAutoRespDir = 'Respaldo|AutoRespDir';
   SDirM = 'Respaldo|DirCM';
   SCopyDir = 'Respaldo|RespDir2';
   SFondDir = 'Respaldo|FontDir';
   SOrgDir = 'Respaldo|OrgDir';
   SUltimaRestore = 'Respaldo|UltamaRestore';
   SResCompData = 'Respaldo|ResCompData';
   SCompData = 'Respaldo|CompData';
   SRespCompiler = 'Respaldo|Compiler';
   SRespParams = 'Respaldo|Params';
   SDefaultRespCmd = '/O"[LOG_FILE]" /DEF="[EXE_FILE]" ' +
    '/DI="[ICON]" /DF="[DATE]" /DT="[TABLES]" /X"SetCompressor bzip2" "[SCRIPT_FILE]"';

procedure VerCopiaSeg;
procedure UpdateTableCheckBoxState(CheckBox: TCheckBox;
  const DatabaseName, TableName: String);
function CheckDangerRestore(const RestoreAlquiladas: Boolean; const RestoreDeudas: Boolean;
  const BatchMode: TRestoreMode): Boolean;
procedure UpdateRestoreReg(const Origen, TblRestauradas: String);
procedure RestoreFotos(const FromDir: string);
implementation

uses UPrinsipal, HMConsts, UOpciones, ShellAPI, URespCompConfig,
  USeguridad, HMRegistry, VClubConsts, UClientesVistaForm,
  UPeliculasVistaForm, UClientesAdicional, UProgressGUI, UWaitFrm,
  ConvertSQLUtils;

{$R *.dfm}

procedure RestoreFotos(const FromDir: string);
begin
  if DirectoryExists(FromDir) then
  begin
    ForceDirectories(Modulo.ImagesPath);
    FileOperation(IncludeTrailingPathDelimiter(FromDir) + '*.*',
      Modulo.ImagesPath, FO_COPY, FOF_NOCONFIRMATION or FOF_NOCONFIRMMKDIR or FOF_SILENT);
    // Se actualiza la vista de las imagenes
    if ClientesVistaFormCurInst <> nil then
      ClientesVistaFormCurInst.CargarFoto;
    if PeliculasVistaFormCurInst <> nil then
      PeliculasVistaFormCurInst.CargarFoto;
    if ClientesAdicionalFrm <> nil then
      ClientesAdicionalFrm.CargarFoto;
  end;
end;

procedure UpdateRestoreReg(const Origen, TblRestauradas: String);
begin
  Reg.WriteDateTime(SUltimaRestore, Now);
  Reg.WriteString(SOrgDir, Origen);
  if SameText(ExtractFileExt(Origen), '.exe') then
    Reg.WriteString(SResCompData, '*')
  else
    Reg.WriteString(SResCompData, ' ');
  Reg.WriteString(SRestauradas, TblRestauradas);
end;

function CheckDangerRestore(const RestoreAlquiladas: Boolean; const RestoreDeudas: Boolean;
  const BatchMode: TRestoreMode): Boolean;

  function GetMsg: string;
  begin
    Result := '';
    if RestoreAlquiladas and RestoreDeudas then
      Result := SAlquiladasDeudasRestoreWarning
    else if RestoreAlquiladas then
      Result := SAlquiladasRestoreWarning
    else if RestoreDeudas then
      Result := SDeudasRestoreWarning;
  end;

  function AlqDeuTablesSelectec: Boolean;


    function GetRecordCount(Table: TZTable): Integer;
    begin
      if Table.Active then
        Result := Table.RecordCount
      else
        Result := Modulo.GetRecordCount(Table.TableName);
    end;

  var
    ClientesMayor0: Boolean;
  begin
    ClientesMayor0 := (GetRecordCount(Modulo.tblClientes) > 0);
    Result := (RestoreAlquiladas and ClientesMayor0 and (GetRecordCount(Modulo.tblAlquiladas) > 0)) or
      (RestoreDeudas and ClientesMayor0 and (GetRecordCount(Modulo.tblDeudas) > 0));
  end;

begin
  Result := True;
  if AlqDeuTablesSelectec and (BatchMode = rmAppend) then
    Result := (AtencionDlg(GetMsg, mbAtencionPregunta or MB_DEFBUTTON2) = mrYes);
end;

type
   TTableAccess = class(TZTable);

procedure UpdateTableCheckBoxState(CheckBox: TCheckBox;
  const DatabaseName, TableName: String);
begin
  CheckBox.Checked := FileExists(IncludeTrailingPathDelimiter(DataBaseName) +
    ChangeFileExt(TableName, sVClubSQLExt));
  CheckBox.Enabled := CheckBox.Checked;
end;

procedure VerCopiaSeg;
begin
  with TCopiaFrm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

var
  ProgForm: TProgresFrm;

procedure UpdateProgress;
begin
  if ProgForm = nil then
    Exit;
  if ProgForm.Canceled then
    ABort;
  ProgForm.UpdateProgress;
end;

Function TCopiaFrm.Copiar(const Dir: String): Boolean;

  procedure IntCopiar(Tabla: TZTable);
  var
    SaveFiltered: Boolean;
    SaveMasterSource: TDataSource;
    SaveActive: Boolean;
  begin
    CopiarStatusBar.SimpleText := Format(SRespaldando, [Tabla.TableName]);
    CopiarStatusBar.Update;
    SaveFiltered := Tabla.Filtered;
    SaveMasterSource := Tabla.MasterSource;
    SaveActive := Tabla.Active;
    try
      Tabla.Filtered := False;
      Tabla.MasterSource := nil;
      if not Tabla.Active then
        Tabla.Open;
      Modulo.CopiarRegistros(Tabla, Dir, UpdateProgress);
    finally
      Tabla.Filtered := SaveFiltered;
      Tabla.MasterSource := SaveMasterSource;
      Tabla.Active := SaveActive;
    end;
    Result := True;
  end;

var
  TotalReg: Integer;

  procedure IncTotalReg(const TblName: TZTAble);
  begin
    TotalReg := TotalReg + Modulo.GetRecordCount(TblName.TableName);
  end;

begin
  Result := False;
  TotalReg := 0;

  if CClientes.Checked then
  begin
    IncTotalReg(Modulo.tblClientes);
    IncTotalReg(Modulo.tblAutoriza);
  end;

  if CPeliculas.Checked then
  begin
    IncTotalReg(Modulo.tblPeliculas);
    IncTotalReg(Modulo.tblFormatos);
  end;

  if CAlquiladas.Checked then
    IncTotalReg(Modulo.tblAlquiladas);

  if CIngresos.Checked then
    IncTotalReg(Modulo.tblConta);

  if CHistorial.Checked then
    IncTotalReg(Modulo.tblVistas);

  if CDeudas.Checked then
    IncTotalReg(Modulo.tblDeudas);

  Modulo.DisableAllControls;
  ProgForm := TProgresFrm.Create(nil);
  try
    ProgForm.InitProgress(TotalReg);
    ProgForm.Caption := SCopiandoDatos;
    if CClientes.Checked then
    begin
      IntCopiar(Modulo.tblClientes);
      IntCopiar(Modulo.tblAutoriza);
    end;

    if CPeliculas.Checked then
    begin
      IntCopiar(Modulo.tblPeliculas);
      IntCopiar(Modulo.tblFormatos);
    end;

    if CAlquiladas.Checked then
      IntCopiar(Modulo.tblAlquiladas);

    if CIngresos.Checked then
      IntCopiar(Modulo.tblConta);

    if CHistorial.Checked then
      IntCopiar(Modulo.tblVistas);

    if CDeudas.Checked then
      IntCopiar(Modulo.tblDeudas);

    if CopyImagesChk.Checked then
    begin
      CopiarStatusBar.SimpleText := Format(SRespaldando, [sFotografias]);
      CopiarStatusBar.Update;
      FileOperation(ExcludeTrailingPathDelimiter(Modulo.ImagesPath), Dir,
        FO_COPY, FOF_NOCONFIRMATION or FOF_NOCONFIRMMKDIR or FOF_SILENT);
    end;
  finally
    Modulo.EnableAllControls;
    ProgForm.EndProgress;
    FreeAndNil(ProgForm);
    ForceForegroundWindow(Application.Handle);
    Application.ProcessMessages;
  end;
end;

Procedure TCopiaFrm.CopiarComprimido;
Var
  TempDir, ScriptFileName, IconFileName,
  LogFileName, Tablas, Params, TempExeFile: String;
  ReturnCode: DWORD;
  DateNow: TDateTime;

  procedure CopilerError;
  begin;
    ErrorDlg(SNoCopiler);
    Abort;
  end;

  function CopiarTempExe: Boolean;

    function DestFile: String;
    begin
      if not DirectoryExists(DirDestino.Text) then
        ForceDirectories(DirDEstino.Text);
      Result := IncludeTrailingPathDelimiter(DirDestino.Text) +
          FormatDateTime('"Respaldo-VClub-"mm"-"dd"-"yyyy"-"hh"-"nn"-"ss".exe"', DateNow);
    end;

  begin
    Result := FileOperation(TempExeFile, DestFile, FO_COPY);
  end;

  function ExecNSIS: DWORD;
  begin
    Result := ExecAndWait(Format('"%s" %s', [CopilerFileName, Params]), SW_HIDE);
  end;

begin
  if not FileExists(CopilerFileName) then
    CopilerError;

  DateNow := Now;
  TempDir := TempFileName(HMUtils.VClubTempDir);
  DeleteFile(TempDir);
  TempDir := IncludeTrailingPathDelimiter(TempDir);
  ForceDirectories(TempDir);
  ScriptFileName := TempFileName(TempDir);
  IconFileName := TempFileName(TempDir);
  LogFileName := TempDir + 'Log.txt';
  TempExeFile := TempFileName(TempDir);
  Tablas := '';
  WriteSystemInfo(TempDir + 'sysinfo.mb');
  if CClientes.Checked then Tablas := Modulo.tblClientes.TableName;
  if CPeliculas.Checked then Tablas := Format('%s, %s', [Tablas, Modulo.tblPeliculas.TableName]);
  if CAlquiladas.Checked then Tablas := Format('%s, %s', [Tablas, Modulo.tblAlquiladas.TableName]);
  if CIngresos.Checked then Tablas := Format('%s, %s', [Tablas, Modulo.tblConta.TableName]);
  if CHistorial.Checked then Tablas := Format('%s, %s', [Tablas, Modulo.tblVistas.TableName]);
  if (Tablas <> '') and (Tablas[1] = ',') then Delete(Tablas, 1, 1);
  Params := StringReplace(Reg.ReadString(SRespParams, SDefaultRespCmd),
    '[LOG_FILE]', LogFileName, [rfReplaceAll, rfIgnoreCase]);
  Params := StringReplace(Params, '[EXE_FILE]', TempExeFile, [rfReplaceAll, rfIgnoreCase]);
  Params := StringReplace(Params, '[ICON]', IconFileName, [rfReplaceAll, rfIgnoreCase]);
  Params := StringReplace(Params, '[DATE]', DateTimeToStr(DateNow), [rfReplaceAll, rfIgnoreCase]);
  Params := StringReplace(Params, '[TABLES]', Tablas, [rfReplaceAll, rfIgnoreCase]);
  Params := StringReplace(Params, '[SCRIPT_FILE]', ScriptFileName, [rfReplaceAll, rfIgnoreCase]);

  try
    if not Copiar(TempDir) then
      Abort;

    ExtraerRecurso('Script', RT_RCDATA, ScriptFileName);
    ExtraerIcono('RESPICON', IconFileName);
    CopiarStatusBar.SimpleText := SComprimiendo;
    CopiarStatusBar.Update;
    try
      InitWaitForm(SComprimiendo, SComprimiendo, 'RESPICON');
      try
        UpdateWaitForm(SComprimiendoEspere);
        ReturnCode := ExecNSIS;
      finally
        EndWaitForm;
      end;
      if ReturnCode = 0 then
      begin
        CopiarStatusBar.SimpleText := SCopiandoDatos;
        CopiarStatusBar.Update;
        if CopiarTempExe then
        begin
          CopiarStatusBar.SimpleText := SHecho;
          WriteRegData;
          InfoDlg(SCopiaDone);
        end;
      end else
      begin
        if ErrorDlg(Format(SZipError, [ReturnCode]), MB_ICONERROR or MB_YESNO or
          MB_DEFBUTTON2) = mrYes then
        begin
          ShellExecute(Handle, nil, PChar(LogFileName), nil, nil, SW_NORMAL);
          Sleep(1000);
        end;
      end;
    except
      CopilerError;
    end;
  finally
    FileOperation(ExcludeTrailingPathDelimiter(TempDir), '',
      FO_DELETE, FOF_SILENT or FOF_NOCONFIRMATION);
  end;
end;


var
  I: Integer;
  RestoreStatusText: string;
  
procedure RestoreRegsCallBaclProc;
begin
  Inc(I);
  UpdateWaitForm(Format('%s: %d', [RestoreStatusText, I]));
end;

function TCopiaFrm.Restaurar(const Dir: String): Boolean;

  procedure IntRestaurar(Tabla: TZTable);
  var
    SaveActive: Boolean;
  begin
    try
      SaveActive := Tabla.Active;
      Tabla.Open;
      I := 0;
      try
        RestaurarStatusBar.SimpleText := Format(SRestaurando, [Tabla.TableName]);
        RestaurarStatusBar.Update;
        RestoreStatusText := RestaurarStatusBar.SimpleText;
        Modulo.RestaurarRegistros(Tabla, Dir, GetMode, RestoreRegsCallBaclProc);
        FTablasRestauradas := FTablasRestauradas + Tabla.TableName + ',';
        Result:= True;
      finally
        Tabla.Active := SaveActive;
      end;
    except
      Application.HandleException(Self);
    end;
  end;

Begin
    Result := False;
    InitWaitForm(SRestaurando2, SRestaurando2, 'RESPICON');
    try
      FTablasRestauradas := '';
      if RClientes.Checked then
      begin
        IntRestaurar(Modulo.tblClientes);
        IntRestaurar(Modulo.tblAutoriza);
      end;
      if RPeliculas.Checked then
      begin
        IntRestaurar(Modulo.tblPeliculas);
        IntRestaurar(Modulo.tblFormatos);
      end;
      if RAlquiladas.Checked then
        IntRestaurar(Modulo.tblAlquiladas);
      if RIngresos.Checked then
        IntRestaurar(Modulo.tblConta);
      if RHistorial.Checked then
        IntRestaurar(Modulo.tblVistas);
      if RDeudas.Checked then
        IntRestaurar(Modulo.tblDeudas);
     if RestoreFotosChk.Checked then
     begin
       RestaurarStatusBar.SimpleText := sResFotos;
       RestaurarStatusBar.Update;
       RestoreFotos(IncludeTrailingPathDelimiter(Dir) + sImagesDir);
     end;
  finally
    EndWaitForm;
  end;
end;

procedure TCopiaFrm.ResAutoCopyClick(Sender: TObject);
begin
  if ResAutoCopy.Checked then
  Begin
    SaveDir := DirFont.Text;
    DirFont.Text := Reg.ReadString(SAutoRespDir, BackupDir);
    DirFont.Enabled := False;
  end else
  Begin
    DirFont.Text := SaveDir;
    DirFont.Enabled := True;
  end;
  DirFontBtn.Enabled := DirFont.Enabled;
  EnableRestaurarBtn(Sender);
end;

procedure TCopiaFrm.acCopiarExecute(Sender: TObject);
var
  TempDir: string;
begin
  Application.ProcessMessages;

  if not SequirityOptions.OpDoBackup then
    CheckIfAdmin;

  Screen.Cursor := crHourGlass;
  Enabled := False;
  try
    if ComprimidosChk.Checked then
      CopiarComprimido
    else begin
      TempDir := HMUtils.TempFileName(HMUtils.VClubTempDir);
      DeleteFile(TempDir);
      try
        if Copiar(TempDir) then
        begin
           ForceDirectories(DirDestino.Text);
           if FileOperation(IncludeTrailingPathDelimiter(TempDir) +
            '*.*',  DirDestino.Text, FO_MOVE, FOF_NOCONFIRMATION) then
           begin
             CopiarStatusBar.SimpleText := SHecho;
             WriteRegData;
             InfoDlg(SCopiaDone);
           end;
        end;
      finally
        FileOperation(TempDir, '', FO_DELETE, FOF_SILENT or FOF_NOCONFIRMATION);
      end;
    end;
  finally
    Enabled := True;
    Screen.Cursor := crDefault;
    CopiarStatusBar.SimpleText := '';
  end;
end;

procedure TCopiaFrm.acRestaurarExecute(Sender: TObject);
begin
  Application.ProcessMessages;

  if not SequirityOptions.OpRestoreBackup then
    CheckIfAdmin;

  if not CheckDangerRestore(RAlquiladas.Checked, RDeudas.Checked, GetMode) then
    Abort;

  Screen.Cursor := crHourGlass;
  Enabled := False;
  try
    if Restaurar(DirFont.Text) then
    begin
      UpdateRestoreReg(DirFont.Text, FTablasRestauradas);
      VC2MainForm.ActualizarCmd.Execute;
      RestaurarStatusBar.SimpleText := SHecho;
      InfoDlg(SCopiaDone);
    end;
  finally
    Enabled := True;
    Screen.Cursor := crDefault;
    RestaurarStatusBar.SimpleText := '';
    BringToFront;
  end;
end;

procedure TCopiaFrm.DirDestBtnClick(Sender: TObject);
Var
  DirDestStr: String;
begin
  DirDestStr := DirDestino.Text;
  if SelectDirectory(SDestDir, DirDestStr) then
    DirDestino.Text := DirDestStr;
end;

procedure TCopiaFrm.DirFontBtnClick(Sender: TObject);
Var
  DirFontStr: String;
begin
  DirFontStr := DirFont.Text;
  if SelectDirectory(SResDir, DirFontStr) then
    DirFont.Text := DirFontStr;
end;

procedure TCopiaFrm.PagCtrlChange(Sender: TObject);

  Function FechaStr(Const Fecha: TDateTime): String;
  Begin
    if Fecha <> 0 then Result := DateTimeToStr(Fecha) else
      Result := SNoCopia;
  end;

begin
  if PagCtrl.ActivePage = pagInformacion then
  with Reg do
  begin
    FechasLst.Items[0].SubItems[0] := FechaStr(ReadDateTime(SUltimaM, 0));
    FechasLst.Items[0].SubItems[1] := ReadString(SDirM, '');
    FechasLst.Items[0].SubItems[2] := ReadString(SCompData, '');

    FechasLst.Items[1].SubItems[0] := FechaStr(ReadDateTime(SUltimaA, 0));
    FechasLst.Items[1].SubItems[1] := ReadString(SAutoRespDir, '|Respaldo');

    FechasLst.Items[2].SubItems[0] := FechaStr(ReadDateTime(SUltimaRestore ,0));
    FechasLst.Items[2].SubItems[1] := ReadString(SOrgDir, '');
    FechasLst.Items[2].SubItems[2] := ReadString(SResCompData, '');

    TblsList.Items.CommaText := ReadString(SCopiadas, '');
    TblsRestList.Items.CommaText := ReadString(SRestauradas, '');
  end else
  if PagCtrl.ActivePage = pagRestaurar then
    EnableRestaurarBtn(DirFont);
end;

procedure TCopiaFrm.EnableCopiarBtn(Sender: TObject);
begin
  CopiarBtn.Enabled := (DirDestino.Text <> '') and (CClientes.Checked or
    CPeliculas.Checked or CAlquiladas.Checked or CIngresos.Checked or
    CHistorial.Checked or CDEudas.Checked or CopyImagesChk.Checked);
end;

procedure TCopiaFrm.EnableRestaurarBtn(Sender: TObject);
var
  Dir: String;
  SR: TSearchRec;
begin
  RestaurarBtn.Enabled := (DirFont.Text <> '') and (RClientes.Checked or
    RPeliculas.Checked or RAlquiladas.Checked or RHistorial.Checked or
    RIngresos.Checked or RDeudas.Checked or RestoreFotosChk.Checked);

  if Sender = DirFont then
  with Modulo do
  begin
    Dir := DirFont.Text;
    if Dir = '' then
      Dir := '{NA*DA}';

    UpdateTableCheckBoxState(RIngresos, Dir, tblConta.TableName);
    UpdateTableCheckBoxState(RHistorial, Dir, tblVistas.TableName);
    UpdateTableCheckBoxState(RAlquiladas, Dir, tblAlquiladas.TableName);
    UpdateTableCheckBoxState(RPeliculas, Dir, tblPeliculas.TableName);
    UpdateTableCheckBoxState(RClientes, Dir, tblClientes.TableName);
    UpdateTableCheckBoxState(RDeudas, Dir, tblDeudas.TableName);
    RestoreFotosChk.Enabled := FindFirst(IncludeTrailingPathDelimiter(Dir) +
      sImagesDir + PathDelim + '*.jpg', faAnyFile, SR) = 0;
    FindClose(SR);
    RestoreFotosChk.Checked := RestoreFotosChk.Enabled;
  end;
end;

procedure TCopiaFrm.AyudaClick(Sender: TObject);
begin
  Application.HelpJump('Copia');
end;

procedure TCopiaFrm.FormCreate(Sender: TObject);
var
  SR: TSearchRec;
begin
   CopilerFileName := Reg.ReadString(SRespCompiler, VClubExePath + 'backuper.exe');
   DirDestino.Text := Reg.ReadString(SCopyDir, BackUpDir);
   DirFont.Text := Reg.ReadString(SFondDir, DirDestino.Text);
   ComprimidosChk.Enabled := FileExists(CopilerFileName);
   ComprimidosChk.Checked := ComprimidosChk.Enabled;

   CopyImagesChk.Enabled := FindFirst(Modulo.ImagesPath + '*.jpg', faAnyFile, SR) = 0;
   FindClose(SR);
   if CopyImagesChk.Enabled then
     CopyImagesChk.Checked := Reg.ReadBool('Respaldo|CImages', CopyImagesChk.Checked)
   else
     CopyImagesChk.Checked := False;

   CIngresos.Checked := Reg.ReadBool('Respaldo|CIngresos', CIngresos.Checked);
   CHistorial.Checked := Reg.ReadBool('Respaldo|CHistorial', CHistorial.Checked);
   CAlquiladas.Checked := Reg.ReadBool('Respaldo|CAlquiladas', CAlquiladas.Checked);
   CPeliculas.Checked := Reg.ReadBool('Respaldo|CPeliculas', CPeliculas.Checked);
   CClientes.Checked := Reg.ReadBool('Respaldo|CClientes', CClientes.Checked);
   CDEudas.Checked := Reg.ReadBool('Respaldo|CDEudas', CDEudas.Checked);

   EnableRestaurarBtn(DirFont);
end;

procedure TCopiaFrm.FormDestroy(Sender: TObject);
begin
  Reg.WriteString(SCopyDir, DirDestino.Text);
  Reg.WriteString(SFondDir, DirFont.Text);
  Reg.WriteBool('Respaldo|CIngresos', CIngresos.Checked);
  Reg.WriteBool('Respaldo|CHistorial', CHistorial.Checked);
  Reg.WriteBool('Respaldo|CAlquiladas', CAlquiladas.Checked);
  Reg.WriteBool('Respaldo|CPeliculas', CPeliculas.Checked);
  Reg.WriteBool('Respaldo|CClientes', CClientes.Checked);
  Reg.WriteBool('Respaldo|CImages', CopyImagesChk.Checked);
  Reg.WriteBool('Respaldo|CDEudas', CDEudas.Checked);
end;

procedure TCopiaFrm.WriteRegData;
var
  TblTxt: String;
begin
  Reg.WriteDateTime(SUltimaM, Now);
  Reg.WriteString(SDirM, DirDestino.Text);
  TblTxt := '';
  if CClientes.Checked then TblTxt := TblTxt + Modulo.tblClientes.TableName + ',';
  if CPeliculas.Checked then TblTxt := TblTxt + Modulo.tblPeliculas.TableName + ',';
  if CAlquiladas.Checked then TblTxt := TblTxt + Modulo.tblAlquiladas.TableName + ',';
  if CHistorial.Checked then TblTxt := TblTxt + Modulo.tblVistas.TableName + ',';
  if CIngresos.Checked then TblTxt := TblTxt + Modulo.tblConta.TableName;
  if ComprimidosChk.Checked then
    Reg.WriteString(SCompData, '*')
  else
    Reg.WriteString(SCompData, ' ');
  Reg.WriteString(SCopiadas, TblTxt);
end;

procedure TCopiaFrm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then Ayuda.Click;
end;

procedure TCopiaFrm.ConfigCmdExecute(Sender: TObject);
begin
   with TRespCompConfigFrm.Create(Self) do
   try
     if ShowModal = mrOK then
       CopilerFileName := CompEdt.Text;
   finally
     Free;
   end;
end;

function TCopiaFrm.GetMode: TRestoreMode;
begin
  Result := rmAppend;
  if ReplaseChk.Checked then
   Result := rmReplase;
end;

end.
