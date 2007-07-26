object MainFrom: TMainFrom
  Left = 243
  Top = 138
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'HM VClub 5 - Paradox a SQL'
  ClientHeight = 360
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
      Top = 72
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
    object PdxTablesListView: TListView
      Left = 16
      Top = 88
      Width = 305
      Height = 145
      Columns = <
        item
          Caption = 'Tabla'
          Width = 200
        end
        item
          Caption = 'Registros'
          Width = 75
        end>
      ColumnClick = False
      ReadOnly = True
      RowSelect = True
      TabOrder = 2
      ViewStyle = vsReport
    end
  end
  object Button3: TButton
    Left = 360
    Top = 16
    Width = 75
    Height = 25
    Caption = '&Expotar'
    TabOrder = 1
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 360
    Top = 48
    Width = 75
    Height = 25
    Caption = '&Cerrar'
    TabOrder = 2
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 360
    Top = 304
    Width = 75
    Height = 25
    Caption = 'Acerca de...'
    TabOrder = 3
    OnClick = Button5Click
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 341
    Width = 444
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 264
    Width = 337
    Height = 65
    Caption = 'Exportar a: '
    TabOrder = 5
    object DestDirEdt: TEdit
      Left = 16
      Top = 24
      Width = 273
      Height = 21
      Color = clInactiveCaptionText
      ReadOnly = True
      TabOrder = 0
    end
    object Button2: TButton
      Left = 296
      Top = 24
      Width = 25
      Height = 21
      Caption = '...'
      TabOrder = 1
      OnClick = Button2Click
    end
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'vcdb'
    Filter = 
      'Archivo SQLite de HM VClub (*.vcdb)|*.vcdb|Todos los archivos (*' +
      '.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 392
    Top = 112
  end
end
