/*
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2007  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

; $Id: VCInst.nsi,v 1.8 2007/07/26 19:16:25 ranametal Exp $

!include "Config.nsh"
!include "MUI.nsh"
!include "Sections.nsh"

!system "StripReloc ..\..\hmvclub.exe"
!system "StripReloc ..\..\Pdx2SQL\pdx2sqlc.exe"

!define MUI_ABORTWARNING
;!define MUI_UI "..\Recursos\setup.ui"
!define MUI_ICON "..\Recursos\insticon.ico"
!define MUI_UNICON "..\Recursos\uninsticon.ico"

; Paginas ------------------------------
!insertmacro MUI_PAGE_WELCOME
Page custom UpdatePage ; UpdatePageLeave
!define MUI_PAGE_CUSTOMFUNCTION_PRE AbortIfUpdate
!insertmacro MUI_PAGE_LICENSE "..\..\Licencia.txt"

!define MUI_PAGE_CUSTOMFUNCTION_PRE AbortIfUpdate
!insertmacro MUI_PAGE_COMPONENTS

!define MUI_PAGE_CUSTOMFUNCTION_PRE AbortIfUpdate
!insertmacro MUI_PAGE_DIRECTORY

var ICONS_GROUP
!define MUI_STARTMENUPAGE_DEFAULTFOLDER "${NOMBREPROD}"
!define MUI_STARTMENUPAGE_REGISTRY_ROOT "HKLM"
!define MUI_STARTMENUPAGE_REGISTRY_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}"
!define MUI_STARTMENUPAGE_REGISTRY_VALUENAME "StartMenuDir"
!define MUI_PAGE_CUSTOMFUNCTION_PRE AbortIfUpdate
!insertmacro MUI_PAGE_STARTMENU Application $ICONS_GROUP
Page custom ExportData ExportDataLeave
Page custom ReadyPage
!insertmacro MUI_PAGE_INSTFILES

!ifdef PRODURL
  !define MUI_FINISHPAGE_LINK "${VCLUB_LINK_CAPTION}"
  !define MUI_FINISHPAGE_LINK_LOCATION "${PRODURL}"
!endif
!define MUI_FINISHPAGE_RUN "$INSTDIR\hmvclub.exe"
!define MUI_FINISHPAGE_NOREBOOTSUPPORT
!insertmacro MUI_PAGE_FINISH

; Pagina del desinstalador ---
!insertmacro MUI_UNPAGE_INSTFILES

; Idioma ---
!insertmacro MUI_LANGUAGE "Spanish"

!macro DEBUG_STACK MSG
!ifdef DEBUG
  Pop $R0
  MessageBox MB_OK "${MSG} - $R0"
!endif
!macroend

!define MAX_MRU_ITEMS 7
var C
Function _AddToMRU
  Pop $R1 ; File to add to the MRU
  StrCpy $C 0 ; Clear variable
  loopbegin:
    IntOp $C $C + 1
    ReadRegStr $R2 HKCU "Software\HM Software\VClub\v5\SQLMRU" "MRU$C"
    StrCmp $R2 "" loopend
    StrCmp $R2 $R1 end ; File aready in the MRU
    Goto loopbegin
  loopend:
  IntCmp $C ${MAX_MRU_ITEMS} 0 0 end ; MRU full
  WriteRegStr HKCU "Software\HM Software\VClub\v5\SQLMRU" "MRU$C" "$R1"
  end:
FunctionEnd

!macro AddToMRU FILE_NAME
  Push "${FILE_NAME}"
  Call _AddToMRU
!macroend

Name "${NOMBREPROD} ${VERSION}"
OutFile "..\..\Instalador\${EXE_NAME}"
InstallDir "$PROGRAMFILES\HMSoft\VC5"
InstallDirRegKey  HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\hmvclub.exe" ""
ShowInstDetails show
ShowUnInstDetails show

!define SPS_LENGHT 20
!define SPS_CMDLINE "SECOND_PROCESS_STAGE"

Function .onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" find_vclub
  
    ; Este es un truquillo para WinXP. Cuando el nombre de un programa es setup.exe y
    ; este es ejecutado por un usuario sin privilegios aparece una ventana para poder
    ; ejecutarlo como administrador.
    
    ; Lo que se hace aquí es que el instalador se "autorenombra" a setup.exe si es posible
    ; para que en caso de ser ejecutado por un usuario común aparezca la ventana que permite
    ; ejecutarlo como administrador.

    StrCpy $R0 $CMDLINE ${SPS_LENGHT} -${SPS_LENGHT}
    StrCmp $R0 "${SPS_CMDLINE}" no_admin_abort

    Banner::show /NOUNLOAD "${VCLUB_COPY_TEMP}"   
    System::Call 'kernel32::GetModuleFileNameA(i 0, t .R0, i 1024) i r1'
    CopyFiles /SILENT "$R0" "$PLUGINSDIR\setup.exe"
    Banner::destroy
    
    ExecShell open "$PLUGINSDIR\setup.exe" "${SPS_CMDLINE}"
    
    IfErrors no_admin_abort
    
    RMDir /r /REBOOTOK "$PLUGINSDIR"
  
    Quit

no_admin_abort:
    MessageBox MB_ICONEXCLAMATION|MB_OK "${VCLUB_NO_USER_ADMIN}"
    Abort
  

find_vclub:
  FindWindow $R0 "${VCLUB_INSTCTRL_CLASS}" "${VCLUB_INSTCTRL_WINNAME}"
  IsWindow $R0 0 find_uw
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "${VCLUB_RUNNING_INSTALL}" IDNO +3
    SendMessage $R0 ${QUITMSG} 0 0
    Goto find_uw
    Abort

find_uw:
  FindWindow $R0 "${VCLUB_UPDATE_WINDOW_CLASS}"
  IsWindow $R0 0 start
    SendMessage $R0 ${CLOSE_UW} 0 0

start:
 !insertmacro MUI_INSTALLOPTIONS_EXTRACT "rp.ini"
 !insertmacro MUI_INSTALLOPTIONS_EXTRACT "up.ini"
 !insertmacro MUI_INSTALLOPTIONS_EXTRACT "export.ini"
FunctionEnd


!macro EXEC_WAIT_AND_EXITIFERROR COMMAND_LINE
  ExecWait '${COMMAND_LINE}' $0
  StrCmp $0 "0" +2
    Quit
!macroend

Section "${VCLUB_PROGRAMS_SEC}" Archivos
  SectionIn RO
  
  SetShellVarContext all
  
!ifdef NSIS_CONFIG_LOG
  LogSet on
!endif

  SetOutPath "$INSTDIR"
  SetOverwrite ifnewer
  File "..\..\hmvclub.exe"
  File "..\..\libmySQL50.dll"
  File "..\..\libmysqld50.dll"
  File /nonfatal "..\..\splash.jpg"
  File "..\..\VC2.hlp"
  File "..\..\VC2.cnt"
  File "..\..\backuper.exe"
  File "..\..\Licencia.txt"
  File "..\..\gpl.txt"

  CreateDirectory "$INSTDIR\Respaldo"

  CreateShortCut "$DESKTOP\HM VClub 5.lnk" "$INSTDIR\hmvclub.exe"
  !insertmacro MUI_STARTMENU_WRITE_BEGIN "Application"
    CreateDirectory "$SMPROGRAMS\$ICONS_GROUP"
    CreateShortCut "$SMPROGRAMS\$ICONS_GROUP\HM VClub.lnk" "$INSTDIR\hmvclub.exe"
    CreateShortCut "$SMPROGRAMS\$ICONS_GROUP\Ayuda.lnk" "$INSTDIR\VC2.hlp"
  !insertmacro MUI_STARTMENU_WRITE_END

  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\hmvclub.exe" "" "$INSTDIR\hmvclub.exe"
  WriteRegStr HKLM "Software\Microsoft\Windows\Help" "VC2.hlp" "$INSTDIR"
  
  DetailPrint "Instalando datos de MySQL incrustado..."
  SetDetailsPrint none
  SetOutPath "$INSTDIR\Data\share"
  File /r "..\..\Data\share\*.*"
  SetOutPath "$INSTDIR\Data\data\mysql"
  File /r "..\..\Data\data\mysql\*.*"
  SetDetailsPrint lastused

  ; Se crea la base de datos
  DetailPrint "${VCLUB_CREANDO_DB}"
  SetDetailsPrint none
  SetOutPath "$INSTDIR"
  ExecWait '"$INSTDIR\hmvclub.exe" /CreateDB'
  SetDetailsPrint lastused
SectionEnd

#!define NO_DEMO_DATA
!ifndef NO_DEMO_DATA
Section "${VCLUB_DEMODATA_SEC}" DemoData
   DetailPrint "${VCLUB_CREANDO_DEMODATA}"
   SetDetailsPrint none
   SetOutPath $PLUGINSDIR
   File /nonfatal "..\..\DemoData\*.vcsql"
   SetOutPath $INSTDIR
   ExecWait '"$INSTDIR\hmvclub.exe" /CreateDB "hmvclubdemo"'
   ExecWait '"$INSTDIR\hmvclub.exe" /Restore "$PLUGINSDIR" /DemoData /S'
   SetDetailsPrint lastused
   
  !insertmacro MUI_STARTMENU_WRITE_BEGIN "Application"
     SetOutPath $INSTDIR
     CreateShortCut "$SMPROGRAMS\$ICONS_GROUP\HM VClub (Datos de ejemplo).lnk" "$INSTDIR\hmvclub.exe" "/DemoData"
  !insertmacro MUI_STARTMENU_WRITE_END

   SetOutPath "$INSTDIR\Consultas"
   File "..\..\Consultas\Caras.vcq"
   File "..\..\Consultas\Agotado.vcq"
   File "..\..\Consultas\Generos.vcq"
   File "..\..\Consultas\Populares.vcq"
   File "..\..\Consultas\GenerosPop.vcq"
   File "..\..\Consultas\Activos.vcq"
   
   !insertmacro AddToMRU "$INSTDIR\Consultas\Generos.vcq"
   !insertmacro AddToMRU "$INSTDIR\Consultas\Caras.vcq"
   !insertmacro AddToMRU "$INSTDIR\Consultas\Agotado.vcq"
   !insertmacro AddToMRU "$INSTDIR\Consultas\Populares.vcq"
   !insertmacro AddToMRU "$INSTDIR\Consultas\GenerosPop.vcq"
   !insertmacro AddToMRU "$INSTDIR\Consultas\Activos.vcq"
SectionEnd
!endif

Var EXPORT_DATA
Var OLD_DATA_DIR

Section -ExportOldData
  StrCmp $EXPORT_DATA "NO" no_export
  
  SetDetailsPrint both
  DetailPrint "Exportando datos del sistema antigüo al sistema moderno (Esto puede tardar varios minutos)"
  SetDetailsPrint none
  Delete "$PLUGINSDIR\*.vcsql"
  File "/oname=$PLUGINSDIR\pdx2sql.exe" "..\..\Pdx2SQL\pdx2sqlc.exe"
  nsExec::ExecToStack '"$PLUGINSDIR\pdx2sql.exe" "$OLD_DATA_DIR" "$PLUGINSDIR"'
  Pop $R0
  StrCmp $R0 "1" 0 restore_data
    Pop $R0
    SetDetailsPrint both
    DetailPrint "Error al exportar datos :("
    MessageBox MB_OK|MB_ICONSTOP "Ocurrio un error al exportar los datos del sistema antigüo al moderno:$\n$\n$R0"
    Goto no_export
restore_data:
  SetDetailsPrint none
  SetOutPath $INSTDIR
  ExecWait '"$INSTDIR\hmvclub.exe" /Restore "$PLUGINSDIR" /S' $R0
  StrCmp $R0 "0" 0 export_error
  SetDetailsPrint lastused
  DetailPrint "¡Datos exportados con exito!"
  Goto no_export
export_error:
  MessageBox MB_OK|MB_ICONSTOP "Ocurrio un error al exportar los datos del sistema antigüo al moderno."
no_export:
SectionEnd

!ifndef NO_COPY_INSTALLER
Section "${VCLUB_INST_SEC}"  Instalador
  DetailPrint "${VCLUB_COPIANDO_INSTALLER}"
  SetDetailsPrint none
  CreateDirectory $INSTDIR\Instalador
  System::Call 'kernel32::GetModuleFileNameA(i 0, t .R0, i 1024) i r1'
  CopyFiles /SILENT "$R0" "$INSTDIR\Instalador\${EXE_NAME}" 1416
  SetDetailsPrint lastused
SectionEnd
!endif

!macro AddTool TN CAPTION COMMAND PARAMS
  WriteRegStr HKCU "Software\HM Software\VClub\v5\Tools\Tool${TN}" "" "${CAPTION}"
  WriteRegStr HKCU "Software\HM Software\VClub\v5\Tools\Tool${TN}" "Command" "${COMMAND}"
  StrCmp "${PARAMS}" "" +2
  WriteRegStr HKCU "Software\HM Software\VClub\v5\Tools\Tool${TN}" "Params" "${PARAMS}"
!macroend

Section -Fin
   DetailPrint "${VCLUB_CAMBIANDO_PERMS}"
   SetDetailsPrint none
   ExecWait '"$INSTDIR\hmvclub.exe" /SetupFilePerms'
   SetDetailsPrint lastused

   WriteUninstaller "$INSTDIR\uninst.exe"
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "DisplayName" "${NOMBREPROD} ${VERSION}"
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "DisplayIcon" "$INSTDIR\hmvclub.exe"
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "UninstallString" "$INSTDIR\uninst.exe"
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "DisplayVersion " "${VERSION}"
   WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "NoModify" 1
   WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "NoRepair" 1
   WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionMajor" "${VERMAY}"
   WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionMinor" "${VERMIN}"
   WriteRegDWord HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionRevision" "${VERREV}"
!ifdef PRODURL
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "URLInfoAbout" "${PRODURL}"
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "HelpLink" "${PRODURL}"
!endif
!ifdef UPDATEURL
   WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "URLUpdateInfo" "${UPDATEURL}"
   SetOutPath $INSTDIR
!endif



  StrCpy $R0 0
  SearchPath $R1 "calc.exe"
  StrCmp $R0 "" +2
    IntOp $R0 $R0 + 1
    !insertmacro AddTool $R0 "Caculadora" $R1 ""
  SearchPath $R1 "notepad.exe"
  StrCmp $R0 "" +2
    IntOp $R0 $R0 + 1
    !insertmacro AddTool $R0 "Block de Notas" $R1 ""
  SearchPath $R1 "SNDREC32.EXE"
  StrCmp $R0 "" +2
    IntOp $R0 $R0 + 1
    !insertmacro AddTool $R0 "Grabadora de Sonidos" $R1 ""
  IntOp $R0 $R0 + 1
  !insertmacro AddTool $R0 "Configuración Regional" "control.exe" "Intl.cpl"
  WriteRegStr HKCU "Software\HM Software\VClub\v5\Tools" "Count" $R0
SectionEnd


!insertmacro MUI_FUNCTION_DESCRIPTION_BEGIN
  !insertmacro MUI_DESCRIPTION_TEXT ${Archivos} "${VCLUB_PROGRAMS_SEC_DESC}"
!ifndef NO_DEMO_DATA
    !insertmacro MUI_DESCRIPTION_TEXT ${DemoData} "${VCLUB_DEMODATA_SEC_DESC}"
!endif
  !insertmacro MUI_DESCRIPTION_TEXT ${Instalador} "${VCLUB_INST_SEC_DESC}"
!insertmacro MUI_FUNCTION_DESCRIPTION_END


!macro NSIS2IO STR RESULT_VAR
  Push "${STR}"
  Call Nsis2Io
  Pop ${RESULT_VAR}
!macroend

!macro ADD_SECTION_TEXT SECTION VAR
  ; VAR no puede ser $R0 !!!!!!!
  Push $R0
  
  !define ID ${__LINE__}
  
  !insertmacro SectionFlagIsSet ${SECTION} ${SF_SELECTED} 0 label${ID}
    SectionGetText ${SECTION} $R0
    StrCpy ${VAR} "${VAR}$R0\r\n\t"

label${ID}:

  !undef ID
  
  Pop $R0
!macroend

; Convert an NSIS string to a form suitable for use by InstallOptions
; Usage:
;   Push <NSIS-string>
;   Call Nsis2Io
;   Pop <IO-string>
Function Nsis2Io
  Exch $0 ; The source
  Push $1 ; The output
  Push $2 ; Temporary char
  StrCpy $1 "" ; Initialise the output
loop:
  StrCpy $2 $0 1 ; Get the next source char
  StrCmp $2 "" done ; Abort when none left
    StrCpy $0 $0 "" 1 ; Remove it from the source
    StrCmp $2 "\" "" +3 ; Back-slash?
      StrCpy $1 "$1\\"
      Goto loop
    StrCmp $2 "$\r" "" +3 ; Carriage return?
      StrCpy $1 "$1\r"
      Goto loop
    StrCmp $2 "$\n" "" +3 ; Line feed?
      StrCpy $1 "$1\n"
      Goto loop
    StrCmp $2 "$\t" "" +3 ; Tab?
      StrCpy $1 "$1\t"
      Goto loop
    StrCpy $1 "$1$2" ; Anything else
    Goto loop
done:
  StrCpy $0 $1
  Pop $2
  Pop $1
  Exch $0
FunctionEnd

Function ExportData
  StrCpy $EXPORT_DATA "YES"
  Call AbortIfUpdate
  
  ReadRegStr $OLD_DATA_DIR HKLM "SOFTWARE\HM Software\VClub" "DataDir"
  StrCmp $OLD_DATA_DIR "" 0 check_valid_dir
  ReadRegStr $OLD_DATA_DIR HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\VClub2.exe" ""
  StrCmp $OLD_DATA_DIR "" check_programfiles
  StrCpy $OLD_DATA_DIR "$OLD_DATA_DIR" -11
  StrCpy $OLD_DATA_DIR "$OLD_DATA_DIR\Data"
  Goto check_valid_dir
check_programfiles:
  StrCpy $OLD_DATA_DIR "$PROGRAMFILES\HMSoft\VC\Data"
check_valid_dir:
  IfFileExists "$OLD_DATA_DIR\*.db" 0 no_old_data
  
  !insertmacro MUI_HEADER_TEXT "Exportar datos" "Exportar datos antigüos de HM VClub"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "export.ini" "Field 3" "State" "$OLD_DATA_DIR"
  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "export.ini"
   Return
   
no_old_data:
  StrCpy $EXPORT_DATA "NO"
  Abort
FunctionEnd

Function ExportDataLeave
/*
  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "export.ini" "Settings" "State"
  StrCmp $R0 "0" continue
*/

  !insertmacro MUI_INSTALLOPTIONS_READ $R0 "export.ini" "Field 4" "State"
  StrCmp $R0 "1" +2
  StrCpy $EXPORT_DATA "NO"

