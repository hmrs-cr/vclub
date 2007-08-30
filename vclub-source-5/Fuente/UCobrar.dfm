object CobrarFrm: TCobrarFrm
  Left = 217
  Top = 85
  HelpContext = 50
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Cobrar'
  ClientHeight = 504
  ClientWidth = 515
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
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl: TPageControl
    Left = 0
    Top = 288
    Width = 409
    Height = 193
    ActivePage = SinPagarPage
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
    Left = 416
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
  object GroupBox2: TGroupBox
    Left = 0
    Top = 0
    Width = 409
    Height = 281
    Caption = ' Cobro '
    TabOrder = 0
    object Bevel1: TBevel
      Left = 20
      Top = 187
      Width = 369
      Height = 9
      Shape = bsTopLine
      Style = bsRaised
    end
    object Label1: TLabel
      Left = 16
      Top = 64
      Width = 148
      Height = 13
      Caption = 'Sub total:                       '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 16
      Top = 120
      Width = 128
      Height = 13
      Caption = '&Porcentaje descuento:'
      FocusControl = DescuentoEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Shell Dlg'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 224
      Top = 123
      Width = 14
      Height = 16
      Caption = '%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 16
      Top = 152
      Width = 147
      Height = 13
      Caption = 'P&aga con                       '
      FocusControl = PagaConEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 16
      Top = 208
      Width = 112
      Height = 20
      Caption = 'Total a pagar:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TotalAPagarLbl: TLabel
      Left = 184
      Top = 200
      Width = 238
      Height = 37
      Caption = 'TotalAPagarLbl'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -32
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 16
      Top = 248
      Width = 66
      Height = 20
      Caption = 'Cambio:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object CambioLbl: TLabel
      Left = 184
      Top = 248
      Width = 100
      Height = 24
      Caption = 'CambioLbl'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 16
      Top = 88
      Width = 148
      Height = 13
      Caption = 'Monto extra:                   '
      FocusControl = DescuentoEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 32
      Width = 59
      Height = 13
      Caption = 'Concepto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PagaConEdt: TEdit
      Left = 176
      Top = 152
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
      Top = 120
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
      Top = 88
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
      Top = 64
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 1
      Text = '0'
      OnChange = Actualizar
      OnKeyPress = BlockChars
    end
    object ConseptoEdt: TEdit
      Left = 176
      Top = 32
      Width = 225
      Height = 21
      TabOrder = 0
    end
  end
  object CerrarBtn: TButton
    Left = 416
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
    Left = 416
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
    Top = 485
    Width = 515
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object qrySinPagar: TZQuery
    Connection = Modulo.DBConnection
    BeforeOpen = qrySinPagarBeforeOpen
    Params = <>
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
    object qrySinPagarDeudaId: TIntegerField
      FieldName = 'DeudaId'
      Origin = 'VCLUBDB."Alquiladas.DB".DeudaId'
    end
    object qrySinPagarContaId: TIntegerField
      FieldName = 'ContaId'
      Origin = 'VCLUBDB."Alquiladas.DB".ContaId'
    end
    object qrySinPagarId: TIntegerField
      FieldName = 'Id'
    end
  end
  object dsSinPagar: TDataSource
    DataSet = qrySinPagar
    Left = 352
    Top = 120
  end
  object qryMultasSinPagar: TZQuery
    Connection = Modulo.DBConnection
    BeforeOpen = qryMultasSinPagarBeforeOpen
    OnCalcFields = qryMultasSinPagarCalcFields
    Params = <>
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
    object qryMultasSinPagarId: TIntegerField
      FieldName = 'Id'
    end
  end
  object dsMultasSinPagar: TDataSource
    DataSet = qryMultasSinPagar
    Left = 352
    Top = 160
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'txt'
    Filter = 'Archivos de texto (*.txt)|*.txt|Todos los archivos (*.*)|*.*'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 320
    Top = 88
  end
end
