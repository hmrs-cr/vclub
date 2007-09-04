unit UConsultaSQL;  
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

{$I Config.inc}
                     
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, HMDBGrid, ExtCtrls, ComCtrls, ToolWin, DB,
  {$IFDEF VCLUB_USE_SYNEDIT}SynEditHighlighter, SynEdit,{$ENDIF}
  ZAbstractRODataset, ZAbstractDataset, ZDataset, Menus, StdCtrls,
  ZSqlProcessor;

type
  TConsultaSQLFrm = class(TFrame)
    ConsultaHerBar: TToolBar;
    ToolButton15: TToolButton;
    ToolButton17: TToolButton;
    ToolButton16: TToolButton;
    ToolButton18: TToolButton;
    OpGridBtn: TToolButton;
    PrintGridBtn: TToolButton;
    ToolButton14: TToolButton;
    ToolButton19: TToolButton;
    Splitter3: TSplitter;
    ConsultaGrd: THMDBGrid;
    qryConsulta: TZQuery;
    GuardarSqlDlg: TSaveDialog;
    MRUPopup: TPopupMenu;
    SQLLbl: TLabel;
    AbrirDlg: TOpenDialog;
    dsConsulta: TDataSource;
    procedure EjecutarConsulta(Sender: TObject);
    procedure qryConsultaAfterOpen(DataSet: TDataSet);
    procedure NuevaConsulta(Sender: TObject);
    procedure qryConsultaBeforeOpen(DataSet: TDataSet);
    procedure ConsultaGrdDblClick(Sender: TObject);
    procedure AbrirConsulta(Sender: TObject);
    procedure GuardarConsulta(Sender: TObject);
    procedure OpGridBtnClick(Sender: TObject);
    procedure PrintGridBtnClick(Sender: TObject);
  private
{$IFDEF VCLUB_USE_SYNEDIT}
    FSQLErrorLine: Integer;
    SQLEdt: TSynEdit;
{$ELSE}
    SQLEdt: TMemo;
{$ENDIF}
    ConsultaFile, SQLStatus: String;
{$IFDEF VCLUB_USE_SYNEDIT}
    procedure SQLSetErrorLine(const ALine: Integer; const AToken: string = '');
    procedure SQLEdtMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SQLEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SQLEdtSpecialLineColors(Sender: TObject; Line: Integer;
      var Special: Boolean; var FG, BG: TColor);
    procedure SQLEdtDropFiles(Sender: TObject; X, Y: Integer;
      AFiles: TStrings);
{$ENDIF}
    procedure MRUItemClick(Sender: TObject);
    procedure ReadMRU(Root: TMenuItem);
    procedure WriteMRU(Root: TMenuItem);
    procedure UpdateGridBtnsStatus;
  public
    constructor Create(AComponent: TComponent); override;
    destructor Destroy; override;
    procedure UpdateHint(Sender: TObject);
    procedure TabSheetActivated(Sender: TObject);
    procedure CargarConsulta(Const FileName: String);
    procedure PreguntarSQLCambios;
    procedure AddToMRU(const FileName: String);
  end;

var
  ConsultaSQLFrm: TConsultaSQLFrm = nil;
  ConsultaSQLSec: TTabSheet = nil;

procedure AddConsultaSQLInfoTabSheet;
procedure RemoveConsultaSQLInfoTabSheet;
implementation

uses
  HMRegistry, UPrinsipal, UModulo, HMUtils, HMConsts, USeguridad, UMemo,
  {$IFDEF VCLUB_USE_SYNEDIT}SynEditTypes, SynHighlighterBDESQL{$ENDIF},
  PrintDBGrid, EditGrd, ZDbcIntfs, ZMessages;

{$R *.dfm}