continue:
FunctionEnd

Function ReadyPage
  Call AbortIfUpdate
  
  Push $R0
  Push $R1
  Push $R2
  Push $R3
  Push $R4

  !insertmacro NSIS2IO $INSTDIR $R0
  !insertmacro NSIS2IO $ICONS_GROUP $R1
  StrCpy $R2 $R1 1
  StrCmp $R2 ">" 0 +2
    StrCpy $R1 "${VCLUB_NO_ICONS}"

  StrCpy $R3 ""
  !insertmacro ADD_SECTION_TEXT ${Archivos} $R3
  !ifndef NO_DEMO_DATA
    !insertmacro ADD_SECTION_TEXT ${DemoData} $R3
  !endif
  !insertmacro ADD_SECTION_TEXT ${Instalador} $R3
  
   StrCpy $R4 ""
   StrCmp $EXPORT_DATA "NO" +2
   StrCpy $R4 "\r\nExportar datos antigüos en:\r\n\t$OLD_DATA_DIR"

  !insertmacro MUI_HEADER_TEXT "${VCLUB_READY_TO_INSTALL}" "${VCLUB_READY_TO_INSTALL_SUBTITLE}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "rp.ini" "Field 2" "State" "${VCLUB_INSTDIR}\r\n\t$R0\r\n\r\n${VCLUB_START_MENU}\r\n\t$R1\r\n\r\n${VCLUB_SEL_COMPS}\r\n\t$R3$R4"
  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "rp.ini"

  Pop $R4
  Pop $R3
  Pop $R2
  Pop $R1
  Pop $R0
