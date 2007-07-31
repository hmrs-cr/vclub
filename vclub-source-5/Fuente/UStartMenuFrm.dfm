object StartMenuFrame: TStartMenuFrame
  Left = 0
  Top = 0
  Width = 813
  Height = 675
  TabOrder = 0
  OnResize = FrameResize
  object BasePanel: TPanel
    Left = 0
    Top = 0
    Width = 813
    Height = 675
    Align = alClient
    Anchors = [akLeft, akRight, akBottom]
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 0
    DesignSize = (
      813
      675)
    object Bevel1: TBevel
      Left = 32
      Top = 32
      Width = 766
      Height = 9
      Anchors = [akLeft, akTop, akRight]
      Shape = bsTopLine
    end
    object TitLabel2: TLabel
      Left = 26
      Top = 10
      Width = 277
      Height = 38
      Caption = 'HM VClub 5 Pro'
      Font.Charset = ANSI_CHARSET
      Font.Color = clSilver
      Font.Height = -32
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = False
    end
    object TitLabel1: TLabel
      Left = 24
      Top = 8
      Width = 277
      Height = 38
      Caption = 'HM VClub 5 Pro'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -32
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object InfoPanel: TPanel
      Left = 0
      Top = 302
      Width = 813
      Height = 373
      Align = alBottom
      BevelOuter = bvNone
      Ctl3D = True
      FullRepaint = False
      ParentCtl3D = False
      TabOrder = 0
      DesignSize = (
        813
        373)
      object AliquladasDevHoyPaintBox: TPaintBox
        Left = 16
        Top = 8
        Width = 780
        Height = 23
        Anchors = [akLeft, akTop, akRight]
        OnPaint = DrawGradiend
      end
      object AlquiladasDevHoyBevel: TBevel
        Left = 15
        Top = 7
        Width = 783
        Height = 173
        Anchors = [akLeft, akTop, akRight]
      end
      object AlquilasDevHoyLabel: TLabel
        Left = 16
        Top = 32
        Width = 775
        Height = 33
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'No hay pel'#237'culas para devolver hoy'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
      object NuevosMorososBevel: TBevel
        Left = 15
        Top = 191
        Width = 783
        Height = 173
        Anchors = [akLeft, akTop, akRight]
      end
      object NuevosMorosPaintBox: TPaintBox
        Left = 16
        Top = 192
        Width = 780
        Height = 23
        Anchors = [akLeft, akTop, akRight]
        OnPaint = DrawGradiend
      end
      object NuevosMorososLabel: TLabel
        Left = 20
        Top = 196
        Width = 252
        Height = 16
        Caption = 'Nuevos morosos para el d'#237'a de hoy:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnFace
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object NoNuevosMorososLabel: TLabel
        Left = 16
        Top = 216
        Width = 775
        Height = 33
        Alignment = taCenter
        Anchors = [akLeft, akTop, akRight]
        AutoSize = False
        Caption = 'No hay nuevos morosos para hoy'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
      object AlquiladasDevHoyInfoLabel: TLabel
        Left = 20
        Top = 12
        Width = 262
        Height = 16
        Caption = 'Pel'#237'culas que se deben devolver hoy:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBtnFace
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object Label1: TLabel
        Left = 668
        Top = 128
        Width = 103
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Ver todos los morosos'
      end
      object VerTodosMorosLabel: TLabel
        Left = 690
        Top = 197
        Width = 103
        Height = 13
        Cursor = crHandPoint
        Anchors = [akTop, akRight]
        Caption = 'Ver todos los morosos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clHotLight
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        OnClick = VerTodosMorosLabelClick
        OnMouseEnter = VerTodosMorosLabelMouseEnter
        OnMouseLeave = VerTodosMorosLabelMouseLeave
      end
      object AlquiladasDevHoyGrd: THMDBGrid
        Left = 16
        Top = 31
        Width = 780
        Height = 147
        Anchors = [akLeft, akTop, akRight]
        BorderStyle = bsNone
        DataSource = dsAlquiladasDevHoy
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentColor = True
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnDrawColumnCell = AlquiladasDevHoyGrdDrawColumnCell
        OnDblClick = AlquiladasDevHoyGrdDblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ClienteId'
            Title.Caption = 'Carnet'
            Width = 44
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cliente'
            Title.Caption = 'Nombre'
            Width = 364
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PeliculaId'
            Title.Caption = 'C'#243'digo'
            Width = 55
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Pelicula'
            Title.Caption = 'T'#237'tulo'
            Width = 279
            Visible = True
          end>
      end
      object NuevosMorosoGrd: THMDBGrid
        Left = 16
        Top = 215
        Width = 780
        Height = 147
        Anchors = [akLeft, akTop, akRight]
        BorderStyle = bsNone
        DataSource = dsNuevosMorosos
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentColor = True
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnDrawColumnCell = AlquiladasDevHoyGrdDrawColumnCell
        OnDblClick = NuevosMorosoGrdDblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ClienteId'
            Title.Caption = 'Carnet'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nombre'
            Width = 553
            Visible = True
          end>
      end
    end
    object ButtonsPanel: TPanel
      Left = 80
      Top = 72
      Width = 486
      Height = 27
      BevelOuter = bvNone
      FullRepaint = False
      TabOrder = 1
      object SpeedButton1: TSpeedButton
        Left = 1
        Top = 2
        Width = 97
        Height = 22
        Cursor = crHandPoint
        Caption = 'Lista de clientes'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = SpeedButton6Click
      end
    end
    object EstadisticasPanel: TPanel
      Left = 16
      Top = 128
      Width = 782
      Height = 203
      Anchors = [akLeft, akTop, akRight]
      BevelOuter = bvLowered
      FullRepaint = False
      TabOrder = 2
      DesignSize = (
        782
        203)
      object PaintBox1: TPaintBox
        Left = 1
        Top = 1
        Width = 781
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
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
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 240
        Top = 48
        Width = 39
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 240
        Top = 72
        Width = 39
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label9: TLabel
        Left = 240
        Top = 96
        Width = 39
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 240
        Top = 120
        Width = 39
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object qryAlquiladasDevHoy: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    BeforeOpen = qryAlquiladasDevHoyBeforeOpen
    AfterOpen = qryAlquiladasDevHoyAfterOpen
    SQL.Strings = (
      'SELECT ClienteId, PeliculaId FROM Alquiladas')
    Params = <>
    Left = 120
    Top = 384
    object qryAlquiladasDevHoyClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryAlquiladasDevHoyPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
    end
    object qryAlquiladasDevHoyCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = Modulo.tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
    object qryAlquiladasDevHoyPelicula: TStringField
      FieldKind = fkLookup
      FieldName = 'Pelicula'
      LookupDataSet = Modulo.tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
  end
  object dsAlquiladasDevHoy: TDataSource
    DataSet = qryAlquiladasDevHoy
    Left = 88
    Top = 384
  end
  object qryNuevosMorosos: TZReadOnlyQuery
    Connection = Modulo.DBConnection
    BeforeOpen = qryNuevosMorososBeforeOpen
    AfterOpen = qryNuevosMorososAfterOpen
    SQL.Strings = (
      
        'SELECT DISTINCT ClienteId, Nombre FROM Alquiladas, Clientes WHER' +
        'E'
      
        'Devolucion = '#39'2007-07-02'#39' AND ClienteId = Carned ORDER BY Client' +
        'eId')
    Params = <>
    Left = 56
    Top = 384
    object qryNuevosMorososClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryNuevosMorososNombre: TStringField
      FieldName = 'Nombre'
      Size = 64
    end
  end
  object dsNuevosMorosos: TDataSource
    DataSet = qryNuevosMorosos
    Left = 24
    Top = 384
  end
end
