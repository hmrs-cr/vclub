unit UYaVistas;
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

{ Muestra las peliculas vistas por el cliente o los clientes que han visto la pelicula }

{ $Id: UYaVistas.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, ComCtrls, UIStateForm, Grids, DBGrids, HMDBGrid,
  ToolWin, Db, DBTables, Menus;


type
  TShowVistasKind = (svkClientes, svkPeliculas);

  TYaVistasFrm = class(TUIStateForm)
    DBGrid: THMDBGrid;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    qryVistas: TQuery;
    dsVeses: TDataSource;
    qryVistasClienteId: TStringField;
    qryVistasPeliculaId: TStringField;
    qryVistasLastDate: TDateField;
    qryVistasCount: TSmallintField;
    qryVistasClienteNombre: TStringField;
    qryVistasPeliculaTitulo: TStringField;
    StatusBar: TStatusBar;
    PeliculasPopup: TPopupMenu;
    PeliAlqInfoItem: TMenuItem;
    PeliAlqJumpItem: TMenuItem;
    PopupMenu1: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    ClientesPopup: TPopupMenu;
    ClienteAlqInfoItem: TMenuItem;
    ClienteAlqJumpItem: TMenuItem;
    ToolButton4: TToolButton;
    StaticText: TStaticText;
    ComboBox: TComboBox;
    BuscarLbl: TStaticText;
    BuscarEdt: TEdit;
    ToolButton5: TToolButton;
    qryVistasLastReturn: TDateField;
    procedure ListaDblClick(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PeliAlqInfoItemClick(Sender: TObject);
    procedure ClienteAlqJumpItemClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
    procedure qryVistasBeforeOpen(DataSet: TDataSet);
    procedure qryVistasFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure BuscarEdtChange(Sender: TObject);
  private
    FShowVistasKind: TShowVistasKind;
  public
    constructor CreateList(AShowVistasKind: TShowVistasKind);
  end;


procedure ShowVistas(ShowVistasKind: TShowVistasKind);
implementation

uses UModulo, HMConsts, HMUtils, UEditPelicula, UEditCliente, UPrinsipal,
  UOpciones, HMRegistry, PrintDBGrid;

{$R *.DFM}

const
  SVistFiltPel = 'Opciones|VistFiltPel';
  SVistFiltCli = 'Opciones|VistFiltCli';

  feUltimaSemana = 0;
  feUltimoMes = 1;
  feUltimoAno = 2;
  feAll = 3;

procedure ShowVistas(ShowVistasKind: TShowVistasKind);
begin
  with TYaVistasFrm.CreateList(ShowVistasKind) do
  try
    ShowModal;
  finally
    Free;
  end;
end;


function GetTotalRecordCount(const KeyField, KeyVAlue: string): Integer;
begin
  with TQuery.Create(Application) do
  try
    BeforeOpen := Modulo.DataSetBeforeOpen;
    DatabaseName := Modulo.Database.DatabaseName;
    SQL.Text := Format(SSQLTotalVistas, [KeyField, KeyField, KeyValue]);
    Open;
    Result := FieldByName('Total').AsInteger;
    Close;
  finally
    Free;
  end;
end;

constructor TYaVistasFrm.CreateList(AShowVistasKind: TShowVistasKind);
begin
  Create(Application);
  FShowVistasKind := AShowVistasKind;
  case FShowVistasKind of
    svkClientes: begin
      if GetTotalRecordCount(qryVistasClienteId.FieldName,
        Modulo.tblClientesCarned.Value) = 0 then
      begin
        InfoDlg(Format(SClienteSinPeliculas, [Modulo.tblClientesNombre.Value]));
        Abort;
      end;
      DBGrid.Columns[0].Visible := False;                
      DBGrid.Columns[1].Visible := False;
      DBGrid.PopupMenu := PeliculasPopup;
      StaticText.Caption := SPeliVistasEn;
      BuscarLbl.Caption := BuscarLbl.Caption + DBGrid.Columns[2].Title.Caption;
      ComboBox.ItemIndex := Reg.ReadInteger(SVistFiltCli, feAll);
      ComboBoxChange(nil);
    end;
    svkPeliculas: begin
      if GetTotalRecordCount(qryVistasPeliculaId.FieldName,
        Modulo.tblPeliculasCodigo.Value) = 0 then
      begin
        InfoDlg(Format(SPeliculaSinClientes, [Modulo.tblPeliculasTitulo.Value]));
        Abort;
      end;
      DBGrid.Columns[2].Visible := False;
      DBGrid.Columns[3].Visible := False;
      DBGrid.PopupMenu := ClientesPopup;
      StaticText.Caption := SClientesVistasEn;
      BuscarLbl.Caption := BuscarLbl.Caption + DBGrid.Columns[0].Title.Caption;
      ComboBox.ItemIndex := Reg.ReadInteger(SVistFiltPel, feAll);
      ComboBoxChange(nil);
    end;
  end;
  DBGrid.ParentFont := True;
end;

procedure TYaVistasFrm.ListaDblClick(Sender: TObject);
begin
  with Modulo do
  case FShowVistasKind of
    svkPeliculas:
      if tblClientes.Locate(tblClientesCarned.FieldName, qryVistasClienteId.Value,
        [loCaseInsensitive]) then EditCliente;
    svkClientes:
      if BuscarPelicula(qryVistasPeliculaId.Value) then
        EditPelicula;
    end;
end;

procedure TYaVistasFrm.ToolButton3Click(Sender: TObject);
begin
  Close;
end;

procedure TYaVistasFrm.ToolButton1Click(Sender: TObject);
begin
  PrintGrid(DBGrid, VC2MainForm.Caption + ' - ' + Caption);
end;

procedure TYaVistasFrm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    Close;
end;

procedure TYaVistasFrm.PeliAlqInfoItemClick(Sender: TObject);
begin
  ListaDblClick(nil);
end;

procedure TYaVistasFrm.ClienteAlqJumpItemClick(Sender: TObject);
begin
  Close;
  with Modulo do
  case FShowVistasKind of
    svkClientes:
      SaltarAPelicula(qryVistasPeliculaId.Value);
    svkPeliculas:
      SaltarACliente(qryVistasClienteId.Value);
    end;
end;

procedure TYaVistasFrm.FormDestroy(Sender: TObject);
begin
  case FShowVistasKind of
    svkClientes:
      Reg.WriteInteger(SVistFiltCli, ComboBox.ItemIndex);
    svkPeliculas:
      Reg.WriteInteger(SVistFiltPel, ComboBox.ItemIndex);
  end;
end;

procedure TYaVistasFrm.ComboBoxChange(Sender: TObject);
begin
  case FShowVistasKind of
    svkClientes:
      if (ComboBox.ItemIndex >= 0) and (ComboBox.ItemIndex <> feAll) then
        Caption := SYaVistasClientes + SEn + ComboBox.Items[ComboBox.ItemIndex] + SPor + Modulo.tblClientesNombre.Value
      else
        Caption := SYaVistasClientes + SPor + Modulo.tblClientesNombre.Value;
    svkPeliculas:
      if (ComboBox.ItemIndex >= 0) and (ComboBox.ItemIndex <> feAll) then
        Caption := SYaVistasPeliculas + Modulo.tblPeliculasTitulo.Value + SEn + ComboBox.Items[ComboBox.ItemIndex]
      else
        Caption := SYaVistasPeliculas + Modulo.tblPeliculasTitulo.Value;
  end;

  qryVistas.Close;
  qryVistas.Filtered := ComboBox.ItemIndex <> feAll;
  qryVistas.Open;
  qryVistas.Refresh;
  StatusBar.SimpleText := Format(STotal, [qryVistas.RecordCount]);
end;

procedure TYaVistasFrm.qryVistasBeforeOpen(DataSet: TDataSet);
begin
  Modulo.DataSetBeforeOpen(qryVistas);
  case FShowVistasKind of
    svkClientes:
      qryVistas.SQL.Text := Format(SSQLVistasClientes, [Modulo.tblClientesCarned.Value]);
    svkPeliculas:
      qryVistas.SQL.Text := Format(SSQLVistasPeliculas, [Modulo.tblPeliculasCodigo.Value]);
  end;
end;

procedure TYaVistasFrm.qryVistasFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  Ahora: Integer;
  LastDate: Integer;
begin
  Ahora := Trunc(Now);
  LastDate := Trunc(qryVistasLastDate.Value);
  case ComboBox.ItemIndex of
    feUltimaSemana: Accept := (LastDate >= Ahora - 7) and (LastDate <= Ahora);
    feUltimoMes: Accept := (LastDate >= Ahora - 30) and (LastDate <= Ahora);
    feUltimoAno: Accept := (LastDate >= Ahora - 365) and (LastDate <= Ahora);
    feAll: Accept := True;
  end;
end;

procedure TYaVistasFrm.BuscarEdtChange(Sender: TObject);
begin
  case FShowVistasKind of
    svkClientes:
      qryVistas.Locate(qryVistasPeliculaId.FieldName, BuscarEdt.Text,
         [loCaseInsensitive, loPartialKey]);
    svkPeliculas:
      qryVistas.Locate(qryVistasClienteId.FieldName, BuscarEdt.Text,
         [loCaseInsensitive, loPartialKey]);
  end;
end;

end.
