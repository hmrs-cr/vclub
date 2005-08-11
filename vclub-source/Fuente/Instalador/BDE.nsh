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

; NSIS include para instalar la BDE


Var BDE_DIR
!define BDE_TEMP_VAR $R1

!macro InstallBDE BDE_SOURCE_DIR

    !ifdef BDE_ALL
        !define BDE_PARADOX    ; <-- Driver para tablas paradox (*.db)
        !define BDE_DBASE      ; <-- Driver para tablas DBase (*.dbf)
        !define BDE_TEXT       ; <-- Driver para tablas de texto (*.txt)
        !define BDE_QBE        ; <-- Consulta por ejemplo
        !define BDE_SQL        ; <-- Consulta SQL
        !define BDE_ACCESS     ; <-- Driver para tablas MS Access
        !define BDE_ODBC       ; <-- Driver ODBC
        !define BDE_ADMIN      ; <-- Utilidad del panel de control
        !define BDE_BATCH      ; <-- Opreciones de movimiento de datos (Requiere el SQL)
        !define BDE_LANG       ; <-- Driver de lenguage
        !define BDE_CHARSET    ; ???
        !define BDE_BTL        ; <-- Todos los archivos btl (*.btl) ???
    !endif
    
    !ifndef DEFAULT_BDE_DIR
       !define DEFAULT_BDE_DIR "$COMMONFILES\Borland Shared\BDE"
    !endif
  
    Push ${BDE_TEMP_VAR}

    ReadRegStr $BDE_DIR HKLM "Software\Borland\Database Engine" "DLLPATH" ; Se lee la ubicacion actual del BDE
    StrCmp $BDE_DIR "" NoBDEDir ; Checa que

    StrCpy ${BDE_TEMP_VAR} $BDE_DIR 1 -1 ; Checa "backslash" al final
    StrCmp ${BDE_TEMP_VAR} "\" 0 +2
    StrCpy ${BDE_TEMP_VAR} "$BDE_DIR*.*"
    StrCpy ${BDE_TEMP_VAR} "$BDE_DIR\*.*"
    IfFileExists ${BDE_TEMP_VAR} StartInstallBDE

NoBDEDir:
    StrCpy $BDE_DIR "${DEFAULT_BDE_DIR}" ; Directorio por defecto si no se encontró el actual
    WriteRegStr HKLM "Software\Borland\Database Engine" "DLLPATH" "$BDE_DIR" ; Se guarda la nueva ubicacion en el registro

StartInstallBDE:
    SetOutPath $BDE_DIR
    SetOverwrite ifnewer

    ; Estos tres archivos son nesesarios para el funcionamiento minimo de la BDE
    File "${BDE_SOURCE_DIR}\Bantam.dll"         ; <-- Locale Engine
    File "${BDE_SOURCE_DIR}\Idapi32.dll"        ; <-- DLL Primario
    File "${BDE_SOURCE_DIR}\Idr20009.dll"       ; <-- Mensages de error

    ; Soporte para tablas paradox
    !ifdef BDE_PARADOX
        File "${BDE_SOURCE_DIR}\Idpdx32.dll"
    !endif

    ; Soporte para tablas DBase
    !ifdef BDE_DBASE
        File "${BDE_SOURCE_DIR}\IDDBAS32.dll"
    !endif

    ; Soporte para tablas de texto
    !ifdef DBE_TEXT
      File "${BDE_SOURCE_DIR}\IDASCI32.dll"
    !endif

    ; Soporte para las tablas de Microsft Access
    !ifdef  BDE_ACCESS
        File "${BDE_SOURCE_DIR}\IDDA3532.dll"
    !endif


    ; Soporte para conexiones ODBC
    !ifdef  BDE_ODBC
        File "${BDE_SOURCE_DIR}\IDODBC32.dll"
    !endif

    ; Soporte para las consultas por ejemplo
    !ifdef BDE_QBE
        File "${BDE_SOURCE_DIR}\IDQBE32.dll"
    !endif

    ; Soporte para las consultas SQL
    !ifdef BDE_SQL
        File "${BDE_SOURCE_DIR}\IDSQL32.dll"
    !endif

    ; Soporte para el flujo de datos entre tablas
    !ifdef BDE_BATCH ;<-- Si se define este simbolo tambien se requiere definer el BDE_SQL
        File "${BDE_SOURCE_DIR}\IDBAT32.dll"
    !endif

    ; Soporte para internacionalisación
    !ifdef BDE_LANG
        File  "${BDE_SOURCE_DIR}\BLW32.dll"
    !endif

    ; Conversion de caracteres
    !ifdef BDE_CHARSET
        File "${BDE_SOURCE_DIR}\CHARSET.cvb"
    !endif

    ; Todos los archivos con extencion btl
    !ifdef BDE_BTL
         File "${BDE_SOURCE_DIR}\*.btl"
    !endif

    ; Utilidad del panel de control para la configuración de Drivers y Alias
    !ifdef BDE_ADMIN
        File "${BDE_SOURCE_DIR}\BDEADMIN.exe"
        File "${BDE_SOURCE_DIR}\BDEADMIN.hlp"
        File "${BDE_SOURCE_DIR}\BDEADMIN.cnt"
        SetOutPath $SYSDIR
        File "${BDE_SOURCE_DIR}\BDEADMIN.cpl"
    !endif

    Pop ${BDE_TEMP_VAR}
!macroend

