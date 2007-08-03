unit UStartMenuFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids, HMDBGrid, DB,
  ZAbstractRODataset, ZDataset, Buttons;

type
  TStartMenuFrame = class(TFrame)
    BasePanel: TPanel;
    TitLabel1: TLabel;
    TitLabel2: TLabel;
    Bevel1: TBevel;
    qryAlquiladasDevHoy: TZReadOnlyQuery;
    dsAlquiladasDevHoy: TDataSource;
    qryAlquiladasDevHoyClienteId: TStringField;
    qryAlquiladasDevHoyPeliculaId: TStringField;
    qryAlquiladasDevHoyCliente: TStringField;
    qryAlquiladasDevHoyPelicula: TStringField;
    qryNuevosMorosos: TZReadOnlyQuery;
    dsNuevosMorosos: TDataSource;
    qryNuevosMorososClienteId: TStringField;
    qryNuevosMorososNombre: TStringField;
    InfoPanel: TPanel;
    AlquiladasDevHoyInfoLabel: TLabel;
    AliquladasDevHoyPaintBox: TPaintBox;
    AlquiladasDevHoyGrd: THMDBGrid;
    AlquiladasDevHoyBevel: TBevel;
    AlquilasDevHoyLabel: TLabel;
    NuevosMorososBevel: TBevel;
    NuevosMorosPaintBox: TPaintBox;
    NuevosMorosoGrd: THMDBGrid;
    NuevosMorososLabel: TLabel;
    NoNuevosMorososLabel: TLabel;
    Label1: TLabel;
    VerTodosMorosLabel: TLabel;
    ButtonsPanel: TPanel;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton6: TSpeedButton;
    EstadisticasPanel: TPanel;
    Label2: TLabel;
    PaintBox1: TPaintBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    procedure DrawGradiend(Sender: TObject);
    procedure qryAlquiladasDevHoyBeforeOpen(DataSet: TDataSet);
    procedure FrameResize(Sender: TObject);
    procedure qryAlquiladasDevHoyAfterOpen(DataSet: TDataSet);
    procedure qryNuevosMorososAfterOpen(DataSet: TDataSet);
    procedure qryNuevosMorososBeforeOpen(DataSet: TDataSet);
    procedure VerTodosMorosLabelMouseEnter(Sender: TObject);
    procedure VerTodosMorosLabelMouseLeave(Sender: TObject);
    procedure VerTodosMorosLabelClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure AlquiladasDevHoyGrdDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure AlquiladasDevHoyGrdDblClick(Sender: TObject);
    procedure NuevosMorosoGrdDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    procedure Init;
  end;

implementation

uses UModulo, UPrinsipal, UEstadisticas, UEditPelicula, UEditCliente,
  ConvertSQLUtils;

{$R *.dfm}

procedure TStartMenuFrame.DrawGradiend(Sender: TObject);

  function BlendRGB(const Color1, Color2: TColor; const Blend: Integer): TColor;
  { Blends Color1 and Color2. Blend must be between 0 and 63; 0 = all Color1,
    63 = all Color2. }
  type
    TColorBytes = array[0..3] of Byte;
  var
    I: Integer;
  begin
    Result := 0;
    for I := 0 to 2 do
      TColorBytes(Result)[I] := Integer(TColorBytes(Color1)[I] +
        ((TColorBytes(Color2)[I] - TColorBytes(Color1)[I]) * Blend) div 63);
  end;

var
  C1, C2: TColor;
  CS: TPoint;
  Z: Integer;
  PaintBox: TPaintBox;
begin
  PaintBox := TPaintBox(Sender);
  C1 := ColorToRGB(clBackground);
  C2 := ColorToRGB(Self.Color);
  CS := PaintBox.ClientRect.BottomRight;
  with PaintBox.Canvas do
  begin
    for Z := 0 to 63 do begin
      Brush.Color := BlendRGB(C1, C2, Z);
      FillRect(Rect(MulDiv(CS.X, Z, 63), 0, MulDiv(CS.X, Z+1, 63), CS.Y));
    end;
  end;
end;

procedure TStartMenuFrame.Init;
begin
  qryAlquiladasDevHoy.Open;
  qryNuevosMorosos.Open;
  TitLabel1.Caption := Application.Title;
  TitLabel2.Caption := Application.Title;

  Label7.Caption := IntToStr(Modulo.GetRecordCount(Modulo.tblClientes.TableName));
  Label8.Caption := IntToStr(Modulo.GetRecordCount(Modulo.tblPeliculas.TableName));
  if Modulo.qryMorosos.Active then
    Label9.Caption := IntToStr(Modulo.qryMorosos.RecordCount)
  else begin
    Modulo.qryMorosos.Open;
    Label9.Caption := IntToStr(Modulo.qryMorosos.RecordCount);
    Modulo.qryMorosos.Close;
  end;
  if Modulo.qryDeudosos.Active then
    Label10.Caption := IntToStr(Modulo.qryDeudosos.RecordCount)
  else begin
    Modulo.qryDeudosos.Open;
    Label10.Caption := IntToStr(Modulo.qryDeudosos.RecordCount);
    Modulo.qryDeudosos.Close;
  end;

  FrameResize(nil);
end;

