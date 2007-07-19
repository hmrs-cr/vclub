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
    TabOrder = 0
    OnChange = PageControlChange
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
        object ToolButton9: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton9'
          ImageIndex = 5
          OnClick = ToolButton9Click
        end
        object ToolButton1: TToolButton
          Left = 23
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
        object StaticText3: TLabel
          Left = 0
          Top = 30
          Width = 51
          Height = 22
          Caption = 'Mostrar los'
        end
        object Edit3: TEdit
          Left = 51
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 0
          Text = '5'
          OnChange = ClientesUpdateBars
        end
        object ClientesCountEdt: TUpDown
          Left = 81
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit3
          Min = 2
          Position = 5
          TabOrder = 2
        end
        object StaticText4: TLabel
          Left = 96
          Top = 30
          Width = 165
          Height = 22
          Caption = ' clientes m'#225's activos en los utimos '
        end
        object Edit4: TEdit
          Left = 261
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 1
          Text = '7'
          OnChange = ClientesUpdateQuery
        end
        object ClientesDaysCountEdt: TUpDown
          Left = 291
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit4
          Min = 1
          Position = 7
          TabOrder = 4
        end
        object ClientesMetricLst: TComboBox
          Left = 306
          Top = 30
          Width = 88
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 3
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
        BackWall.Brush.Style = bsClear
        BackWall.Color = clSilver
        BottomWall.Brush.Color = clWhite
        Gradient.Direction = gdLeftRight
        Gradient.EndColor = clBlue
        Gradient.StartColor = clBlack
        LeftWall.Brush.Color = clWhite
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -16
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          '')
        BackColor = clSilver
        LeftAxis.LabelsMultiLine = True
        LeftAxis.Title.Caption = 'Cantidad de pel'#237'culas alquiladas'
        LeftAxis.Title.Font.Charset = ANSI_CHARSET
        LeftAxis.Title.Font.Color = clNavy
        LeftAxis.Title.Font.Height = -15
        LeftAxis.Title.Font.Name = 'Arial'
        LeftAxis.Title.Font.Style = [fsBold]
        Legend.DividingLines.Visible = True
        Legend.Font.Charset = ANSI_CHARSET
        Legend.Font.Color = clBlack
        Legend.Font.Height = -12
        Legend.Font.Name = 'Arial'
        Legend.Font.Style = []
        Legend.TextStyle = ltsRightValue
        View3DOptions.Elevation = 360
        View3DOptions.Perspective = 0
        View3DOptions.Rotation = 328
        OnGetAxisLabel = ClientesChartGetAxisLabel
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 1
        object ClientesSeries: TBarSeries
          ColorEachPoint = True
          Marks.ArrowLength = 20
          Marks.Visible = False
          PercentFormat = '##0,## %'
          SeriesColor = clRed
          BarStyle = bsRectGradient
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1.000000000000000000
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
        object ToolButton10: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton10'
          ImageIndex = 5
          OnClick = ToolButton10Click
        end
        object ToolButton3: TToolButton
          Left = 23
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
        object StaticText1: TLabel
          Left = 0
          Top = 30
          Width = 51
          Height = 22
          Caption = 'Mostrar las'
        end
        object Edit1: TEdit
          Left = 51
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 0
          Text = '5'
          OnChange = PeliculasUpdateBars
        end
        object PeliculasCountEdt: TUpDown
          Left = 81
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit1
          Min = 2
          Position = 5
          TabOrder = 2
        end
        object StaticText2: TLabel
          Left = 96
          Top = 30
          Width = 189
          Height = 22
          Caption = ' pel'#237'culas m'#225's solicitadas en los '#250'ltimos '
        end
        object Edit2: TEdit
          Left = 285
          Top = 30
          Width = 30
          Height = 22
          TabOrder = 1
          Text = '7'
          OnChange = PeliculasUpdateQuery
        end
        object PeliculasDaysCountEdt: TUpDown
          Left = 315
          Top = 30
          Width = 15
          Height = 22
          Associate = Edit2
          Min = 1
          Position = 7
          TabOrder = 4
        end
        object PeliculasMetricLst: TComboBox
          Left = 330
          Top = 30
          Width = 88
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 3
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
        Title.AdjustFrame = False
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -16
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          'TChart')
        LeftAxis.LabelsMultiLine = True
        LeftAxis.Title.Caption = 'Cantidad de veces pedida'
        LeftAxis.Title.Font.Charset = ANSI_CHARSET
        LeftAxis.Title.Font.Color = clNavy
        LeftAxis.Title.Font.Height = -15
        LeftAxis.Title.Font.Name = 'Arial'
        LeftAxis.Title.Font.Style = [fsBold]
        Legend.DividingLines.Visible = True
        Legend.Font.Charset = DEFAULT_CHARSET
        Legend.Font.Color = clBlack
        Legend.Font.Height = -12
        Legend.Font.Name = 'Arial'
        Legend.Font.Style = []
        Legend.TextStyle = ltsRightValue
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
          PercentFormat = '##0,## %'
          SeriesColor = clRed
          BarStyle = bsRectGradient
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
      end
    end
    object ContaTabSheet: TTabSheet
      Caption = 'Estad'#237'sticas de ingresos'
      ImageIndex = 2
      object ToolBar3: TToolBar
        Left = 0
        Top = 0
        Width = 435
        Height = 118
        AutoSize = True
        BorderWidth = 1
        Caption = 'ToolBar1'
        Flat = True
        Images = VC2MainForm.Imagenes
        TabOrder = 0
        object ToolButton11: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton11'
          ImageIndex = 5
          OnClick = ToolButton11Click
        end
        object ToolButton5: TToolButton
          Left = 23
          Top = 0
          Hint = 'Guardar grafica'
          Caption = 'ToolButton1'
          ImageIndex = 10
          OnClick = ToolButton1Click
        end
        object ToolButton7: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'ToolButton7'
          ImageIndex = 2
          Wrap = True
          Style = tbsSeparator
        end
        object StaticText5: TLabel
          Left = 0
          Top = 30
          Width = 98
          Height = 22
          Caption = 'Mostrar ingresos por '
        end
        object ContaByComboBox: TComboBox
          Left = 98
          Top = 30
          Width = 88
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 0
          TabOrder = 0
          Text = 'd'#237'as'
          OnChange = ContaUpdateQuery
          Items.Strings = (
            'd'#237'as'
            'meses'
            'a'#241'os')
        end
        object ByDayPanel: TPanel
          Left = 186
          Top = 30
          Width = 328
          Height = 22
          BevelOuter = bvNone
          TabOrder = 3
          object StaticText8: TLabel
            Left = 5
            Top = 2
            Width = 92
            Height = 13
            Caption = ' para los dias entre '
          end
          object StaticText9: TLabel
            Left = 205
            Top = 2
            Width = 11
            Height = 13
            Caption = ' y '
          end
          object DatePicker2: TDateTimePicker
            Left = 221
            Top = 0
            Width = 103
            Height = 22
            Date = 39271.659216215280000000
            Time = 39271.659216215280000000
            TabOrder = 1
            OnChange = ContaUpdateQuery
          end
          object DatePicker1: TDateTimePicker
            Left = 101
            Top = 0
            Width = 103
            Height = 22
            Date = 39271.659216215280000000
            Time = 39271.659216215280000000
            TabOrder = 0
            OnChange = ContaUpdateQuery
          end
        end
        object ToolButton6: TToolButton
          Left = 0
          Top = 30
          Width = 8
          Caption = 'ToolButton6'
          ImageIndex = 3
          Wrap = True
          Style = tbsSeparator
        end
        object ByMesPanel: TPanel
          Left = 0
          Top = 60
          Width = 436
          Height = 22
          BevelOuter = bvNone
          Caption = 'ByDayPanel'
          TabOrder = 1
          Visible = False
          object StaticText6: TLabel
            Left = 5
            Top = 2
            Width = 103
            Height = 13
            Caption = ' para los meses entre '
          end
          object StaticText7: TLabel
            Left = 268
            Top = 2
            Width = 11
            Height = 13
            Caption = ' y '
          end
          object MesComboBox1: TComboBox
            Left = 113
            Top = 1
            Width = 88
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 0
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
          object AnoComboBox1: TComboBox
            Left = 202
            Top = 1
            Width = 64
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 2
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
          object MesComboBox2: TComboBox
            Left = 281
            Top = 1
            Width = 88
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 1
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
          object AnoComboBox2: TComboBox
            Left = 370
            Top = 1
            Width = 64
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 3
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
        end
        object ToolButton8: TToolButton
          Left = 0
          Top = 60
          Width = 8
          Caption = 'ToolButton8'
          ImageIndex = 4
          Wrap = True
          Style = tbsSeparator
        end
        object ByYearPanel: TPanel
          Left = 0
          Top = 90
          Width = 252
          Height = 22
          BevelOuter = bvNone
          TabOrder = 2
          Visible = False
          object StaticText10: TLabel
            Left = 5
            Top = 2
            Width = 96
            Height = 13
            Caption = ' para los a'#241'os entre '
          end
          object StaticText11: TLabel
            Left = 172
            Top = 2
            Width = 11
            Height = 13
            Caption = ' y '
          end
          object AnoComboBox21: TComboBox
            Left = 106
            Top = 1
            Width = 64
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 1
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
          object AnoComboBox22: TComboBox
            Left = 186
            Top = 1
            Width = 64
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 0
            OnChange = ContaUpdateQuery
            Items.Strings = (
              'Enero'
              'Febrero'
              'Marzo'
              'Abril'
              'Mayo'
              'Junio'
              'Julio'
              'Agosto'
              'Setiembre'
              'Octubre'
              'Noviembre'
              'Diciembre')
          end
        end
      end
      object ContaChart: TChart
        Left = 0
        Top = 118
        Width = 435
        Height = 131
        BackWall.Brush.Color = clWhite
        BackWall.Brush.Style = bsClear
        BackWall.Color = clSilver
        BottomWall.Brush.Color = clWhite
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -16
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          'TChart')
        BackColor = clSilver
        BottomAxis.LabelsMultiLine = True
        LeftAxis.AxisValuesFormat = '#,##0,###'
        LeftAxis.Title.Caption = 'Monto recaudado'
        LeftAxis.Title.Font.Charset = ANSI_CHARSET
        LeftAxis.Title.Font.Color = clNavy
        LeftAxis.Title.Font.Height = -15
        LeftAxis.Title.Font.Name = 'Arial'
        LeftAxis.Title.Font.Style = [fsBold]
        Legend.DividingLines.Visible = True
        Legend.Font.Charset = DEFAULT_CHARSET
        Legend.Font.Color = clBlack
        Legend.Font.Height = -12
        Legend.Font.Name = 'Arial'
        Legend.Font.Style = []
        Legend.TextStyle = ltsRightValue
        Align = alClient
        BevelOuter = bvLowered
        TabOrder = 1
        object Series2: TBarSeries
          ColorEachPoint = True
          Marks.ArrowLength = 20
          Marks.Style = smsValue
          Marks.Visible = True
          PercentFormat = '##0,## %'
          SeriesColor = clGreen
          ValueFormat = '##0,##'
          BarStyle = bsRectGradient
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
      end
    end
  end
  object qryClientes: TZQuery
    Connection = Modulo.DBConnection
    ReadOnly = True
    Params = <>
    Left = 12
    Top = 57
    object qryClientesClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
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
    object qryClientesTotal: TLargeintField
      FieldName = 'Total'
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
    ReadOnly = True
    Params = <>
    Left = 60
    Top = 124
    object qryPeliculasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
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
    object qryPeliculasTotal: TLargeintField
      FieldName = 'Total'
    end
  end
  object qryConta: TZQuery
    ReadOnly = True
    Params = <>
    Left = 16
    Top = 136
  end
end
