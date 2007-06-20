object RestoreFrm: TRestoreFrm
  Left = 265
  Top = 68
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Restaurar copia de seguridad'
  ClientHeight = 408
  ClientWidth = 300
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = 32
    Width = 297
    Height = 201
    Caption = 'Seleccione las tablas que desea restaurar'
    TabOrder = 1
    object CClientes: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'C&lientes'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
    object CPeliculas: TCheckBox
      Left = 16
      Top = 72
      Width = 97
      Height = 17
      Caption = '&Pel'#237'culas'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 2
    end
    object CAlquiladas: TCheckBox
      Left = 16
      Top = 96
      Width = 161
      Height = 17
      Caption = 'P&el'#237'culas alquiladas'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 3
    end
    object CIngresos: TCheckBox
      Left = 16
      Top = 144
      Width = 161
      Height = 17
      Caption = 'Ingresos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 5
    end
    object CHistorial: TCheckBox
      Left = 16
      Top = 120
      Width = 161
      Height = 17
      Caption = 'Historial de alquileres'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 4
    end
    object CDeudas: TCheckBox
      Left = 16
      Top = 48
      Width = 193
      Height = 17
      Caption = '&Deudas'
      Checked = True
      State = cbChecked
      TabOrder = 1
    end
    object CFotografias: TCheckBox
      Left = 16
      Top = 168
      Width = 161
      Height = 17
      Caption = 'Fotograf'#237'as'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      State = cbChecked
      TabOrder = 6
    end
  end
  object NewGroupBox2: TNewGroupBox
    Left = 0
    Top = 240
    Width = 297
    Height = 121
    Caption = 'Seleccione la manera en que los datos ser'#225'n  restaurados'
    TabOrder = 2
    object AgregarChk: TRadioButton
      Left = 16
      Top = 24
      Width = 153
      Height = 17
      Caption = 'Agregar (recomendado)'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object AgregarActualizarChk: TRadioButton
      Left = 16
      Top = 72
      Width = 145
      Height = 17
      Caption = 'Agregar y actualizar'
      TabOrder = 2
    end
    object ActualizarChk: TRadioButton
      Left = 16
      Top = 48
      Width = 113
      Height = 17
      Caption = 'Actualizar'
      TabOrder = 1
    end
    object RemplazarChk: TRadioButton
      Left = 16
      Top = 96
      Width = 177
      Height = 17
      Caption = 'Reemplazar (NO recomendado)'
      TabOrder = 3
    end
  end
  object RestaurarBtn: TButton
    Left = 55
    Top = 373
    Width = 75
    Height = 25
    Caption = 'Restaurar'
    Default = True
    TabOrder = 3
    OnClick = RestaurarBtnClick
  end
  object CerrarBtn: TButton
    Left = 138
    Top = 373
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 4
    OnClick = CerrarBtnClick
  end
  object StaticText1: TStaticText
    Left = 0
    Top = 0
    Width = 297
    Height = 33
    AutoSize = False
    Caption = 
      'Restaurar copia de seguridad realizada en la siguiente fecha y h' +
      'ora: %s'
    TabOrder = 0
  end
  object AyudaBtn: TButton
    Left = 223
    Top = 373
    Width = 75
    Height = 25
    Caption = 'Ayuda'
    TabOrder = 5
    OnClick = AyudaBtnClick
  end
  object ActionList1: TActionList
    Left = 208
    Top = 96
    object Action1: TAction
      Caption = 'Action1'
      ShortCut = 16457
      OnExecute = Action1Execute
    end
  end
end
