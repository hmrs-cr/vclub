object AgregarPeliculasFrm: TAgregarPeliculasFrm
  Tag = 26
  Left = 369
  Top = 279
  BorderStyle = bsToolWindow
  BorderWidth = 8
  ClientHeight = 172
  ClientWidth = 291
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
    Left = 206
    Top = 1
    Width = 83
    Height = 25
    Caption = 'Agregar'
    Default = True
    TabOrder = 0
    OnClick = AgregarBtnClick
  end
  object Button3: TButton
    Left = 206
    Top = 33
    Width = 83
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 1
    OnClick = Button3Click
  end
  object NewGroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 201
    Height = 89
    Caption = 'Seleccione la pelicula'
    TabOrder = 2
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 92
      Height = 13
      Caption = '&C'#243'digo de pel'#237'cula:'
      FocusControl = CodigoPelicula
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object BuscarPeliculaBtn: TButton
      Left = 162
      Top = 40
      Width = 21
      Height = 21
      Hint = 'Buscar pelicula'
      Caption = '...'
      TabOrder = 0
      OnClick = BuscarPeliculaBtnClick
    end
    object CodigoPelicula: TEdit
      Left = 16
      Top = 40
      Width = 145
      Height = 21
      Hint = 'Escriba aqu'#237' el c'#243'digo de la pel'#237'cula que el cliente desea'
      TabOrder = 1
      OnKeyDown = CodigoPeliculaKeyDown
    end
  end
  object Preguntar: TCheckBox
    Left = 0
    Top = 152
    Width = 161
    Height = 17
    Hint = 
      '|Indiqua si se debe pedir o no confirmaci'#243'n al agregar una pel'#237'c' +
      'ula'
    Caption = '&Preguntar antes de agregar.'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 96
    Width = 201
    Height = 49
    Caption = 'Fecha devoluci'#243'n'
    TabOrder = 4
    object Button1: TButton
      Left = 162
      Top = 20
      Width = 21
      Height = 21
      Hint = 'Calcular fecha autom'#225'ticamente'
      Caption = '<<'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Devolucion: TDateTimePicker
      Left = 16
      Top = 20
      Width = 145
      Height = 21
      Hint = 
        'Seleccione la fecha en la que el cliente debe regresar la pel'#237'cu' +
        'la'
      Date = 37401.450352777800000000
      Time = 37401.450352777800000000
      TabOrder = 1
    end
  end
end
