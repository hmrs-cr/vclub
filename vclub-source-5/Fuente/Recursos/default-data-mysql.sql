BEGIN;

/*
 *   Se crea la base de datos
 */
CREATE DATABASE IF NOT EXISTS hmvclub;

/*
 *   Tabla clientes
 */
CREATE TABLE  IF NOT EXISTS Clientes (
Carned VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Nombre VARCHAR(64)  NULL,
Direccion VARCHAR(128)  NULL,
Telefono VARCHAR(64)  NULL,
Cedula VARCHAR(32)  NULL,
Email VARCHAR(64)  NULL,
Nacimiento DATE  NULL,
AltamenteMoroso ENUM('N','Y')  NULL,
CortesiaCount INTEGER  NULL,
AnuladasCount INTEGER  NULL,
Notas TEXT  NULL);

CREATE INDEX ClientesByNombre ON Clientes(Nombre  ASC);

/*
 *   Tabla autoriza
 */
CREATE TABLE IF NOT EXISTS  Autoriza (
ClienteId VARCHAR(16)  NULL,
Nombre VARCHAR(64)  NULL,
Cedula VARCHAR(32)  NULL,
Relacion VARCHAR(32)  NULL);

CREATE INDEX AutorizaByCliId ON Autoriza(ClienteId  ASC);
CREATE INDEX AutorizaByNombre ON Autoriza(Nombre  ASC);


/*
 *   Tabla peliculas
 */
CREATE TABLE  IF NOT EXISTS Peliculas (
Codigo VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Titulo VARCHAR(64)  NULL,
Genero VARCHAR(16)  NULL,
Formato VARCHAR(8)  NULL,
Duracion VARCHAR(8)  NULL,
Precio FLOAT  NULL,
Copias INTEGER  NULL,
Disponible INTEGER  NULL,
Ano VARCHAR(8)  NULL,
Actor VARCHAR(32)  NULL,
Director VARCHAR(32)  NULL,
Notas TEXT  NULL);

CREATE INDEX PeliculasByTitulo ON Peliculas(Titulo  ASC);
CREATE INDEX PeliculasByGenero ON Peliculas(Genero  ASC);

/*
 *   Tabla formatos
 */
CREATE TABLE  IF NOT EXISTS Formatos (
Formato VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Multa FLOAT  NULL);

/*
 *   Tabla alquiladas
 */
CREATE TABLE  IF NOT EXISTS Alquiladas (
Id VARCHAR(32)  UNIQUE NOT NULL PRIMARY KEY,
ClienteId VARCHAR(16)  NULL,
PeliculaId VARCHAR(16)  NULL,
Fecha TIMESTAMP  NULL,
Devolucion DATE  NULL,
Precio FLOAT  NULL,
Pagada ENUM('N','Y')  NULL,
MultaCancelada ENUM('N','Y')  NULL,
DeudaId INTEGER  NULL,
ContaId INTEGER  NULL,
Cortesia ENUM('N','Y')  NULL,
Selected ENUM('N','Y')  NULL,
MultaSelected ENUM('N','Y')  NULL,
ContaIds TEXT  NULL);

CREATE INDEX AlquiladasByPeliId ON Alquiladas(PeliculaId  ASC);
CREATE INDEX AlquiladasByCliId ON Alquiladas(ClienteId  ASC);
CREATE INDEX AlquiladasByDeudaId ON Alquiladas(DeudaId  ASC);
CREATE INDEX AlquiladasByFecha ON Alquiladas(Fecha  DESC);


/*
 *   Tabla conta
 */
CREATE TABLE IF NOT EXISTS Conta (
Id INTEGER  NULL PRIMARY KEY,
Fecha DATE  NULL,
Hora TIME  NULL,
CarnedCliente VARCHAR(16)  NULL,
Ingreso FLOAT  NULL,
Consepto VARCHAR(48)  NULL);

CREATE INDEX ContaByFechaHora ON Conta(Fecha  DESC,Hora  DESC);
CREATE INDEX ContaByCliId ON Conta(CarnedCliente  ASC);


/*
 *   Tabla deudas
 */
CREATE TABLE  IF NOT EXISTS Deudas (
Id INTEGER  UNIQUE NOT NULL PRIMARY KEY,
Fecha DATE  NULL,
Hora TIME  NULL,
ClienteId VARCHAR(16)  NULL,
Monto FLOAT  NULL,
Consepto VARCHAR(48)  NULL,
Selected ENUM('N','Y')  NULL);

CREATE INDEX DeudasByFechaHora ON Deudas(Fecha  DESC, Hora DESC);
CREATE INDEX DeudasByClienteId ON Deudas(ClienteId  ASC);


/*
 *   Tabla vistas
 */
CREATE TABLE  IF NOT EXISTS Vistas (
ClienteId VARCHAR(16)  NULL,
PeliculaId VARCHAR(16)  NULL,
LastDate DATE  NULL,
Count INTEGER  NULL,
LastReturn DATE  NULL,
PRIMARY KEY (ClienteId,PeliculaId));



/*
 *  Triggers no son compatibles con MySQL

CREATE TRIGGER IF NOT EXISTS OnUpdateClienteId AFTER UPDATE OF Carned ON Clientes
FOR EACH ROW BEGIN
  UPDATE Alquiladas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Autoriza SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Conta SET CarnedCliente = NEW.Carned WHERE CarnedCliente = OLD.Carned;
  UPDATE Deudas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Vistas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
END;

CREATE TRIGGER IF NOT EXISTS  OnUpdatePeliculaId AFTER UPDATE OF Codigo ON Peliculas
FOR EACH ROW BEGIN
  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;
  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;
END;
*/

COMMIT;
