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
    ContaTabSheet: TTabSheet;
    ToolBar3: TToolBar;
    ToolButton5: TToolButton;
    StaticText5: TStaticText;
    ContaByComboBox: TComboBox;
    qryConta: TZQuery;
    ContaChart: TChart;
    Series2: TBarSeries;
    ByMesPanel: TPanel;
    ByDayPanel: TPanel;
    StaticText8: TStaticText;
    DatePicker2: TDateTimePicker;
    DatePicker1: TDateTimePicker;
    StaticText9: TStaticText;
    MesComboBox1: TComboBox;
    StaticText6: TStaticText;
    ToolButton7: TToolButton;
    AnoComboBox1: TComboBox;
    StaticText7: TStaticText;
    MesComboBox2: TComboBox;
    AnoComboBox2: TComboBox;
    ToolButton6: TToolButton;
    ToolButton8: TToolButton;
    ByYearPanel: TPanel;
    StaticText10: TStaticText;
    AnoComboBox21: TComboBox;
    StaticText11: TStaticText;
    AnoComboBox22: TComboBox;
    procedure ClientesUpdateQuery(Sender: TObject);
    procedure ClientesUpdateBars(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ClientesChartGetAxisLabel(Sender: TChartAxis;
      Series: TChartSeries; ValueIndex: Integer; var LabelText: String);
    procedure PeliculasUpdateQuery(Sender: TObject);
    procedure PeliculasUpdateBars(Sender: TObject);
    procedure ContaUpdateQuery(Sender: TObject);
    procedure PageControlChange(Sender: TObject);
  private
    function GetStartDate: TDate;
    procedure UpdateHint(Sender: TObject);
  public
    constructor Create(AComponent: TComponent); override;
    procedure TabSheetActivated(Sender: TObject);
  end;

var
  EstadisticasSec: TTabSheet = nil;

procedure AddEstadisticasInfoTabSheet;
implementation

uses
  UModulo, HMConsts, HMUtils, UPrinsipal, JPEG, SQLQueries, HMRegistry,
  DateUtils;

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
      TVCInfoTabSheet(EstadisticasSec).OnUpdateHint := UpdateHint;
    end;
  end;
end;

constructor TEstadisticasFrm.Create(AComponent: TComponent);
var
  YearsText: string;

  procedure FillComboBoxYears(ComboBox: TComboBox);
  begin
    if YearsText = '' then
      with TZQuery.Create(nil) do
      try
        BeforeOpen := Modulo.DataSetBeforeOpen;
        SQL.Text := sSQLGetYears;
        Open;
        First;
        while not Eof do
        begin
          YearsText := YearsText + FieldByName('Ano').AsString + sLineBreak;
          Next;
        end;
        YearsText := Trim(YearsText);
      finally
        Free;
      end;
    ComboBox.Items.Text := YearsText;
  end;

begin
  inherited Create(AComponent);
  try
    YearsText := '';
    qryClientes.BeforeOpen := Modulo.DataSetBeforeOpen;
    qryPeliculas.BeforeOpen := Modulo.DataSetBeforeOpen;
    qryConta.BeforeOpen := Modulo.DataSetBeforeOpen;
    ClientesMetricLst.ItemIndex := mlDias;
    PeliculasMetricLst.ItemIndex := mlDias;
    Series2.ValueFormat := CurrencyString + '##.###.###,##';
    ContaChart.LeftAxis.AxisValuesFormat := Series2.ValueFormat;

    DatePicker1.Date := Date - 7;
    DatePicker2.Date := Date;

    FillComboBoxYears(AnoComboBox1);
    FillComboBoxYears(AnoComboBox2);
    AnoComboBox1.ItemIndex := AnoComboBox1.Items.Count - 1;
    AnoComboBox2.ItemIndex := AnoComboBox2.Items.Count - 1;

    MesComboBox1.ItemIndex := 0;
    MesComboBox2.ItemIndex := MonthOf(Date) - 1;

    FillComboBoxYears(AnoComboBox21);
    FillComboBoxYears(AnoComboBox22);
    AnoComboBox21.ItemIndex := 0;
    AnoComboBox22.ItemIndex := AnoComboBox22.Items.Count - 1;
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
    case PageControl.ActivePageIndex of
      0: Chart := ClientesChart;
      1: Chart := PeliculasChart
    else
      Chart := ContaChart;
    end;
    Bitmap := TBitmap.Create;
    try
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

{const
  Meses: array[1..12] of string = ('Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo',
    'Junio', 'Julio', 'Agosto', 'Setiembre', 'Octubre', 'Noviembre', 'Diciembre');}

procedure TEstadisticasFrm.ContaUpdateQuery(Sender: TObject);

  function GetSQLDateRange(const sSQL: string): string;
  begin
    Result := Format(sSQL, [Date2SQLDate(DatePicker1.Date), Date2SQLDate(DatePicker2.Date)]);
  end;

var
  StrLabel: string;
  StartDate, EndDate: TDate;
begin
  qryConta.Close;
  case ContaByComboBox.ItemIndex of
    0: begin
         ContaChart.Title.Text.Text := Format(sContaTitleChartByDay,
           [FormatDateTime(sMyLongDateFormat, DatePicker1.Date),
           FormatDateTime(sMyLongDateFormat, DatePicker2.Date)]);

         ByMesPanel.Visible := False;
         ByYearPanel.Visible := False;
         ByDayPanel.Visible := True;
         ByDayPAnel.Left := ContaByComboBox.Left + ContaByComboBox.Width;

         qryConta.SQL.Text := GetSQLDateRange(sSQLContaByDay);
       end;
    1: begin
         ContaChart.Title.Text.Text := Format(sContaTitleChartByMes,
           [MesComboBox1.Text, AnoComboBox1.Text, MesComboBox2.Text, AnoComboBox2.Text]);

         ByMesPanel.Visible := True;
         ByDayPanel.Visible := False;
         ByYearPanel.Visible := False;
         ByMesPanel.Left := ContaByComboBox.Left + ContaByComboBox.Width;

         StartDate := StartOfAMonth(StrToInt(AnoComboBox1.Items[AnoComboBox1.ItemIndex]), MesComboBox1.ItemIndex + 1);
         EndDate := EndOfAMonth(StrToInt(AnoComboBox2.Items[AnoComboBox2.ItemIndex]), MesComboBox2.ItemIndex + 1);
         qryConta.SQL.Text := Format(sSQLContaByMes, [Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);
       end;
    2: begin
         ContaChart.Title.Text.Text := Format(sContaTitleChartByYear,
           [AnoComboBox21.Text, AnoComboBox22.Text]);

         ByMesPanel.Visible := False;
         ByDayPanel.Visible := False;
         ByYearPanel.Visible := True;
         ByYearPanel.Left := ContaByComboBox.Left + ContaByComboBox.Width;

         StartDate := StartOfAMonth(StrToInt(AnoComboBox21.Items[AnoComboBox21.ItemIndex]), 1);
         EndDate := EndOfAMonth(StrToInt(AnoComboBox22.Items[AnoComboBox22.ItemIndex]), 12);
         qryConta.SQL.Text :=Format(sSQLContaByYear, [Date2SQLDate(StartDate), Date2SQLDate(EndDate)]);
       end;
  end;
  qryConta.Open;
  qryConta.First;
  Series2.Clear;
  while not qryConta.Eof do
  begin
    case ContaByComboBox.ItemIndex of
      0: StrLabel := FormatDateTime(sMyLongDateFormat, qryConta.FieldByName('Fecha').AsDateTime);
      1: StrLabel := FormatDateTime('mmmm yyyy', EncodeDateTime(qryConta.FieldByName('Ano').AsInteger,
        qryConta.FieldByName('Mes').AsInteger, 11, 0, 0, 0, 0));
      2: StrLabel := qryConta.FieldByName('Ano').AsString;
    else
      StrLabel := '';
    end;
    Series2.Add(qryConta.FieldByName('Total').AsFloat, StrLabel, clTeeColor);
    qryConta.Next;
  end;
  qryConta.Close;
end;

procedure TEstadisticasFrm.PageControlChange(Sender: TObject);
begin 
  if PageControl.ActivePage = ContaTabSheet then
    if not qryConta.Active then
      ContaUpdateQuery(nil);
end;

procedure TEstadisticasFrm.UpdateHint(Sender: TObject);
begin
  Application.Hint := '';
end;

end.
