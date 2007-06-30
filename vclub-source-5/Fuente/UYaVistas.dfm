object YaVistasFrm: TYaVistasFrm
  Left = 120
  Top = 150
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 296
  ClientWidth = 691
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid: THMDBGrid
    Left = 0
    Top = 29
    Width = 691
    Height = 248
    Align = alClient
    DataSource = dsVeses
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = ListaDblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'ClienteId'
        Title.Caption = 'Carned'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ClienteNombre'
        Title.Caption = 'Cliente'
        Width = 314
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PeliculaId'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PeliculaTitulo'
        Title.Caption = 'T'#237'tulo'
        Width = 314
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Count'
        Title.Caption = 'Veces pedida'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LastDate'
        Title.Caption = 'Ultima vez pedida'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LastReturn'
        Title.Caption = 'Ultima devoluci'#243'n'
        Visible = True
      end>
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 691
    Height = 29
    BorderWidth = 1
    Caption = 'ToolBar1'
    Flat = True
    Images = VC2MainForm.Imagenes
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Hint = 'Imprimir'
      Caption = 'ToolButton1'
      ImageIndex = 1
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 23
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object ToolButton3: TToolButton
      Left = 31
      Top = 0
      Hint = 'Salir'
      Caption = 'ToolButton3'
      ImageIndex = 4
      OnClick = ToolButton3Click
    end
    object ToolButton4: TToolButton
      Left = 54
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object StaticText: TStaticText
      Left = 62
      Top = 0
      Width = 8
      Height = 22
      Caption = '*'
      TabOrder = 0
    end
    object ComboBox: TComboBox
      Left = 70
      Top = 0
      Width = 133
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = ComboBoxChange
      Items.Strings = (
        'la '#250'ltima semana'
        'el '#250'ltimo mes'
        'el '#250'ltimo a'#241'o'
        'siempre')
    end
    object ToolButton5: TToolButton
      Left = 203
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object BuscarLbl: TStaticText
      Left = 211
      Top = 0
      Width = 58
      Height = 22
      Caption = 'Buscar por '
      TabOrder = 2
    end
    object BuscarEdt: TEdit
      Left = 269
      Top = 0
      Width = 92
      Height = 22
      TabOrder = 3
      OnChange = BuscarEdtChange
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 277
    Width = 691
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object qryVistas: TZQuery
    BeforeOpen = qryVistasBeforeOpen
    OnFilterRecord = qryVistasFilterRecord
    Params = <>
    Left = 10
    Top = 79
    object qryVistasClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryVistasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
    end
    object qryVistasLastDate: TDateField
      FieldName = 'LastDate'
    end
    object qryVistasCount: TSmallintField
      FieldName = 'Count'
    end
    object qryVistasClienteNombre: TStringField
      FieldKind = fkLookup
      FieldName = 'ClienteNombre'
      LookupDataSet = Modulo.tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
    object qryVistasPeliculaTitulo: TStringField
      FieldKind = fkLookup
      FieldName = 'PeliculaTitulo'
      LookupDataSet = Modulo.tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object qryVistasLastReturn: TDateField
      FieldName = 'LastReturn'
    end
  end
  object dsVeses: TDataSource
    DataSet = qryVistas
    Left = 40
    Top = 80
  end
  object PeliculasPopup: TPopupMenu
    Left = 16
    Top = 116
    object PeliAlqInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de la pel'#237'cula'
      Default = True
      OnClick = PeliAlqInfoItemClick
    end
    object PeliAlqJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de la pel'#237'cula'
      OnClick = ClienteAlqJumpItemClick
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 640
    Top = 204
    object MenuItem1: TMenuItem
      Caption = 'Cambiar fecha de devoluci'#243'n'
    end
    object MenuItem2: TMenuItem
      Caption = '-'
    end
    object MenuItem3: TMenuItem
      Caption = 'Ver informaci'#243'n de la pel'#237'cula'
      Default = True
    end
    object MenuItem4: TMenuItem
      Caption = 'Saltar a informaci'#243'n de la pel'#237'cula'
    end
  end
  object ClientesPopup: TPopupMenu
    Left = 48
    Top = 116
    object ClienteAlqInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      Default = True
      OnClick = PeliAlqInfoItemClick
    end
    object ClienteAlqJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      OnClick = ClienteAlqJumpItemClick
    end
  end
end
