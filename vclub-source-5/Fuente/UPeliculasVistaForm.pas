unit UPeliculasVistaForm;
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

{ Vista de formulario para la lista de peliculas}

{ $Id: UPeliculasVistaForm.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, ExtCtrls, Mask, Grids, DBGrids, DB, Menus, HMUtils, ExtDlgs;

type
  TPeliculasVistaForm = class(TFrame)
    AbrirFotoDlg: TOpenPictureDialog;
    Label1: TStaticText;
    Label2: TStaticText;
    Label3: TStaticText;
    Label4: TStaticText;
    Label5: TStaticText;
    Label6: TStaticText;
    Label7: TStaticText;
    Label8: TStaticText;
    Label9: TStaticText;
    Label10: TStaticText;
    Label11: TStaticText;
    Label12: TStaticText;
    PrecioEdt: TDBEdit;
    DuracionEdt: TDBEdit;
    CopiasEdt: TDBEdit;
    AnoEdt: TDBEdit;
    DisponibleEdt: TDBEdit;
    CodigoEdt: TDBEdit;
    TituloEdt: TDBEdit;
    GeneroEdt: TDBEdit;
    FormatoEdt: TDBComboBox;
    PeliculasFotoPanel: TPanel;
    Foto: TImage;
    ActorEdt: TDBEdit;
    NotasEdt: TDBMemo;
    DirectorEdt: TDBEdit;
    PopupMenu1: TPopupMenu;
    Cargar1: TMenuItem;
    N1: TMenuItem;
    Eliminar1: TMenuItem;
    EditFormatosBtn: TButton;
    procedure FotoDblClick(Sender: TObject);
    procedure PasarSiguienteControl(Sender: TObject; var Key: Char);
    procedure Eliminar1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure FrameMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FrameMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure EditFormatosBtnClick(Sender: TObject);
  private
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    Procedure BlocCrtls;
    Procedure CargarFoto;
    procedure UpdateFormatoList;
  end;

var
  PeliculasVistaFormCurInst: TPeliculasVistaForm;
implementation

uses UModulo, UPrinsipal, HMConsts, VClubConsts, UFormatos, HMRegistry;

{$R *.DFM}

constructor TPeliculasVistaForm.Create(AOwner: TComponent);
begin
  try
    PeliculasVistaFormCurInst := inherited Create(AOwner);
    BevelInner := bvLowered;
    BevelKind := bkTile;
    BlocCrtls;
    CargarFoto;
    UpdateFormatoList;
  except
    Application.HandleException(Self);
  end;
end;

procedure TPeliculasVistaForm.BlocCrtls;
begin
  VC2MainForm.BloqCtrlCommand.Update;
  Modulo.BloquearDataControls(Self, VC2MainForm.BloqCtrlCommand.Checked);
end;

var
  FDefauldImage: string = '';
  
procedure TPeliculasVistaForm.CargarFoto;
var
  Archivo: String;

  procedure LoadDefauld;
  begin
    if FDefauldImage = '' then
      FDefauldImage := Reg.ReadString('Opciones|DefaultPeliculaImage',
        ExtractFilePath(ParamStr(0)) + 'DefaultImage.jpg');
    if FileExists(FDefauldImage) then
    try
      Foto.Picture.LoadFromFile(FDefauldImage);
    except
      { nada }
    end;
  end;
  
begin
  if Modulo = nil then Exit;
  Foto.Picture.Graphic := nil;
  Archivo := Modulo.tblPeliculasFoto.Value;
  if FileExists(Archivo) then
  try
    Foto.Picture.LoadFromFile(Archivo);
  except
    LoadDefauld;
  end else
    LoadDefauld;
end;


procedure TPeliculasVistaForm.FotoDblClick(Sender: TObject);
begin
  PopupMenu1Popup(PopupMenu1);
  if not Cargar1.Enabled then
    Exit;
  with Modulo, AbrirFotoDlg do
  begin
    FileName := '';
    if Execute then
    begin
      ForceDirectories(ExtractFileDir(tblPeliculasFoto.Value));
      SaveAsJpg(FileName, tblPeliculasFoto.Value, Foto.Width, Foto.Height);
      CargarFoto;
    end;
  end;
end;

procedure TPeliculasVistaForm.PasarSiguienteControl(Sender: TObject;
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

procedure TPeliculasVistaForm.Eliminar1Click(Sender: TObject);
begin
  if PreguntaDlg(SBorrarImagen, mbPreguntaDefBtn2) = mrYes then
  begin
    DeleteFile(Modulo.tblPeliculasFoto.Value);
    CargarFoto;
  end;
end;

procedure TPeliculasVistaForm.PopupMenu1Popup(Sender: TObject);
begin
  Cargar1.Enabled := (not Modulo.tblPeliculas.IsEmpty) and
     (Modulo.tblPeliculasCodigo.Value <> '');
  Eliminar1.Enabled := FileExists(Modulo.tblPeliculasFoto.Value);
end;

destructor TPeliculasVistaForm.Destroy;
begin
  PeliculasVistaFormCurInst := nil;
  inherited Destroy;
end;

procedure TPeliculasVistaForm.CMMouseEnter(var Message: TMessage);
begin
  PeliculasVistaFormCurInst := Self;
end;

procedure TPeliculasVistaForm.FrameMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if (Shift = [ssShift]) and Modulo.DSGuardarCambios(Modulo.tblPeliculas) then
  begin
    Modulo.tblPeliculas.Next;
    Handled := True;
  end;
end;

procedure TPeliculasVistaForm.FrameMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if (Shift = [ssShift]) and Modulo.DSGuardarCambios(Modulo.tblPeliculas) then
  begin
    Modulo.tblPeliculas.Prior;
    Handled := True;
  end;
end;

procedure TPeliculasVistaForm.UpdateFormatoList;
begin
  Modulo.GetFormatoList(FormatoEdt.Items);
end;

procedure TPeliculasVistaForm.EditFormatosBtnClick(Sender: TObject);
begin
  ShowFormatosForm;
end;

end.
