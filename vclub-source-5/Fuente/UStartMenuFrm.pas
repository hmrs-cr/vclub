unit UStartMenuFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Grids, DBGrids, HMDBGrid, DB,
  ZAbstractRODataset, ZDataset, Buttons, ComCtrls, ToolWin, ImgList, jpeg,
  ExtDlgs;

type
  TStartMenuFrame = class(TFrame)
    BasePanel: TPanel;
    Panel1: TPanel;
    Shape1: TShape;
    Label1: TLabel;
    TitLabel1Shadow: TLabel;
    Label12: TLabel;
    IconImg: TImage;
    Panel2: TPanel;
    Label11: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ToolButton7: TToolButton;
    TitLabel1: TLabel;
    Panel3: TPanel;
    Panel4: TPanel;
    PaintBox2: TPaintBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    ClientesLbl: TLabel;
    PeliculasLbl: TLabel;
    MorososLbl: TLabel;
    DeudasLbl: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    TopBevel: TBevel;
    Bevel1: TBevel;
    EstadisticasPanel: TPanel;
    PaintBox1: TPaintBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    PorDevolverLbl: TLabel;
    NuevosMorososLbl: TLabel;
    Label13: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    ImageList1: TImageList;
    Panel5: TPanel;
    DateLbl: TLabel;
    SkipStartWindowChk: TCheckBox;
    Bevel3: TBevel;
    Timer1: TTimer;
    Bevel4: TBevel;
    LogoImg: TImage;
    OpenPictureDialog: TOpenPictureDialog;
    RichEdit1: TRichEdit;
    Bevel2: TBevel;
    procedure DrawGradiend(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure LogoImgDblClick(Sender: TObject);
  private
    procedure LoadLogoImg;
  public
    procedure Init;
    destructor Destroy; override;
  end;

const
   sSkipStartWindow = 'Opciones|SkipStartWindow';

implementation

uses UModulo, UPrinsipal, UEstadisticas, UEditPelicula, UEditCliente,
  ConvertSQLUtils, HMRegistry, HMUtils;

{$R *.dfm}

procedure TStartMenuFrame.DrawGradiend(Sender: TObject);
begin
  HMUtils.DrawGradient(TPaintBox(Sender).Canvas, TPaintBox(Sender).ClientRect,
    clActiveCaption, Self.Color);
end;

procedure TStartMenuFrame.Init;
begin
  TitLabel1.Caption := Application.Title;
  TitLabel1Shadow.Caption := Application.Title;

  ClientesLbl.Caption := IntToStr(Modulo.GetRecordCount(Modulo.tblClientes.TableName));
  PeliculasLbl.Caption := IntToStr(Modulo.GetRecordCount(Modulo.tblPeliculas.TableName));
  if Modulo.qryMorosos.Active then
    MorososLbl.Caption := IntToStr(Modulo.qryMorosos.RecordCount)
  else begin
    Modulo.qryMorosos.Open;
    MorososLbl.Caption := IntToStr(Modulo.qryMorosos.RecordCount);
    Modulo.qryMorosos.Close;
  end;
  if Modulo.qryDeudosos.Active then
    DeudasLbl.Caption := IntToStr(Modulo.qryDeudosos.RecordCount)
  else begin
    Modulo.qryDeudosos.Open;
    DeudasLbl.Caption := IntToStr(Modulo.qryDeudosos.RecordCount);
    Modulo.qryDeudosos.Close;
  end;
  IconImg.Picture.Icon := Application.Icon;
  SkipStartWindowChk.Checked := Reg.ReadBool(sSkipStartWindow, SkipStartWindowChk.Checked);

  with TZReadOnlyQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQl.Text := Format('SELECT Count(*) AS Total FROM Alquiladas WHERE ' +
      'Devolucion = ''%s''', [Date2SQLDate(Date - 1)]);
    Open;
    NuevosMorososLbl.Caption := FieldByName('Total').AsString;
    Close;
    SQL.Text := Format('SELECT Count(*) AS Total FROM Alquiladas WHERE Devolucion = ''%s''',
      [Date2SQLDate(Date)]);
    Open;
    PorDevolverLbl.Caption := FieldByName('Total').AsString;
  finally
    Free;
  end;

  DateLbl.Caption := FormatDateTime(LongDateFormat + ' "-" ' + LongTimeFormat,
    Now);

  LoadLogoImg;

  if FileExists(IncludeTrailingPathDelimiter(Modulo.DatabaseDirectory) +
    'starttext.rtf') then
  RichEdit1.Lines.LoadFromFile(IncludeTrailingPathDelimiter(Modulo.DatabaseDirectory) +
    'starttext.rtf');

  FrameResize(nil);
end;

procedure TStartMenuFrame.FrameResize(Sender: TObject);
begin
  //ButtonsPanel.Left := ((BasePanel.Width - EstadisticasPanel.Width) - ButtonsPanel.Width ) div 2;
  {AlquiladasDevHoyGrd.Columns[3].Width := AlquiladasDevHoyGrd.Width - 487;
  NuevosMorosoGrd.Columns[1].Width := NuevosMorosoGrd.Width - 119;

  EstadisticasPanel.Height := (InfoPanel.Top - EstadisticasPanel.Top) - 4;
  {if AlquiladasDevHoyGrd.Columns[3].Width <= 0 then
    AlquiladasDevHoyGrd.Columns[1].Width := AlquiladasDevHoyGrd.Width - 487;}
end;

destructor TStartMenuFrame.Destroy;
begin
  Reg.WriteBool(sSkipStartWindow, SkipStartWindowChk.Checked);
  inherited Destroy;
end;

procedure TStartMenuFrame.ToolButton1Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.ClientesSec);
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.ToolButton2Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.PeliculasSec);
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.ToolButton3Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := VC2MainForm.MorososSec;
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.ToolButton4Click(Sender: TObject);
begin
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := VC2MainForm.DeudasSec;
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.ToolButton5Click(Sender: TObject);
begin
  AddEstadisticasInfoTabSheet;
  if EstadisticasSec = nil then
    Exit;
  VC2MainForm.SetPag(VC2MainForm.InformacionSec);
  VC2MainForm.InfoPagCtrl.ActivePage := EstadisticasSec;
  VC2MainForm.ShowHideStartMenu(False);
end;

procedure TStartMenuFrame.ToolButton7Click(Sender: TObject);
begin
  VC2MainForm.Close;
end;

procedure TStartMenuFrame.Timer1Timer(Sender: TObject);
begin
  DateLbl.Caption := FormatDateTime(LongDateFormat + ' "-" ' + LongTimeFormat,
    Now);
end;

const
  sLogoFileName = 'logo.jpg';
  
procedure TStartMenuFrame.LogoImgDblClick(Sender: TObject);
var
  Jpg: TJpegImage;
  Picture: TPicture;
begin
  if OpenPictureDialog.Execute then
  begin
    Jpg := TJpegImage.Create;
    Picture := TPicture.Create;
    try
      Picture.LoadFromFile(OpenPictureDialog.FileName);
      Jpg.Assign(Picture.Graphic);
      Jpg.SaveToFile(Modulo.ImagesPath + sLogoFileName);
    finally
      Picture.Free;
      Jpg.Free;
    end;
    LoadLogoImg;
  end;
end;

procedure TStartMenuFrame.LoadLogoImg;
begin
  try
    if FileExists(Modulo.ImagesPath + sLogoFileName) then
      LogoImg.Picture.LoadFromFile(Modulo.ImagesPath + sLogoFileName);
  except
    { NADA }
  end;
end;

end.