FunctionEnd


!define UPDATE_STATUS_VAR $6
!define UPDATING_STR "UPDATING"
!define CANCEL_STR "CANCEL"



Function UpdatePage
   ReadRegDWORD $0 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionMajor"
   ReadRegDWORD $1 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionMinor"
   IfErrors dont_show_updatepage
   
   ; Esta es nueva
   ReadRegDWORD $2 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}" "VersionRevision"
   IfErrors 0 +2
		 StrCpy $2 "0"

   IntCmp $0 "${VERMAY}" 0 show_updatepage installing_old_version
   IntCmp $1 "${VERMIN}" 0 show_updatepage installing_old_version
   IntCmp $2 "${VERREV}" dont_show_updatepage show_updatepage installing_old_version
   
dont_show_updatepage:
  Abort

installing_old_version:
  StrCpy ${UPDATE_STATUS_VAR} ${CANCEL_STR}
  !insertmacro MUI_HEADER_TEXT "${VCLUB_UPDATE_PAGE}" "${VCLUB_UPDATE_PAGE_SUBTITLE}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Settings" "BackEnabled" "0"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Settings" "NextButtonText" "${VCLUB_SALIR}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 1" "Text" "${VCLUB_INSTALLING_OLD}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 3" "State" "$0.$1.$2"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 5" "State" "${VERSION}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 7" "State" "$INSTDIR"
  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "up.ini"
  Quit
  goto updatepage_end
   
