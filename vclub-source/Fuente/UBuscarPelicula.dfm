object BuscarPeliculaFrm: TBuscarPeliculaFrm
  Left = 124
  Top = 47
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Buscar pelicula'
  ClientHeight = 454
  ClientWidth = 519
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 443
    Top = 5
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 443
    Top = 37
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = 0
    Width = 433
    Height = 433
    TabOrder = 0
    object Label1: TStaticText
      Left = 8
      Top = 16
      Width = 99
      Height = 17
      Caption = '&Buscar por c'#243'digo:'
      FocusControl = CodigoEdt
      TabOrder = 3
    end
    object Label2: TStaticText
      Left = 128
      Top = 16
      Width = 91
      Height = 17
      Caption = 'B&uscar por t'#237'tulo:'
      FocusControl = TituloEdt
      TabOrder = 4
    end
    object CodigoEdt: TEdit
      Left = 8
      Top = 33
      Width = 113
      Height = 21
      TabOrder = 0
      OnChange = CodigoEdtChange
      OnKeyDown = CodigoEdtKeyDown
    end
    object TituloEdt: TEdit
      Left = 128
      Top = 33
      Width = 297
      Height = 21
      TabOrder = 1
      OnChange = TituloEdtChange
      OnKeyDown = CodigoEdtKeyDown
    end
    object PeliculasGrid: THMDBGrid
      Left = 8
      Top = 64
      Width = 417
      Height = 361
      DataSource = dsqryPeliculas
      Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDrawColumnCell = PeliculasGridDrawColumnCell
      OnDblClick = PeliculasGridDblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'Codigo'
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Titulo'
          Width = 279
          Visible = True
        end>
    end
  end
  object StaticText1: TStaticText
    Left = 0
    Top = 440
    Width = 283
    Height = 17
    Caption = '* Las peliculas marcadas con rojo se encuentran agotadas.'
    TabOrder = 3
  end
  object qryPeliculas: TQuery
    DatabaseName = 'VClubDB'
    SQL.Strings = (
      'select Codigo, Titulo, Disponible from Peliculas order by Titulo')
    Left = 440
    Top = 72
    object qryPeliculasCodigo: TStringField
      FieldName = 'Codigo'
      Size = 16
    end
    object qryPeliculasTitulo: TStringField
      FieldName = 'Titulo'
      Size = 64
    end
    object qryPeliculasDisponible: TSmallintField
      FieldName = 'Disponible'
    end
  end
  object dsqryPeliculas: TDataSource
    DataSet = qryPeliculas
    Left = 440
    Top = 104
  end
end
