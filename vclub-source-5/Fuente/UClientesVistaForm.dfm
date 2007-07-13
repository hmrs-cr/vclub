object ClientesVistaForm: TClientesVistaForm
  Left = 0
  Top = 0
  Width = 757
  Height = 452
  HorzScrollBar.Tracking = True
  VertScrollBar.Tracking = True
  Align = alClient
  TabOrder = 0
  OnMouseWheelDown = FrameMouseWheelDown
  OnMouseWheelUp = FrameMouseWheelUp
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 757
    Height = 452
    Align = alClient
    BevelOuter = bvNone
    FullRepaint = False
    TabOrder = 0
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
    object Label1: TLabel
      Left = 200
      Top = 8
      Width = 42
      Height = 13
      Caption = '&Carnet:'
      FocusControl = CarnedEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 195
      Top = 40
      Width = 48
      Height = 13
      Caption = '&Nombre:'
      FocusControl = NombreEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 183
      Top = 72
      Width = 59
      Height = 13
      Caption = '&Direcci'#243'n:'
      FocusControl = DireccionEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 198
      Top = 104
      Width = 44
      Height = 13
      Caption = 'C'#233'du&la:'
      FocusControl = CedulaEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 174
      Top = 136
      Width = 68
      Height = 13
      Caption = 'Nacimiento:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 520
      Top = 136
      Width = 55
      Height = 13
      Caption = '&Tel'#233'fono:'
      FocusControl = TelefenoEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 536
      Top = 104
      Width = 39
      Height = 13
      Caption = '&E-mail:'
      FocusControl = EmailEdt
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object MorosoLbl: TLabel
      Left = 424
      Top = 8
      Width = 8
      Height = 20
      Caption = '*'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Label7: TLabel
      Left = 8
      Top = 168
      Width = 38
      Height = 13
      Caption = 'N&otas:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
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
        'Carnet|N'#250'mero de identificaci'#243'n del cliente, no se permiten carn' +
        'ets duplicados'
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
      DataField = 'Email'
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
      TabOrder = 9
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
      Date = 37646.365501736100000000
      Time = 37646.365501736100000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnKeyPress = PasarSiguienteControl
      DataField = 'Nacimiento'
      DataSource = Modulo.dsClientes
    end
    object Button1: TButton
      Left = 672
      Top = 240
      Width = 99
      Height = 25
      Hint = 'Muestra informaci'#243'n adcional del cliente'
      Caption = '&Otra informaci'#243'n'
      TabOrder = 8
      OnClick = Button1Click
    end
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
