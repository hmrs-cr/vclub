unit XOpciones;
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

{ Obciones avanzadas y escondidas}

{ $Id: XOpciones.pas,v 1.7.2.2 2005/05/09 21:38:30 hm Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UIStateForm, NewGroupBox, StdCtrls;

type
  TXOpcionesFrm = class(TUIStateForm)
    NewGroupBox1: TNewGroupBox;
    StaticText1: TStaticText;
    DataDirEdt: TEdit;
    Button2: TButton;
    StaticText2: TStaticText;
    DemoDataDirEdt: TEdit;
    Button3: TButton;
    StaticText4: TStaticText;
    NetDirEdt: TEdit;
    Button5: TButton;
    SaveBtn: TButton;
    StaticText6: TStaticText;
    WorkDirEdt: TEdit;
    Button1: TButton;
    CancelarBtn: TButton;
    StaticText5: TStaticText;
    BackupDirEdt: TEdit;
    Button4: TButton;
    SaveMoveBtn: TButton;
    procedure FormCreate(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure SaveMoveBtnClick(Sender: TObject);
    procedure WorkDirEdtChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  XOpcionesFrm: TXOpcionesFrm;

procedure ShowXOptions;
implementation

uses UModulo, HMUtils, UOpciones, ShellAPI, USeguridad, UPrinsipal,
  PermUtils, ExceptionHandler, HMConsts, HMRegistry;

{$R *.DFM}

procedure ShowXOptions;
begin
  if not IsAdminLoggedOn then
  begin
    ErrorDlg(SNoAdmin);
    Exit;
  end;

  with TXOpcionesFrm.Create(Application) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TXOpcionesFrm.FormCreate(Sender: TObject);
begin
  DataDirEdt.Text := ReadXOption(SDataDir, VClubWorkPath + 'Data');
  DemoDataDirEdt.Text := ReadXOption(SDemoDataDir,  VClubWorkPath + 'DemoData');
  BackupDirEdt.Text := ReadXOption(SBackUpDir, VClubWorkPath + 'Respaldo');
  WorkDirEdt.Text := VClubWorkPath;
  NetDirEdt.Text := ReadXOption(SNetFileDir, '');

  DataDirEdt.Modified := False;
  DemoDataDirEdt.Modified := False;
  BackupDirEdt.Modified := False;
end;

procedure TXOpcionesFrm.SaveBtnClick(Sender: TObject);
begin
  WriteXOption(SDataDir, DataDirEdt.Text);
  WriteXOption(SDemoDataDir, DemoDataDirEdt.Text);
  WriteXOption(SOWorkDir, WorkDirEdt.Text);
  WriteXOption(SNetFileDir, NetDirEdt.Text);
  WriteXOption(SBackUpDir, BackupDirEdt.Text);
end;

procedure TXOpcionesFrm.Button2Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := DataDirEdt.Text;
  if SelectDirectory('', Dir) then
    DataDirEdt.Text := Dir;
end;

procedure TXOpcionesFrm.Button3Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := DemoDataDirEdt.Text;
  if SelectDirectory('', Dir) then
    DemoDataDirEdt.Text := Dir;
end;

procedure TXOpcionesFrm.Button1Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := WorkDirEdt.Text;
  if SelectDirectory('', Dir) then
    WorkDirEdt.Text := Dir;
end;

procedure TXOpcionesFrm.Button5Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := NetDirEdt.Text;
  if SelectDirectory('', Dir) then
    NetDirEdt.Text := Dir;
end;

procedure TXOpcionesFrm.Button4Click(Sender: TObject);
var
  Dir: string;
begin
  Dir := BackupDirEdt.Text;
  if SelectDirectory('', Dir) then
    BackupDirEdt.Text := Dir;
end;

procedure TXOpcionesFrm.SaveMoveBtnClick(Sender: TObject);

   function MyMoveFile(const From, _To: String): Boolean;
   begin
     Result := (not SameText(From, _To)) and FileOperation(From, _To, FO_COPY) and
       FileOperation(From, '', FO_DELETE, FOF_NOCONFIRMATION);
   end;

begin
  Screen.Cursor := crHourGlass;
  try
    MyMoveFile(ReadXOption(SDataDir, VClubWorkPath + 'Data'),  DataDirEdt.Text);
    MyMoveFile(ReadXOption(SDemoDataDir,  VClubWorkPath + 'DemoData'), DemoDataDirEdt.Text);
    MyMoveFile(ReadXOption(SBackUpDir, VClubWorkPath + 'Respaldo'), BackupDirEdt.Text);

    if not FileExists(KeysFileName) then
      SaveSequirityOptions;

    if FileExists(KeysFileName) then
      MyMoveFile(KeysFileName, IncludeTrailingPathDelimiter(WorkDirEdt.Text) +
         ExtractFileName(KeysFileName));


    if not FileExists(ExceptionLogFileName) then
      CreateExceptionLogFile;
           
    if FileExists(ExceptionLogFileName) then
      MyMoveFile(ExceptionLogFileName, IncludeTrailingPathDelimiter(WorkDirEdt.Text) +
         ExtractFileName(ExceptionLogFileName));

    if IsWinNT then
    begin
      SetFileACL(DataDirEdt.Text, SPermUserModify);
      SetFileACL(DemoDataDirEdt.Text, SPermUserModify);
      SetFileACL(BackupDirEdt.Text, SPermUserModify);
      SetFileACL(IncludeTrailingPathDelimiter(WorkDirEdt.Text) +
         ExtractFileName(KeysFileName), SPermUserModify);
      SetFileACL(IncludeTrailingPathDelimiter(WorkDirEdt.Text) +
         ExtractFileName(ExceptionLogFileName), SPermUserModify);
    end;

    SaveBtn.Click;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TXOpcionesFrm.WorkDirEdtChange(Sender: TObject);
begin
    if not DataDirEdt.Modified then
    begin
      DataDirEdt.Text := IncludeTrailingPathDelimiter(WorkDirEdt.Text) + 'Data';
      DataDirEdt.Modified := False;
    end;
    if not DemoDataDirEdt.Modified then
    begin
      DemoDataDirEdt.Text := IncludeTrailingPathDelimiter(WorkDirEdt.Text) + 'DemoData';
      DemoDataDirEdt.Modified := False;
    end;
    if not BackupDirEdt.Modified then
    begin
      BackupDirEdt.Text := IncludeTrailingPathDelimiter(WorkDirEdt.Text) + 'Respaldo';
      BackupDirEdt.Modified := False;
    end;
end;

end.
