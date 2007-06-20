unit UFormatos;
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

{ $Id: UFormatos.pas,v 1.1 2005/08/11 19:47:49 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, HMDBGrid, ExtCtrls, DBCtrls;

type
  TFormatosFrm = class(TForm)
    DBNavigator1: TDBNavigator;
    FormatosGrid: THMDBGrid;
    Label8: TStaticText;
    StaticText1: TStaticText;
    Multa4defectoEdt: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    Bevel1: TBevel;
    Bevel2: TBevel;
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormatosFrm: TFormatosFrm;

procedure ShowFormatosForm;
implementation

uses UOpciones, HMRegistry, UPeliculasVistaForm, UModulo, USeguridad;

{$R *.dfm}

procedure ShowFormatosForm;
begin
  FormatosFrm := TFormatosFrm.Create(Application);
  try
    FormatosFrm.ShowModal;
  finally
    FreeAndNil(FormatosFrm);
  end;
end;

procedure TFormatosFrm.FormCreate(Sender: TObject);
begin
  Modulo.CheckDefaultFormatoList;
  Multa4defectoEdt.Text := FloatToStr(Reg.ReadFloat(SMontoExtraV, 200));
  StaticText1.Caption := CurrencyString;
  Modulo.tblFormatos.First;
end;

procedure TFormatosFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if ModalResult = mrOK then
  begin
    PostRec(Modulo.tblFormatos);
    if (not SequirityOptions.OpModOpciones) then
      CheckIfAdmin;
    Reg.WriteFloat(SMontoExtraV, StrToFloatDef(Multa4defectoEdt.Text,
      Reg.ReadFloat(SMontoExtraV, 200)));
  end else
    Modulo.tblFormatos.Cancel;
    
  if PeliculasVistaFormCurInst <> nil then
    PeliculasVistaFormCurInst.UpdateFormatoList;
end;

end.
