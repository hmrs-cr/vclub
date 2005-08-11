unit UWaitFrm;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2005  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{ Ventana de espera }

{ $Id: UWaitFrm.pas,v 1.2.2.2 2005/05/09 21:38:29 hm Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, NewGroupBox, ExtCtrls, UIStateForm, VClubConsts;

type
  TWaitFrm = class(TUIStateForm)
    NewGroupBox1: TNewGroupBox;
    Label1: TStaticText;
    Label2: TStaticText;
    Image1: TImage;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  private
    procedure HMCloseWF(var Msg: TMessage); message HM_CLOSE_WF;
  public
    { Public declarations }
  end;

var
  WaitFrm: TWaitFrm;

procedure InitWaitForm(const Caption, Label1Caption, IconResName: string);
procedure UpdateWaitForm(const Msg: string);
procedure EndWaitForm;
implementation

{$R *.DFM}


procedure InitWaitForm(const Caption, Label1Caption, IconResName: string);
begin
  if WaitFrm <> nil then Exit;
  WaitFrm := TWaitFrm.Create(Application);
  WaitFrm.Caption := Caption;
  WaitFrm.Label1.Caption := Label1Caption;
  if IconResName <> '' then
    WaitFrm.Image1.Picture.Icon.Handle := LoadIcon(HInstance, PChar(IconResName));
  WaitFrm.Show;
end;

procedure UpdateWaitForm(const Msg: string);
begin
  if WaitFrm = nil then Exit;
  WaitFrm.Label2.Caption := Msg;
  WaitFrm.Update;
end;

procedure EndWaitForm;
begin
  if WaitFrm = nil then Exit;
  WaitFrm.Hide;
  WaitFrm.Close;
  FreeAndNil(WaitFrm);
end;

{ TWaitFrm }

procedure TWaitFrm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.WinClassName := sWaitFormClassName;
end;

procedure TWaitFrm.HMCloseWF(var Msg: TMessage);
begin
  Application.Terminate;
end;

procedure CloseBanner;
var
  BannerHandle: HWND;
begin
  BannerHandle := FindWindow(sWaitFormClassName, nil);
  if IsWindow(BannerHandle) then
    SendMessage(BannerHandle, HM_CLOSE_WF, 0, 0);
end;

initialization
  if FindCmdLineSwitch('CloseBanner') then
    CloseBanner;
end.
