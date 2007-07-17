unit HMSplashScreen;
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

{ Splash Screen!!! }

{ $Id: HMSplashScreen.pas,v 1.1 2007/06/20 23:05:38 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Controls, StdCtrls, Graphics, Forms, ExtCtrls;

const
  HM_QUITARSPLASH = WM_USER + 66;

Var
  SplashFrm: TForm = nil;
  
procedure QuitarSplash(const WinHandle: HWND = 0);
procedure VerSplash(const Imagen: string = '');
implementation
uses
  HMRegistry, HMConsts;


Type
  TSplashFrm = Class(TForm)
  private
    FileName: String;
    Function CrearImagen: Boolean;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    Constructor Crear(Const Imagen: String);
  end;

Constructor TSplashFrm.Crear(Const Imagen: String);
Begin
  inherited CreateNew(Application);
  FileName := Imagen;
  AutoSize := True;
  BorderStyle := bsDialog;
  BorderWidth := 3;

  if not CrearImagen then
  Begin
    With TLabel.Create(Self) do
    Begin
      Parent := Self;
      Left := 2;
      Top := 2;
      Font.Style := [fsItalic, fsBold];
      Font.Name := 'Verdana';
      Font.Color := clWhite;
      Font.Height := -19;
      Caption := SLoad;
    end;
    With TLabel.Create(Self) do
    Begin
      Parent := Self;
      Left := 0;
      Top := 0;
      Transparent := True;
      Font.Style := [fsItalic, fsBold];
      Font.Name := 'Verdana';
      Font.Color := clBlack;
      Font.Height := -19;
      Caption := SLoad;
    end;
  end;
  Position := poScreenCenter;
end;

Function TSplashFrm.CrearImagen: Boolean;
Var
  Img: TImage;
Begin
  Result := False;

  if (FileName = '') or not FileExists(FileName) then
    FileName := ExtractFilePath(ParamStr(0)) + 'splash.jpg';
    
  if FileExists(FileName) then
  try
    Result := True;
    Img := TImage.Create(Self);
    with Img do
    begin
      Parent := Self;
      AutoSize := True;
      Picture.LoadFromFile(FileName);
    end;
  except
    Result := False;
    FreeAndNil(Img);
  end;
end;

procedure TSplashFrm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do Style := (Style OR WS_POPUP) AND NOT WS_DLGFRAME;
end;


procedure VerSplash(Const Imagen: String = '');
Begin
  if SplashFrm = nil then
    SplashFrm := TSplashFrm.Crear(Imagen);
  SplashFrm.Show;
  SplashFrm.Update;
end;


procedure QuitarSplash(const WinHandle: HWND = 0);
begin
  if SplashFrm = nil then Exit;
  if (WinHandle > 0) and IsWindow(WinHandle) then
  begin
    PostMessage(WinHandle, HM_QUITARSPLASH, 0, 0)
  end else
    FreeAndNil(SplashFrm);
end;

end.
 