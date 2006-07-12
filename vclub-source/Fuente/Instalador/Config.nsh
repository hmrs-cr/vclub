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

; $Id: Config.nsh,v 1.1 2005/08/11 19:47:49 ranametal Exp $

!macro VCLUB_DEFINE DEFINE_NAME DEFINE_VAL
  !ifndef "${DEFINE_NAME}"
    !define "${DEFINE_NAME}" "${DEFINE_VAL}"
  !endif
!macroend

!insertmacro VCLUB_DEFINE NOMBREPROD "VClub"
!insertmacro VCLUB_DEFINE VERMAY "4" # de version MAYOR
!insertmacro VCLUB_DEFINE VERMIN "8" # de version menor
!insertmacro VCLUB_DEFINE VERREV "0" # de revision
!insertmacro VCLUB_DEFINE VERSION "${VERMAY}.${VERMIN}.${VERREV}"
!insertmacro VCLUB_DEFINE EXE_NAME "vclub-${VERMAY}-${VERMIN}-${VERREV}.exe"
!insertmacro VCLUB_DEFINE SOURCE_EXE_NAME "vclub-${VERMAY}-${VERMIN}-${VERREV}-src.exe"
!insertmacro VCLUB_DEFINE SOURCE_INSTDIR "vclub-${VERMAY}-${VERMIN}-${VERREV}-src"
!insertmacro VCLUB_DEFINE PRODURL "http://vclub.sourceforge.net/"
!insertmacro VCLUB_DEFINE UPDATEURL "${PRODURL}changes.php"
!insertmacro VCLUB_DEFINE VCLUB_LINK_CAPTION "Para actualizaciones y ayuda visita http://vclub.sf.net/"
;!insertmacro VCLUB_DEFINE DEBUG
; Quitar comentario para no incluir la BDE.
;!insertmacro VCLUB_DEFINE NO_BDE
; Quitar comentario para no incluir Datos de ejemplo.
;!insertmacro VCLUB_DEFINE NO_DEMO_DATA
; Quitar comentario para no comprimir datos.

!ifdef TESTING
  Setcompress off
  !insertmacro VCLUB_DEFINE NO_BDE ""
  ;!insertmacro VCLUB_DEFINE NO_DEMO_DATA
  !insertmacro VCLUB_DEFINE NO_UPX ""
!else
  SetCompressor /SOLID lzma
!endif

; BDE Config
!ifndef NO_BDE
  !insertmacro VCLUB_DEFINE BDE_PARADOX ""
  !insertmacro VCLUB_DEFINE BDE_SQL ""
  !insertmacro VCLUB_DEFINE BDE_BATCH ""
  !insertmacro VCLUB_DEFINE VCLUB_BDE_SOURCE_DIR "C:\Archivos de programa\Archivos comunes\Borland Shared\bde"
!endif

; Mensage de Windows para cerrar el programa ----
!insertmacro VCLUB_DEFINE QUITMSG 1033
!insertmacro VCLUB_DEFINE CLOSE_UW 1036

; Control de instancias ----
!insertmacro VCLUB_DEFINE VCLUB_INSTCTRL_CLASS "THMInstCtrl_VCLUB2"
!insertmacro VCLUB_DEFINE VCLUB_INSTCTRL_WINNAME "Control de instancias de HM VCLUB 2.2"
!insertmacro VCLUB_DEFINE VCLUB_UPDATE_WINDOW_CLASS "THMVCUF-53730318fd87f096bc71fbc3ad2d51b9"

; Mensages de dialogos ----
!insertmacro VCLUB_DEFINE VCLUB_CAMBIANDO_PERMS "Cambiando permisos de archivos."
!insertmacro VCLUB_DEFINE VCLUB_UNINST_RESTART "Para que la desinstalación de VClub se complete correctamente debe reiniciar su computadora. ¿Desea reiniciar ahora?"
!insertmacro VCLUB_DEFINE VCLUB_UNINST_SUCCESS "La desinstalación de VClub finalizó satisfactoriamente."
!insertmacro VCLUB_DEFINE VCLUB_CLOSE_BEFORE_UNINST "Primero debe cerrar VCLUB antes de desinstalarlo. ¿Desea cerrarlo ahora?"
!insertmacro VCLUB_DEFINE VCLUB_UNINST_PROMPT "¿Está completamente seguro que desea desinstalar VClub junto con todos sus componentes?$\r$\rATENCION: Al desinstalar VClub perderá TODOS los datos de películas y clientes.$\r$\rConfirme que en realidad desea desinstalar el programa:"
!insertmacro VCLUB_DEFINE VCLUB_RUNNING_INSTALL "Antes de actualizar HM VClub debe cerrarlo. ¿Desea cerrarlo ahora?"
!insertmacro VCLUB_DEFINE VCLUB_NO_USER_ADMIN "Para instalar ${NOMBREPROD} debe tener permisos de administrador.$\r$\rLa instalación de ${NOMBREPROD} realiza cambios que en su sistema y estos cambios no pueden ser realizados por usuarios comunes. Se recomienda que contacte con el administrador del sistema para que instale ${NOMBREPROD}."
!insertmacro VCLUB_DEFINE VCLUB_UNINST_REBOOT_ERROR "Ocurrió un error al reiniciar la computadora. Por favor reiniciela manualmente."
!insertmacro VCLUB_DEFINE VCLUB_COPY_TEMP "Copiando a directorio temporal..."

