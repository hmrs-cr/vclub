/*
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
*/

; $Id: source.nsi,v 1.1 2005/08/11 19:47:49 ranametal Exp $

!include "Config.nsh"
!include "MUI.nsh"

!ifndef NO_UPX
  !packhdr tmpexe.tmp "UPX --best -q --compress-icons=0 tmpexe.tmp"
!endif

!define MUI_ICON "..\Recursos\insticon.ico"

; Paginas ------------------------------
!insertmacro MUI_PAGE_LICENSE "..\..\gpl.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES

; Idioma ---
!insertmacro MUI_LANGUAGE "Spanish"

Name "${NOMBREPROD} ${VERSION} - Código fuente"
OutFile "..\..\Instalador\${SOURCE_EXE_NAME}"
InstallDir "$DOCUMENTS\${SOURCE_INSTDIR}"
ShowInstDetails show
AutoCloseWindow true

Function .onInit
  IfSilent 0 +2
    StrCpy $INSTDIR "$EXEDIR\${SOURCE_INSTDIR}"
FunctionEnd

Section
  SetOutPath "$INSTDIR"
  File "..\..\Licencia.txt"
  File "..\..\gpl.txt"
  File "..\..\Vc2.hlp"
  File "..\..\Vc2.cnt"
  
  SetOutPath "$INSTDIR\DemoData"
  File "..\..\DemoData\*.*"
  
  SetOutPath "$INSTDIR\Consultas"
  File "..\..\Consultas\Caras.vcq"
  File "..\..\Consultas\Agotado.vcq"
  File "..\..\Consultas\Generos.vcq"
  File "..\..\Consultas\Populares.vcq"
  File "..\..\Consultas\GenerosPop.vcq"
  File "..\..\Consultas\Activos.vcq"

  SetOutPath "$INSTDIR\Fuente"
  File /r ..\*.dpr
  File /r ..\*.dpk
  File /r ..\*.pas
  File /r ..\*.dfm
  File /r ..\*.cfg
  File /r ..\*.dof
  File /r ..\*.rc
  File /r ..\*.bat
  File /r ..\*.txt
  File /r ..\*.nsi
  File /r ..\*.nsh
  File /r ..\*.ini
  File /r ..\*.ico
  File /r ..\*.bmp
  File /r ..\*.res

  SetOutPath "$INSTDIR\Fuente\Utilidades"
  File ..\Utilidades\Config-distro.inc
  CopyFiles /SILENT "$INSTDIR\Fuente\Utilidades\Config-distro.inc" "$INSTDIR\Fuente\Utilidades\Config.inc"
  
  CopyFiles /SILENT "$INSTDIR\Fuente\README.txt" "$INSTDIR\Leame.txt"
  
  CreateDirectory "$INSTDIR\Data"
  CreateDirectory "$INSTDIR\Instalador"
  
  IfSilent +2
    ExecShell open "$INSTDIR"
SectionEnd
