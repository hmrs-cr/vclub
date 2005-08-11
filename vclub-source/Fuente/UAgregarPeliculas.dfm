object AgregarPeliculasFrm: TAgregarPeliculasFrm
  Tag = 26
  Left = 166
  Top = 173
  BorderStyle = bsToolWindow
  BorderWidth = 8
  ClientHeight = 139
  ClientWidth = 310
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  ShowHint = True
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object AgregarBtn: TButton
    Left = 222
    Top = 1
    Width = 83
    Height = 25
    Caption = 'Agregar'
    Default = True
    TabOrder = 0
    OnClick = AgregarBtnClick
  end
  object Button3: TButton
    Left = 222
    Top = 33
    Width = 83
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 1
    OnClick = Button3Click
  end
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = 0
    Width = 209
    Height = 137
    Caption = 'Seleccione la pelicula'
    TabOrder = 2
    object Label1: TStaticText
      Left = 8
      Top = 16
      Width = 102
      Height = 17
      Caption = '&C'#243'digo de pel'#237'cula:'
      FocusControl = CodigoPelicula
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Label2: TStaticText
      Left = 8
      Top = 64
      Width = 98
      Height = 17
      Caption = '&Fecha devoluci'#243'n:'
      FocusControl = Devolucion
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Button1: TButton
      Left = 178
      Top = 80
      Width = 17
      Height = 21
      Hint = 'Calcular fecha autom'#225'ticamente'
      Caption = '<<'
      TabOrder = 0
      OnClick = Button1Click
    end
    object BuscarPeliculaBtn: TButton
      Left = 178
      Top = 32
      Width = 17
      Height = 21
      Hint = 'Buscar pelicula'
      Caption = '...'
      TabOrder = 1
      OnClick = BuscarPeliculaBtnClick
    end
    object CodigoPelicula: TEdit
      Left = 8
      Top = 32
      Width = 168
      Height = 21
      Hint = 'Escriba aqu'#237' el c'#243'digo de la pel'#237'cula que el cliente desea'
      TabOrder = 2
      OnKeyDown = CodigoPeliculaKeyDown
    end
    object Devolucion: TDateTimePicker
      Left = 8
      Top = 80
      Width = 168
      Height = 21
      Hint = 
        'Seleccione la fecha en la que el cliente debe regresar la pel'#237'cu' +
        'la'
      CalAlignment = dtaLeft
      Date = 37401.4503527778
      Time = 37401.4503527778
      DateFormat = dfShort
      DateMode = dmComboBox
      Kind = dtkDate
      ParseInput = False
      TabOrder = 3
    end
    object Preguntar: TCheckBox
      Left = 8
      Top = 112
      Width = 161
      Height = 17
      Hint = 
        '|Indiqua si se debe pedir o no confirmaci'#243'n al agregar una pel'#237'c' +
        'ula'
      Caption = '&Preguntar antes de agregar.'
      Checked = True
      State = cbChecked
      TabOrder = 4
    end
  end
end
