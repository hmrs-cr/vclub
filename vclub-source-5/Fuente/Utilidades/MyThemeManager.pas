unit MyThemeManager;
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

{ $Id: MyThemeManager.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface
uses
  SysUtils, Controls, Forms, StdCtrls, ThemeMgr, ThemeMgrDB, NewGroupBox;

procedure InitThemeManager(Form: TForm);
implementation

type
  TMyThemeManagerDB = class(TThemeManagerDB)
  protected
    function DoAllowSubclassing(Control: TControl): Boolean; override;
  end;

{ TMyThemeManagerDB }

function TMyThemeManagerDB.DoAllowSubclassing(Control: TControl): Boolean;
begin
  Result := True;
  if (Control is TStaticText) {or (Control is TNewGroupBox) }then
    Result := False;
end;


{ *************************************************************************** }

var
  ThemeManage: TMyThemeManagerDB = nil;

procedure InitThemeManager(Form: TForm);
begin
  if ThemeManage = nil then
    ThemeManage := TMyThemeManagerDB.Create(nil);
  ThemeManage.CollectForms(Form);
end;

initialization
  { nada }
finalization
  try FreeAndNil(ThemeManage); except end;
end.
