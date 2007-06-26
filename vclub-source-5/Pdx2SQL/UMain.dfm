object MainFrom: TMainFrom
  Left = 243
  Top = 138
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'HM VClub 5 - Paradox a SQL'
  ClientHeight = 520
  ClientWidth = 452
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 337
    Height = 241
    Caption = 'Base de datos Paradox'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 147
      Height = 13
      Caption = 'Directorio de la Base de Datos:'
    end
    object Label2: TLabel
      Left = 16
      Top = 80
      Width = 134
      Height = 13
      Caption = 'Tablas en la Base de Datos:'
    end
    object PdxDataDirEdt: TEdit
      Left = 16
      Top = 40
      Width = 273
      Height = 21
      Color = clInactiveCaptionText
      ReadOnly = True
      TabOrder = 0
    end
    object Button1: TButton
      Left = 296
      Top = 40
      Width = 25
      Height = 21
      Caption = '...'
      TabOrder = 1
      OnClick = Button1Click
    end
    object PdxTablesListBox: TListBox
      Left = 16
      Top = 96
      Width = 305
      Height = 129
      ItemHeight = 13
      TabOrder = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 264
    Width = 345
    Height = 225
    Caption = 'Base de Datos SQL'
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 32
      Width = 112
      Height = 13
      Caption = 'Tipo de Base de Datos:'
    end
    object SQLDBTypeComboBox: TComboBox
      Left = 144
      Top = 32
      Width = 81
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 0
      Text = 'SQLite'
      OnChange = SQLDBTypeComboBoxChange
      Items.Strings = (
        'SQLite'
        'MySQL')
    end
    object Notebook: TNotebook
      Left = 8
      Top = 64
      Width = 329
      Height = 153
      TabOrder = 1
      object TPage
        Left = 0
        Top = 0
        Caption = 'SQLite'
        object Label6: TLabel
          Left = 8
          Top = 16
          Width = 138
          Height = 13
          Caption = 'Archivo de la Base de Datos:'
        end
        object SQLiteFileNameEdit: TEdit
          Left = 8
          Top = 32
          Width = 273
          Height = 21
          TabOrder = 0
        end
        object Button2: TButton
          Left = 288
          Top = 32
          Width = 25
          Height = 21
          Caption = '...'
          TabOrder = 1
          OnClick = Button2Click
        end
      end
      object TPage
        Left = 0
        Top = 0
        Caption = 'MySQL'
        object Label5: TLabel
          Left = 8
          Top = 16
          Width = 25
          Height = 13
          Caption = 'Host:'
        end
        object Label4: TLabel
          Left = 8
          Top = 48
          Width = 39
          Height = 13
          Caption = 'Usuario:'
        end
        object Label7: TLabel
          Left = 8
          Top = 80
          Width = 30
          Height = 13
          Caption = 'Clave:'
        end
        object Label8: TLabel
          Left = 8
          Top = 112
          Width = 73
          Height = 13
          Caption = 'Base de Datos:'
        end
        object Edit1: TEdit
          Left = 96
          Top = 16
          Width = 153
          Height = 21
          TabOrder = 0
          Text = 'Edit1'
        end
        object Edit3: TEdit
          Left = 96
          Top = 48
          Width = 153
          Height = 21
          TabOrder = 1
          Text = 'Edit1'
        end
        object Edit2: TEdit
          Left = 96
          Top = 80
          Width = 153
          Height = 21
          TabOrder = 2
          Text = 'Edit2'
        end
        object Edit4: TEdit
          Left = 96
          Top = 112
          Width = 153
          Height = 21
          TabOrder = 3
          Text = 'Edit4'
        end
      end
    end
  end
  object Button3: TButton
    Left = 360
    Top = 16
    Width = 75
    Height = 25
    Caption = '&Expotar'
    TabOrder = 2
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 360
    Top = 48
    Width = 75
    Height = 25
    Caption = '&Cerrar'
    TabOrder = 3
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 368
    Top = 464
    Width = 75
    Height = 25
    Caption = 'Acerca de...'
    TabOrder = 4
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 501
    Width = 452
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object SQLConnection: TZConnection
    Protocol = 'sqlite-3'
    Database = 'D:\Documents and Settings\hm\Escritorio\PRueba.vcdb'
    Left = 296
    Top = 280
  end
  object SQLProcessorCreateDB: TZSQLProcessor
    ParamCheck = False
    Params = <>
    Script.Strings = (
      'CREATE TABLE Alquiladas ('
      'Id VARCHAR(32)  UNIQUE NOT NULL PRIMARY KEY,'
      'ClienteId VARCHAR(16)  NULL,'
      'PeliculaId VARCHAR(16)  NULL,'
      'Fecha TIMESTAMP  NULL,'
      'Devolucion DATE  NULL,'
      'Precio FLOAT  NULL,'
      'Pagada BOOLEAN  NULL,'
      'MultaCancelada BOOLEAN  NULL,'
      'DeudaId INTEGER  NULL,'
      'ContaId INTEGER  NULL,'
      'Cortesia BOOLEAN  NULL,'
      'Selected BOOLEAN  NULL,'
      'MultaSelected BOOLEAN  NULL,'
      'ContaIds TEXT  NULL'
      ');'
      ''
      'CREATE TABLE Autoriza ('
      'ClienteId VARCHAR(16)  NULL,'
      'Nombre VARCHAR(64)  NULL,'
      'Cedula VARCHAR(32)  NULL,'
      'Relacion VARCHAR(32)  NULL'
      ');'
      ''
      'CREATE TABLE Clientes ('
      'Carned VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,'
      'Nombre VARCHAR(64)  NULL,'
      'Direccion VARCHAR(128)  NULL,'
      'Telefono VARCHAR(64)  NULL,'
      'Cedula VARCHAR(32)  NULL,'
      'Email VARCHAR(64)  NULL,'
      'Nacimiento DATE  NULL,'
      'AltamenteMoroso BOOLEAN  NULL,'
      'CortesiaCount INTEGER  NULL,'
      'AnuladasCount INTEGER  NULL,'
      'Notas TEXT  NULL'
      ');'
      ''
      'CREATE TABLE Conta ('
      'Id INTEGER  NULL PRIMARY KEY,'
      'Fecha DATE  NULL,'
      'Hora TIME  NULL,'
      'CarnedCliente VARCHAR(16)  NULL,'
      'Ingreso fLOAT  NULL,'
      'Consepto VARCHAR(48)  NULL'
      ');'
      ''
      'CREATE TABLE Deudas ('
      'Id INTEGER  UNIQUE NOT NULL PRIMARY KEY,'
      'Fecha DATE  NULL,'
      'Hora TIME  NULL,'
      'ClienteId VARCHAR(16)  NULL,'
      'Monto fLOAT  NULL,'
      'Consepto VARCHAR(48)  NULL,'
      'Selected BOOLEAN  NULL'
      ');'
      ''
      'CREATE TABLE Formatos ('
      'Formato VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,'
      'Multa fLOAT  NULL'
      ');'
      ''
      'CREATE TABLE Peliculas ('
      'Codigo VARCHAR(16)  UNIQUE NOT NULL PRIMARY KEY,'
      'Titulo VARCHAR(64)  NULL,'
      'Genero VARCHAR(16)  NULL,'
      'Formato VARCHAR(8)  NULL,'
      'Duracion VARCHAR(8)  NULL,'
      'Precio FLOAT  NULL,'
      'Copias INTEGER  NULL,'
      'Disponible INTEGER  NULL,'
      'Ano VARCHAR(8)  NULL,'
      'Actor VARCHAR(32)  NULL,'
      'Director VARCHAR(32)  NULL,'
      'Notas TEXT  NULL'
      ');'
      ''
      'CREATE TABLE Vistas ('
      'ClienteId VARCHAR(16)  NULL,'
      'PeliculaId VARCHAR(16)  NULL,'
      'LastDate DATE  NULL,'
      'Count INTEGER  NULL,'
      'LastReturn DATE  NULL,'
      'PRIMARY KEY (ClienteId,PeliculaId)'
      ');'
      ''
      'CREATE INDEX AlquiladasByPeliId ON Alquiladas('
      'PeliculaId  ASC'
      ');'
      ''
      'CREATE INDEX AlquiladasByCliId ON Alquiladas('
      'ClienteId  ASC'
      ');'
      ''
      'CREATE INDEX AlquiladasByDeudaId ON Alquiladas('
      'DeudaId  ASC'
      ');'
      ''
      'CREATE INDEX AlquiladasByFecha ON Alquiladas('
      'Fecha  ASC'
      ');'
      ''
      'CREATE INDEX AutorizaByCliId ON Autoriza('
      'ClienteId  ASC'
      ');'
      ''
      'CREATE INDEX AutorizaByNombre ON Autoriza('
      'Nombre  ASC'
      ');'
      ''
      'CREATE INDEX ClientesByNombre ON Clientes('
      'Nombre  ASC'
      ');'
      ''
      'CREATE INDEX ContaByFechaHora ON Conta('
      'Fecha  ASC,'
      'Hora  ASC'
      ');'
      ''
      'CREATE INDEX ContaByCliId ON Conta('
      'CarnedCliente  ASC'
      ');'
      ''
      'CREATE INDEX DeudasByFechaHora ON Deudas('
      'Fecha  ASC,'
      'Hora  ASC'
      ');'
      ''
      'CREATE INDEX DeudasByClienteId ON Deudas('
      'ClienteId  ASC'
      ');'
      ''
      'CREATE INDEX PeliculasByTitulo ON Peliculas('
      'Titulo  ASC'
      ');'
      ''
      'CREATE INDEX PeliculasByGenero ON Peliculas('
      'Genero  ASC'
      ');')
    Connection = SQLConnection
    Delimiter = ';'
    Left = 368
    Top = 272
  end
  object PdxTable: TTable
    DatabaseName = 'PdxDB'
    TableType = ttParadox
    Left = 248
    Top = 72
  end
  object PdxDatabase: TDatabase
    DatabaseName = 'PdxDB'
    DriverName = 'STANDARD'
    SessionName = 'Default'
    Left = 208
    Top = 72
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'vcdb'
    Filter = 
      'Archivo SQLite de HM VClub (*.vcdb)|*.vcdb|Todos los archivos (*' +
      '.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 296
    Top = 432
  end
  object SQLTable: TZTable
    Connection = SQLConnection
    Left = 256
    Top = 320
  end
  object ZQuery1: TZQuery
    Connection = SQLConnection
    SQL.Strings = (
      'CREATE TRIGGER OnUpdatePeliculaId UPDATE OF Codigo ON Peliculas'
      'BEGIN'
      
        '  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId' +
        ' = OLD.Codigo;'
      
        '  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = O' +
        'LD.Codigo;'
      'END;')
    Params = <>
    Left = 296
    Top = 320
  end
  object SQLProcessorCreateTriggers: TZSQLProcessor
    ParamCheck = False
    Params = <>
    Script.Strings = (
      'CREATE TRIGGER OnUpdateClienteId  UPDATE OF Carned ON Clientes'
      'BEGIN'
      
        '  UPDATE Alquiladas SET ClienteId = NEW.Carned WHERE ClienteId =' +
        ' OLD.Carned;'
      
        '  UPDATE Autoriza SET ClienteId = NEW.Carned WHERE ClienteId = O' +
        'LD.Carned;'
      
        '  UPDATE Conta SET CarnedCliente = NEW.Carned WHERE CarnedClient' +
        'e = OLD.Carned;'
      
        '  UPDATE Deudas SET ClienteId = NEW.Carned WHERE ClienteId = OLD' +
        '.Carned;'
      
        '  UPDATE Vistas SET ClienteId = NEW.Carned WHERE ClienteId = OLD' +
        '.Carned;'
      'END;'
      ''
      'CREATE TRIGGER OnUpdatePeliculaId UPDATE OF Codigo ON Peliculas'
      'BEGIN'
      
        '  UPDATE Alquiladas SET PeliculaId = NEW.Codigo WHERE PeliculaId' +
        ' = OLD.Codigo;'
      
        '  UPDATE Vistas SET PeliculaId = NEW.Codigo WHERE PeliculaId = O' +
        'LD.Codigo;'
      'END;'
      '')
    Connection = SQLConnection
    Delimiter = ';'
    OnError = SQLProcessorCreateTriggersError
    Left = 368
    Top = 304
  end
end
