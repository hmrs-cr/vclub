unit UBuscarPelicula;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2007  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{ $Id: UBuscarPelicula.pas,v 1.1 2007/06/20 23:05:27 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, ZDataSet, UModulo, HMDBGrid,  
  ZAbstractRODataset, ZAbstractDataset;

type
  TBuscarPeliculaFrm = class(TForm)
    qryPeliculas: TZQuery;
    dsqryPeliculas: TDataSource;
    Button1: TButton;
    Button2: TButton;
    qryPeliculasCodigo: TStringField;
    qryPeliculasTitulo: TStringField;
    qryPeliculasDisponible: TSmallintField;
    NewGroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    CodigoEdt: TEdit;
    TituloEdt: TEdit;
    PeliculasGrid: THMDBGrid;
    StaticText1: TLabel;
    procedure CodigoEdtChange(Sender: TObject);
    procedure TituloEdtChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PeliculasGridDblClick(Sender: TObject);
    procedure PeliculasGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure CodigoEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BuscarPeliculaFrm: TBuscarPeliculaFrm;

implementation

uses UEditPelicula;

{$R *.DFM}

procedure TBuscarPeliculaFrm.CodigoEdtChange(Sender: TObject);
begin
  qryPeliculas.Locate(qryPeliculasCodigo.FieldName, CodigoEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TBuscarPeliculaFrm.TituloEdtChange(Sender: TObject);
begin
  qryPeliculas.Locate(qryPeliculasTitulo.FieldName, TituloEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

procedure TBuscarPeliculaFrm.FormCreate(Sender: TObject);
begin
  Modulo.DataSetBeforeOpen(qryPeliculas);
  qryPeliculas.Open;
end;

procedure TBuscarPeliculaFrm.PeliculasGridDblClick(Sender: TObject);
var
  SaveRec: TBookmark;
  SaveFiltered: Boolean;
begin
  SaveRec := Modulo.tblPeliculas.GetBookmark;
  SaveFiltered := Modulo.tblPeliculas.Filtered;
  try
    Modulo.tblPeliculas.Filtered := False;
    if Modulo.BuscarPelicula(qryPeliculasCodigo.Value) then
      EditPelicula;
  finally
    Modulo.tblPeliculas.Filtered := SaveFiltered;
    Modulo.tblPeliculas.GotoBookmark(SaveRec);
    Modulo.tblPeliculas.FreeBookmark(SaveRec);
  end;
end;

procedure TBuscarPeliculaFrm.PeliculasGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if qryPeliculasDisponible.Value <= 0 then
  begin
    PeliculasGrid.Canvas.Font.Color := clRed;
    PeliculasGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  end;
end;

procedure TBuscarPeliculaFrm.CodigoEdtKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_DOWN:
      begin
        Key := 0;
        qryPeliculas.Next;
      end;
    VK_UP:
      begin
        Key := 0;
        qryPeliculas.Prior;
      end;
  end;
end;

end.