procedure AddConsultaSQLInfoTabSheet;
begin
  if (not EsAdministrador) and (not SequirityOptions.OpSQLQuery) then
  begin
    RemoveConsultaSQLInfoTabSheet;
    Exit;
  end;

  if ConsultaSQLSec <> nil then
    Exit;

  if Reg.ReadBool(SConsultaSQL, True) then
  begin
    ConsultaSQLSec := VC2MainForm.AddInfoTab(SconsultaSQL);
    ConsultaSQLFrm := TConsultaSQLFrm.Create(VC2MainForm);
    begin
      ConsultaSQLFrm.Parent := ConsultaSQLSec;
      TVCInfoTabSheet(ConsultaSQLSec).OnTabActivated := ConsultaSQLFrm.TabSheetActivated;
      TVCInfoTabSheet(ConsultaSQLSec).OnUpdateHint := ConsultaSQLFrm.UpdateHint;
    end;
  end;
end;

procedure RemoveConsultaSQLInfoTabSheet;
begin
  FreeAndNil(ConsultaSQLFrm);
  FreeAndNil(ConsultaSQLSec);
end;

{ TConsultaSQLFrm }

constructor TConsultaSQLFrm.Create(AComponent: TComponent);
begin
  inherited Create(AComponent);
  // Esto asegura que la barra de herramientas estará donde debe.
  ConsultaHerBar.Top := -1;
  if IsWin95 then
    ToolButton17.Style := tbsButton;

  SQLStatus := SNoConsulta;

  SQLEdt := {$IFDEF VCLUB_USE_SYNEDIT}TSynEdit{$ELSE}TMemo{$ENDIF}.Create(Self);

  SQLEdt.Parent := Self;
  SQLEdt.Align := alTop;
  SQLEdt.Height := 150;
  SQLEdt.Modified := False;

{$IFDEF VCLUB_USE_SYNEDIT}
  SQLEdt.Highlighter := TSynHighlighterBDESQL.Create(Self);
  SQLEdt.OnSpecialLineColors :=  SQLEdtSpecialLineColors;
  SQLEdt.Options := SQLEdt.Options + [eoDropFiles];
  SQLEdt.OnDropFiles := SQLEdtDropFiles;
  SQLEdt.OnMouseDown := SQLEdtMouseDown;
  SQLEdt.OnKeyDown := SQLEdtKeyDown;
  SQLEdt.Gutter.Width := 15;
  SQLEdt.RightEdge := 0;
{$ELSE}
  SQLEdt.Font.Name := 'Courier New';
  SQLEdt.Font.Size := 10;
{$ENDIF}

  try ReadMRU(MRUPopup.Items); except end;
  UpdateGridBtnsStatus;
end;

