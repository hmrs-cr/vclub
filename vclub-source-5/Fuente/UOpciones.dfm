object OpcionesFrm: TOpcionesFrm
  Left = 372
  Top = 140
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
        object Label1: TLabel
          Left = 8
          Top = 8
          Width = 99
          Height = 13
          Caption = '&T'#237'tulo de la ventana:'
          FocusControl = TituloEdt
        end
        object Label2: TLabel
          Left = 8
          Top = 55
          Width = 145
          Height = 13
          Caption = '&Im'#225'gen para la Splash Screen:'
          FocusControl = SplashImgEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object StaticText8: TLabel
          Left = 8
          Top = 112
          Width = 260
          Height = 13
          Caption = 'Cantidad de dias en los que se puede anular alquileres:'
        end
        object StaticText9: TLabel
          Left = 8
          Top = 144
          Width = 178
          Height = 13
          Caption = 'Avisar de alquileres de cortes'#237'a cada '
        end
        object StaticText10: TLabel
          Left = 227
          Top = 144
          Width = 134
          Height = 13
          Caption = 'alquileres (0 para no permitir)'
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
          TabOrder = 0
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
          TabOrder = 1
        end
        object ExaminarBtn: TButton
          Left = 326
          Top = 74
          Width = 21
          Height = 21
          Hint = 'Examinar ...'
          Caption = '...'
          TabOrder = 2
          OnClick = ExaminarBtnClick
        end
        object AADCEdit: TEdit
          Left = 272
          Top = 112
          Width = 49
          Height = 21
          TabOrder = 3
          Text = '0'
        end
        object AADCount: TUpDown
          Left = 321
          Top = 112
          Width = 15
          Height = 21
          Associate = AADCEdit
          Max = 32767
          TabOrder = 4
        end
        object Edit1: TEdit
          Left = 184
          Top = 144
          Width = 25
          Height = 21
          TabOrder = 7
          Text = '0'
        end
        object CortesiaCount: TUpDown
          Left = 209
          Top = 144
          Width = 15
          Height = 21
          Associate = Edit1
          Max = 32767
          TabOrder = 9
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
          TabOrder = 5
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
          TabOrder = 6
        end
        object ResaltarClientesMorososChk: TCheckBox
          Left = 8
          Top = 256
          Width = 265
          Height = 17
          Hint = 'Marca de color rojo los clientes morosos'
          Caption = 'Resaltar clientes morosos'
          TabOrder = 8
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
          TabOrder = 10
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
          TabOrder = 11
        end
      end
      object PrintTabSheet: TTabSheet
        Caption = 'Impresi'#243'n'
        ImageIndex = 5
        TabVisible = False
        object NewGroupBox4: TGroupBox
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
            ItemHeight = 13
            TabOrder = 0
          end
        end
        object NewGroupBox5: TGroupBox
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
            ItemHeight = 13
            TabOrder = 0
          end
        end
      end
      object MoroTabSheet: TTabSheet
        Caption = 'Devoluciones y multas'
        ImageIndex = 1
        TabVisible = False
        object NewGroupBox1: TGroupBox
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
        object GroupBox2: TGroupBox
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
          object Label5: TLabel
            Left = 16
            Top = 24
            Width = 77
            Height = 13
            Caption = 'D'#237'a&s de alquiler:'
            FocusControl = DiasEdt
          end
          object Label6: TLabel
            Left = 168
            Top = 24
            Width = 125
            Height = 13
            Caption = 'Calcular fecha salt'#225'ndose:'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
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
            TabOrder = 0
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
            TabOrder = 1
          end
          object DiasUd: TUpDown
            Left = 89
            Top = 43
            Width = 15
            Height = 21
            Associate = DiasEdt
            TabOrder = 2
          end
        end
        object NewGroupBox2: TGroupBox
          Left = 8
          Top = 216
          Width = 345
          Height = 145
          Caption = 'Mensages de alerta'
          TabOrder = 2
          object StaticText5: TLabel
            Left = 16
            Top = 24
            Width = 38
            Height = 13
            Caption = '&Moroso:'
            FocusControl = ClienteMorosoMsgEdt
          end
          object StaticText6: TLabel
            Left = 16
            Top = 56
            Width = 87
            Height = 13
            Caption = '&Altamente moroso:'
            FocusControl = ClienteAltamenteMorosoMsgEdt
          end
          object StaticText7: TLabel
            Left = 16
            Top = 88
            Width = 95
            Height = 13
            Caption = '&Deudas pendientes:'
            FocusControl = ClienteDeudosoMsgEdt
          end
          object ClienteMorosoMsgEdt: TEdit
            Left = 112
            Top = 24
            Width = 217
            Height = 21
            TabOrder = 0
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
            TabOrder = 1
          end
          object ClienteDeudosoMsgEdt: TEdit
            Left = 112
            Top = 88
            Width = 217
            Height = 21
            TabOrder = 2
          end
        end
      end
      object TicketeTabSheet: TTabSheet
        Caption = 'Tiquete de caja'
        ImageIndex = 2
        TabVisible = False
        object Label4: TLabel
          Left = 8
          Top = 48
          Width = 102
          Height = 13
          Caption = '&Ancho en caracteres:'
          FocusControl = AnchoEdt
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 8
          Top = 103
          Width = 94
          Height = 13
          Caption = 'I&mpresora de salida:'
          FocusControl = PrintList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object StaticText1: TLabel
          Left = 8
          Top = 8
          Width = 353
          Height = 41
          AutoSize = False
          Caption = 
            'Para que los cambios tengan efecto debe cerrar y volver a abrir ' +
            'HM VClub'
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
          TabOrder = 0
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
          TabOrder = 1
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
          ItemHeight = 13
          ParentFont = False
          TabOrder = 3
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
          TabOrder = 2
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
          TabOrder = 4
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
        object StaticText4: TLabel
          Left = 8
          Top = 72
          Width = 220
          Height = 13
          Caption = 'Buscar actualizaciones autom'#225'ticamente cada'
        end
        object StaticText13: TLabel
          Left = 282
          Top = 72
          Width = 24
          Height = 13
          Caption = 'd'#237'as.'
        end
        object StaticText14: TLabel
          Left = 8
          Top = 104
          Width = 233
          Height = 13
          Caption = 'Seleccione 0 para nunca buscar actualizaciones.'
        end
        object StaticText15: TLabel
          Left = 8
          Top = 8
          Width = 353
          Height = 41
          AutoSize = False
          Caption = 
            'Si est'#225' conectado a Internet HM VClub puede buscar actualizacion' +
            'es autom'#225'ticamente cada cierto tiempo. Esto le permitir'#225' mantene' +
            'r el programa actualizado con los '#250'ltimos arreglos y mejoras.'
        end
        object AutoUpdateEdt: TEdit
          Left = 232
          Top = 72
          Width = 33
          Height = 21
          TabOrder = 0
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
        object Button2: TButton
          Left = 104
          Top = 160
          Width = 161
          Height = 25
          Caption = 'Buscar actualizaciones ahora'
          TabOrder = 1
          OnClick = Button2Click
        end
      end
      object DataBaseTabSheet: TTabSheet
        Caption = 'Base de Datos'
        ImageIndex = 3
        TabVisible = False
        object StaticText2: TLabel
          Left = 8
          Top = 336
          Width = 113
          Height = 13
          Caption = 'Respaldos autom'#225'ticos:'
          FocusControl = AutoBackupEdt
        end
        object AutoBackupCount: TUpDown
          Left = 177
          Top = 336
          Width = 15
          Height = 21
          Associate = AutoBackupEdt
          Min = 1
          Position = 1
          TabOrder = 0
        end
        object AutoBackupEdt: TEdit
          Left = 136
          Top = 336
          Width = 41
          Height = 21
          TabOrder = 1
          Text = '1'
        end
        object GroupBox3: TGroupBox
          Left = 8
          Top = 8
          Width = 345
          Height = 321
          Caption = 'Configuraci'#243'n de la base de datos'
          TabOrder = 2
          object Label11: TLabel
            Left = 24
            Top = 24
            Width = 109
            Height = 13
            Caption = '&Tipo de base de datos:'
            FocusControl = DataBaseTipeComboBox
          end
          object DBTypeLabel: TLabel
            Left = 16
            Top = 56
            Width = 313
            Height = 57
            AutoSize = False
            Caption = '*'
            WordWrap = True
          end
          object DataBaseTipeComboBox: TComboBox
            Left = 152
            Top = 24
            Width = 153
            Height = 21
            Style = csDropDownList
            ItemHeight = 13
            TabOrder = 0
            OnChange = DataBaseTipeComboBoxChange
            Items.Strings = (
              'MySQL Local incrustado'
              'MySQL Servidor remodo')
          end
          object Notebook: TNotebook
            Left = 16
            Top = 112
            Width = 313
            Height = 201
            TabOrder = 1
            object TPage
              Left = 0
              Top = 0
              Caption = 'SQLite'
              object Label17: TLabel
                Left = 8
                Top = 8
                Width = 297
                Height = 41
                AutoSize = False
                Caption = 
                  'Par'#225'metros de MySQL incrustado No se recomienda cambiar estos pa' +
                  'rametros, su mal uso puede causar que HM VClub deje de funcionar' +
                  ' correctamente.'
                WordWrap = True
              end
              object MySQLEmbeddedArgumentsEdt: TMemo
                Left = 8
                Top = 54
                Width = 297
                Height = 145
                ScrollBars = ssBoth
                TabOrder = 0
              end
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
