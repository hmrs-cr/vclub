object CobrarFrm: TCobrarFrm
  Left = 297
  Top = 5
  HelpContext = 50
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Cobrar'
  ClientHeight = 488
  ClientWidth = 410
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  ShowHint = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl: TPageControl
    Left = 0
    Top = 272
    Width = 409
    Height = 193
    ActivePage = SinPagarPage
    TabIndex = 0
    TabOrder = 5
    object SinPagarPage: TTabSheet
      Caption = 'Pel'#237'culas sin pagar'
      object SinPagarGrid: THMDBGrid
        Left = 0
        Top = 27
        Width = 401
        Height = 138
        Align = alClient
        DataSource = dsSinPagar
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnCellClick = SinPagarGridCellClick
        OnDrawColumnCell = SinPagarGridDrawColumnCell
        Columns = <
          item
            Expanded = False
            Width = 16
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PeliculaId'
            Title.Caption = 'C'#243'digo'
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PeliculaTitulo'
            Title.Caption = 'T'#237'tulo'
            Width = 226
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Precio'
            Width = 58
            Visible = True
          end>
      end
      object ToolBar1: TToolBar
        Left = 0
        Top = 0
        Width = 401
        Height = 27
        AutoSize = True
        BorderWidth = 1
        ButtonHeight = 21
        ButtonWidth = 104
        Caption = 'ToolBar1'
        Flat = True
        ShowCaptions = True
        TabOrder = 1
        object ToolButton3: TToolButton
          Left = 0
          Top = 0
          Caption = 'Seleccionar todo'
          ImageIndex = 0
          OnClick = SelectAll
        end
        object ToolButton6: TToolButton
          Left = 104
          Top = 0
          Width = 8
          Caption = 'ToolButton6'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object ToolButton4: TToolButton
          Left = 112
          Top = 0
          Caption = 'Seleccionar ninguno'
          ImageIndex = 1
          OnClick = SelectNone
        end
      end
    end
    object MultasSinPagarPage: TTabSheet
      Caption = 'Pel'#237'culas con multa'
      ImageIndex = 1
      object DeudasGrid: THMDBGrid
        Left = 0
        Top = 27
        Width = 401
        Height = 138
        Align = alClient
        DataSource = dsMultasSinPagar
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnCellClick = DeudasGridCellClick
        OnDrawColumnCell = DeudasGridDrawColumnCell
        Columns = <
          item
            Expanded = False
            Width = 16
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PeliculaId'
            Title.Caption = 'C'#243'digo'
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PeliculaTitulo'
            Title.Caption = 'T'#237'tulo'
            Width = 226
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Multa'
            Width = 58
            Visible = True
          end>
      end
      object ToolBar2: TToolBar
        Left = 0
        Top = 0
        Width = 401
        Height = 27
        AutoSize = True
        BorderWidth = 1
        ButtonHeight = 21
        ButtonWidth = 104
        Caption = 'ToolBar1'
        Flat = True
        ShowCaptions = True
        TabOrder = 1
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Caption = 'Seleccionar todo'
          ImageIndex = 0
          OnClick = SelectAll
        end
        object ToolButton5: TToolButton
          Left = 104
          Top = 0
          Width = 8
          Caption = 'ToolButton5'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object ToolButton2: TToolButton
          Left = 112
          Top = 0
          Caption = 'Seleccionar ninguno'
          ImageIndex = 1
          OnClick = SelectNone
        end
      end
    end
  end
  object AceptarBtn: TButton
    Left = 303
    Top = 6
    Width = 98
    Height = 25
    Hint = 
      'Procesa la informaci'#243'n del cobro y la agrega a lista de ingresos' +
      ' a caja'
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = AceptarBtnClick
  end
  object GroupBox2: TNewGroupBox
    Left = 0
    Top = 0
    Width = 289
    Height = 265
    Caption = ' Cobro '
    TabOrder = 0
    object Bevel1: TBevel
      Left = 16
      Top = 195
      Width = 257
      Height = 9
      Shape = bsTopLine
      Style = bsRaised
    end
    object Label1: TStaticText
      Left = 16
      Top = 72
      Width = 152
      Height = 17
      Caption = 'Sub total:                       '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object Label4: TStaticText
      Left = 16
      Top = 128
      Width = 140
      Height = 17
      Caption = '&Porcentaje descuento:'
      FocusControl = DescuentoEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Shell Dlg'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object Label5: TStaticText
      Left = 224
      Top = 131
      Width = 18
      Height = 20
      Caption = '%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object Label7: TStaticText
      Left = 16
      Top = 160
      Width = 158
      Height = 17
      Caption = 'P&aga con                       '
      FocusControl = PagaConEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object Label6: TStaticText
      Left = 16
      Top = 208
      Width = 85
      Height = 17
      Caption = 'Total a pagar:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object TotalAPagarLbl: TStaticText
      Left = 184
      Top = 208
      Width = 92
      Height = 17
      Caption = 'TotalAPagarLbl'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
    end
    object Label8: TStaticText
      Left = 16
      Top = 232
      Width = 50
      Height = 17
      Caption = 'Cambio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
    object CambioLbl: TStaticText
      Left = 184
      Top = 232
      Width = 53
      Height = 17
      Caption = 'CambioLbl'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object Label2: TStaticText
      Left = 16
      Top = 96
      Width = 152
      Height = 17
      Caption = 'Monto extra:                   '
      FocusControl = DescuentoEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
    end
    object Label3: TStaticText
      Left = 16
      Top = 24
      Width = 63
      Height = 17
      Caption = 'Concepto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
    end
    object PagaConEdt: TEdit
      Left = 176
      Top = 160
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 4
      Text = '0'
      OnChange = Actualizar
      OnKeyPress = BlockChars
    end
    object DescuentoEdt: TEdit
      Left = 176
      Top = 128
      Width = 41
      Height = 21
      MaxLength = 2
      TabOrder = 3
      Text = '0'
      OnChange = Actualizar
      OnKeyPress = BlockChars
    end
    object ExtraEdt: TEdit
      Left = 176
      Top = 96
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 2
      Text = '0'
      OnChange = Actualizar
      OnKeyPress = BlockChars
    end
    object TotalCompraEdt: TEdit
      Left = 176
      Top = 72
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 1
      Text = '0'
      OnChange = Actualizar
      OnKeyPress = BlockChars
    end
    object ConseptoEdt: TEdit
      Left = 16
      Top = 42
      Width = 225
      Height = 21
      TabOrder = 0
    end
  end
  object CerrarBtn: TButton
    Left = 303
    Top = 86
    Width = 98
    Height = 25
    Hint = 'Cierra la ventana sin guardar ni imprimir nada '
    Cancel = True
    Caption = 'Cerrar'
    ModalResult = 2
    TabOrder = 2
  end
  object Button1: TButton
    Left = 303
    Top = 46
    Width = 97
    Height = 25
    Hint = 'Agrega el monto a la lista de deudas del cliente '
    Caption = 'Agregar a deudas'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Estado: TStatusBar
    Left = 0
    Top = 469
    Width = 410
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object qrySinPagar: TQuery
    BeforeOpen = qrySinPagarBeforeOpen
    DatabaseName = 'VClubDB'
    RequestLive = True
    Left = 320
    Top = 120
    object qrySinPagarPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = 'VCLUBDB."Alquiladas.DB".PeliculaId'
      Size = 16
    end
    object qrySinPagarPrecio: TFloatField
      FieldName = 'Precio'
      Origin = 'VCLUBDB."Alquiladas.DB".Precio'
      currency = True
    end
    object qrySinPagarPeliculaTitulo: TStringField
      FieldKind = fkLookup
      FieldName = 'PeliculaTitulo'
      LookupDataSet = Modulo.tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object qrySinPagarPagada: TBooleanField
      FieldName = 'Pagada'
      Origin = 'VCLUBDB."Alquiladas.DB".Pagada'
    end
    object qrySinPagarSelected: TBooleanField
      FieldName = 'Selected'
      Origin = 'VCLUBDB."Alquiladas.DB".Selected'
    end
    object qrySinPagarDeudaId: TIntegerField
      FieldName = 'DeudaId'
      Origin = 'VCLUBDB."Alquiladas.DB".DeudaId'
    end
    object qrySinPagarContaId: TIntegerField
      FieldName = 'ContaId'
      Origin = 'VCLUBDB."Alquiladas.DB".ContaId'
    end
  end
  object dsSinPagar: TDataSource
    DataSet = qrySinPagar
    Left = 352
    Top = 120
  end
  object qryMultasSinPagar: TQuery
    BeforeOpen = qryMultasSinPagarBeforeOpen
    OnCalcFields = qryMultasSinPagarCalcFields
    DatabaseName = 'VClubDB'
    RequestLive = True
    Left = 320
    Top = 160
    object qryMultasSinPagarPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = 'VCLUBDB."Alquiladas.DB".PeliculaId'
      Size = 16
    end
    object qryMultasSinPagarPrecio: TFloatField
      FieldName = 'Precio'
      Origin = 'VCLUBDB."Alquiladas.DB".Precio'
    end
    object qryMultasSinPagarMultaCancelada: TBooleanField
      FieldName = 'MultaCancelada'
      Origin = 'VCLUBDB."Alquiladas.DB".MultaCancelada'
    end
    object qryMultasSinPagarFecha: TDateTimeField
      FieldName = 'Fecha'
      Origin = 'VCLUBDB."Alquiladas.DB".Fecha'
    end
    object qryMultasSinPagarPeliculaTitulo: TStringField
      FieldKind = fkLookup
      FieldName = 'PeliculaTitulo'
      LookupDataSet = Modulo.tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object qryMultasSinPagarDevolucion: TDateField
      FieldName = 'Devolucion'
      Origin = 'VCLUBDB."Alquiladas.DB".Devolucion'
    end
    object qryMultasSinPagarMultaSelected: TBooleanField
      FieldName = 'MultaSelected'
      Origin = 'VCLUBDB."Alquiladas.DB".MultaSelected'
    end
    object qryMultasSinPagarDeudaId: TIntegerField
      FieldName = 'DeudaId'
      Origin = 'VCLUBDB."Alquiladas.DB".DeudaId'
    end
    object qryMultasSinPagarContaId: TIntegerField
      FieldName = 'ContaId'
      Origin = 'VCLUBDB."Alquiladas.DB".ContaId'
    end
    object qryMultasSinPagarMulta: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Multa'
      currency = True
      Calculated = True
    end
  end
  object dsMultasSinPagar: TDataSource
    DataSet = qryMultasSinPagar
    Left = 352
    Top = 160
  end
end
