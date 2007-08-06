object PeliculasVistaRegilla: TPeliculasVistaRegilla
  Left = 0
  Top = 0
  Width = 443
  Height = 270
  Align = alClient
  TabOrder = 0
  object RegillaPeliculas: THMDBGrid
    Tag = 24
    Left = 0
    Top = 0
    Width = 443
    Height = 270
    Align = alClient
    DataSource = Modulo.dsPeliculas
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDblClick = RegillaPeliculasDblClick
    OnKeyDown = RegillaPeliculasKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'FechaIng'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Codigo'
        Width = 125
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Titulo'
        Width = 353
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Genero'
        Width = 103
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Formato'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Duracion'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Precio'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Copias'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Disponible'
        Width = 79
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ano'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Actor'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Director'
        Visible = False
      end>
  end
end
