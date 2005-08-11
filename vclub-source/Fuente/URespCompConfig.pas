unit URespCompConfig;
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

{ GUI para configurar opciones avanzadas del compilador de respaldos }

{ $Id: URespCompConfig.pas,v 1.3.2.1 2005/05/09 21:38:28 hm Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, UIStateForm;

type
  TRespCompConfigFrm = class(TUIStateForm)
    CompEdt: TEdit;
    Label1: TStaticText;
    Button1: TButton;
    CmdLineEdt: TEdit;
    Label2: TStaticText;
    Button2: TButton;
    Button3: TButton;
    OpenDlg: TOpenDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  RespCompConfigFrm: TRespCompConfigFrm;

implementation

uses UCopia, UOpciones, HMUtils, HMConsts, HMRegistry;

{$R *.DFM}

procedure TRespCompConfigFrm.FormCreate(Sender: TObject);
begin
  CompEdt.Text := Reg.ReadString(SRespCompiler, VClubExePath + 'backuper.exe');
  CmdLineEdt.Text := Reg.ReadString(SRespParams, SDefaultRespCmd);
end;

procedure TRespCompConfigFrm.FormDestroy(Sender: TObject);
begin
  if ModalResult = mrOK then
  begin
    Reg.WriteString(SRespCompiler, CompEdt.Text);
    Reg.WriteString(SRespParams, CmdLineEdt.Text);
  end;
end;

procedure TRespCompConfigFrm.Button1Click(Sender: TObject);
begin
  OpenDlg.InitialDir := ExtractFileDir(CompEdt.Text);
  OpenDlg.FileName := ExtractFileName(CompEdt.Text);
  if OpenDlg.Execute then
    CompEdt.Text := OpenDlg.FileName;
end;

end.
