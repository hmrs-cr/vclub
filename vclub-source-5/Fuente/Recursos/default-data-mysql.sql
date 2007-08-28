/*
 *     HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
 *     Copyright (C) 2001-2007  Hector Mauricio Rodriguez Segura ranametal at users.sourceforge.net
 *
 *     Script de definicion de la base de datos de HM VClub 5 (MySQL)
 *
 */

BEGIN;

/*
  La base de datos principal se debe de llamar hmvclub y la base de datos de ejemplo hmvclubdemo
  Aunque cualquier nombre puede ser usado para la base de datos principal, HM VClub crea y usa
  por defecto una base de datos llamada hmvclub

CREATE DATABASE hmvclub;                          */


/*************************************************************************************
 *
 *                            TABLES
 *
 *************************************************************************************/


/*
 *   Tabla clientes
 */
-- TABLE Clientes BEGIN
CREATE TABLE  IF NOT EXISTS Clientes (
Carned           VARCHAR(16)  NOT NULL,
Nombre           VARCHAR(64)  NOT NULL,
Direccion        VARCHAR(128) NULL,
Telefono         VARCHAR(64)  NULL,
Cedula           VARCHAR(32)  NULL,
Email            VARCHAR(64)  NULL,
Nacimiento       DATE NULL,
AltamenteMoroso  ENUM('N','Y') DEFAULT 'N',
CortesiaCount    INTEGER NULL,
AnuladasCount    INTEGER NULL,
FechaIng         TIMESTAMP DEFAULT NOW(),
Notas            TEXT NULL,

PRIMARY KEY (Carned),
KEY ClientesByNombre (Nombre  ASC)
);
-- TABLE END

/*
 *   Tabla autoriza
 */
-- TABLE Autoriza BEGIN
CREATE TABLE IF NOT EXISTS  Autoriza (
Id         INTEGER NOT NULL auto_increment,
ClienteId  VARCHAR(16) NOT NULL,
Nombre     VARCHAR(64) NULL,
Cedula     VARCHAR(32) NULL,
Relacion   VARCHAR(32) NULL,

PRIMARY KEY (Id),
KEY AutorizaByCliId (ClienteId  ASC),
KEY AutorizaByNombre(Nombre  ASC)
);
-- TABLE END

/*
 *   Tabla peliculas
 */
-- TABLE Peliculas BEGIN
CREATE TABLE  IF NOT EXISTS Peliculas (
Codigo      VARCHAR(16) NOT NULL,
Titulo      VARCHAR(64) NOT NULL,
Genero      VARCHAR(16) NULL,
Formato     VARCHAR(8)  NULL,
Duracion    VARCHAR(8)  NULL,
Precio      FLOAT NOT NULL,
Copias      INTEGER DEFAULT 1,
Disponible  INTEGER DEFAULT 1,
Ano         VARCHAR(8) NULL,
Actor       VARCHAR(32) NULL,
Director    VARCHAR(32) NULL,
FechaIng    TIMESTAMP DEFAULT NOW(),
Notas       TEXT  NULL,

PRIMARY KEY (Codigo),
KEY PeliculasByTitulo (Titulo  ASC),
KEY PeliculasByGenero (Genero  ASC)
);
-- TABLE END

/*
 *   Tabla formatos
 */
-- TABLE Formatos BEGIN
CREATE TABLE  IF NOT EXISTS Formatos (
Formato  VARCHAR(16) NOT NULL,
Multa    FLOAT  NULL,

PRIMARY KEY (Formato)
);
-- TABLE END

/*
 *   Tabla alquiladas
 */
-- TABLE Alquiladas BEGIN
CREATE TABLE  IF NOT EXISTS Alquiladas (
Id              VARCHAR(32) NOT NULL,  /* <-- Cambiar a numero entero autoincrementado */
ClienteId       VARCHAR(16) NOT NULL,
PeliculaId      VARCHAR(16) NOT NULL,
Fecha           TIMESTAMP DEFAULT NOW(),
Devolucion      DATE NULL,
Precio          FLOAT NOT NULL,
Pagada          ENUM('N','Y') DEFAULT 'N',
MultaCancelada  ENUM('N','Y') DEFAULT 'N',
DeudaId         INTEGER NULL,
ContaId         INTEGER NULL,
Cortesia        ENUM('N','Y') DEFAULT 'N',
ContaIds        TEXT  NULL,

PRIMARY KEY (Id),
KEY AlquiladasByPeliId (PeliculaId ASC),
KEY AlquiladasByCliId (ClienteId ASC),
KEY AlquiladasByDeudaId (DeudaId ASC),
KEY AlquiladasByFecha (Fecha DESC)
);
-- TABLE END

/*
 *   Tabla conta
 */
-- TABLE Conta BEGIN
CREATE TABLE IF NOT EXISTS Conta (
Id             INTEGER NOT NULL auto_increment,
Fecha          DATE NULL,
Hora           TIME NULL,
CarnedCliente  VARCHAR(16) NULL,
Ingreso        FLOAT NOT NULL,
Consepto       VARCHAR(48) NULL,

PRIMARY KEY (Id),
KEY ContaByFechaHora (Fecha DESC,Hora DESC),
KEY ContaByCliId (CarnedCliente ASC)
);
-- TABLE END

/*
 *   Tabla deudas
 */
-- TABLE Deudas BEGIN
CREATE TABLE IF NOT EXISTS Deudas (
Id         INTEGER NOT NULL auto_increment,
Fecha      DATE NULL,
Hora       TIME NULL,
ClienteId  VARCHAR(16) NOT NULL,
Monto      FLOAT  NOT NULL,
Consepto   VARCHAR(48) NULL,

PRIMARY KEY (Id),
KEY DeudasByFechaHora (Fecha  DESC, Hora DESC),
KEY DeudasByClienteId (ClienteId  ASC)
);
-- TABLE END

/*
 *   Tabla vistas
 */
-- TABLE Vistas BEGIN
CREATE TABLE  IF NOT EXISTS Vistas (
ClienteId   VARCHAR(16) NOT NULL,
PeliculaId  VARCHAR(16) NOT NULL,
LastDate    DATE NULL,
Count       INTEGER DEFAULT 1,
LastReturn  DATE NULL,

PRIMARY KEY (ClienteId,PeliculaId)
);
-- TABLE END

-- TABLE Settings BEGIN
CREATE TABLE IF NOT EXISTS Settings (
OptName   VARCHAR(16) NOT NULL,
OptValue  VARCHAR(64),

PRIMARY KEY (OptName)
);
-- TABLE END



/*************************************************************************************
 *
 *                            TRIGGERS
 *
 *************************************************************************************/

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
  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;
  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = OLD.Codigo;
END
-- TRIGGER END

COMMIT;
