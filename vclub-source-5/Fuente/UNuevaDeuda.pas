unit UNuevaDeuda;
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

{ Formulario para agregar nueva deuda a la lista de deudas del cliente }

{ $Id: UNuevaDeuda.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TNuevaDeudaFrm = class(TForm)
    Label3: TStaticText;
    ConseptoEdt: TEdit;
    Label1: TStaticText;
    TotalCompraEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BlockChars(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  NuevaDeudaFrm: TNuevaDeudaFrm;

implementation

uses HMUtils, HMConsts;

{$R *.DFM}

procedure TNuevaDeudaFrm.Button1Click(Sender: TObject);
begin
  if StrToFloatDef(TotalCompraEdt.Text, 0) = 0 then
  begin
    AtencionDlg(STotal0);
    TotalCompraEdt.SetFocus;
    Abort;
  end;
  ModalResult := mrOK;
end;

procedure TNuevaDeudaFrm.FormCreate(Sender: TObject);
begin
   Label1.Caption := Label1.Caption + CurrencyString;
end;

procedure TNuevaDeudaFrm.BlockChars(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

end.
