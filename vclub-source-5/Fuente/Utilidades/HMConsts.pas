unit HMConsts;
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

{ Constantes de mensajes }

{ $Id: HMConsts.pas,v 1.20 2007/07/24 19:12:41 ranametal Exp $ }

interface

{$I Config.inc}

resourcestring
  sTextFilePrinter = 'Imprimir a archivo de texto';

  sSQLConnectError = 'Ocurrío un error al conectarse a la base de datos. ' +
    'Por favor revise que la configuración sea la correcta e intentelo de nuevo.' + sLineBreak +
    'El error fue:' + sLineBreak + sLineBreak + '%s';
    
  sMySQLServLabel = 'MySQL Servidor remoto es útil para video clubs ' +
      'con mas de un punto de venta pero requiere la instalación, configuración ' +
      'y puesta a punto de un servidor MySQL,  esto es recomendado que sea ' +
      'realizado por personal técnico capacitado.';
  sMySQLEmbeddedLabel = 'MySQL incrustado es la opción por defecto ' +
      'y es útil para video clubs con un solo punto de venta en el local. ' +
      'No requiere mayor esfuerzo para su configuracón.';

  sAnulandoAlquiler = 'Anulando alquileres...';

   sBackupHeader =
    '-- %s %s Copia de respaldo' + sLineBreak +
    '-- Servidor: %s' + sLineBreak +
    '-- Base de datos: %s' + sLineBreak +
    '-- Tabla: %s' + sLineBreak +
    '-- Usuario: %s' + sLineBreak +
    '-- Registros: %d' + sLineBreak +
    '-- Fecha: %s' + sLineBreak +
    '-- Hora: %s' + sLineBreak;

  sMySQLGoneAway = 'La conexión con es servidor de Base se Datos MySQL se a ' +
    'perdido. Por favor revise que el servidor MySQL se encuentre ejecutándose ' +
    'y funcionando correctamente.';

  sNolibMySQL = 'No se pudo cargar la biblioteca de MySQL. ' +
     'La reinstalación de HM VClub puede solucionar el problema';

  sNoSeConectoMySQLnoHost = 'No se pudo conectar al servidor de Base de Datos "%s". ' +
    'Al parecer ese servidor MySQL no existe. ' +
    'Revise que la configuración sea la correcta he inténtelo de nuevo. ';

  sNoSeConectoMySQL = 'No se pudo conectar al servidor de Base de Datos "%s". ' +
    'Al parecer MySQL no está funcionando. ' +
    'Revise que la configuración sea la correcta he inténtelo de nuevo. ' + sLineBreak + sLineBreak +
    'Si la configuración es correcta revise que el servidor MySQL se encuentre ' +
    'ejecutándose y funcionando correctamente';

  sNoSeConectoMySQLBadUser = 'No se pudo conectar al servidor de Base de Datos "%s". ' +
    'Al parecer el nombre de usuario o contraseña no son válidos. '  + sLineBreak + sLineBreak +
    'Por favor escriba el nombre de usuario o contraseña correctos';

  SNoRemoteHostAllwed = 'Parese que el usuario "%s" no tiene permiso para ' +
    'conectarse al la Base de Datos "%s" en el servidor "%s".' + sLineBreak +
    'Si este es un error de configuración por favor coloque los valores de ' +
    'configuracón correctos de lo contrario configure el servidor MySQL ' +
    'para que acepte conexiones de este usuario.';

  sImprimiendo = 'Imprimiendo ';
  
  SLPeliculas = '%s - Lista de películas';
  SLClientes = '%s - Lista de clientes';
  SLAlquiladas = '%s - Alquiladas en la fecha %s';
  SLAlquiladasRango = '%s - Alquiladas del día %s a %s';
  SLMorosos = '%s - Lista de morosos';
  SLIngresos = '%s - Ingresos para la fecha %s';
  SLIngresosRango = '%s - Ingresos para la fecha %s a %s';
  sIngresosCliente = '%s - Ingresos por el cliente %s';
  sPorElCliente = ' por el cliente %s';
  SLConsulta = '%s - Resultado de consulta';
  SLClientesDeudos = ' - Clientes con deudas pendientes';

  SDemoData = ' - DATOS DE EJEMPLO';

  SResolucion = 'El programa está diseñado para trabajar en un monitor con ' +
                'una resolución mínima de 800x600, si es posible cambie la resolución, ' +
                'de lo contrario es probable que no pueda ver algunas partes de las ventanas.';

  SApagar = 'Antes de apagar el sistema debe cerrar el programa. ¿Desea cerrarlo ahora?';
  SNoConsulta = 'Consulta sin ejecutar';
  SCambiarVistaReg = 'Cambiar a vista de rejilla';
  SCambiarVistaForm = 'Cambiar a vista de formulario';
  SCtrlBlq = 'Controles bloqueados';
  SEClientes = 'Cliente %d de %d';
  SNuevoCliente = 'Nuevo cliente';
  SEPeliculas = 'Película %d de %d';
  SNuevaPelicula = 'Nueva película';
  SFiltradoPor = 'Filtrado por %s';
  SPeliDeHoy = 'Películas alquiladas hoy';
  SPeliOtroDia = 'Películas alquiladas el %s';
  SPeliOtroDiaRango = 'Películas alquiladas del dia %s al %s';
  SPeliculasAlqByCliente = ' por el cliente %s';
  STotal = 'Total: %d';
  SIngresos = 'Ingresos del día %s';
  SIngresosRango = 'Ingresos del día %s al día %s';
  STodasAlquiladas = 'Todas las películas alquiladas';
  SCampReg = '%d campos - %d registros';
  SNoPeliculas = 'No hay películas en la lista';
  SNoDebe = '%s no debe ninguna película';
  STotalIngresos = 'Total de ingresos para el día %s:  %s';
  STotalDeudas = 'Total de deudas pendientes por cobrar: %s';
  STotalIngresosRango = 'Total de ingresos para los dias del %s a %s:  %s';
  sTotalIngresosAll = 'Total de ingresos: %s';
  SNoCliente = 'Ningún cliente con %s "%s"';
  SNoPelicula = 'Ninguna película con %s "%s"';
  SGuardarQry = '¿Desea guardar los cambios de la consulta actual?';
  SPathVClubLic = 'Seleccione la ubicación donde se guardará VClub.lic';
  SYaVistasClientes = 'Películas vistas';
  SPor = ' por '; SEn = ' en ';
  SYaVistasPeliculas = 'Clientes que han visto ';
  SNoDisponibles =  'No hay copias disponibles de "%s"';
  SAgregarALista = 'Agregar a lista de %s';
  SPeliVistasEn = 'Ver solo las películas vistas ';
  SClientesVistasEn = 'Ver solo los clientes que la han visto en ';
  SBorrarCliente = '¿Seguro que desea borrar al cliente %s?';
  SBorrarPelicula = '¿Seguro que desea borrar la película "%s"?';
  SRegresar = '¿Está seguro que el cliente %s devuelve la película "%s"?';
  SRegresarVarias = '¿Está seguro que el cliente %s devuelve las películas siguientes %d películas? %s';
  SYaPelicula = 'Ya hay una película con el código "%s"';
  SYaCliente = 'Ya hay un cliente con el carnet "%s"';
  SNoDupli = 'No se permiten registros duplicados.';
  SErrorNoEsperado = 'Error inesperado. Espere un momento y vuelva a intentarlo más tarde.';
  SRespaldando = 'Respaldando %s';
  sFotografias = 'fotografias';
  SRestaurando = 'Restableciendo %s';
  SRestaurando2 = 'Restaurando datos...';
  SCompactando = 'Compactando %s';
  SNoLista = 'La lista está vacía, presione "Ctrl+Insert" o el botón [+] para agregar elementos a esta';
  SLoad = 'Cargando...';
  SNoTapi = 'Error al cargar TAPI32.DLL';
  SNoFunc = 'Error al cargar función';
  SErrorFatal = '¡ERROR FATAL! La aplicación se cerrará...';
  SYaLaTiene = '%s ya esta viendo "%s". ¿Desea agregarla de nuevo en la lista?';
  SAlquilar = '¿Está seguro que el cliente %s desea alquilar la película "%s"?';
  SFechaPasada = 'La fecha de devolución está en el pasado.';
  SNoCodigo = 'Ninguna película con el código "%s"';
  SNoDir = 'El directorio especificado no existe.';
  SMismoDir = 'El directorio especificado es el mismo que el de la Base de Datos.';
  SCopiaDone = 'Datos copiados correctamente.';
  SZipError = 'Error al comprimir los datos del respaldo. Código de retorno: %d' + sLineBreak + 
    '¿Desea ver la salida del compilador?';
  SComprimiendo = 'Comprimiendo datos';
  SComprimiendoEspere = 'Comprimiendo respaldo por favor espere...';
  SCopiandoDatos = 'Copiando archivo de respaldo';
  SNoCopiler = 'Error al comprimir los datos. Reinstale HM VClub para solucionar el problema.';
  SREstoreDone = 'Datos restaurados correctamente';
  SDestDir = 'Seleccione el directorio destino de la copia:';
  SResDir = 'Seleccione el directorio donde están las copias de las tablas seleccionadas';
  SNoCopia = 'SIN COPIAS';
  SEditCliente = 'Editando cliente';
  SEditPeli = 'Editando película';
  SNoActiva = 'Tabla inactiva';
  STodas = 'TODAS';
  SNoFiltro = '[SIN FILTRO]';
  SFiltroAvanzado = '[AVANZADO]';
  SDSGuardarCambios = '¿Desea guardar los cambios realizados al registro actual?';
  SNoAlcanza = 'El monto con que el cliente paga no alcanza para cubrir el monto total';
  SCobrando = 'Cobrando %d películas y %d multas';
  SCobrarA = 'Cobrar a %s';
  SImprimirTick = '¿Imprimir tiquete?';
  STSubTotal = 'Sub-Total: ';
  SConsepto = 'Concepto: ';
  STDescuento = 'Descuento: ';
  SMontoExtra = 'Extra: ';
  STTotal = '    Total: ';
  SHerramientas = 'Herramientas';
  STEfectivo = ' Efectivo: ';
  STCambio = 'Su cambio: ';
  SNoWord = 'Error al crear documento de Word.'+ sLineBreak +'%s';
  SClienteSinPeliculas = '%s nunca ha alquilado películas.';
  SPeliculaSinClientes = '%s no ha sido vista por ningún cliente.';
  SNoCambiarOpcion = 'No se recomienda cambiar esta opción. ¿Aún así desea cambiarla?';
  SDelColumn = '¿Está seguro que desea borrar la columna %s?';
  SNoCopy = 'Error al copiar datos.';
  SExecSQLDone = 'Consulta de acción ejecutada con éxito.';
  SDangerSQL = 'La acción que esta apunto de realizar alterará significativamente ' +
    'los datos de HM VClub.'+ sLineBreak + sLineBreak +'Confirme que desea continuar:';
  SSQLAborted = 'Acción SQL cancelada.';
  SActualizando = 'Actualizando datos...';
  SEnEjecucion = 'En ejecución desde: ';
  SDataDir = 'Base de datos: ';
  SMySQLDataDir = 'MySQL en "%s" como "%s" con la BD "%s"';
  sMySQLEmbeddedDir = 'MySQL incrustado en %s con la DB "%s"';
  SWorkDir = 'Directorio de trabajo: ';
  SRegName = 'Registrado a nombre de ';
  SRestructurando = 'Reestructurando...';
  SRestructurePromp = 'Si la base de datos contiene muchos datos este proceso '+
    'pude tardar un tiempo considerable.' + sLineBreak + sLineBreak +
    'ATENCION: Se recomienda que haga una copia de respaldo de los datos antes de realizar este proceso.' + sLineBreak + sLineBreak +
    'Confirme que desea continuar:';
  SBorrarIngresosPrompt = '¿Está completamente seguro que desea borrar el historial de ingresos?';
  SBorrando = 'Borrando...';
  SBorrardoInfo = 'Se borraron %d registros del historial de ingresos';
  SDeletingOldBackups = 'Borrando copias de respaldo antiguas';  

  SAnularAlquiler = '¿Está seguro que desea anular el alquiler de la película "%s"?';
  SAnularAlquileres = '¿Está seguro que desea anular los alquileres de las siguientes %d películas? %s';
  SNoAnular = 'No se puede anular el alquiler de la película "%s" porque el tiempo para anular alquileres ya venció.';
  SBorrarImagen = '¿Está seguro que desea borrar la imágen?';
  SCargandoSQL = 'Cargando consulta...';

  {STablaCopiada = 'Se realizó una copia de seguridad de la tabla "%s" ubicada ' +
                  'en el directorio "%s", el día %s a las %s.'+ sLineBreak +
                  'Como resultado se copiaron %d registros desde la tabla original.';}


  SExecSQL = 'Está apunto de ejecutar un script de SQL que alterará los datos ' +
             'de la base de datos.'+ sLineBreak + sLineBreak +'Por favor confirme que realmente desa ejecutarlo:';

  SMultas = '%d multas';
  SAlquileres = '%d alquileres';
  SHecho = '¡Hecho!';


  SSQLDateFormat = 'yyyy-mm-dd';
  SSQLTimeFormat = 'hh:nn:ss';
  SSQLDateTimeFormat = 'yyyy-mm-dd hh:nn:ss';


  {----}
  SIngKeyCaption = 'Esta operación requiere clave de administrador';
  SIngKeyPrompt = 'Por favor ingrese la clave de administrador:';
  SInvalidKey = 'La clave que ingresó es incorrecta.';

  SErrorChangeKey = 'Error inesperado al guardar datos de suguridad.';
  SNoSameKey = 'Las claves que ha escrito no coinciden. Vuelva a escribir la nueva clave en los dos cuadros.';
  SAtLeast1Char = 'Debe escribir al menos un caracter para la clave.';

  SAditionalData = 'Datos adicionales de %s';

  STotal0 = 'El total a pagar es cero.';

  SPeliculas = '%d peliculas';

  SNoPermToDoAction = 'Usted no está autorizado para realizar esta operación. ' +
      'Para hacerlo cierre este mensaje y presione F12 para cambiar a modo ' +
      'administrador.';

  {------}

  SClienteMoroso = 'El cliente %s está moroso y no puede agregar mas películas ' +
    'a su cuenta hasta que devuelva las películas que debe.';

  SNoValidCarned = 'El cliente %s no tiene un número de carnet válido.';
  SCarnedAtLeast1Char = 'El número de carnet debe tener al menos un caracter.';
  SClienteAtLeast1Char = 'El nombre del cliente debe tener al menos un caracter.';
  SCedulaAtLeast1Char = 'El número de cédula debe tener al menos un caracter.';
  SCodigoAtLeast1Char = 'El código de la película debe tener al menos un caracter.';
  STituloAtLeast1Char = 'El título de la película debe tener al menos un caracter.';
  SCantidadMayor0 = 'La cantidad de copias de la película debe ser mayor a cero.';
  SPrecioMayor0 = 'El precio de la película debe ser mayor a cero.';

  SDefaultMorosoMsg = 'Cliente moroso';
  SDefualdDeudosoMsg = 'Cliente con deudas pendientes';
  SDefaultAltamenteMorosoMsg = '*** Cliente ALTAMENTE moroso ***';

  { *** }
  SResClientes = 'Restaurando lista de clientes...';
  SResPelis = 'Restaurando lista de películas...';
  SResAlqui = 'Restaurando lista de películas alquiladas...';
  SResConta = 'Restaurando tabla de ingresos...';
  SResAutoriza = 'Restaurando lista de autorizados';
  SResVistas = 'Restaurando historial de alquileres';
  SResDeudas = 'Restaurando tabla de deudas';
  SResFormatos = 'Restaurando tabla de formatos';
  sResFotos = 'Restaurando fotografías';
  SBatchMoveReport = '%s'+ sLineBreak +'    ChangedCount: %d'+ sLineBreak +'    KeyViolCount: ' +
    '%d'+ sLineBreak +'    MovedCount: %d'+ sLineBreak +'    ProblemCount: %d'+ sLineBreak + sLineBreak;


