unit UEstadisticas;

{ $Id: UEstadisticas.pas,v 1.4 2007/06/29 19:27:49 ranametal Exp $ }

interface

uses 
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Db, ZDataSet, TeEngine, Series, TeeProcs, Chart, StdCtrls,
  ComCtrls, ToolWin, ZAbstractRODataset, ZAbstractDataset;

type
  TEstadisticasFrm = class(TFrame)
    PageControl: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    qryClientes: TZQuery;
    qryClientesClienteId: TStringField;
    qryClientesClienteNombre: TStringField;
    ToolBar1: TToolBar;
    StaticText3: TStaticText;
    Edit3: TEdit;
    ClientesCountEdt: TUpDown;
    StaticText4: TStaticText;
    ClientesDaysCountEdt: TUpDown;
    Edit4: TEdit;
    ClientesMetricLst: TComboBox;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    GuardarDlg: TSaveDialog;
    ClientesChart: TChart;
    ClientesSeries: TBarSeries;
    ToolBar2: TToolBar;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    StaticText1: TStaticText;
    Edit1: TEdit;
    PeliculasCountEdt: TUpDown;
    StaticText2: TStaticText;
    Edit2: TEdit;
    PeliculasDaysCountEdt: TUpDown;
    PeliculasMetricLst: TComboBox;
    PeliculasChart: TChart;
    PeliculasSeries: TBarSeries;
    qryPeliculas: TZQuery;
    qryPeliculasPeliculaId: TStringField;
    qryPeliculasPeliculaTitulo: TStringField;
    qryPeliculasTotal: TLargeintField;
    qryClientesTotal: TLargeintField;
    procedure ClientesUpdateQuery(Sender: TObject);
    procedure ClientesUpdateBars(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ClientesChartGetAxisLabel(Sender: TChartAxis;
      Series: TChartSeries; ValueIndex: Integer; var LabelText: String);
    procedure PeliculasUpdateQuery(Sender: TObject);
    procedure PeliculasUpdateBars(Sender: TObject);
  private
    function GetStartDate: TDate;
  public
    constructor Create(AComponent: TComponent); override;
    procedure TabSheetActivated(Sender: TObject);
  end;

var
  EstadisticasSec: TTabSheet = nil;

procedure AddEstadisticasInfoTabSheet;
implementation

uses
  UModulo, HMConsts, HMUtils, UPrinsipal, JPEG, SQLQueries, HMRegistry;

{$R *.DFM}

const
  mlDias = 0;
  mlSemanas = 1;
  mlMeses = 2;
  mlAnos = 3;

procedure AddEstadisticasInfoTabSheet;
begin
  if EstadisticasSec <> nil then
    Exit;
  if Reg.ReadBool(SStatics, True) then
  begin
    EstadisticasSec := VC2MainForm.AddInfoTab(SEstadisticas);
    with TEstadisticasFrm.Create(VC2MainForm) do
    begin
      Parent := EstadisticasSec;
      TVCInfoTabSheet(EstadisticasSec).OnTabActivated := TabSheetActivated;
    end;
  end;
end;

constructor TEstadisticasFrm.Create(AComponent: TComponent);
begin
  inherited Create(AComponent);
  try
    qryClientes.BeforeOpen := Modulo.DataSetBeforeOpen;
    qryPeliculas.BeforeOpen := Modulo.DataSetBeforeOpen;
    ClientesMetricLst.ItemIndex := mlDias;
    PeliculasMetricLst.ItemIndex := mlDias;
    FixXPToolBarButtons(Self);
  except
    Application.HandleException(Self);
  end;
end;

function TEstadisticasFrm.GetStartDate: TDate;
const
  Dias = 1;
  Semanas = 7;
  Meses = 30;
  Anos = 365;
  MultFact: array[mlDias..mlAnos] of Integer = (Dias, Semanas, Meses, Anos);
var
  MetricsLst: TComboBox;
  DaysCountEdt: TUpDown;
begin
  if PageControl.ActivePageIndex = 0 then
  begin
    MetricsLst := ClientesMetricLst;
    DaysCountEdt := ClientesDaysCountEdt;
  end else
  begin
    MetricsLst := PeliculasMetricLst;
    DaysCountEdt := PeliculasDaysCountEdt;
  end;

  if MetricsLst.ItemIndex > -1 then
    Result := Date - DaysCountEdt.Position * MultFact[MetricsLst.ItemIndex]
  else
    Result := Date;
end;

procedure TEstadisticasFrm.ClientesUpdateQuery(Sender: TObject);
begin
  qryClientes.Close;
  qryClientes.Sql.Text := Format(SClientesStaticsSQL, [Date2SQLDate(GetStartDate),
    Date2SQLDate(Date)]);
  qryClientes.Open;
  ClientesUpdateBars(nil);
end;

procedure TEstadisticasFrm.ClientesUpdateBars(Sender: TObject);
var
  C: Integer;
  Articulo: string;
begin
  if not qryClientes.Active then
    Exit;
    
  ClientesSeries.Clear;
  if ClientesMetricLst.ItemIndex = mlSemanas then
    Articulo := SArtFem
  else
    Articulo := SArtMas;
  ClientesChart.Title.Text.Text := Format(SClientesChartTitle,
    [ClientesCountEdt.Position, Articulo, ClientesDaysCountEdt.Position,
      ClientesMetricLst.Items[ClientesMetricLst.ItemIndex]]);

  C := 0;
  qryClientes.First;
  while not qryClientes.Eof do
  begin
    Inc(C);
    ClientesSeries.AddBar(qryClientesTotal.AsInteger, qryClientesClienteNombre.Value, clTeeColor);
    if C >= ClientesCountEdt.Position then
      Exit;
    qryClientes.Next;
  end;
end;

procedure TEstadisticasFrm.ToolButton1Click(Sender: TObject);
var
  Bitmap: TBitmap;
  Jpg: TJPEGImage;
  Chart: TChart;
begin
  if GuardarDlg.Execute then
  begin
    Bitmap := TBitmap.Create;
    try
      if PageControl.ActivePageIndex = 0 then
        Chart := ClientesChart
      else
        Chart := PeliculasChart;
      Bitmap.Width := Chart.Width;
      Bitmap.Height := Chart.Height;
      Chart.Draw(Bitmap.Canvas, Rect(0, 0, Bitmap.Width, Bitmap.Height));
      Jpg := TJPEGImage.Create;
      try
        Jpg.Assign(Bitmap);
        Jpg.SaveToFile(GuardarDlg.FileName);
      finally
        Jpg.Free;
      end;
    finally
      Bitmap.Free;
    end;
  end;
end;

procedure TEstadisticasFrm.ClientesChartGetAxisLabel(Sender: TChartAxis;
  Series: TChartSeries; ValueIndex: Integer; var LabelText: String);
begin
  if ValueIndex < 0 then Exit;
  LabelText :=  '';
end;

procedure TEstadisticasFrm.PeliculasUpdateQuery(Sender: TObject);
begin
  qryPeliculas.Close;
  qryPeliculas.Sql.Text := Format(SPeliculasStaticsSQL, [Date2SQLDate(GetStartDate),
   Date2SQLDate(Date)]);
  qryPeliculas.Open;
  PeliculasUpdateBars(nil);
end;

procedure TEstadisticasFrm.PeliculasUpdateBars(Sender: TObject);
var
  C: Integer;
  Articulo: string;
begin
  if not qryPeliculas.Active then
    Exit;
    
  PeliculasSeries.Clear;
  if PeliculasMetricLst.ItemIndex = mlSemanas then
    Articulo := SArtFem
  else
    Articulo := SArtMas;
  PeliculasChart.Title.Text.Text := Format(SPeliculasChartTitle,
    [PeliculasCountEdt.Position, Articulo, PeliculasDaysCountEdt.Position,
      PeliculasMetricLst.Items[PeliculasMetricLst.ItemIndex]]);
  C := 0;
  qryPeliculas.First;
  while not qryPeliculas.Eof do
  begin
    Inc(C);
    PeliculasSeries.AddBar(qryPeliculasTotal.AsInteger, qryPeliculasPeliculaTitulo.Value, clTeeColor);
    if C >= PeliculasCountEdt.Position then
      Exit;
    qryPeliculas.Next;
  end;
end;


procedure TEstadisticasFrm.TabSheetActivated(Sender: TObject);
begin
  if not qryClientes.Active then
    ClientesUpdateQuery(nil);
  if not qryPeliculas.Active then
    PeliculasUpdateQuery(nil);
end;

end.
