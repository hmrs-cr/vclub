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
    procedure StartColorBtnClick(Sender: TObject);
    procedure EndColorBtnClick(Sender: TObject);
    procedure LoadImgBtnClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure BackColorBtnClick(Sender: TObject);
    procedure BckImageDblClick(Sender: TObject);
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
implementation

uses HMUtils;

{$R *.dfm}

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
end;

procedure TEditChartFrm.InitVals;
begin
  BackColorTransChk.Checked := FChart.BackColor = clTeeColor;
  BackColorShape.Brush.Color := FChart.BackColor;
  
  StartColorShape.Brush.Color := FChart.Gradient.StartColor;
  EndColorShape.Brush.Color := FChart.Gradient.EndColor;
  GradDirCombo.ItemIndex := Ord(FChart.Gradient.Direction);

  BckImage.Picture.Graphic := FChart.BackImage.Graphic;
  BackImageModeCombo.ItemIndex := Ord(FChart.BackImageMode);
  BackImageInsidaChk.Checked := FChart.BackImageInside;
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

end.
