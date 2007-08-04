unit URestore;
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

{ Ventana para la restauración de datos de copias comprimidas }

{ $Id: URestore.pas,v 1.5 2007/07/30 19:34:17 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, ZDataSet, ActnList;

type
  TRestoreFrm = class(TForm)
    NewGroupBox1: TGroupBox;
    CClientes: TCheckBox;
    CPeliculas: TCheckBox;
    CAlquiladas: TCheckBox;
    CIngresos: TCheckBox;
    CHistorial: TCheckBox;
    NewGroupBox2: TGroupBox;
    AgregarChk: TRadioButton;
    RemplazarChk: TRadioButton;
    RestaurarBtn: TButton;
    CerrarBtn: TButton;
    StaticText1: TLabel;
    ActionList1: TActionList;
    Action1: TAction;
    AyudaBtn: TButton;
    CDeudas: TCheckBox;
    CFotografias: TCheckBox;
    procedure CerrarBtnClick(Sender: TObject);
    procedure RestaurarBtnClick(Sender: TObject);
    procedure Action1Execute(Sender: TObject);
    procedure AyudaBtnClick(Sender: TObject);
  private
    FRestoreDir: string;
    FTablasRestauradas: string;
    function GetRestoreSysInfo(const Section, ValueName: String): String;
  public
    constructor CreateWithResDir(const ADatabaseName: string);
  end;

var
  RestoreFrm: TRestoreFrm;

procedure ShowRestoreForm(const RestoreDir: string);
implementation

uses ShellAPI, IniFiles, UModulo, UWaitFrm, HMUtils, HMConsts, UCopia,
  USeguridad, VClubConsts, CreateDB, ConvertSQLUtils;

{$R *.DFM}

procedure ShowRestoreForm(const RestoreDir: string);
begin
  if RestoreFrm <> nil then
    Exit;

  try
    if Application.MainForm <> nil then
    begin
      if (not SequirityOptions.OpRestoreBackup) then
        CheckIfAdmin;
    end else
    begin
      if (not SequirityOptions.OpRestoreBackup) and (not GetVClubAdminKey) then
        Abort;
    end;

    RestoreFrm := TRestoreFrm.CreateWithResDir(RestoreDir);
    try
      RestoreFrm.ShowModal;
    finally
      FreeAndNil(RestoreFrm);
    end;
  except
    Application.HandleException(Application);
  end;
end;

{ TRestoreFrm }

constructor TRestoreFrm.CreateWithResDir(const ADatabaseName: string);
var
  SR: TSearchRec;
begin
  inherited Create(Application);
  FRestoreDir := ADatabaseName;
  RemplazarChk.Enabled := Application.MainForm = nil;

  StaticText1.Caption := Format(StaticText1.Caption, [GetRestoreSysInfo('OSInfo',
    'DateTime')]);
  with Modulo do
  begin
    UpdateTableCheckBoxState(CClientes, FRestoreDir, tblClientes.TableName);
    UpdateTableCheckBoxState(CPeliculas, FRestoreDir, tblPeliculas.TableName);
    UpdateTableCheckBoxState(CAlquiladas, FRestoreDir, tblAlquiladas.TableName);
    UpdateTableCheckBoxState(CIngresos, FRestoreDir, tblConta.TableName);
    UpdateTableCheckBoxState(CHistorial, FRestoreDir, tblVistas.TableName);
    UpdateTableCheckBoxState(CDeudas, FRestoreDir, tblDeudas.TableName);
    CFotografias.Enabled := FindFirst(IncludeTrailingPathDelimiter(FRestoreDir) +
      sImagesDir + PathDelim + '*.jpg', faAnyFile, SR) = 0;
    FindClose(SR);
    CFotografias.Checked := CFotografias.Enabled;
  end;
end;

procedure TRestoreFrm.CerrarBtnClick(Sender: TObject);
begin
  Close;
end;

procedure TRestoreFrm.RestaurarBtnClick(Sender: TObject);
var
  ResultMsg: String;

     function GetMode: TRestoreMode;
     begin
       Result := rmAppend;
       if RemplazarChk.Checked then
         Result := rmReplase;
     end;

     procedure Restaurar(Tabla: TZTable; const TableId: TVCTables);
     var
       SaveActive: Boolean;
     begin
       SaveActive := Tabla.Active;
       try
          if not Tabla.Active then
            Tabla.Open;

         if FileExists(IncludeTrailingPathDelimiter(FRestoreDir) +
            ChangeFileExt(Tabla.TableName, sVClubSQLExt)) then
         begin
           UpdateWaitForm(GetMsgFromTableId(TableId));
           Modulo.RestaurarRegistros(Tabla, FRestoreDir, GetMode);
           FTablasRestauradas := FTablasRestauradas + Tabla.TableName + ',';
         end;
       finally
         Tabla.Active := SaveActive;
       end;   
     end;

begin
  Application.ProcessMessages;

  if not CheckDangerRestore(CAlquiladas.Checked, CDeudas.Checked, GetMode) then
    Abort;

  if RemplazarChk.Checked and (PreguntaDlg(SConfirReplaceData,
    mbPreguntaDefBtn2) <> mrYes) then Abort;

  InitRestoringData;
  ResultMsg := '';
  FTablasRestauradas := '';
  try
    if CClientes.Checked then
    begin
      Restaurar(Modulo.tblClientes, vctClientes);
      Restaurar(Modulo.tblAutoriza, vctAutoriza);
      Restaurar(Modulo.tblDeudas, vctDeudas);
    end;
    if CPeliculas.Checked then
    begin
      Restaurar(Modulo.tblPeliculas, vctPeliculas);
      Restaurar(Modulo.tblFormatos, vctFormatos);
    end;
    if CAlquiladas.Checked then
      Restaurar(Modulo.tblAlquiladas, vctAlquiladas);
    if CIngresos.Checked then
      Restaurar(Modulo.tblConta, vctConta);
    if CHistorial.Checked then
      Restaurar(Modulo.tblVistas, vctVistas);
    if CFotografias.Checked then
    begin
      UpdateWaitForm(sResFotos);
      RestoreFotos(IncludeTrailingPathDelimiter(FRestoreDir) + sImagesDir);
    end;
  finally
    EndRestoringData(False);
  end;

  UpdateRestoreReg(FRestoreDir, FTablasRestauradas);
  InfoDlg(SRestoreDone);
  if not (GetKeyState(VK_SHIFT) >= 0) then
    ShowMessage(ResultMsg);   
end;

function TRestoreFrm.GetRestoreSysInfo(const Section,
  ValueName: String): String;
begin
  with TIniFile.Create(IncludeTrailingPathDelimiter(FRestoreDir) + 'sysinfo.mb') do
  try
    Result := ReadString(Section, ValueName, '');
  finally
    Free;
  end;
end;

procedure TRestoreFrm.Action1Execute(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(FRestoreDir), nil, nil, SW_NORMAL);
end;

procedure TRestoreFrm.AyudaBtnClick(Sender: TObject);
begin
//
end;


end.
