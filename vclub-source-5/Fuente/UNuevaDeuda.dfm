object NuevaDeudaFrm: TNuevaDeudaFrm
  Left = 192
  Top = 103
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Nueva deuda'
  ClientHeight = 115
  ClientWidth = 205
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
  object Label3: TStaticText
    Left = 0
    Top = 0
    Width = 62
    Height = 17
    Caption = 'Consepto:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object ConseptoEdt: TEdit
    Left = 0
    Top = 18
    Width = 201
    Height = 21
    TabOrder = 1
  end
  object Label1: TStaticText
    Left = 0
    Top = 48
    Width = 130
    Height = 17
    Caption = 'Total:                       '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object TotalCompraEdt: TEdit
    Left = 136
    Top = 48
    Width = 65
    Height = 21
    MaxLength = 8
    TabOrder = 3
    Text = '0'
    OnKeyPress = BlockChars
  end
  object Button1: TButton
    Left = 40
    Top = 88
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 128
    Top = 88
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 5
  end
end
