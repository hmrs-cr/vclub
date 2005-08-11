object FormatosFrm: TFormatosFrm
  Left = 233
  Top = 73
  ActiveControl = AceptarBtn
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Editar formatos y multas'
  ClientHeight = 312
  ClientWidth = 330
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
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 1
    Top = 0
    Width = 329
    Height = 41
    AutoSize = False
    Caption = 
      'Puede especificar los formatos de pel'#237'cula que usted quiera (VHS' +
      ', DVD, VCD, BETA, etc) y asignarle una multa diferente a cada un' +
      'o que se cobrar'#225' por d'#237'a de retraso.'
    Transparent = True
    WordWrap = True
  end
  object Label1: TLabel
    Left = 0
    Top = 208
    Width = 329
    Height = 33
    AutoSize = False
    Caption = 
      'Si por alg'#250'n motivo no se puede establecer la multa de la pel'#237'cu' +
      'la de acuerdo a su formato entonces se usa el valor de multa por' +
      ' defecto.'
    Transparent = True
    WordWrap = True
  end
  object Bevel1: TBevel
    Left = 1
    Top = 46
    Width = 328
    Height = 30
  end
  object Bevel2: TBevel
    Left = 2
    Top = 270
    Width = 328
    Height = 11
    Shape = bsTopLine
  end
  object Label8: TStaticText
    Left = 0
    Top = 240
    Width = 111
    Height = 17
    Caption = 'M&ulta por de defecto:'
    FocusControl = Multa4defectoEdt
    TabOrder = 4
  end
  object DBNavigator1: TDBNavigator
    Left = 4
    Top = 49
    Width = 96
    Height = 25
    DataSource = Modulo.dsFormatos
    VisibleButtons = [nbPrior, nbNext, nbInsert, nbDelete]
    Flat = True
    Hints.Strings = (
      ''
      'Formato anterior'
      'Formato siguiente'
      ''
      'Nuevo formato'
      'Borrar formato')
    ConfirmDelete = False
    TabOrder = 0
  end
  object FormatosGrid: THMDBGrid
    Left = 0
    Top = 80
    Width = 329
    Height = 124
    DataSource = Modulo.dsFormatos
    Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Formato'
        Width = 173
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Multa'
        Title.Caption = 'Multa por d'#237'a de retraso'
        Width = 128
        Visible = True
      end>
  end
  object StaticText1: TStaticText
    Left = 112
    Top = 240
    Width = 8
    Height = 17
    Caption = '*'
    TabOrder = 2
  end
  object Multa4defectoEdt: TEdit
    Left = 128
    Top = 240
    Width = 81
    Height = 21
    TabOrder = 3
  end
  object AceptarBtn: TButton
    Left = 84
    Top = 281
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 5
  end
  object CancelarBtn: TButton
    Left = 170
    Top = 281
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 6
  end
end
