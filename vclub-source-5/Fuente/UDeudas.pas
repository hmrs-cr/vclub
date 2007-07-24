unit UDeudas;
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

{ $Id: UDeudas.pas,v 1.5 2007/07/10 19:07:10 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, ZDataSet, Grids, DBGrids, HMDBGrid, ComCtrls,
  ExtCtrls, DBCtrls, ToolWin, ZAbstractRODataset, ZAbstractDataset;

type
  TDeudasFrm = class(TForm)
    StatusBar: TStatusBar;
    PageControl1: TPageControl;
    DeudasSheet: TTabSheet;
    PagosSheet: TTabSheet;
    NuevaBtn: TButton;
    EliminarBtn: TButton;
    CancelarBtn: TButton;
    CerrarBtn: TButton;
    DeudasGrid: THMDBGrid;
    qryDeudas: TZQuery;
    qryDeudasFecha: TDateField;
    qryDeudasHora: TTimeField;
    qryDeudasClienteId: TStringField;
    qryDeudasMonto: TFloatField;
    qryDeudasConsepto: TStringField;
    dsDeudas: TDataSource;
    Button1: TButton;
    qryPagos: TZQuery;
    dsPagos: TDataSource;
    qryPagosFecha: TDateField;
    qryPagosHora: TTimeField;
    qryPagosIngreso: TFloatField;
    qryPagosConsepto: TStringField;
    TotalPagosLbl: TLabel;
    AlquiladasHerBar: TToolBar;
    PagosFecha1: TDateTimePicker;
    Label4: TLabel;
    PagosFecha2: TDateTimePicker;
    ToolButton32: TToolButton;
    ToolButton6: TToolButton;
    ToolButton35: TToolButton;
    MostrarTodasChk: TCheckBox;
    PagosGrid: THMDBGrid;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    AbonoBtn: TButton;
    qryDeudasId: TIntegerField;
    procedure FormCreate(Sender: TObject);
    procedure CancelarBtnClick(Sender: TObject);
    procedure DeudasGridCellClick(Column: TColumn);
    procedure DeudasGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure EliminarBtnClick(Sender: TObject);
    procedure NuevaBtnClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure qryPagosAfterOpen(DataSet: TDataSet);
    procedure MostrarTodasChkClick(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure PagosFecha1Change(Sender: TObject);
    procedure qryPagosFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure ToolButton1Click(Sender: TObject);
    procedure AbonoBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    FSelCount: Integer;
    FDeudasSelected: TStringList;
    procedure UpdateStatusBar;
    procedure DeleteSelected;
    procedure UpdateButtons;
    procedure SetDeudaSelected(const Id: Integer; const NewVal: Boolean);
    function GetDeudaSelected(const Id: Integer): Boolean;
  public
    procedure SelectAll;
    function GetTotalAPagar: Double;
  end;

var
  DeudasFrm: TDeudasFrm;

function MostrarDeudas: Boolean;
implementation

uses UModulo, HMUtils, UCancelDeudasFrm, DBConsts, UNuevaDeuda, HMConsts,
  USeguridad, VClubConsts, PrintDBGrid, UOpciones, HMRegistry, UAbonoDeudas;

{$R *.DFM}

function MostrarDeudas: Boolean;
begin
  DeudasFrm := TDeudasFrm.Create(Application);
  try
    DeudasFrm.qryDeudas.Open;
    DeudasFrm.qryPagos.Open;
    DeudasFrm.SelectAll;
    DeudasFrm.UpdateButtons;
    DeudasFrm.UpdateStatusBar;
    Result := DeudasFrm.ShowModal = mrOK;
  finally
    FreeAndNil(DeudasFrm);
  end;
end;

{ TDeudasFrm }

procedure TDeudasFrm.SelectAll;
var
  Bookmark: TBookmark;
begin
  qryDeudas.DisableControls;
  Bookmark := qryDeudas.GetBookmark;
  try
    qryDeudas.First;
    while not qryDeudas.Eof do
    begin
      SetDeudaSelected(qryDeudasId.Value, True);
      qryDeudas.Next;
    end;
    qryDeudas.GotoBookmark(Bookmark);
  finally
    qryDeudas.FreeBookmark(Bookmark);
    qryDeudas.EnableControls;
  end;
end;

procedure TDeudasFrm.FormCreate(Sender: TObject);
begin
  PagosFecha1.Date := Date;
  PagosFecha2.Date := PagosFecha1.Date;
  DeudasGrid.Columns[0].Width := CheckWidth;
  PageControl1Change(PageControl1);
  MostrarTodasChkClick(MostrarTodasChk);
end;

procedure UpdateAlquiladaDeudaId(DeudaId, ContaEntryId: Integer);
begin
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := Format('SELECT * FROM alquiladas WHERE DeudaId=%d', [DeudaId]);
    Open;
    if RecordCount > 0 then
    begin
      Edit;
      FieldByName('ContaIds').AsString  := FieldByName('ContaIds').AsString +
         IntToStr(ContaEntryId) + sLineBreak;
      Post;
    end;
    Close;
  finally
    Free;
  end;
end;

procedure TDeudasFrm.CancelarBtnClick(Sender: TObject);
begin
  with TCancelDeudadFrm.Create(Self) do
  try
    TotalCompraEdt.Text := FloatToStr(GetTotalAPagar);

    if ShowModal <> mrOK then
      Exit;


    Modulo.AddContaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
        StrToFloat(TotalCompraEdt.Text));
 (*   qryDeudas.DisableControls;
    try
      qryDeudas.First;
      while not qryDeudas.Eof do
      begin
        if qryDeudasSelected.Value then
        begin
          UpdateAlquiladaDeudaId(qryDeudasId.Value,

         Modulo.AddContaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
            qryDeudasMonto.Value));
          qryDeudas.Next;
        end;
      end;
      qryDeudas.First;
    finally
      qryDeudas.EnableControls;
    end;*)


    DeleteSelected;

    Self.ModalResult := mrOK;
  finally
    Free;
  end;
