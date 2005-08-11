unit UEditPelicula;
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

{ $Id: UEditPelicula.pas,v 1.2.2.1 2005/05/09 21:38:26 hm Exp $ }
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UPeliculasVistaForm, StdCtrls, ExtCtrls, DB, UIStateForm;

type
  TEditPeliculaFrm = class(TUIStateForm)
    Panel1: TPanel;
    Button1: TButton;
    AceptarBtn: TButton;
    procedure FormCreate(Sender: TObject);
    procedure AceptarBtnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

{var
  EditPeliculaFrm: TEditPeliculaFrm;}

function EditPelicula: Boolean;
implementation

uses UModulo, HMConsts;

{$R *.DFM}

Function EditPelicula: Boolean;
Begin
  with TEditPeliculaFrm.Create(nil) do
  Try
    Result := ShowModal = mrOK;
    if not Result then
      Modulo.tblPeliculas.Cancel;
  Finally
    Free;
  end;
end;

procedure TEditPeliculaFrm.FormCreate(Sender: TObject);
begin
  with TPeliculasVistaForm.Create(Self) do
  Begin
    Parent := Self;
    AutoScroll := False;
    ActiveControl := CodigoEdt;
  end;
  if Modulo.tblPeliculas.State in [dsEdit, dsBrowse] then
    Caption := SEditPeli else
  if Modulo.tblPeliculas.State = dsInsert then
    Caption := SNuevaPelicula;
end;

procedure TEditPeliculaFrm.AceptarBtnClick(Sender: TObject);
begin
  PostRec(Modulo.tblPeliculas);
  ModalResult := mrOK;
end;

end.
