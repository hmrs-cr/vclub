object EditChartFrm: TEditChartFrm
  Left = 282
  Top = 176
  BorderStyle = bsDialog
  Caption = '*'
  ClientHeight = 396
  ClientWidth = 510
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 250
    Top = 360
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object Button2: TButton
    Left = 426
    Top = 360
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 494
    Height = 345
    ActivePage = TabSheet1
    TabOrder = 2
    object TabSheet1: TTabSheet
      Caption = 'Fondo'
      object GroupBox1: TGroupBox
        Left = 8
        Top = 216
        Width = 465
        Height = 97
        Caption = 'Color de fondo'
        TabOrder = 0
        object BackColorShape: TShape
          Left = 24
          Top = 56
          Width = 25
          Height = 25
        end
        object ColorPanelShape: TShape
          Left = 184
          Top = 56
          Width = 25
          Height = 25
        end
        object BackColorBtn: TButton
          Left = 56
          Top = 56
          Width = 89
          Height = 25
          Caption = 'Seleccionar'
          TabOrder = 0
          OnClick = BackColorBtnClick
        end
        object BackColorTransChk: TCheckBox
          Left = 24
          Top = 24
          Width = 97
          Height = 17
          Caption = 'Transparente'
          TabOrder = 1
        end
        object ColorPanelBtn: TButton
          Left = 216
          Top = 56
          Width = 89
          Height = 25
          Caption = 'Seleccionar'
          TabOrder = 2
          OnClick = ColorPanelBtnClick
        end
      end
      object Gradiente: TGroupBox
        Left = 248
        Top = 16
        Width = 225
        Height = 193
        Caption = 'Gradiente'
        TabOrder = 1
        object StartColorShape: TShape
          Left = 16
          Top = 40
          Width = 25
          Height = 25
        end
        object EndColorShape: TShape
          Left = 16
          Top = 72
          Width = 25
          Height = 25
        end
        object Label1: TLabel
          Left = 16
          Top = 112
          Width = 57
          Height = 13
          Caption = 'Orientaci'#243'n:'
        end
        object StartColorBtn: TButton
          Left = 48
          Top = 40
          Width = 89
          Height = 25
          Caption = 'Color de inicio'
          TabOrder = 0
          OnClick = StartColorBtnClick
        end
        object EndColorBtn: TButton
          Left = 48
          Top = 72
          Width = 89
          Height = 25
          Caption = 'Color de fin'
          TabOrder = 1
          OnClick = EndColorBtnClick
        end
        object GradDirCombo: TComboBox
          Left = 16
          Top = 128
          Width = 193
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 2
          Items.Strings = (
            'De arriba hacia abajo'
            'De abajo hacia arriba'
            'De izquierda a dercha'
            'De derecha a izquierda'
            'Desde el centro'
            'Desde arriba hacia la derecha'
            'Desde abajo hacia la derecha')
        end
        object GradVisibleChk: TCheckBox
          Left = 16
          Top = 160
          Width = 97
          Height = 17
          Caption = 'Visible'
          TabOrder = 3
        end
      end
      object GroupBox2: TGroupBox
        Left = 8
        Top = 16
        Width = 233
        Height = 193
        Caption = 'Imagen de fondo'
        TabOrder = 2
        object Label2: TLabel
          Left = 136
          Top = 28
          Width = 30
          Height = 13
          Caption = 'Modo:'
        end
        object LoadImgBtn: TButton
          Left = 8
          Top = 160
          Width = 121
          Height = 25
          Caption = 'Cargar'
          TabOrder = 0
          OnClick = LoadImgBtnClick
        end
        object Panel1: TPanel
          Left = 8
          Top = 24
          Width = 121
          Height = 121
          BevelOuter = bvLowered
          TabOrder = 1
          object BckImage: TImage
            Left = 1
            Top = 1
            Width = 119
            Height = 119
            Align = alClient
            Stretch = True
            OnDblClick = BckImageDblClick
          end
        end
        object BackImageInsidaChk: TCheckBox
          Left = 136
          Top = 72
          Width = 89
          Height = 17
          Caption = 'Adentro'
          TabOrder = 2
        end
        object BackImageModeCombo: TComboBox
          Left = 136
          Top = 44
          Width = 89
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 3
          Items.Strings = (
            'Estirado'
            'Cascada'
            'Centrada')
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'T'#237'tulos'
      ImageIndex = 1
      object GroupBox3: TGroupBox
        Left = 288
        Top = 16
        Width = 193
        Height = 105
        Caption = 'T'#237'tulo prinsipal'
        TabOrder = 0
        object MainTitLbl: TLabel
          Left = 8
          Top = 32
          Width = 33
          Height = 13
          Caption = 'Fuente'
        end
        object Label3: TLabel
          Left = 8
          Top = 72
          Width = 52
          Height = 13
          Caption = 'Alineaci'#243'n:'
        end
        object Button5: TButton
          Left = 72
          Top = 32
          Width = 75
          Height = 25
          Caption = 'Selecionar'
          TabOrder = 0
          OnClick = Button5Click
        end
        object MainTitleAlignCombo: TComboBox
          Left = 72
          Top = 72
          Width = 113
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 1
          Items.Strings = (
            'Izquierda'
            'Derecha'
            'Centro')
        end
      end
      object GroupBox4: TGroupBox
        Left = 8
        Top = 16
        Width = 265
        Height = 137
        Caption = 'T'#237'tulo inferior (nota al pie)'
        TabOrder = 1
        object FooterFontLbl: TLabel
          Left = 16
          Top = 96
          Width = 33
          Height = 13
          Caption = 'Fuente'
        end
        object Button6: TButton
          Left = 80
          Top = 96
          Width = 75
          Height = 25
          Caption = 'Selecionar'
          TabOrder = 0
          OnClick = Button6Click
        end
        object FooterEdt: TMemo
          Left = 16
          Top = 24
          Width = 233
          Height = 65
          Lines.Strings = (
            'FooterEdt')
          TabOrder = 1
        end
      end
      object GroupBox5: TGroupBox
        Left = 8
        Top = 168
        Width = 265
        Height = 137
        Caption = 'T'#237'tulo eje iquierdo'
        TabOrder = 2
        object LeftAxisFontLbl: TLabel
          Left = 16
          Top = 104
          Width = 33
          Height = 13
          Caption = 'Fuente'
        end
        object Button7: TButton
          Left = 80
          Top = 96
          Width = 75
          Height = 25
          Caption = 'Selecionar'
          TabOrder = 0
          OnClick = Button7Click
        end
        object LeftAxisEdt: TMemo
          Left = 16
          Top = 24
          Width = 233
          Height = 65
          Lines.Strings = (
            'FooterEdt')
          TabOrder = 1
        end
      end
    end
  end
  object Button3: TButton
    Left = 336
    Top = 360
    Width = 75
    Height = 25
    Caption = 'Applicar'
    TabOrder = 3
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 8
    Top = 360
    Width = 89
    Height = 25
    Caption = 'Predeterminado'
    TabOrder = 4
  end
  object OpenPictureDialog: TOpenPictureDialog
    Left = 404
    Top = 264
  end
end
