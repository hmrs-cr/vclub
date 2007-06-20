object PeliculasVistaForm: TPeliculasVistaForm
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
  object Label1: TStaticText
    Left = 176
    Top = 8
    Width = 55
    Height = 17
    Caption = '&C'#243'digo:'
    FocusControl = CodigoEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
  end
  object Label2: TStaticText
    Left = 181
    Top = 40
    Width = 50
    Height = 17
    Caption = '&T'#237'tulo:'
    FocusControl = TituloEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 14
  end
  object Label3: TStaticText
    Left = 174
    Top = 72
    Width = 57
    Height = 17
    Caption = '&G'#233'nero:'
    FocusControl = GeneroEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 15
  end
  object Label4: TStaticText
    Left = 570
    Top = 104
    Width = 61
    Height = 17
    Caption = '&Formato:'
    FocusControl = PrecioEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 16
  end
  object Label5: TStaticText
    Left = 570
    Top = 72
    Width = 52
    Height = 17
    Caption = '&Precio:'
    FocusControl = FormatoEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 17
  end
  object Label6: TStaticText
    Left = 164
    Top = 104
    Width = 67
    Height = 17
    Caption = '&Duraci'#243'n:'
    FocusControl = DuracionEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 18
  end
  object Label7: TStaticText
    Left = 178
    Top = 136
    Width = 54
    Height = 17
    Caption = 'C&opias:'
    FocusControl = CopiasEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 19
  end
  object Label8: TStaticText
    Left = 318
    Top = 136
    Width = 81
    Height = 17
    Caption = 'D&isponibles:'
    FocusControl = DisponibleEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 20
  end
  object Label9: TStaticText
    Left = 594
    Top = 136
    Width = 38
    Height = 17
    Caption = '&A'#241'o:'
    FocusControl = AnoEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 21
  end
  object Label10: TStaticText
    Left = 24
    Top = 168
    Width = 136
    Height = 17
    Caption = 'Acto&r/Actriz principal:'
    FocusControl = ActorEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 22
  end
  object Label11: TStaticText
    Left = 112
    Top = 200
    Width = 49
    Height = 17
    Caption = '&Notas:'
    FocusControl = NotasEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 23
  end
  object Label12: TStaticText
    Left = 474
    Top = 168
    Width = 61
    Height = 17
    Caption = 'Dir&ector:'
    FocusControl = DirectorEdt
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 24
  end
  object PrecioEdt: TDBEdit
    Left = 624
    Top = 72
    Width = 145
    Height = 21
    Hint = 'Precio|Precio de alquiler al cliente'
    DataField = 'Precio'
    DataSource = Modulo.dsPeliculas
    TabOrder = 3
    OnKeyPress = PasarSiguienteControl
  end
  object DuracionEdt: TDBEdit
    Left = 224
    Top = 104
    Width = 225
    Height = 21
    Hint = 'Duraci'#243'n|Duraci'#243'n de la pel'#237'cula. Ej. 2 horas, Hora y media, etc'
    DataField = 'Duracion'
    DataSource = Modulo.dsPeliculas
    TabOrder = 4
    OnKeyPress = PasarSiguienteControl
  end
  object CopiasEdt: TDBEdit
    Left = 224
    Top = 136
    Width = 57
    Height = 21
    Hint = 'Copias|Total de copias de la pel'#237'cula'
    DataField = 'Copias'
    DataSource = Modulo.dsPeliculas
    TabOrder = 6
    OnKeyPress = PasarSiguienteControl
  end
  object AnoEdt: TDBEdit
    Left = 624
    Top = 136
    Width = 97
    Height = 21
    Hint = 'A'#241'o|A'#241'o de estreno de la pel'#237'cula'
    DataField = 'A'#241'o'
    DataSource = Modulo.dsPeliculas
    TabOrder = 8
    OnKeyPress = PasarSiguienteControl
  end
  object DisponibleEdt: TDBEdit
    Left = 392
    Top = 136
    Width = 57
    Height = 21
    Hint = 
      'Disponibles|N'#250'mero de copias disponibles actualmente para alquil' +
      'er. Este valor se actualiza cuando el cliente devuelve o alquila' +
      ' la pel'#237'cula'
    DataField = 'Disponible'
    DataSource = Modulo.dsPeliculas
    TabOrder = 7
    OnKeyPress = PasarSiguienteControl
  end
  object CodigoEdt: TDBEdit
    Left = 224
    Top = 8
    Width = 129
    Height = 21
    Hint = 
      'C'#243'digo|N'#250'mero de identificaci'#243'n de pel'#237'cula. No se permiten c'#243'di' +
      'gos duplicados'
    DataField = 'Codigo'
    DataSource = Modulo.dsPeliculas
    TabOrder = 0
    OnKeyPress = PasarSiguienteControl
  end
  object TituloEdt: TDBEdit
    Left = 224
    Top = 40
    Width = 545
    Height = 21
    Hint = 'T'#237'tulo|El t'#237'tulo de la pel'#237'cula'
    DataField = 'Titulo'
    DataSource = Modulo.dsPeliculas
    TabOrder = 1
    OnKeyPress = PasarSiguienteControl
  end
  object GeneroEdt: TDBEdit
    Left = 224
    Top = 72
    Width = 225
    Height = 21
    Hint = 
      'G'#233'nero|G'#233'nero o clasificaci'#243'n de la pel'#237'cula. Ej. Acci'#243'n, Drama,' +
      ' Ciencia ficci'#243'n, etc'
    DataField = 'Genero'
    DataSource = Modulo.dsPeliculas
    TabOrder = 2
    OnKeyPress = PasarSiguienteControl
  end
  object FormatoEdt: TDBComboBox
    Left = 624
    Top = 104
    Width = 121
    Height = 21
    Hint = 'Formato|Formato de la pel'#237'cula, ya sea DVD o VHS'
    DataField = 'Formato'
    DataSource = Modulo.dsPeliculas
    ItemHeight = 13
    Items.Strings = (
      'VHS'
      'DVD')
    TabOrder = 5
    OnKeyPress = PasarSiguienteControl
  end
  object PeliculasFotoPanel: TPanel
    Left = 8
    Top = 8
    Width = 137
    Height = 153
    Caption = 'SIN IMAGEN'
    TabOrder = 12
    object Foto: TImage
      Tag = 25
      Left = 1
      Top = 1
      Width = 135
      Height = 151
      Hint = 
        'Foto|Car'#225'tula de presentaci'#243'n de la pel'#237'cula. Doble click para a' +
        'gregar una imagen'
      Align = alClient
      PopupMenu = PopupMenu1
      Stretch = True
      OnDblClick = FotoDblClick
    end
  end
  object ActorEdt: TDBEdit
    Left = 160
    Top = 168
    Width = 289
    Height = 21
    Hint = 'Actores|Actores que protagonizan la pel'#237'cula'
    DataField = 'Actor principal'
    DataSource = Modulo.dsPeliculas
    TabOrder = 9
    OnKeyPress = PasarSiguienteControl
  end
  object NotasEdt: TDBMemo
    Left = 160
    Top = 200
    Width = 609
    Height = 65
    Hint = 'Notas|Alguna informaci'#243'n adicional referente a la pel'#237'cula '
    DataField = 'Notas'
    DataSource = Modulo.dsPeliculas
    ScrollBars = ssVertical
    TabOrder = 11
  end
  object DirectorEdt: TDBEdit
    Left = 528
    Top = 168
    Width = 241
    Height = 21
    Hint = 'Director|Nombre del director de la producci'#243'n'
    DataField = 'Director'
    DataSource = Modulo.dsPeliculas
    TabOrder = 10
    OnKeyPress = PasarSiguienteControl
  end
  object EditFormatosBtn: TButton
    Left = 747
    Top = 104
    Width = 21
    Height = 20
    Hint = 'Editar formatos ...'
    Caption = '...'
    TabOrder = 25
    OnClick = EditFormatosBtnClick
  end
  object AbrirFotoDlg: TOpenPictureDialog
    Title = 'Cargar imagen'
    Left = 504
    Top = 224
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
end
