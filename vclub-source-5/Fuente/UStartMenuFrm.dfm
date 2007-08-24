object StartMenuFrame: TStartMenuFrame
  Left = 0
  Top = 0
  Width = 1016
  Height = 679
  TabOrder = 0
  OnResize = FrameResize
  object BasePanel: TPanel
    Left = 0
    Top = 0
    Width = 1016
    Height = 679
    Align = alClient
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 0
    OnClick = BasePanelClick
    DesignSize = (
      1016
      679)
    object Label11: TLabel
      Left = 64
      Top = 304
      Width = 574
      Height = 13
      Caption = 
        'Que asco esta pantalla se ve horrible '#191'alquien que me ayude con ' +
        'un bonito dise'#241'o y buenas ideas??'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
      Visible = False
    end
    object ButtonsPanel: TPanel
      Left = 160
      Top = 112
      Width = 489
      Height = 33
      BevelOuter = bvNone
      FullRepaint = False
      TabOrder = 0
      object SpeedButton1: TSpeedButton
        Left = 1
        Top = 2
        Width = 97
        Height = 22
        Cursor = crHandPoint
        Caption = 'Lista de clientes'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10289152
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 98
        Top = 2
        Width = 104
        Height = 22
        Cursor = crHandPoint
        Caption = 'Lista de pel'#237'culas'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10289152
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton2Click
      end
      object SpeedButton3: TSpeedButton
        Left = 202
        Top = 2
        Width = 96
        Height = 22
        Cursor = crHandPoint
        Caption = 'Clientes morosos'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10289152
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = VerTodosMorosLabelClick
      end
      object SpeedButton4: TSpeedButton
        Left = 298
        Top = 2
        Width = 112
        Height = 22
        Cursor = crHandPoint
        Caption = 'Clientes con deudas'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10289152
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton4Click
      end
      object SpeedButton6: TSpeedButton
        Left = 410
        Top = 2
        Width = 72
        Height = 22
        Cursor = crHandPoint
        Caption = 'Estadisticas'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 10289152
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton6Click
      end
    end
    object EstadisticasPanel: TPanel
      Left = 728
      Top = 89
      Width = 288
      Height = 590
      Align = alRight
      BevelOuter = bvLowered
      FullRepaint = False
      TabOrder = 1
      DesignSize = (
        288
        590)
      object PaintBox1: TPaintBox
        Left = 1
        Top = 1
        Width = 287
        Height = 23
        Anchors = [akLeft, akTop, akRight]
        OnPaint = DrawGradiend
      end
      object Label2: TLabel
        Left = 6
        Top = 5
        Width = 143
        Height = 16
        Caption = 'Estadisticas rapidas'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnFace
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object Label3: TLabel
        Left = 16
        Top = 48
        Width = 125
        Height = 16
        Caption = 'Total de clientes: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBackground
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 16
        Top = 72
        Width = 130
        Height = 16
        Caption = 'Total de pel'#237'culas:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBackground
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 16
        Top = 96
        Width = 181
        Height = 16
        Caption = 'Total de clientes moroso: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBackground
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 16
        Top = 120
        Width = 210
        Height = 16
        Caption = 'Total de clientes con deudas: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBackground
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 240
        Top = 48
        Width = 32
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 240
        Top = 72
        Width = 32
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 240
        Top = 96
        Width = 32
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 240
        Top = 120
        Width = 32
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 1016
      Height = 89
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      FullRepaint = False
      TabOrder = 2
      object Shape1: TShape
        Left = 0
        Top = 0
        Width = 1016
        Height = 89
        Align = alClient
        Pen.Style = psClear
      end
      object Label1: TLabel
        Left = 16
        Top = 0
        Width = 233
        Height = 45
        Caption = 'Bienbenido'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -37
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object TitLabel1: TLabel
        Left = 96
        Top = 51
        Width = 181
        Height = 25
        Caption = 'HM VClub 5 Pro'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -21
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
    end
    object SkipStartWindowChk: TCheckBox
      Left = 8
      Top = 648
      Width = 297
      Height = 22
      Anchors = [akLeft, akBottom]
      Caption = 'No volver a mostrar esta pantalla al inicio'
      TabOrder = 3
    end
  end
end
