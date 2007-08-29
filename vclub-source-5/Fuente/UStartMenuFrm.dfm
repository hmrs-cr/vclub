object StartMenuFrame: TStartMenuFrame
  Left = 0
  Top = 0
  Width = 942
  Height = 527
  TabOrder = 0
  OnResize = FrameResize
  object BasePanel: TPanel
    Left = 0
    Top = 0
    Width = 942
    Height = 527
    Align = alClient
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 0
    OnClick = BasePanelClick
    object TopBevel: TBevel
      Left = 0
      Top = 73
      Width = 942
      Height = 2
      Align = alTop
      Shape = bsTopLine
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 942
      Height = 73
      Align = alTop
      BevelOuter = bvNone
      Color = clWhite
      FullRepaint = False
      TabOrder = 0
      DesignSize = (
        942
        73)
      object Shape1: TShape
        Left = 0
        Top = 0
        Width = 942
        Height = 73
        Align = alClient
        Pen.Style = psClear
      end
      object Label1: TLabel
        Left = 16
        Top = 8
        Width = 181
        Height = 35
        Caption = 'Bienvenido'
        Font.Charset = ANSI_CHARSET
        Font.Color = clSilver
        Font.Height = -29
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object TitLabel1Shadow: TLabel
        Left = 88
        Top = 43
        Width = 168
        Height = 23
        Caption = 'HM VClub 5 Pro'
        Font.Charset = ANSI_CHARSET
        Font.Color = clSilver
        Font.Height = -19
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object Label12: TLabel
        Left = 14
        Top = 6
        Width = 181
        Height = 35
        Caption = 'Bienvenido'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -29
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object IconImg: TImage
        Left = 890
        Top = 16
        Width = 33
        Height = 33
        Anchors = [akTop, akRight]
        AutoSize = True
      end
      object TitLabel1: TLabel
        Left = 87
        Top = 41
        Width = 168
        Height = 23
        Caption = 'HM VClub 5 Pro'
        Font.Charset = ANSI_CHARSET
        Font.Color = clActiveCaption
        Font.Height = -19
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
    end
    object Panel2: TPanel
      Left = 248
      Top = 75
      Width = 694
      Height = 452
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      DesignSize = (
        694
        452)
      object Label11: TLabel
        Left = 56
        Top = 112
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
      object ToolBar1: TToolBar
        Left = 0
        Top = 0
        Width = 694
        Height = 40
        AutoSize = True
        BorderWidth = 1
        ButtonHeight = 36
        ButtonWidth = 103
        EdgeBorders = []
        Flat = True
        Images = VC2MainForm.Imagenes
        Indent = 8
        ShowCaptions = True
        TabOrder = 0
        Wrapable = False
        object ToolButton1: TToolButton
          Left = 8
          Top = 0
          Caption = 'Lista de clientes'
          ImageIndex = 2
          OnClick = ToolButton1Click
        end
        object ToolButton2: TToolButton
          Left = 111
          Top = 0
          Caption = 'Lista de pel'#237'culas'
          ImageIndex = 0
          OnClick = ToolButton2Click
        end
        object ToolButton3: TToolButton
          Left = 214
          Top = 0
          Caption = 'Clientes morosos'
          ImageIndex = 2
          OnClick = ToolButton3Click
        end
        object ToolButton4: TToolButton
          Left = 317
          Top = 0
          Caption = 'Clientes con deudas'
          ImageIndex = 2
          OnClick = ToolButton4Click
        end
        object ToolButton5: TToolButton
          Left = 420
          Top = 0
          Caption = 'Estad'#237'sticas'
          ImageIndex = 8
          OnClick = ToolButton5Click
        end
        object ToolButton6: TToolButton
          Left = 523
          Top = 0
          Width = 8
          Caption = 'ToolButton6'
          ImageIndex = 5
          Style = tbsSeparator
        end
        object ToolButton7: TToolButton
          Left = 531
          Top = 0
          Caption = 'Salir'
          ImageIndex = 4
          OnClick = ToolButton7Click
        end
      end
      object SkipStartWindowChk: TCheckBox
        Left = 463
        Top = 422
        Width = 222
        Height = 22
        Alignment = taLeftJustify
        Anchors = [akRight, akBottom]
        Caption = 'No volver a mostrar esta pantalla al inicio'
        TabOrder = 1
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 75
      Width = 248
      Height = 452
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 2
      object Bevel1: TBevel
        Left = 238
        Top = 0
        Width = 10
        Height = 452
        Align = alRight
        Shape = bsRightLine
      end
      object Panel4: TPanel
        Left = 5
        Top = 134
        Width = 237
        Height = 169
        BevelOuter = bvLowered
        FullRepaint = False
        TabOrder = 0
        DesignSize = (
          237
          169)
        object PaintBox2: TPaintBox
          Left = 1
          Top = 1
          Width = 235
          Height = 23
          Anchors = [akLeft, akTop, akRight]
          OnPaint = DrawGradiend
        end
        object Label14: TLabel
          Left = 6
          Top = 5
          Width = 143
          Height = 16
          Caption = 'Estadisticas rapidas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label15: TLabel
          Left = 8
          Top = 48
          Width = 104
          Height = 13
          Caption = 'Total de clientes: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label16: TLabel
          Left = 8
          Top = 72
          Width = 108
          Height = 13
          Caption = 'Total de pel'#237'culas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label17: TLabel
          Left = 8
          Top = 96
          Width = 148
          Height = 13
          Caption = 'Total de clientes moroso: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label18: TLabel
          Left = 8
          Top = 120
          Width = 174
          Height = 13
          Caption = 'Total de clientes con deudas: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object ClientesLbl: TLabel
          Left = 200
          Top = 48
          Width = 24
          Height = 13
          Caption = '1253'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object PeliculasLbl: TLabel
          Left = 200
          Top = 72
          Width = 30
          Height = 13
          Caption = '11589'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object MorososLbl: TLabel
          Left = 200
          Top = 96
          Width = 18
          Height = 13
          Caption = '123'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object DeudasLbl: TLabel
          Left = 200
          Top = 120
          Width = 24
          Height = 13
          Caption = '1100'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label27: TLabel
          Left = 5
          Top = 4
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
        object Label28: TLabel
          Left = 7
          Top = 119
          Width = 174
          Height = 13
          Caption = 'Total de clientes con deudas: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label29: TLabel
          Left = 7
          Top = 95
          Width = 148
          Height = 13
          Caption = 'Total de clientes moroso: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label30: TLabel
          Left = 7
          Top = 71
          Width = 108
          Height = 13
          Caption = 'Total de pel'#237'culas:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label31: TLabel
          Left = 7
          Top = 47
          Width = 104
          Height = 13
          Caption = 'Total de clientes: '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
      object EstadisticasPanel: TPanel
        Left = 5
        Top = 12
        Width = 237
        Height = 109
        BevelOuter = bvLowered
        FullRepaint = False
        TabOrder = 1
        DesignSize = (
          237
          109)
        object PaintBox1: TPaintBox
          Left = 1
          Top = 1
          Width = 235
          Height = 23
          Anchors = [akLeft, akTop, akRight]
          OnPaint = DrawGradiend
        end
        object Label2: TLabel
          Left = 6
          Top = 5
          Width = 63
          Height = 16
          Caption = 'Para hoy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label3: TLabel
          Left = 8
          Top = 48
          Width = 136
          Height = 13
          Caption = 'Pel'#237'culas para devolver'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label4: TLabel
          Left = 8
          Top = 72
          Width = 146
          Height = 13
          Caption = 'Nuevos clientes morosos:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clSilver
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object PorDevolverLbl: TLabel
          Left = 200
          Top = 48
          Width = 24
          Height = 13
          Caption = '1253'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object NuevosMorososLbl: TLabel
          Left = 200
          Top = 72
          Width = 30
          Height = 13
          Caption = '11589'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label13: TLabel
          Left = 5
          Top = 4
          Width = 63
          Height = 16
          Caption = 'Para hoy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBtnFace
          Font.Height = -13
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label24: TLabel
          Left = 7
          Top = 71
          Width = 146
          Height = 13
          Caption = 'Nuevos clientes morosos:'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label25: TLabel
          Left = 7
          Top = 47
          Width = 136
          Height = 13
          Caption = 'Pel'#237'culas para devolver'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clHighlight
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
    end
  end
end
