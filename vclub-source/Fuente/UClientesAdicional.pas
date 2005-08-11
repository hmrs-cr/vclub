unit UClientesAdicional;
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

{ $Id: UClientesAdicional.pas,v 1.8.2.6 2005/05/09 21:38:24 hm Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, HMDBGrid, ExtCtrls, NewGroupBox, UIStateForm,
  DBCtrls, ExtDlgs, Menus;

type
  TClientesAdicionalFrm = class(TUIStateForm)
    GroupBox1: TNewGroupBox;
    DBGrid: THMDBGrid;
    Button1: TButton;
    Button2: TButton;
    DBNavigator1: TDBNavigator;
    Bevel1: TBevel;
    NewGroupBox1: TNewGroupBox;
    StaticText1: TStaticText;
    DBCheckBox1: TDBCheckBox;
    ClientesFotoPanel: TPanel;
    Foto: TImage;
    AbrirFotoDlg: TOpenPictureDialog;
    PopupMenu1: TPopupMenu;
    Cargar1: TMenuItem;
    N1: TMenuItem;
    Eliminar1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FotoDblClick(Sender: TObject);
    procedure Eliminar1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
  private
  public
    procedure CargarFoto;
  end;

var
  ClientesAdicionalFrm: TClientesAdicionalFrm;

function ShowClientesAddInfo: Boolean;
implementation

uses UModulo, UPrinsipal, HMConsts, HMUtils, UOpciones, HMRegistry;

{$R *.DFM}

function ShowClientesAddInfo: Boolean;
begin
  ClientesAdicionalFrm := TClientesAdicionalFrm.Create(Application);
  try
    Result := ClientesAdicionalFrm.ShowModal = mrOK;
  finally
    FreeAndNil(ClientesAdicionalFrm);
  end;
end;

procedure TClientesAdicionalFrm.FormCreate(Sender: TObject);
begin
  Caption := Format(SAditionalData, [Modulo.tblClientesNombre.Value]);
  Modulo.qryAutoriza.Open;
  CargarFoto;
end;

procedure TClientesAdicionalFrm.Button2Click(Sender: TObject);
begin
  PostRec(Modulo.qryAutoriza);
  PostRec(Modulo.tblClientes);
  ModalResult := mrOk;
end;

procedure TClientesAdicionalFrm.Button1Click(Sender: TObject);
begin
  Modulo.qryAutoriza.Cancel;
  Modulo.tblClientes.Cancel;
  ModalResult := mrCancel;
end;

procedure TClientesAdicionalFrm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if ModalResult <> mrOK then
    Modulo.qryAutoriza.Cancel;
  Modulo.qryAutoriza.Close;
end;

var
  FDefauldImage: string = '';
  
procedure TClientesAdicionalFrm.CargarFoto;
var
  Archivo: string;

  procedure LoadDefauld;
  begin
    if FDefauldImage = '' then
      FDefauldImage := Reg.ReadString('Opciones|DefaultClienteAddImage',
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
  Archivo := Modulo.qryAutorizaFoto.Value;
  if FileExists(Archivo) then
  try
    Foto.Picture.LoadFromFile(Archivo);
  except
    LoadDefauld;
  end else
    LoadDefauld;
end;

procedure TClientesAdicionalFrm.FotoDblClick(Sender: TObject);
begin
  PopupMenu1Popup(PopupMenu1);
  if not Cargar1.Enabled then
    Exit;
  with Modulo, AbrirFotoDlg do
  begin
    FileName := '';
    if Execute then
    begin
      ForceDirectories(ExtractFileDir(qryAutorizaFoto.Value));
      SaveAsJpg(FileName, qryAutorizaFoto.Value, Foto.Width, Foto.Height);
      CargarFoto;
    end;
  end;
end;

procedure TClientesAdicionalFrm.Eliminar1Click(Sender: TObject);
begin
  if PreguntaDlg(SBorrarImagen, mbPreguntaDefBtn2) = mrYes then
  begin
    DeleteFile(Modulo.qryAutorizaFoto.Value);
    CargarFoto;
  end;
end;

procedure TClientesAdicionalFrm.PopupMenu1Popup(Sender: TObject);
begin
  with Modulo do
  begin
    Cargar1.Enabled := (not qryAutoriza.IsEmpty) and
      ((qryAutorizaNombre.Value + qryAutorizaCedula.Value + qryAutorizaRelacion.Value) <> '');
    Eliminar1.Enabled := FileExists(qryAutorizaFoto.Value);
  end;
end;

end.
