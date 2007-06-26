unit CreateDB;

interface
uses
  SysUtils;

const
  sSSQLCreateTableAlquiladas =
    'CREATE TABLE Alquiladas (' + sLineBreak +
    'Id VARCHAR(32)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'PeliculaId VARCHAR(16)  NULL,' + sLineBreak +
    'Fecha TIMESTAMP  NULL,' + sLineBreak +
    'Devolucion DATE  NULL,' + sLineBreak +
    'Precio FLOAT  NULL,' + sLineBreak +
    'Pagada BOOLEAN  NULL,' + sLineBreak +
    'MultaCancelada BOOLEAN  NULL,' + sLineBreak +
    'DeudaId INTEGER  NULL,' + sLineBreak +
    'ContaId INTEGER  NULL,' + sLineBreak +
    'Cortesia BOOLEAN  NULL,' + sLineBreak +
    'Selected BOOLEAN  NULL,' + sLineBreak +
    'MultaSelected BOOLEAN  NULL,' + sLineBreak +
    'ContaIds TEXT  NULL);' + sLineBreak +

    'CREATE INDEX AlquiladasByPeliId ON Alquiladas(PeliculaId  ASC);' + sLineBreak +
    'CREATE INDEX AlquiladasByCliId ON Alquiladas(ClienteId  ASC);' + sLineBreak +
    'CREATE INDEX AlquiladasByDeudaId ON Alquiladas(DeudaId  ASC);' + sLineBreak +
    'CREATE INDEX AlquiladasByFecha ON Alquiladas(Fecha  ASC);';

  sSQLCreateTableAutoriza =
    'CREATE TABLE Autoriza (' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'Nombre VARCHAR(64)  NULL,' + sLineBreak +
    'Cedula VARCHAR(32)  NULL,' + sLineBreak +
    'Relacion VARCHAR(32)  NULL);'  + sLineBreak +

    'CREATE INDEX AutorizaByCliId ON Autoriza(ClienteId  ASC);' + sLineBreak +
    'CREATE INDEX AutorizaByNombre ON Autoriza(Nombre  ASC);';

  sSQLCreateTableClientes =
    'CREATE TABLE Clientes (' + sLineBreak +
    'Carned VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Nombre VARCHAR(64)  NULL,' + sLineBreak +
    'Direccion VARCHAR(128)  NULL,' + sLineBreak +
    'Telefono VARCHAR(64)  NULL,' + sLineBreak +
    'Cedula VARCHAR(32)  NULL,' + sLineBreak +
    'Email VARCHAR(64)  NULL,' + sLineBreak +
    'Nacimiento DATE  NULL,' + sLineBreak +
    'AltamenteMoroso BOOLEAN  NULL,' + sLineBreak +
    'CortesiaCount INTEGER  NULL,' + sLineBreak +
    'AnuladasCount INTEGER  NULL,' + sLineBreak +
    'Notas TEXT  NULL);' + sLineBreak +

    'CREATE INDEX ClientesByNombre ON Clientes(Nombre  ASC);';

  sSQLCreateTableConta =
    'CREATE TABLE Conta (' + sLineBreak +
    'Id INTEGER  NULL PRIMARY KEY,' + sLineBreak +
    'Fecha DATE  NULL,' + sLineBreak +
    'Hora TIME  NULL,' + sLineBreak +
    'CarnedCliente VARCHAR(16)  NULL,' + sLineBreak +
    'Ingreso fLOAT  NULL,' + sLineBreak +
    'Consepto VARCHAR(48)  NULL);' + sLineBreak +

    'CREATE INDEX ContaByFechaHora ON Conta(Fecha  ASC,Hora  ASC);' + sLineBreak +
    'CREATE INDEX ContaByCliId ON Conta(CarnedCliente  ASC);';


  sSQLCreateTableDeudas =
    'CREATE TABLE Deudas (' + sLineBreak +
    'Id INTEGER  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Fecha DATE  NULL,' + sLineBreak +
    'Hora TIME  NULL,' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'Monto fLOAT  NULL,' + sLineBreak +
    'Consepto VARCHAR(48)  NULL,' + sLineBreak +
    'Selected BOOLEAN  NULL);' + sLineBreak +

    'CREATE INDEX DeudasByFechaHora ON Deudas(Fecha  ASC,Hora  ASC);' + sLineBreak +
    'CREATE INDEX DeudasByClienteId ON Deudas(ClienteId  ASC);';

  sSQLCrateTableFormatos =
    'CREATE TABLE Formatos (' + sLineBreak +
    'Formato VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Multa fLOAT  NULL);';

  sSQLCreateTablePeliculas =
    'CREATE TABLE Peliculas (' + sLineBreak +
    'Codigo VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,' + sLineBreak +
    'Titulo VARCHAR(64)  NULL,' + sLineBreak +
    'Genero VARCHAR(16)  NULL,' + sLineBreak +
    'Formato VARCHAR(8)  NULL,' + sLineBreak +
    'Duracion VARCHAR(8)  NULL,' + sLineBreak +
    'Precio FLOAT  NULL,' + sLineBreak +
    'Copias INTEGER  NULL,' + sLineBreak +
    'Disponible INTEGER  NULL,' + sLineBreak +
    'Ano VARCHAR(8)  NULL,' + sLineBreak +
    'Actor VARCHAR(32)  NULL,' + sLineBreak +
    'Director VARCHAR(32)  NULL,' + sLineBreak +
    'Notas TEXT  NULL);' + sLineBreak +

    'CREATE INDEX PeliculasByTitulo ON Peliculas(Titulo  ASC);' + sLineBreak +
    'CREATE INDEX PeliculasByGenero ON Peliculas(Genero  ASC);';


  sSQLCreteTableVistas =
    'CREATE TABLE Vistas (' + sLineBreak +
    'ClienteId VARCHAR(16)  NULL,' + sLineBreak +
    'PeliculaId VARCHAR(16)  NULL,' + sLineBreak +
    'LastDate DATE  NULL,' + sLineBreak +
    'Count INTEGER  NULL,' + sLineBreak +
    'LastReturn DATE  NULL,' + sLineBreak +
    'PRIMARY KEY (ClienteId,PeliculaId));';


  sSQLCreteTriggerOnUpdatePeliculaId =
    'CREATE TRIGGER OnUpdatePeliculaId UPDATE OF Codigo ON Peliculas' + sLineBreak +
    'BEGIN' + sLineBreak +
    '  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;' + sLineBreak +
    '  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;' + sLineBreak +
    'END;';

  sSQLCreteTriggerOnUpdateClienteId =
    'CREATE TRIGGER OnUpdateClienteId  UPDATE OF Carned ON Clientes' + sLineBreak +
    'BEGIN' + sLineBreak +
    '  UPDATE Alquiladas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Autoriza SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Conta SET CarnedCliente = NEW.Carned WHERE CarnedCliente = OLD.Carned;' + sLineBreak +
    '  UPDATE Deudas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    '  UPDATE Vistas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;' + sLineBreak +
    'END;';




implementation

end.
