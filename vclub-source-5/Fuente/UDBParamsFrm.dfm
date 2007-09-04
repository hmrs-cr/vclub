object ParamsFrm: TParamsFrm
  Left = 224
  Top = 159
  BorderStyle = bsDialog
  Caption = 'Parametros del servidor de Base de Datos'
  ClientHeight = 361
  ClientWidth = 432
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 80
    Top = 16
    Width = 337
    Height = 97
    AutoSize = False
    Caption = '*'
    WordWrap = True
  end
  object IconImage: TImage
    Left = 24
    Top = 16
    Width = 50
    Height = 50
  end
  object Label11: TLabel
    Left = 8
    Top = 128
    Width = 109
    Height = 13
    Caption = '&Tipo de base de datos:'
    FocusControl = DataBaseTipeComboBox
  end
  object AceptarBtn: TButton
    Left = 256
    Top = 326
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelarBtn: TButton
    Left = 342
    Top = 326
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object Notebook: TNotebook
    Left = 8
    Top = 152
    Width = 417
    Height = 169
    PageIndex = 1
    TabOrder = 2
    object TPage
      Left = 0
      Top = 0
      Caption = 'Embedded'
      object Label17: TLabel
        Left = 8
        Top = 8
        Width = 393
        Height = 17
        AutoSize = False
        Caption = 'Par'#225'metros de MySQL incrustado:'
        WordWrap = True
      end
      object MySQLEmbeddedArgumentsEdt: TMemo
        Left = 8
        Top = 24
        Width = 401
        Height = 137
        ScrollBars = ssBoth
        TabOrder = 0
      end
    end
    object TPage
      Left = 0
      Top = 0
      Caption = 'Remote'
      object Label13: TLabel
        Left = 16
        Top = 24
        Width = 25
        Height = 13
        Caption = '&Host:'
        FocusControl = HostNameEdit
      end
      object Label14: TLabel
        Left = 16
        Top = 56
        Width = 39
        Height = 13
        Caption = '&Usuario:'
        FocusControl = UsuarioEdit
      end
      object Label15: TLabel
        Left = 16
        Top = 88
        Width = 30
        Height = 13
        Caption = '&Clave:'
        FocusControl = PassEdit
      end
      object Label16: TLabel
        Left = 16
        Top = 120
        Width = 73
        Height = 13
        Caption = '&Base de Datos:'
        FocusControl = DBNameEdit
      end
      object HostNameEdit: TEdit
        Left = 136
        Top = 24
        Width = 273
        Height = 21
        TabOrder = 0
      end
      object UsuarioEdit: TEdit
        Left = 136
        Top = 56
        Width = 273
        Height = 21
        TabOrder = 1
      end
      object PassEdit: TEdit
        Left = 136
        Top = 88
        Width = 273
        Height = 21
        TabOrder = 2
      end
      object DBNameEdit: TEdit
        Left = 136
        Top = 120
        Width = 273
        Height = 21
        TabOrder = 3
      end
    end
  end
  object DataBaseTipeComboBox: TComboBox
    Left = 136
    Top = 128
    Width = 153
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    OnChange = DataBaseTipeComboBoxChange
    Items.Strings = (
      'MySQL Local incrustado'
      'MySQL Servidor remodo')
  end
end
