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

{ $Id: VClubConsts.pas,v 1.1 2005/08/11 19:47:50 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Messages, Windows;

const
  // Estas se mantienen igual por compativilidad con versiones anteriores.
  HMAppInstCtrlClassName = 'THMInstCtrl_VCLUB2';
  HMAppInstCtrlTitle = 'Control de instancias de HM VCLUB 2.2';
const
  // Un valor unico para que no aigan confictos a la hora de buscar esta ventana.
  sUpdateFormClassName = 'THMVCUF-53730318fd87f096bc71fbc3ad2d51b9';
  sWaitFormClassName = 'THMVCWF-7dbb265c3790121a812445455031abe1';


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

  // ID del WM_COPY data para pasar parametros entre instancias
  wmcopySecondInstCmds = 10383;
  wmcopyShowRestoreForm = 10384;

const
  VerMayor = '4';
  VerMinor = '8';
  VerRevision = '0';

  // Cambiar VerPreRelease a 0 siempre que se haga un lansamiento oficial.
  VerPreRelease = '4';
{$IF VerPreRelease > '0'}
  VerSpecial = ' PR ' + VerPreRelease;
  {$MESSAGE WARN 'Compilando con VerPreRelease > 0'}
{$ELSE}
  VerSpecial = '';
{$IFEND}

  NombreProd = 'HM VClub';
  Version = VerMayor + '.' + VerMinor + '.' + VerRevision + VerSpecial;
  CopyR = '© 2002-2005 Héctor Mauricio Rodríguez Segura';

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
