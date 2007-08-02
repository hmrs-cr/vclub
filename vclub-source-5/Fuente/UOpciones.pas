unit UOpciones;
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

{ Manejo de las obsiones y configuracion del programa }

{ $Id: UOpciones.pas,v 1.12 2007/07/31 01:42:24 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, HMUtils, UPrinsipal, ExtCtrls, Menus, 
  ComCtrls, ExtDlgs;

type
  TOpcionesFrm = class(TForm)
    AbrirDlg: TOpenPictureDialog;
    FontDlg: TFontDialog;
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    TreeView: TTreeView;
    Panel2: TPanel;
    PageControl1: TPageControl;
    GeneralTabSheet: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    TituloEdt: TEdit;
    SplashImgEdt: TEdit;
    ExaminarBtn: TButton;
    StaticText8: TLabel;
    AADCEdit: TEdit;
    AADCount: TUpDown;
    StaticText9: TLabel;
    Edit1: TEdit;
    CortesiaCount: TUpDown;
    StaticText10: TLabel;
    UpdateTabSheet: TTabSheet;
    MoroTabSheet: TTabSheet;
    NewGroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    DiasEdt: TEdit;
    DomingoChk: TCheckBox;
    SabadoChk: TCheckBox;
    DiasUd: TUpDown;
    NewGroupBox2: TGroupBox;
    StaticText5: TLabel;
    ClienteMorosoMsgEdt: TEdit;
    StaticText6: TLabel;
    ClienteAltamenteMorosoMsgEdt: TEdit;
    MorososSoundChk: TCheckBox;
    StaticText7: TLabel;
    ClienteDeudosoMsgEdt: TEdit;
    TicketeTabSheet: TTabSheet;
    Label4: TLabel;
    Label3: TLabel;
    AnchoEdt: TEdit;
    Button1: TButton;
    PrintList: TComboBox;
    rgPrint: TRadioGroup;
    AnchoUd: TUpDown;
    DataBaseTabSheet: TTabSheet;
    AutoBackupCount: TUpDown;
    AutoBackupEdt: TEdit;
    StaticText2: TLabel;
    PaintBox: TPaintBox;
    Label9: TLabel;
    StaticText4: TLabel;
    AutoUpdateEdt: TEdit;
    AutoUpdateUpDown: TUpDown;
    StaticText13: TLabel;
    StaticText14: TLabel;
    StaticText15: TLabel;
    Button2: TButton;
    Button3: TButton;
    Label7: TLabel;
    PrintTabSheet: TTabSheet;
    NewGroupBox4: TGroupBox;
    Impresion2Combo: TComboBox;
    Label10: TLabel;
    NewGroupBox5: TGroupBox;
    Impresion1Combo: TComboBox;
    Label8: TLabel;
    AutoRunChk: TCheckBox;
    DesCopiaChk: TCheckBox;
    MorososChk: TCheckBox;
    ResaltarClientesMorososChk: TCheckBox;
    AskChangesChk: TCheckBox;
    ClassicCobroChk: TCheckBox;
    StaticText1: TLabel;
    GroupBox3: TGroupBox;
    DataBaseTipeComboBox: TComboBox;
    Label11: TLabel;
    Notebook: TNotebook;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    HostNameEdit: TEdit;
    UsuarioEdit: TEdit;
    PassEdit: TEdit;
    DBNameEdit: TEdit;
    DBTypeLabel: TLabel;
    MySQLEmbeddedArgumentsEdt: TMemo;
    Label17: TLabel;
    FactTabControl: TTabControl;
    FactTextEdit: TMemo;
    procedure ExaminarBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CheckOnlyNumbers(Sender: TObject; var Key: Char);
    procedure TreeViewChange(Sender: TObject; Node: TTreeNode);
    procedure PaintBoxPaint(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure DataBaseTipeComboBoxChange(Sender: TObject);
    procedure FactTabControlChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure FactTabControlChange(Sender: TObject);
  private
    FactHeaderStr, FactFooterStr: string;
  public
    { Public declarations }
  end;

const
  SResaltarClientesMorosos = 'Opciones|ResaltarClientesMorosos';
  SCaption = 'Opciones|Titulo';
  SAskChanges = 'Opciones|AskChanges';
  SIgnoreMorosWarning = 'Opciones|IgnorarAvisoMoroso';
  SMorososSound = 'Opciones|MorososSound';
  SSplash = 'Opciones|Splash';
  SAltamamenteMorosoMsg = 'Opciones|AltamamenteMorosoMsg';
  SAutoBackupCount = 'Opciones|AutoBackupCount';
  SMorosoMsg = 'Opciones|MorosoMsg';
  SDeudosoMsg = 'Opciones|DeudosoMsg';
  SMontoExtraV = 'Opciones|mExtraV';
  SMontoExtraD = 'Opciones|mExtraD';
  SDiasAlquiler = 'Opciones|DiasAlquiler';
  SSaltarDomingo = 'Opciones|SaltarDomingo';
  SSaltarSabado = 'Opciones|SaltarSabado';
  SCopiaDes = 'Opciones|DesactivarAutoBaclup';
  SPrint1 = 'Opciones|Print1';
  SPrint2 = 'Opciones|Print2';
  SAutoCobrarAfiliacion = 'Opciones|AutoCobrarAfiliacion';
  sConseptoAfiliacion = 'Opciones|ConseptoAfiliacion';
  sAutoAddDeudaAfiliacion = 'Opciones|AutoAddDeudaAfiliacion';
  sCuotaAfiliacion = 'Opciones|CuotaAfiliacion';
  SFlushLimit = 'Opciones|FlushLimit';
  SCortesiaCount = 'Opciones|CortesiaCount';
  SClassicCobroWin = 'Opciones|VentanaCobroClasica';
  SChangeReadOnlyColor = 'Options|ChangeReadOnlyColor';
  SUseThemeManager = 'Opciones|UseThemeManager';
  STickAncho = 'Tickete|Ancho';
  STickFont = 'Tickete|Font';
  STickPrinter = 'Tickete|Printer';
  SPrintPromp = 'Tickete|Preguntar';
  SAAPDaysCount = 'Opciones|AAPDaysCount';
  SAutoCloseTables = 'Opciones|AutoCloseTables';
  MRUKey = 'SQLMRU|MRU';
  soptNoSelectAllEdit = 'Opciones|NSAE';
  soptFacHeader = 'Tickete|Header';
  soptFacFooter = 'Tickete|Footer';

  srDBOptions = 'DBOptions|';
  srDBHostName = srDBOptions + 'HostName';
  srDBUserName = srDBOptions + 'UserName';
  srDBPassword = srDBOptions + 'Password';
  srDBMySQLEmbeded = srDBOptions + 'MySQLEmbeded';
  srDBMySQLEmbededArgs = srDBOptions + 'MySQLEmbededArgs';
  srDBPort = srDBOptions + 'Port';
  srDBDriver = srDBOptions + 'Driver';
  srDBDatabaseNameMySQL = srDBOptions + 'MySQLDatabaseName';
  srDBDatabaseNameDemoMySQL = srDBOptions + 'MySQLDatabaseNameDemo';
  srDBAutoRefreshDatasets = srDBOptions + 'AutoRefreshDatasets';
  srDBUseManualTriggers = srDBOptions + 'UseManuaTriggers';


  SAutoUpdateDaysCount = 'AutoUpdate|DaysCount';
  SAutoUpdateLastCheck = 'AutoUpdate|LastCheck';

  DefCaption = 'VC2';
  DefSplash = '';
  DefCopiaDes = True;

  sDefaultMySQLEmbededArgs =
    '"--skip-bdb","--skip-innodb","--key_buffer_size=32M"';


  ppSiempre = 0;
  ppNunca = 1;
  ppPreguntar = 2;

  MaxMRU = 7;

var
  ResaltarClientesMorosos: Boolean;

Function CambiarOpciones: Boolean;
Function AutoRunLnk: String;
Procedure FontDef(F: TFont);
implementation
uses Printers, HMConsts, UModulo, USeguridad, HMRegistry, UOnlineUpdate,
  UPeliculasVistaForm, UFormatos, PrintDBGrid;
{$R *.DFM}

Procedure FontDef(F: TFont);
Begin
 with F do
 Begin
   Name := 'Courier New';
   Size := 7;
   Color := clBlack;
   Style := [];
 end;
end;

Function CambiarOpciones: Boolean;
Begin
  With TOpcionesFrm.Create(nil) do
  Try
    Result := ShowModal = mrOK;
  Finally
    Free;
  end;
end;

Function AutoRunLnk: String;
Begin
  Result  := IncludeTrailingPathDelimiter(GetShellFolder('Startup')) + 'HMVClub2.lnk';
end;

procedure TOpcionesFrm.ExaminarBtnClick(Sender: TObject);
begin
  AbrirDlg.InitialDir := ExtractFileDir(SplashImgEdt.Text);
  AbrirDlg.FileName := ExtractFileName(SplashImgEdt.Text);
  if AbrirDlg.Execute then
   SplashImgEdt.Text := AbrirDlg.FileName;
end;

procedure TOpcionesFrm.FormCreate(Sender: TObject);
Var
  P, S: String;
  I: Integer;
begin
  With Reg do
  Begin
    S := VC2MainForm.Caption;
    I := Pos(SDemoData, S);
    if I >= 1 then Delete(S, I, MaxInt);
    TituloEdt.Text := S;
    SplashImgEdt.Text := ReadString(SSplash, DefSplash);
    AutoRunChk.Checked := FileExists(AutoRunLnk);
    DesCopiaChk.Checked := ReadBool(SCopiaDes, DefCopiaDes);

    DiasUd.Position := ReadInteger(SDiasAlquiler, 5);
    DomingoChk.Checked := ReadBool(SSaltarDomingo, True);
    SabadoChk.Checked := ReadBool(SSaltarSabado, False);
    MorososChk.Checked := ReadBool(SIgnoreMorosWarning, False);
    if ReadBool(srDBMySQLEmbeded, True) then
      DataBaseTipeComboBox.ItemIndex := 0
    else
      DataBaseTipeComboBox.ItemIndex := 1;
    DataBaseTipeComboBoxChange(DataBaseTipeComboBox);
    MySQLEmbeddedArgumentsEdt.Lines.CommaText := Reg.ReadString(srDBMySQLEmbededArgs, sDefaultMySQLEmbededArgs);
//    CobrarAfiliacionChk.Checked := ReadBool(SAutoCobrarAfiliacion, False);

    FontDef(FontDlg.Font);
    ReadFont(STickFont, FontDlg.Font);
    FactHeaderStr := ReadString(soptFacHeader, sDefaultFactHeader);
    FactFooterStr := ReadString(soptFacFooter, '');
    FactTabControlChange(FactTabControl);

    rgPrint.ItemIndex := ReadInteger(SPrintPromp, ppNunca);
{    ExtraDEdt.Text := FloatToStr(ReadFloat(SMontoExtraD, 200));
    ExtraVEdt.Text := FloatToStr(ReadFloat(SMontoExtraV, 200));}
    AskChangesChk.Checked := ReadBool(SAskChanges, True);

    ResaltarClientesMorososChk.Checked := ResaltarClientesMorosos;

    AnchoUd.Position := ReadInteger(STickAncho, 50);
    with PrintList do
    begin
      P := ReadString(STickPrinter, '');
      Items := Printer.Printers;
      Items.Add(sTextFilePrinter);
      if P <> '' then
        ItemIndex := Items.IndexOf(P)  else
      if Items.Count > 0 then
        ItemIndex := 0;
    end;

    HostNameEdit.Text := ReadString(srDBHostName,  Modulo.DBConnection.HostName);
    UsuarioEdit.Text := ReadString(srDBUserName, Modulo.DBConnection.User);
    PassEdit.Text := ReadString(srDBPassword, Modulo.DBConnection.Password);
    DBNameEdit.Text := ReadString(srDBDatabaseNameMySQL, Modulo.DBConnection.Database);
  end;
{  Label8.Caption := CurrencyString;}

  ClienteMorosoMsgEdt.Text := Reg.ReadString(SMorosoMsg, SDefaultMorosoMsg);
  ClienteAltamenteMorosoMsgEdt.Text := Reg.ReadString(SAltamamenteMorosoMsg,
    SDefaultAltamenteMorosoMsg);
  ClienteDeudosoMsgEdt.Text := Reg.ReadString(SDeudosoMsg, SDefualdDeudosoMsg);
  MorososSoundChk.Checked := Reg.ReadBool(SMorososSound, True);

  AADCount.Position := Reg.ReadInteger(SAAPDaysCount, 0);
  CortesiaCount.Position := Reg.ReadInteger(SCortesiaCount, 0);
  AutoBackupCount.Position := Reg.ReadInteger(SAutoBackupCount, 5);

  ClassicCobroChk.Checked := Reg.ReadBool(SClassicCobroWin, False);

  AutoUpdateUpDown.Position := Reg.ReadInteger(SAutoUpdateDaysCount, 15);

  for I := 0 to PageControl1.PageCount - 1 do
  begin
    with TreeView.Items.Add(nil, PageControl1.Pages[I].Caption) do
      Data := PageControl1.Pages[I];
  end;
  PageControl1.ActivePageIndex := 0;
  TreeViewChange(TreeView, TreeView.Items[PageControl1.ActivePageIndex]);

  GetPrintClasses(Impresion1Combo.Items);
  Impresion2Combo.Items.Assign(Impresion1Combo.Items);

  Impresion1Combo.ItemIndex := Reg.ReadInteger(SPrint1, 0);
  Impresion2Combo.ItemIndex := Reg.ReadInteger(SPrint2, 1);
end;

procedure TOpcionesFrm.Button1Click(Sender: TObject);
begin
   FontDlg.Execute;
end;

procedure TOpcionesFrm.FormDestroy(Sender: TObject);
begin
    if ModalResult = mrOK then
    With Reg do
    Begin
      WriteString(SCaption, TituloEdt.Text);
      WriteString(SSplash, SplashImgEdt.Text);
      WriteBool(SCopiaDes, DesCopiaChk.Checked);

      WriteInteger(STickAncho, AnchoUd.Position);
      WriteInteger(SPrintPromp, rgPrint.ItemIndex);
      WriteFont(STickFont, FontDlg.Font);
      WriteString(STickPrinter, PrintList.Text);
      WriteString(soptFacHeader, FactHeaderStr);
      WriteString(soptFacFooter, FactFooterStr);

//      WriteBool(SAutoCobrarAfiliacion, CobrarAfiliacionChk.Checked);

      WriteInteger(SDiasAlquiler, DiasUd.Position);
      WriteBool(SSaltarDomingo, DomingoChk.Checked);
      WriteBool(SSaltarSabado, SabadoChk.Checked);
      WriteBool(SIgnoreMorosWarning, MorososChk.Checked);

{      WriteFloat(SMontoExtraV, StrToFloatDef(ExtraVEdt.Text, ReadFloat(SMontoExtraV, 200)));
      WriteFloat(SMontoExtraD, StrToFloatDef(ExtraDEdt.Text, ReadFloat(SMontoExtraD, 200)));}

      WriteBool(SAskChanges, AskChangesChk.Checked);

      ResaltarClientesMorosos := ResaltarClientesMorososChk.Checked;

      if AutoRunChk.Checked then CrearAccesoDirecto(ParamStr(0), '',
        AutoRunLnk, 'VClub') else DeleteFile(AutoRunLnk);
      VC2MainForm.Caption := TituloEdt.Text;

      WriteString(SMorosoMsg, ClienteMorosoMsgEdt.Text);
      WriteString(SAltamamenteMorosoMsg, ClienteAltamenteMorosoMsgEdt.Text);
      WriteString(SDeudosoMsg, ClienteDeudosoMsgEdt.Text);
      WriteBool(SMorososSound, MorososSoundChk.Checked);
      WriteInteger(SAAPDaysCount, AADCount.Position);
      WriteInteger(SCortesiaCount, CortesiaCount.Position);
      WriteInteger(SAutoBackupCount, AutoBackupCount.Position);

      WriteBool(SClassicCobroWin, ClassicCobroChk.Checked);

      WriteInteger(SAutoUpdateDaysCount, AutoUpdateUpDown.Position);

      WriteInteger(SPrint1, Impresion1Combo.ItemIndex);
      WriteInteger(SPrint2, Impresion2Combo.ItemIndex);

      WriteString(srDBHostName,  HostNameEdit.Text);
      WriteString(srDBUserName, UsuarioEdit.Text);
      WriteString(srDBPassword, PassEdit.Text);
      WriteString(srDBDatabaseNameMySQL, DBNameEdit.Text);

      WriteString(srDBMySQLEmbededArgs, MySQLEmbeddedArgumentsEdt.Lines.CommaText);
      WriteBool(srDBMySQLEmbeded, DataBaseTipeComboBox.ItemIndex = 0);
    end;
end;

procedure TOpcionesFrm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  if (ModalResult = mrOK) and (not SequirityOptions.OpModOpciones) then
    CheckIfAdmin;
end;

procedure TOpcionesFrm.CheckOnlyNumbers(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TOpcionesFrm.TreeViewChange(Sender: TObject; Node: TTreeNode);
begin
  PageControl1.ActivePage := TTabSheet(Node.Data);
  Label9.Caption := TTabSheet(Node.Data).Caption;
//  PaintBox.Repaint;
end;

procedure TOpcionesFrm.PaintBoxPaint(Sender: TObject);
// De nuevo codigo tomado de InnoSetup (c) Jordan Russel http://jrsoftware.org/
// esta vez es el codigo para generar gradientes.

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
begin
  C1 := ColorToRGB(clBlack);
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

procedure TOpcionesFrm.Button2Click(Sender: TObject);
begin
  CheckForUpdateNewProc(ctAutoConnect);
end;

procedure TOpcionesFrm.Button3Click(Sender: TObject);
begin
  ShowFormatosForm;
end;

procedure TOpcionesFrm.DataBaseTipeComboBoxChange(Sender: TObject);
begin
  Notebook.PageIndex := DataBaseTipeComboBox.ItemIndex;
  case Notebook.PageIndex of
    0: DBTypeLabel.Caption := sMySQLEmbeddedLabel ;
    1: DBTypeLabel.Caption := sMySQLServLabel;
  end;
end;

procedure TOpcionesFrm.FactTabControlChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
  if FactTabControl.TabIndex = 0 then
    FactHeaderStr := FactTextEdit.Text
  else
   FactFooterStr := FactTextEdit.Text;
end;

procedure TOpcionesFrm.FactTabControlChange(Sender: TObject);
begin
  if FactTabControl.TabIndex = 0 then
    FactTextEdit.Text := FactHeaderStr
  else
    FactTextEdit.Text := FactFooterStr;
end;

initialization
finalization
end.
