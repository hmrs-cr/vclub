object ClientesVistaRegilla: TClientesVistaRegilla
  Left = 0
  Top = 0
  Width = 800
  Height = 277
  Align = alClient
  TabOrder = 0
  object RegillaClientes: THMDBGrid
    Tag = 24
    Left = 0
    Top = 0
    Width = 800
    Height = 277
    Align = alClient
    DataSource = Modulo.dsClientes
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
    OnDrawColumnCell = RegillaClientesDrawColumnCell
    OnDblClick = RegillaClientesDblClick
    OnKeyDown = RegillaClientesKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'FechaIng'
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Carned'
        Width = 77
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nombre'
        Width = 310
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Direccion'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Telefono'
        Width = 109
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cedula'
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EMail'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Nacimiento'
        Title.Caption = 'Nacimiento'
        Width = 77
        Visible = True
      end>
  end
end
