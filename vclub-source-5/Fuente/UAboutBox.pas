unit UAboutBox;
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

{ Dialogo de Acerca de..}

{ $Id: UAboutBox.pas,v 1.6 2007/07/10 02:57:15 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, jpeg;

type
  TAboutBoxFrm = class(TForm)
    ExeLbl: TLabel;
    DataDirLbl: TLabel;
    Bevel3: TBevel;
    Button1: TButton;
    Bevel4: TBevel;
    Bevel5: TBevel;
    WorkDirLbl: TLabel;
    Label1: TLabel;
    Panel1: TPanel;
    IconImg: TImage;
    Bevel1: TBevel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Bevel2: TBevel;
    Bevel7: TBevel;
    Label9: TLabel;
    Label10: TLabel;
    Label8: TLabel;
    Memo1: TMemo;
    DonateImg: TImage;
    procedure Label9Click(Sender: TObject);
    procedure Label10Click(Sender: TObject);
    procedure DonateImgClick(Sender: TObject);
    procedure HighLightLabel(Sender: TObject);
    procedure Label9MouseLeave(Sender: TObject);
  private
    FShowHint: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

const
  LitleClientHeight = 160;

implementation

uses UPrinsipal, HMUtils, UModulo, UOpciones, HMConsts, ShellAPI,
  VClubConsts, CreateDB;

{$R *.DFM}

{ TAboutBoxFrm }

constructor TAboutBoxFrm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Caption := 'About ' + NombreProd + ' ' + Version;
  Label3.Caption := NombreProd + ' ' + Version;
  Label2.Caption := LAbel3.Caption;
  Label4.Caption := CopyR;
  IconImg.Picture.Icon := Application.Icon;
  Label1.Caption := SCustomBuild;

  if FindCmdLineSwitch('ablch') then
  begin
    ClientHeight := LitleClientHeight;
    Memo1.Visible := False;
    Exit;
  end;

  Label10.Caption := WebSite;
  ExeLbl.Hint := ParamStr(0);
  ExeLbl.Caption := SEnEjecucion + ExeLbl.Hint;
  if Modulo.FDBEngineEmbeded then
    DataDirLbl.Hint := Format(sMySQLEmbeddedDir, [Modulo.DatabaseDirectory,
      Modulo.DBConnection.Database])
  else
    DataDirLbl.Hint := Format(SMySQLDataDir, [Modulo.DBConnection.HostName,
      Modulo.DBConnection.User, Modulo.DBConnection.Database]);
  DataDirLbl.Caption := SDataDir + DataDirLbl.Hint;
  WorkDirLbl.Hint := VClubWorkPath;
  WorkDirLbl.Caption := SWorkDir + WorkDirLbl.Hint;
  FShowHint := Application.ShowHint;
  Application.ShowHint := True;
end;

destructor TAboutBoxFrm.Destroy;
begin
  Application.ShowHint := FShowHint;
  inherited Destroy;
end;

procedure TAboutBoxFrm.Label9Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(ExtractFilePath(ParamStr(0)) + 'Licencia.txt'),
    nil, nil, SW_NORMAL);
end;

procedure TAboutBoxFrm.Label10Click(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(Label10.Caption),
    nil, nil, SW_NORMAL);
end;

procedure TAboutBoxFrm.DonateImgClick(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(DonateImg.Hint), nil, nil, SW_NORMAL);
end;

procedure TAboutBoxFrm.HighLightLabel(Sender: TObject);
begin
  TLabel(Sender).Font.Color :=clRed;//Style := [];
end;

procedure TAboutBoxFrm.Label9MouseLeave(Sender: TObject);
begin
  TLabel(Sender).Font.Color := clBlue; //Style := [fsUnderline];
end;

end.
