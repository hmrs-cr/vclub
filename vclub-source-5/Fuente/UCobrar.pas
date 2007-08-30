unit UCobrar;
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

{ $Id: UCobrar.pas,v 1.14 2007/08/29 00:45:16 ranametal Exp $ }

{ old_Id: UCobrar.pas,v 1.14 2004/07/23 02:18:51 HM Exp  }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, HMUtils, DB, ZDataSet,
  ComCtrls, Grids, DBGrids, HMDBGrid, ToolWin, ZAbstractRODataset,
  ZAbstractDataset;

type
  TCobrarFrm = class(TForm)
    CerrarBtn: TButton;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    PagaConEdt: TEdit;
    DescuentoEdt: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Bevel1: TBevel;
    Label6: TLabel;
    TotalAPagarLbl: TLabel;
    Label8: TLabel;
    CambioLbl: TLabel;
    AceptarBtn: TButton;
    Label2: TLabel;
    ExtraEdt: TEdit;
    TotalCompraEdt: TEdit;
    Label3: TLabel;
    ConseptoEdt: TEdit;
    Estado: TStatusBar;
    Button1: TButton;
    qrySinPagar: TZQuery;
    dsSinPagar: TDataSource;
    qrySinPagarPeliculaId: TStringField;
    qrySinPagarPrecio: TFloatField;
    qrySinPagarPeliculaTitulo: TStringField;
    qrySinPagarPagada: TBooleanField;
    qryMultasSinPagar: TZQuery;
    dsMultasSinPagar: TDataSource;
    PageControl: TPageControl;
    SinPagarPage: TTabSheet;
    MultasSinPagarPage: TTabSheet;
    SinPagarGrid: THMDBGrid;
    DeudasGrid: THMDBGrid;
    qryMultasSinPagarPeliculaId: TStringField;
    qryMultasSinPagarPrecio: TFloatField;
    qryMultasSinPagarMultaCancelada: TBooleanField;
    qryMultasSinPagarFecha: TDateTimeField;
    qryMultasSinPagarPeliculaTitulo: TStringField;
    qryMultasSinPagarDevolucion: TDateField;
    qrySinPagarDeudaId: TIntegerField;
    qrySinPagarContaId: TIntegerField;
    qryMultasSinPagarDeudaId: TIntegerField;
    qryMultasSinPagarContaId: TIntegerField;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    qryMultasSinPagarMulta: TFloatField;
    SaveDialog: TSaveDialog;
    qrySinPagarId: TIntegerField;
    qryMultasSinPagarId: TIntegerField;
    procedure BlockChars(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure AceptarBtnClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SinPagarGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure SinPagarGridCellClick(Column: TColumn);
    procedure qryMultasSinPagarBeforeOpen(DataSet: TDataSet);
    procedure DeudasGridCellClick(Column: TColumn);
    procedure DeudasGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Actualizar(Sender: TObject);
    procedure SelectAll(Sender: TObject);
    procedure SelectNone(Sender: TObject);
    procedure qrySinPagarBeforeOpen(DataSet: TDataSet);
    procedure qryMultasSinPagarCalcFields(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
  private
    FSinPagarSelectedList: TStringList;
    FMultasSinPagarList: TStringList;

    Descuento, PagaCon, TotalAPagar, Cambio,
    SubTotal, MontoExtra: Double;

    FPeliculasSinCobrar, FMultasSinCobrar: Integer;
    FCobrandoPeliculas: Boolean;
    
    ExtraCon: string;
    Consepto: String;

    procedure ActualizarValores(const FromEdits: Boolean = False);
    procedure ActualizarEtiquetas;

    Procedure ImprimirTickete;
    Procedure BeforePrint;
    Procedure AfterPrint;
    Procedure CheckCorrecto(const CheckPagaCont: Boolean = True);
    procedure UpdateAlquiladasStatus(const DeudaId, ContaId: Integer);
    procedure UpdateStatusBar;

    procedure SetCheckedSinPagar(const Checked: Boolean);
    procedure SetCheckedMultasSinPagar(const Checked: Boolean);
    procedure Prepare(const aConsepto: string; aMonto: Double);

    procedure SetMultasSinPagarSelected(const AlquiladaId: integer;
      const NewVal: Boolean);
    function GetMultasSinPagarSelected(const AlquiladaId: integer): Boolean;

    procedure SetSinPagarSelected(const AlquiladaId: integer;
      const NewVal: Boolean);
    function GetSinPagarSelected(const AlquiladaId: integer): Boolean;
  public
    { Public declarations }
  end;


function Cobrar(const aConsepto: string = ''; const aMonto: Double = 0): TModalResult;
function GetPeliculaMulta(const PeliculaId: string; const Devolucion: TDate): Double;
implementation

uses Printers, UModulo, UOpciones, UPrinsipal, HMConsts, ShellAPI,
  HMRegistry, VClubConsts, IniFiles, USeguridad, SQLQueries,
  ConvertSQLUtils;

{$R *.DFM}


const
  FullClienteHeight = 504;
  DropedClienteHeight = 303;

function Cobrar(const aConsepto: string = ''; const aMonto: Double = 0): TModalResult;
Begin
  Result := mrCancel;
  with TCobrarFrm.Create(nil) do
  Try
    Prepare(aConsepto, aMonto);
    if TotalAPagar = 0 then
      Exit;
    Result := ShowModal;
  Finally
    Free;
  end;
end;

const
  sUnknowFormat = '*¿-formato*-*desconocido-?*';

function GetPeliFormat(const PeliculaId: String): string;
{$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}
var
  gChar: Char;
  S: string;
{$ENDIF}
begin
  Result := sUnknowFormat;

{$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}
  // Averigua si la pelicula es DVD o VHS. Primero trata de buscar
  // el segundo caracter del codigo de la pelicula, si este es 'D' es DVD
  // o si es 'V' es VHS, pero si no es ninguno de los dos trata de buscar
  // el caracter anterior al signo '-' y se usa el mismo criterio para determinar
  // si es DVD o VHS, pero si aun asi no se a determinado el formato entonces se
  // consulta el campo Formato de la tabla que debe decir DVD o VHS. Si de ninguna
  // manera se puede determinar entonces se asume que es VHS.

  // Esto es solo para un local en mi ciudad que pidio que se determinara el
  // formato de las peliculas por el segundo caracter del codigo.
  // Para la compilacion stadard el formato se determina por el campo formato
  // de la tabla de peliculas.

  gChar := #0;

  S := Trim(Copy(Trim(PeliculaId), 1, Pos('-', PeliculaID)-1));
  if Length(S) >= 2 then
    gChar := S[2];

  if (gChar in ['D','d']) then
  begin
    Result := sDVD;
    Exit;
  end;

  S := Trim(Copy(Trim(PeliculaId), 1, 2));
  if Length(S) >= 2 then
    gChar := S[2];

  if (gChar in ['D','d']) then
  begin
    Result := sDVD;
    Exit;
  end;

  if (gChar in ['V', 'v']) then
  begin
    Result := sVHS;
    Exit;
  end;
{$ENDIF}
  try
    Result := Modulo.tblPeliculas.Lookup(Modulo.tblPeliculasCodigo.FieldName,
      PeliculaID, Modulo.tblPeliculasFormato.FieldName);
  except
    { Si no se puede determinar el formato se asume desconocido }
  end;
end;

function GetPeliculaMulta(const PeliculaId: string; const Devolucion: TDate): Double;
var
  DiasRetraso: Integer;
  mExtra: Double;
  Formato: string;
begin
  DiasRetraso := DifDias(Date, Devolucion);
  Formato := GetPeliFormat(PeliculaID);
  with Modulo do
  begin
    CheckDefaultFormatoList;
    if tblFormatos.Locate(tblFormatosFormato.FieldName, Formato, []) then
    begin
      mExtra := tblFormatosMulta.Value;
      if (mExtra = 0) and (tblFormatosMulta.AsVariant = NULL) then
        mExtra := Reg.ReadFloat(SMontoExtraV, 200);
    end else
      // Para formatos desconosidos se usa la multa por defecto
      mExtra := Reg.ReadFloat(SMontoExtraV, 200);
  end;   
  Result := DiasRetraso * mExtra;
end;


{ TCobrarFrm }

var
  gPrintFontInited: Boolean = False;

{ TODO: Guardar este contador en una tabla de la base de datos }
function GetFactNum: integer;
var
  FactCountExists: Boolean;
begin
  with TZQuery.Create(nil) do
  try
    Connection := Modulo.DBConnection;
    SQL.Text := sSQLSelectFactNum;
    Open;
    FactCountExists := RecordCount > 0;
    if FactCountExists then
      Result := FieldByName('OptName').AsInteger
    else
      Result := 1;

    Close;

    //if Update then
    begin
      if FactCountExists then
        SQL.Text := Format(sSQLUpdateFactNum, [Result + 1])
      else
        SQL.Text := sSQLInsertFactNum;
      ExecSQL;
    end;
  finally
    Free;
  end;
end;

procedure InitPrinterFont;
begin
  if not gPrintFontInited then
  begin
    FontDef(Printer.Canvas.Font);
    Reg.ReadFont(STickFont, Printer.Canvas.Font);
    gPrintFontInited := True;
  end;
end;

procedure TCobrarFrm.ImprimirTickete;
var
   Strs: TStrings;
   Ancho: Integer;
   PIdx: Integer;
   S: string;

   Function CentrarStr(Const S: String): String;
   Begin
     Result := Trim(S);
     if Length(Result) < Ancho then
       Result := StringOfChar(' ', (Ancho - Length(Result)) div 2) + Result;
   end;

   Function AlR(Const S: String): String;
   Begin
     Result := StringOfChar(' ', Ancho - Length(S)) + S;
   end;

   Function Alinear(Const S: String; An: Integer): String;
   Var
     C: Integer;
   Begin
     Result := S;
     SetLength(Result, An);
     For C := Length(S) + 1 to An do Result[C] := ' ';
   end;

   procedure WriteStrToStr(var SOut: string; const SIn: string; Offset, MaxLen: Integer);
   var
     I, C: Integer;
   begin
     I := 1;
     for C := Offset to Offset + MaxLen do
     begin
       if C > Length(SOut) then
         Break;
       if I <= Length(SIn) then
         SOut[C] := SIn[I]
       else
         SOut[C] := ' ';
       Inc(I);
     end;
   end;

var
  FactNum: Integer;
begin
  Ancho := Reg.ReadInteger(STickAncho, 40);
  Strs := TStringList.Create;
  try
    Strs.Add(UpperCase(CentrarStr(VC2MainForm.Caption)));
    Strs.Add(CentrarStr(DateToStr(Date) + ' ' + TimeToStr(Time)));
    Strs.Add('');
    FactNum := GetFactNum;
    try
      Strs.Add(Format(Reg.ReadString(soptFacHeader, sDefaultFactHeader), [FactNum]));
    except
      // nada
    end;
    Strs.Add('');
    Strs.Add('Cliente:');
    Strs.Add(Modulo.tblClientesNombre.Value + ' (' + Modulo.tblClientesCarned.Value + ')');
    Strs.Add(StringOfChar('-', Ancho));

    BeforePrint;
    try
      if qrySinPagar.Active then
      begin
        qrySinPagar.First;
        while not qrySinPagar.Eof do
        begin
          if GetSinPagarSelected(qrySinPagarId.Value) then
          begin
            S := StringOfChar(' ', Ancho);
            WriteStrToStr(S, qrySinPagarPeliculaId.DisplayText, 1, 8);
            WriteStrToStr(S, ' ' + qrySinPagarPeliculaTitulo.DisplayText, 9, Ancho);
            WriteStrToStr(S, ' ' + qrySinPagarPrecio.DisplayText, Ancho -
              Length(qrySinPagarPrecio.DisplayText) + 1, Ancho);
            Strs.Add(S);
          end;
           qrySinPagar.Next;
        end;
      end;
    finally
      AfterPrint;
    end;

    Strs.Add(StringOfChar('-', Ancho));
    Strs.Add(Alr(SConsepto + ConseptoEdt.Text));
    Strs.Add(Alr(STSubTotal + FormatNum(SubTotal)));
    Strs.Add(Alr(SMontoExtra + FormatNum(MontoExtra)));
    Strs.Add(Alr(STDescuento + DescuentoEdt.Text + '%'));
    Strs.Add(Alr(STTotal + TotalAPagarLbl.Caption));
    Strs.Add(Alr(STEfectivo + FormatNum(PagaCon)));
    Strs.Add(Alr(STCambio + CambioLbl.Caption));
    Strs.Add('');
    Strs.Add(Reg.ReadString(soptFacFooter, ''));

    PIdx := Printer.Printers.IndexOf(Reg.ReadString(STickPrinter, ''));
    if PIdx >= 0 then
    begin
      Printer.PrinterIndex := PIdx;
      Printer.Title := VC2MainForm.Caption + Format(' - %.5d.txt', [FactNum]);
      InitPrinterFont;
      PrintStrings(Strs);
    end else
    begin
      SaveDialog.FileName := Format('fact%.5d.txt', [FactNum]);
      if SaveDialog.Execute then
        PrintStrings(Strs, nil, SaveDialog.FileName);
    end
  finally
    Strs.Free;
  end;
end;

procedure TCobrarFrm.CheckCorrecto(const CheckPagaCont: Boolean = True);
begin
  if CheckPagaCont and (PagaCon < TotalAPagar) then
  Begin
    AtencionDlg(SNoAlcanza);
    PagaConEdt.SetFocus;
    Abort;
  end;
  if TotalAPagar = 0 then
  begin
    AtencionDlg(STotal0);
    TotalCompraEdt.SetFocus;
    AborT;
  end;
end;

procedure TCobrarFrm.BlockChars(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', #8, DecimalSeparator]) then
  begin
    Key := #0;
    Beep;
  end;
end;

procedure TCobrarFrm.BeforePrint;
Begin
  ActualizarValores(True);
  CheckCorrecto;
  if qrySinPagar.Active then
  begin
    qrySinPagar.DisableControls;
    qryMultasSinPagar.DisableControls;
  end;
end;

procedure TCobrarFrm.AfterPrint;
Begin
  if qrySinPagar.Active then
  begin
    qrySinPagar.EnableControls;
    qryMultasSinPagar.EnableControls;
  end;
end;

procedure TCobrarFrm.FormCreate(Sender: TObject);
begin
  Caption := Format(SCobrarA, [Modulo.tblClientesNombre.Value]);
  Label1.Caption := Label1.Caption + CurrencyString;
  Label2.Caption := Label2.Caption + CurrencyString;
  Label7.Caption := Label7.Caption + CurrencyString;
  TotalCompraEdt.ReadOnly := (not EsAdministrador) and (not SequirityOptions.OpChanSubTotal);
  ExtraEdt.ReadOnly := (not EsAdministrador) and (not SequirityOptions.OpChanMulta);
  DescuentoEdt.ReadOnly := (not EsAdministrador) and (not SequirityOptions.OpApDesc);
end;

procedure TCobrarFrm.AceptarBtnClick(Sender: TObject);
var
  ContaId: Integer;
begin
  ActualizarValores(True);
  CheckCorrecto;
  case Reg.ReadInteger(SPrintPromp, ppNunca) of
    ppSiempre: ImprimirTickete;
    ppPreguntar: if PreguntaDlg(SImprimirTick) = mrYes then ImprimirTickete;
    ppNunca: { NADA };
  end;
  ContaId := Modulo.AddContaEntry(ConseptoEdt.Text, Modulo.tblClientesCarned.Value,
    TotalAPagar);
  if FCobrandoPeliculas then
    UpdateAlquiladasStatus(0, ContaId);
  ModalResult := mrOK;
end;

procedure TCobrarFrm.Button1Click(Sender: TObject);
var
  DeudaId: Integer;
begin
  if PreguntaDlg(SAddDeudaConfirm,  mbPreguntaDefBtn2) = mrYes then
  begin
    ActualizarValores(True);
    CheckCorrecto(False);
    DeudaId := Modulo.AddDeudaEntry(ConseptoEdt.Text,
      Modulo.tblClientesCarned.Value, TotalAPagar);
    if FCobrandoPeliculas then
      UpdateAlquiladasStatus(DeudaId, 0);
    ModalResult := mrOk;
  end;
end;

procedure TCobrarFrm.UpdateAlquiladasStatus(const DeudaId, ContaId: Integer);
var
  MustUpdateqryAlquiladas: Boolean;
  SetMultaCanceladaAgain: Boolean;
label
  StartSetMultaCancelada;
begin
  MustUpdateqryAlquiladas := False;
  with qrySinPagar do
  begin
    DisableControls;
    try
      First;
      while not Eof do
      begin
        if GetSinPagarSelected(qrySinPagarId.Value) then
        begin
          EditRec(qrySinPagar);
          qrySinPagarPagada.Value := True;
          qrySinPagarDeudaId.Value := DeudaId;
          qrySinPagarContaId.Value := ContaId;
          MustUpdateqryAlquiladas := True;
          qrySinPagar.Post;

          { Cuanado se usaba la BDE no era nesesario el "Next" porque la BDE
            automatica eleminaba el registro al actualizar el valor de la consulta,
            ZeosDBO no hace esto automaticamente lo que ocasiona que se quede
            en un ciclo infinito y el programa se "pegue" }
          Next;
        end else
          Next;
      end;
    finally
      EnableControls;
    end;
  end;

  SetMultaCanceladaAgain := Reg.ReadBool('SetMultaCanceladaAgain', False);

StartSetMultaCancelada:
  with qryMultasSinPagar do
  begin
    DisableControls;
    try
      First;
      while not Eof do
      begin
        if GetMultasSinPagarSelected(qryMultasSinPagarId.Value) then
        begin
          EditRec(qryMultasSinPagar);
          qryMultasSinPagarMultaCancelada.Value := True;
          qryMultasSinPagarDeudaId.Value := DeudaId;
          qryMultasSinPagarContaId.Value := ContaId;
          MustUpdateqryAlquiladas := True;
          qryMultasSinPagar.Post;

          { Cuanado se usaba la BDE no era nesesario el "Next" porque la BDE
            automatica eleminaba el registro al actualizar el valor de la consulta,
            ZeosDBO no hace esto automaticamente lo que ocasiona que se quede
            en un ciclo infinito y el programa se "pegue" }
          Next;
        end else
          Next;
      end;
    finally
      EnableControls;
    end;
  end;

  { .DONE : Revisar por que pasa la "cosa extraña" }
  { cuando se paga una multa el campo MultaCancelada se cambia a "True"
    pero al pareser esto debe hacerse 2 veces, parese ¡que es un error en
    los comnponentes de Zeoz o algo asi la aunica solucion que encontre por el
    momento es hacer 2 veses el cambio aunque esto sea poco elegante poco eficiente,
    y muy pero muy feo }
  { Actualizado 29 Julio 2007: De repente e inexplicablemente el error dejo de
    pasar pero se deja una opcion para activar el arreglo por si vuelve a apareser}
  if SetMultaCanceladaAgain then
  begin
    SetMultaCanceladaAgain := False;
    qryMultasSinPagar.Close;
    qryMultasSinPagar.Open;
    goto StartSetMultaCancelada;
  end;

  if MustUpdateqryAlquiladas then
  begin
    Modulo.qryAlquiladasClientes.Close;
    Modulo.qryAlquiladasClientes.Open;
  end;
end;

procedure TCobrarFrm.SinPagarGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if DataCol = 0 then
    DrawCheckBox(SinPagarGrid.Canvas, Rect, GetSinPagarSelected(qrySinPagarId.Value))
  else
    SinPagarGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TCobrarFrm.SinPagarGridCellClick(Column: TColumn);
var
  OldVal: Boolean;
begin
  if (SinPagarGrid.GetDataCellUnderMouse.X = 0) and (qrySinPagar.RecordCount > 0)then
  begin
    OldVal := GetSinPagarSelected(qrySinPagarId.Value);
    SetSinPagarSelected(qrySinPagarId.Value, not OldVal);
    SinPagarGrid.Repaint;
    ActualizarValores;
    ActualizarEtiquetas;
    UpdateStatusBar;
  end;
end;

procedure TCobrarFrm.qryMultasSinPagarBeforeOpen(DataSet: TDataSet);
begin
  Modulo.DataSetBeforeOpen(qryMultasSinPagar);
  qryMultasSinPagar.SQL.Text := Format(SSQLPelisConMulta,
    [Modulo.tblClientesCarned.Value, Date2SQLDate(Date)]);
end;

procedure TCobrarFrm.DeudasGridCellClick(Column: TColumn);
var
  OldVal: Boolean;
begin
  if (DeudasGrid.GetDataCellUnderMouse.X = 0) and (qryMultasSinPagar.RecordCount > 0)then
  begin
    OldVal := GetMultasSinPagarSelected(qryMultasSinPagarId.Value);
    SetMultasSinPagarSelected(qryMultasSinPagarId.Value, not OldVal);
    DeudasGrid.Repaint;
    ActualizarValores;
    ActualizarEtiquetas;
    UpdateStatusBar;
  end;
end;

procedure TCobrarFrm.DeudasGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if DataCol = 0 then
    DrawCheckBox(DeudasGrid.Canvas, Rect, GetMultasSinPagarSelected(qryMultasSinPagarId.Value))
  else
    DeudasGrid.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TCobrarFrm.UpdateStatusBar;
begin
  Estado.SimpleText := Format(SCobrando, [FPeliculasSinCobrar, FMultasSinCobrar]);
end;

procedure TCobrarFrm.ActualizarEtiquetas;

  procedure UpdateEditText(Edit: TEdit; const S: string);
  var
    SaveOnChange: TNotifyEvent;
  begin
    SaveOnChange := Edit.OnChange;
    Edit.OnChange := nil;
    try
      Edit.Text := S;
    finally
      Edit.OnChange := SaveOnChange;
    end;
  end;

begin
  UpdateEditText(ConseptoEdt, Consepto);
  UpdateEditText(TotalCompraEdt, FloatToStr(SubTotal));
  UpdateEditText(ExtraEdt, FloatToStr(MontoExtra));

  TotalAPagarLbl.Caption := FormatNum(TotalAPagar);
  CambioLbl.Caption := FormatNum(Cambio);
end;

procedure TCobrarFrm.ActualizarValores(const FromEdits: Boolean = False);
var
  ABookmark: TBookmark;
begin
  if FromEdits then
  begin
    MontoExtra := StrToFloatDef(ExtraEdt.Text, 0);
    SubTotal := StrToFloatDef(TotalCompraEdt.Text, 0);
    Consepto := ConseptoEdt.Text;
  end else
  begin
    SubTotal := 0;
    FPeliculasSinCobrar := 0;
    with qrySinPagar do
    begin
      DisableControls;
      ABookmark := GetBookmark;
      try
        First;
        while not EOF do
        begin
          if GetSinPagarSelected(qrySinPagarId.Value) then
          begin
            SubTotal := SubTotal + qrySinPagarPrecio.Value;
            Inc(FPeliculasSinCobrar);
          end;
          Next;
        end;
        GotoBookmark(ABookmark);
      finally
        EnableControls;
        FreeBookmark(ABookmark);
      end;
    end;

    MontoExtra := 0;
    FMultasSinCobrar := 0;
    with qryMultasSinPagar do
    begin
      DisableControls;
      ABookmark := GetBookmark;
      try
        First;
        while not Eof do
        begin
          if GetMultasSinPagarSelected(qryMultasSinPagarId.Value) then
          begin
            MontoExtra := MontoExtra + qryMultasSinPagarMulta.Value;
            Inc(FMultasSinCobrar);
          end;
          Next;
        end;
        GotoBookmark(ABookmark);
      finally
        EnableControls;
        FreeBookmark(ABookmark);
      end;
    end;

    Consepto := '';
    if FPeliculasSinCobrar > 0 then
      Consepto := Format(SAlquileres, [FPeliculasSinCobrar]);
    if FMultasSinCobrar > 0 then
      Consepto := Consepto + ' - ' + Format(SMultas, [FMultasSinCobrar]);
  end;
  Descuento := StrToFloatDef(DescuentoEdt.Text, 0);
  PagaCon := StrToFloatDef(PagaConEdt.Text, PagaCon);
  TotalAPagar := (SubTotal + MontoExtra) -  Porcentaje(Subtotal, Descuento);
  PagaCon := StrToFloatDef(PagaConEdt.Text, PagaCon);
  Cambio := PagaCon - TotalAPagar;
end;

procedure TCobrarFrm.Actualizar(Sender: TObject);
begin
  ActualizarValores(True);
  ActualizarEtiquetas;
end;

procedure TCobrarFrm.SelectAll(Sender: TObject);
begin
  if PageControl.ActivePage = SinPagarPage then
    SetCheckedSinPagar(True)
  else
    SetCheckedMultasSinPagar(True);
  ActualizarValores;
  ActualizarEtiquetas;
  UpdateStatusBar;
end;

procedure TCobrarFrm.SelectNone(Sender: TObject);
begin
  if PageControl.ActivePage = SinPagarPage then
    SetCheckedSinPagar(False)
  else
    SetCheckedMultasSinPagar(False);
  ActualizarValores;
  ActualizarEtiquetas;
  UpdateStatusBar;
end;

procedure TCobrarFrm.SetCheckedMultasSinPagar(const Checked: Boolean);
var
  Bookmark: TBookmark;
begin
  Bookmark := qryMultasSinPagar.GetBookmark;
  qryMultasSinPagar.DisableControls;
  try
    qryMultasSinPagar.First;
    while not qryMultasSinPagar.Eof do
    begin
      SetMultasSinPagarSelected(qryMultasSinPagarId.Value, Checked);
      qryMultasSinPagar.Next;
    end;
    qryMultasSinPagar.GotoBookmark(Bookmark);
  finally
    qryMultasSinPagar.EnableControls;
    qryMultasSinPagar.FreeBookmark(Bookmark);
    DeudasGrid.Repaint;
  end;
end;

procedure TCobrarFrm.SetCheckedSinPagar(const Checked: Boolean);
var
  Bookmark: TBookmark;
begin
  Bookmark := qrySinPagar.GetBookmark;
  qrySinPagar.DisableControls;
  try
    qrySinPagar.First;
    while not qrySinPagar.Eof do
    begin
      SetSinPagarSelected(qrySinPagarId.Value, Checked);
      qrySinPagar.Next;
    end;
    qrySinPagar.GotoBookmark(Bookmark);
  finally
    qrySinPagar.EnableControls;
    qrySinPagar.FreeBookmark(Bookmark);
    DeudasGrid.Repaint;
  end;
end;

procedure TCobrarFrm.qrySinPagarBeforeOpen(DataSet: TDataSet);
begin
  Modulo.DataSetBeforeOpen(qrySinPagar);
  qrySinPagar.SQL.Text := Format(SSQLPelisSinPagar, [Modulo.tblClientesCarned.Value]);
end;

procedure TCobrarFrm.qryMultasSinPagarCalcFields(DataSet: TDataSet);
begin
  qryMultasSinPagarMulta.Value := GetPeliculaMulta(qryMultasSinPagarPeliculaId.Value,
    qryMultasSinPagarDevolucion.Value);
end;

procedure TCobrarFrm.Prepare(const aConsepto: string; aMonto: Double);
begin
  if aMonto <> 0 then
  begin
    FCobrandoPeliculas := False;
    TotalCompraEdt.Text := FloatToStr(aMonto);
    ActualizarValores(True);
    Consepto := aConsepto;
    ActualizarEtiquetas;
    ClientHeight := DropedClienteHeight;
    PageControl.Visible := False;
  end else
  begin
    FCobrandoPeliculas := True;
    qrySinPagar.Open;
    qryMultasSinPagar.Open;


    MultasSinPagarPage.TabVisible := (qryMultasSinPagar.RecordCount > 0);
    SinPagarPage.TabVisible := (qrySinPagar.RecordCount > 0);
    if SinPagarPage.TabVisible then
      PageControl.ActivePage := SinPagarPage
    else if MultasSinPagarPage.TabVisible then
      PageControl.ActivePage := MultasSinPagarPage
    else begin
      TotalCompraEdt.ReadOnly := False;
      PageControl.ActivePage := nil;
    end;

    if Reg.ReadBool(SClassicCobroWin, False) or ((qrySinPagar.RecordCount = 0) and
      (qryMultasSinPagar.RecordCount = 0)) then
    begin
      ClientHeight := DropedClienteHeight;
      PageControl.Visible := False;
    end;

    SinPagarGrid.Columns[0].Width := CheckWidth;
    DeudasGrid.Columns[0].Width := CheckWidth;

    SetCheckedSinPagar(True);
    SetCheckedMultasSinPagar(True);

    ExtraCon := '';
    ActualizarValores;
    ActualizarEtiquetas;
  end;
  UpdateStatusBar;
end;

function TCobrarFrm.GetSinPagarSelected(
  const AlquiladaId: integer): Boolean;
begin
  Result := GetSelectedList(FSinPagarSelectedList, IntToStr(AlquiladaId));
end;

procedure TCobrarFrm.SetSinPagarSelected(const AlquiladaId: Integer;
  const NewVal: Boolean);
begin
  SetSelectedList(FSinPagarSelectedList, IntToStr(AlquiladaId), NewVal);
end;

function TCobrarFrm.GetMultasSinPagarSelected(
  const AlquiladaId: integer): Boolean;
begin
  Result := GetSelectedList(FMultasSinPagarList, IntToStr(AlquiladaId));
end;

procedure TCobrarFrm.SetMultasSinPagarSelected(const AlquiladaId: integer;
  const NewVal: Boolean);
begin
  SetSelectedList(FMultasSinPagarList, IntToStr(AlquiladaId), NewVal);
end;

procedure TCobrarFrm.FormDestroy(Sender: TObject);
begin
  FMultasSinPagarList.Free;
  FSinPagarSelectedList.Free;
end;

end.

