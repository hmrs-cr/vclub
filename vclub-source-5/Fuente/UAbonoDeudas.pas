unit UAbonoDeudas;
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

{ $Id: UAbonoDeudas.pas,v 1.1 2005/08/11 19:47:49 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, NewGroupBox;

type
  TAbonoDeudasFrm = class(TForm)
    NewGroupBox1: TNewGroupBox;
    Label3: TStaticText;
    ConseptoEdt: TEdit;
    Label1: TStaticText;
    Label2: TStaticText;
    PagaConEdt: TEdit;
    Button1: TButton;
    Button2: TButton;
    SaldoLbl: TStaticText;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure PagaConEdtKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    Saldo: Double;
  end;

var
  AbonoDeudasFrm: TAbonoDeudasFrm;

implementation

uses UModulo, HMUtils, HMConsts;

{$R *.dfm}

procedure TAbonoDeudasFrm.FormCreate(Sender: TObject);
begin
  Label2.Caption := Label2.Caption + CurrencyString;
  Caption := Format(Caption, [Modulo.tblClientesNombre.Value]);
end;

procedure TAbonoDeudasFrm.Button1Click(Sender: TObject);
begin
  if StrToFloat(PagaConEdt.Text) > Saldo then
  begin
    ErrorDlg(sAbonoMaySaldo);
    PagaConEdt.SetFocus;
    Exit;
  end;
  ModalResult := mrOk;
end;

procedure TAbonoDeudasFrm.PagaConEdtKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

end.
