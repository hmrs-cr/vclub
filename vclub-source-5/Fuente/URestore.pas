unit URestore;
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

{ Ventana para la restauración de datos de copias comprimidas }

{ $Id: URestore.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, NewGroupBox, Db, ZDataSet, ActnList;

type
  TRestoreFrm = class(TForm)
    NewGroupBox1: TNewGroupBox;
    CClientes: TCheckBox;
    CPeliculas: TCheckBox;
    CAlquiladas: TCheckBox;
    CIngresos: TCheckBox;
    CHistorial: TCheckBox;
    NewGroupBox2: TNewGroupBox;
    AgregarChk: TRadioButton;
    AgregarActualizarChk: TRadioButton;
    ActualizarChk: TRadioButton;
    RemplazarChk: TRadioButton;
    RestaurarBtn: TButton;
    CerrarBtn: TButton;
    StaticText1: TStaticText;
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
    FDatabaseName: string;
    FTablasRestauradas: string;
    function GetRestoreSysInfo(const Section, ValueName: String): String;
    { TODO : Revisar codigo }
    //function GetBatchMode: TBatchMode;
  public
    constructor CreateWithResDir(const ADatabaseName: string);
  end;

var
  RestoreFrm: TRestoreFrm;

procedure ShowRestoreForm(const RestoreDir: string);
implementation

uses ShellAPI, IniFiles, UModulo, UWaitFrm, HMUtils, HMConsts, UCopia,
  USeguridad, VClubConsts;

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
  FDatabaseName := ADatabaseName;
  RemplazarChk.Enabled := Application.MainForm = nil;

  StaticText1.Caption := Format(StaticText1.Caption, [GetRestoreSysInfo('OSInfo',
    'DateTime')]);
  with Modulo do
  begin
    UpdateTableCheckBoxState(CClientes, FDatabaseName, tblClientes.TableName);
    UpdateTableCheckBoxState(CPeliculas, FDatabaseName, tblPeliculas.TableName);
    UpdateTableCheckBoxState(CAlquiladas, FDatabaseName, tblAlquiladas.TableName);
    UpdateTableCheckBoxState(CIngresos, FDatabaseName, tblConta.TableName);
    UpdateTableCheckBoxState(CHistorial, FDatabaseName, tblVistas.TableName);
    UpdateTableCheckBoxState(CDeudas, FDatabaseName, tblDeudas.TableName);
    CFotografias.Enabled := FindFirst(IncludeTrailingPathDelimiter(FDatabaseName) +
      'Img\*.jpg', faAnyFile, SR) = 0;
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

     procedure Restaurar(Tabla: TZTable; const TableId: Integer);
       { TODO : Revisar codigo }
       {function GetMode: TBatchMode;
       begin
         Result := GetBatchMode;
         if Result = batDelete then
         begin
           Tabla.Close;
           Tabla.EmptyTable;
           Tabla.Open;
           Result := batAppend;
         end;
       end;}

       function IsNotUpdatableTable(const Table: TZTable): Boolean;
       begin
         Result := SameText(Table.TableName, Modulo.tblConta.TableName) or
           SameText(Table.TableName, Modulo.tblDeudas.TableName);
       end;

     var
       SaveActive: Boolean;
     begin
       { TODO : Revisar codigo }
       {if (GetBatchMode in [batAppendUpdate, batUpdate]) and IsNotUpdatableTable(Tabla) then
         Exit;

       SaveActive := Tabla.Active;
       try
          if not Tabla.Active then
            Tabla.Open;
         if FileExists(IncludeTrailingPathDelimiter(FDatabaseName) + Tabla.TableName) then
         begin
           UpdateWaitForm(GetMsgFromTableId(TableId));
           with Modulo.RestaurarRegistros(Tabla, FDatabaseName, GetMode) do
           begin
             ResultMsg := ResultMsg + Format(SBatchMoveReport, [Tabla.TableName,
               ChangedCount, KeyViolCount, MovedCount, ProblemCount]);
           end;
           FTablasRestauradas := FTablasRestauradas + Tabla.TableName + ',';
         end;
       finally
         Tabla.Active := SaveActive;
       end;   }
     end;

begin
  { TODO : Revisar codigo }
  {Application.ProcessMessages;

  if not CheckDangerRestore(CAlquiladas.Checked, CDeudas.Checked, GetBatchMode) then
    Abort;

  if RemplazarChk.Checked and (PreguntaDlg(SConfirReplaceData,
    mbPreguntaDefBtn2) <> mrYes) then Abort;

  InitRestoringData;
  ResultMsg := '';
  FTablasRestauradas := '';
  try
    if CClientes.Checked then
    begin
      Restaurar(Modulo.tblClientes, ClientesTID);
      Restaurar(Modulo.tblAutoriza, AutorizaTID);
      Restaurar(Modulo.tblDeudas, DeudasTID);
    end;
    if CPeliculas.Checked then
    begin
      Restaurar(Modulo.tblPeliculas, PeliculasTID);
      Restaurar(Modulo.tblFormatos, FormatosTID);
    end;
    if CAlquiladas.Checked then
      Restaurar(Modulo.tblAlquiladas, AlquiladasTID);
    if CIngresos.Checked then
      Restaurar(Modulo.tblConta, ContaTID);
    if CHistorial.Checked then
      Restaurar(Modulo.tblVistas, VistasTID);
    if CFotografias.Checked then
    begin
      UpdateWaitForm(sResFotos);
      RestoreFotos(IncludeTrailingPathDelimiter(FDatabaseName) + 'Img');
    end;
  finally
    EndRestoringData(False);
  end;

  UpdateRestoreReg(FDatabaseName, FTablasRestauradas);
  InfoDlg(SRestoreDone);
  if not (GetKeyState(VK_SHIFT) >= 0) then
    ShowMessage(ResultMsg);   }
end;

function TRestoreFrm.GetRestoreSysInfo(const Section,
  ValueName: String): String;
begin
  with TIniFile.Create(IncludeTrailingPathDelimiter(FDatabaseName) + 'sysinfo.mb') do
  try
    Result := ReadString(Section, ValueName, '');
  finally
    Free;
  end;
end;

procedure TRestoreFrm.Action1Execute(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(FDatabaseName), nil, nil, SW_NORMAL);
end;

procedure TRestoreFrm.AyudaBtnClick(Sender: TObject);
begin
//
end;

{ TODO : Revisar codigo }
{function TRestoreFrm.GetBatchMode: TBatchMode;
begin
  Result := batAppend;
  if ActualizarChk.Checked then
    Result := batUpdate
  else if AgregarActualizarChk.Checked then
    Result := batAppendUpdate
  else if RemplazarChk.Checked then
    Result := batDelete;
end;}

end.
