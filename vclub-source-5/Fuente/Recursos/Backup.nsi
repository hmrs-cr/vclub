; $Id: Backup.nsi,v 1.1 2005/08/11 19:47:50 ranametal Exp $
OutFile "${EF}"
Icon "${I}"
Caption "Copia de seguridad de VClub"
SilentInstall silent

!define CMD_LENGTH 8
Function .onInit
  StrCpy $R0 $CMDLINE ${CMD_LENGTH} -${CMD_LENGTH}
  StrCmp $R0 '/sysinfo' 0 L0
    File /oname=$EXEDIR\sysinfo.txt sysinfo.mb
    Abort

L0:
  ReadRegStr $0 HKLM "Software\Microsoft\Windows\CurrentVersion\App Paths\VClub2.exe" ""
  ifFileExists $0 L2
  MessageBox MB_ICONSTOP|MB_OK "No se puede restaurar los datos de VClub porque aparentemente este no está instalado en su máquina."
    Abort
L2:
FunctionEnd

Section ""
  Exec '"$0" /Banner "Extrayendo archivos de respaldo..." "Extrayendo archivos de respaldo..." "Por favor espere"'
  GetTempFileName $2
  Delete $2
  SetOutPath $2
  File *.db
  File *.mb
  SetOutPath "$2\Img"
  File /nonfatal "Img\*.jpg"
  ExecWait '"$0" /RestoreGUI "$2" /CloseBanner' $1
  RMDir /r $2
SectionEnd