; Mensages de UpdatePage
!insertmacro VCLUB_DEFINE VCLUB_UPDATE_PAGE "Actualización del programa"
!insertmacro VCLUB_DEFINE VCLUB_UPDATE_PAGE_SUBTITLE "Actualizar el programa."
!insertmacro VCLUB_DEFINE VCLUB_INSTALLING_OLD "Parece ser que está intentando instalar una versión mas antigua de HM VClub que la que está instalada actualmente. \r\n\r\nEsto no es recomendable, pero si realmente desea instalar esta versión entonces desinstale la que está actualmente instalada (no olvide hacer copia de seguridad de sus datos).\r\n\r\nPrecione Salir para salir de la instalación."
!insertmacro VCLUB_DEFINE VCLUB_UPDATE "&Actualizar"
!insertmacro VCLUB_DEFINE VCLUB_SALIR "&Salir"
!insertmacro VCLUB_DEFINE VCLUB_INSTALLING_NEW "Parece ser que tiene una versión antigua de HM VClub instalada. Presione Actualizar para que el programa instalador actualice automáticamente su instalación. \r\nSe recomienda que haga una copia de respaldo de sus datos antes de actualizar el programa.\r\n\r\nSi lo que desea es realizar una reinstalación completa (NO recomendado) por favor desinstale la versión actual (no olvide hacer copia de seguridad de sus datos) y reinstale el programa."

; Mensages de ReadyPage
!insertmacro VCLUB_DEFINE VCLUB_READY_TO_INSTALL "Listo para instalar"
!insertmacro VCLUB_DEFINE VCLUB_READY_TO_INSTALL_SUBTITLE "El programa está listo para iniciar la instalación de ${NOMBREPROD} en su computadora."
!insertmacro VCLUB_DEFINE VCLUB_NO_ICONS "No crear iconos"
!insertmacro VCLUB_DEFINE VCLUB_SEL_COMPS "Componentes Seleccionados:"
!insertmacro VCLUB_DEFINE VCLUB_START_MENU "Carpeta del menú de inicio:"
!insertmacro VCLUB_DEFINE VCLUB_INSTDIR "Carpeta destino:"

; Nombres de secciones ----
!insertmacro VCLUB_DEFINE VCLUB_PROGRAMS_SEC "Archivos de programa"
!insertmacro VCLUB_DEFINE VCLUB_DEMODATA_SEC "Datos de ejemplo"
!insertmacro VCLUB_DEFINE VCLUB_INST_SEC "Programa instalador"
!insertmacro VCLUB_DEFINE VCLUB_SOURCE_SEC "Código fuente"

; Descripcion de secciones ----
!insertmacro VCLUB_DEFINE VCLUB_PROGRAMS_SEC_DESC "Archivos básicos necesarios para la ejecución de VClub."
!insertmacro VCLUB_DEFINE VCLUB_DEMODATA_SEC_DESC "Una base de datos con 200 clientes y mas de 600 películas en lista además de consultas avanzadas de ejemplo."
!insertmacro VCLUB_DEFINE VCLUB_INST_SEC_DESC "Copia el programa instalador a la carpeta destino para próximas reinstalaciones."
!ifdef VCLUB_INCLUDE_SOURCE
  !insertmacro VCLUB_DEFINE VCLUB_SOURCE_SEC_SEC "Instala el código fuente (Delphi 6)"
!endif

; Otros
!insertmacro VCLUB_DEFINE VCLUB_CREANDO_DB "Creando base de datos...  (Esto puede tardar varios minutos)"
!insertmacro VCLUB_DEFINE VCLUB_CREANDO_DEMODATA "Creando base de datos de ejemplo...  (Esto puede tardar varios minutos)"
!insertmacro VCLUB_DEFINE VCLUB_COPIANDO_INSTALLER "Copiando programa instalador"