end;

function TDeudasFrm.GetTotalAPagar: Double;
var
  Bookmark: TBookmark;
begin
  qryDeudas.DisableControls;
  Bookmark := qryDeudas.GetBookmark;
  Result := 0;
  FSelCount := 0;
  try
    qryDeudas.First;
    while not qryDeudas.Eof do
    begin
      if GetDeudaSelected(qryDeudasId.Value) then
      begin
        Result := Result + qryDeudasMonto.Value;
        Inc(FSelCount);
      end;
      qryDeudas.Next;
    end;
    qryDeudas.GotoBookmark(Bookmark);
  finally
    qryDeudas.FreeBookmark(Bookmark);
    qryDeudas.EnableControls;
  end;
end;


procedure TDeudasFrm.DeudasGridCellClick(Column: TColumn);
begin
  if (DeudasGrid.GetDataCellUnderMouse.X = 0) and (qryDeudas.RecordCount > 0)then
  begin
    SetDeudaSelected(qryDeudasId.Value, not GetDeudaSelected(qryDeudasId.Value));
    DeudasGrid.Repaint;
    UpdateStatusBar;
    UpdateButtons;
  end;
end;

procedure TDeudasFrm.DeudasGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if DataCol = 0 then
    DrawCheckBox(DeudasGrid.Canvas, Rect, GetDeudaSelected(qryDeudasId.Value))
  else
    DeudasGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TDeudasFrm.UpdateStatusBar;
begin
  if PageControl1.ActivePageIndex = 0 then
  begin
    if qryDeudas.Active then
      StatusBar.SimpleText := Format(SDeudasStatusText, [FormatNum(GetTotalAPagar),
        FSelCount, qryDeudas.RecordCount]);
  end else
  begin
    if qryPagos.Active then
    begin
      StatusBar.SimpleText := Format(sTotal, [qryPagos.RecordCount]);
      qryPagosAfterOpen(qryPagos);
    end;
  end;
end;

procedure TDeudasFrm.DeleteSelected;
begin
  qryDeudas.DisableControls;
  try
    qryDeudas.First;
    while not qryDeudas.Eof do
    begin
      if GetDeudaSelected(qryDeudasId.Value) then
        qryDeudas.Delete
      else
        qryDeudas.Next;
    end;
    qryDeudas.First;
  finally
    qryDeudas.EnableControls;
  end;
  UpdateStatusBar;
  Modulo.qryDeudosos.Close;
end;

procedure TDeudasFrm.EliminarBtnClick(Sender: TObject);
begin
  if not SequirityOptions.OpDelDeudas then
    CheckIfAdmin;

  if PreguntaDlg(SDelDeudasConfirm,  mbPreguntaDefBtn2) = mrYes then
  begin
    DeleteSelected;
    UpdateButtons;
  end;
end;

procedure TDeudasFrm.NuevaBtnClick(Sender: TObject);
begin
  if not SequirityOptions.OpAddDeudas then
    CheckIfAdmin;
    
  with TNuevaDeudaFrm.Create(Self) do
  try
    if ShowModal <> mrOK then
      Exit;

    Modulo.AddDeudaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
      StrToFloatDef(TotalCompraEdt.Text, 0));

    qryDeudas.Close;
    qryDeudas.Open;

    UpdateButtons;
    UpdateStatusBar;
  finally
    Free;
  end;
end;

procedure TDeudasFrm.UpdateButtons;

  function DeudasSelCount: Integer;
  var
    Bookmark: TBookmark;
  begin
    Result := 0;
    qryDeudas.DisableControls;
    Bookmark := qryDeudas.GetBookmark;
    try
      qryDeudas.First;
      while not qryDeudas.Eof do
      begin
        if GetDeudaSelected(qryDeudasId.Value) then
          Inc(Result);
        qryDeudas.Next;
      end;
      qryDeudas.GotoBookmark(Bookmark);
    finally
      qryDeudas.FreeBookmark(Bookmark);
      qryDeudas.EnableControls;
    end;
  end;

