unit UIStateForm;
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

{ $Id: UIStateForm.pas,v 1.4.2.1 2005/05/09 21:38:26 hm Exp $ }
interface

{$I Config.inc}

uses
  Windows, SysUtils, Messages, Classes, Graphics, Controls, Forms, Dialogs;

type
  TUIStateForm = class(TForm)
  private
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    procedure CMShowingChanged(var Message: TMessage); message CM_SHOWINGCHANGED;
  public
    constructor Create(AOwner: TComponent); override;
  end;

implementation

uses
{$IFDEF VCLUB_USE_THEME_MANAGER}
  MyThemeManager, 
{$ENDIF} HMUtils, UOpciones;

const
  WM_CHANGEUISTATE = $0127;
  UIS_SET = 1;
  UIS_CLEAR = 2;
  UIS_INITIALIZE = 3;
  UISF_HIDEFOCUS = $1;
  UISF_HIDEACCEL = $2;

procedure TUIStateForm.CMShowingChanged(var Message: TMessage);
begin
  if{$IFDEF VCLUB_USE_THEME_MANAGER}UseThemeManager and{$ENDIF}Showing then
    SendMessage(Handle, WM_CHANGEUISTATE, UIS_INITIALIZE, 0);
  inherited;
end;

procedure TUIStateForm.CMDialogKey(var Message: TCMDialogKey);
begin
{$IFDEF VCLUB_USE_THEME_MANAGER}
  if not UseThemeManager then
{$ENDIF}
    case Message.CharCode of
      VK_LEFT..VK_DOWN, VK_TAB:
        SendMessage(Handle, WM_CHANGEUISTATE, UIS_CLEAR or (UISF_HIDEFOCUS shl 16), 0);
      VK_MENU:
        SendMessage(Handle, WM_CHANGEUISTATE, UIS_CLEAR or ((UISF_HIDEFOCUS or UISF_HIDEACCEL) shl 16), 0);
    end;
  inherited;
end;

constructor TUIStateForm.Create(AOwner: TComponent);
begin
  inherited Create(AOWner);
{$IFDEF VCLUB_USE_THEME_MANAGER}
  if IsWinXP and UseThemeManager then
    InitThemeManager(Self);
{$ENDIF}
  FixXPToolBarButtons(Self);
end;

end.
