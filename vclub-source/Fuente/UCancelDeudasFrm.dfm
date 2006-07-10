object CancelDeudadFrm: TCancelDeudadFrm
  Left = 340
  Top = 174
  ActiveControl = PagaConEdt
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Cancelar deudas de %s'
  ClientHeight = 164
  ClientWidth = 308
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
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = -5
    Width = 225
    Height = 166
    TabOrder = 0
    object Label3: TStaticText
      Left = 8
      Top = 16
      Width = 62
      Height = 17
      Caption = 'Concepto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object ConseptoEdt: TEdit
      Left = 8
      Top = 34
      Width = 201
      Height = 21
      TabOrder = 1
      Text = 'Deudas canceladas'
    end
    object TotalCompraEdt: TEdit
      Left = 144
      Top = 64
      Width = 65
      Height = 21
      MaxLength = 8
      ReadOnly = True
      TabOrder = 2
      Text = '0'
      OnChange = UpdateCambioLbl
      OnKeyPress = BlockChars
    end
    object Label1: TStaticText
      Left = 8
      Top = 64
      Width = 129
      Height = 17
      Caption = 'Total:                       '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Label8: TStaticText
      Left = 8
      Top = 136
      Width = 49
      Height = 17
      Caption = 'Cambio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object CambioLbl: TStaticText
      Left = 144
      Top = 136
      Width = 53
      Height = 17
      Caption = 'CambioLbl'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Label2: TStaticText
      Left = 8
      Top = 96
      Width = 137
      Height = 17
      Caption = 'P&aga con                  '
      FocusControl = PagaConEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object PagaConEdt: TEdit
      Left = 144
      Top = 96
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 7
      Text = '0'
      OnChange = UpdateCambioLbl
      OnKeyPress = BlockChars
    end
  end
  object Button1: TButton
    Left = 232
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 232
    Top = 32
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
end