begin
  CancelarBtn.Enabled := DeudasSelCount > 0;
  AbonoBtn.Enabled := CancelarBtn.Enabled;
  EliminarBtn.Enabled := CancelarBtn.Enabled;
end;

procedure TDeudasFrm.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePageIndex = 0 then
    Caption := Format(sDeudas, [Modulo.tblClientesNombre.Value])
  else
    Caption := Format(sPagos, [Modulo.tblClientesNombre.Value]);
  UpdateStatusBar;
end;

procedure TDeudasFrm.qryPagosAfterOpen(DataSet: TDataSet);
var
  TotalPagos: Double;
begin
  TotalPagos := 0;
  qryPagos.DisableControls;
  try
    qryPagos.First;
    while not qryPagos.Eof do
    begin
      TotalPagos := TotalPagos + qryPagosIngreso.Value;
      qryPagos.Next;
    end;
    TotalPagosLbl.Caption := Format(sTotalPagos, [FormatNum(TotalPagos)]);
    qryPagos.First;
  finally
    qryPagos.EnableControls;
  end;
end;

procedure TDeudasFrm.MostrarTodasChkClick(Sender: TObject);
begin
  qryPagos.Filtered := MostrarTodasChk.Checked;
  ToolButton6.Enabled := qryPagos.Filtered;
  PagosFecha1.Enabled := ToolButton6.Enabled;
  PagosFecha2.Enabled := ToolButton6.Enabled;
  UpdateStatusBar;
end;

procedure TDeudasFrm.ToolButton6Click(Sender: TObject);
var
  Fecha: TDate;
begin
  Fecha := PagosFecha1.Date;
  if SeleccionarFecha(Fecha) then
  begin
    PagosFecha1.Date := Fecha;
    PagosFecha2.Date := Fecha;
    PagosFecha1Change(PagosFecha1);
  end;
end;

procedure TDeudasFrm.PagosFecha1Change(Sender: TObject);
begin
  qryPagos.Filtered := True;
  UpdateStatusBar;
end;

procedure TDeudasFrm.qryPagosFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  D1, D2, D3: Integer;
begin
  D1 := DateTimeToTimeStamp(qryPAgosFecha.Value).Date;
  D2 := DateTimeToTimeStamp(PagosFecha1.Date).Date;
  D3 := DateTimeToTimeStamp(PagosFecha2.Date).Date;
  Accept := (D1 >= D2) and (D1 <= D3);
end;

procedure TDeudasFrm.ToolButton1Click(Sender: TObject);
begin
  PrintGrid(PagosGrid, Caption);
end;


procedure TDeudasFrm.AbonoBtnClick(Sender: TObject);
var
  ContaEntryMonto, SaveDeudasMonto, Diff, Abono: Double;
  ContaEntryId: Integer;
begin
  with TAbonoDeudasFrm.Create(Self) do
  try
    Saldo := GetTotalAPagar;
    SaldoLbl.Caption := FormatNum(Saldo);

    if ShowModal <> mrOk then
      Exit;

    Abono := StrToFloat(PagaConEdt.Text);

    qryDeudas.DisableControls;
    try
      qryDeudas.First;
      while not qryDeudas.Eof do
      begin
        if GetDeudaSelected(qryDeudasId.Value) then
        begin
          Diff := qryDeudasMonto.Value - Abono;
          if Diff <= 0 then
          begin
             ContaEntryId := Modulo.AddContaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
               qryDeudasMonto.Value);
             UpdateAlquiladaDeudaId(qryDeudasId.Value, ContaEntryId);
             Abono := (Abono - qryDeudasMonto.Value);
             qryDeudas.Delete;
             if Diff = 0 then
               Break;
          end else
          begin
            SaveDeudasMonto := qryDeudasMonto.Value;
            EditRec(qryDeudas);
            qryDeudasMonto.Value := Diff;
            PostRec(qryDeudas);
            ContaEntryMonto := SaveDeudasMonto - Diff;
            if ContaEntryMonto > 0 then
            begin
              ContaEntryId := Modulo.AddContaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
                 ContaEntryMonto);
              UpdateAlquiladaDeudaId(qryDeudasId.Value, ContaEntryId);
            end;
            Break;
          end;
        end else
          qryDeudas.Next;
      end;
      qryDeudas.First;
    finally
      qryDeudas.EnableControls;
    end;
  finally
    Free;
  end;
  UpdateButtons;
  UpdateStatusBar;
  if Modulo.qryDeudosos.Active then
    Modulo.qryDeudosos.Refresh;
  qryPagos.Close;
  qryPagos.Open;
end;

procedure TDeudasFrm.FormDestroy(Sender: TObject);
begin
  FDeudasSelected.Free;
end;

function TDeudasFrm.GetDeudaSelected(const Id: Integer): Boolean;
begin
  Result := GetSelectedList(FDeudasSelected, IntToStr(Id));
end;

procedure TDeudasFrm.SetDeudaSelected(const Id: Integer;
  const NewVal: Boolean);
begin
  SetSelectedList(FDeudasSelected, IntToStr(qryDeudasId.Value), NewVal);
end;

initialization

end.
