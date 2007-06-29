unit UDebugFrm;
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

{ $Id: UDebugFrm.pas,v 1.1 2007/06/20 23:05:29 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, NewGroupBox, ComCtrls;

type
  TDebugFrm = class(TForm)
    NewGroupBox1: TNewGroupBox;
    NewGroupBox2: TNewGroupBox;
    Panel1: TPanel;
    SysInfoEdt: TMemo;
    ExceptLogEdt: TRichEdit;
    GuardarDlg: TSaveDialog;
    Bevel2: TBevel;
    Bevel1: TBevel;
    Bevel3: TBevel;
    Bevel4: TBevel;
    Bevel5: TBevel;
    Bevel6: TBevel;
    Bevel7: TBevel;
    Bevel8: TBevel;
    Bevel9: TBevel;
    Panel2: TPanel;
    Button3: TButton;
    Button4: TButton;
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormResize(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DebugFrm: TDebugFrm;

procedure ShowDebugForm;
implementation

uses HMUtils, ExceptionHandler, VClubConsts;

{$R *.DFM}

procedure ShowDebugForm;
begin
  DebugFrm := TDebugFrm.Create(Application);
  try
    DebugFrm.ShowModal;
  finally
    FreeAndNil(DebugFrm);
  end;
end;

procedure TDebugFrm.FormCreate(Sender: TObject);
var
  FileName: string;
begin
  FileName := TempFileName(VClubTempDir);
  WriteSystemInfo(FileName);
  SysInfoEdt.Lines.LoadFromFile(FileName);
  if FileExists(ExceptionLogFileName) then
    ExceptLogEdt.Lines.LoadFromFile(ExceptionLogFileName);
  DeleteFile(FileName);
  Caption := Caption + ' - ' + NombreProd + ' ' + Version;
end;

procedure TDebugFrm.Button2Click(Sender: TObject);
begin
  if GuardarDlg.Execute then
  with TStringList.Create do
  try
    AddStrings(SysInfoEdt.Lines);
    Add(' ');
    Add('[ExceptionLog]');
    AddStrings(ExceptLogEdt.Lines);
    SaveToFile(GuardarDlg.FileName);
  finally
    Free;
  end;
end;

procedure TDebugFrm.FormResize(Sender: TObject);
begin                             
  NewGroupBox1.Height := (ClientHeight div 2) - 16;
end;

end.
