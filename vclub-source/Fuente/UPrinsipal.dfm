object VC2MainForm: TVC2MainForm
  Left = 0
  Top = 0
  Width = 800
  Height = 572
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  Menu = MainMenu
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  ShowHint = True
  OnActivate = FormActivate
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = HandleShorCut
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel2: TBevel
    Left = 0
    Top = 0
    Width = 792
    Height = 5
    Align = alTop
    Shape = bsTopLine
  end
  object PagControl: TPageControl
    Left = 0
    Top = 5
    Width = 792
    Height = 502
    ActivePage = ClientesSec
    Align = alClient
    HotTrack = True
    Images = Imagenes
    Style = tsFlatButtons
    TabIndex = 0
    TabOrder = 0
    OnChange = PagControlChange
    OnChanging = PagControlChanging
    object ClientesSec: TTabSheet
      Caption = 'Cliente&s'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ImageIndex = 2
      ParentFont = False
      object Splitter1: TSplitter
        Left = 0
        Top = 306
        Width = 784
        Height = 4
        Cursor = crVSplit
        Align = alBottom
        AutoSnap = False
        MinSize = 1
        ResizeStyle = rsUpdate
      end
      object ClientesHerrBar: TToolBar
        Left = 0
        Top = 0
        Width = 784
        Height = 28
        AutoSize = True
        BorderWidth = 1
        Caption = 'ClientesHerrBar'
        Flat = True
        Images = Imagenes
        TabOrder = 0
        Wrapable = False
        object ClientesNavegador: TDBNavigator
          Left = 0
          Top = 0
          Width = 161
          Height = 22
          DataSource = Modulo.dsClientes
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost]
          Flat = True
          Hints.Strings = (
            'Ir a primer cliente (Ctrl+Inicio)'
            'Cliente anterior (Ctrl+Izquierda)'
            'Siguiente cliente (Ctrl+Derecha)'
            'Ir a  ultimo cliente (Ctrl+Fin)'
            'Nuevo cliente (Ctrl+Insert)'
            'Borrar cliente (Ctrl+Supr)'
            ''
            'Guardar cambios (Ctrl+G)')
          ConfirmDelete = False
          TabOrder = 0
          BeforeAction = TryDSGuardarCambios
          OnClick = ResetFocusCtrl
        end
        object ToolButton3: TToolButton
          Left = 161
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object ToolButton21: TToolButton
          Left = 170
          Top = 0
          Action = OpGridCommand
        end
        object ToolButton22: TToolButton
          Left = 193
          Top = 0
          Action = PrintCommand
        end
        object ToolButton24: TToolButton
          Left = 216
          Top = 0
          Action = BloqCtrlCommand
        end
        object ToolButton1: TToolButton
          Left = 239
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object ToolButton23: TToolButton
          Left = 248
          Top = 0
          Action = CambiarVistaCommand
        end
        object ToolButton10: TToolButton
          Left = 271
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object ClientesIndex: TComboBox
          Left = 280
          Top = 0
          Width = 120
          Height = 21
          Hint = 'Orden|Escoja como quiere ordenar la lista para la b'#250'squeda'
          Style = csDropDownList
          ItemHeight = 13
          Sorted = True
          TabOrder = 1
          OnChange = SetTblsIndex
        end
        object BuscarClienteEdt: TEdit
          Left = 400
          Top = 0
          Width = 120
          Height = 22
          Hint = 
            'Valor del campo|Escriba aqu'#237' el valor a buscar y presione Enter ' +
            'para localizar el cliente'
          TabOrder = 2
          OnChange = BuscarRegistro
          OnKeyDown = TryBuscarRegistro
        end
        object ToolButton20: TToolButton
          Left = 520
          Top = 0
          Width = 9
          ImageIndex = 0
          Style = tbsSeparator
        end
        object ClientesCampos: TComboBox
          Left = 529
          Top = 0
          Width = 111
          Height = 21
          Hint = 'Filtrar por campo|Seleccione el campo a filtrar'
          Style = csDropDownList
          ItemHeight = 13
          Sorted = True
          TabOrder = 3
          OnChange = FiltrarClientes
        end
        object ClientesValor: TEdit
          Left = 640
          Top = 0
          Width = 120
          Height = 22
          Hint = 'Valor del campo|Escriba aqu'#237' el valor a filtrar'
          TabOrder = 4
          OnChange = ClientesValorChange
          OnKeyDown = ClientesValorKeyDown
        end
      end
      object ClientesDetallePanel: TPanel
        Left = 0
        Top = 310
        Width = 784
        Height = 160
        Align = alBottom
        BevelInner = bvLowered
        BevelOuter = bvNone
        FullRepaint = False
        TabOrder = 1
        object PeliculasGrd: THMDBGrid
          Left = 1
          Top = 20
          Width = 782
          Height = 139
          Hint = 'La pel'#237'culas en esta lista est'#225'n en poder de este cliente'
          Align = alClient
          DataSource = Modulo.dsAlquiladasClientes
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          PopupMenu = AlquiladasPeliculasPopup
          ReadOnly = True
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          OnDrawColumnCell = PeliculasGrdDrawColumnCell
          OnDblClick = PeliculasGrdDblClick
          OnKeyDown = PeliculasGrdKeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'PeliculaId'
              Title.Caption = 'C'#243'digo'
              Width = 180
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Pelicula'
              Title.Caption = 'T'#237'tulo'
              Width = 332
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Devolucion'
              Title.Caption = 'Fecha devoluci'#243'n'
              Width = 127
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Retraso'
              Title.Caption = 'D'#237'as de retraso'
              Width = 110
              Visible = True
            end>
        end
        object Panel4: TPanel
          Left = 1
          Top = 1
          Width = 782
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          BorderWidth = 1
          TabOrder = 0
          object Bevel1: TBevel
            Left = 148
            Top = 2
            Width = 8
            Height = 15
            Shape = bsLeftLine
          end
          object MostrarVentanaBtn: TButton
            Left = 160
            Top = 1
            Width = 105
            Height = 17
            Cursor = crHandPoint
            Action = ShowWinCommmand
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object QuitarPeliculaBtn: TButton
            Left = 377
            Top = 1
            Width = 95
            Height = 17
            Cursor = crHandPoint
            Action = QuitarPeliculaCommand
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object CobrarBtn: TButton
            Left = 584
            Top = 1
            Width = 53
            Height = 17
            Cursor = crHandPoint
            Action = CobrarCommand
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
          end
          object YaVistasBtn: TButton
            Left = 645
            Top = 1
            Width = 100
            Height = 17
            Cursor = crHandPoint
            Action = YaVistasCommand
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object SpeedButton1: TButton
            Left = 273
            Top = 1
            Width = 96
            Height = 17
            Cursor = crHandPoint
            Action = AnularCmd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object Label8: TStaticText
            Left = 1
            Top = 1
            Width = 144
            Height = 17
            Align = alLeft
            AutoSize = False
            Caption = '  &Pel'#237'culas en su poder:'
            FocusControl = PeliculasGrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Button1: TButton
            Left = 477
            Top = 1
            Width = 100
            Height = 17
            Cursor = crHandPoint
            Hint = '|Muestra una las deudas pendientes del cliente'
            Caption = 'Deudas y pa&gos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            OnClick = Button1Click
          end
        end
      end
    end
    object PeliculasSec: TTabSheet
      Caption = 'Pel'#237'c&ulas'
      object Splitter2: TSplitter
        Left = 0
        Top = 306
        Width = 784
        Height = 4
        Cursor = crVSplit
        Align = alBottom
        AutoSnap = False
        MinSize = 1
        ResizeStyle = rsUpdate
      end
      object PeliculasHerrBar: TToolBar
        Left = 0
        Top = 0
        Width = 784
        Height = 28
        AutoSize = True
        BorderWidth = 1
        Caption = 'PeliculasHerrBar'
        Flat = True
        Images = Imagenes
        TabOrder = 0
        Wrapable = False
        object PeliculasNavegador: TDBNavigator
          Left = 0
          Top = 0
          Width = 161
          Height = 22
          DataSource = Modulo.dsPeliculas
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost]
          Flat = True
          Hints.Strings = (
            'Ir a la primera pel'#237'cula (Ctrl+Inicio)'
            'Pel'#237'cula anterior (Ctrl+Izquierda)'
            'Siguiente pel'#237'cula (Ctrl+Derecha) '
            'Ir a la ultima pel'#237'cula (Ctrl+Fin)'
            'Nueva pel'#237'cula (Ctrl+Insert)'
            'Borrar pel'#237'cula (Ctrl+Supr)'
            ''
            'Guardar cambios (Ctrl+G)')
          ConfirmDelete = False
          TabOrder = 0
          BeforeAction = TryDSGuardarCambios
          OnClick = ResetFocusCtrl
        end
        object ToolButton2: TToolButton
          Left = 161
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object ToolButton25: TToolButton
          Left = 170
          Top = 0
          Action = OpGridCommand
        end
        object ToolButton26: TToolButton
          Left = 193
          Top = 0
          Action = PrintCommand
        end
        object ToolButton27: TToolButton
          Left = 216
          Top = 0
          Action = BloqCtrlCommand
        end
        object ToolButton11: TToolButton
          Left = 239
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object ToolButton28: TToolButton
          Left = 248
          Top = 0
          Action = CambiarVistaCommand
        end
        object ToolButton5: TToolButton
          Left = 271
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object PeliculasIndex: TComboBox
          Left = 280
          Top = 0
          Width = 120
          Height = 21
          Hint = 'Orden|Escoja como quiere ordenar la lista'
          Style = csDropDownList
          ItemHeight = 13
          Sorted = True
          TabOrder = 1
          OnChange = SetTblsIndex
        end
        object BuscarPeliculaEdt: TEdit
          Left = 400
          Top = 0
          Width = 120
          Height = 22
          Hint = 
            'Valor del campo|Escriba aqu'#237' el valor a buscar y presione Enter ' +
            'para localizar la pel'#237'cula'
          TabOrder = 2
          OnChange = BuscarRegistro
          OnKeyDown = TryBuscarRegistro
        end
        object ToolButton4: TToolButton
          Left = 520
          Top = 0
          Width = 9
          Style = tbsSeparator
        end
        object PeliculasCampos: TComboBox
          Left = 529
          Top = 0
          Width = 111
          Height = 21
          Hint = 'Filtrar por campo|Seleccione el campo a filtrar'
          Style = csDropDownList
          ItemHeight = 13
          Sorted = True
          TabOrder = 3
          OnChange = FiltrarPeliculas
        end
        object PeliculasValor: TEdit
          Left = 640
          Top = 0
          Width = 120
          Height = 22
          Hint = 'Valor del campo|Escriba aqu'#237' el valor a filtrar'
          TabOrder = 4
          OnChange = PeliculasValorChange
          OnKeyDown = PeliculasValorKeyDown
        end
      end
      object PeliculasDetallePanel: TPanel
        Left = 0
        Top = 310
        Width = 784
        Height = 160
        Align = alBottom
        BevelOuter = bvLowered
        FullRepaint = False
        TabOrder = 1
        object ClientesGrd: THMDBGrid
          Left = 1
          Top = 20
          Width = 782
          Height = 139
          Hint = 'Los clientes nombrados en esta lista tiene copias esta pel'#237'cula'
          Align = alClient
          DataSource = Modulo.dsAlquiladasPeliculas
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          PopupMenu = AlquiladasClientesPopup
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          OnDblClick = ClientesGrdDblClick
          OnKeyDown = ClientesGrdKeyDown
          Columns = <
            item
              Expanded = False
              FieldName = 'ClienteId'
              Title.Caption = 'Carnet'
              Width = 193
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Cliente'
              Title.Caption = 'Nombre'
              Width = 378
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Devolucion'
              Title.Caption = 'Fecha devoluci'#243'n'
              Width = 153
              Visible = True
            end>
        end
        object Panel2: TPanel
          Left = 1
          Top = 1
          Width = 782
          Height = 19
          Align = alTop
          BevelOuter = bvNone
          BorderWidth = 1
          TabOrder = 1
          object Bevel3: TBevel
            Left = 228
            Top = 2
            Width = 8
            Height = 15
            Shape = bsLeftLine
          end
          object Button4: TButton
            Left = 245
            Top = 1
            Width = 212
            Height = 17
            Cursor = crHandPoint
            Action = YaVistasCommand
            Caption = 'Clientes &que han visto esta pel'#237'cula'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clActiveCaption
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object Label13: TStaticText
            Left = 1
            Top = 1
            Width = 231
            Height = 17
            Caption = '  C&lientes con copias de esta pel'#237'cula:'
            FocusControl = ClientesGrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
        end
      end
    end
    object InformacionSec: TTabSheet
      Caption = 'Infor&maci'#243'n'
      ImageIndex = 15
      object InfoPagCtrl: TPageControl
        Left = 0
        Top = 0
        Width = 784
        Height = 470
        ActivePage = MorososSec
        Align = alClient
        HotTrack = True
        TabIndex = 0
        TabOrder = 0
        OnChange = InfoPagCtrlChange
        OnChanging = InfoPagCtrlChanging
        object MorososSec: TTabSheet
          Caption = 'M&orosos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ImageIndex = -1
          ParentFont = False
          object MorososGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 414
            Hint = 
              'Morosos|Los clientes en esta lista no han devuelto una o varias ' +
              'pel'#237'culas a tiempo'
            Align = alClient
            DataSource = Modulo.dsMorosos
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            PopupMenu = MorososPopup
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            OnDblClick = MorososGrdDblClick
            OnKeyDown = MorososGrdKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'ClienteId'
                Title.Alignment = taCenter
                Title.Caption = 'Carnet'
                Width = 132
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Cliente'
                Title.Alignment = taCenter
                Title.Caption = 'Nombre'
                Width = 443
                Visible = True
              end>
          end
          object MorososHerBar: TToolBar
            Left = 0
            Top = 0
            Width = 776
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Flat = True
            Images = Imagenes
            TabOrder = 0
            Wrapable = False
            object ToolButton40: TToolButton
              Left = 0
              Top = 0
              Action = OpGridCommand
            end
            object ToolButton29: TToolButton
              Left = 23
              Top = 0
              Action = PrintCommand
            end
            object ToolButton38: TToolButton
              Left = 46
              Top = 0
              Width = 8
              Caption = 'ToolButton38'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object ToolButton36: TToolButton
              Left = 54
              Top = 0
              Hint = 'Actualizar morosos|Actualiza la lista de morosos'
              Action = ActualizarInfoDataSetCmd
            end
            object ToolButton39: TToolButton
              Left = 77
              Top = 0
              Width = 8
              Caption = 'ToolButton39'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object StaticText1: TStaticText
              Left = 85
              Top = 0
              Width = 73
              Height = 22
              Caption = 'Buscar carnet:'
              TabOrder = 0
            end
            object BuscarMorosoEdt: TEdit
              Left = 158
              Top = 0
              Width = 157
              Height = 22
              TabOrder = 1
              OnChange = BuscarMorosoEdtChange
            end
          end
        end
        object DeudasSec: TTabSheet
          Caption = 'Clientes con deudas'
          ImageIndex = 4
          object ToolBar1: TToolBar
            Left = 0
            Top = 0
            Width = 776
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Flat = True
            Images = Imagenes
            TabOrder = 0
            Wrapable = False
            object ToolButton43: TToolButton
              Left = 0
              Top = 0
              Action = OpGridCommand
            end
            object ToolButton44: TToolButton
              Left = 23
              Top = 0
              Action = PrintCommand
            end
            object ToolButton45: TToolButton
              Left = 46
              Top = 0
              Width = 8
              Caption = 'ToolButton38'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object ToolButton46: TToolButton
              Left = 54
              Top = 0
              Action = ActualizarInfoDataSetCmd
            end
            object ToolButton47: TToolButton
              Left = 77
              Top = 0
              Width = 8
              Caption = 'ToolButton39'
              ImageIndex = 0
              Style = tbsSeparator
            end
            object StaticText2: TStaticText
              Left = 85
              Top = 0
              Width = 73
              Height = 17
              Caption = 'Buscar carnet:'
              TabOrder = 0
            end
            object BuscarDeudososEdt: TEdit
              Left = 158
              Top = 0
              Width = 157
              Height = 22
              TabOrder = 1
              OnChange = BuscarDeudososEdtChange
            end
          end
          object DeudososGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 394
            Hint = 'Deudosos|Los clientes en esta lista deben dinero'
            Align = alClient
            DataSource = Modulo.dsDeudosos
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            PopupMenu = DeudososPopup
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            OnDblClick = DeudososGrdDblClick
            OnKeyDown = DeudososGrdKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'ClienteId'
                Title.Alignment = taCenter
                Title.Caption = 'Carnet'
                Width = 132
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'ClienteNombre'
                Title.Alignment = taCenter
                Title.Caption = 'Nombre'
                Width = 443
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Total'
                Visible = True
              end>
          end
          object Panel3: TPanel
            Left = 0
            Top = 422
            Width = 776
            Height = 20
            Align = alBottom
            BevelOuter = bvNone
            BorderWidth = 3
            TabOrder = 2
            object DeudasLbl: TStaticText
              Left = 3
              Top = 3
              Width = 4
              Height = 4
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
            end
          end
        end
        object AlquiladasSec: TTabSheet
          Caption = '&Alquiladas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ImageIndex = -1
          ParentFont = False
          object AlquiladasHerBar: TToolBar
            Left = 0
            Top = 0
            Width = 776
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Flat = True
            Images = Imagenes
            TabOrder = 0
            Wrapable = False
            object ToolButton41: TToolButton
              Left = 0
              Top = 0
              Action = OpGridCommand
            end
            object ToolButton30: TToolButton
              Left = 23
              Top = 0
              Action = PrintCommand
            end
            object ToolButton9: TToolButton
              Left = 46
              Top = 0
              Width = 9
              Style = tbsSeparator
            end
            object FiltrarAlquiChk: TCheckBox
              Left = 55
              Top = 0
              Width = 98
              Height = 22
              Caption = '&Filtrar por fecha:'
              Checked = True
              State = cbChecked
              TabOrder = 2
              OnClick = FiltrarAlquiChkClick
            end
            object AlquiladasFecha1: TDateTimePicker
              Left = 153
              Top = 0
              Width = 100
              Height = 22
              Hint = 
                'Seleccione la fecha|Seleccione la fecha para las pel'#237'culas que d' +
                'esea ver'
              CalAlignment = dtaLeft
              Date = 37402.458525463
              Time = 37402.458525463
              DateFormat = dfShort
              DateMode = dmComboBox
              Kind = dtkDate
              ParseInput = False
              TabOrder = 0
              OnChange = AlquiladasFecha1Change
            end
            object Label4: TStaticText
              Left = 253
              Top = 0
              Width = 16
              Height = 17
              Caption = ' a '
              TabOrder = 3
            end
            object AlquiladasFecha2: TDateTimePicker
              Left = 269
              Top = 0
              Width = 100
              Height = 22
              Hint = 
                'Seleccione la fecha|Seleccione la fecha para las pel'#237'culas que d' +
                'esea ver'
              CalAlignment = dtaLeft
              Date = 37402.458525463
              Time = 37402.458525463
              DateFormat = dfShort
              DateMode = dmComboBox
              Kind = dtkDate
              ParseInput = False
              TabOrder = 1
              OnChange = AlquiladasFecha1Change
            end
            object ToolButton32: TToolButton
              Left = 369
              Top = 0
              Width = 8
              Caption = 'ToolButton32'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object ToolButton6: TToolButton
              Left = 377
              Top = 0
              Hint = 'Mostrar solo una fecha'
              Caption = 'ToolButton6'
              ImageIndex = 3
              OnClick = ToolButton6Click
            end
            object ToolButton35: TToolButton
              Left = 400
              Top = 0
              Width = 8
              Caption = 'ToolButton35'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object AlqFiltByCodChk: TCheckBox
              Left = 408
              Top = 0
              Width = 105
              Height = 22
              Caption = 'Filtrar por c'#243'digo:'
              TabOrder = 4
              OnClick = AlqFiltByCodChkClick
            end
            object AlqFiltByCodEdt: TEdit
              Left = 513
              Top = 0
              Width = 124
              Height = 22
              TabOrder = 5
              OnKeyDown = AlqFiltByCodEdtKeyDown
            end
          end
          object AlquiladasGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 414
            Align = alClient
            DataSource = Modulo.dsAlquiladas
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            PopupMenu = AlquiladasPopup
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            OnDblClick = AlquiladasGrdDblClick
            OnKeyDown = AlquiladasGrdKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'PeliculaId'
                Title.Caption = 'C'#243'digo pel'#237'cula'
                Width = 122
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Pelicula'
                Title.Caption = 'T'#237'tulo'
                Width = 269
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Cliente'
                Width = 274
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Devolucion'
                Title.Caption = 'Devoluci'#243'n'
                Width = 80
                Visible = True
              end>
          end
        end
        object IngresosSec: TTabSheet
          Caption = 'I&ngresos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ImageIndex = -1
          ParentFont = False
          object IngresosHerBar: TToolBar
            Left = 0
            Top = 0
            Width = 776
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Flat = True
            Images = Imagenes
            TabOrder = 0
            Wrapable = False
            object ToolButton42: TToolButton
              Left = 0
              Top = 0
              Action = OpGridCommand
            end
            object ToolButton31: TToolButton
              Left = 23
              Top = 0
              Action = PrintCommand
            end
            object ToolButton8: TToolButton
              Left = 46
              Top = 0
              Action = BorrarIngresosCmd
            end
            object ToolButton7: TToolButton
              Left = 69
              Top = 0
              Width = 9
              Style = tbsSeparator
            end
            object ContaFiltByDateChk: TCheckBox
              Left = 78
              Top = 0
              Width = 99
              Height = 22
              Caption = 'Filtrar por fecha: '
              Checked = True
              State = cbChecked
              TabOrder = 5
              OnClick = ContaFiltByDateChkClick
            end
            object ContaFecha1: TDateTimePicker
              Left = 177
              Top = 0
              Width = 105
              Height = 22
              Hint = 'Seleccione el d'#237'a del cual desea ver los ingresos'
              CalAlignment = dtaLeft
              Date = 37405.7465924769
              Time = 37405.7465924769
              DateFormat = dfShort
              DateMode = dmComboBox
              Kind = dtkDate
              ParseInput = False
              TabOrder = 0
              OnChange = ContaFecha1Change
            end
            object Label3: TStaticText
              Left = 282
              Top = 0
              Width = 16
              Height = 17
              Caption = ' a '
              TabOrder = 2
            end
            object ContaFecha2: TDateTimePicker
              Left = 298
              Top = 0
              Width = 106
              Height = 22
              Hint = 'Seleccione el d'#237'a del cual desea ver los ingresos'
              CalAlignment = dtaLeft
              Date = 37405.7465924769
              Time = 37405.7465924769
              DateFormat = dfShort
              DateMode = dmComboBox
              Kind = dtkDate
              ParseInput = False
              TabOrder = 1
              OnChange = ContaFecha1Change
            end
            object ToolButton33: TToolButton
              Left = 404
              Top = 0
              Width = 8
              Caption = 'ToolButton33'
              ImageIndex = 1
              Style = tbsSeparator
            end
            object ToolButton34: TToolButton
              Left = 412
              Top = 0
              Hint = 'Mostrar solo una fecha'
              Caption = 'ToolButton34'
              ImageIndex = 3
              OnClick = ToolButton34Click
            end
            object ToolButton37: TToolButton
              Left = 435
              Top = 0
              Width = 8
              Caption = 'ToolButton37'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object ContaFiltByClientChk: TCheckBox
              Left = 443
              Top = 0
              Width = 158
              Height = 22
              Caption = 'Filtrar por carned de cliente: '
              TabOrder = 4
              OnClick = ContaFiltByClientChkClick
            end
            object CarnedClienteEdt: TEdit
              Left = 601
              Top = 0
              Width = 124
              Height = 22
              TabOrder = 3
              OnKeyDown = CarnedClienteEdtKeyDown
            end
          end
          object IngresosGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 386
            Align = alClient
            DataSource = Modulo.dsConta
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            PopupMenu = IngresosPopup
            ReadOnly = True
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            OnDblClick = IngresosGrdDblClick
            OnKeyDown = IngresosGrdKeyDown
            Columns = <
              item
                Expanded = False
                FieldName = 'Consepto'
                Width = 209
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CarnedCliente'
                Width = 59
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Cliente'
                Width = 255
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Fecha'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Hora'
                Width = 84
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Ingreso'
                Title.Caption = 'Monto'
                Width = 75
                Visible = True
              end>
          end
          object Panel1: TPanel
            Left = 0
            Top = 414
            Width = 776
            Height = 28
            Align = alBottom
            BevelOuter = bvNone
            BorderWidth = 3
            TabOrder = 2
            object IngresosLbl: TStaticText
              Left = 3
              Top = 3
              Width = 4
              Height = 4
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
            end
          end
        end
        object ConsultaSec: TTabSheet
          Caption = 'Consulta avanzada'
          ImageIndex = 3
          object Splitter3: TSplitter
            Left = 0
            Top = 28
            Width = 776
            Height = 3
            Cursor = crVSplit
            Align = alTop
            AutoSnap = False
            ResizeStyle = rsUpdate
          end
          object SQLLbl: TStaticText
            Left = 0
            Top = 31
            Width = 776
            Height = 411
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
            Width = 776
            Height = 28
            AutoSize = True
            BorderWidth = 1
            Flat = True
            Images = Imagenes
            TabOrder = 0
            Wrapable = False
            object ToolButton15: TToolButton
              Left = 0
              Top = 0
              Hint = 'Nueva consulta'
              ImageIndex = 12
              OnClick = nuevaConsulta
            end
            object ToolButton17: TToolButton
              Left = 23
              Top = 0
              Hint = 'Abrir consulta'
              DropdownMenu = MRUPopup
              ImageIndex = 11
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
            object ToolButton12: TToolButton
              Left = 90
              Top = 0
              Action = OpGridCommand
            end
            object ToolButton13: TToolButton
              Left = 113
              Top = 0
              Action = PrintCommand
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
            Width = 776
            Height = 411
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
        end
      end
    end
  end
  object EstadoBar: TStatusBar
    Left = 0
    Top = 507
    Width = 792
    Height = 19
    Hint = 
      'Barra de estado|Muestra una breve descripci'#243'n del control sobre ' +
      'el que se encuentra el puntero del rat'#243'n.'
    Panels = <
      item
        Width = 200
      end
      item
        Width = 150
      end
      item
        Width = 100
      end>
    SimplePanel = False
    OnResize = EstadoBarResize
  end
  object Imagenes: TImageList
    Left = 643
    Top = 161
  end
  object qryConsulta: TQuery
    BeforeOpen = qryConsultaBeforeOpen
    AfterOpen = qryConsultaAfterOpen
    DatabaseName = 'VClubDB'
    Left = 678
    Top = 253
  end
  object dsConsulta: TDataSource
    DataSet = qryConsulta
    Left = 673
    Top = 161
  end
  object GuardarSqlDlg: TSaveDialog
    DefaultExt = 'vcq'
    Filter = 'Archivos VClub de consulta (*.vcq)|*.vcq'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Guardar consulta'
    Left = 674
    Top = 191
  end
  object AbrirDlg: TOpenDialog
    Filter = 'Archivos VClub de consulta|*.vcq'
    Title = 'Abrir consulta'
    Left = 644
    Top = 190
  end
  object ActionList1: TActionList
    Images = Imagenes
    Left = 645
    Top = 222
    object OpGridCommand: TAction
      Caption = 'Opciones de rejilla'
      Hint = 
        'Opciones de celdas|Cambia la apariencia de los datos en la rejil' +
        'la de celdas'
      ImageIndex = 7
      ShortCut = 116
      OnExecute = OpGridCommandExecute
      OnUpdate = OpGridCommandUpdate
    end
    object PrintCommand: TAction
      Caption = 'Imprimir'
      Hint = 
        'Imprimir|Imprime la lista usando el m'#233'todo seleccionado (ver opc' +
        'iones)'
      ImageIndex = 1
      ShortCut = 117
      OnExecute = PrintCommandExecute
      OnUpdate = PrintCommandUpdate
    end
    object BloqCtrlCommand: TAction
      Caption = 'Bloquear controles'
      Hint = 
        'Bloquear / desbloquear controles|Evita modificaciones accidental' +
        'es de los datos (hundido no se permiten modificaciones, normal l' +
        'os datos se modifican)'
      ImageIndex = 9
      ShortCut = 118
      OnExecute = BloqCtrlCommandExecute
      OnUpdate = BloqCtrlCommandUpdate
    end
    object CambiarVistaCommand: TAction
      Caption = 'CambiarVistaCommand'
      ImageIndex = 14
      ShortCut = 119
      OnExecute = CambiarVistaCommandExecute
      OnHint = CambiarVistaCommandHint
    end
    object ShowWinCommmand: TAction
      Caption = 'Nuev&o alquiler'
      Hint = 
        'Mostrar ventana|Muestra la ventana para agregar pel'#237'culas a la l' +
        'ista del cliente actual'
      ShortCut = 120
      OnExecute = ShowWinCommmandExecute
    end
    object QuitarPeliculaCommand: TAction
      Caption = '&Quitar pel'#237'cula'
      Hint = 
        'Quitar pel'#237'cula|Quita de la lista del cliente la pel'#237'cula se'#241'ala' +
        'da (El cliente devuelve la pel'#237'cula)'
      ShortCut = 121
      OnExecute = QuitarPeliculaCommandExecute
      OnUpdate = UpdPeliCommand
    end
    object CobrarCommand: TAction
      Caption = 'Co&brar'
      Hint = 
        'Cobrar|Muestra la ventana para cobrar el alquiler de las pel'#237'cul' +
        'as del cliente actual'
      ShortCut = 122
      OnExecute = CobrarCommandExecute
      OnUpdate = UpdPeliCommand
    end
    object VerClientesCmd: TAction
      Tag = 1
      Caption = 'Clientes'
      Hint = 'Muestra la secci'#243'n de clientes'
      ImageIndex = 2
      ShortCut = 113
      OnExecute = CambiarPagina
      OnUpdate = UpdateSecCmd
    end
    object VerPeliculasCmd: TAction
      Caption = 'Pel'#237'culas'
      Hint = 'Muestra la secci'#243'n de pel'#237'culas'
      ImageIndex = 0
      ShortCut = 114
      OnExecute = CambiarPagina
      OnUpdate = UpdateSecCmd
    end
    object VerInfoCmd: TAction
      Caption = 'Informaci'#243'n'
      Hint = 'Muestra la secci'#243'n de informaci'#243'n'
      ImageIndex = 15
      ShortCut = 115
      OnExecute = CambiarPagina
      OnUpdate = UpdateSecCmd
    end
    object VerBarraHerramientasCmd: TAction
      Caption = 'Barra de herramientas'
      Hint = 'Muestra u oculta la barra de herramientas'
      OnExecute = VerBarraHerramientasCmdExecute
      OnUpdate = VerBarraHerramientasCmdUpdate
    end
    object VerBotonesSeccionesCmd: TAction
      Caption = 'Visibles'
      Hint = 
        'Muestra u oculta los botones de la parte superior para cambiar d' +
        'e una secci'#243'n a otra'
      OnExecute = VerBotonesSeccionesCmdExecute
      OnUpdate = VerBotonesSeccionesCmdUpdate
    end
    object VerBarraEstadoCmd: TAction
      Caption = 'Visible'
      Hint = 'Muestra u oculta la barra de estado'
      OnExecute = EstadoCmdExec
      OnUpdate = UpdateEstadoCmd
    end
    object VerDescripcionCmd: TAction
      Caption = 'Mostrar descripci'#243'n de objetos'
      Hint = 'Indica si se muestra o no la descripci'#243'n de los controles'
      OnExecute = EstadoCmdExec
      OnUpdate = UpdateEstadoCmd
    end
    object VerHinstsCmd: TAction
      Caption = 'Ayuda flotante (Tool Tips)'
      Hint = 
        'Indica si se muestran mensajes de ayuda al colocar el cursor del' +
        ' rat'#243'n sobre alg'#250'n control'
      OnExecute = VerHinstsCmdExecute
      OnUpdate = VerHinstsCmdUpdate
    end
    object VerOpcionesCmd: TAction
      Caption = 'Opciones ...'
      Hint = 'Muestra la ventana para modificar las opciones del programa'
      ImageIndex = 5
      ShortCut = 16463
      OnExecute = VerOpcionesCmdExecute
    end
    object ActualizarCmd: TAction
      Caption = 'Actualizar datos'
      Hint = 'Reabre la base de datos para refrescar el contenido'
      ShortCut = 16500
      OnExecute = ActualizarCmdExecute
      OnUpdate = ActualizarCmdUpdate
    end
    object AnularCmd: TAction
      Caption = 'Anula&r alquiler'
      Hint = 
        'Anular alquiler|Anula el alquiler de la pel'#237'cula se'#241'alada en cas' +
        'o de haberla agregado por error.'
      OnExecute = AnularCmdExecute
    end
    object MantenimientoCmd: TAction
      Caption = 'Mantenimiento'
      Hint = 
        'Reestructura la base de datos para darle mantenimiento y cuidar ' +
        'su integridad'
      OnExecute = MantenimientoCmdExecute
    end
    object BorrarIngresosCmd: TAction
      Caption = 'Borrar ingresos'
      Hint = 
        'Borrar ingresos|Borra el historia de ingresos hasta la fecha que' +
        ' indique'
      ImageIndex = 18
      OnExecute = BorrarIngresosCmdExecute
    end
    object XOpCmd: TAction
      ShortCut = 49231
      OnExecute = XOpCmdExecute
    end
    object YaVistasCommand: TAction
      Caption = 'Pel'#237'&culas vistas'
      Hint = 'Pel'#237'culas vistas'
      ShortCut = 16449
      OnExecute = YaVistasCommandExecute
    end
    object ActualizarInfoDataSetCmd: TAction
      OnExecute = ActualizarInfoDataSetCmdExecute
    end
  end
  object MainMenu: TMainMenu
    Left = 647
    Top = 252
    object Archivo1: TMenuItem
      Caption = 'Archivo'
      SubMenuImages = Imagenes
      object Copiadeseguridad1: TMenuItem
        Caption = 'Copia de seguridad ...'
        Hint = 
          'Realiza o restaura una copia de seguridad de una o m'#225's tablas de' +
          ' la base de datos'
        ImageIndex = 6
        ShortCut = 16467
        OnClick = CopiaCmdExecute
      end
      object Copiarpida1: TMenuItem
        Caption = 'Copia r'#225'pida ...'
        Hint = 
          'Copia r'#225'pida|Copia todos los archivos de la base de datos (inclu' +
          'yendo fotos) al directorio especificado'
        OnClick = FastCopyCmdExecute
      end
      object N15: TMenuItem
        Caption = '-'
      end
      object Actualizar1: TMenuItem
        Action = ActualizarCmd
      end
      object N16: TMenuItem
        Caption = '-'
      end
      object Mantenimiento1: TMenuItem
        Action = MantenimientoCmd
      end
      object N9: TMenuItem
        Caption = '-'
      end
      object Salir1: TMenuItem
        Caption = 'Salir'
        Hint = 'Sale de VClub'
        ImageIndex = 4
        OnClick = SalirCmdExecute
      end
    end
    object Ver1: TMenuItem
      Caption = 'Ver'
      SubMenuImages = Imagenes
      object Clientes1: TMenuItem
        Action = VerClientesCmd
      end
      object Pelculas1: TMenuItem
        Action = VerPeliculasCmd
      end
      object Informacin1: TMenuItem
        Action = VerInfoCmd
      end
      object N8: TMenuItem
        Caption = '-'
      end
      object Barradeherramientas1: TMenuItem
        Action = VerBarraHerramientasCmd
      end
      object Botonesdesecciones1: TMenuItem
        Caption = 'Botones de secciones'
        Hint = 
          'Muestra u oculta los botones de la parte superior para cambiar d' +
          'e una secci'#243'n a otra'
        OnClick = Botonesdesecciones1Click
        object Botonesdesecciones3: TMenuItem
          Action = VerBotonesSeccionesCmd
        end
        object N11: TMenuItem
          Caption = '-'
        end
        object Paletas1: TMenuItem
          Caption = 'Paletas'
          RadioItem = True
          OnClick = SetPagControlStyle
        end
        object Botones1: TMenuItem
          Tag = 1
          Caption = 'Botones'
          RadioItem = True
          OnClick = SetPagControlStyle
        end
        object Botonesplanos1: TMenuItem
          Tag = 2
          Caption = 'Botones planos'
          RadioItem = True
          OnClick = SetPagControlStyle
        end
        object N17: TMenuItem
          Caption = '-'
        end
        object Arriba1: TMenuItem
          Caption = 'Arriba'
          GroupIndex = 1
          RadioItem = True
          OnClick = SetTabPosition
        end
        object Abajo1: TMenuItem
          Tag = 1
          Caption = 'Abajo'
          GroupIndex = 1
          RadioItem = True
          OnClick = SetTabPosition
        end
        object Izquierda1: TMenuItem
          Tag = 2
          Caption = 'Izquierda'
          GroupIndex = 1
          RadioItem = True
          OnClick = SetTabPosition
        end
        object Derecha1: TMenuItem
          Tag = 3
          Caption = 'Derecha'
          GroupIndex = 1
          RadioItem = True
          OnClick = SetTabPosition
        end
      end
      object VerayudaflotanteToolTips1: TMenuItem
        Action = VerHinstsCmd
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Barradeestado1: TMenuItem
        Caption = 'Barra de estado'
        object Visible1: TMenuItem
          Action = VerBarraEstadoCmd
        end
        object Mostrardescripcindeobjetos1: TMenuItem
          Action = VerDescripcionCmd
        end
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Opciones1: TMenuItem
        Action = VerOpcionesCmd
      end
    end
    object Seguridad1: TMenuItem
      Caption = 'Seguridad'
      OnClick = Seguridad1Click
      object Modoadministrador1: TMenuItem
        Caption = 'Modo administrador'
        RadioItem = True
        ShortCut = 123
        OnClick = Modoadministrador1Click
      end
      object Modooperador1: TMenuItem
        Caption = 'Modo operador'
        RadioItem = True
        OnClick = Modooperador1Click
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Opcionesdeseguridad1: TMenuItem
        Caption = 'Opciones de seguidad ...'
        OnClick = Opcionesdeseguridad1Click
      end
    end
    object Ayuda1: TMenuItem
      Caption = 'Ayuda'
      SubMenuImages = Imagenes
      OnClick = Ayuda1Click
      object Contenido1: TMenuItem
        Caption = 'Contenido'
        Hint = 'Muestra los contenidos de ayuda'
        ImageIndex = 8
        ShortCut = 112
        OnClick = AyudaContenidoCmdExecute
      end
      object N21: TMenuItem
        Caption = '-'
      end
      object Pginaweb1: TMenuItem
        Caption = 'P'#225'gina web'
        Hint = 'http://vclub.sourceforge.net/'
        ImageIndex = 19
        OnClick = URLItemClick
      end
      object ApoDonaciones1: TMenuItem
        Caption = 'Apoye a HM VClub'
        Hint = 'http://sourceforge.net/donate/index.php?group_id=114730'
        OnClick = URLItemClick
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Buscaractualizacin1: TMenuItem
        Caption = 'Buscar actualizaci'#243'n'
        Hint = 
          'Se conecta al servidor de HM VClub en Internet para revisar si h' +
          'ay actualizaciones disponibles.'
        ImageIndex = 20
        OnClick = Buscaractualizacin1Click
      end
      object N20: TMenuItem
        Caption = '-'
      end
      object Depuracion1: TMenuItem
        Caption = 'Depuraci'#243'n'
        ShortCut = 24666
        OnClick = Depuracion1Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object Acercade1: TMenuItem
        Caption = 'Acerca de ...'
        OnClick = AcercaCmdExecute
      end
    end
  end
  object MRUPopup: TPopupMenu
    AutoHotkeys = maManual
    Left = 650
    Top = 287
  end
  object AlquiladasPeliculasPopup: TPopupMenu
    OnPopup = AlquiladasPeliculasPopupPopup
    Left = 680
    Top = 284
    object Cambiarfechadedevolucin1: TMenuItem
      Caption = 'Cambiar fecha de devoluci'#243'n'
      OnClick = Cambiarfechadedevolucin1Click
    end
    object Cortesia1: TMenuItem
      Caption = 'Cortes'#237'a'
      OnClick = Cortesia1Click
    end
    object N18: TMenuItem
      Caption = '-'
    end
    object PeliAlqInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de la pel'#237'cula'
      Default = True
      OnClick = PeliAlqInfoItemClick
    end
    object PeliAlqJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de la pel'#237'cula'
      OnClick = PeliAlqJumpItemClick
    end
  end
  object AlquiladasClientesPopup: TPopupMenu
    OnPopup = UpdatePopumenu
    Left = 688
    Top = 324
    object ClienteAlqInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      Default = True
      OnClick = ClienteAlqInfoItemClick
    end
    object ClienteAlqJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      OnClick = ClienteAlqJumpItemClick
    end
  end
  object MorososPopup: TPopupMenu
    OnPopup = UpdatePopumenu
    Left = 32
    Top = 124
    object MorosoJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      Default = True
      OnClick = ClienteAlqJumpItemClick
    end
    object MorosoInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      OnClick = ClienteAlqInfoItemClick
    end
  end
  object IngresosPopup: TPopupMenu
    OnPopup = UpdatePopumenu
    Left = 32
    Top = 196
    object IngresoJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      Default = True
      OnClick = ClienteAlqJumpItemClick
    end
    object IngresoInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      OnClick = ClienteAlqInfoItemClick
    end
  end
  object AlquiladasPopup: TPopupMenu
    OnPopup = UpdatePopumenu
    Left = 32
    Top = 236
    object PeliAlq2JumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de la pel'#237'cula'
      Default = True
      OnClick = PeliAlqJumpItemClick
    end
    object PeliAlq2InfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de la pel'#237'cula'
      OnClick = PeliAlqInfoItemClick
    end
    object N19: TMenuItem
      Caption = '-'
    end
    object AlquiladasJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      OnClick = ClienteAlqJumpItemClick
    end
    object AlquiladasInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      OnClick = ClienteAlqInfoItemClick
    end
  end
  object DeudososPopup: TPopupMenu
    OnPopup = UpdatePopumenu
    Left = 32
    Top = 164
    object DeudososJumpItem: TMenuItem
      Caption = 'Saltar a informaci'#243'n de cliente'
      Default = True
      OnClick = ClienteAlqJumpItemClick
    end
    object DeudososInfoItem: TMenuItem
      Caption = 'Ver informaci'#243'n de cliente'
      OnClick = ClienteAlqInfoItemClick
    end
  end
end
