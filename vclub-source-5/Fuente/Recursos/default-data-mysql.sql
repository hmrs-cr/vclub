BEGIN;

/*
 *   Tabla clientes
 */
-- TABLE Clientes BEGIN
CREATE TABLE  IF NOT EXISTS Clientes (
Carned VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Nombre VARCHAR(64)  NULL,
Direccion VARCHAR(128)  NULL,
Telefono VARCHAR(64)  NULL,
Cedula VARCHAR(32)  NULL,
Email VARCHAR(64)  NULL,
Nacimiento DATE  NULL,
AltamenteMoroso ENUM('N','Y') DEFAULT 'N',
CortesiaCount INTEGER  NULL,
AnuladasCount INTEGER  NULL,
FechaIng TIMESTAMP DEFAULT NOW(),
Notas TEXT  NULL);

CREATE INDEX ClientesByNombre ON Clientes(Nombre  ASC);
-- TABLE END

/*
 *   Tabla autoriza
 */
-- TABLE Autoriza BEGIN
CREATE TABLE IF NOT EXISTS  Autoriza (
ClienteId VARCHAR(16)  NOT NULL,
Nombre VARCHAR(64)  NULL,
Cedula VARCHAR(32)  NULL,
Relacion VARCHAR(32)  NULL);

CREATE INDEX AutorizaByCliId ON Autoriza(ClienteId  ASC);
CREATE INDEX AutorizaByNombre ON Autoriza(Nombre  ASC);
-- TABLE END

/*
 *   Tabla peliculas
 */
-- TABLE Peliculas BEGIN
CREATE TABLE  IF NOT EXISTS Peliculas (
Codigo VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Titulo VARCHAR(64)  NOT NULL,
Genero VARCHAR(16)  NULL,
Formato VARCHAR(8)  NULL,
Duracion VARCHAR(8)  NULL,
Precio FLOAT  NOT NULL,
Copias INTEGER DEFAULT 1,
Disponible INTEGER  DEFAULT 1,
Ano VARCHAR(8)  NULL,
Actor VARCHAR(32)  NULL,
Director VARCHAR(32)  NULL,
FechaIng TIMESTAMP DEFAULT NOW(),
Notas TEXT  NULL);

CREATE INDEX PeliculasByTitulo ON Peliculas(Titulo  ASC);
CREATE INDEX PeliculasByGenero ON Peliculas(Genero  ASC);
-- TABLE END

/*
 *   Tabla formatos
 */
-- TABLE Formatos BEGIN
CREATE TABLE  IF NOT EXISTS Formatos (
Formato VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Multa FLOAT  NULL);
-- TABLE END

/*
 *   Tabla alquiladas
 */
-- TABLE Alquiladas BEGIN
CREATE TABLE  IF NOT EXISTS Alquiladas (
Id VARCHAR(32)  UNIQUE NOT NULL PRIMARY KEY,
ClienteId VARCHAR(16)  NOT NULL,
PeliculaId VARCHAR(16)  NOT NULL,
Fecha TIMESTAMP DEFAULT NOW(),
Devolucion DATE  NULL,
Precio FLOAT NOT NULL,
Pagada ENUM('N','Y')  DEFAULT 'N',
MultaCancelada ENUM('N','Y') DEFAULT 'N',
DeudaId INTEGER  NULL,
ContaId INTEGER  NULL,
Cortesia ENUM('N','Y') DEFAULT 'N',
ContaIds TEXT  NULL);

CREATE INDEX AlquiladasByPeliId ON Alquiladas(PeliculaId  ASC);
CREATE INDEX AlquiladasByCliId ON Alquiladas(ClienteId  ASC);
CREATE INDEX AlquiladasByDeudaId ON Alquiladas(DeudaId  ASC);
CREATE INDEX AlquiladasByFecha ON Alquiladas(Fecha  DESC);
-- TABLE END

/*
 *   Tabla conta
 */
-- TABLE Conta BEGIN
CREATE TABLE IF NOT EXISTS Conta (
Id INTEGER  NULL PRIMARY KEY,
Fecha DATE  NULL,
Hora TIME  NULL,
CarnedCliente VARCHAR(16)  NULL,
Ingreso FLOAT NOT NULL,
Consepto VARCHAR(48)  NULL);

CREATE INDEX ContaByFechaHora ON Conta(Fecha  DESC,Hora  DESC);
CREATE INDEX ContaByCliId ON Conta(CarnedCliente  ASC);
-- TABLE END

/*
 *   Tabla deudas
 */
-- TABLE Deudas BEGIN
CREATE TABLE  IF NOT EXISTS Deudas (
Id INTEGER  UNIQUE NOT NULL PRIMARY KEY,
Fecha DATE  NULL,
Hora TIME  NULL,
ClienteId VARCHAR(16) NOT NULL,
Monto FLOAT  NOT NULL,
Consepto VARCHAR(48)  NULL);

CREATE INDEX DeudasByFechaHora ON Deudas(Fecha  DESC, Hora DESC);
CREATE INDEX DeudasByClienteId ON Deudas(ClienteId  ASC);
-- TABLE END

/*
 *   Tabla vistas
 */
-- TABLE Vistas BEGIN
CREATE TABLE  IF NOT EXISTS Vistas (
ClienteId VARCHAR(16)  NOT NULL,
PeliculaId VARCHAR(16)  NOT NULL,
LastDate DATE  NULL,
Count INTEGER  DEFAULT 1,
LastReturn DATE  NULL,
PRIMARY KEY (ClienteId,PeliculaId));
-- TABLE END

-- TABLE Settings BEGIN
CREATE TABLE IF NOT EXISTS Settings (
ValName VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,
Value  VARCHAR(64)
);
-- TABLE END

-- TRIGGER 1 BEGIN
CREATE TRIGGER OnUpdateClienteId AFTER UPDATE ON Clientes
FOR EACH ROW BEGIN
  UPDATE Alquiladas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Autoriza SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Conta SET CarnedCliente = NEW.Carned WHERE CarnedCliente = OLD.Carned;
  UPDATE Deudas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
  UPDATE Vistas SET ClienteId = NEW.Carned WHERE ClienteId = OLD.Carned;
END
-- TRIGGER END

-- TRIGGER 2 BEGIN
CREATE TRIGGER OnUpdatePeliculaId AFTER UPDATE ON Peliculas
FOR EACH ROW BEGIN
  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo ;
  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo ;
END
-- TRIGGER END

COMMIT;
