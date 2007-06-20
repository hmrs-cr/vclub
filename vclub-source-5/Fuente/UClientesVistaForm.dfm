object ClientesVistaForm: TClientesVistaForm
  Left = 0
  Top = 0
  Width = 443
  Height = 277
  HorzScrollBar.Tracking = True
  VertScrollBar.Tracking = True
  Align = alClient
  TabOrder = 0
  OnMouseWheelDown = FrameMouseWheelDown
  OnMouseWheelUp = FrameMouseWheelUp
  object LlamarBtn: TSpeedButton
    Left = 744
    Top = 136
    Width = 23
    Height = 22
    Hint = 'Llama a cliente'
    Flat = True
    Transparent = False
    OnClick = LlamarBtnClick
  end
  object EmailBtn: TSpeedButton
    Left = 744
    Top = 104
    Width = 23
    Height = 22
    Hint = 'Embiar mensaje'
    Flat = True
    Transparent = False
    OnClick = EmailBtnClick
  end
  object Label1: TStaticText
    Left = 200
    Top = 8
    Width = 53
    Height = 17
    Caption = '&Carnet:'
    FocusControl = CarnedEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
  end
  object Label2: TStaticText
    Left = 195
    Top = 40
    Width = 59
    Height = 17
    Caption = '&Nombre:'
    FocusControl = NombreEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 11
  end
  object Label3: TStaticText
    Left = 183
    Top = 72
    Width = 70
    Height = 17
    Caption = '&Direcci'#243'n:'
    FocusControl = DireccionEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
  end
  object Label4: TStaticText
    Left = 198
    Top = 104
    Width = 55
    Height = 17
    Caption = 'C'#233'du&la:'
    FocusControl = CedulaEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
  end
  object Label5: TStaticText
    Left = 174
    Top = 136
    Width = 72
    Height = 17
    Caption = 'Nacimiento:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
  end
  object Label6: TStaticText
    Left = 520
    Top = 136
    Width = 66
    Height = 17
    Caption = '&Tel'#233'fono:'
    FocusControl = TelefenoEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
  end
  object Label7: TStaticText
    Left = 8
    Top = 168
    Width = 49
    Height = 17
    Caption = 'N&otas:'
    FocusControl = NotasEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 16
  end
  object Label9: TStaticText
    Left = 536
    Top = 104
    Width = 50
    Height = 17
    Caption = '&E-mail:'
    FocusControl = EmailEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 17
  end
  object MorosoLbl: TStaticText
    Left = 424
    Top = 8
    Width = 12
    Height = 24
    Caption = '*'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -16
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 18
    Visible = False
  end
  object DireccionEdt: TDBEdit
    Left = 248
    Top = 72
    Width = 521
    Height = 21
    Hint = 'Direcci'#243'n|Direcci'#243'n o apartado postal del cliente'
    DataField = 'Direccion'
    DataSource = Modulo.dsClientes
    TabOrder = 2
    OnKeyPress = PasarSiguienteControl
  end
  object TelefenoEdt: TDBEdit
    Left = 584
    Top = 136
    Width = 161
    Height = 21
    Hint = 'Tel'#233'fono|N'#250'mero telef'#243'nico del cliente'
    DataField = 'Telefono'
    DataSource = Modulo.dsClientes
    TabOrder = 6
    OnKeyPress = PasarSiguienteControl
  end
  object NombreEdt: TDBEdit
    Left = 248
    Top = 40
    Width = 521
    Height = 21
    Hint = 'Nombre|Nombre completo del cliente'
    DataField = 'Nombre'
    DataSource = Modulo.dsClientes
    TabOrder = 1
    OnKeyPress = PasarSiguienteControl
  end
  object CarnedEdt: TDBEdit
    Left = 248
    Top = 8
    Width = 161
    Height = 21
    Hint = 
      'Carn'#233'|N'#250'mero de identificaci'#243'n del cliente, no se permiten carn'#233 +
      's duplicados'
    DataField = 'Carned'
    DataSource = Modulo.dsClientes
    TabOrder = 0
    OnKeyPress = PasarSiguienteControl
  end
  object CedulaEdt: TDBEdit
    Left = 248
    Top = 104
    Width = 185
    Height = 21
    Hint = 
      'C'#233'dula|N'#250'mero de c'#233'dula o documento de identificaci'#243'n del client' +
      'e'
    DataField = 'Cedula'
    DataSource = Modulo.dsClientes
    TabOrder = 3
    OnKeyPress = PasarSiguienteControl
  end
  object NotasEdt: TDBMemo
    Left = 64
    Top = 168
    Width = 705
    Height = 65
    Hint = 'Notas|Alguna informaci'#243'n adicional referente al cliente'
    DataField = 'Notas'
    DataSource = Modulo.dsClientes
    ScrollBars = ssVertical
    TabOrder = 7
  end
  object EmailEdt: TDBEdit
    Left = 584
    Top = 104
    Width = 161
    Height = 21
    Hint = 'E-mail|Direcci'#243'n de correo electr'#243'nico del cliente'
    DataField = 'E-mail'
    DataSource = Modulo.dsClientes
    TabOrder = 4
    OnKeyPress = PasarSiguienteControl
  end
  object ClientesFotoPanel: TPanel
    Left = 8
    Top = 8
    Width = 137
    Height = 153
    Caption = 'SIN IMAGEN'
    TabOrder = 8
    object Foto: TImage
      Tag = 25
      Left = 1
      Top = 1
      Width = 135
      Height = 151
      Hint = 'Foto|Fotograf'#237'a del cliente. Doble click para agregar una imagen'
      Align = alClient
      PopupMenu = PopupMenu1
      Stretch = True
      OnDblClick = FotoDblClick
    end
  end
  object NacimientoEdt: TDBDateTimePicker
    Left = 248
    Top = 136
    Width = 153
    Height = 21
    Hint = 'Fecha de nacimiento|Cumplea'#241'os del cliente'
    CalAlignment = dtaLeft
    Date = 37646.3655017361
    Time = 37646.3655017361
    DateFormat = dfShort
    DateMode = dmComboBox
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Kind = dtkDate
    ParseInput = False
    ParentFont = False
    TabOrder = 5
    OnKeyPress = PasarSiguienteControl
    DataField = 'Fecha de nacimiento'
    DataSource = Modulo.dsClientes
  end
  object Button1: TButton
    Left = 672
    Top = 240
    Width = 99
    Height = 25
    Hint = 'Muestra informaci'#243'n adcional del cliente'
    Caption = '&Otra informaci'#243'n'
    TabOrder = 9
    OnClick = Button1Click
  end
  object AbrirFotoDlg: TOpenPictureDialog
    Title = 'Cargar imagen'
    Left = 496
    Top = 96
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 168
    Top = 120
    object Cargar1: TMenuItem
      Caption = 'Cargar'
      OnClick = FotoDblClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar1Click
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 512
    OnTimer = Timer1Timer
    Left = 152
    Top = 16
  end
end
