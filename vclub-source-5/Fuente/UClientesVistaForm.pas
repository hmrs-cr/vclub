unit UClientesVistaForm;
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

{ $Id: UClientesVistaForm.pas,v 1.1 2007/06/20 23:05:28 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, ExtCtrls, Grids, DBGrids, Buttons, HMUtils,
  ShellAPI, Menus, ComCtrls, ToolWin, Jpeg, DB, DBDateTimePicker, ExtDlgs;

type
  TClientesVistaForm = class(TFrame)
    AbrirFotoDlg: TOpenPictureDialog;
    Label1: TStaticText;
    Label2: TStaticText;
    Label3: TStaticText;
    Label4: TStaticText;
    Label5: TStaticText;
    Label6: TStaticText;
    Label7: TStaticText;
    LlamarBtn: TSpeedButton;
    Label9: TStaticText;
    EmailBtn: TSpeedButton;
    DireccionEdt: TDBEdit;
    TelefenoEdt: TDBEdit;
    NombreEdt: TDBEdit;
    CarnedEdt: TDBEdit;
    CedulaEdt: TDBEdit;
    NotasEdt: TDBMemo;
    EmailEdt: TDBEdit;
    ClientesFotoPanel: TPanel;
    Foto: TImage;
    NacimientoEdt: TDBDateTimePicker;
    PopupMenu1: TPopupMenu;
    Cargar1: TMenuItem;
    Eliminar1: TMenuItem;
    N1: TMenuItem;
    Button1: TButton;
    MorosoLbl: TStaticText;
    Timer1: TTimer;
    procedure FotoDblClick(Sender: TObject);
    procedure LlamarBtnClick(Sender: TObject);
    procedure EmailBtnClick(Sender: TObject);
    procedure PasarSiguienteControl(Sender: TObject; var Key: Char);
    procedure Eliminar1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FrameMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FrameMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
  private
     { NADA }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    Procedure BlocCtrls;
    Procedure CargarFoto;
    procedure UpdateMoroLbl;
  end;

var
  ClientesVistaFormCurInst: TClientesVistaForm;
implementation

uses UPrinsipal, UModulo, UOpciones, UAgregarPeliculas, CommCtrl, HMConsts,
  UClientesAdicional, HMRegistry, VClubConsts;

{$R *.DFM}

constructor TClientesVistaForm.Create(AOwner: TComponent);
begin
  try
    ClientesVistaFormCurInst := inherited Create(AOwner);
    BevelInner := bvLowered;
    BevelKind := bkTile;
    BlocCtrls;
    CargarFoto;
    UpdateMoroLbl;
    with VC2MainForm.Imagenes do
    begin
      GetBitmap(16, LlamarBtn.Glyph);
      GetBitmap(17, EmailBtn.Glyph);
    end;
  except
    Application.HandleException(Self);
  end;
end;

Procedure TClientesVistaForm.BlocCtrls;
Begin
  VC2MainForm.BloqCtrlCommand.Update;
  Modulo.BloquearDataControls(Self, VC2MainForm.BloqCtrlCommand.Checked);
end;

procedure TClientesVistaForm.FotoDblClick(Sender: TObject);
begin
  PopupMenu1Popup(PopupMenu1);
  if not Cargar1.Enabled then
    Exit;
  with Modulo, AbrirFotoDlg do
  begin
    FileName := '';
    if Execute then
    begin
      ForceDirectories(ExtractFileDir(tblClientesFoto.Value));
      SaveAsJpg(FileName, tblClientesFoto.Value, Foto.Width, Foto.Height);
      CargarFoto;
    end;
  end;
end;

var
  FDefauldImage: string = '';

Procedure TClientesVistaForm.CargarFoto;
Var
  Archivo: String;

  procedure LoadDefauld;
  begin
    if FDefauldImage = '' then
      FDefauldImage := Reg.ReadString('Opciones|DefaultClienteImage',
        ExtractFilePath(ParamStr(0)) + 'DefaultImage.jpg');
    if FileExists(FDefauldImage) then
    try
      Foto.Picture.LoadFromFile(FDefauldImage);
    except
      { nada }
    end;
  end;

Begin
  if Modulo = nil then Exit;
  Foto.Picture.Graphic := nil;
  Archivo := Modulo.tblClientesFoto.Value;
  if FileExists(Archivo) then
  try
    Foto.Picture.LoadFromFile(Archivo);
  except
    LoadDefauld;
  end else
    LoadDefauld;
end;

procedure TClientesVistaForm.LlamarBtnClick(Sender: TObject);
begin
  Modulo.LlamarACliente;
end;

procedure TClientesVistaForm.EmailBtnClick(Sender: TObject);
begin
  Modulo.MensajeACliente;
end;

procedure TClientesVistaForm.PasarSiguienteControl(Sender: TObject;
  var Key: Char);
Var
  PF: TCustomForm;
begin
 PF := GetParentForm(Self);
 if (Key = #13) and (PF <> nil) then
 Begin
   PF.ActiveControl := FindNextControl(TWinControl(Sender), True, False, False);
   Key := #0;
 end;
end;

procedure TClientesVistaForm.Eliminar1Click(Sender: TObject);
begin
  if PreguntaDlg(SBorrarImagen, mbPreguntaDefBtn2) = mrYes then
  begin
    DeleteFile(Modulo.tblClientesFoto.Value);
    CargarFoto;
  end;
end;

procedure TClientesVistaForm.PopupMenu1Popup(Sender: TObject);
begin
  Cargar1.Enabled := (not Modulo.tblClientes.IsEmpty) and
    (Modulo.tblClientesCarned.Value <> '');
  Eliminar1.Enabled := FileExists(Modulo.tblClientesFoto.Value);
end;

procedure TClientesVistaForm.Button1Click(Sender: TObject);
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
  if ShowClientesAddInfo then
    UpdateMoroLbl;
end;

procedure TClientesVistaForm.Timer1Timer(Sender: TObject);
begin
  MorosoLbl.Visible := not MorosoLbl.Visible;
  if MorosoLbl.Visible and Reg.ReadBool(SMorososSound, True) then
    MessageBeep(MB_ICONEXCLAMATION);
end;

procedure TClientesVistaForm.UpdateMoroLbl;
begin
  if VC2MainForm = nil then Exit;

  if ((VC2MainForm.PagControl.ActivePage <> VC2MainForm.ClientesSec) and (Parent <> nil))
  // Esto evita que que cuando la opcion resaltar clientes morosos este activada
  // y se desea agregar un cliente nuevo no se pueda hacer nada ???
    or (Modulo.tblClientes.State = dsInsert) then
  begin
    Timer1.Enabled := False;
    MorosoLbl.Visible := False;
    Exit;
  end;

  MorosoLbl.Caption := '';
  if ResaltarClientesMorosos then
  begin
    if Modulo.qryMorosos.Active then
      Modulo.qryMorosos.Refresh;
    if VC2MainForm.EsClienteActualAltamenteMoroso then
      MorosoLbl.Caption := Reg.ReadString(SAltamamenteMorosoMsg,
        SDefaultAltamenteMorosoMsg) else
    if VC2MainForm.EsClienteActualMoroso then
      MorosoLbl.Caption := Reg.ReadString(SMorosoMsg, SDefaultMorosoMsg)
    else if VC2MainForm.EsClienteActualDeudoso then
      MorosoLbl.Caption := Reg.ReadString(SDeudosoMsg, SDefualdDeudosoMsg);
  end;

  Timer1.Enabled :=  MorosoLbl.Caption <> '';
  if not Timer1.Enabled then
    MorosoLbl.Visible := False;
end;

destructor TClientesVistaForm.Destroy;
begin
  ClientesVistaFormCurInst := nil;
  inherited Destroy;
end;

procedure TClientesVistaForm.FrameMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if (Shift = [ssShift]) and Modulo.DSGuardarCambios(Modulo.tblClientes) then
  begin
    Modulo.tblClientes.Next;
    Handled := True;
  end;
end;

procedure TClientesVistaForm.FrameMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if (Shift = [ssShift]) and Modulo.DSGuardarCambios(Modulo.tblClientes) then
  begin
    Modulo.tblClientes.Prior;
    Handled := True;
  end;
end;

end.
