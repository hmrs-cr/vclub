object DuplicateEntryFrm: TDuplicateEntryFrm
  Left = 232
  Top = 122
  BorderStyle = bsDialog
  Caption = 'Nombre o c'#233'dula duplicado'
  ClientHeight = 244
  ClientWidth = 460
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 441
    Height = 41
    AutoSize = False
    Caption = 
      'Se ha econtrado uno o mas clientes con %s similar. Si desea agre' +
      'gar el cliente con el  %s duplicado precione Agregar cliente, si' +
      ' desea cambiar el n'#250'mero de cedula precione Cancelar'
    WordWrap = True
  end
  object HMDBGrid1: THMDBGrid
    Left = 8
    Top = 56
    Width = 441
    Height = 137
    DataSource = DataSource1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Carned'
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nombre'
        Width = 208
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Cedula'
        Width = 94
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 376
    Top = 208
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 1
  end
  object Button2: TButton
    Left = 280
    Top = 208
    Width = 83
    Height = 25
    Caption = 'Agregar cliente'
    Default = True
    ModalResult = 1
    TabOrder = 2
  end
  object Query: TZQuery
    Connection = Modulo.DBConnection
    OnFilterRecord = QueryFilterRecord
    SQL.Strings = (
      'SELECT Carned, Nombre, Cedula FROM Clientes WHERE %s="%s"')
    Params = <>
    Left = 8
    Top = 200
    object QueryCarned: TStringField
      DisplayWidth = 16
      FieldName = 'Carned'
      Size = 16
    end
    object QueryNombre: TStringField
      FieldName = 'Nombre'
      Size = 64
    end
    object QueryCedula: TStringField
      FieldName = 'Cedula'
      Size = 32
    end
  end
  object DataSource1: TDataSource
    DataSet = Query
    Left = 40
    Top = 200
  end
end
