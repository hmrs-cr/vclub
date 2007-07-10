object BorrarIngresosFrm: TBorrarIngresosFrm
  Left = 205
  Top = 140
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Borrar historial de ingresos'
  ClientHeight = 126
  ClientWidth = 213
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 0
    Top = 0
    Width = 199
    Height = 13
    Caption = '&Borrar historial de ingresos desde la fecha:'
  end
  object StaticText1: TLabel
    Left = -1
    Top = 48
    Width = 70
    Height = 13
    Caption = 'hasta la fecha:'
  end
  object Picker1: TDateTimePicker
    Left = 0
    Top = 18
    Width = 209
    Height = 21
    Date = 37662.790318634300000000
    Time = 37662.790318634300000000
    TabOrder = 0
  end
  object CancelarBtn: TButton
    Left = 136
    Top = 96
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    Default = True
    ModalResult = 2
    TabOrder = 1
  end
  object BorrarBtn: TButton
    Left = 56
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Borrar'
    TabOrder = 2
    OnClick = BorrarBtnClick
  end
  object Picker2: TDateTimePicker
    Left = 0
    Top = 66
    Width = 209
    Height = 21
    Date = 37662.790318634300000000
    Time = 37662.790318634300000000
    TabOrder = 3
  end
end
