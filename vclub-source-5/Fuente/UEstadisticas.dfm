object EstadisticasFrm: TEstadisticasFrm
  Left = 0
  Top = 0
  Width = 443
  Height = 277
  Align = alClient
  AutoScroll = False
  TabOrder = 0
  object PageControl: TPageControl
    Left = 0
    Top = 0
    Width = 443
    Height = 277
    ActivePage = TabSheet1
    Align = alClient
    TabIndex = 0
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Estad'#237'sticas de clientes'
      object ToolBar1: TToolBar
        Left = 0
        Top = 0
        Width = 435
        Height = 58
        AutoSize = True
        BorderWidth = 1
        Caption = 'ToolBar1'
        Flat = True
        Images = VC2MainForm.Imagenes
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Hint = 'Guardar grafica'
          Caption = 'ToolButton1'
          ImageIndex = 10
          OnClick = ToolButton1Click
        end
        object ToolButton2: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 1
          Wrap = True
          Style = tbsSeparator
        end
        object StaticText3: TStaticText
          Left = 0
          Top = 30
          Width = 55
          Height = 22
          Caption = 'Mostrar los'
          TabOrder = 0
        end
        object Edit3: TEdit
          Left = 55
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 1
          Text = '5'
          OnChange = ClientesUpdateBars
        end
        object ClientesCountEdt: TUpDown
          Left = 85
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit3
          Min = 2
          Position = 5
          TabOrder = 2
          Wrap = False
        end
        object StaticText4: TStaticText
          Left = 100
          Top = 30
          Width = 169
          Height = 22
          Caption = ' clientes m'#225's activos en los utimos '
          TabOrder = 3
        end
        object Edit4: TEdit
          Left = 269
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 5
          Text = '7'
          OnChange = ClientesUpdateQuery
        end
        object ClientesDaysCountEdt: TUpDown
          Left = 299
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit4
          Min = 1
          Position = 7
          TabOrder = 4
          Wrap = False
        end
        object ClientesMetricLst: TComboBox
          Left = 314
          Top = 30
          Width = 88
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 6
          OnChange = ClientesUpdateQuery
          Items.Strings = (
            'd'#237'as'
            'semanas'
            'meses'
            'a'#241'os')
        end
      end
      object ClientesChart: TChart
        Left = 0
        Top = 58
        Width = 435
        Height = 191
        BackWall.Brush.Color = clWhite
        Gradient.Direction = gdLeftRight
        Gradient.EndColor = clBlue
        Gradient.StartColor = clBlack
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = 'Comic Sans MS'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          '')
        LeftAxis.LabelsMultiLine = True
        LeftAxis.Title.Caption = 'Cantidad de pel'#237'culas alquiladas'
        LeftAxis.Title.Font.Charset = ANSI_CHARSET
        LeftAxis.Title.Font.Color = clNavy
        LeftAxis.Title.Font.Height = -13
        LeftAxis.Title.Font.Name = 'Comic Sans MS'
        LeftAxis.Title.Font.Style = [fsBold]
        View3DOptions.Elevation = 360
        View3DOptions.Perspective = 0
        View3DOptions.Rotation = 360
        OnGetAxisLabel = ClientesChartGetAxisLabel
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 1
        object ClientesSeries: TBarSeries
          ColorEachPoint = True
          Marks.ArrowLength = 20
          Marks.Visible = False
          SeriesColor = clRed
          BarStyle = bsRectGradient
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1
          YValues.Order = loNone
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Estad'#237'sticas de peliculas'
      ImageIndex = 1
      object ToolBar2: TToolBar
        Left = 0
        Top = 0
        Width = 435
        Height = 58
        AutoSize = True
        BorderWidth = 1
        Caption = 'ToolBar1'
        Flat = True
        Images = VC2MainForm.Imagenes
        TabOrder = 0
        object ToolButton3: TToolButton
          Left = 0
          Top = 0
          Hint = 'Guardar grafica'
          Caption = 'ToolButton1'
          ImageIndex = 10
          OnClick = ToolButton1Click
        end
        object ToolButton4: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 1
          Wrap = True
          Style = tbsSeparator
        end
        object StaticText1: TStaticText
          Left = 0
          Top = 30
          Width = 55
          Height = 17
          Caption = 'Mostrar las'
          TabOrder = 0
        end
        object Edit1: TEdit
          Left = 55
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 1
          Text = '5'
          OnChange = PeliculasUpdateBars
        end
        object PeliculasCountEdt: TUpDown
          Left = 85
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit1
          Min = 2
          Position = 5
          TabOrder = 2
          Wrap = False
        end
        object StaticText2: TStaticText
          Left = 100
          Top = 30
          Width = 193
          Height = 17
          Caption = ' pel'#237'culas m'#225's solicitadas en los '#250'ltimos '
          TabOrder = 3
        end
        object Edit2: TEdit
          Left = 293
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 5
          Text = '7'
          OnChange = PeliculasUpdateQuery
        end
        object PeliculasDaysCountEdt: TUpDown
          Left = 323
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit2
          Min = 1
          Position = 7
          TabOrder = 4
          Wrap = False
        end
        object PeliculasMetricLst: TComboBox
          Left = 338
          Top = 30
          Width = 88
          Height = 21
          Style = csDropDownList
          ItemHeight = 0
          TabOrder = 6
          OnChange = PeliculasUpdateQuery
          Items.Strings = (
            'd'#237'as'
            'semanas'
            'meses'
            'a'#241'os')
        end
      end
      object PeliculasChart: TChart
        Left = 0
        Top = 58
        Width = 435
        Height = 191
        BackWall.Brush.Color = clWhite
        Gradient.Direction = gdLeftRight
        Gradient.EndColor = clBlue
        Gradient.StartColor = clBlack
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = 'Comic Sans MS'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          'TChart')
        LeftAxis.LabelsMultiLine = True
        LeftAxis.Title.Caption = 'Cantidad de veces pedida'
        LeftAxis.Title.Font.Charset = ANSI_CHARSET
        LeftAxis.Title.Font.Color = clNavy
        LeftAxis.Title.Font.Height = -13
        LeftAxis.Title.Font.Name = 'Comic Sans MS'
        LeftAxis.Title.Font.Style = [fsBold]
        View3DOptions.Elevation = 360
        View3DOptions.Perspective = 0
        View3DOptions.Rotation = 360
        OnGetAxisLabel = ClientesChartGetAxisLabel
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 1
        object PeliculasSeries: TBarSeries
          ColorEachPoint = True
          Marks.ArrowLength = 20
          Marks.Visible = False
          SeriesColor = clRed
          BarStyle = bsRectGradient
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1
          YValues.Order = loNone
        end
      end
    end
  end
  object qryClientes: TZQuery
    DatabaseName = 'VClubDB'
    Left = 12
    Top = 57
    object qryClientesClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryClientesTotal: TIntegerField
      FieldName = 'Total'
    end
    object qryClientesClienteNombre: TStringField
      FieldKind = fkLookup
      FieldName = 'ClienteNombre'
      LookupDataSet = Modulo.tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
  end
  object GuardarDlg: TSaveDialog
    DefaultExt = 'jpg'
    Filter = 'Archivos de imagen jpg (*.jpg)|*.jpg'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 44
    Top = 56
  end
  object qryPeliculas: TZQuery
    DatabaseName = 'VClubDB'
    Left = 12
    Top = 92
    object qryPeliculasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
    end
    object qryPeliculasTotal: TIntegerField
      FieldName = 'Total'
    end
    object qryPeliculasPeliculaTitulo: TStringField
      FieldKind = fkLookup
      FieldName = 'PeliculaTitulo'
      LookupDataSet = Modulo.tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
  end
end
