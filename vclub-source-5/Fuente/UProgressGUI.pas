unit UProgressGUI;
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

{ $Id: UProgressGUI.pas,v 1.1 2007/07/02 17:50:45 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, PrintDBGrid;

type
  TProgresFrm = class(TForm)
    CancelBtn: TButton;
    ProgressBar: TProgressBar;
    procedure CancelBtnClick(Sender: TObject);
  private
    FWindowList: Pointer;
    FStartTickCount: Cardinal;
    FStartLapse: Cardinal;
    FCanceled: Boolean;
    procedure CancelAction; virtual;
  public
    property Canceled: Boolean read FCanceled write FCanceled;
    procedure EnableWindows(const Enable: boolean);
    procedure InitProgress(const Max: Integer = 100;
      const StartLapse: Cardinal = 600);
    procedure UpdateProgress;
    procedure EndProgress;
    constructor Create(AOwner: TComponent); override;
  end;

  TPrintProgresFrm = class(TProgresFrm)
  private
    FPrintDBGrid: TPrintDBGrid;
    procedure CancelAction; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

var
  ProgresFrm: TProgresFrm;
  PrintProgresFrm: TPrintProgresFrm;

procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
procedure UpdatePrintProgressForm;
procedure EndPrintProgressForm;
implementation

uses HMConsts;

{$R *.dfm}

procedure InitPrintProgressForm(PrintDBGrid: TPrintDBGrid);
begin
  if PrintProgresFrm <> nil then
    Exit;
  PrintProgresFrm := TPrintProgresFrm.Create(Application);
  PrintProgresFrm.InitProgress(PrintDBGrid.DataSet.RecordCount + 2);
  PrintProgresFrm.Caption := PrintProgresFrm.Caption + PrintDBGrid.Title;
  PrintProgresFrm.FPrintDBGrid := PrintDBGrid;
end;

procedure UpdatePrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;

  PrintProgresFrm.UpdateProgress;
end;

procedure EndPrintProgressForm;
begin
  if PrintProgresFrm = nil then
    Exit;
  PrintProgresFrm.EndProgress;
  FreeAndNil(PrintProgresFrm);
end;

procedure TProgresFrm.CancelBtnClick(Sender: TObject);
begin
  CancelAction;
end;

procedure TProgresFrm.CancelAction;
begin
  FCanceled := True;
end;

procedure TProgresFrm.EnableWindows(const Enable: boolean);
begin
  if Enable then
  begin
    if FWindowList <> nil then
      EnableTaskWindows(FWindowList);
  end else
    FWindowList := DisableTaskWindows(GetForegroundWindow);
end;

procedure TProgresFrm.EndProgress;
begin
  EnableWindows(True);
end;

procedure TProgresFrm.InitProgress(const Max: Integer = 100;
      const StartLapse: Cardinal = 600);
begin
  FStartTickCount := GetTickCount;
  EnableWindows(False);
  ProgressBar.Max := Max;
  FStartLapse := StartLapse;
end;

procedure TProgresFrm.UpdateProgress;
begin
  ProgressBar.Position := ProgressBar.Position + 1;
  if (GetTickCount - FStartTickCount) > FStartLapse then
  begin
    Show;
    Update;
  end;
  Application.ProcessMessages;
end;

constructor TProgresFrm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStartLapse := 600;
end;


{ TPrintProgresFrm }

procedure TPrintProgresFrm.CancelAction;
begin
  FPrintDBGrid.CancelPrint;
  inherited CancelAction;
end;


constructor TPrintProgresFrm.Create(AOwner: TComponent);
begin
  inherited Create(Aowner);
  Caption := sImprimiendo;
end;

end.
