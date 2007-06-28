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

{ $Id: UModulo.pas,v 1.6 2007/06/26 19:36:38 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ZSqlProcessor, ZConnection, StdCtrls, ExtCtrls, ComCtrls, DB,
  DBTables, ZAbstractRODataset, ZAbstractDataset, ZAbstractTable, ZDataset;

type
  TMainFrom = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Button1: TButton;
    PdxTablesListBox: TListBox;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    SQLDBTypeComboBox: TComboBox;
    Label3: TLabel;
    PdxDataDirEdt: TEdit;
    Notebook: TNotebook;
    Label5: TLabel;
    HostNameEdit: TEdit;
    Label4: TLabel;
    UsuarioEdit: TEdit;
    Label7: TLabel;
    PassEdit: TEdit;
    Label8: TLabel;
    DBNameEdit: TEdit;
    Label6: TLabel;
    SQLiteFileNameEdit: TEdit;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    PdxTable: TTable;
    PdxDatabase: TDatabase;
    StatusBar: TStatusBar;
    SaveDialog: TSaveDialog;
    SQLProcessor: TZSQLProcessor;
    SQLConnection: TZConnection;
    procedure SQLDBTypeComboBoxChange(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    procedure UpdatePdxDataDirCtrls(const Dir: string);
    procedure StatusMsg(const Msg: string);
  public
    { Public declarations }
  end;

var
  MainFrom: TMainFrom;

implementation

uses
  ActiveX, ComObj, ShlObj, ShellAPI, Registry, CreateDB;

{$R *.dfm}

function MyFloat2Str(const F: Double): string;
var
  FormatSettings: TFormatSettings;
begin
  GetLocaleFormatSettings(GetThreadLocale, FormatSettings);
  FormatSettings.DecimalSeparator := '.';
  Result := Format('%f', [F], FormatSettings);
end;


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

const
  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = SSQLDateFormat + ' ' + SSQLTimeFormat;

function Date2SQLDate(const Date: TDate): string;
begin
  Result := FormatDateTime(SSQLDateFormat, Date);
end;

function Time2SQLTime(const Date: TTime): string;
begin
  Result := FormatDateTime(SSQLTimeFormat, Date);
end;

function DateTime2SQLDateTime(const Date: TDateTime): string;
begin
  Result := FormatDateTime(SSQLDateTimeFormat, Date);
end;

{ TMainFrom }

procedure TMainFrom.SQLDBTypeComboBoxChange(Sender: TObject);
begin
  Notebook.PageIndex := SQLDBTypeComboBox.ItemIndex;
end;

procedure TMainFrom.Button4Click(Sender: TObject);
begin
  Close;
end;

procedure TMainFrom.Button1Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := '';
  if SelectDirectory('Directorio de la Base de Datos Paradox', Dir) then
    UpdatePdxDataDirCtrls(Dir);
end;

procedure TMainFrom.FormCreate(Sender: TObject);
begin
  with TRegistry.Create do
  try
     RootKey := HKEY_LOCAL_MACHINE;
     if OpenKey('SOFTWARE\HM Software\VClub', False) then
       UpdatePdxDataDirCtrls(ReadString('DataDir'));
  finally
    Free;
  end;
  SQLDBTypeComboBoxChange(nil);
end;

procedure TMainFrom.UpdatePdxDataDirCtrls(const Dir: string);
var
  TableNames: TStringList;
  C: TVCTables;
  I: Integer;
begin
  PdxDataDirEdt.Text := Dir;
  PdxTablesListBox.Clear;
  PdxDatabase.Connected := False;
  PdxDatabase.Params.Values['PATH'] := PdxDataDirEdt.Text;
  PdxDatabase.Connected := True;

  TableNames := TStringList.Create;
  try
    PdxDatabase.GetTableNames(TableNames);
    for C := Low(TVCTables) to High(TVCTables) do
      if not TableNames.Find(VClubTableNames[C], I) then
        raise Exception.Create('La base de datos seleccionada no parese ser una base de datos de HM VClub');
    PdxTablesListBox.Items.Assign(TableNames);
  finally
   TableNames.Free;
  end;
end;

procedure TMainFrom.Button2Click(Sender: TObject);
begin
  if SaveDialog.Execute then
    SQLiteFileNameEdit.Text := SaveDialog.FileName;
end;

procedure TMainFrom.StatusMsg(const Msg: string);
begin
  StatusBar.SimpleText := Msg;
  Application.ProcessMessages;
end;

procedure TMainFrom.Button3Click(Sender: TObject);

   function PdxField2SQLField(PdxField: string): string;
   begin
     Result := PdxField;
     if SameText(PdxField, 'E-mail') then
       Result := 'Email'
     else if SameText(PdxField, 'Fecha de nacimiento') then
       Result := 'Nacimiento'
     else if SameText(PdxField, 'Actor principal') then
       Result := 'Actor'
     else if SameText(PdxField, 'Año') then
       Result := 'Ano';
   end;
var
  C, I: Integer;
  PdxField: TField;
  ColumnNames, ColumnValues,
  S, SQLScriptFileName: string;
  FileStream: TFileStream;
  DBCreator: TDBCreator;

  procedure WriteToFile(const S: string);
  begin
          FileStream.Write(PChar(S)^, Length(S));
  end;

begin
  Button1.Enabled := False;
  SQLDBTypeComboBox.Enabled := False;
  SQLiteFileNameEdit.Enabled := False;
  Button2.Enabled := False;
  HostNameEdit.Enabled := False;
  UsuarioEdit.Enabled := False;
  PassEdit.Enabled := False;
  DBNameEdit.Enabled := False;
  Button3.Enabled := False;
  try
    StatusMsg('Creando estructura de la Base de Datos...');
    try
      if SQLDBTypeComboBox.ItemIndex = 0 then
        DBCreator := TDBCreator.Create(dbeSQLite, SQLiteFileNameEdit.Text)
      else
        DBCreator := TDBCreator.Create(dbeMySQL, DBNameEdit.Text, HostNameEdit.Text,
          UsuarioEdit.Text, PassEdit.Text);
      try
        DBCreator.CreateDatabase;
        DBCreator.CreateTables;
        DBCreator.CreateTriggers;
      finally
        DBCreator.Free;
      end;
            
      SQLConnection.Disconnect;
      SQLConnection.Protocol := ZeozDriverNames[TDBEngine(SQLDBTypeComboBox.ItemIndex)];
      if SQLConnection.Protocol = ZeozDriverNames[dbeSQLite] then
        SQLConnection.Database := SQLiteFileNameEdit.Text
      else
        SQLConnection.Database := DBNameEdit.Text;
      SQLConnection.Connect;

      for C := 0 to PdxTablesListBox.Items.Count - 1 do
      begin
        StatusMsg('Exportando ' + PdxTablesListBox.Items[C] + '...');

        PdxTable.Close;
        PdxTable.TableName := PdxTablesListBox.Items[C];
        PdxTable.Open;

        ColumnNames := '';
        for I := 0 to PdxTable.FieldCount - 1 do
        begin
          ColumnNames := ColumnNames + PdxField2SQLField(PdxTable.Fields[I].FieldName);
          if I < PdxTable.FieldCount - 1 then
            ColumnNames := ColumnNames + ', ';
        end;


        SQLScriptFileName := ExtractFilePath(ParamStr(0)) + 'Data\' + PdxTable.TableName + '.sql';
        ForceDirectories(ExtractFileDir(SQLScriptFileName));
        FileStream := TFileStream.Create(SQLScriptFileName, fmCreate);
        WriteToFile('BEGIN;');
        try
          PdxTable.First;
          while not PdxTable.Eof do
          begin
            StatusMsg('Exportando ' + PdxTablesListBox.Items[C] + '... ' +
              IntToStr(PdxTable.RecNo) + '/' + IntToStr(PdxTable.RecordCount));

            ColumnValues := '';
            for I := 0 to PdxTable.FieldCount - 1 do
            begin
                PdxField := PdxTable.Fields[I];
                if PdxField.IsNull then
                  ColumnValues := ColumnValues + 'NULL'
                else
                case PdxField.DataType of
                  ftFloat, ftCurrency: ColumnValues := ColumnValues + Format('''%s''', [MyFloat2Str(PdxField.AsFloat)]);
                  ftBoolean:
                     if PdxField.AsBoolean then
                       ColumnValues := ColumnValues +  '''Y'''
                     else
                       ColumnValues := ColumnValues +  '''N''';
                  ftDate:
                    ColumnValues := ColumnValues + Format('''%s''', [Date2SQLDate(PdxField.AsDateTime)]);
                  ftTime:
                    ColumnValues := ColumnValues + Format('''%s''', [Time2SQLTime(PdxField.AsDateTime)]);
                  ftDateTime, ftTimeStamp:
                    ColumnValues := ColumnValues + Format('''%s''', [DateTime2SQLDateTime(PdxField.AsDateTime)]);
                else
                  ColumnValues:= ColumnValues + Format('''%s''',
                    [StringReplace(PdxField.AsString, '''', '''''', [rfReplaceAll])]);
                end;
                if I < PdxTable.FieldCount - 1 then
                 ColumnValues := ColumnValues + ', ';
            end;

            S := Format('INSERT INTO %s (%s) VALUES(%s);',
              [ChangeFileExt(PdxTable.TableName, ''), ColumnNames, ColumnValues]) + sLineBreak;
            WriteToFile(S);

            PdxTable.Next;
          end;
        finally
          WriteToFile('COMMIT;');
          FileStream.Free;
        end;
        PdxTable.Close;

        StatusMsg('Cargando datos en la tabla ' + PdxTablesListBox.Items[C] + '... ');
        SQLProcessor.LoadFromFile(SQLScriptFileName);
        SQLProcessor.Execute;
      end;
      StatusMsg('Listo!!!!');
    except
      StatusMsg('Error :(');
      raise;
    end;
  finally
    Button1.Enabled := True;
    SQLDBTypeComboBox.Enabled := True;
    SQLiteFileNameEdit.Enabled := True;
    Button2.Enabled := True;
    HostNameEdit.Enabled := True;
    UsuarioEdit.Enabled := True;
    PassEdit.Enabled := True;
    DBNameEdit.Enabled := True;
    Button3.Enabled := True;
  end;
end;

procedure TMainFrom.Button5Click(Sender: TObject);
begin
  ShowMessage(Caption + sLineBreak + '(c)2007 HM Software');
end;

end.
