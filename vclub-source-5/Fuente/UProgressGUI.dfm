object ProgresFrm: TProgresFrm
  Left = 174
  Top = 142
  BorderIcons = []
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 67
  ClientWidth = 366
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 288
    Top = 40
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 0
    OnClick = Button1Click
  end
  object ProgressBar: TProgressBar
    Left = 0
    Top = 0
    Width = 361
    Height = 25
    Step = 1
    TabOrder = 1
  end
end
