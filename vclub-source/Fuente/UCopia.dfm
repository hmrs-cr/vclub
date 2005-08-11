object CopiaFrm: TCopiaFrm
  Left = 294
  Top = 29
  BorderStyle = bsDialog
  BorderWidth = 5
  Caption = 'Copia de seguridad'
  ClientHeight = 463
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object PagCtrl: TPageControl
    Left = 0
    Top = 0
    Width = 433
    Height = 417
    ActivePage = pagCopiar
    Align = alTop
    HotTrack = True
    MultiLine = True
    TabIndex = 0
    TabOrder = 0
    OnChange = PagCtrlChange
    object pagCopiar: TTabSheet
      Caption = '&Copiar'
      object GroupBox1: TNewGroupBox
        Tag = 27
        Left = 8
        Top = 67
        Width = 409
        Height = 102
        Caption = ' &Tablas a copiar '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object CClientes: TCheckBox
          Left = 16
          Top = 24
          Width = 97
          Height = 17
          Caption = 'C&lientes'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 0
          OnClick = EnableCopiarBtn
        end
        object CPeliculas: TCheckBox
          Left = 16
          Top = 72
          Width = 97
          Height = 17
          Caption = '&Pel'#237'culas'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 1
          OnClick = EnableCopiarBtn
        end
        object CAlquiladas: TCheckBox
          Left = 208
          Top = 24
          Width = 161
          Height = 17
          Caption = 'P&el'#237'culas alquiladas'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 2
          OnClick = EnableCopiarBtn
        end
        object CIngresos: TCheckBox
          Left = 208
          Top = 72
          Width = 161
          Height = 17
          Caption = 'Ingresos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          OnClick = EnableCopiarBtn
        end
        object CHistorial: TCheckBox
          Left = 208
          Top = 48
          Width = 161
          Height = 17
          Caption = 'Historial de alquileres'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnClick = EnableCopiarBtn
        end
        object CDeudas: TCheckBox
          Left = 16
          Top = 48
          Width = 113
          Height = 17
          Caption = '&Deudas'
          Checked = True
          State = cbChecked
          TabOrder = 5
          OnClick = EnableCopiarBtn
        end
      end
      object CopiarBtn: TButton
        Left = 8
        Top = 271
        Width = 409
        Height = 25
        Caption = 'C&opiar'
        Enabled = False
        TabOrder = 1
        OnClick = acCopiarExecute
      end
      object GroupBox3: TNewGroupBox
        Left = 8
        Top = 10
        Width = 409
        Height = 49
        Caption = '&Directorio destino de la copia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object DirDestino: TEdit
          Tag = 28
          Left = 8
          Top = 20
          Width = 361
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = EnableCopiarBtn
        end
        object DirDestBtn: TButton
          Left = 376
          Top = 20
          Width = 25
          Height = 21
          Hint = 'Examinar...'
          Caption = '...'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = DirDestBtnClick
        end
      end
      object GroupBox4: TNewGroupBox
        Left = 8
        Top = 185
        Width = 409
        Height = 80
        Caption = 'Opciones'
        TabOrder = 3
        object ComprimidosChk: TCheckBox
          Left = 16
          Top = 24
          Width = 177
          Height = 17
          Caption = 'Comprimir datos (recomendado)'
          Checked = True
          State = cbChecked
          TabOrder = 0
        end
        object CopyImagesChk: TCheckBox
          Left = 16
          Top = 48
          Width = 177
          Height = 17
          Caption = 'Copiar archivos de fotograf'#237'a'
          TabOrder = 1
          OnClick = EnableCopiarBtn
        end
      end
      object CopiarStatusBar: TStatusBar
        Left = 0
        Top = 370
        Width = 425
        Height = 19
        Panels = <>
        SimplePanel = True
      end
    end
    object pagRestaurar: TTabSheet
      Caption = '&Restaurar'
      ImageIndex = 1
      object RestaurarBtn: TButton
        Left = 8
        Top = 335
        Width = 409
        Height = 25
        Caption = 'Re&staurar'
        Enabled = False
        TabOrder = 0
        OnClick = acRestaurarExecute
      end
      object GroupBox2: TNewGroupBox
        Tag = 29
        Left = 8
        Top = 67
        Width = 409
        Height = 102
        Caption = 'Seleccione las tablas que desea restaurar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object RClientes: TCheckBox
          Left = 16
          Top = 24
          Width = 97
          Height = 17
          Caption = 'C&lientes'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = EnableRestaurarBtn
        end
        object RPeliculas: TCheckBox
          Left = 16
          Top = 72
          Width = 97
          Height = 17
          Caption = '&Pel'#237'culas'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = EnableRestaurarBtn
        end
        object RAlquiladas: TCheckBox
          Left = 208
          Top = 24
          Width = 161
          Height = 17
          Caption = 'P&el'#237'culas alquiladas'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = EnableRestaurarBtn
        end
        object RHistorial: TCheckBox
          Left = 208
          Top = 48
          Width = 161
          Height = 17
          Caption = 'Historial de alquileres'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          OnClick = EnableRestaurarBtn
        end
        object RIngresos: TCheckBox
          Left = 208
          Top = 72
          Width = 161
          Height = 17
          Caption = 'Ingresos'
          Enabled = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 4
          OnClick = EnableRestaurarBtn
        end
        object RDeudas: TCheckBox
          Left = 16
          Top = 48
          Width = 145
          Height = 17
          Caption = '&Deudas'
          TabOrder = 5
          OnClick = EnableRestaurarBtn
        end
      end
      object GroupBox5: TNewGroupBox
        Left = 8
        Top = 177
        Width = 409
        Height = 72
        Caption = 'Opciones'
        TabOrder = 2
        object ResAutoCopy: TCheckBox
          Tag = 31
          Left = 16
          Top = 24
          Width = 158
          Height = 17
          Caption = 'Res&taurar copia autom'#225'tica'
          TabOrder = 0
          OnClick = ResAutoCopyClick
        end
        object RestoreFotosChk: TCheckBox
          Left = 16
          Top = 47
          Width = 177
          Height = 17
          Caption = 'Restaurar archivos de fotograf'#237'a'
          TabOrder = 1
          OnClick = EnableRestaurarBtn
        end
      end
      object GroupBox6: TNewGroupBox
        Left = 8
        Top = 10
        Width = 409
        Height = 49
        Caption = '&Directorio fuente del respaldo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        object DirFont: TEdit
          Tag = 30
          Left = 8
          Top = 20
          Width = 361
          Height = 21
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnChange = EnableRestaurarBtn
        end
        object DirFontBtn: TButton
          Left = 376
          Top = 20
          Width = 25
          Height = 21
          Hint = 'Examinar...'
          Caption = '...'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = DirFontBtnClick
        end
      end
      object NewGroupBox2: TNewGroupBox
        Left = 8
        Top = 256
        Width = 409
        Height = 73
        Caption = 'Seleccione la manera en que los datos ser'#225'n  restaurados'
        TabOrder = 4
        object AgregarChk: TRadioButton
          Left = 16
          Top = 24
          Width = 153
          Height = 17
          Caption = 'Agregar (recomendado)'
          Checked = True
          TabOrder = 0
          TabStop = True
        end
        object AgregarActualizarChk: TRadioButton
          Left = 208
          Top = 24
          Width = 145
          Height = 17
          Caption = 'Agregar y actualizar'
          TabOrder = 2
        end
        object ActualizarChk: TRadioButton
          Left = 16
          Top = 48
          Width = 113
          Height = 17
          Caption = 'Actualizar'
          TabOrder = 1
        end
      end
      object RestaurarStatusBar: TStatusBar
        Left = 0
        Top = 370
        Width = 425
        Height = 19
        Panels = <>
        SimplePanel = True
      end
    end
    object pagInformacion: TTabSheet
      Caption = '&Informaci'#243'n'
      ImageIndex = 2
      object Bevel1: TBevel
        Left = 0
        Top = 154
        Width = 425
        Height = 3
        Align = alTop
      end
      object Bevel2: TBevel
        Left = 0
        Top = 273
        Width = 425
        Height = 3
        Align = alTop
      end
      object Label3: TStaticText
        Left = 0
        Top = 0
        Width = 425
        Height = 17
        Align = alTop
        Caption = 'Fechas de las ultimas copias:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object Label4: TStaticText
        Left = 0
        Top = 157
        Width = 425
        Height = 17
        Align = alTop
        Caption = 'Tablas copiadas en la ultima copia manual:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object Label5: TStaticText
        Left = 0
        Top = 137
        Width = 425
        Height = 17
        Align = alTop
        Alignment = taRightJustify
        Caption = '* Datos comprimidos'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object FechasLst: TListView
        Left = 0
        Top = 17
        Width = 425
        Height = 120
        Align = alTop
        Columns = <
          item
            Caption = 'Tipo '
            Width = 75
          end
          item
            Caption = 'Fecha'
            Width = 110
          end
          item
            Caption = 'Destino'
            Width = 190
          end
          item
            Width = 25
          end>
        ColumnClick = False
        Items.Data = {
          A50000000300000000000000FFFFFFFFFFFFFFFF0300000000000000064D616E
          75616C0546656368610744657374696E6F012A00000000FFFFFFFFFFFFFFFF02
          000000000000000A4175746F6DE1746963610546656368610C2E2E2E5C526573
          70616C646F00000000FFFFFFFFFFFFFFFF03000000000000000C526573746175
          72616369F36E054665636861064F726967656E012AFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFF}
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
      end
      object TblsList: TListBox
        Left = 0
        Top = 174
        Width = 425
        Height = 99
        Align = alTop
        ItemHeight = 13
        TabOrder = 1
      end
      object TblsRestList: TListBox
        Left = 0
        Top = 293
        Width = 425
        Height = 96
        Align = alClient
        ItemHeight = 13
        TabOrder = 5
      end
      object StaticText1: TStaticText
        Left = 0
        Top = 276
        Width = 425
        Height = 17
        Align = alTop
        Caption = 'Tablas restauradas la ultima vez:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
    end
  end
  object Ayuda: TButton
    Left = 353
    Top = 432
    Width = 75
    Height = 25
    Caption = 'Ayuda'
    TabOrder = 1
    OnClick = AyudaClick
  end
  object Button1: TButton
    Left = 273
    Top = 432
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object ActionList1: TActionList
    Left = 368
    Top = 328
    object ConfigCmd: TAction
      ShortCut = 24643
      OnExecute = ConfigCmdExecute
    end
  end
end
