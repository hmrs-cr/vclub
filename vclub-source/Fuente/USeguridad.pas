unit USeguridad;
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

{
  Configuración y manejo de la "seguridad" del sistema de VClub.
  
  Esto no pretende ser un súper sistema de seguridad, es solo
  para evitar que el usuario promedio o el operador (que se supone que
  es una persona que no tiene muchos conocimientos de informática) intente
  pasarse de listo. Claro que cualquier persona con conocimientos de programación
  y que investigue un poco el código le sera muy fácil romper la "seguridad"
}

{ $Id: USeguridad.pas,v 1.2 2006/07/10 21:39:49 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, NewGroupBox, UIStateForm, ComCtrls;

type
  TSeguridadFrm = class(TUIStateForm)
    Button1: TButton;
    Button2: TButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    NewGroupBox1: TNewGroupBox;
    Label3: TStaticText;
    Label2: TStaticText;
    ConfirmarEdt: TEdit;
    NuevaEdt: TEdit;
    NewGroupBox2: TNewGroupBox;
    AdminChk: TRadioButton;
    OperadorChk: TRadioButton;
    SolicitarClaveChk: TCheckBox;
    PageControl2: TPageControl;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    NewGroupBox3: TNewGroupBox;
    OpAddClientesChk: TCheckBox;
    OpDelClientesChk: TCheckBox;
    OpAddPelisChk: TCheckBox;
    OpDelPelisChk: TCheckBox;
    NewGroupBox4: TNewGroupBox;
    TabSheet5: TTabSheet;
    StaticText1: TStaticText;
    NewGroupBox5: TNewGroupBox;
    EncryptDBChk: TCheckBox;
    StaticText2: TStaticText;
    DBPdxPasswordEdt: TEdit;
    ClientesFieldList: TListView;
    PeliculasFieldList: TListView;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    SecOptinsList: TListView;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EncryptDBChkClick(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
  end;


var
  SeguridadFrm: TSeguridadFrm;
  KeysFileName: string;

const
   KeyKey = 669;
   DefaultKey = '*DEFAULT*';

type
  TSetOfInteger = set of Byte;
  TSequirityOptions = record
    Password: String[32];
    DBPdxPassword: String[15];
    PasswordToStart: Boolean;
    StartAsAdmin: Boolean;
    OpAgregaClientes: Boolean;
    OpBorraClientes: Boolean;
    OpAgregaPeliculas: Boolean;
    OpBorraPeliculas: Boolean;
    OpDoBackup: Boolean;
    OpRestoreBackup: Boolean;
    OpAddDeudas: Boolean;
    OpDelDeudas: Boolean;
    OpModOpciones: Boolean;
    ClientesModFields: TSetOfInteger;
    PeliculasModFields: TSetOfInteger;
    OpModificaFechaDevolucion: Boolean;
    OpChanSubTotal: Boolean;
    OpChanMulta: Boolean;
    OpApDesc: Boolean;
    Dummy: String[61];
  end;

var
  EsAdministrador: Boolean;

  SequirityOptions: TSequirityOptions;
  DefaultSequirityOptions: TSequirityOptions = (
      Password: DefaultKey;
      DBPdxPassword: '';
      PasswordToStart: False;
      StartAsAdmin: True;
      OpAgregaClientes: True;
      OpBorraClientes: False;
      OpAgregaPeliculas: True;
      OpBorraPeliculas: False;
      OpDoBackup: True;
      OpRestoreBackup: False;
      OpAddDeudas: True;
      OpDelDeudas: False;
      OpModOpciones: False;
      ClientesModFields: [];
      PeliculasModFields: [];
      OpModificaFechaDevolucion: True;
      OpChanSubTotal: False;
      OpChanMulta: False;
      OpApDesc: False;
      Dummy: '');

function SaveSequirityOptions: Boolean;
function LoadSequirityOptions: Boolean;

procedure CheckIfAdmin;
function GetVClubAdminKey: Boolean;
implementation
uses IniFiles, HMUtils, HMConsts, UOpciones, UModulo, UPrinsipal, UWaitFrm,
  DB;

{$R *.DFM}

var
  OriginalSequirityOptions: TSequirityOptions;
  FAskingAdminKey: Boolean = False;

function GetVClubAdminKey: Boolean;
{$IFDEF VCLUB_BACK_DOOR}
  {$I DeclareMD5MasterKey.inc}
{$ENDIF}
var
  Clave: String;
begin
  // Esto evita que se muestren multiples peticiones de clave
  // si el usuario mantiene la tecla F12 precionada.
  if FAskingAdminKey then
  begin
    Result := False;
    Exit;
  end;

  FAskingAdminKey := True;
  try
    Result := (SequirityOptions.Password = DefaultKey);
    if Result then
      Exit;

    Clave := '';
    Result := InputQuery(SIngKeyCaption, SIngKeyPrompt, Clave, '*');
    if Result then
    begin
      Result := (MD5OfString(Clave) = SequirityOptions.Password)
{$IFDEF VCLUB_BACK_DOOR}
        or (MD5OfString(Clave) = MD5MasterKey)
{$ENDIF} ;
      if not Result then
        AtencionDlg(SInvalidKey);
    end;
  finally
    FAskingAdminKey := False;
  end;
end;

procedure CheckIfAdmin;
begin
  if not EsAdministrador then
  begin
    AtencionDlg(SNoPermToDoAction);
    SysUtils.Abort;
  end;
end;

function SaveSequirityOptions: Boolean;
var
  FileMode: Word;
  TempSequirityOptions: TSequirityOptions;
begin
  Result := True;
  try
    if FileExists(KeysFileName) then
    begin
      SetAnyFileAttry(KeysFileName);
      FileMode := fmOpenWrite or fmShareDenyWrite;
    end else
      FileMode := fmCreate;
    with TFileStream.Create(KeysFileName, FileMode) do
    try
      Seek(0, soFromBeginning);
      TempSequirityOptions := SequirityOptions;
      Encrypt(TempSequirityOptions, SizeOf(TSequirityOptions), KeyKey);
      WriteBuffer(TempSequirityOptions, SizeOf(TSequirityOptions));
    finally
      Free;
    end;
    SetSysHidenFileAttry(KeysFileName);
  except
    Result := False;
  end;
end;

function LoadSequirityOptions: Boolean;
var
  SizeRead: Integer;
begin
  Result := True;
  SequirityOptions := DefaultSequirityOptions;
  try
    // Evita que la IDE se detenga en si el archivo no existe
    if not FileExists(KeysFileName) then
      Abort;
      
    with TFileStream.Create(KeysFileName, fmOpenRead or fmShareDenyNone) do
    try
      Seek(0, soFromBeginning);
      SizeRead := Read(SequirityOptions, SizeOf(TSequirityOptions));
      Decrypt(SequirityOptions, SizeRead, KeyKey);
    finally
      Free;
    end;
  except
    Result := False;
    SequirityOptions := DefaultSequirityOptions;
  end;
end;

procedure TSeguridadFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
var
  C: Integer;
begin
  if ModalResult = mrOk then
  begin
    CanClose := False;
    
    if (NuevaEdt.Text <> '') or (ConfirmarEdt.Text <> '') then
    begin
      if NuevaEdt.Text = ConfirmarEdt.Text then
      begin
        SequirityOptions.Password := MD5OfString(NuevaEdt.Text);
      end else
      begin
        ErrorDlg(SNoSameKey);
        NuevaEdt.Show;
        NuevaEdt.SetFocus;
        Exit;
      end;
    end;

    if EncryptDBChk.Checked and (DBPdxPasswordEdt.Text = '') then
    begin
      DBPdxPasswordEdt.Show;
      DBPdxPasswordEdt.SetFocus;
      ErrorDlg(SNoPassPhrase);
      Exit;
    end;

    SequirityOptions.ClientesModFields := [];
    SequirityOptions.PeliculasModFields := [];
    for C := 0 to ClientesFieldList.Items.Count - 1 do
    begin
      if ClientesFieldList.Items[C].Checked then
        Include(SequirityOptions.ClientesModFields,
          TField(ClientesFieldList.Items[C].Data).Index);
    end;
    for C := 0 to PeliculasFieldList.Items.Count - 1 do
    begin
      if PeliculasFieldList.Items[C].Checked then
        Include(SequirityOptions.PeliculasModFields,
          TField(PeliculasFieldList.Items[C].Data).Index);
    end;

    SequirityOptions.OpAgregaClientes := OpAddClientesChk.Checked;
    SequirityOptions.OpBorraClientes := OpDelClientesChk.Checked;

    SequirityOptions.OpAgregaPeliculas := OpAddPelisChk.Checked;
    SequirityOptions.OpBorraPeliculas := OpDelPelisChk.Checked;

    SequirityOptions.PasswordToStart := SolicitarClaveChk.Checked;
    SequirityOptions.StartAsAdmin := AdminChk.Checked;

    SequirityOptions.OpDoBackup := SecOptinsList.Items[0].Checked;
    SequirityOptions.OpRestoreBackup := SecOptinsList.Items[1].Checked;
    SequirityOptions.OpAddDeudas := SecOptinsList.Items[2].Checked;
    SequirityOptions.OpDelDeudas := SecOptinsList.Items[3].Checked;
    SequirityOptions.OpModOpciones := SecOptinsList.Items[4].Checked;
    SequirityOptions.OpModificaFechaDevolucion := SecOptinsList.Items[5].Checked;
    SequirityOptions.OpChanSubTotal := SecOptinsList.Items[6].Checked;
    SequirityOptions.OpChanMulta := SecOptinsList.Items[7].Checked;
    SequirityOptions.OpApDesc := SecOptinsList.Items[8].Checked;


    if EncryptDBChk.Checked then
      SequirityOptions.DBPdxPassword := DBPdxPasswordEdt.Text
    else
      SequirityOptions.DBPdxPassword := '';

    if not SaveSequirityOptions then
    begin
      SequirityOptions := OriginalSequirityOptions;
      ErrorDlg(SErrorChangeKey);
      Exit;
    end;

    if OriginalSequirityOptions.DBPdxPassword <> SequirityOptions.DBPdxPassword then
    begin
      InitWaitForm(SEncryptingDataCaption, SWaitWhileEncryptingData, 'REBUILDER');
      try
        UpdateWaitForm('');
        VC2MainForm.RestructAllTables;
      finally
        EndWaitForm;
      end;
    end;
    
    CanClose := True;
  end;
end;

procedure TSeguridadFrm.EncryptDBChkClick(Sender: TObject);
begin
  StaticText2.Enabled := EncryptDBChk.Checked;
  DBPdxPasswordEdt.Enabled := EncryptDBChk.Checked;
  if DBPdxPasswordEdt.Enabled then
  begin
    DBPdxPasswordEdt.Color := clWindow;
    if (PageControl1.ActivePageIndex = 1) and (PageControl2.ActivePageIndex = 0) then
      DBPdxPasswordEdt.SetFocus;
  end else
    DBPdxPasswordEdt.ParentColor := True;
end;

procedure TSeguridadFrm.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  Caption := IntToStr(SecOptinsList.Items.Count)
end;


procedure TSeguridadFrm.FormCreate(Sender: TObject);
var
  C: Integer;
begin
  OriginalSequirityOptions := SequirityOptions;
  SolicitarClaveChk.Checked := SequirityOptions.PasswordToStart;
  if SequirityOptions.StartAsAdmin then
    AdminChk.Checked := True
  else
    OperadorChk.Checked := True;

  ClientesFieldList.Items.Clear;
  PeliculasFieldList.Items.Clear;
  with Modulo do
  begin
    for C := 0 to tblClientes.FieldCount - 1 do
    begin
      if (tblClientes.FieldList[C].FieldKind = fkData) and
       (tblClientes.FieldList[C].DisplayLabel <> '-') then
      with ClientesFieldList.Items.Add do
      begin
         Data := tblClientes.FieldList[C];
         Caption := tblClientes.FieldList[C].DisplayLabel;
         Checked := tblClientes.FieldList[C].Index in SequirityOptions.ClientesModFields;
      end;
    end;
    for C := 0 to tblPeliculas.FieldCount - 1 do
    begin
      if (tblPeliculas.FieldList[C].FieldKind = fkData) and
       (tblPeliculas.FieldList[C].DisplayLabel <> '-') then
      with PeliculasFieldList.Items.Add do
      begin
        Data := tblPeliculas.FieldList[C];
        Caption := tblPeliculas.FieldList[C].DisplayName;
        Checked := tblPeliculas.FieldList[C].Index in SequirityOptions.PeliculasModFields;
      end;
    end
  end;

  OpAddClientesChk.Checked := SequirityOptions.OpAgregaClientes;
  OpDelClientesChk.Checked := SequirityOptions.OpBorraClientes;

  OpAddPelisChk.Checked := SequirityOptions.OpAgregaPeliculas;
  OpDelPelisChk.Checked := SequirityOptions.OpBorraPeliculas;

  SecOptinsList.HandleNeeded;
  SecOptinsList.Items[0].Checked := SequirityOptions.OpDoBackup;
  SecOptinsList.Items[1].Checked := SequirityOptions.OpRestoreBackup;
  SecOptinsList.Items[2].Checked := SequirityOptions.OpAddDeudas;
  SecOptinsList.Items[3].Checked := SequirityOptions.OpDelDeudas;
  SecOptinsList.Items[4].Checked := SequirityOptions.OpModOpciones;
  SecOptinsList.Items[5].Checked := SequirityOptions.OpModificaFechaDevolucion;
  SecOptinsList.Items[6].Checked := SequirityOptions.OpChanSubTotal;
  SecOptinsList.Items[7].Checked := SequirityOptions.OpChanMulta;
  SecOptinsList.Items[8].Checked := SequirityOptions.OpApDesc;

  DBPdxPasswordEdt.Text := SequirityOptions.DBPdxPassword;
  EncryptDBChk.Checked := SequirityOptions.DBPdxPassword <> '';
  EncryptDBChkClick(EncryptDBChk);
end;

initialization
  KeysFileName := VClubWorkPath + 'keys.sys';
  LoadSequirityOptions;
end.
