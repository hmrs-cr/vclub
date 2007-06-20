unit PrintDBGrid;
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

{ $Id: PrintDBGrid.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids{$IFDEF VCLUB_USE_MSWORD},Word97, OleServer{$ENDIF};

type
  TPrintDBGrid = class(TObject)
  private
    FDBGrid: TDBGrid;
    FDataSet: TDataSet;
    FTitle: string;
    FPrintCanceled: Boolean;
  protected
    procedure DoBeforePrint; virtual;
    procedure DoAfterPrint; virtual;
    procedure DoPrint; virtual;
    procedure DoPrintFail; virtual;
    procedure DoCleanup; virtual;
    procedure DoPrintHeader; virtual;
    procedure DoPrintRecord; virtual;
    procedure DoPrintColumn(Column: TColumn); virtual;
    procedure DoPrintFooter; virtual;
    function IsPrintable(Column: TColumn): Boolean; virtual;
  public
    class function GetDescription: string; virtual;
    procedure Print(const aTitle: string); virtual;
    constructor Create(ADBGrid: TDBGrid); virtual;
    procedure CancelPrint;
    property Title: string read FTitle;
    property DataSet: TDataSet read FDataSet;
  end;

  TPrintDBGridClass = class of TPrintDBGrid;

{$IFDEF VCLUB_USE_MSWORD}
  TWordPrintDBGrid = class(TPrintDBGrid)
  protected
    procedure DoBeforePrint; override;
    procedure DoAfterPrint; override;
    procedure DoCleanup; override;
    procedure DoPrintHeader; override;
    procedure DoPrintColumn(Column: TColumn); override;
  private
    FWordApplication: TWordApplication;
    FWordDocument: TWordDocument;
    FPrintText: string;
    FRange: Range;
    FColCount: Integer;
  public
    class function GetDescription: string; override;
    destructor Destroy; override;
  end;
{$ENDIF}

  THTMLPrintDBGrid = class(TPrintDBGrid)
  protected
    procedure DoBeforePrint; override;
    procedure DoAfterPrint; override;
    procedure DoPrintHeader; override;
    procedure DoPrintRecord; override;
    procedure DoPrintColumn(Column: TColumn); override;
    procedure DoCleanup; override;
  private
    FFileStream: TFileStream;
    FFileName: string;
    procedure Write(const S: string);
  public
    class function GetDescription: string; override;
  end;

const
  sTab = #9;

procedure PrintGrid(Grid: TDBGrid; const ATitle: string);

procedure GetPrintClasses(const List: TStrings);
function GetPrintClass(const I: Integer): TPrintDBGridClass;
procedure RegisterPrintClasses(PrintDBGridClasses: array of TPrintDBGridClass);
procedure RegisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
procedure UnregisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
implementation
uses
  HMUtils, HMConsts, ShellAPI, VClubConsts, UPrintProgressGUI, HMRegistry,
  UOpciones, UModulo;

procedure PrintGrid(Grid: TDBGrid; const ATitle: string);
var
  PrintDBGridClass: TPrintDBGridClass;
begin
  if (GetKeyState(VK_SHIFT) >= 0) then
    PrintDBGridClass := GetPrintClass(Reg.ReadInteger(SPrint1, 0))
  else
    PrintDBGridClass := GetPrintClass(Reg.ReadInteger(SPrint2, 1));
  with PrintDBGridClass.Create(Grid) do
  try
    Print(ATitle);
  finally
    Free;
  end;
end;

var
  FPrintClassList: TList = nil;

procedure GetPrintClasses(const List: TStrings);
var
  C: Integer;
  PrintDBGridClass: TPrintDBGridClass;
begin
  List.BeginUpdate;
  try
    List.Clear;
    if FPrintClassList <> nil then
      for C := 0 to FPrintClassList.Count - 1 do
      begin
        PrintDBGridClass := TPrintDBGridClass(FPrintClassList[C]);
        List.AddObject(PrintDBGridClass.GetDescription, TObject(PrintDBGridClass));
      end;
  finally
    List.EndUpdate;
  end;
end;

function GetPrintClass(const I: Integer): TPrintDBGridClass;
begin
  Result := nil;
  if FPrintClassList <> nil then
  begin
    if I in [0..FPrintClassList.Count-1] then
      Result := FPrintClassList[I]
    else
      Result := THTMLPrintDBGrid;
  end;
end;

procedure RegisterPrintClasses(PrintDBGridClasses: array of TPrintDBGridClass);
var
  C: Integer;
begin
  for C := Low(PrintDBGridClasses) to High(PrintDBGridClasses) do
    RegisterPrintClass(PrintDBGridClasses[C]);
end;

procedure RegisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
begin
  if FPrintClassList = nil then
    FPrintClassList := TList.Create;
  FPrintClassList.Add(PrintDBGridClass);
end;

procedure UnregisterPrintClass(PrintDBGridClass: TPrintDBGridClass);
begin
  if FPrintClassList = nil then
    Exit;
  FPrintClassList.Remove(PrintDBGridClass);
  if FPrintClassList.Count = 0 then
    FreeAndNil(FPrintClassList);
end;

{ TPrintDBGrid }

procedure TPrintDBGrid.DoAfterPrint;
begin
  UpdatePrintProgressForm;
end;

procedure TPrintDBGrid.DoBeforePrint;
begin
  UpdatePrintProgressForm;
end;

constructor TPrintDBGrid.Create(ADBGrid: TDBGrid);
begin
  FDBGrid := ADBGrid;
  FDataSet := FDBGrid.DataSource.DataSet;
end;

procedure TPrintDBGrid.DoPrint;
var
  SaveCurrent: TBookmark;
begin
  DoPrintHeader;
  SaveCurrent := FDataSet.GetBookmark;
  try
    FDataSet.DisableControls;
    try
      FDataSet.First;
      while not FDataSet.Eof do
      begin
        UpdatePrintProgressForm;
        if FPrintCanceled then
          Abort;
        DoPrintRecord;
        FDataSet.Next;
      end;
    finally
      FDataSet.GotoBookmark(SaveCurrent);
      FDataSet.EnableControls;
    end;
  finally
    FDataSet.FreeBookmark(SaveCurrent);
  end;
  DoPrintFooter;
end;

procedure TPrintDBGrid.DoPrintColumn(Column: TColumn);
begin
end;

procedure TPrintDBGrid.DoPrintFail;
begin
end;

procedure TPrintDBGrid.DoPrintFooter;
begin
end;

procedure TPrintDBGrid.DoPrintHeader;
begin
end;

procedure TPrintDBGrid.DoPrintRecord;
var
  C: Integer;
begin
  for C := 0 to FDBGrid.Columns.Count - 1 do
    if IsPrintable(FDBGrid.Columns[C]) then
      DoPrintColumn(FDBGrid.Columns[C]);
end;

function TPrintDBGrid.IsPrintable(Column: TColumn): Boolean;
begin
  Result := Column.Visible and (Column.Field.DataType in [ftString, ftSmallint,
    ftInteger, ftWord,  ftBoolean, ftFloat, ftCurrency, ftBCD, ftDate, ftTime, ftDateTime,
     ftAutoInc, ftMemo]);
end;

procedure TPrintDBGrid.Print(const aTitle: string);
begin
  FTitle := aTitle;
  InitPrintProgressForm(Self);
  try
    try
      DoBeforePrint;
      DoPrint;
      DoAfterPrint;
    except
      if not FPrintCanceled then
        DoPrintFail;
    end;
  finally
    EndPrintProgressForm;
    DoCleanup;
  end;
end;

procedure TPrintDBGrid.DoCleanup;
begin
end;

procedure TPrintDBGrid.CancelPrint;
begin
  FPrintCanceled := True;
end;

class function TPrintDBGrid.GetDescription: string;
begin
  Result := ClassName;
end;

{$IFDEF VCLUB_USE_MSWORD}

{ TWordPrintDBGrid }

procedure TWordPrintDBGrid.DoAfterPrint;
var
  Separator, NumRows, NumColumns, InitialColumnWidth, Format, ApplyBorders,
  ApplyShading, ApplyFont, ApplyColor, ApplyHeadingRows, ApplyLastRow,
  ApplyFirstColumn, ApplyLastColumn, AutoFit: OleVariant;
begin
  inherited DoAfterPrint;

  Delete(FPrintText, Length(FPrintText), 1);
  FRange.InsertAfter(FPrintText);
  FPrintText := '';

  Separator := sTab;
  NumRows := 1;
  NumColumns := FColCount;
  InitialColumnWidth := 0;
  Format := wdTableFormatGrid8;
  ApplyBorders := True;
  ApplyShading := True;
  ApplyFont := True;
  ApplyColor := True;
  ApplyHeadingRows := True;
  ApplyLastRow := False;
  ApplyFirstColumn := False;
  ApplyLastColumn := False;
  AutoFit := True;

  Application.ProcessMessages;

  FRange.ConvertToTable(Separator, NumRows, NumColumns,
  InitialColumnWidth, Format, ApplyBorders, ApplyShading, ApplyFont,
  ApplyColor, ApplyHeadingRows, ApplyLastRow, ApplyFirstColumn,
  ApplyLastColumn, AutoFit);

  FWordApplication.Visible := True;
  FWordApplication.Activate;
end;

procedure TWordPrintDBGrid.DoBeforePrint;
var
  Template, DummyVar: OleVariant;
begin
  inherited DoBeforePrint;

  FWordApplication := TWordApplication.Create(Application);
  FPrintText := '';

  try
    FWordApplication.Connect;
  except
     on E: Exception do
     begin
       ErrorDlg(SysUtils.Format(SNoWord, [E.Message]));
       Abort;
     end;
  end;

  FWordApplication.Options.CheckSpellingAsYouType := False;
  FWordApplication.Options.CheckGrammarAsYouType := False;

  Template := EmptyParam;
  DummyVar := False;
  FWordApplication.Documents.Add(Template, DummyVar);

  DummyVar := 1;
  FWordDocument := TWordDocument.Create(Application);
  FWordDocument.ConnectTo(FWordApplication.Documents.Item(DummyVar));

  if FTitle <> '' then
  begin
    FWordDocument.Range.InsertAfter(FTitle + sLineBreak);
    DummyVar := wdStyleTitle;
    FWordDocument.Range.Set_Style(DummyVar);
  end;

  DummyVar := FWordDocument.Range.Characters.Count - 1;
  FRange := FWordDocument.Range(DummyVar);
  DummyVar := wdStyleNormal;
  FRange.Set_Style(DummyVar);
end;

destructor TWordPrintDBGrid.Destroy;
begin
  FWordDocument.Free;
  FWordApplication.Free;
  inherited Destroy;
end;

procedure TWordPrintDBGrid.DoPrintColumn(Column: TColumn);
begin
  if Column.Field.DataType = ftMemo then
    FPrintText := FPrintText + Column.Field.AsString + sTab
  else
    FPrintText := FPrintText + Column.Field.DisplayText + sTab;
end;

procedure TWordPrintDBGrid.DoPrintHeader;
var
  C: Integer;
begin
  FColCount := 0;
  for C := 0 to FDBGrid.Columns.Count - 1 do
   if IsPrintable(FDBGrid.Columns[C]) then
   begin
     FPrintText := FPrintText + FDBGrid.Columns[C].Title.Caption + sTab;
     Inc(FColCount);
   end;
end;

procedure TWordPrintDBGrid.DoCleanup;
begin
  FreeAndNil(FWordDocument);
  FreeAndNil(FWordApplication);
end;

class function TWordPrintDBGrid.GetDescription: string;
begin
  Result := SWordPrintDescription;
end;
{$ENDIF}

{ THTMLPrintDBGrid }

procedure THTMLPrintDBGrid.DoAfterPrint;
begin
  inherited DoAfterPrint;

  Write(Format('</table>' + sLineBreak + '<p class=aright>Total %d registros.</p><hr>' +
    sLineBreak + '<p class=acenter>Reporte generado por <a target=_blank href="%s">' +
     'HM VClub %s</a></p><br>' + sLineBreak + '</body></html>',
       [FDataSet.RecordCount, VClubConsts.WebSite,
    VClubConsts.Version]));

  FreeAndNil(FFileStream);
  ShellExecute(0, nil, PChar(FFileName), nil, nil, SW_NORMAL);
end;

procedure THTMLPrintDBGrid.DoBeforePrint;

  function GetStyleSheet: string;
  begin
    Result :=
      '  <style type="text/css" title="Screen">' + sLineBreak +
      '    <!--' + sLineBreak +
      '    body { color: #000000; font-family: Verdana, Arial, Helvetica, sans-serif; font-size: 13px; font-weight: normal; height: 100%; text-align: left}' + sLineBreak +
      '    a { color: #294F75; text-decoration: none; }' + sLineBreak +
      '    a:active { color: #294F75; text-decoration: none; }' + sLineBreak +
      '    a:hover { color: #294F75; text-decoration: underline }' + sLineBreak +
      '    p { font-size: 13px }' + sLineBreak +
      '    th {background-color: #CCCCCC; font-weight: bold;}' + sLineBreak +
      '    table { margin: auto; text-align: left; width: 100%;}' + sLineBreak +
      '    tr {background-color: #EEEEEE; }' + sLineBreak +
      '    th { font-size: 13px; width: auto; } ' + sLineBreak +
      '    td { font-size: 13px; width: auto; }' + sLineBreak +
      '    .aright {text-align: right }' + sLineBreak +
      '    .acenter {text-align: center }' + sLineBreak +
      '    -->' + sLineBreak +
      '  </style>' + sLineBreak +
      '  <style type="text/css" title="Printer">' + sLineBreak +
      '    <!--' + sLineBreak +
      '    table { margin: auto; text-align: left; width: 100%;}' + sLineBreak +
      '    td { width: auto; }' + sLineBreak +
      '    .aright {text-align: right }' + sLineBreak +
      '    .acenter {text-align: center }' + sLineBreak +
      '    -->' + sLineBreak +
      '  </style>' + sLineBreak;
  end;

begin
  inherited DoBeforePrint;
  FFileName := TempFileName(AlternatePrivDir) + '.html';
  FFileStream := TFileStream.Create(FFileName, fmCreate);
  Write('<html>' + sLineBreak + '<header>' + sLineBreak +'  <title>' +
    FTitle + '</title>' + sLineBreak + '  <meta name="generator" content="HM VClub ' +
    VClubConsts.Version + '" />' + sLineBreak + GetStyleSheet + '</header>' +
    sLineBreak +  sLineBreak + '<body>' + sLineBreak + sLineBreak);
end;

procedure THTMLPrintDBGrid.DoCleanup;
begin
  FreeAndNil(FFileStream);
end;

procedure THTMLPrintDBGrid.DoPrintColumn(Column: TColumn);
var
  S: string;
begin
  if Column.Field.DataType = ftMemo then
    S := Column.Field.AsString
  else
    S := Column.Field.DisplayText;
  if S = '' then
    S := '&nbsp;';
  Write('<td>' + S + '</td>');
end;

procedure THTMLPrintDBGrid.DoPrintHeader;
var
  C: Integer;
begin
  if FTitle <> '' then
    Write('<h1>' + FTitle + '</h1>' + sLineBreak);
  Write('<table>' + sLineBreak + '  <tr>');
  for C := 0 to FDBGrid.Columns.Count - 1 do
   if IsPrintable(FDBGrid.Columns[C]) then
     Write('<th>' + FDBGrid.Columns[C].Title.Caption + '</th>');
   Write('</tr>' + sLineBreak);
end;

procedure THTMLPrintDBGrid.DoPrintRecord;
var
  C: Integer;
begin
  Write('  <tr>');
  for C := 0 to FDBGrid.Columns.Count - 1 do
    if IsPrintable(FDBGrid.Columns[C]) then
      DoPrintColumn(FDBGrid.Columns[C]);
  Write('</tr>' + sLineBreak);
end;

class function THTMLPrintDBGrid.GetDescription: string;
begin
  Result := SHTMLPrintDescription;
end;

procedure THTMLPrintDBGrid.Write(const S: string);
begin
  FFileStream.Write(PChar(S)^, Length(S));
end;


initialization
  RegisterPrintClasses([THTMLPrintDBGrid{$IFDEF VCLUB_USE_MSWORD}, TWordPrintDBGrid{$ENDIF}]);
finalization
  FPrintClassList.Free;
end.
