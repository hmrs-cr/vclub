unit VClubConsts;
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

{ $Id: VClubConsts.pas,v 1.3 2007/07/31 21:41:46 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Messages, Windows;

const
  HMAppInstCtrlClassName = 'THMInstCtrl_VCLUB-5';
  HMAppInstCtrlTitle = 'Control de instancias de HM VCLUB 5';
const
  // Un valor unico para que no hayan confictos a la hora de buscar esta ventana.
  sUpdateFormClassName = 'THMV5CUF-53730318fd87f096bc71fbc3ad2d51b9';
  sWaitFormClassName = 'THMVC5WF-7dbb265c3790121a812445455031abe1';


const
  HM_RESTAURAR = WM_USER + 6;
  HM_END_RESTORE_DATA = WM_USER + 7;
  HM_INIT_RESTORE_DATA = WM_USER + 8;
  HM_RESTORING_TABLE = WM_USER + 10;
  HM_ABORTAPP = WM_USER + 9;
  HM_CHECK_FOR_UPDATE = WM_USER + 11;
  HM_CLOSE_UPDATE_WINDOW = WM_USER + 12;
  HM_SHOW_UPDATE_WINDOW = WM_USER + 13;
  HM_CREATE_APF = WM_USER + 14;
  HM_CLOSE_WF = WM_USER + 15;
  HM_FREE_STARTMENU = WM_USER + 16;
  HM_VCLUB_HALT_QUERY = WM_USER + 17;

  // ID del WM_COPY data para pasar parametros entre instancias
  wmcopySecondInstCmds = 10383;
  wmcopyShowRestoreForm = 10384;

const
  VerMayor = '5';
  VerMinor = '0';
  VerRevision = '0';

  // Cambiar VerPreRelease a 0 siempre que se haga un lansamiento oficial.
  VerPreRelease = '1';
{$IF VerPreRelease > '0'}
  VerSpecial = ' PR ' + VerPreRelease;
  {$MESSAGE WARN 'Compilando con VerPreRelease > 0'}
{$ELSE}
  VerSpecial = '';
{$IFEND}

  NombreProd = 'HM VClub';
  Version = VerMayor + '.' + VerMinor + '.' + VerRevision + VerSpecial;
  CopyR = '© 2002-2007 Héctor Mauricio Rodríguez Segura';

{$IFDEF VCLUB_DEBUG}
  WebSite = 'http://localhost/';
{$ELSE}
  WebSite = 'http://vclub.sourceforge.net/';
{$ENDIF}
  DownloadURL = WebSite + 'download.php';
  UpdateURL = WebSite + 'update.php';
  ChangesURL = WebSite + 'changes.php';


  SignPunt = ['.', ':', '?' ,'!'];
  SC = ['-', '/'];

{$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}
  SCustomBuild = 'Video Centro San Ramón';
  SCustomBuildID = 'VCSR';
{$ELSE}
  {$IFDEF VCLUB_OFFICIAL_BUILD}
    SCustomBuild = 'Official Build';
    SCustomBuildID = 'OB';
  {$ELSE}
    // Escriba aqui el nombre de su Video Club
    SCustomBuild = 'Custom Build';
    SCustomBuildID = 'CB';
  {$ENDIF}
{$ENDIF}

implementation

end.
