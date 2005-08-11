object OnlineUpdateFrm: TOnlineUpdateFrm
  Left = 104
  Top = 132
  ActiveControl = DonloadBtn
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'HM VClub: Buscar actualizaci'#243'n'
  ClientHeight = 243
  ClientWidth = 452
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StaticText1: TStaticText
    Left = 8
    Top = 72
    Width = 282
    Height = 17
    Caption = 'Una nueva versi'#243'n de HM VClub est'#225' disponible.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object StaticText2: TStaticText
    Left = 8
    Top = 104
    Width = 74
    Height = 17
    Caption = 'Versi'#243'n actual:'
    TabOrder = 1
  end
  object StaticText3: TStaticText
    Left = 8
    Top = 136
    Width = 76
    Height = 17
    Caption = 'Nueva version:'
    TabOrder = 2
  end
  object Edit1: TEdit
    Left = 88
    Top = 104
    Width = 121
    Height = 21
    ParentColor = True
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 88
    Top = 136
    Width = 121
    Height = 21
    ParentColor = True
    ReadOnly = True
    TabOrder = 4
  end
  object StaticText4: TStaticText
    Left = 8
    Top = 176
    Width = 115
    Height = 17
    Caption = #191'Que desea hacer?'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object DonloadBtn: TButton
    Left = 8
    Top = 208
    Width = 153
    Height = 25
    Caption = '&Descargar la nueva versi'#243'n'
    Default = True
    TabOrder = 6
    OnClick = Go2URL
  end
  object ChangesBtn: TButton
    Left = 168
    Top = 208
    Width = 193
    Height = 25
    Caption = '&Ver los cambios en la nueva versi'#243'n'
    TabOrder = 7
    OnClick = Go2URL
  end
  object Button3: TButton
    Left = 368
    Top = 208
    Width = 75
    Height = 25
    Cancel = True
    Caption = '&Salir'
    ModalResult = 1
    TabOrder = 8
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 452
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 9
    object Label2: TLabel
      Left = 56
      Top = 8
      Width = 283
      Height = 29
      Caption = 'Actualizaci'#243'n el linea'
      Font.Charset = ANSI_CHARSET
      Font.Color = clSilver
      Font.Height = -24
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object IconImg: TImage
      Left = 9
      Top = 6
      Width = 32
      Height = 32
      AutoSize = True
    end
    object Bevel1: TBevel
      Left = 0
      Top = 48
      Width = 452
      Height = 9
      Align = alBottom
      Shape = bsBottomLine
    end
    object Label3: TLabel
      Left = 54
      Top = 6
      Width = 283
      Height = 29
      Caption = 'Actualizaci'#243'n el linea'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -24
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object Label4: TLabel
      Left = 64
      Top = 36
      Width = 165
      Height = 13
      Caption = 'Actualizaci'#243'n el linea de HM VClub'
    end
  end
end
