unit UPeliculasVistaRegilla;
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

{ Vista de regilla o Columnas/Filas para lista de peliculas }

{ $Id: UPeliculasVistaRegilla.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, EditGrd, HMDBGrid;

type
  TPeliculasVistaRegilla = class(TFrame)
    RegillaPeliculas: THMDBGrid;
    procedure RegillaPeliculasDblClick(Sender: TObject);
    procedure RegillaPeliculasKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

implementation

uses HMUtils, UModulo, UPrinsipal, UEditPelicula, HMConsts;

{$R *.DFM}

constructor TPeliculasVistaRegilla.Create(AOwner: TComponent);
Begin
  try
    inherited Create(AOwner);
    LoadGridFromReg(RegillaPeliculas);
  except
    Application.HandleException(Self);
  end;
end;

destructor TPeliculasVistaRegilla.Destroy;
Begin
  SaveGridToReg(RegillaPeliculas);
  inherited Destroy;
end;


procedure TPeliculasVistaRegilla.RegillaPeliculasDblClick(Sender: TObject);
begin
  CheckNoBasia(Modulo.tblPeliculas, SNoLista);
  EditPelicula;
end;

procedure TPeliculasVistaRegilla.RegillaPeliculasKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    RegillaPeliculasDblClick(Sender);
end;

end.
