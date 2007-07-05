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

{ Configuración para el compilador }

{ $Id: Config.inc,v 1.2 2007/07/05 00:36:58 ranametal Exp $ }


// Para compilar ELIMINAR LA SIGUIE LINEA:
{.$I mincs.inc}


{$DEFINE VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}

//  Habilita el uso de MS Word como motor de impresión, si no se define
//   se usará solo el método HTML
{$DEFINE VCLUB_USE_MSWORD}

{$IFDEF LINUX}
  { Con VCLUB_USE_INIFILES las opciones se guardan en un archivo de texto en lugar
    del registro de windows }
  {$DEFINE VCLUB_USE_INIFILES}
{$ENDIF}

// Para habilitar el uso de realce de sintaxis del SQL en la sección de consulta
// avanzada debe instalar el conjunto de componentes SynEdit http://synedit.sourceforge.net/
// (Se recomienda usar la versión 1.0 que puede ser descargada de
// http://prdownloads.sourceforge.net/synedit/SynEdit1.0.zip?download esto porque es
// mas pequeña que las versiones posteriores.). Pero sino tiene SynEdit o sin desea usarlo
// Debe quitar esta la siguiente línea:
{$DEFINE VCLUB_USE_SYNEDIT}

{$IFDEF VCLUB_USE_SYNEDIT}
   // Si se usa una version reciente de SynEdit (por ejemplo alguna CVS)
   // se debe definir el siguiente simbolo.
  {x$DEFINE VCLUB_NEW_SYNEDIT}
{$ENDIF}

// Para usar TThemeManager se debe quitar la 'x' de la siguiente definicion.
// Para descargar y obtener mas informacion sobre ThemeManager dirijase a
// http://www.lischke-online.de/
{x$DEFINE VCLUB_USE_THEME_MANAGER}

// Soporte para herramients personalizadas
{$DEFINE VCLUB_USE_TOOLS}

{$IFDEF VCLUB_USE_THEME_MANAGER}
  // Si VCLUB_VCL_GROUPBOX esta definido entonces el control TNewGroupBox es lo mismo que
  // el TGroupBox de la VCL de lo contrario TNewGroupBox es un 'wraper' para el
  // GroupBox nativo de Windows
  {$DEFINE VCLUB_VCL_GROUPBOX}
{$ENDIF}

{$DEFINE VCLUB_USE_ESTADISTICAS}
{$DEFINE VCLUB_USE_ADVANCED_SQL}

// Si VCLUB_USE_SUPERUSER está definido el usuario con carned ###SUPER*USER###
// tendra todas las peliculas de cortesia
{x$DEFINE VCLUB_USE_SUPERUSER}

