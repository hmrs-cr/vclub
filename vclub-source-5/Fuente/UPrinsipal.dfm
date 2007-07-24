object VC2MainForm: TVC2MainForm
  Left = 131
  Top = 53
  Width = 800
  Height = 556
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
    Height = 2
    Align = alTop
    Shape = bsTopLine
  end
  object PagControl: TPageControl
    Left = 0
    Top = 2
    Width = 792
    Height = 489
    ActivePage = ClientesSec
    Align = alClient
    HotTrack = True
    Images = Imagenes
    Style = tsFlatButtons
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
        Top = 293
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
        Top = 297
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
          Hint = 
            'La pel'#237'culas en esta lista se encuentran alquildas por este clie' +
            'nte'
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
          OnCellClick = PeliculasGrdCellClick
          OnDrawColumnCell = PeliculasGrdDrawColumnCell
          OnDblClick = PeliculasGrdDblClick
          OnKeyDown = PeliculasGrdKeyDown
          Columns = <
            item
              Expanded = False
              Width = 16
              Visible = True
            end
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
          object Label8: TLabel
            Left = 1
            Top = 1
            Width = 144
            Height = 17
            Align = alLeft
            AutoSize = False
            Caption = '  &Pel'#237'culas Alquiladas:'
            FocusControl = PeliculasGrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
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
            TabOrder = 0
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
            TabOrder = 1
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
            TabOrder = 2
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
            TabOrder = 3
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
            TabOrder = 4
            OnClick = Button1Click
          end
        end
      end
    end
    object PeliculasSec: TTabSheet
      Caption = 'Pel'#237'c&ulas'
      object Splitter2: TSplitter
        Left = 0
        Top = 293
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
        Top = 297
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
          object Label13: TLabel
            Left = 1
            Top = 1
            Width = 220
            Height = 13
            Caption = '  C&lientes con copias de esta pel'#237'cula:'
            FocusControl = ClientesGrd
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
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
        Height = 457
        ActivePage = MorososSec
        Align = alClient
        HotTrack = True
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
            Height = 401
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
                FieldName = 'Nombre'
                Title.Alignment = taCenter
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
            object StaticText1: TLabel
              Left = 85
              Top = 0
              Width = 69
              Height = 22
              Caption = 'Buscar carnet:'
            end
            object BuscarMorosoEdt: TEdit
              Left = 154
              Top = 0
              Width = 157
              Height = 22
              TabOrder = 0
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
            object StaticText2: TLabel
              Left = 85
              Top = 0
              Width = 69
              Height = 22
              Caption = 'Buscar carnet:'
            end
            object BuscarDeudososEdt: TEdit
              Left = 154
              Top = 0
              Width = 157
              Height = 22
              TabOrder = 0
              OnChange = BuscarDeudososEdtChange
            end
          end
          object DeudososGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 381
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
            Top = 409
            Width = 776
            Height = 20
            Align = alBottom
            BevelOuter = bvNone
            BorderWidth = 3
            TabOrder = 2
            object DeudasLbl: TLabel
              Left = 3
              Top = 3
              Width = 770
              Height = 14
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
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
              Date = 37402.458525463000000000
              Time = 37402.458525463000000000
              TabOrder = 0
              OnChange = OpenQryAlquiladas
            end
            object Label4: TLabel
              Left = 253
              Top = 0
              Width = 12
              Height = 22
              Caption = ' a '
            end
            object AlquiladasFecha2: TDateTimePicker
              Left = 265
              Top = 0
              Width = 100
              Height = 22
              Hint = 
                'Seleccione la fecha|Seleccione la fecha para las pel'#237'culas que d' +
                'esea ver'
              Date = 37402.458525463000000000
              Time = 37402.458525463000000000
              TabOrder = 1
              OnChange = OpenQryAlquiladas
            end
            object ToolButton32: TToolButton
              Left = 365
              Top = 0
              Width = 8
              Caption = 'ToolButton32'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object ToolButton6: TToolButton
              Left = 373
              Top = 0
              Hint = 'Mostrar solo una fecha'
              Caption = 'ToolButton6'
              ImageIndex = 3
              OnClick = ToolButton6Click
            end
            object ToolButton35: TToolButton
              Left = 396
              Top = 0
              Width = 8
              Caption = 'ToolButton35'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object AlqFiltByCodChk: TCheckBox
              Left = 404
              Top = 0
              Width = 105
              Height = 22
              Caption = 'Filtrar por c'#243'digo:'
              TabOrder = 4
              OnClick = AlqFiltByCodChkClick
            end
            object AlqFiltByCodEdt: TEdit
              Left = 509
              Top = 0
              Width = 124
              Height = 22
              TabOrder = 3
              OnKeyDown = AlqFiltByCodEdtKeyDown
            end
          end
          object AlquiladasGrd: THMDBGrid
            Left = 0
            Top = 28
            Width = 776
            Height = 401
            Align = alClient
            DataSource = Modulo.dsAlquiladas
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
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
              TabOrder = 2
              OnClick = ContaFiltByDateChkClick
            end
            object ContaFecha1: TDateTimePicker
              Left = 177
              Top = 0
              Width = 105
              Height = 22
              Hint = 'Seleccione el d'#237'a del cual desea ver los ingresos'
              Date = 37405.746592476900000000
              Time = 37405.746592476900000000
              TabOrder = 0
              OnChange = OpenQryIngresos
            end
            object Label3: TLabel
              Left = 282
              Top = 0
              Width = 12
              Height = 22
              Caption = ' a '
            end
            object ContaFecha2: TDateTimePicker
              Left = 294
              Top = 0
              Width = 106
              Height = 22
              Hint = 'Seleccione el d'#237'a del cual desea ver los ingresos'
              Date = 37405.746592476900000000
              Time = 37405.746592476900000000
              TabOrder = 1
              OnChange = OpenQryIngresos
            end
            object ToolButton33: TToolButton
              Left = 400
              Top = 0
              Width = 8
              Caption = 'ToolButton33'
              ImageIndex = 1
              Style = tbsSeparator
            end
            object ToolButton34: TToolButton
              Left = 408
              Top = 0
              Hint = 'Mostrar solo una fecha'
              Caption = 'ToolButton34'
              ImageIndex = 3
              OnClick = ToolButton34Click
            end
            object ToolButton37: TToolButton
              Left = 431
              Top = 0
              Width = 8
              Caption = 'ToolButton37'
              ImageIndex = 4
              Style = tbsSeparator
            end
            object ContaFiltByClientChk: TCheckBox
              Left = 439
              Top = 0
              Width = 158
              Height = 22
              Caption = 'Filtrar por carnet de cliente: '
              TabOrder = 4
              OnClick = ContaFiltByClientChkClick
            end
            object CarnedClienteEdt: TEdit
              Left = 597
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
            Height = 373
            Align = alClient
            DataSource = Modulo.dsConta
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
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
            Top = 401
            Width = 776
            Height = 28
            Align = alBottom
            BevelOuter = bvNone
            BorderWidth = 3
            TabOrder = 2
            object IngresosLbl: TLabel
              Left = 3
              Top = 3
              Width = 770
              Height = 22
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
        end
      end
    end
  end
  object EstadoBar: TStatusBar
    Left = 0
    Top = 491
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
    OnResize = EstadoBarResize
  end
  object Imagenes: TImageList
    Left = 603
    Top = 161
    Bitmap = {
      494C010115001800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000006000000001002000000000000060
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF000000FF000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008000000080
      00000080000000000000FF000000FF000000FF000000FF000000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000080000000FF000000FF
      000000FF00000080000000000000FFFF0000FF000000FF000000008000000080
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000800000FFFFFF0000FF
      000000FF00000080000000000000FFFF0000FFFF000000800000008000000080
      0000008000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000800000FFFFFF00FFFFFF0000FF
      00000080000000800000FFFF0000FFFF00000080000000FF0000008000000080
      0000008000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000800000FFFFFF0000FF00000080
      0000FFFF0000FFFF0000FFFF0000FFFF000000800000FFFFFF0000FF00000080
      0000008000000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF0000000080000000800000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF000000800000FFFFFF0000FF
      0000008000000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000FFFFFF00FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF00000000800000FFFF
      FF00008000000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FF000000FFFFFF00FFFF00000080
      0000FF000000FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF0000000080
      000000FF00000080000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000008000000080000000FF
      000000800000FF000000FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF00
      0000008000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000800000FFFFFF00FFFF
      FF0000FF000000800000FFFF0000FFFF0000FFFF0000FFFF0000FF000000FF00
      0000FF0000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000800000FFFF
      FF00FFFFFF0000FF0000008000000080000000800000FFFF0000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000080
      000000800000FFFFFF00FFFFFF0000FF00000080000000800000FF000000FF00
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000800000008000000080000000800000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      8000000000000000FF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C0C0
      C000000080000000FF000000FF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C0C0C000C0C0C000C0C0C0000000000000000000C0C0C000FFFF
      FF00FFFFFF00000080000000FF000000000000000000B34D4200A9493F00A145
      3A009C3A3000972F24009023170089140800820500007A000000710000006800
      00005F000000560000004D000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000080808000C0C0
      C000C0C0C000C0C0C00000808000008080000080800000000000C0C0C000C0C0
      C000C0C0C000000000000000000000000000000000000000000000000000C0C0
      C000C0C0C00000FFFF000000000000000000C0C0C000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00C0C0C000000080000000000000000000BC514600FFF0EC00FDE3
      E000F4DAD700F3D8D500F3D6D300F2D4D000F1D1CD00F0CECA00EFCBC600EEC8
      C300EDC4BF00ECC1BB0054000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000080808000FFFF
      FF00C0C0C000FFFFFF000080800000FFFF000080800000000000C0C0C000FFFF
      FF00C0C0C00000000000000000000000000000000000C0C0C000C0C0C00000FF
      FF0000FFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00C0C0C00000000000000000000000000000000000C6554900FFFCF800B04C
      4100A7483E00A04237009B372C00952B2000F2D3D000F1D1CD00F0CECA00EFCB
      C600EEC7C200EDC4BF005D000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000080808000FFFF
      FF00FFFFFF00C0C0C0000080800000FFFF0000FFFF0000000000FFFFFF00C0C0
      C000C0C0C0000000000000000000000000000080800000FFFF0000FFFF000000
      000000000000FFFFFF000000000080808000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00C0C0C00000000000008080000000000000000000D05A4D00FFFFFF00FFF9
      F600FFECE800F9DFDC00F4DAD700F3D8D400F2D5D200F2D3CF00F1D0CC00F0CD
      C900EFCAC600EEC7C20064000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000800000008000000000000000
      000000000000000000000000000000000000000000000000000080808000FFFF
      FF00C0C0C000FFFFFF0000808000C0C0C00000FFFF0000000000C0C0C000FFFF
      FF00C0C0C00000000000000000000000000000808000000000000000000000FF
      FF00808080000000000000FFFF0080808000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00C0C0C00000000000000000000000000000000000DC5F5100FFFFFF00C254
      4800B74F4400AD4B4000A4473D009E3E3400F3D7D400F2D5D200F1D3CF003333
      C3002727BF00EFCAC5006C000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF00000080000000
      000000000000000000000000000000000000000000000000000080808000FFFF
      FF00FFFFFF00C0C0C00000808000008080000080800000000000FFFFFF00C0C0
      C000C0C0C0000000000000000000000000000080800000FFFF00C0C0C0000080
      8000C0C0C00000808000C0C0C00000000000FFFFFF0000000000FFFFFF000000
      0000C0C0C00000000000008080000000000000000000E8645600FFFFFF00FFFF
      FF00FFFFFF00FFF5F200FFE8E500F5DCD900F3D9D600F3D7D400F2D5D1003E3E
      C6003232C200F0CCC80073000000000000000000000000000000000000000000
      00000000000000000000000000000000FF000000FF000000FF000000FF000000
      800000000000000000000000000000000000000000000000000000000000C0C0
      C000FFFFFF00FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0C000FFFF
      FF00C0C0C000000000000000000000000000000000000080800000FFFF00C0C0
      C00000808000C0C0C00000000000FFFFFF0000000000FFFFFF0000000000C0C0
      C0000000000000808000008080000000000000000000F46A5B00FFE7DC00FFD8
      CE00FFCCC200FFC0B600FBB6AD00EDACA300E1A39B00DF9E9500DD988F00DC92
      8900D98B8100D78479007B000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF000000FF000000FF000000
      0000008080000000000000000000000000000000000000808000C0C0C0000000
      0000C0C0C000FFFFFF00FFFFFF00C0C0C000FFFFFF00C0C0C000FFFFFF00C0C0
      C0000000000000FFFF00000000000000000000000000000000000080800000FF
      FF00C0C0C00000000000FFFFFF00000000000000000000000000000000000000
      000000FFFF0000FFFF00C0C0C0000080800000000000FF706000F3695A00E463
      5500D55C4F00C9574A00BD524600B34D4200A9493F00A1453A009C3A3000972F
      2400902317008914080082050000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF000000000000FF
      FF0000000000008080000000000000000000000000000000000000808000C0C0
      C00000000000C0C0C000FFFFFF00FFFFFF00C0C0C000FFFFFF00C0C0C0000000
      000000FFFF000000000000000000000000000000000000000000000000000000
      00000000000080808000000000008080800000808000808080008080800000FF
      FF0000FFFF00C0C0C000008080000000000000000000FF756500FFFFF500FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFEFA00FFF0EC00FDE3E000F4DAD700F3D8
      D500F3D6D300DB90870088130600000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000FFFF000000
      000000FFFF000000000000808000000000000000000000000000000000000080
      8000C0C0C00000000000C0C0C000FFFFFF00FFFFFF00C0C0C0000000000000FF
      FF0000000000000000000000000000000000000000000000000000808000C0C0
      C00000FFFF0000000000C0C0C0000000000000FFFF0000FFFF0000FFFF00C0C0
      C000008080000080800000000000000000000000000000000000FF756400FFFF
      F200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFCF800FFEEEA00FBE1DE00F4DA
      D700DF9C9300952B200000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000000000000FF
      FF000000000000FFFF0000808000008080000000000000000000000000000000
      000000808000C0C0C00000000000C0C0C000C0C0C0000000000000FFFF000000
      00000000FF00000000000000000000000000000000000000000000808000C0C0
      C00000FFFF00C0C0C0008080800000FFFF0000FFFF00C0C0C000008080000080
      800000000000000000000000000000000000000000000000000000000000FF73
      6300FFFDF100FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF9F600FFECE800E6A6
      9E009F4036000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000FFFF0000FFFF0000FFFF00008080000000000000000000000000000000
      00000000000000808000C0C0C000000000000000000000FFFF00000000000000
      80000000FF000000000000000000000000000000000000000000000000000080
      8000C0C0C00000FFFF0000FFFF00C0C0C0000080800000808000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FF726200FFFAEE00FFECE100FFDDD200FFCFC500FFC3BA00FEB8AF00AD4B
      4000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000FFFF0000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000808000C0C0C00000FFFF0000000000000000000000
      80000000FF000000000000000000000000000000000000000000000000000000
      0000008080000080800000808000008080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FF726100F76B5C00E8645600DB5E5100CD584C00C05347000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000008080000000000000000000000000000000
      8000000080000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A2463C009D3D32009833
      280093281C008C1B0F00860E01007F000000770000006E000000660000005E00
      0000540000004D00000044000000000000000000000000000000000000000000
      0000000000000000000080808000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000806F5F008F6F5F00000000000000
      00000000000000000000000000000000000000000000A9493F00F4DBD800F3D9
      D600F3D7D400F2D5D100F1D2CF00F1D0CC00F0CDC900EFCAC600EEC7C200EDC4
      BF00ECC0BB00EBBDB7004B000000000000000000000000000000000000000000
      0000000000008080800000000000808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000906F4F00CF9F6F00AF7F4F00806F5F000000
      00000000000000000000000000000000000000000000B24D4200FEE4E100F4DB
      D800F3D9D600F3D7D400F2D5D100F1D2CE00F1D0CC00F0CDC900EFCAC600EEC7
      C200EDC3BE00ECC0BB0053000000000000000000000000000000000000000000
      0000000000000000000000000000000000008080800000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000906F4F00CFAF8000FFF0C00090604000806F5F000000
      00000000000000000000000000000000000000000000BB514500FFF0EC00FEE4
      E100F4DBD800F3D9D600F3D7D300F2D4D100F1D2CE00F0CFCB00F0CDC800EFCA
      C500EEC6C200EDC3BE005B000000000000000000000000000000000000000000
      000000000000000000000000000000FFFF000000000080808000000000000000
      00000000000000000000000000000000000000000000FFFF0000FFFFFF000000
      0000000000000000000000000000FFFF0000FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000907060008F604F00E0CFAF00FFDFB000FFDFB000AF806000502F0F006F40
      3000806F5F0000000000000000000000000000000000C5554900FFFCF800FFEF
      EB00FDE3E000F4DAD700F3D9D500F3D7D300F2D4D100F1D2CE00F0CFCB00F0CD
      C800EFC9C500EEC6C20064000000000000000000000000000000000000000000
      00000000000000000000000000000000000000FFFF0000000000808080000000
      00000000000000000000000000000000000000000000FFFF0000FFFF00000000
      0000000000000000000000000000FFFF0000FFFF000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D0B09F00E0CFAF00FFE0BF00FFEFC000FFFFD000F0D0B000DFBF9000AF8F
      60005F2F1000806F5F00000000000000000000000000CF594D00FFFFFF00FFFA
      F700FFEEEA00FCE2DF00F4DAD700F3D8D500F3D6D300F2D4D100F1D2CE00F0CF
      CB00F0CCC800EFC9C5006C000000000000000000000000000000000000000000
      00000000000000FFFF0000FFFF00FFFFFF0000FFFF0000FFFF00000000008080
      8000000000000000000000000000000000000000000000000000000000008080
      8000FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000CFB0A000EFDFC000EFD0
      BF00FFEFCF00FFD0B000C0704F00EF906000DF8F5F00DFA07F00FFE0C000F0D0
      B000D0B0900070402F008F6F60000000000000000000DC5F5100FFFFFF00FFFF
      FF00FFF9F600FFEDE900FBE1DE00F4DAD700F3D8D500F3D6D300F2D4D100F1D2
      CE00F0CFCB00EFCCC80073000000000000000000000000000000000000000000
      00000000000000000000FFFFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C0C0C0008080
      8000FFFFFF00C0C0C000C0C0C000FFFFFF00FFFFFF00FFFFFF0000000000FFFF
      FF00FFFFFF0000000000FFFFFF0000000000CFBFA000EFDFC000EFDFC000FFEF
      D000FFEFCF00FFFFE000B08060007F0000008F2F0000F0E0C000FFEFCF00FFE0
      C000F0D0B000DFBF9F005F2F10000000000000000000E7645500FFFFFF00FFFF
      FF00FFFFFF00FFF8F500FFECE800FAE0DD00F4DAD700F3D8D500F3D6D300F2D4
      D000F1D1CE00F0CFCB007B000000000000000000000000000000000000000000
      0000000000000000000000FFFF00FFFFFF0000FFFF0000000000808080000000
      0000000000000000000000000000000000000000000000000000000000008080
      8000FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000FFFFFF0000000000FFFFFF0000000000C0B0A000EFDFC000FFF0D000FFEF
      D000FFE0CF00FFFFEF00CFB090006F000000A05F3000FFFFF000FFE0CF00FFE0
      C000FFEFCF00FFE0C000AF8F6F0090706F0000000000F46A5B00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFF7F400FFEBE700F9DFDC00F4DAD700F3D8D500F2D6
      D300F2D4D000F1D1CD0082050000000000000000000000000000000000000000
      000000000000000000000000000000FFFF00FFFFFF0000FFFF00000000008080
      8000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF00000000008080800080808000FFFFFF0080808000FFFFFF00FFFF
      FF000000000000000000FFFFFF0000000000CFBFAF00FFE0D000FFF0DF00FFEF
      D000FFEFD000FFFFF000CFAF900070000000A0503000FFFFF000FFEFCF00FFE0
      CF00FFEFCF00FFEFD000E0CFAF008F6F5F0000000000FF706000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFF7F400FFEBE700F8DEDB00F4DAD700F3D8
      D500F2D6D200F2D3D0008813060000000000000000000000000000000000FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
      0000808080000000000000000000000000000000000000000000000000008080
      80000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000CFC0B000FFEFE000FFF0E000FFEF
      DF00FFF0DF00FFFFFF00D0C0AF0070000000A05F3000FFFFFF00FFEFD000FFEF
      D000FFEFD000FFF0DF00EFD0C000806F5F0000000000FF756500FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF6F300AD4B4000A4473D009F3F
      35009A352A00942A1F008E1E1200000000000000000000000000000000000000
      0000FFFFFF0000FFFF00FFFFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008080
      8000FFFFFF008080800080808000FFFFFF008080800080808000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000D0C0BF00FFF0EF00FFFFEF00FFF0
      E000FFFFEF00EFE0DF008F3F1F00600000008F3F2000FFFFFF00FFF0DF00FFEF
      D000FFEFDF00FFFFE000F0DFCF00907F700000000000FF7B6A00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B54E4300EFADA500E4A5
      9D00E09F9700DE9A9200942A1E00000000000000000000000000000000000000
      000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF0000000000808080000000
      0000000000000000000000000000000000000000000000000000000000008080
      8000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000DFD0CF00F0F0EF00FFFFFF00FFF0
      EF00FFFFFF00E0DFCF00B090800000000000C0AFA000FFFFFF00FFF0E000FFEF
      DF00FFFFEF00FFFFFF00E0CFB000907F700000000000FF816F00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BE524700FBB6AD00EEAC
      A400E3A49C00E09F960099342900000000000000000000000000000000000000
      00000000000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00000000008080
      8000000000000000000000000000000000000000000000000000000000008080
      8000FFFFFF00808080008080800080808000FFFFFF008080800080808000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000E0E0E000FFFFFF00FFFF
      FF00FFFFF000FFFFFF00FFFFFF00FFCFA000FFFFEF00FFFFFF00FFF0EF00FFFF
      EF00FFFFFF00FFFFFF00AF9080000000000000000000FF877400FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C9574A00FFBFB500F9B5
      AC00EDACA300A3463C0000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF0000FFFF00FFFFFF00FFFFFF000000
      0000808080000000000000000000000000000000000000000000000000008080
      8000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000000000000EFE0E000EFEFEF00FFFF
      FF00FFFFFF00FFFFFF008F504F005F0000009F402F00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00D0BFAF00000000000000000000000000FF8D7800FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D35B4E00FFC9BF00FFBE
      B400B34D42000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF0000FFFF00FFFFFF00FFFFFF0000FFFF00FFFF
      FF00000000008080800000000000000000000000000000000000000000008080
      8000808080008080800080808000808080008080800080808000808080008080
      8000808080008080800080808000000000000000000000000000F0EFE000F0F0
      F000FFFFFF00FFFFFF00D0CFCF0060404000C0B0AF00FFFFFF00FFFFFF00FFFF
      FF00EFDFD00000000000000000000000000000000000FF8D7800FF8D7800FF86
      7300FF806E00FF796800FF736300FC6D5D00ED675800DF605300D25B4E00C756
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008080
      8000808080008080800080808000808080008080800080808000808080008080
      8000808080008080800080808000808080000000000000000000000000000000
      0000EFE0DF00F0F0EF00FFFFFF00FFFFFF00FFFFFF00FFFFF000DFCFC0000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A2453B009E3E33009935
      2A00952B20008F2014008A150900840B00007D00000077000000700000006900
      0000610000005900000052000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000BA4F0000BA4F0000BA4F0000BA4F0000000000000000
      0000000000000000000000000000000000000000000000000000806F5F00806F
      5F00806F5F00806F5F00806F5F00806F5F00806F5F00806F5F00806F5F00806F
      5F00806F5F00806F5F000000000000000000B04C4100F7C5BF00EEBDB7009D3D
      3200F3D7D400F2D6D200F2D4D000F1D2CE00F0CFCB00F0CDC900EFCAC6006F00
      0000E3958C00E2908600E18B8000520000000069950000699500006995000069
      9500006995000069950000699500006995000069950000699500006995000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BA4F0000BA4F0000E8C2A500E9C2A400E8BD9E00E7BB9B00BA4F00000000
      0000BA4F0000BA4F000000000000000000000000000000000000907F7000C0B0
      AF00AF908000907F7000907F7000907F7000907F7000907F7000907F7000907F
      7000907F7000806F5F000000000000000000B74F4400FFCDC700F6C4BE00A145
      3A00F3D9D600F3D7D400F2D5D200F2D3D000F1D1CE00F0CFCB00F0CDC8007600
      0000E59B9100E3958C00E29085005800000000699500006995003BE3F70046E5
      F70053E7F8005CE8F8005BE7F70051E3F50041DBEF0032D2E90027C9E2000069
      9500000000000000000000000000000000000000000000000000BA4F0000BA4F
      0000F3DAC800EED0B90083A56A0084A56A00F1CEB400EEC7AA00EBC2A300BA4F
      0000EEC7AA00F1CBAF00BA4F0000000000000000000000000000907F7000BFA0
      9F00AF908000806F5F00907F7000907F7000907F7000907F7000907F7000907F
      7000806F5F00604040000000000000000000BF534700FFD6D000FFCCC600A748
      3E00F4DBD8009D3C320098332800942A1E00F2D3D000F1D1CE00F0CFCB007C00
      0000E69F9600E59A9100E3958B00600000000069950029D5EC00006995005DE8
      F80072EBF9007EEDF9007DECF8006FE8F70055E1F3003FDBEF002FD3EA0028D0
      E8000069950000000000000000000000000000000000BA4F0000FEF6EF00FCF1
      E800F9E9DD00F7E2D40024812800177B1D00C0C39C00F4D2B900EEC7AA00EBC2
      A400EEC7AA00EEC7AA00BA4F0000000000000000000000000000907F7000C0B0
      AF00BFA09F00AF908000AF908000AF908000AF908000AF908000AF908000AF90
      8000907F7000806F5F000000000000000000C9574A00FFDFD800FFD5CF00AE4B
      4100FBE1DE00A1443A009D3B310098322700F2D5D200F2D3D000F1D1CD008207
      0000E7A39B00E69F9600E59A910067000000006995002CD8EE0029D3EB000069
      95008FEFFA009DF1FB009BF0FB0088EDF90068E7F7004CE1F30039DCF2002EDA
      F0002BD9F000006995000000000000000000BA4F0000FFFBF800FFFAF700FEF8
      F200FDF3EC00FDF0E600C3D1B0007BAB7100EEDDC700FADCC600F5D2BA00F3CE
      B300F3CFB500F1CBAF00E9BE9F00BA4F00000000000000000000907F7000C0AF
      A000C0AFA000AF908000AF908000AF908000AF908000AF908000AF908000AF90
      8000907F7000806F5F000000000000000000D25B4E00FFEAE300FFDFD800B54E
      4300FFEBE700A6483D00A14339009C3A3000F3D7D400F2D5D200F2D3CF008812
      0500E8A8A000E7A39A00E69E95006E0000000069950035DDF10033D9EE002DD3
      EA0000699500ADF3FC00AAF3FB0095EFFB0074EAF80052E6F7003CE0F50030DF
      F4002DDEF4002BDFF4000069950000000000BA4F0000FFFDFC00FFFDFB00FFFB
      F800FFF8F400FFF4ED0099BE8F00177C1E0042904100E0D7BA00FBDEC800FADA
      C300FAD9C200F6D4BB00F0CAAE00BA4F00000000000000000000907F7000C0B0
      AF00806F5F00502F0F00806F5F0060404000502F0F00502F0F00907F7000502F
      0F00502F0F00502F0F000000000000000000DD5F5200FFF5ED00FFE9E200FFDE
      D700B54E4300AD4B4000A6483D00A04238009C3A30009731260093281C008E1D
      1100E9ACA400E8A79F00E7A39A00740000000069950048E2F50043DFF3003BDB
      EF0031D5EC000069950000699500006995000069950000699500006995000069
      950000699500006995000069950000699500BA4F0000FFFFFF00FFFEFD00FFFC
      FA00FFFAF600FFF7F100E2E4D20025832B00177C1E0025822900A7BD8D00FEE1
      CD00FDE0CA00FBDBC400F7D4BB00BA4F00000000000000000000907F7000806F
      5F00806F5F00C0B0AF00907F70005F000000502F0F00907F7000604040005F00
      0000502F0F00907F70000000000000000000E7645500FFFFFA00FFF5ED00FFE9
      E200FFDED700FFD4CD00FECBC400F3C2BC00EEBDB700EDBAB300ECB6B000EBB3
      AC00EAAFA800E9ABA400E8A79F007B0000000069950061E8F7005BE6F6004EE1
      F4003DDDF00031D7ED0029D5EB0027D3EB0027D3EB0027D4EB00006995000000
      00000000000000000000000000000000000000000000BA4F0000FFFDFC00FFFC
      FA00FFFAF600FFF7F200FFF4ED00F0E9DA006DA66600177C1E00177C1D00D3D2
      B000FEE2CE00FCDCC600BA4F0000000000000000000000000000907F7000907F
      7000C0B0AF00C0B0AF0060404000502F0F00806F5F00806F5F00502F0F006040
      4000806F5F00806F5F000000000000000000F3695A00FFFFFF00FFFFFA00D05A
      4D00C6554900BD524600B44E4300AC4A4000A5473D00A04237009B392E009730
      250092261A00EAAFA800E9ABA300810400000069950078ECF90071EBF90061E7
      F7004BE2F50039DEF2002EDAF00029D9EF0029D9EF0029D9F000006995000000
      00000000000000000000000000000000000000000000BA4F0000FFFCFB00FFFB
      F900FFFAF600FFF8F300FFF5EE00FFF3EA00FFF1E7007CAE7500177C1E004291
      4100FEE6D400FBDFC900F4D1B600BA4F00000000000000000000907F7000C0B0
      AF00C0B0AF00C0B0AF00C0B0AF00C0B0AF00C0B0AF00C0B0AF00C0B0AF00C0B0
      AF00C0B0AF00907F70000000000000000000FD6E5E00FFFFFF00E6635500FFFF
      FF00FFFFFF00FFFFFF00FFFEFA00FFF3EF00FFE8E500F8DEDB00F4DAD700F3D8
      D500F3D7D30092261A00EAAFA800871003000069950085EEFA007FEDF90070EA
      F800006995000069950000699500006995000069950000699500006995000000
      000000000000000000000000000000000000BA4F0000FFFCFA00FFFCFA00FFFB
      F800FFFAF600B6D1B100A8C9A200F0EDE100F0ECE000509A5200177D1F006DA8
      6900FEECDE00FBE2D000F5D4BD00BA4F0000000000000000000000000000806F
      5F00C0B0AF00806F5F0000000000000000000000000000000000806F5F00BFA0
      9F00806F5F00000000000000000000000000FF736300FFFFFF00F2685900FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFEFA00FFF2EE00FFE8E500F7DEDB00F4DA
      D700F3D8D500972F2400EBB2AB008C1A0E000000000000699500006995000069
      950000000000000000000000000000000000000000000000000000000000A53F
      3400A23E3300A03D3200A03D320000000000BA4F0000FFFCF900FFFCF900FFFB
      F800FFFAF60025852D00177D2000177D2000177D2000177D200025852D00E2E7
      D600FFF1E800FDE9DA00F9DDC800BA4F0000000000000000000000000000BFA0
      9F00BFA09F00907F7000C0B0AF000000000000000000C0B0AF00907F7000BFA0
      9F00C0AFA000000000000000000000000000FF796700FFFFFF00FC6D5D00FFFF
      FF00E4635500D95E5100CE594C00C4554900BB514500FFF2EE00FFE7E400F6DD
      DA00F4DAD7009B372C00ECB6AF00912519000000000000000000000000000000
      0000000000000000000000000000BC483B00B746390000000000000000000000
      0000B0433700AD423600A940350000000000BA4F0000FFFCFA00FFFCFA00FFFC
      F900FFFBF700E2EADA005FA3620025852D00338C3A007CB47F00E2ECDF00FFFA
      F700FFF6EF00FEEFE200FDE5D400BA4F00000000000000000000000000000000
      0000AF908000AF908000806F5F00907F7000907F7000806F5F00AF908000BFA0
      9F0000000000000000000000000000000000FF7E6C00FFFFFF00FF726200FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFCF800FFF1ED00FFE6
      E300F6DDDA009F3F3500EDB9B200962D22000000000000000000000000000000
      0000000000000000000000000000C6594E00C352450000000000000000000000
      0000BC483B00B9463A00B44438000000000000000000BA4F0000FFFDFB00FFFC
      FA00FFFBF900FFFAF600FFF9F500FFF9F500FFFAF700BA4F0000FFFFFF00FFFC
      FA00FFF7F100FFF1E600BA4F0000000000000000000000000000000000000000
      0000C0B0AF00C0B0AF00AF908000806F5F00806F5F00AF908000D0C0BF00D0C0
      BF0000000000000000000000000000000000FF837100FFFFFF00FF786700FFFF
      FF00FA6C5D00EF675800E3625400D75D5000CD584C00C3544800BA504500FFF0
      EC00FFE6E300A3463C00EDBCB5009A362B000000000000000000000000000000
      000000000000000000000000000000000000CE716700CE706600CD706500CB6A
      5F00C75E530000000000BE483C000000000000000000BA4F0000FFFEFD00FFFD
      FC00FFFCFA00FFFAF700FFF9F500FFF9F400BA4F000000000000BA4F0000BA4F
      0000BA4F0000BA4F000000000000000000000000000000000000000000000000
      000000000000D0CFCF00C0B0AF00C0B0AF00C0B0AF00C0B0AF00D0CFCF000000
      000000000000000000000000000000000000FF887500FFFFFF00FF7D6B00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFA
      F700FFF0EC00A9493F00EFBFB9009E3E34000000000000000000000000000000
      00000000000000000000000000000000000000000000D6898000D6887F00D37F
      7600000000000000000000000000000000000000000000000000BA4F0000BA4F
      0000BA4F0000BA4F0000BA4F0000BA4F00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FF877400FF827000FF7D
      6B00FF776600FF716100F96C5C00ED675800E2625400D55C4F00CB584B00C254
      4800B8504400B14C4100A9493E00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F0763F00F0723C00F06E3900EF6A3700EF663400EE6232000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF000000000000000000000000000000
      FF00000000000000FF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F283
      4800F17F4500FFE5D600FFE5D500FFE4D400FFE3D300FFE2D200FFE2D000EE63
      3200EE5F300000000000000000000000000000000000C0C0C000000000000000
      000000000000FFFFFF00FFFFFF00000000000000000000000000000000000000
      FF00000000000000FF0000000000000000000000000000000000000000008080
      8000C0C0C000C0C0C00080808000C0C0C0000000000000000000C0C0C0000000
      0000C0C0C000C0C0C00000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000F38D4F00F288
      4B00FFE7D900EEBB9C00F17B4200F1763F00F0723C00F06E3A00EBB08C00FFE2
      D000EE633200EE6030000000000000000000C0C0C00000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      FF00000000000000FF0000000000000000000000000000000000000000008080
      8000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C0000000
      0000C0C0C000C0C0C00000FF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F4965500F4925200FFE9
      DD00F2884B00F2844800F17F4500F17B4200F1774000F0733D00F06F3A00EF6B
      3700FFE2D100EF633200EE6030000000000000000000FFFFFF00000000000000
      0000FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      FF00000000000000FF0000000000000000000000000000000000000000008080
      8000C0C0C000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0000000
      0000C0C0C000C0C0C00000FFFF0000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000000000000000000000000000F59B5800FFEBDF00F492
      5200F38D4F00F2894C00EFEFEF00EDEDED00ECECEC00ECECEC00F0733D00F06F
      3A00EF6B3700FFE2D100EF633200000000000000000000000000000000000000
      000000000000FFFFFF0000000000000000000000000000000000000000000000
      FF00000000000000FF0000000000000000000000000000000000000000008080
      80000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0000000
      00000000000080808000FFFF000000000000000000000000000000000000FFFF
      FF000000000000000000FFFFFF000000000000000000FFFFFF00000000000000
      0000FFFFFF00000000000000000000000000F6A45E00FFEDE200F6BA9500F497
      5500F4925200F0F0F000F2894C00F2844900F2804600F17C4300E8E8E800F073
      3D00F06F3A00F1986200FFE2D100EF64330000000000C0C0C000000000000000
      000000000000FFFFFF00000000000000000000000000000000000000FF000000
      FF000000FF000000FF000000FF0000000000000000000000FF000000FF000000
      FF000000FF000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0000000
      0000C0C0C00000000000C0C0C00000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000F6A86100FFEEE300F5A05C00F59B
      5800ECECEC00F4935300F38E5000F2894C00F2854900F2804600F17C4300ECEC
      EC00F0743D00F06F3A00FFE3D200EF6735000000000000000000C0C0C0000000
      0000FFFFFF0000000000C0C0C000000000000000000000000000000000000000
      0000000000000000000000000000000000000000FF00C0C0C000C0C0C0008080
      80000000FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00C0C0C0000000
      000000000000808080000000000000000000000000000000000000000000FFFF
      FF000000000000000000FFFFFF000000000000000000FFFFFF00000000000000
      0000FFFFFF00000000000000000000000000F7AC6400FFEFE500F6A45F00F5A0
      5C00ECECEC00F4975600F4935300ECECEC00F8F8F800F2854900F2814600ECEC
      EC00F1784000F0743D00FFE3D300EF6C38000000000000000000000000000000
      000000000000C0C0C00000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000FF00C0C0C000C0C0
      C000808080008080800080808000808080008080800080808000808080008080
      000000FFFF00C0C0C000C0C0C00000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000F7B16700FFEFE600F6A96200F6A4
      5F00EAEAEA00F59C5900F4985600EDEDED00F8F8F800F38A4C00F2854900EDED
      ED00F17D4400F1784000FFE4D500F0703B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000080808000FFFFFF00C0C0C0000000000080808000FFFF0000FFFF000000FF
      FF0000FFFF00C0C0C000C0C0C00000000000000000000000000000000000FFFF
      FF000000000000000000FFFFFF000000000000000000FFFFFF00000000000000
      0000FFFFFF00000000000000000000000000F7B46900FFF0E700F7AD6400F6A9
      6200E7E7E700F5A15C00F59C5900EFEFEF00F8F8F800F48F5000F38A4D00EDED
      ED00F2814700F17D4400FFE5D600F0743E000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008080800080808000808080008080
      800080808000FFFFFF00C0C0C0000000000000000000808080008080800000FF
      FF0000FFFF00C0C0C0008080800000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00000000000000000000000000F8B86C00FFF1E900F8C9AC00F7AD
      6500F6A96200E7E7E700F5A15C00ECECEC00F4F4F400F4945300ECECEC00F38B
      4D00F2864A00F3A87A00FFE6D700F17941000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000080808000C0C0C0000080000000FF
      000080808000FFFFFF00C0C0C000C0C0C000C0C0C000C0C0C000C0C0C0008080
      80008080800080808000C0C0C00000000000000000000000000000000000FFFF
      FF000000000000000000FFFFFF000000000000000000FFFFFF00000000000000
      0000FFFFFF0000000000000000000000000000000000F8B86C00FFF1E900F7B1
      6700F7AD6500F6A96200F6A55F00E7E7E700EAEAEA00F5995700F4945400F490
      5100F38B4D00FFE8DA00F2824700000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000080808000C0C0C000808080008080
      800080808000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF0000000000000000000000000000000000F8BB6E00F8B86C00FFF1
      E900F7B16700F7AE6500F6AA6200F6A66000F5A25D00F59D5A00F5995700F495
      5400FFEADD00F38B4D00F2874A00000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C0C0
      C00000000000C0C0C000000000000000000080808000C0C0C000C0C0C000C0C0
      C000808080008080800080808000808080008080800080808000808080008080
      8000808080008080800080808000000000000000000000000000800000008000
      0000800000008000000080000000800000008000000080000000800000008000
      0000800000008000000000000000000000000000000000000000F8BC6F00F8B9
      6C00FFF1E900F5D6C300F7AE6500F6AA6300F6A66000F5A25D00F3CBB400FFEC
      E000F4955400F490510000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C0C0
      C00000000000C0C0C000000000000000000080808000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008080800000000000000000000000000000000000800000008000
      0000800000008000000080000000800000008000000080000000800000008000
      000080000000800000000000000000000000000000000000000000000000F8BC
      6F00F8B96C00FFF1E900FFF0E800FFF0E700FFEFE500FFEEE400FFEDE300F59E
      5A00F59A57000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0C0C000000000000000000000000000C0C0
      C00000000000C0C0C00000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008080800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F8B96D00F8B66A00F7B26800F7AE6500F6AB6300F6A760000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000808080008080
      8000808080008080800080808000808080008080800080808000808080008080
      8000808080008080800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C9894D00C9894D00C9894D00C9894D00C9894D00C9894D00C9894D00C989
      4D00000000000000000000000000000000000000000000000000AA534300AA53
      4300AA5343007F2F2000AA534300AA534300AA534300AA5343007F2F2000AA53
      4300AA534300AA53430000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006D5742006D5742006D57
      4200C9894D00FDF9F500FDF9F500FDF9F500FDF9F500FAF5F000F7EFE800C989
      4D006D5742006D5742006D574200000000000000000000000000AA534300F1A1
      9200F1A192007F2F2000F7B9AD00F1A19200F1A19200F1A192007F2F2000F1A1
      9200F7B9AD00AA53430000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006D574200D6D4D300D0CECD00CECD
      CC00C9894D00FAF5F000FAF5F000EAE9E800DBDAD900DBDAD900F1F0EF00C989
      4D00CAC9C800C5C4C300BFBEBD006D574200000000000000000000000000AA53
      4300F1A192007F2F2000F7B9AD00F1A19200F1A19200F1A192007F2F2000F7B9
      AD00AA53430000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006D574200E6E4E200E0DEDD007E51
      2800C9894D00E8DACD00E8DACD00E8DACD00E8DACD00E8DACD00E8DACD00C989
      4D007E512800CAC9C800C3C2C1006D574200000000000000000000000000AA53
      4300F1A19200F1A192007F2F2000F7B9AD00F1A192007F2F2000F1A19200F7B9
      AD00AA53430000000000000000000000000000000000FFFFFF00808080008080
      80008080800080808000808080008080800080808000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000F6F6F600B1AF
      B2007E7B82007E7B8200716F7700716F77007E7B8200BFBBBD00EEEAE900A8A4
      A8008A898C00D0CCCA0000000000000000006D574200F3F1EE00F0EDEB007E51
      28007E5128007E5128007E5128007E5128007E5128007E5128007E5128007E51
      28007E512800D0CFCE00CAC9C8006D5742000000000000000000000000000000
      0000AA534300F1A19200F1A19200F1A19200F1A19200F1A19200F7B9AD00AA53
      43000000000000000000000000000000000000000000FFFFFF0080808000FFFF
      FF0080808000FFFFFF0080808000FFFFFF0080808000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00000000000000000000000000E5E4E3007E7B82006463
      6B007E7B8200A8A4A800B1AFB2008A898C00555661004B4C5500606D8F002C2F
      3D002C2F3D00344059008892AB00BAB5B3006D574200E9E7E500E0DFDD00F7F4
      F200E3E1E000D9D7D600E7E5E300E2E1DF00E1DFDE00E2E0DE00E3E1DF00E1DF
      DE0087E78500A0C79800CECDCC006D5742000000000000000000000000000000
      000000000000AA534300F1A19200F1A19200F1A19200F1A19200AA5343000000
      00000000000000000000000000000000000000000000FFFFFF00808080008080
      8000808080008080800080808000808080008080800080808000808080008080
      800080808000FFFFFF000000000000000000F6F6F600716F77007E7B8200BFBB
      BD00DBD7D400CCC6C400B1AFB200E5DBD700E5DBD700BFBBBD00606D8F004B4C
      55009FA0A400716F7700606D8F0064636B006D574200FEFBF800FEFBF800E9E7
      E500F9F6F300F4F2EF00E1DFDE00EBE9E700EAE8E600EBE9E700EBE9E7003A93
      2300255800004AB43900D6D4D3006D5742000000000000000000000000000000
      00000000000000000000AA5343006B879400637F8C00AA534300000000000000
      00000000000000000000000000000000000000000000FFFFFF0080808000FFFF
      FF0080808000FFFFFF0080808000FFFFFF0080808000FFFFFF0080808000FFFF
      FF0080808000FFFFFF000000000000000000A09A9A008A898C00E5DBD700DBD7
      D400D8D0CD004B4C550000000000A09A9A00FAF1EC00FAF1EC00DBD7D4006463
      6B00D0CCCA0000000000CCC6C400C5C1BF006D574200FFFFFF00FFFEFC00FEFB
      F800FEFCFC00FDFCFA00F7F4F200F4F2EF00F4F1EF00F3F1EE00F3F0EE00A1B7
      92009EB48F009BB18D00E2E0DF006D5742000000000000000000000000000000
      00000000000000000000728E9B00BBDAE900B3D2E1005B778400000000000000
      00000000000000000000000000000000000000000000FFFFFF00808080008080
      8000808080008080800080808000808080008080800080808000808080008080
      800080808000FFFFFF0000000000000000008A898C00CCC6C40064636B00716F
      7700D0CCCA00A8A4A8008A898C00DBD7D400C5C1BF00555661009FA0A400D0CC
      CA008A898C00000000000000000000000000000000006D5742006D5742006D57
      42006D5742006D5742006D5742006D5742006D5742006D5742006D5742006D57
      42006D5742006D5742006D574200000000000000000000000000000000000000
      0000000000007894A100C2E1F000BBDAE900B3D2E100ABCAD90054707D000000
      00000000000000000000000000000000000000000000FFFFFF0080808000FFFF
      FF0080808000FFFFFF0080808000FFFFFF0080808000FFFFFF0080808000FFFF
      FF0080808000FFFFFF000000000000000000BAB5B300BAB5B300000000002C2F
      3D00C5C1BF00D8D0CD00E4DFDD00EEEAE9008A898C000000000055566100EEEA
      E9008A898C000000000000000000000000000000000000000000503B2700C989
      4D00E5D6C800E4D5C600E3D3C300E2D1C200E1D0C000E0CFBD00DFCDBD00DECC
      BB00C9894D00503B270000000000000000000000000000000000000000000000
      00008299A300C8E7F600C2E1F000BBDAE900B3D2E100ABCAD900A4C3D2004F6A
      76000000000000000000000000000000000000000000FFFFFF00808080008080
      8000808080008080800080808000808080008080800080808000808080008080
      800080808000FFFFFF000000000000000000C5C1BF00D8D0CD00B9AFAC00C1B8
      B400C5C1BF00C1B8B400CCC6C400C1B8B400D8D0CD00B9AFAC00CCC6C400E5DB
      D700A8A4A800000000000000000000000000000000000000000000000000C989
      4D00F8F2EC00F7F0EA00F5EEE700F4ECE400F3EAE100F1E8DF00F0E6DD00EFE5
      DA00C9894D000000000000000000000000000000000000000000000000000000
      00008299A300C8E7F600C2E1F0004A626D00B3D2E1004A626D00A4C3D2004F6A
      76000000000000000000000000000000000000000000FFFFFF0080808000FFFF
      FF0080808000FFFFFF0080808000FFFFFF0080808000FFFFFF0080808000FFFF
      FF0080808000FFFFFF000000000000000000C5C1BF00D8D0CD009FA0A400B1AF
      B200DBD7D400BAB5B300C1B8B400C1B8B400CCC6C400A09A9A00C1B8B400E4DF
      DD00B1AFB200000000000000000000000000000000000000000000000000C989
      4D00FBF6F200FAF4EF00F8F2EC00F7F0EA00F5EEE700F4ECE400F3EAE100F1E8
      DF00C9894D000000000000000000000000000000000000000000000000000000
      00008299A300C8E7F600C2E1F0004A626D00B3D2E1004A626D00A4C3D2004F6A
      76000000000000000000000000000000000000000000FFFFFF00808080008080
      8000808080008080800080808000808080008080800080808000808080008080
      800080808000FFFFFF000000000000000000D0CCCA00BFBBBD00000000002C2F
      3D00D8D0CD00E5E4E300DBD7D400E5DBD7007E7B8200000000004B4C5500E4DF
      DD00DBD7D400000000000000000000000000000000000000000000000000C989
      4D00FDFAF600FCF8F400FBF6F200FAF4EF00F8F2EC00C9894D00C9894D00C989
      4D00C9894D000000000000000000000000000000000000000000000000000000
      000000000000C8E7F600C2E1F000BBDAE900B3D2E100ABCAD900A4C3D2001414
      14000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000000000000F6F6F600CCC6C4008A898C008A89
      8C00E5E4E3007E7B82002C2F3D00BAB5B300C1B8B400625A5B00C1B8B400C5C1
      BF0000000000000000000000000000000000000000000000000000000000C989
      4D00FFFCF900FEFBF800FDFAF600FCF8F400FBF6F200C9894D00E1BD9C00E1BD
      9C00C9894D000000000000000000000000000000000000000000000000000000
      00000000000014141400313131004D4D4D00B3D2E100ABCAD900313131001414
      14000000000000000000000000000000000000000000FFFFFF00808080008080
      800080808000808080008080800080808000FFFFFF00FFFFFF00FFFFFF008080
      800080808000FFFFFF00000000000000000000000000F6F6F600DBD7D400E5E4
      E300E4DFDD0064636B002C2F3D00A09A9A00E5DBD700E4DFDD00D0CCCA000000
      000000000000000000000000000000000000000000000000000000000000C989
      4D00FFFCF900FFFCF900FFFCF900FEFBF800FDFAF600C9894D00E1BD9C00C989
      4D00000000000000000000000000000000000000000000000000000000000000
      00000000000014141400313131004D4D4D00616161004D4D4D00313131000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000F6F6F600E5E4
      E300DBD7D400E4DFDD00E4DFDD00E4DFDD00E5E4E300EEEAE900000000000000
      000000000000000000000000000000000000000000000000000000000000C989
      4D00C9894D00C9894D00C9894D00C9894D00C9894D00C9894D00C9894D000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000616161004D4D4D00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000600000000100010000000000000300000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000F83F000000000000
      E00F000000000000C00700000000000080030000000000008003000000000000
      0001000000000000000100000000000000010000000000000001000000000000
      000100000000000080030000000000008003000000000000C007000000000000
      E00F000000000000F83F000000000000FFE9FFFF847FFFFFF8C0FFFF00EFC003
      E000800131BFC0038001800139FFC00300018001993FC00310008001CA1FC003
      60008001F40FC003000080019C0780018000800196038001C0008001CB01C003
      E0018001FF80E003C003C003F7C0F003C00FE007FFE0F803E03FF00FEFF0FC23
      F0FFF81FFFF8FE63FFFFFFFFFFFCFFFF8001F9FFFFFFFF3F8001F8FF9E7FFE1F
      8001FC7F6DBFFC1F8001FC3F0C3FF0078001F01F0000F0038001F00F00008001
      8001F80F800000018001F81FC00000008001C00FE00000008001C007E0000000
      8001E00FE00000008001E01FE00001008001F00FE00080018003F007E0008003
      8007F803E000C007800FF803E000F01FFFFFFFFF8001FFFFFC3FC0030000001F
      F013C0030000000FC001C003000000078001C003000000030000C00300000001
      0000C003000000000000C0030000001F8001C0030000001F8000C0030000001F
      0000E3C700008FE10000E1870000FE710000F00F0000FE718001F00F0000FF05
      8043F81F0000FF8FC0FFFFFF8001FFFFF81FF862FFFFFFFFE00780E00041FFFF
      C00301E00001C003800101E00001C003800131E10001C003000031C10001C003
      0000C1810003C0030000C3070001C0030000FE170001C0030000CC370001C003
      0000A8770001C003800140F70001C003800101E30001C003C003C1E30001C003
      E007C0E30001FFFFF81FC83F0001FFFFFFFFF00FC003FFFFFFFF8001C0030001
      FFFF0000E0070001FFFF0000E0070001C0030000F00F000180000000F81F0001
      00000000FC3F000102040000FC3F000100078001F81F00012047C003F00F0001
      0007E007F00F00010007E007F00F00012047E007F00F0001000FE007F00F0001
      801FE00FF81F0001C03FE01FFF3F000100000000000000000000000000000000
      000000000000}
  end
  object ActionList1: TActionList
    Images = Imagenes
    Left = 573
    Top = 158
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
    Left = 543
    Top = 164
    object Archivo1: TMenuItem
      Caption = 'Archivo'
      SubMenuImages = Imagenes
      OnClick = Archivo1Click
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
        Caption = 'Mantenimiento'
        Hint = 
          'Reestructura la base de datos para darle mantenimiento y cuidar ' +
          'su integridad'
        OnClick = MantenimientoCmdExecute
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
  object AlquiladasPeliculasPopup: TPopupMenu
    OnPopup = AlquiladasPeliculasPopupPopup
    Left = 544
    Top = 196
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
    Left = 584
    Top = 204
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
