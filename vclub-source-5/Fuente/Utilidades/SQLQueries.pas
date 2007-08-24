unit SQLQueries;

interface

const
  { SQL Queries }

  sSQLSelectFactNum = 'SELECT Value FROM Settings WHERE ValName = ''FactCount''';
  sSQLUpdateFactNum = 'UPDATE Settings SET Value = ''%d'' WHERE ValName = ''FactCount''';
  sSQLInsertFactNum = 'INSERT INTO Settings VALUES(''FactCount'', ''1'')'; 

  sTruncateTable = 'TRUNCATE TABLE  %s';
  
  sSQLUpdateAlquiladasDevolucion = 'UPDATE Alquiladas SET Devolucion = ''%s'' WHERE Id = ''%s''';
  sSQLUpdateAnuladasCount = 'UPDATE Clientes SET AnuladasCount = AnuladasCount + 1 WHERE Carned = ''%s''';

  sSQLMontoFromDeudas = 'SELECT Monto FROM Deudas WHERE Id = %d';
  sSQLDeleteFromContaById = 'DELETE FROM Conta WHERE Id = %s';
  
  sSQLIngresoFromConta = 'SELECT Ingreso FROM Conta WHERE Id = %d';

  sSQLClienteDeudoso = 'SELECT ClienteId FROM Deudas WHERE ClienteId = ''%s'' LIMIT 1';

  sSQLClienteMoroso = 'SELECT ClienteId FROM Alquiladas WHERE ' +
    'Devolucion < ''%s'' AND ClienteId = ''%s'' LIMIT 1';
    
  // Obtiene la lista de clientes morosos
  SSQLMorosos = 'SELECT DISTINCT ClienteId, Nombre FROM Alquiladas, Clientes WHERE ' +
    'Devolucion < ''%s'' AND ClienteId = Carned ORDER BY ClienteId';
    
  // Obtiene el total de registros del historial de alquileres de sierto cliente o
  // pelicula
  SSQLTotalVistas = 'SELECT Count(%s) AS Total FROM Vistas WHERE %s="%s"';

  // Obtiene el historial de alquiler de sierto cliente
  SSQLVistasClientes = 'SELECT * FROM Vistas WHERE ClienteId="%s" ORDER BY LastDate DESC';

  // Obtiene el historial de alquiler de sierta pelicula
  SSQLVistasPeliculas = 'SELECT * FROM Vistas WHERE PeliculaId="%s" ORDER BY LastDate DESC';

  SSQLPeliCountByCliente = 'SELECT SUM(Vistas."Count") AS Total FROM Vistas WHERE ClienteId="%s"';


  sSQLAlquiladasAll = 'SELECT PeliculaId, ClienteId, Devolucion FROM Alquiladas ORDER BY Fecha DESC';
  sSQLAlquiladasByDateCliente = 'SELECT PeliculaId, ClienteId, Devolucion FROM Alquiladas WHERE ' +
    '(Fecha BETWEEN ''%s 00:00:00'' AND ''%s 23:59:59'') AND PeliculaId LIKE ''%s'' ORDER BY Fecha DESC';
  sSQLAlquildasByDate = 'SELECT PeliculaId, ClienteId, Devolucion FROM Alquiladas WHERE (Fecha BETWEEN ''%s 00:00:00'' AND ''%s 23:59:59'') ORDER BY Fecha DESC';
 sSQLAlquildasByCliente = 'SELECT PeliculaId, ClienteId, Devolucion FROM Alquiladas WHERE PeliculaId LIKE ''%s'' ORDER BY Fecha DESC';


  sSQLIngresosDate = 'SELECT * FROM Conta WHERE (Fecha BETWEEN ''%s'' AND ''%s'') ORDER BY Fecha DESC, Hora DESC';
  sSQLIngresosAll = 'SELECT * FROM Conta ORDER BY Fecha DESC, Hora DESC';
  sSQLIngresByCliente = 'SELECT * FROM Conta WHERE (CarnedCliente LIKE ''%s'') ORDER BY Fecha DESC, Hora DESC';
  sSQLIngresByDateCliente = 'SELECT * FROM Conta WHERE ' +
    '(Fecha BETWEEN ''%s'' AND ''%s'') AND (CarnedCliente LIKE ''%s'') ORDER BY Fecha DESC, Hora DESC';

  sSQLSelectIdFromConta = 'SELECT Id FROM Conta WHERE Id = %d';
  sSQLInsertConta = 'INSERT INTO Conta VALUES(''%d'', ''%s'', ''%s'', ''%s'', ''%s'', ''%s'')';

  sSQLSelectIdFromDeudas = 'SELECT Id FROM Deudas WHERE Id = %d';
  sSQLInsertDeudas = 'INSERT INTO Deudas VALUES(''%d'', ''%s'', ''%s'', ''%s'', ''%s'', ''%s'')';


  SSQLTotalIngresosDate = 'SELECT SUM(Ingreso) as Total FROM Conta WHERE (Fecha BETWEEN "%s" AND "%s")';
  sSQLTotalIngresosAll = 'SELECT SUM(Ingreso) as Total FROM Conta';
  sSQLTotalIngresByCliente = 'SELECT SUM(Ingreso) as Total FROM Conta WHERE (CarnedCliente = "%s")';
  
  sSQLTotalIngresByDateCliente = 'SELECT SUM(Ingreso) as Total FROM Conta WHERE ' +
    '(Fecha BETWEEN "%s" AND "%s") AND (CarnedCliente = "%s")';

  SSQLPelisConMulta = 'SELECT Id, PeliculaId, Precio, MultaCancelada, ' +
    'Fecha, Devolucion, DeudaId, ContaId FROM Alquiladas WHERE ClienteId = ''%s'' AND ' +
    'MultaCancelada = ''N'' AND Devolucion < ''%s'' ORDER BY Fecha DESC';

  SSQLInsertIntoVistas = 'INSERT INTO Vistas VALUES (''%s'', ''%s'', ''%s'', ''%s'', ''%s'')';
  SSQLSelectFromVistas = 'SELECT * FROM Vistas WHERE ClienteId=''%s'' AND PeliculaId=''%s''';

  SSQLPelisSinPagar = 'SELECT Id, PeliculaId, Precio, Pagada, Fecha, DeudaId, ContaId ' +
   'FROM Alquiladas WHERE ClienteId = ''%s'' AND  Pagada = ''N'' AND ' +
   'Cortesia = ''N'' ORDER BY Fecha DESC';


  sSQLDeleteConta = 'DELETE FROM Conta WHERE (Fecha BETWEEN "%s" AND "%s")';

  // Estadisticas
  SClientesStaticsSQL = 'SELECT ClienteId, COUNT(ClienteId) AS Total FROM Vistas ' +
    'WHERE (LastDate BETWEEN "%s" AND "%s") GROUP BY ClienteId ORDER BY Total DESC LIMIT 100';
  SPeliculasStaticsSQL = 'SELECT PeliculaId, COUNT(PeliculaId) AS Total FROM Vistas ' +
    'WHERE (LastDate BETWEEN "%s" AND "%s") GROUP BY PeliculaId ORDER BY Total DESC LIMIT 100';

  // Selecciona la suma total de cantidades recaudades por año en el rango de fechas indicado
  sSQLContaByYear = 'SELECT YEAR(Fecha) as Ano, SUM(Ingreso) AS Total FROM Conta ' +
    'WHERE Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY Ano ORDER BY Ano';

  // Selecciona la suma total de cantidades recaudades por mes en el rango de fechas indicado
  sSQLContaByMes = 'SELECT YEAR(Fecha) as Ano, MONTH(Fecha) as Mes, SUM(Ingreso) ' +
    'AS Total FROM Conta WHERE Fecha BETWEEN ''%s'' AND ''%s'' GROUP BY Ano, ' +
    'Mes ORDER BY Ano, Mes';

  // Selecciona la suma total de cantidades recaudades por dia en el rango de fechas indicado
  sSQLContaByDay = 'SELECT Fecha, SUM(Ingreso) AS Total FROM Conta WHERE Fecha ' +
    'BETWEEN ''%s'' AND ''%s'' GROUP BY Fecha ORDER BY Fecha';

  sSQLGetYears = 'SELECT YEAR(Fecha) as Ano FROM Conta GROUP BY Ano ORDER BY Ano';

implementation

end.
