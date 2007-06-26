unit UMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ZSqlProcessor, ZConnection, StdCtrls, ExtCtrls, ComCtrls, DB,
  DBTables;

type
  TMainFrom = class(TForm)
    SQLConnection: TZConnection;
    SQLProcessorCreate: TZSQLProcessor;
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
    Edit1: TEdit;
    Label4: TLabel;
    Edit3: TEdit;
    Label7: TLabel;
    Edit2: TEdit;
    Label8: TLabel;
    Edit4: TEdit;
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
    SQLProcessorInsert: TZSQLProcessor;
    Button6: TButton;
    procedure SQLDBTypeComboBoxChange(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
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
  ActiveX, ComObj, ShlObj, ShellAPI, Registry, Unit1;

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





procedure TMainFrom.SQLDBTypeComboBoxChange(Sender: TObject);
begin
  Notebook.PageIndex := SQLDBTypeComboBox.ItemIndex;
  SQLConnection.Disconnect;
  case SQLDBTypeComboBox.ItemIndex of
    0: SQLConnection.Protocol := 'sqlite-3';
    1: SQLConnection.Protocol := 'mysql-5';
  end;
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
  if SelectDirectory('Directorio de la BAse de Datos Paradox', Dir) then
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
begin
  PdxDataDirEdt.Text := Dir;
  PdxTablesListBox.Clear;
  PdxDatabase.Connected := False;
  PdxDatabase.Params.Values['PATH'] := PdxDataDirEdt.Text;
  PdxDatabase.Connected := True;
  PdxDatabase.GetTableNames(PdxTablesListBox.Items);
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
var
  C, I: Integer;
  SQLStatament, ColumnNames, ColumnValues: string;
  Field: TField;
  ScriptFileName: string;
  ScriptFile: TFileStream;
begin
  case SQLDBTypeComboBox.ItemIndex of
    0:
      begin
        StatusMsg('Creando estructura de la Base de Datos...');
        // Se crea un archivo basio
        SQLConnection.Disconnect;
        with TFileStream.Create(SQLiteFileNameEdit.Text, fmCreate) do try finally Free; end;
        SQLConnection.Protocol := 'sqlite-3';
        SQLConnection.Database := SQLiteFileNameEdit.Text;
        SQLConnection.Connect;
        SQLProcessorCreate.Execute;


        for C := 0 to PdxTablesListBox.Items.Count - 1 do
        begin
          StatusMsg('Exportando ' + PdxTablesListBox.Items[C] + '...');
          PdxTable.Close;
          PdxTable.TableName := PdxTablesListBox.Items[C];
          PdxTable.Open;

          ColumnNames := '';
          for I := 0 to PdxTable.FieldCount - 1 do
          begin
            Field := PdxTable.Fields[I];
            ColumnNames := ColumnNames + Field.FieldName;
            if I <> PdxTable.FieldCount - 1 then
              ColumnNames := ColumnNames + ', ';
          end;

          SQLProcessorInsert.Script.Clear;

          ScriptFileName := ExtractFilePath(ParamStr(0)) + PdxTable.TableName + '.sql';
          ScriptFile := TFileStream.Create(ScriptFileName, fmCreate);
          try
            PdxTable.First;
            while not PdxTable.Eof do
            begin
              StatusMsg('Exportando ' + PdxTablesListBox.Items[C] + '... ' +
                IntToStr(PdxTable.RecNo) + '/' + IntToStr(PdxTable.RecordCount));
              ColumnValues := '';
              for I := 0 to PdxTable.FieldCount - 1 do
              begin
                Field := PdxTable.Fields[I];
                case Field.DataType of
                  ftSmallint, ftInteger, ftWord,
                  ftLargeint:
                    ColumnValues := ColumnValues + Format('%d', [Field.AsInteger]);
                  ftFloat, ftCurrency:
                    ColumnValues := ColumnValues + MyFloat2Str(Field.AsFloat);
                  ftBoolean:
                    if Field.AsBoolean then
                      ColumnValues := ColumnValues + '''Y'''
                    else
                      ColumnValues := ColumnValues + '''N''';
                  ftDate:
                    ColumnValues := ColumnValues + Format('''%s''', [Date2SQLDate(Field.AsDateTime)]);
                  ftTime:
                    ColumnValues := ColumnValues + Format('''%s''', [Time2SQLTime(Field.AsDateTime)]);
                  ftDateTime, ftTimeStamp:
                    ColumnValues := ColumnValues + Format('''%s''', [DateTime2SQLDateTime(Field.AsDateTime)]);
                else
                  ColumnValues := ColumnValues + StringReplace(Format('''%s''', [Trim(Field.AsString)]), sLineBreak, '\n', [rfReplaceAll, rfIgnoreCase]);
                end;

                if I <> PdxTable.FieldCount - 1 then
                  ColumnValues := ColumnValues + ', ';
               end;

              SQLStatament := Format('INSERT INTO %s (%s) VALUES(%s);',
                [ChangeFileExt(PdxTable.TableName, ''), ColumnNames, ColumnValues]) + sLineBreak;
              ScriptFile.Write(PChar(SQLStatament)^, Length(SQLStatament));
              PdxTable.Next;
            end;
            PdxTable.Close;
          finally
            ScriptFile.Free;
          end;
          StatusMsg('Cargando script...' + PdxTAble.TableName);
          SQLProcessorInsert.LoadFromFile(ScriptFileName);
          SQLProcessorInsert.Execute;
        end;
      end;
    1:
      begin
        { TODO : Implementar }
      end;
  end;
end;

procedure TMainFrom.Button6Click(Sender: TObject);
begin
  Form1.Memo1.Lines.Assign(SQLProcessorInsert.Script);
  Form1.Show;
end;

end.