{$IFDEF VCLUB_USE_ESTADISTICAS}
  SArtFem = 'las ultimas';
  SArtMas = 'los ultimos';
  SClientesChartTitle = 'Los %d clientes más activos en %s %d %s';
  SPeliculasChartTitle = 'Las %d películas más solicitadas en %s %d %s';
  SEstadisticas = 'Estadísticas';
  sContaTitleChartByDay = 'Total de ingresos por día para las fechas entre el' +
    sLineBreak + '%s y el %s';
  sMyLongDateFormat = 'dddd dd "de" mmmm "de" yyyy';
  sContaTitleChartByMes = 'Total de ingresos por mes para los meses entre' +
    sLineBreak + '%s %s y %s %s';
  sContaTitleChartByYear = 'Total de ingresos por año para los años entre' +
    sLineBreak + '%s y %s';
{$ENDIF}

  SconsultaSQL = 'Consulta avanzada SQL';

  SRecrearDB = 'ATENCION: al reconstruir la base de datos perderá TODOS los datos. ' +
    'Haga una copia de seguridad antes de reconstruir la base de datos y restáurela ' +
    'al terminar de reconstruirla.'+ sLineBreak + sLineBreak +'Confirme que desea continuar:';
  SRecrearDBDone = 'Base de datos creada con éxito. Ahora puede restaurar los datos desde su copia de respaldo.';

  SAddDeudaConfirm = '¿Está seguro que desea agregar este monto a las deudas de cliente?';

  SDeudasStatusText = 'Total a pagar %s  -  Seleccionados %d de un total de %d';
  SDelDeudasConfirm = '¿Está seguro que desea eliminar las deudas seleccionadas?';
  SAlquiler = 'Alquiler';
  SMulta = 'Multa';

  SAlquiladasRestoreWarning = 'ATENCION: A seleccionado restaurar la tabla de alquileres ' +
    'usando un método  que puede causar confusión en los datos (películas que ya han sido devueltas aparezcan como ' +
    'alquiladas de nuevo o clientes morosos que en realidad no lo son). Se recomienda ' +
    'usar este método solo cuando hay pérdida total de datos.'+ sLineBreak + sLineBreak +
    'Si lo desea desmarque la casilla "Películas Alquiladas" o seleccione ' +
    '"Actualizar" como el método de restauración si este está disponible.'+ sLineBreak + sLineBreak +
    'Haga click en No para hacer los cambios o haga click en Si para restaurar ' +
    'los datos ahora mismo.';

  SDeudasRestoreWarning = 'ATENCION: A seleccionado restaurar la tabla de deudas ' +
    'usando un método  que puede causar confusión en los datos (deudas canceladas aparecen de nuevo). Se recomienda ' +
    'usar este método solo cuando hay pérdida total de datos.'+ sLineBreak + sLineBreak +
    'Si lo desea desmarque la casilla "Deudas" o seleccione ' +
    '"Actualizar" como el método de restauración si este está disponible.'+ sLineBreak + sLineBreak +
    'Haga click en No para hacer los cambios o haga click en Si para restaurar ' +
    'los datos ahora mismo.';

   SAlquiladasDeudasRestoreWarning =  'ATENCION: A seleccionado restaurar la tabla de deudas y la de alquileres ' +
    'usando un método  que puede causar confusión en los datos (deudas canceladas aparecen de nuevo, películas que ya han sido devueltas aparezcan como ' +
    'alquiladas de nuevo o clientes morosos que en realidad no lo son). Se recomienda ' +
    'usar este método solo cuando hay pérdida total de datos.'+ sLineBreak + sLineBreak +
    'Si lo desea desmarque las casillas "Deudas" y "Películas alquiladas" o seleccione ' +
    '"Actualizar" como el método de restauración si este está disponible.'+ sLineBreak + sLineBreak +
    'Haga click en No para hacer los cambios o haga click en Si para restaurar ' +
    'los datos ahora mismo.';

  SConfirReplaceData = 'Confirme que desea reemplazar los datos actuales con los ' +
    'de esta copia de seguridad.';

  SAlquiladas = ' - Alquiladas: ';
  SClientes = ' - Clientes: ';

  SClienteCortesia = '%s tiene derecho a %d alquileres de cortesía.';

  SValorNoAccesible = 'Valor no accesible';

  SNoAdmin = 'Para cambiar las opciones avanzadas debe tener privilegios de administrador.';
  SNoPassPhrase = 'Debe escribir una palabra clave de al menos 15 caracteres.';

  SWaitWhileRestoringData = 'Por favor espere mientras los datos se restauran...';
  SRestoringDataCaption = 'Restaurando datos de HM VClub...';
  SWaitWhileEncryptingData = 'Por favor espere mientras la base de datos se encripta...';
  SEncryptingDataCaption = 'Encriptando base de datos...';

  SNoDataBase = 'La base de datos de HM VClub no existe. Esto se debe a que ' +
    'esta es la primera vez que ejecuta HM VClub o que perdió los datos ' +
    'y deberá restaurarlos de las copias de respaldo.' + sLineBreak + sLineBreak +
    '¿Desea crear una base de datos vacía?';

  SFaltanTablas = 'Parece ser que faltan tablas de la base de datos, probablemente ' +
    'ha perdido los datos de las tablas faltantes y deberá restaurarlos de las ' +
    'copias de respaldo.' + sLineBreak + sLineBreak +
    'Deberá reconstruir la base de datos y restaurar los datos de las tabla faltantes.' + sLineBreak + sLineBreak +
    'Las tablas faltantes son:' + sLineBreak + sLineBreak + '%s' + sLineBreak +
    '¿Desea reconstruir la base de datos ahora?';

  SCantDownloadVerInfo = 'Ocurrió un error al conectarse con el servidor o al descargar la información de la versión.';
  SNoNewVersion = 'Usted cuenta con la versión más reciente de HM VClub.' +
    sLineBreak + sLineBreak + 'Aún no hay una nueva versión disponible. Por favor inténtelo después.';
  SSearchUpdate = 'Buscando actualización. Por favor espere.';
  SAsk4UpdateConnection = '¿Desea conectarse a Internet para que el programa busque automáticamente una nueva versión de HM VClub?';

  sDVD = 'DVD';
  sVHS = 'VHS';

  SFormatoDuplicado = 'Ya existe un formato con el nombre "%s"';
  SBorrarFormato = '¿Está seguro que desea eliminar el formato %s?';

  SHTMLPrintDescription = 'HTML - Imprime en formato de página web';
  SWordPrintDescription = 'MS Word - Imprime usando MS Word';

  sDeudas = 'Deudas de %s';
  sPagos = 'Pagos realizados por %s';
  sTotalPagos = 'Monto total pagado %s';
  sAbonoMaySaldo = 'El monto del abono es superior al saldo';

  sDefaultConseptoAfiliacion = 'Afiliación';

  sOnlineUpdateDisabled = 'La actualización en linea no se puede usar porque está deshabilitada';

  sNoCambiarFechaMoroso = 'No se puede cambiar la fecha de devolución porque el cliente %s ' +
      'está moroso.';

  sDefaultFactHeader = 'Gracias por preferirnos' + sLineBreak + 'Fact Nº: %.5d';

implementation

   { NADA }

end.
