unit UClientesVistaRegilla;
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

{ $Id: UClientesVistaRegilla.pas,v 1.1 2005/08/11 19:47:49 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, EditGrd, HMUtils, ExtCtrls, Buttons, StdCtrls, HMDBGrid;

type
  TClientesVistaRegilla = class(TFrame)
    RegillaClientes: THMDBGrid;
    procedure RegillaClientesDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure RegillaClientesDblClick(Sender: TObject);
    procedure RegillaClientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

implementation

uses UModulo, UPrinsipal, UAgregarPeliculas, UEditCliente,
  UPeliculasVistaRegilla, HMConsts, UOpciones;

{$R *.DFM}

constructor TClientesVistaRegilla.Create(AOwner: TComponent);
begin
  try
    inherited Create(AOwner);
    LoadGridFromReg(RegillaClientes);
  except
    Application.HandleException(Self);
  end;
end;

destructor TClientesVistaRegilla.Destroy;
Begin
  SaveGridToReg(RegillaClientes);
  inherited Destroy;
end;


procedure TClientesVistaRegilla.RegillaClientesDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  with Modulo do
  begin
    if VC2MainForm.EsClienteActualAltamenteMoroso then
    begin
      RegillaClientes.Canvas.Font.Color := clRed;
      RegillaClientes.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    end else
    if (not tblClientes.ControlsDisabled) and (Column.Field = tblClientesNacimiento) and
    Aniversario(Column.Field.AsDateTime) then
    Begin
      RegillaClientes.Canvas.Font.Color := clBlue;
      RegillaClientes.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    end;
  end;
end;

procedure TClientesVistaRegilla.RegillaClientesDblClick(Sender: TObject);
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
  EditCliente;
end;

procedure TClientesVistaRegilla.RegillaClientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    RegillaClientesDblClick(Sender);
end;

end.
