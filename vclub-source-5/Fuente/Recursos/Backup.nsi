; $Id: Backup.nsi,v 1.2 2007/06/28 17:34:14 ranametal Exp $
OutFile "${EF}"
Icon "${I}"
Caption "Copia de seguridad de HM VClub 5"
SilentInstall silent
InstallDirRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\hmvclub.exe" ""

!define CMD_LENGTH 8
Function .onInit
  StrCpy $R0 $CMDLINE ${CMD_LENGTH} -${CMD_LENGTH}
  StrCmp $R0 '/sysinfo' 0 L0
    File /oname=$EXEDIR\sysinfo.txt sysinfo.mb
    Abort

L0:
  ReadRegStr $0 HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\hmvclub.exe" ""
  ifFileExists $0 L2
  MessageBox MB_ICONSTOP|MB_OK "No se puede restaurar los datos de HM VClub porque aparentemente este no está instalado en su sistema"
    Abort
L2:
FunctionEnd

Section ""
  SetOutPath $INSTDIR
  Exec '"$0" /Banner "Extrayendo archivos de respaldo..." "Extrayendo archivos de respaldo..." "Por favor espere"'
  GetTempFileName $2
  Delete $2
  SetOutPath $2
  File *.vcsql
  SetOutPath "$2\images"
  File /nonfatal "images\*.jpg"
  SetOutPath $INSTDIR
  ExecWait '"$0" /RestoreGUI "$2" /CloseBanner' $1
  RMDir /r $2
SectionEnd
