unit UMain;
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

{ Interface grafica para el exportador de datos de BDE a MySQL }

{ $Id: UMain.pas,v 1.7 2007/08/04 00:41:18 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, DB, DBTables;

type
  TMainFrom = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Button1: TButton;
    Label2: TLabel;
    PdxDataDirEdt: TEdit;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    StatusBar: TStatusBar;
    SaveDialog: TSaveDialog;
    GroupBox2: TGroupBox;
    DestDirEdt: TEdit;
    Button2: TButton;
    PdxTablesListView: TListView;
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    procedure UpdatePdxDataDirCtrls(const Dir: string);
    procedure StatusMsg(const Msg: string);

    procedure ExportTableHandler(Sender: TObject; const TableName: string;
      const TableIndex, TableCount: Integer);
    procedure ExportRecordHandler(Sender: TObject; const TableName: string;
    const RecNo, RecordCount: Integer; var SQLStatament: string);
  public
    { Public declarations }
  end;

var
  MainFrom: TMainFrom;

implementation

uses
  ActiveX, ComObj, ShlObj, ShellAPI, Registry, PdxDataToSQLData;

{$R *.dfm}

function SelectDirCB(Wnd: HWND; uMsg: UINT; lParam, lpData: LPARAM): Integer stdcall;
begin
  if (uMsg = BFFM_INITIALIZED) and (lpData <> 0) then
    SendMessage(Wnd, BFFM_SETSELECTION, Integer(True), lpdata);
  result := 0;
end;

function SelectDirectory(const Caption: string; var Directory: string): Boolean;
const
  BIF_UAHINT = $100;
  BIF_NONEWFOLDERBUTTON = $200;
  BIF_NEWDIALOGSTYLE = $0040;
var
  WindowList: Pointer;
  BrowseInfo: TBrowseInfo;
  Buffer: PChar;
  ItemIDList: PItemIDList;
  ShellMalloc: IMalloc;
  CurFrm: TForm;
begin
  Result := False;
  if not DirectoryExists(Directory) then
    Directory := '';
  FillChar(BrowseInfo, SizeOf(BrowseInfo), 0);
  if (ShGetMalloc(ShellMalloc) = S_OK) and (ShellMalloc <> nil) then
  begin
    Buffer := ShellMalloc.Alloc(MAX_PATH);
    try
      with BrowseInfo do
      begin
        CurFrm := Screen.ActiveForm;
        if Assigned(CurFrm) then
          hwndOwner := CurFrm.Handle
        else
          hwndOwner := Application.Handle;
        pidlRoot := nil;
        pszDisplayName := Buffer;
        lpszTitle := PChar(Caption);
        ulFlags := BIF_RETURNONLYFSDIRS or BIF_NEWDIALOGSTYLE or BIF_UAHINT;
        if Directory <> '' then
        begin
          lpfn := SelectDirCB;
          lParam := Integer(PChar(Directory));
        end;
      end;
      WindowList := DisableTaskWindows(0);
      try
        ItemIDList := ShBrowseForFolder(BrowseInfo);
      finally
        EnableTaskWindows(WindowList);
      end;
      Result :=  ItemIDList <> nil;
      if Result then
      begin
        ShGetPathFromIDList(ItemIDList, Buffer);
        ShellMalloc.Free(ItemIDList);
        Directory := Buffer;
      end;
    finally
      ShellMalloc.Free(Buffer);
    end;
  end;
end;

{ TMainFrom }

procedure TMainFrom.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TMainFrom.Button1Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := PdxDataDirEdt.Text;
  if SelectDirectory('Directorio de la Base de Datos Paradox', Dir) then
    UpdatePdxDataDirCtrls(Dir);
end;

procedure TMainFrom.FormCreate(Sender: TObject);
begin
  DestDirEdt.Text := ExtractFilePath(ParamStr(0)) + 'Data';
  with TRegistry.Create do
  try
     RootKey := HKEY_LOCAL_MACHINE;
     if OpenKey('SOFTWARE\HM Software\VClub', False) then
       UpdatePdxDataDirCtrls(ReadString('DataDir'));
  finally
    Free;
  end;
end;

procedure TMainFrom.UpdatePdxDataDirCtrls(const Dir: string);
var
  PdxDatabase: TDatabase;
  PdxTable: TTable;
  TableList: TStrings;
  C: Integer;
begin
  PdxDatabase := TDatabase.Create(Self);
  PdxTable := TTable.Create(Self);
  PdxTable.DatabaseName := sPdxDatabaseName;
  TableList := TStringList.Create;
  PdxTablesListView.Items.BeginUpdate;
  try
    PdxDatabase.DatabaseName := sPdxDatabaseName;
    PdxDatabase.DriverName := 'STANDARD';
    PdxDatabase.Params.Values['PATH'] := Dir;
    PdxDatabase.Connected := True;
    PdxDatabase.GetTableNames(TableList);
    if TableList.Count = 0 then
      raise Exception.Create('La base de datos seleccionada no contiene tablas');
    PdxTablesListView.Clear;  
    for C := 0 to TableList.Count - 1 do
      with PdxTablesListView.Items.Add do
      begin
        Caption := TableList[C];
        PdxTable.Close;
        PdxTable.TableName := Caption;
        PdxTable.Open;
        SubItems.Add(IntToStr(PdxTable.RecordCount));
      end;
  finally
    PdxTablesListView.Items.EndUpdate;
    TableList.Free;
    PdxTable.Free;
    PdxDatabase.Free;
  end;
  PdxDataDirEdt.Text := Dir;
end;

procedure TMainFrom.StatusMsg(const Msg: string);
begin
  StatusBar.SimpleText := Msg;
  Application.ProcessMessages;
end;

procedure TMainFrom.Button3Click(Sender: TObject);
begin
  try
    Button1.Enabled := False;
    Button2.Enabled := False;
    Button3.Enabled := False;
    Button4.Enabled := False;
    try
      with TPdx2SQLConverter.Create(PdxDataDirEdt.Text) do
      try
        OnExportRecord := ExportRecordHandler;
        OnExportTable := ExportTableHandler;
        if not DirectoryExists(DestDirEdt.Text) then
          ForceDirectories(DestDirEdt.Text);
        ExportDatabase(DestDirEdt.Text);
        StatusMsg('Listo!!!');
      finally
        Free;
      end;
    finally
      Button1.Enabled := True;
      Button2.Enabled := True;
      Button3.Enabled := True;
      Button4.Enabled := True;
    end;
  except
    StatusMsg('Error :(');
    raise;
  end;
end;

procedure TMainFrom.Button5Click(Sender: TObject);
begin
  ShowMessage(Caption + sLineBreak + '(c)2007 HM Software');
end;

procedure TMainFrom.ExportRecordHandler(Sender: TObject; const TableName: string;
  const RecNo, RecordCount: Integer; var SQLStatament: string);
begin
  StatusMsg(Format('Exportando registro: %d/%d de la tabla %s',
    [RecNo, RecordCount, TableName]));
end;

procedure TMainFrom.ExportTableHandler(Sender: TObject; const TableName: string;
  const TableIndex, TableCount: Integer);
begin
  StatusMsg('Exportando tabla: ' + TableName);
end;

procedure TMainFrom.Button2Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := DestDirEdt.Text;
  if SelectDirectory('Directorio destino', Dir) then
    DestDirEdt.Text := Dir;
end;

end.
