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

; $Id: Reconstructor.nsi,v 1.1 2005/08/11 19:47:50 ranametal Exp $

; !define USE_MODER_UI


!ifndef NO_UPX
  !packhdr tmpexe.tmp "UPX --best -q --compress-icons=0 tmpexe.tmp"
!endif

!ifdef USE_MODER_UI
  !include "MUI.nsh"
  !define MUI_ICON "INSTICON.ICO"

  !insertmacro MUI_PAGE_WELCOME
  !insertmacro MUI_PAGE_INSTFILES
  
  !insertmacro MUI_LANGUAGE "Spanish"
!endif

Name "Reconstructor de la Base de Datos de HM VClub"
BrandingText " "
Caption "$(^Name)"
OutFile "..\..\Reconstructor.exe"
ShowInstDetails show

!ifndef USE_MODER_UI
  Icon "rebuilder.ICO"
  LoadLanguageFile "${NSISDIR}\Contrib\Language files\Spanish.nlf"
!endif

InstallDir NOINSTALADO
InstallDirRegKey  HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\VClub2.exe" ""

var DATA_DIR
var BACKUP_DIR
var AC

Function HaltIfVClubRunning
  FindWindow $3 "THMInstCtrl_VCLUB2" "Control de instancias de HM VCLUB 2.2"
  IsWindow $3 0 +3
    MessageBox MB_OK|MB_ICONEXCLAMATION "Antes de reconstruir la Base de Datos debe cerrar VClub."
    Abort
FunctionEnd

Function .onInit
  IfFileExists "$EXEDIR\VClub2.exe" 0 search_exe
    StrCpy $INSTDIR $EXEDIR
    Goto start

search_exe:
  IfFileExists "$INSTDIR\VClub2.exe" start
    MessageBox MB_ICONEXCLAMATION|MB_OK "No se puede reconstruir la Base de Datos de VClub porque aparentemente no está instalado en su PC."
    Abort

start:

  !define CMD_LENGTH 3
  StrCpy $AC $CMDLINE ${CMD_LENGTH} -${CMD_LENGTH}

  StrCpy $R5 "1" ; <-- Bandera para saber si se debe respaldar la base de datos
  ReadRegStr $DATA_DIR HKLM "SOFTWARE\HM Software\VClub" "DataDir"
  IfErrors +2
  IfFileExists "$DATA_DIR\*.*" +4
    StrCpy  $DATA_DIR "$INSTDIR\Data"
    IfFileExists "$DATA_DIR\*.*" +2
    StrCpy $R5 "0" ; <-- Bandera para saber si se debe respaldar la base de datos

  StrCmp $AC '/ac' +2
    Call HaltIfVClubRunning
    
!ifndef USE_MODER_UI
  StrCmp $AC '/ac' +4
  IfSilent +3
    MessageBox MB_YESNO|MB_DEFBUTTON2|MB_ICONEXCLAMATION "ATENCION: Esta a punto de reconstruir la Base de Datos de HM VClub, esta es una operación que solamente se debe realizar cuando los archivos de la Base de Datos se encuentren corruptos y causen el malfuncionamiento del programa o este no se pueda ejecutar del todo.$\n$\nConfirme que desea continuar:" IDYES +2
      Abort
!endif
FunctionEnd

Function MyDetailPrint
  Pop $R2
  SetDetailsPrint both
  DetailPrint "$R2"
  SetDetailsPrint lastused
FunctionEnd

!macro MY_DETAILPRINT MESSAGE
  Push "${MESSAGE}"
  Call MyDetailPrint
!macroend

Function HaltIfErrors
  Pop $R0
  IfErrors 0 function_end
    StrCmp $R0 "" +2
      !insertmacro MY_DETAILPRINT "ERROR: $R0"
      Abort
function_end:
FunctionEnd

!macro HALT_IF_ERRORS MESSAGE
  Push "${MESSAGE}"
  Call HaltIfErrors
!macroend

; Copia la base de datos actual al directorio temporal para no perder datos
; al reconstruirla.
Function BackupDB
  SetDetailsPrint none
  !insertmacro MY_DETAILPRINT "Respaldando base de datos actual."
  
  GetTempFileName $BACKUP_DIR
  !insertmacro HALT_IF_ERRORS "No se pudo obtener el directorio temporal."
  Delete /REBOOTOK $BACKUP_DIR
  StrCpy $BACKUP_DIR $BACKUP_DIR -4
  CreateDirectory $BACKUP_DIR
  !insertmacro HALT_IF_ERRORS "No se pudo crear el directorio temporal."
  CopyFiles $DATA_DIR\*.* $BACKUP_DIR
  !insertmacro HALT_IF_ERRORS "No se pudo copiar la base de datos al directorio temporal."
FunctionEnd

; Crea la base de datos
Function CreateDB
  SetDetailsPrint none
  !insertmacro MY_DETAILPRINT "Reconstruyendo la Base de Datos."
  
  ExecWait '"$INSTDIR\VClub2.exe" /CreateDB'
  !insertmacro HALT_IF_ERRORS "No se pudo reconstruir la base de datos."
FunctionEnd

; Restaura la copia de respaldo
Function RestoreDB
  SetDetailsPrint none
  !insertmacro MY_DETAILPRINT "Restaurando Base de Datos desde el directorio $BACKUP_DIR"
  
  StrCpy $R6 " "
  IfSilent 0 +2
    StrCpy $R6 "/S"
    
  ExecWait '"$INSTDIR\VClub2.exe" /Restore "$BACKUP_DIR" /NSM $R6'
  !insertmacro HALT_IF_ERRORS "No se pudieron restaurar los datos de la Base de Datos."
FunctionEnd

; Elimina la copia de respaldo
Function RemoveBackup
  SetDetailsPrint none
  !insertmacro MY_DETAILPRINT "Eliminando copia de respaldo."
  
  Delete $BACKUP_DIR\*.*
  RMDir /r $BACKUP_DIR
  !insertmacro HALT_IF_ERRORS "No se pudo eliminar el directorio temporal."
FunctionEnd

Section
  ; Si la base de datos no existe evitamos hacer copia de respaldo
  StrCmp $R5 "1" "" build_db
    Call BackupDB

build_db:
  Call CreateDB

  ; Si la base de datos no existe entonses no se hiso copia de respaldo por eso
  ; evitamos restaurar el respaldo
  StrCmp $R5 "1" "" end_script
    Call RestoreDB
    Call RemoveBackup
    
end_script:
  !insertmacro MY_DETAILPRINT " "
  !insertmacro MY_DETAILPRINT "¡Base de datos reconstruida con exito!"
  
  StrCmp $AC '/ac' 0 true_end
    SetAutoClose true
    
true_end:
SectionEnd