procedure TStartMenuFrame.qryAlquiladasDevHoyBeforeOpen(DataSet: TDataSet);
begin
  qryAlquiladasDevHoy.Connection := Modulo.DBConnection;
  qryAlquiladasDevHoy.SQL.Text := Format('SELECT ClienteId, PeliculaId FROM Alquiladas WHERE Devolucion = ''%s''',
    [Date2SQLDate(Date)]);
end;

procedure TStartMenuFrame.FrameResize(Sender: TObject);
begin
  AlquiladasDevHoyGrd.Columns[3].Width := AlquiladasDevHoyGrd.Width - 487;
  NuevosMorosoGrd.Columns[1].Width := NuevosMorosoGrd.Width - 119;
  ButtonsPanel.Left := (BasePanel.Width - ButtonsPanel.Width) div 2;
  EstadisticasPanel.Height := (InfoPanel.Top - EstadisticasPanel.Top) - 4;
  {if AlquiladasDevHoyGrd.Columns[3].Width <= 0 then
    AlquiladasDevHoyGrd.Columns[1].Width := AlquiladasDevHoyGrd.Width - 487;}
end;

procedure TStartMenuFrame.qryAlquiladasDevHoyAfterOpen(DataSet: TDataSet);
begin
  AlquiladasDevHoyGrd.Visible := qryAlquiladasDevHoy.RecordCount > 0;
  if not AlquiladasDevHoyGrd.Visible then
  begin
    AlquiladasDevHoyBevel.Height := AlquilasDevHoyLabel.Height + AliquladasDevHoyPaintBox.Height;
    AlquiladasDevHoyInfoLabel.Top := AliquladasDevHoyPaintBox.Top + 4;
  end;
end;


procedure TStartMenuFrame.qryNuevosMorososAfterOpen(DataSet: TDataSet);
begin
  NuevosMorosoGrd.Visible := qryNuevosMorosos.RecordCount > 0;
  if not NuevosMorosoGrd.Visible then
  begin
    NuevosMorososBevel.Top := AlquiladasDevHoyBevel.Top + AlquiladasDevHoyBevel.Height + 8;
    NuevosMorosPaintBox.Top := NuevosMorososBevel.Top + 1;
    NuevosMorososLabel.Top := NuevosMorosPaintBox.Top + 4;
    VerTodosMorosLabel.Top := NuevosMorososLabel.Top;
    NoNuevosMorososLabel.Top := NuevosMorosPaintBox.Top + NuevosMorosPaintBox.Height + 1;
    NuevosMorososBevel.Height := NoNuevosMorososLabel.Height + NuevosMorosPaintBox.Height;
  end;
  InfoPanel.Height := NuevosMorososBevel.Height + AlquiladasDevHoyBevel.Height + 16 + 8;
end;

procedure TStartMenuFrame.qryNuevosMorososBeforeOpen(DataSet: TDataSet);
begin
  qryNuevosMorosos.Connection := Modulo.DBConnection;
  qryNuevosMorosos.SQL.Text := Format('SELECT DISTINCT ClienteId, Nombre FROM Alquiladas, Clientes WHERE ' +
    'Devolucion = ''%s'' AND ClienteId = Carned ORDER BY ClienteId', [Date2SQLDate(Date - 1)]);
end;

procedure TStartMenuFrame.VerTodosMorosLabelMouseEnter(Sender: TObject);
begin
  VerTodosMorosLabel.Font.Style := VerTodosMorosLabel.Font.Style + [fsUnderline];
end;

procedure TStartMenuFrame.VerTodosMorosLabelMouseLeave(Sender: TObject);
begin
  VerTodosMorosLabel.Font.Style := VerTodosMorosLabel.Font.Style - [fsUnderline];
end;

procedure TStartMenuFrame.VerTodosMorosLabelClick(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := VC2MainForm.MorososSec;
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.SpeedButton1Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.ClientesSec);
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.SpeedButton2Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.PeliculasSec);
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.SpeedButton4Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := VC2MainForm.DeudasSec;
  VC2MainForm.ShowHideStartMenu(False);   
end;

procedure TStartMenuFrame.SpeedButton6Click(Sender: TObject);
begin
  AddEstadisticasInfoTabSheet;
  if EstadisticasSec = nil then
    Exit;
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := EstadisticasSec;
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.AlquiladasDevHoyGrdDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
var
  Grid: TDBGrid;
begin
  Grid := TDBGrid(Sender);
  Grid.Canvas.Brush.Color := Grid.Color;
  Grid.Canvas.Font.Color := clWindowText;
  Grid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
  if (gdSelected in State) then
    DrawFocusRect(Grid.Canvas.Handle, Rect);
end;

procedure TStartMenuFrame.AlquiladasDevHoyGrdDblClick(Sender: TObject);
begin
   if Modulo.BuscarPelicula(qryAlquiladasDevHoyPeliculaId.Value) then
     EditPelicula;
end;

procedure TStartMenuFrame.NuevosMorosoGrdDblClick(Sender: TObject);
begin
  if Modulo.tblClientes.Locate(Modulo.tblClientesCarned.FieldName,
     qryNuevosMorososClienteId.Value, [loCaseInsensitive]) then
       EditCliente;
end;

end.
