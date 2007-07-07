object ParamsFrm: TParamsFrm
  Left = 199
  Top = 153
  BorderStyle = bsDialog
  Caption = 'Parametros del servidor de Base de Datos'
  ClientHeight = 283
  ClientWidth = 385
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
  object Label13: TLabel
    Left = 8
    Top = 120
    Width = 25
    Height = 13
    Caption = '&Host:'
    FocusControl = HostNameEdit
  end
  object Label14: TLabel
    Left = 8
    Top = 152
    Width = 39
    Height = 13
    Caption = '&Usuario:'
    FocusControl = UsuarioEdit
  end
  object Label15: TLabel
    Left = 8
    Top = 184
    Width = 30
    Height = 13
    Caption = '&Clave:'
    FocusControl = PassEdit
  end
  object Label16: TLabel
    Left = 8
    Top = 216
    Width = 73
    Height = 13
    Caption = '&Base de Datos:'
    FocusControl = DBNameEdit
  end
  object Label1: TLabel
    Left = 80
    Top = 16
    Width = 297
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
  object HostNameEdit: TEdit
    Left = 120
    Top = 120
    Width = 257
    Height = 21
    TabOrder = 0
  end
  object UsuarioEdit: TEdit
    Left = 120
    Top = 152
    Width = 257
    Height = 21
    TabOrder = 1
  end
  object PassEdit: TEdit
    Left = 120
    Top = 184
    Width = 257
    Height = 21
    TabOrder = 2
  end
  object DBNameEdit: TEdit
    Left = 120
    Top = 216
    Width = 257
    Height = 21
    TabOrder = 3
  end
  object AceptarBtn: TButton
    Left = 216
    Top = 249
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 4
  end
  object CancelarBtn: TButton
    Left = 302
    Top = 249
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 5
  end
end