show_updatepage:
  StrCpy ${UPDATE_STATUS_VAR} ${UPDATING_STR}
  !insertmacro MUI_HEADER_TEXT "${VCLUB_UPDATE_PAGE}" "${VCLUB_UPDATE_PAGE_SUBTITLE}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Settings" "NextButtonText" "${VCLUB_UPDATE}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 1" "Text" "${VCLUB_INSTALLING_NEW}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 3" "State" "$0.$1.$2"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 5" "State" "${VERSION}"
  !insertmacro MUI_INSTALLOPTIONS_WRITE "up.ini" "Field 7" "State" "$INSTDIR"
  !insertmacro MUI_INSTALLOPTIONS_DISPLAY "up.ini"
  
updatepage_end:
FunctionEnd

/*
Function UpdatePageLeave
  StrCmp ${UPDATE_STATUS_VAR} ${CANCEL_STR} 0 +2
    Quit
FunctionEnd */

Function AbortIfUpdate
  StrCmp ${UPDATE_STATUS_VAR} ${UPDATING_STR} 0 +2
    Abort
FunctionEnd

; DESINSTALADOR-------------------------------------------------------------------------------

Function un.onRebootFailed 
  MessageBox MB_ICONSTOP|MB_OK "${VCLUB_UNINST_REBOOT_ERROR}"
