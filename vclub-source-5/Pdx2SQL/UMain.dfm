object MainFrom: TMainFrom
  Left = 243
  Top = 138
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'HM VClub 5 - Paradox a SQL'
  ClientHeight = 517
  ClientWidth = 444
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
      PageIndex = 1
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
        object HostNameEdit: TEdit
          Left = 96
          Top = 16
          Width = 153
          Height = 21
          TabOrder = 0
          Text = 'localhost'
        end
        object UsuarioEdit: TEdit
          Left = 96
          Top = 48
          Width = 153
          Height = 21
          TabOrder = 1
          Text = 'root'
        end
        object PassEdit: TEdit
          Left = 96
          Top = 80
          Width = 153
          Height = 21
          TabOrder = 2
        end
        object DBNameEdit: TEdit
          Left = 96
          Top = 112
          Width = 153
          Height = 21
          TabOrder = 3
          Text = 'hmvclub'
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
    OnClick = Button5Click
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 498
    Width = 444
    Height = 19
    Panels = <>
    SimplePanel = True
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
  object SQLProcessor: TZSQLProcessor
    Params = <>
    Connection = SQLConnection
    Delimiter = ';'
    Left = 360
    Top = 304
  end
  object SQLConnection: TZConnection
    Left = 360
    Top = 264
  end
end
