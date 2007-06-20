object ClientesVistaRegilla: TClientesVistaRegilla
  Left = 0
  Top = 0
  Width = 443
  Height = 277
  Align = alClient
  TabOrder = 0
  object RegillaClientes: THMDBGrid
    Tag = 24
    Left = 0
    Top = 0
    Width = 443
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
        FieldName = 'Carned'
        Width = 95
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nombre'
        Width = 318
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
        Width = 133
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cedula'
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'E-Mail'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Fecha de nacimiento'
        Title.Caption = 'Nacimiento'
        Width = 94
        Visible = True
      end>
  end
end