FunctionEnd

Function un.onUninstSuccess
  HideWindow
  IfRebootFlag 0 uninstsuccess
    MessageBox MB_ICONEXCLAMATION|MB_YESNO "${VCLUB_UNINST_RESTART}" IDNO uninstsuccess_end
    Reboot
    
uninstsuccess:
  MessageBox MB_ICONINFORMATION|MB_OK "${VCLUB_UNINST_SUCCESS}"
  
uninstsuccess_end:
FunctionEnd

Function un.onInit
  UserInfo::GetAccountType
  Pop $R0
  StrCmp $R0 "Admin" un_start
    MessageBox MB_ICONEXCLAMATION|MB_OK "${VCLUB_NO_USER_ADMIN}"
    Abort

un_start:

  FindWindow $R0 "${VCLUB_INSTCTRL_CLASS}" "${VCLUB_INSTCTRL_WINNAME}"
  IsWindow $R0 0 uninst
    MessageBox MB_YESNO|MB_ICONEXCLAMATION "${VCLUB_CLOSE_BEFORE_UNINST}" IDNO abort
      SendMessage $R0 ${QUITMSG} 0 0

uninst:
  MessageBox MB_ICONQUESTION|MB_YESNO|MB_DEFBUTTON2 "${VCLUB_UNINST_PROMPT}" IDYES +2
  
