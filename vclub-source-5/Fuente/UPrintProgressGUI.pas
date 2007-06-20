unit UPrintProgressGUI;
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

{ $Id: UPrintProgressGUI.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, PrintDBGrid;

type
  TPrintProgresFrm = class(TForm)
    Button1: TButton;
    ProgressBar: TProgressBar;
    procedure Button1Click(Sender: TObject);
  private
    FPrintDBGrid: TPrintDBGrid;
    FWindowList: Pointer;
    FStartTickCount: Cardinal;
  public
    procedure EnableWindows(const Enable: boolean);
  end;

var
  PrintProgresFrm: TPrintProgresFrm;

procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
procedure UpdatePrintProgressForm;
procedure EndPrintProgressForm;
implementation

{$R *.dfm}

procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
begin
  if PrintProgresFrm <> nil then
    Exit;
  PrintProgresFrm := TPrintProgresFrm.Create(Application);
  PrintProgresFrm.FStartTickCount := GetTickCount;
  PrintProgresFrm.EnableWindows(False);
  PrintProgresFrm.ProgressBar.Max := PrintDBGrid.DataSet.RecordCount + 2;
  PrintProgresFrm.Caption := PrintProgresFrm.Caption + PrintDBGrid.Title;
  PrintProgresFrm.FPrintDBGrid := PrintDBGrid;
end;

procedure UpdatePrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;

  PrintProgresFrm.ProgressBar.Position := PrintProgresFrm.ProgressBar.Position + 1;
  if (GetTickCount - PrintProgresFrm.FStartTickCount) > 600 then
  begin
    PrintProgresFrm.Show;
    PrintProgresFrm.Update;
  end;
  Application.ProcessMessages;
end;

procedure EndPrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;
  PrintProgresFrm.EnableWindows(True);
  FreeAndNil(PrintProgresFrm);
end;

procedure TPrintProgresFrm.Button1Click(Sender: TObject);
begin
  FPrintDBGrid.CancelPrint;
end;

procedure TPrintProgresFrm.EnableWindows(const Enable: boolean);
begin
  if Enable then
    EnableTaskWindows(FWindowList)
  else
    FWindowList := DisableTaskWindows(0);
end;

end.
