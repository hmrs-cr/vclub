program hmvclub;
{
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
}

{ Programa principal }

{ $Id: hmvclub.dpr,v 1.11 2007/07/31 21:41:46 ranametal Exp $ }

{%File 'Utilidades\Config.inc'}
{$R 'Recursos\HMRes.res' 'Recursos\HMRes.rc'}

uses
  XPTheme in 'Utilidades\XPTheme.pas',
  Forms,
  ExceptionHandler in 'Utilidades\ExceptionHandler.pas',
  InstanceControl in 'Utilidades\InstanceControl.pas',
  UPrinsipal in 'UPrinsipal.pas' {VC2MainForm},
  UClientesVistaRegilla in 'UClientesVistaRegilla.pas' {ClientesVistaRegilla: TFrame},
  UClientesVistaForm in 'UClientesVistaForm.pas' {ClientesVistaForm: TFrame},
  UModulo in 'UModulo.pas' {Modulo: TDataModule},
  UPeliculasVistaForm in 'UPeliculasVistaForm.pas' {PeliculasVistaForm: TFrame},
  UPeliculasVistaRegilla in 'UPeliculasVistaRegilla.pas' {PeliculasVistaRegilla: TFrame},
  UAgregarPeliculas in 'UAgregarPeliculas.pas' {AgregarPeliculasFrm},
  UCopia in 'UCopia.pas' {CopiaFrm},
  UOpciones in 'UOpciones.pas' {OpcionesFrm},
  UCobrar in 'UCobrar.pas' {CobrarFrm},
  UYaVistas in 'UYaVistas.pas' {YaVistasFrm},
  UEditCliente in 'UEditCliente.pas' {EditClienteFrm},
  UEditPelicula in 'UEditPelicula.pas' {EditPeliculaFrm},
  UMemo in 'UMemo.pas' {MemoFrm},
  HMUtils in 'Utilidades\HMUtils.pas',
  HMConsts in 'Utilidades\HMConsts.pas',
  UBorrarIngresos in 'UBorrarIngresos.pas' {BorrarIngresosFrm},
  USeguridad in 'USeguridad.pas' {SeguridadFrm},
  UClientesAdicional in 'UClientesAdicional.pas' {ClientesAdicionalFrm},
  UWaitFrm in 'UWaitFrm.pas' {WaitFrm},
  USeleccionarFecha in 'USeleccionarFecha.pas' {SeleccionarFechaFrm},
  UBuscarPelicula in 'UBuscarPelicula.pas' {BuscarPeliculaFrm},
  URespCompConfig in 'URespCompConfig.pas' {RespCompConfigFrm},
  PermUtils in 'Utilidades\PermUtils.pas',
  URestore in 'URestore.pas' {RestoreFrm},
  UDeudas in 'UDeudas.pas' {DeudasFrm},
  UCancelDeudasFrm in 'UCancelDeudasFrm.pas' {CancelDeudadFrm},
  UNuevaDeuda in 'UNuevaDeuda.pas' {NuevaDeudaFrm},
  UDebugFrm in 'UDebugFrm.pas' {DebugFrm},
  UAboutBox in 'UAboutBox.pas' {AboutBoxFrm},
  HMRegistry in 'Utilidades\HMRegistry.pas',
  HMSplashScreen in 'Utilidades\HMSplashScreen.pas',
  VClubConsts in 'Utilidades\VClubConsts.pas',
  UOnlineUpdate in 'UOnlineUpdate.pas' {OnlineUpdateFrm},
  UFormatos in 'UFormatos.pas' {FormatosFrm},
  PrintDBGrid in 'Utilidades\PrintDBGrid.pas',
  UProgressGUI in 'UProgressGUI.pas' {ProgresFrm},
  UAbonoDeudas in 'UAbonoDeudas.pas' {AbonoDeudasFrm},
  UDuplicateEntry in 'UDuplicateEntry.pas' {DuplicateEntryFrm},
  SQLQueries in 'Utilidades\SQLQueries.pas',
  UDBParamsFrm in 'UDBParamsFrm.pas' {ParamsFrm},
  UStartMenuFrm in 'UStartMenuFrm.pas' {StartMenuFrame: TFrame},
  ConvertSQLUtils in 'Utilidades\ConvertSQLUtils.pas';

{$R *.RES}

begin
{$IFDEF VCLUB_USE_MEMCHECK}
  MemChk;
{$ENDIF}
  Application.Initialize;
  InitApplicationTitle;
  if NoHayPaso then Exit;
  VerSplash(Reg.ReadString(SSplash, ''));
  Application.CreateForm(TModulo, Modulo);
  Application.CreateForm(TVC2MainForm, VC2MainForm);
  Application.Run;
end.
