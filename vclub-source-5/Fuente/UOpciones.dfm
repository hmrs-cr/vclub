object OpcionesFrm: TOpcionesFrm
  Left = 207
  Top = 133
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Opciones'
  ClientHeight = 437
  ClientWidth = 529
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PaintBox: TPaintBox
    Left = 152
    Top = 0
    Width = 377
    Height = 23
    OnPaint = PaintBoxPaint
  end
  object Label9: TLabel
    Left = 156
    Top = 4
    Width = 7
    Height = 16
    Caption = '*'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBtnFace
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object AceptarBtn: TButton
    Left = 368
    Top = 409
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelarBtn: TButton
    Left = 454
    Top = 409
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object TreeView: TTreeView
    Left = 0
    Top = 0
    Width = 145
    Height = 401
    HotTrack = True
    Indent = 19
    ReadOnly = True
    TabOrder = 2
    OnChange = TreeViewChange
  end
  object Panel2: TPanel
    Left = 152
    Top = 23
    Width = 377
    Height = 378
    BevelOuter = bvLowered
    TabOrder = 3
    object PageControl1: TPageControl
      Left = 1
      Top = 1
      Width = 375
      Height = 376
      ActivePage = DataBaseTabSheet
      Align = alClient
      MultiLine = True
      Style = tsButtons
      TabOrder = 0
      object GeneralTabSheet: TTabSheet
        Caption = 'General'
        TabVisible = False
        object Label1: TStaticText
          Left = 8
          Top = 8
          Width = 109
          Height = 17
          Caption = '&T'#237'tulo de la ventana:'
          FocusControl = TituloEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object Label2: TStaticText
          Left = 8
          Top = 55
          Width = 155
          Height = 17
          Caption = '&Im'#225'gen para la Splash Screen:'
          FocusControl = SplashImgEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object TituloEdt: TEdit
          Tag = 35
          Left = 8
          Top = 26
          Width = 337
          Height = 21
          Hint = 
            'Este es el texto que se ve en la barra de t'#237'tulo de la ventana p' +
            'rincipal. (es el mismo texto del t'#237'tulo de la factura)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object SplashImgEdt: TEdit
          Tag = 32
          Left = 8
          Top = 74
          Width = 313
          Height = 21
          Hint = 
            'El archivo de im'#225'gen que se usa para la pantalla inicial que se ' +
            'presenta cuando el programa se esta cargando'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object ExaminarBtn: TButton
          Left = 326
          Top = 74
          Width = 21
          Height = 21
          Hint = 'Examinar ...'
          Caption = '...'
          TabOrder = 4
          OnClick = ExaminarBtnClick
        end
        object StaticText8: TStaticText
          Left = 8
          Top = 112
          Width = 264
          Height = 17
          Caption = 'Cantidad de dias en los que se puede anular alquileres:'
          TabOrder = 5
        end
        object AADCEdit: TEdit
          Left = 272
          Top = 112
          Width = 49
          Height = 21
          TabOrder = 6
          Text = '0'
        end
        object AADCount: TUpDown
          Left = 321
          Top = 112
          Width = 15
          Height = 21
          Associate = AADCEdit
          Max = 32767
          TabOrder = 7
        end
        object StaticText9: TStaticText
          Left = 8
          Top = 144
          Width = 182
          Height = 17
          Caption = 'Avisar de alquileres de cortes'#237'a cada '
          TabOrder = 8
        end
        object Edit1: TEdit
          Left = 184
          Top = 144
          Width = 25
          Height = 21
          TabOrder = 9
          Text = '0'
        end
        object CortesiaCount: TUpDown
          Left = 209
          Top = 144
          Width = 15
          Height = 21
          Associate = Edit1
          Max = 32767
          TabOrder = 10
        end
        object StaticText10: TStaticText
          Left = 227
          Top = 144
          Width = 138
          Height = 17
          Caption = 'alquileres (0 para no permitir)'
          TabOrder = 11
        end
        object AutoRunChk: TCheckBox
          Tag = 33
          Left = 8
          Top = 182
          Width = 297
          Height = 17
          Hint = 
            'Si marca esta casilla cada vez que encienda la computadora el pr' +
            'ograma se ejecuta autom'#225'ticamente,'#13' si no tendr'#225' que ejecutarlo ' +
            'haciendo click en el icono del programa.'
          Caption = '&Ejecutar el programa autom'#225'ticamente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 12
        end
        object DesCopiaChk: TCheckBox
          Tag = 34
          Left = 8
          Top = 206
          Width = 289
          Height = 17
          Hint = 
            'Desactiva la copia autom'#225'tica de la base de datos (No se recomie' +
            'nda marcar esta opci'#243'n)'
          Caption = '&Desactivar copia autom'#225'tica'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 13
        end
        object MorososChk: TCheckBox
          Tag = 34
          Left = 8
          Top = 230
          Width = 289
          Height = 17
          Caption = '&Permitir que clientes moroso alquilen pel'#237'culas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 14
        end
        object ResaltarClientesMorososChk: TCheckBox
          Left = 8
          Top = 256
          Width = 265
          Height = 17
          Hint = 'Marca de color rojo los clientes morosos'
          Caption = 'Resaltar clientes morosos'
          TabOrder = 15
        end
        object AskChangesChk: TCheckBox
          Left = 8
          Top = 280
          Width = 297
          Height = 17
          Hint = 
            'Si esta casilla est'#225' marcada cada vez que haga cambios en los da' +
            'tos de la base de datos se le preguntar'#225' si desea guardar los ca' +
            'mbios o no, de lo contrario siempre se guardaran los cambios sin' +
            ' preguntar'
          Caption = 'Siempre preguntar si se desean &guardar los cambios'
          TabOrder = 16
        end
        object ClassicCobroChk: TCheckBox
          Left = 8
          Top = 304
          Width = 297
          Height = 17
          Hint = 
            'Esconde las opciones avanzadas de la ventana de cobro para que s' +
            'ea similar a las versiones anteriores'
          Caption = 'Usar Ventana de cobro cl'#225'sica'
          TabOrder = 17
        end
        object UseThemeManagerChk: TCheckBox
          Left = 8
          Top = 328
          Width = 289
          Height = 17
          Hint = 
            'Marque esta casilla solo si usted usa Windows XP con temas. Esto' +
            ' har'#225' que los controles se vean de acuerdo al tema que usted tie' +
            'ne instalado'
          Caption = '&Usar manejador de temas para Windows XP'
          TabOrder = 18
        end
      end
      object PrintTabSheet: TTabSheet
        Caption = 'Impresi'#243'n'
        ImageIndex = 5
        TabVisible = False
        object NewGroupBox4: TNewGroupBox
          Left = 8
          Top = 128
          Width = 353
          Height = 113
          Caption = '&M'#233'todo secundario:'
          TabOrder = 1
          object Label10: TLabel
            Left = 8
            Top = 24
            Width = 337
            Height = 41
            AutoSize = False
            Caption = 
              'El m'#233'todo de impresi'#243'n secundario es el que se usar'#225' cuando pres' +
              'ione el bot'#243'n de imprimir mientras mantenga presionada la tecla ' +
              'Shift (May'#250'sculas).'
            Transparent = True
            WordWrap = True
          end
          object Impresion2Combo: TComboBox
            Left = 8
            Top = 76
            Width = 337
            Height = 21
            Style = csDropDownList
            ItemHeight = 0
            TabOrder = 0
          end
        end
        object NewGroupBox5: TNewGroupBox
          Left = 8
          Top = 16
          Width = 353
          Height = 97
          Caption = 'M&'#233'todo primario'
          TabOrder = 0
          object Label8: TLabel
            Left = 8
            Top = 24
            Width = 337
            Height = 25
            AutoSize = False
            Caption = 
              'El m'#233'todo de impresi'#243'n primario es el que se usar'#225' cuando presio' +
              'ne el bot'#243'n de imprimir.'
            Transparent = True
            WordWrap = True
          end
          object Impresion1Combo: TComboBox
            Left = 8
            Top = 60
            Width = 337
            Height = 21
            Style = csDropDownList
            ItemHeight = 0
            TabOrder = 0
          end
        end
      end
      object MoroTabSheet: TTabSheet
        Caption = 'Devoluciones y multas'
        ImageIndex = 1
        TabVisible = False
        object NewGroupBox1: TNewGroupBox
          Left = 7
          Top = 96
          Width = 346
          Height = 113
          Caption = 'Castigo de morosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object Label7: TLabel
            Left = 9
            Top = 24
            Width = 329
            Height = 41
            AutoSize = False
            Caption = 
              'Haga clic en el bot'#243'n de abajo para establecer las multas que se' +
              ' cobrar'#225'n por d'#237'a de retraso en la devoluci'#243'n de pel'#237'culas de ac' +
              'uerdo al formato de estas.'
            Transparent = True
            WordWrap = True
          end
          object Button3: TButton
            Left = 88
            Top = 78
            Width = 161
            Height = 25
            Caption = '&Editar multas de morosos'
            TabOrder = 0
            OnClick = Button3Click
          end
        end
        object GroupBox2: TNewGroupBox
          Left = 8
          Top = 8
          Width = 345
          Height = 81
          Caption = 'Fecha devoluci'#243'n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object Label5: TStaticText
            Left = 16
            Top = 24
            Width = 87
            Height = 17
            Caption = 'D'#237'a&s de alquiler:'
            FocusControl = DiasEdt
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object Label6: TStaticText
            Left = 168
            Top = 24
            Width = 129
            Height = 17
            Caption = 'Calcular fecha salt'#225'ndose:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object DiasEdt: TEdit
            Left = 16
            Top = 43
            Width = 73
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            Text = '0'
            OnKeyPress = CheckOnlyNumbers
          end
          object DomingoChk: TCheckBox
            Left = 192
            Top = 40
            Width = 97
            Height = 17
            Caption = 'D&omingos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object SabadoChk: TCheckBox
            Left = 192
            Top = 56
            Width = 97
            Height = 17
            Caption = 'S'#225'&bados'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object DiasUd: TUpDown
            Left = 89
            Top = 43
            Width = 15
            Height = 21
            Associate = DiasEdt
            TabOrder = 5
          end
        end
        object NewGroupBox2: TNewGroupBox
          Left = 8
          Top = 216
          Width = 345
          Height = 145
          Caption = 'Mensages de alerta'
          TabOrder = 2
          object StaticText5: TStaticText
            Left = 16
            Top = 24
            Width = 48
            Height = 17
            Caption = '&Moroso:'
            FocusControl = ClienteMorosoMsgEdt
            TabOrder = 0
          end
          object ClienteMorosoMsgEdt: TEdit
            Left = 112
            Top = 24
            Width = 217
            Height = 21
            TabOrder = 1
          end
          object StaticText6: TStaticText
            Left = 16
            Top = 56
            Width = 97
            Height = 17
            Caption = '&Altamente moroso:'
            FocusControl = ClienteAltamenteMorosoMsgEdt
            TabOrder = 2
          end
          object ClienteAltamenteMorosoMsgEdt: TEdit
            Left = 112
            Top = 56
            Width = 217
            Height = 21
            TabOrder = 3
          end
          object MorososSoundChk: TCheckBox
            Left = 112
            Top = 120
            Width = 185
            Height = 17
            Caption = 'Emitir sonido de alerta'
            TabOrder = 4
          end
          object StaticText7: TStaticText
            Left = 16
            Top = 88
            Width = 105
            Height = 17
            Caption = '&Deudas pendientes:'
            FocusControl = ClienteDeudosoMsgEdt
            TabOrder = 5
          end
          object ClienteDeudosoMsgEdt: TEdit
            Left = 112
            Top = 88
            Width = 217
            Height = 21
            TabOrder = 6
          end
        end
      end
      object TicketeTabSheet: TTabSheet
        Caption = 'Tiquete de caja'
        ImageIndex = 2
        TabVisible = False
        object Label4: TStaticText
          Left = 8
          Top = 48
          Width = 112
          Height = 17
          Caption = '&Ancho en caracteres:'
          FocusControl = AnchoEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object Label3: TStaticText
          Left = 8
          Top = 103
          Width = 104
          Height = 17
          Caption = 'I&mpresora de salida:'
          FocusControl = PrintList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
        end
        object AnchoEdt: TEdit
          Tag = 32
          Left = 8
          Top = 66
          Width = 81
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          Text = '0'
          OnKeyPress = CheckOnlyNumbers
        end
        object Button1: TButton
          Left = 128
          Top = 62
          Width = 97
          Height = 25
          Caption = '&Fuente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = Button1Click
        end
        object PrintList: TComboBox
          Left = 8
          Top = 121
          Width = 225
          Height = 21
          Style = csDropDownList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 0
          ParentFont = False
          TabOrder = 4
        end
        object rgPrint: TRadioGroup
          Left = 8
          Top = 152
          Width = 225
          Height = 89
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Items.Strings = (
            'Siempre imp&rimir.'
            'Nunca imprimir.'
            'Preguntar si se imprime o no.')
          ParentFont = False
          TabOrder = 5
        end
        object AnchoUd: TUpDown
          Left = 89
          Top = 66
          Width = 15
          Height = 21
          Associate = AnchoEdt
          TabOrder = 6
        end
        object StaticText1: TStaticText
          Left = 8
          Top = 8
          Width = 353
          Height = 41
          AutoSize = False
          Caption = 
            'Para que los cambios tengan efecto debe cerrar y volver a abrir ' +
            'HM VClub'
          TabOrder = 7
        end
        object GroupBox1: TGroupBox
          Left = 8
          Top = 253
          Width = 345
          Height = 108
          Hint = 
            'Las l'#237'neas que ingrese aqu'#237' se imprimen debajo del encabezado pr' +
            'incipal. Los caracteres  "%d" son reemplazados por el n'#250'mero de ' +
            'de secuencia de la factura.'
          Caption = 'Encabezado'
          TabOrder = 8
          object FactHeaderEdit: TMemo
            Left = 8
            Top = 20
            Width = 329
            Height = 81
            ScrollBars = ssBoth
            TabOrder = 0
            WordWrap = False
          end
        end
      end
      object UpdateTabSheet: TTabSheet
        Caption = 'Actualizaci'#243'n en l'#237'nea'
        ImageIndex = 4
        TabVisible = False
        object StaticText4: TStaticText
          Left = 8
          Top = 72
          Width = 224
          Height = 17
          Caption = 'Buscar actualizaciones autom'#225'ticamente cada'
          TabOrder = 0
        end
        object AutoUpdateEdt: TEdit
          Left = 232
          Top = 72
          Width = 33
          Height = 21
          TabOrder = 1
          Text = '0'
        end
        object AutoUpdateUpDown: TUpDown
          Left = 265
          Top = 72
          Width = 15
          Height = 21
          Associate = AutoUpdateEdt
          Max = 365
          TabOrder = 2
        end
        object StaticText13: TStaticText
          Left = 282
          Top = 72
          Width = 28
          Height = 17
          Caption = 'd'#237'as.'
          TabOrder = 3
        end
        object StaticText14: TStaticText
          Left = 8
          Top = 104
          Width = 237
          Height = 17
          Caption = 'Seleccione 0 para nunca buscar actualizaciones.'
          TabOrder = 4
        end
        object StaticText15: TStaticText
          Left = 8
          Top = 8
          Width = 353
          Height = 41
          AutoSize = False
          Caption = 
            'Si est'#225' conectado a Internet HM VClub puede buscar actualizacion' +
            'es autom'#225'ticamente cada cierto tiempo. Esto le permitir'#225' mantene' +
            'r el programa actualizado con los '#250'ltimos arreglos y mejoras.'
          TabOrder = 5
        end
        object Button2: TButton
          Left = 104
          Top = 160
          Width = 161
          Height = 25
          Caption = 'Buscar actualizaciones ahora'
          TabOrder = 6
          OnClick = Button2Click
        end
      end
      object DataBaseTabSheet: TTabSheet
        Caption = 'Base de Datos'
        ImageIndex = 3
        TabVisible = False
        object AutoBackupCount: TUpDown
          Left = 177
          Top = 280
          Width = 15
          Height = 21
          Associate = AutoBackupEdt
          Min = 1
          Position = 1
          TabOrder = 0
        end
        object AutoBackupEdt: TEdit
          Left = 136
          Top = 280
          Width = 41
          Height = 21
          TabOrder = 1
          Text = '1'
        end
        object StaticText2: TStaticText
          Left = 8
          Top = 280
          Width = 117
          Height = 17
          Caption = 'Respaldos autom'#225'ticos:'
          FocusControl = AutoBackupEdt
          TabOrder = 2
        end
        object GroupBox3: TGroupBox
          Left = 8
          Top = 8
          Width = 345
          Height = 249
          Caption = 'Configuraci'#243'n de la base de datos'
          TabOrder = 3
          object Label11: TLabel
            Left = 24
            Top = 32
            Width = 109
            Height = 13
            Caption = '&Tipo de base de datos:'
            FocusControl = DataBaseTipeComboBox
          end
          object DataBaseTipeComboBox: TComboBox
            Left = 152
            Top = 32
            Width = 121
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            ItemIndex = 0
            TabOrder = 0
            Text = 'MySQL Embedido'
            OnChange = DataBaseTipeComboBoxChange
            Items.Strings = (
              'MySQL Embedido'
              'MySQL Remodo')
          end
          object Notebook: TNotebook
            Left = 16
            Top = 32
            Width = 313
            Height = 153
            PageIndex = 1
            TabOrder = 1
            object TPage
              Left = 0
              Top = 0
              Caption = 'SQLite'
            end
            object TPage
              Left = 0
              Top = 0
              Caption = 'MySQL'
              object Label13: TLabel
                Left = 8
                Top = 16
                Width = 25
                Height = 13
                Caption = '&Host:'
                FocusControl = HostNameEdit
              end
              object Label14: TLabel
                Left = 8
                Top = 48
                Width = 39
                Height = 13
                Caption = '&Usuario:'
                FocusControl = UsuarioEdit
              end
              object Label15: TLabel
                Left = 8
                Top = 80
                Width = 30
                Height = 13
                Caption = '&Clave:'
                FocusControl = PassEdit
              end
              object Label16: TLabel
                Left = 8
                Top = 112
                Width = 73
                Height = 13
                Caption = '&Base de Datos:'
                FocusControl = DBNameEdit
              end
              object HostNameEdit: TEdit
                Left = 104
                Top = 16
                Width = 193
                Height = 21
                TabOrder = 0
              end
              object UsuarioEdit: TEdit
                Left = 104
                Top = 48
                Width = 193
                Height = 21
                TabOrder = 1
              end
              object PassEdit: TEdit
                Left = 104
                Top = 80
                Width = 193
                Height = 21
                TabOrder = 2
              end
              object DBNameEdit: TEdit
                Left = 104
                Top = 112
                Width = 193
                Height = 21
                TabOrder = 3
              end
            end
          end
        end
      end
    end
  end
  object AbrirDlg: TOpenPictureDialog
    Left = 464
  end
  object FontDlg: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Device = fdPrinter
    Left = 496
  end
end
