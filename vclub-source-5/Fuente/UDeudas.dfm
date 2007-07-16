object DeudasFrm: TDeudasFrm
  Left = 183
  Top = 131
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 322
  ClientWidth = 579
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar: TStatusBar
    Left = 0
    Top = 303
    Width = 579
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 577
    Height = 297
    ActivePage = DeudasSheet
    TabOrder = 1
    OnChange = PageControl1Change
    object DeudasSheet: TTabSheet
      Caption = 'Deudas pendientes'
      object NuevaBtn: TButton
        Left = 464
        Top = 202
        Width = 97
        Height = 25
        Hint = 'Se agrega una nueva deuda'
        Caption = '&Nueva deuda'
        TabOrder = 0
        OnClick = NuevaBtnClick
      end
      object EliminarBtn: TButton
        Left = 464
        Top = 236
        Width = 97
        Height = 25
        Hint = 'Se eliminan las deudas seleccionadas'
        Caption = 'E&liminar deudas'
        TabOrder = 1
        OnClick = EliminarBtnClick
      end
      object CancelarBtn: TButton
        Left = 464
        Top = 8
        Width = 97
        Height = 25
        Hint = 'El cliente paga las deudas seleccionadas'
        Caption = '&Cancelar deudas'
        Default = True
        TabOrder = 2
        OnClick = CancelarBtnClick
      end
      object CerrarBtn: TButton
        Left = 464
        Top = 72
        Width = 97
        Height = 25
        Cancel = True
        Caption = 'C&errar'
        ModalResult = 2
        TabOrder = 4
      end
      object DeudasGrid: THMDBGrid
        Left = 8
        Top = 4
        Width = 449
        Height = 257
        DataSource = dsDeudas
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 5
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnCellClick = DeudasGridCellClick
        OnDrawColumnCell = DeudasGridDrawColumnCell
        Columns = <
          item
            Expanded = False
            Width = 18
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Consepto'
            Title.Caption = 'Concepto'
            Width = 207
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Monto'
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
            Visible = True
          end>
      end
      object AbonoBtn: TButton
        Left = 464
        Top = 40
        Width = 97
        Height = 25
        Caption = 'Abonar a deudas'
        TabOrder = 3
        OnClick = AbonoBtnClick
      end
    end
    object PagosSheet: TTabSheet
      Caption = 'Pagos realizados'
      ImageIndex = 1
      object TotalPagosLbl: TLabel
        Left = 8
        Top = 248
        Width = 7
        Height = 16
        Caption = '*'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Button1: TButton
        Left = 464
        Top = 240
        Width = 97
        Height = 25
        Cancel = True
        Caption = 'C&errar'
        ModalResult = 2
        TabOrder = 0
      end
      object AlquiladasHerBar: TToolBar
        Left = 0
        Top = 0
        Width = 569
        Height = 28
        AutoSize = True
        BorderWidth = 1
        Flat = True
        Images = VC2MainForm.Imagenes
        TabOrder = 1
        Wrapable = False
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton1'
          ImageIndex = 1
          OnClick = ToolButton1Click
        end
        object ToolButton2: TToolButton
          Left = 23
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 5
          Style = tbsSeparator
        end
        object MostrarTodasChk: TCheckBox
          Left = 31
          Top = 0
          Width = 102
          Height = 22
          Caption = 'Filtrar por fecha:'
          TabOrder = 2
          OnClick = MostrarTodasChkClick
        end
        object PagosFecha1: TDateTimePicker
          Left = 133
          Top = 0
          Width = 100
          Height = 22
          Hint = 
            'Seleccione la fecha|Seleccione la fecha para las pel'#237'culas que d' +
            'esea ver'
          Date = 37402.458525463000000000
          Time = 37402.458525463000000000
          TabOrder = 0
          OnChange = PagosFecha1Change
        end
        object Label4: TLabel
          Left = 233
          Top = 0
          Width = 12
          Height = 13
          Caption = ' a '
        end
        object PagosFecha2: TDateTimePicker
          Left = 249
          Top = 0
          Width = 100
          Height = 22
          Hint = 
            'Seleccione la fecha|Seleccione la fecha para las pel'#237'culas que d' +
            'esea ver'
          Date = 37402.458525463000000000
          Time = 37402.458525463000000000
          TabOrder = 1
          OnChange = PagosFecha1Change
        end
        object ToolButton32: TToolButton
          Left = 349
          Top = 0
          Width = 8
          Caption = 'ToolButton32'
          ImageIndex = 4
          Style = tbsSeparator
        end
        object ToolButton6: TToolButton
          Left = 357
          Top = 0
          Hint = 'Mostrar solo una fecha'
          Caption = 'ToolButton6'
          ImageIndex = 3
          OnClick = ToolButton6Click
        end
        object ToolButton35: TToolButton
          Left = 380
          Top = 0
          Width = 8
          Caption = 'ToolButton35'
          ImageIndex = 4
          Style = tbsSeparator
        end
      end
      object PagosGrid: THMDBGrid
        Left = 8
        Top = 28
        Width = 553
        Height = 205
        DataSource = dsPagos
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 2
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        Columns = <
          item
            Expanded = False
            FieldName = 'Consepto'
            Title.Caption = 'Concepto'
            Width = 269
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Fecha'
            Width = 81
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
            Width = 71
            Visible = True
          end>
      end
    end
  end
  object qryDeudas: TZQuery
    Connection = Modulo.DBConnection
    SQL.Strings = (
      'SELECT * FROM Deudas WHERE ClienteId = :Carned  '
      'ORDER BY Fecha DESC, Hora DESC')
    Params = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
      end>
    DataSource = Modulo.dsClientes
    Left = 56
    Top = 96
    ParamData = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
      end>
    object qryDeudasFecha: TDateField
      FieldName = 'Fecha'
      Origin = 'VCLUBDB."Deudas.DB".Fecha'
    end
    object qryDeudasHora: TTimeField
      FieldName = 'Hora'
      Origin = 'VCLUBDB."Deudas.DB".Hora'
    end
    object qryDeudasClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = 'VCLUBDB."Deudas.DB".ClienteId'
      Size = 16
    end
    object qryDeudasMonto: TFloatField
      FieldName = 'Monto'
      Origin = 'VCLUBDB."Deudas.DB".Monto'
      currency = True
    end
    object qryDeudasConsepto: TStringField
      FieldName = 'Consepto'
      Origin = 'VCLUBDB."Deudas.DB".Consepto'
      Size = 48
    end
    object qryDeudasSelected: TBooleanField
      FieldName = 'Selected'
      Origin = 'VCLUBDB."Deudas.DB".Selected'
    end
    object qryDeudasId: TIntegerField
      FieldName = 'Id'
    end
  end
  object dsDeudas: TDataSource
    DataSet = qryDeudas
    Left = 24
    Top = 96
  end
  object qryPagos: TZQuery
    Connection = Modulo.DBConnection
    AfterOpen = qryPagosAfterOpen
    OnFilterRecord = qryPagosFilterRecord
    SQL.Strings = (
      'SELECT Fecha, Hora, Ingreso, Consepto FROM Conta'
      'WHERE CarnedCliente = :Carned ORDER BY Fecha DESC, Hora DESC'
      '')
    Params = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
        Size = 17
      end>
    DataSource = Modulo.dsClientes
    Left = 56
    Top = 128
    ParamData = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
        Size = 17
      end>
    object qryPagosFecha: TDateField
      FieldName = 'Fecha'
      Origin = 'VCLUBDB."Conta.DB".Fecha'
    end
    object qryPagosHora: TTimeField
      FieldName = 'Hora'
      Origin = 'VCLUBDB."Conta.DB".Hora'
    end
    object qryPagosIngreso: TFloatField
      FieldName = 'Ingreso'
      Origin = 'VCLUBDB."Conta.DB".Ingreso'
      currency = True
    end
    object qryPagosConsepto: TStringField
      FieldName = 'Consepto'
      Origin = 'VCLUBDB."Conta.DB".Consepto'
      Size = 48
    end
  end
  object dsPagos: TDataSource
    DataSet = qryPagos
    Left = 24
    Top = 128
  end
end
