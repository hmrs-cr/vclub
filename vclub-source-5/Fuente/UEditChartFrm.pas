unit UEditChartFrm;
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
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, ExtDlgs, Chart, TeEngine, TeeProcs,
  Series, TeCanvas;

type
  TEditChartFrm = class(TForm)
    Button1: TButton;
    Button2: TButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    OpenPictureDialog: TOpenPictureDialog;
    Button3: TButton;
    GroupBox1: TGroupBox;
    BackColorShape: TShape;
    BackColorBtn: TButton;
    Gradiente: TGroupBox;
    StartColorShape: TShape;
    StartColorBtn: TButton;
    EndColorShape: TShape;
    EndColorBtn: TButton;
    Label1: TLabel;
    GradDirCombo: TComboBox;
    GradVisibleChk: TCheckBox;
    GroupBox2: TGroupBox;
    LoadImgBtn: TButton;
    Panel1: TPanel;
    BckImage: TImage;
    Label2: TLabel;
    BackImageInsidaChk: TCheckBox;
    BackImageModeCombo: TComboBox;
    BackColorTransChk: TCheckBox;
    ColorPanelShape: TShape;
    ColorPanelBtn: TButton;
    Button4: TButton;
    TabSheet2: TTabSheet;
    GroupBox3: TGroupBox;
    MainTitLbl: TLabel;
    Button5: TButton;
    GroupBox4: TGroupBox;
    FooterFontLbl: TLabel;
    Button6: TButton;
    GroupBox5: TGroupBox;
    LeftAxisFontLbl: TLabel;
    Button7: TButton;
    FooterEdt: TMemo;
    LeftAxisEdt: TMemo;
    Label3: TLabel;
    MainTitleAlignCombo: TComboBox;
    procedure StartColorBtnClick(Sender: TObject);
    procedure EndColorBtnClick(Sender: TObject);
    procedure LoadImgBtnClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure BackColorBtnClick(Sender: TObject);
    procedure BckImageDblClick(Sender: TObject);
    procedure ColorPanelBtnClick(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
  private
    FChart: TChart;
    procedure InitVals;
    procedure AssignVals;
  public
    { Public declarations }
  end;

var
  EditChartFrm: TEditChartFrm;

function EditChart(const aChart: TChart): Boolean;
procedure SaveChartOptions(const aChart: TChart);
procedure ReadChartOptions(const aChart: TChart);
implementation

uses
  HMUtils, HMRegistry, Jpeg, UModulo;

{$R *.dfm}

const
  sBackChartsImgPath = 'BackChartsImg' + PathDelim;
  sChartBase = 'Charts\%s|';
  sBackColor = sChartBase + 'BackColor';
  sGradStartColor = sChartBase + 'GradStartColor';
  sGradEndColor = sChartBase + 'GradEndColor';
  sGradDirection = sChartBase + 'GradDirection';
  sGradVisible = sChartBase + 'GradVisible';
  sBackImageMode = sChartBase + 'BackImageMode';
  sBackImageInside = sChartBase + 'BackImageInside';
  sPanelColor = sChartBase + 'PanelColor';
  sFootTitFont = sChartBase + 'FootTitFont';
  sFootTitText = sChartBase + 'FootTitText';
  sMainTitFont = sChartBase + 'MainTitFont';
  sMainTitAlign = sChartBase + 'MainTitAlign';
  sLeftAxisTitFont = sChartBase + 'LeftAxisTitFont';
  sLeftAxisTitText = sChartBase + 'LeftAxisTitText';



function GetChartBackImageFileName(Chart: TChart): string;
begin
  Result := Modulo.ImagesPath + sBackChartsImgPath + Chart.Name + '.jpg';
end;

procedure SaveChartOptions(const aChart: TChart);

  function VN(const S: string): string;
  begin
    Result := Format(S, [aChart.Name]);
  end;

var
  Jpg: TJPEGImage;
begin
  with Reg do
  begin
    WriteInteger(VN(sBackColor), aChart.BackColor);
    WriteInteger(VN(sGradStartColor), aChart.Gradient.StartColor);
    WriteInteger(VN(sGradEndColor), aChart.Gradient.EndColor);
    WriteInteger(VN(sGradDirection), Ord(aChart.Gradient.Direction));
    WriteBool(VN(sGradVisible), AChart.Gradient.Visible);

    WriteFont(VN(sFootTitFont), aChart.Foot.Font);
    WriteString(VN(sFootTitText), aChart.Foot.Text.Text);
    WriteFont(VN(sMainTitFont), aChart.Title.Font);
    WriteInteger(VN(sMainTitAlign), Ord(aChart.Title.Alignment));
    WriteFont(VN(sLeftAxisTitFont), aChart.LeftAxis.Title.Font);
    WriteString(VN(sLeftAxisTitText), aChart.LeftAxis.Title.Caption);

    WriteInteger(VN(sBackImageMode), Ord(aChart.BackImageMode));
    WriteBool(VN(sBackImageInside), aChart.BackImageInside);
    WriteInteger(VN(sPanelColor), aChart.Color);

    if aChart.BackImage.Graphic = nil then
      DeleteFile(GetChartBackImageFileName(aChart))
    else begin
      Jpg := TJpegImage.Create;
      try
         Jpg.Assign(aChart.BackImage.Graphic);
         ForceDirectories(ExtractFileDir(GetChartBackImageFileName(aChart)));
         Jpg.SaveToFile(GetChartBackImageFileName(aChart));
      finally
        Jpg.Free;
      end;
    end;
  end;
end;

procedure ReadChartOptions(const aChart: TChart);

  function VN(const S: string): string;
  begin
    Result := Format(S, [aChart.Name]);
  end;

begin
  with Reg do
  begin
    aChart.BackColor := ReadInteger(VN(sBackColor), aChart.BackColor);
    aChart.Gradient.StartColor := ReadInteger(VN(sGradStartColor), aChart.Gradient.StartColor);
    aChart.Gradient.EndColor := ReadInteger(VN(sGradEndColor), aChart.Gradient.EndColor);
    aChart.Gradient.Direction := TGradientDirection(ReadInteger(VN(sGradDirection), Ord(aChart.Gradient.Direction)));
    AChart.Gradient.Visible := ReadBool(VN(sGradVisible), AChart.Gradient.Visible);

    aChart.BackImageMode := TTeeBackImageMode(ReadInteger(VN(sBackImageMode), Ord(aChart.BackImageMode)));
    aChart.BackImageInside := ReadBool(VN(sBackImageInside), aChart.BackImageInside);
    aChart.Color := ReadInteger(VN(sPanelColor), aChart.Color);

    ReadFont(VN(sFootTitFont), aChart.Foot.Font);
    aChart.Foot.Text.Text := ReadString(VN(sFootTitText), aChart.Foot.Text.Text);
    ReadFont(VN(sMainTitFont), aChart.Title.Font);
    aChart.Title.Alignment := TAlignment(ReadInteger(VN(sMainTitAlign), Ord(aChart.Title.Alignment)));
    ReadFont(VN(sLeftAxisTitFont), aChart.LeftAxis.Title.Font);
    aChart.LeftAxis.Title.Caption := ReadString(VN(sLeftAxisTitText), aChart.LeftAxis.Title.Caption);

    try
      if FileExists(GetChartBackImageFileName(aChart)) then
        aChart.BackImage.LoadFromFile(GetChartBackImageFileName(aChart))
      else
        aChart.BackImage.Graphic := nil;
    except
      aChart.BackImage.Graphic := nil;
    end;
  end;
end;

function EditChart(const aChart: TChart): Boolean;
begin
  EditChartFrm := TEditChartFrm.Create(Application);
  try
    EditChartFrm.FChart := aChart;
    EditChartFrm.InitVals;
    Result := EditChartFrm.ShowModal = mrOK;
    if Result then
      EditChartFrm.AssignVals;
  finally
    FreeAndNil(EditChartFrm);
  end;
end;

procedure TEditChartFrm.AssignVals;
begin
  FChart.Gradient.Visible := GradVisibleChk.Checked;
  FChart.Gradient.StartColor := StartColorShape.Brush.Color;
  FChart.Gradient.EndColor := EndColorShape.Brush.Color;
  FChart.Gradient.Direction := TGradientDirection(GradDirCombo.ItemIndex);
  FChart.BackImage.Graphic := nil;

  FChart.BackImage.Graphic := BckImage.Picture.Graphic;
  FChart.BackImageMode := TTeeBackImageMode(BackImageModeCombo.ItemIndex);
  FChart.BackImageInside := BackImageInsidaChk.Checked;

  if BackColorTransChk.Checked then
    FChart.BackColor := clTeeColor
  else
    FChart.BackColor := BackColorShape.Brush.Color;
  FChart.Color := ColorPanelShape.Brush.Color;

  FChart.Foot.Text.Assign(FooterEdt.Lines);
  FChart.Foot.Font.Assign(FooterFontLbl.Font);

  FChart.LeftAxis.Title.Caption := LeftAxisEdt.Text;
  FChart.LeftAxis.Title.Font.Assign(LeftAxisFontLbl.Font);

  FChart.Title.Font.Assign(MainTitLbl.Font);
  FChart.Title.Alignment := TAlignment(MainTitleAlignCombo.ItemIndex);
end;

procedure TEditChartFrm.InitVals;
begin
  BackColorTransChk.Checked := FChart.BackColor = clTeeColor;
  BackColorShape.Brush.Color := FChart.BackColor;

  GradVisibleChk.Checked := FChart.Gradient.Visible;
  StartColorShape.Brush.Color := FChart.Gradient.StartColor;
  EndColorShape.Brush.Color := FChart.Gradient.EndColor;
  GradDirCombo.ItemIndex := Ord(FChart.Gradient.Direction);

  BckImage.Picture.Graphic := FChart.BackImage.Graphic;
  BackImageModeCombo.ItemIndex := Ord(FChart.BackImageMode);
  BackImageInsidaChk.Checked := FChart.BackImageInside;
  ColorPanelShape.Brush.Color := FChart.Color;

  FooterEdt.Lines.Assign(FChart.Foot.Text);
  FooterFontLbl.Font.Assign(FChart.Foot.Font);

  LeftAxisEdt.Text := FChart.LeftAxis.Title.Caption;
  LeftAxisFontLbl.Font.Assign(FChart.LeftAxis.Title.Font);

  MainTitLbl.Font.Assign(FChart.Title.Font);
  MainTitleAlignCombo.ItemIndex := Ord(FChart.Title.Alignment);
end;


procedure TEditChartFrm.StartColorBtnClick(Sender: TObject);
var
  Color: TColor;
begin
  Color := StartColorShape.Brush.Color;
  if SeleccionarColor(Color) then
    StartColorShape.Brush.Color := Color;
end;

procedure TEditChartFrm.EndColorBtnClick(Sender: TObject);
var
  Color: TColor;
begin
  Color := EndColorShape.Brush.Color;
  if SeleccionarColor(Color) then
    EndColorShape.Brush.Color := Color;
end;


procedure TEditChartFrm.LoadImgBtnClick(Sender: TObject);
begin
  if OpenPictureDialog.Execute then
    BckImage.Picture.LoadFromFile(OpenPictureDialog.FileName);
end;

procedure TEditChartFrm.Button3Click(Sender: TObject);
begin
  AssignVals;
end;

procedure TEditChartFrm.BackColorBtnClick(Sender: TObject);
var
  Color: TColor;
begin
  Color := BackColorShape.Brush.Color;
  if SeleccionarColor(Color) then
    BackColorShape.Brush.Color := Color;
end;

procedure TEditChartFrm.BckImageDblClick(Sender: TObject);
begin
  BckImage.Picture.Graphic := nil;
end;

procedure TEditChartFrm.ColorPanelBtnClick(Sender: TObject);
var
  Color: TColor;
begin
  Color := ColorPanelShape.Brush.Color;
  if SeleccionarColor(Color) then
    ColorPanelShape.Brush.Color := Color;
end;

procedure TEditChartFrm.Button6Click(Sender: TObject);
begin
  SeleccionarFuente(FooterFontLbl.Font);
end;

procedure TEditChartFrm.Button5Click(Sender: TObject);
begin
  SeleccionarFuente(MainTitLbl.Font);
end;

procedure TEditChartFrm.Button7Click(Sender: TObject);
begin
  SeleccionarFuente(LeftAxisFontLbl.Font);
end;

end.