abort:
  Abort
FunctionEnd

Section Uninstall
  SetShellVarContext all
  
  Delete /REBOOTOK $INSTDIR\VC2.hlp
  Delete /REBOOTOK $INSTDIR\VC2.gid
  Delete /REBOOTOK $INSTDIR\VC2.fts
  Delete /REBOOTOK $INSTDIR\VC2.cnt
  Delete /REBOOTOK $INSTDIR\exception.log
  RmDir /r /REBOOTOK $INSTDIR\Data\share\*.*
  RmDir /r /REBOOTOK $INSTDIR\Data\data\*.*
  RmDir /r /REBOOTOK $INSTDIR\Data\images\*.*
  Delete /REBOOTOK $INSTDIR\Data\*.*
  Delete /REBOOTOK $INSTDIR\DemoData\*.*
  Delete /REBOOTOK $INSTDIR\Temp\*.*
  Delete /REBOOTOK $INSTDIR\Instalador\*.*
  Delete /REBOOTOK $INSTDIR\uninst.exe
  Delete /REBOOTOK $INSTDIR\hmvclub.exe
  Delete /REBOOTOK $INSTDIR\libmySQL50.dll
  Delete /REBOOTOK $INSTDIR\libmysqld50.dll

  Delete /REBOOTOK $INSTDIR\vclub.bin
  Delete /REBOOTOK $INSTDIR\backuper.exe
  Delete /REBOOTOK $INSTDIR\splash.jpg
  Delete /REBOOTOK $INSTDIR\Consultas\Caras.vcq
  Delete /REBOOTOK $INSTDIR\Consultas\Agotado.vcq
  Delete /REBOOTOK $INSTDIR\Consultas\Generos.vcq
  Delete /REBOOTOK $INSTDIR\Consultas\Populares.vcq
  Delete /REBOOTOK $INSTDIR\Consultas\GenerosPop.vcq
  Delete /REBOOTOK $INSTDIR\Consultas\Activos.vcq
  Delete /REBOOTOK $INSTDIR\Keys.sys
  Delete /REBOOTOK $INSTDIR\Licencia.txt
  Delete /REBOOTOK $INSTDIR\gpl.txt
  Delete /REBOOTOK $INSTDIR\Data\Img\*.jpg
  Delete /REBOOTOK $INSTDIR\DemoData\Img\*.jpg
  
  !insertmacro MUI_STARTMENU_GETFOLDER "Application" $ICONS_GROUP
  Delete "$SMPROGRAMS\$ICONS_GROUP\VClub.lnk"
  Delete "$DESKTOP\HM VClub 5.lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\Ayuda.lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\VClub (Datos de ejemplo).lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\Leame.lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\Licencia.lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\gpl.lnk"
  Delete "$SMPROGRAMS\$ICONS_GROUP\Reconstructor.lnk"
  RMDir "$SMPROGRAMS\$ICONS_GROUP"

  RMDir $INSTDIR\Data\Img
  RMDir $INSTDIR\Data
  RMDir $INSTDIR\DemoData\Img
  RMDir $INSTDIR\DemoData
  RMDir $INSTDIR\Temp
  RMDir $INSTDIR\Instalador
  RMDir $INSTDIR\Consultas
  RMDir $INSTDIR

  DeleteRegKey /ifempty HKLM "Software\HM Software\${NOMBREPROD}"
  DeleteRegKey /ifempty HKLM "Software\HM Software"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\hmvclub.exe"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\VCDBRebuilder.exe"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\${NOMBREPROD}"
  DeleteRegValue HKLM "Software\Microsoft\Windows\Help" "VC2.hlp"

  SetAutoClose true
SectionEnd

