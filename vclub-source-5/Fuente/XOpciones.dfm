object XOpcionesFrm: TXOpcionesFrm
  Left = 323
  Top = 152
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  BorderWidth = 5
  Caption = 'Opciones avanzadas'
  ClientHeight = 280
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StaticText2: TLabel
    Left = 8
    Top = 96
    Width = 151
    Height = 13
    Caption = 'D&irectorios de datos de ejemplo:'
    FocusControl = DemoDataDirEdt
  end
  object StaticText5: TLabel
    Left = 8
    Top = 136
    Width = 111
    Height = 13
    Caption = 'Direc&torio de respaldos:'
    FocusControl = BackupDirEdt
  end
  object NewGroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 337
    Height = 233
    Caption = 'Rutas'
    TabOrder = 0
    object StaticText1: TLabel
      Left = 8
      Top = 56
      Width = 92
      Height = 13
      Caption = '&Directorio de datos:'
      FocusControl = DataDirEdt
    end
    object StaticText4: TLabel
      Left = 8
      Top = 176
      Width = 112
      Height = 13
      Caption = 'Dir&ectorio de red: (BDE)'
      FocusControl = NetDirEdt
    end
    object StaticText6: TLabel
      Left = 8
      Top = 16
      Width = 98
      Height = 13
      Caption = 'Dire&ctorio de trabajo:'
      FocusControl = WorkDirEdt
    end
    object DataDirEdt: TEdit
      Left = 8
      Top = 72
      Width = 289
      Height = 21
      TabOrder = 3
    end
    object Button2: TButton
      Left = 304
      Top = 72
      Width = 19
      Height = 21
      Caption = '...'
      TabOrder = 5
      OnClick = Button2Click
    end
    object NetDirEdt: TEdit
      Left = 8
      Top = 192
      Width = 289
      Height = 21
      TabOrder = 2
    end
    object Button5: TButton
      Left = 304
      Top = 192
      Width = 19
      Height = 21
      Caption = '...'
      TabOrder = 4
      OnClick = Button5Click
    end
    object WorkDirEdt: TEdit
      Left = 8
      Top = 32
      Width = 289
      Height = 21
      TabOrder = 0
      OnChange = WorkDirEdtChange
    end
    object Button1: TButton
      Left = 304
      Top = 32
      Width = 19
      Height = 21
      Caption = '...'
      TabOrder = 1
      OnClick = Button1Click
    end
  end
  object DemoDataDirEdt: TEdit
    Left = 8
    Top = 112
    Width = 289
    Height = 21
    TabOrder = 3
  end
  object Button3: TButton
    Left = 304
    Top = 112
    Width = 19
    Height = 21
    Caption = '...'
    TabOrder = 5
    OnClick = Button3Click
  end
  object SaveBtn: TButton
    Left = 176
    Top = 248
    Width = 73
    Height = 25
    Caption = 'Guardar'
    Default = True
    TabOrder = 1
    OnClick = SaveBtnClick
  end
  object CancelarBtn: TButton
    Left = 256
    Top = 248
    Width = 81
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object BackupDirEdt: TEdit
    Left = 8
    Top = 152
    Width = 289
    Height = 21
    TabOrder = 4
  end
  object Button4: TButton
    Left = 304
    Top = 152
    Width = 19
    Height = 21
    Caption = '...'
    TabOrder = 6
    OnClick = Button4Click
  end
  object SaveMoveBtn: TButton
    Left = 64
    Top = 248
    Width = 97
    Height = 25
    Caption = 'Guardar y mover'
    TabOrder = 7
    OnClick = SaveMoveBtnClick
  end
end