procedure TConsultaSQLFrm.EjecutarConsulta(Sender: TObject);
var
  ExecSQLFlag: Boolean;

  procedure ShowError(E: Exception);
{$IFDEF VCLUB_USE_SYNEDIT}
    { TODO: Arreglar esto: }
    function GetErrorLine: Integer;
    const
      SErrorLine = 'at line';
      SErrorLineEs = 'en la linea';

      function GetErrorLineNum(const Str2Search: string): Integer;
      var
        S: String;
      begin
        S := Trim(Copy(E.Message, Pos(Str2Search, E.Message) + Length(Str2Search), MAXINT));
        Result := StrToIntDef(S, 0);
      end;

    begin
      Result := GetErrorLineNum(SErrorLine);
      if Result = 0 then
        Result := GetErrorLineNum(SErrorLineEs);
    end;

    function GetToken: String;

      function SearchToken(const SearchStr: string): string;
      var
        PStr, P: PChar;
        C, I: Integer;
      begin
        I := Pos(SearchStr, E.Message);
        if I = 0 then
        begin
          Result := '';
          Exit;
        end;

        PStr := PChar(Trim(Copy(E.Message, I + Length(SearchStr), MAXINT)));
        P := PStr;
        C := 0;
        while not (P^ in [#0, '''']) do
        begin
          Inc(P);
          Inc(C);
        end;
        SetString(Result, PStr, C);
      end;
      
    const
      SToken = 'near ''';
      sTokenEs = 'cerca ''';
    begin
      Result := SearchToken(SToken);
      if Result = '' then
        Result := SearchToken(STokenEs);
    end;
{$ENDIF}
  begin
    SQLStatus := E.Message;
    MessageBeep(MB_ICONERROR);
{$IFDEF VCLUB_USE_SYNEDIT}
    SQLSetErrorLine(GetErrorLine, GetToken);
{$ENDIF}
  end;

  procedure CheckSequirityData;
  // Busca palabras clabe que alterarian la base de datos como
  // CREATE, DROP, DELETE ...
  type
    TKeyWordSet = set of (ksDangerous, ksAdmin);

  const
    DangerousKeys = 'CREATE'#13'ALTER'#13'DROP'#13'DELETE'#13'TRUNCATE';
    AdminKeys = 'INSERT'#13'UPDATE'#13 + DangerousKeys;
    NoResultKeys = AdminKeys;

    function HaveWord(List: string): Boolean;
    // Una manera lenta e inficente pero funciona :)
    var
      C: Integer;
      Txt: String;
    begin
      Result := True;
      with TStringList.Create do
      try
        Text := List;
        Txt := UpperCase(SQLEdt.Text);
        for C := 0 to Count - 1 do
          if Pos(Strings[C], Txt) > 0 then
            Exit;
      finally
        Free;
      end;
      Result := False;
    end;

  begin
    if HaveWord(AdminKeys) then
    begin
      CheckIfAdmin;
      ExecSQLFlag := True;
    end;
    if HaveWord(DangerousKeys) then
    begin
      ExecSQLFlag := True;
      if (PreguntaDlg(SDangerSQL, mbPreguntaDefBtn2) = mrNo) then
        Abort;
    end;
  end;

begin
  ExecSQLFlag := False;
  CheckSequirityData;

  Screen.Cursor := crHourGlass;
  try
{$IFDEF VCLUB_USE_SYNEDIT}
    SQLSetErrorLine(0);
{$ENDIF}
    qryConsulta.Close;
    qryConsulta.Connection := Modulo.DBConnection;
    qryConsulta.SQL.Text := SQLEdt.Text;
    qryConsulta.ReadOnly := not EsAdministrador;
    try
      try
        qryConsulta.Open;
      except
        on E: Exception do
          if not SameText(E.Message, SCanNotOpenResultSet) then
            raise; 
      end;
      { Si el resultado no tiene campos quiere decir que fue una consulta
        sin resultados (CREATE, ALTER, DROP, etc) por lo tanto no es nesesario
        mostrar el DBGrid }
      if qryConsulta.FieldCount = 0 then
      begin
        SQLStatus := SExecSQLDone;
        MessageBeep(MB_ICONINFORMATION);
        qryConsulta.Close;
      end;
    except
      {on E: EZSQLException do
      begin
        ShowMessage(IntToStr(E.ErrorCode));
        Exit;
      end;}
      on E1: Exception do
      begin
        UpdateGridBtnsStatus;
        ShowError(E1);
      end;
    end;
  finally
    Screen.Cursor := crDefault;
    ConsultaGrd.Visible := qryConsulta.Active;
    SQLLbl.Visible := not ConsultaGrd.Visible;
    Application.Hint := '';
    VC2MainForm.ApplicationHint;
  end;
end;

procedure TConsultaSQLFrm.qryConsultaAfterOpen(DataSet: TDataSet);
begin
  ConsultaGrd.Visible := qryConsulta.Active;
  SQLLbl.Visible := not ConsultaGrd.Visible;
  UpdateGridBtnsStatus;
end;

procedure TConsultaSQLFrm.TabSheetActivated(Sender: TObject);
begin
  SQLEdt.SetFocus;
end;

procedure TConsultaSQLFrm.UpdateHint(Sender: TObject);
begin
  VC2MainForm.EstadoBar.SimplePanel := True;
   with qryConsulta do
     if Active then
        VC2MainForm.EstadoBar.SimpleText :=  Format(SCampReg, [FieldCount, RecordCount])
      else
        Begin
           VC2MainForm.EstadoBar.SimpleText := SQLStatus;
           SQLLbl.Caption := SQLStatus;
        end;
end;

procedure TConsultaSQLFrm.NuevaConsulta(Sender: TObject);
begin
  PreguntarSQLCambios;
  SQLEdt.Lines.Clear;
  ConsultaFile := '';
  qryConsulta.Close;
  qryConsulta.SQL.Clear;
  qryConsultaAfterOpen(nil);
  SQLEdt.Modified := False;
  SQLStatus := SNoConsulta;
{$IFDEF VCLUB_USE_SYNEDIT}
  SQLSetErrorLine(0);
{$ENDIF}
end;

procedure TConsultaSQLFrm.qryConsultaBeforeOpen(DataSet: TDataSet);
begin
  ConsultaGrd.Columns.Clear;
end;

procedure TConsultaSQLFrm.ConsultaGrdDblClick(Sender: TObject);
begin
  if ConsultaGrd.SelectedField is TMemoField then
    VerMemo(ConsultaGrd.SelectedField);
end;

procedure TConsultaSQLFrm.CargarConsulta(const FileName: String);
begin
  SQLEdt.Show;
  PreguntarSQLCambios;
  Application.ProcessMessages;
  Screen.Cursor := crHourGlass;
   VC2MainForm.UpdStd(SCargandoSQL);
  try
    ConsultaFile := FileName;
    SQLEdt.Lines.LoadFromFile(ConsultaFile);
    if Reg.ReadBool('Opciones|RunQueryOnLoad', False) then
      EjecutarConsulta(nil);
    SQLEdt.Modified := False;
    AddToMRU(FileName);
  finally
    Screen.Cursor := crDefault;
    VC2MainForm.UpdStd('');
  end;
end;

procedure TConsultaSQLFrm.AbrirConsulta(Sender: TObject);
begin
  AbrirDlg.InitialDir := ExtractFilePath(ParamStr(0)) + 'Consultas';
  if AbrirDlg.Execute then
    CargarConsulta(AbrirDlg.FileName);
end;

procedure TConsultaSQLFrm.PreguntarSQLCambios;
begin
  if SQLEdt.Modified then
  Begin
    SQLEdt.Show;
    Case PreguntaDlg(SGuardarQry, mbPreguntaCancelar) of
      mrYes: GuardarConsulta(nil);
      mrNo: { NADA };
      mrCancel: Abort;
    end;
  end;
end;

{$IFDEF VCLUB_USE_SYNEDIT}
procedure TConsultaSQLFrm.SQLEdtDropFiles(Sender: TObject; X, Y: Integer;
  AFiles: TStrings);
begin
  if AFiles.Count > 0 then
    CargarConsulta(AFiles[0]);
end;

procedure TConsultaSQLFrm.SQLEdtKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  SQLSetErrorLine(0);
end;

procedure TConsultaSQLFrm.SQLEdtMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  SQLSetErrorLine(0);
end;

procedure TConsultaSQLFrm.SQLEdtSpecialLineColors(Sender: TObject;
  Line: Integer; var Special: Boolean; var FG, BG: TColor);
begin
  if (FSQLErrorLine > 0) and (FSQLErrorLine = Line) then
  begin
    Special := True;
    FG := clWhite;
    BG := clMaroon;
  end;
end;

procedure TConsultaSQLFrm.SQLSetErrorLine(const ALine: Integer;
  const AToken: string);

  function GetTokenPos: Integer;
  begin
    Result := Pos(AToken, SQLEdt.Lines[ALine - 1]);
  end;

begin
  if FSQLErrorLine > 0 then
    SQLEdt.InvalidateLine (FSQLErrorLine);
  FSQLErrorLine := ALine;
  if FSQLErrorLine > 0 then
  begin
    SQLEdt.CaretY := FSQLErrorLine;
    SQLEdt.CaretX := GetTokenPos;
    if GetTokenPos > 0 then
    begin
      SQLEdt.BlockBegin := {$IFDEF VCLUB_NEW_SYNEDIT}TBufferCoord{$ENDIF}(Point(SQLEdt.CaretX, SQLEdt.CaretY));
      SQLEdt.BlockEnd := {$IFDEF VCLUB_NEW_SYNEDIT}TBufferCoord{$ENDIF}(Point(SQLEdt.CaretX + Length(AToken), SQLEdt.CaretY));
      FSQLErrorLine := 0;
    end;
{$IFDEF VCLUB_NEW_SYNEDIT}
    SQLEdt.EnsureCursorPosVisibleEx(True);
{$ELSE}
    SQLEdt.EnsureCursorPosVisible{Ex(True)};
{$ENDIF}
    SQLEdt.InvalidateLine (FSQLErrorLine);
  end;
end;
{$ENDIF}

procedure TConsultaSQLFrm.GuardarConsulta(Sender: TObject);
begin
 GuardarSqlDlg.InitialDir := ExtractFilePath(ParamStr(0)) + 'Consultas';
 if ConsultaFile <> '' then
 begin
   SQLEdt.Lines.SaveToFile(ConsultaFile);
   SQLEdt.Modified := False;
 end else
 if GuardarSqlDlg.Execute then
 Begin
   ConsultaFile := GuardarSqlDlg.FileName;
   SQLEdt.Lines.SaveToFile(ConsultaFile);
   SQLEdt.Modified := False;
 end else Abort;
end;

procedure TConsultaSQLFrm.AddToMRU(const FileName: String);
var
  C: Integer;
  Item: TMenuItem;
begin
  C := 0;
  while C < MRUPopup.Items.Count do
  begin
    if SameText(MRUPopup.Items[C].Caption, FileName) then
      MRUPopup.Items.Delete(C)
    else
      Inc(C);
  end;
  Item := TMenuItem.Create(MRUPopup);
  Item.Caption := FileName;
  Item.OnClick := MRUItemClick;
  MRUPopup.Items.Insert(0, Item);
  while MRUPopup.Items.Count > MaxMRU do
    MRUPopup.Items.Delete(MRUPopup.Items.Count-1);
end;

destructor TConsultaSQLFrm.Destroy;
begin
  try WriteMRU(MRUPopup.Items); except end;
  inherited Destroy;
end;

procedure TConsultaSQLFrm.MRUItemClick(Sender: TObject);
begin
  CargarConsulta(TMenuItem(Sender).Caption);
end;

procedure TConsultaSQLFrm.OpGridBtnClick(Sender: TObject);
begin
  EditGrid(ConsultaGrd);
end;

procedure TConsultaSQLFrm.PrintGridBtnClick(Sender: TObject);
begin
  PrintGrid(ConsultaGrd, Format(SLConsulta, [VC2MainForm.Caption]));
end;

procedure TConsultaSQLFrm.ReadMRU(Root: TMenuItem);
var
  C: Integer;
  S: String;
begin
  Root.Clear;
  for C := MaxMRU - 1 downto 0 do
  begin
    S := Reg.ReadString('SQLMRU|MRU' + IntToStr(C), '');
    if (S <> '') and FileExists(S) then
      AddToMRU(S);
  end;
end;

procedure TConsultaSQLFrm.WriteMRU(Root: TMenuItem);
var
  C: Integer;
begin
 for C := 0 to Root.Count - 1 do
   Reg.WriteString('SQLMRU|MRU' +  IntToStr(C), Root.Items[C].Caption);
end;

procedure TConsultaSQLFrm.UpdateGridBtnsStatus;
begin
        PrintGridBtn.Enabled := qryConsulta.Active;
        OpGridBtn.Enabled := PrintGridBtn.Enabled;
end;

end.
