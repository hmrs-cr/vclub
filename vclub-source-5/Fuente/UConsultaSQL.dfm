object ConsultaSQLFrm: TConsultaSQLFrm
  Left = 0
  Top = 0
  Width = 718
  Height = 411
  Align = alClient
  TabOrder = 0
  object Splitter3: TSplitter
    Left = 0
    Top = 28
    Width = 718
    Height = 3
    Cursor = crVSplit
    Align = alTop
    AutoSnap = False
    ResizeStyle = rsUpdate
  end
  object SQLLbl: TStaticText
    Left = 0
    Top = 31
    Width = 718
    Height = 380
    Align = alClient
    Alignment = taCenter
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object ConsultaHerBar: TToolBar
    Left = 0
    Top = 0
    Width = 718
    Height = 28
    AutoSize = True
    BorderWidth = 1
    Flat = True
    Images = VC2MainForm.Imagenes
    TabOrder = 0
    Wrapable = False
    object ToolButton15: TToolButton
      Left = 0
      Top = 0
      Hint = 'Nueva consulta'
      ImageIndex = 12
      OnClick = NuevaConsulta
    end
    object ToolButton17: TToolButton
      Left = 23
      Top = 0
      Hint = 'Abrir consulta'
      DropdownMenu = MRUPopup
      ImageIndex = 11
      PopupMenu = MRUPopup
      Style = tbsDropDown
      OnClick = AbrirConsulta
    end
    object ToolButton16: TToolButton
      Left = 59
      Top = 0
      Hint = 'Guardar consulta'
      ImageIndex = 10
      OnClick = GuardarConsulta
    end
    object ToolButton18: TToolButton
      Left = 82
      Top = 0
      Width = 8
      ImageIndex = 0
      Style = tbsSeparator
    end
    object OpGridBtn: TToolButton
      Left = 90
      Top = 0
      ImageIndex = 7
      OnClick = OpGridBtnClick
    end
    object PrintGridBtn: TToolButton
      Left = 113
      Top = 0
      ImageIndex = 1
      OnClick = PrintGridBtnClick
    end
    object ToolButton14: TToolButton
      Left = 136
      Top = 0
      Width = 9
      Style = tbsSeparator
    end
    object ToolButton19: TToolButton
      Left = 145
      Top = 0
      Hint = 'Ejecutar consulta'
      ImageIndex = 13
      OnClick = EjecutarConsulta
    end
  end
  object ConsultaGrd: THMDBGrid
    Left = 0
    Top = 31
    Width = 718
    Height = 380
    Hint = 'Resultado de la consulta|'
    Align = alClient
    DataSource = dsConsulta
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Visible = False
    OnDblClick = ConsultaGrdDblClick
  end
  object qryConsulta: TZQuery
    BeforeOpen = qryConsultaBeforeOpen
    AfterOpen = qryConsultaAfterOpen
    Params = <>
    Left = 102
    Top = 85
  end
  object GuardarSqlDlg: TSaveDialog
    DefaultExt = 'vcq'
    Filter = 'Archivos VClub de consulta (*.vcq)|*.vcq'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Guardar consulta'
    Left = 66
    Top = 87
  end
  object MRUPopup: TPopupMenu
    AutoHotkeys = maManual
    Left = 34
    Top = 87
  end
  object AbrirDlg: TOpenDialog
    Filter = 'Archivos VClub de consulta|*.vcq'
    Title = 'Abrir consulta'
    Left = 36
    Top = 126
  end
  object dsConsulta: TDataSource
    DataSet = qryConsulta
    Left = 73
    Top = 121
  end
end
