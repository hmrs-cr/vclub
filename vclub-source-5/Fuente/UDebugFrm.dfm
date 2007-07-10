object DebugFrm: TDebugFrm
  Left = 2
  Top = 5
  Width = 704
  Height = 540
  BorderIcons = [biSystemMenu, biMaximize]
  BorderWidth = 8
  Caption = 'Depuraci'#243'n'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 241
    Width = 680
    Height = 8
    Align = alTop
    Shape = bsSpacer
  end
  object NewGroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 680
    Height = 241
    Align = alTop
    Caption = 'Informaci'#243'n del sistema'
    TabOrder = 0
    object Bevel6: TBevel
      Left = 2
      Top = 15
      Width = 676
      Height = 17
      Align = alTop
      Shape = bsSpacer
    end
    object Bevel7: TBevel
      Left = 2
      Top = 32
      Width = 8
      Height = 199
      Align = alLeft
      Shape = bsSpacer
    end
    object Bevel8: TBevel
      Left = 2
      Top = 231
      Width = 676
      Height = 8
      Align = alBottom
      Shape = bsSpacer
    end
    object Bevel9: TBevel
      Left = 670
      Top = 32
      Width = 8
      Height = 199
      Align = alRight
      Shape = bsSpacer
    end
    object SysInfoEdt: TMemo
      Left = 10
      Top = 32
      Width = 660
      Height = 199
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssBoth
      TabOrder = 0
      WordWrap = False
    end
  end
  object NewGroupBox2: TGroupBox
    Left = 0
    Top = 249
    Width = 680
    Height = 207
    Align = alClient
    Caption = 'Bit'#225'cora de exceptiones'
    TabOrder = 1
    object Bevel2: TBevel
      Left = 2
      Top = 15
      Width = 676
      Height = 17
      Align = alTop
      Shape = bsSpacer
    end
    object Bevel3: TBevel
      Left = 2
      Top = 197
      Width = 676
      Height = 8
      Align = alBottom
      Shape = bsSpacer
    end
    object Bevel4: TBevel
      Left = 2
      Top = 32
      Width = 8
      Height = 165
      Align = alLeft
      Shape = bsSpacer
    end
    object Bevel5: TBevel
      Left = 670
      Top = 32
      Width = 8
      Height = 165
      Align = alRight
      Shape = bsSpacer
    end
    object ExceptLogEdt: TRichEdit
      Left = 10
      Top = 32
      Width = 660
      Height = 165
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Courier New'
      Font.Style = []
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssBoth
      TabOrder = 0
      WordWrap = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 456
    Width = 680
    Height = 34
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object Panel2: TPanel
      Left = 506
      Top = 0
      Width = 174
      Height = 34
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 0
      object Button3: TButton
        Left = 14
        Top = 8
        Width = 75
        Height = 25
        Caption = '&Guardar'
        Default = True
        TabOrder = 0
        OnClick = Button2Click
      end
      object Button4: TButton
        Left = 94
        Top = 9
        Width = 75
        Height = 25
        Cancel = True
        Caption = 'Cerrar'
        ModalResult = 2
        TabOrder = 1
      end
    end
  end
  object GuardarDlg: TSaveDialog
    FileName = 'VClub.info'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 72
    Top = 152
  end
end
