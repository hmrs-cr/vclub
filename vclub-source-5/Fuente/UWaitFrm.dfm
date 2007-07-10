object WaitFrm: TWaitFrm
  Left = 216
  Top = 184
  BorderIcons = []
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 73
  ClientWidth = 368
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object NewGroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 368
    Height = 73
    Align = alClient
    TabOrder = 0
    object Image1: TImage
      Left = 8
      Top = 16
      Width = 32
      Height = 32
      AutoSize = True
    end
    object Label1: TLabel
      Left = 48
      Top = 16
      Width = 313
      Height = 33
      AutoSize = False
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 56
      Top = 48
      Width = 9
      Height = 13
      Caption = '...'
    end
  end
end
