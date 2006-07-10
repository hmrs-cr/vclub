unit UCancelDeudasFrm;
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

{ $Id: UCancelDeudasFrm.pas,v 1.1 2005/08/11 19:47:49 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, NewGroupBox;

type
  TCancelDeudadFrm = class(TForm)
    NewGroupBox1: TNewGroupBox;
    Label3: TStaticText;
    ConseptoEdt: TEdit;
    TotalCompraEdt: TEdit;
    Label1: TStaticText;
    Label8: TStaticText;
    CambioLbl: TStaticText;
    Label2: TStaticText;
    PagaConEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    procedure UpdateCambioLbl(Sender: TObject);
    procedure BlockChars(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CancelDeudadFrm: TCancelDeudadFrm;

implementation

uses HMUtils, HMConsts, UModulo, USeguridad;

{$R *.DFM}

procedure TCancelDeudadFrm.UpdateCambioLbl(Sender: TObject);
begin
  CambioLbl.Caption := FormatNum(StrToFloatDef(PagaConEdt.Text, 0) -
    StrToFloatDef(TotalCompraEdt.Text, 0));
end;

procedure TCancelDeudadFrm.BlockChars(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TCancelDeudadFrm.FormCreate(Sender: TObject);
begin
  UpdateCambioLbl(nil);
  Label1.Caption := Label1.Caption + CurrencyString;
  Label2.Caption := Label2.Caption + CurrencyString;
  Caption := Format(Caption, [Modulo.tblClientesNombre.Value]);
  TotalCompraEdt.ReadOnly := not EsAdministrador;
end;

procedure TCancelDeudadFrm.Button1Click(Sender: TObject);
begin
  if StrToFloatDef(PagaConEdt.Text, 0) < StrToFloatDef(TotalCompraEdt.Text, 0)  then
  Begin
    AtencionDlg(SNoAlcanza);
    PagaConEdt.SetFocus;
    Abort;
  end;
  if StrToFloatDef(TotalCompraEdt.Text, 0) = 0 then
  begin
    AtencionDlg(STotal0);
    TotalCompraEdt.SetFocus;
    Abort;
  end;
  ModalResult := mrOK;
end;

end.
