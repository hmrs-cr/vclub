object SeleccionarFechaFrm: TSeleccionarFechaFrm
  Left = 192
  Top = 136
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Seleccionar fecha'
  ClientHeight = 179
  ClientWidth = 303
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = 0
    Width = 217
    Height = 177
    Caption = 'Seleccione la fecha'
    TabOrder = 0
    object MonthCalendar1: TMonthCalendar
      Left = 8
      Top = 16
      Width = 197
      Height = 154
      Date = 38063.672548819440000000
      TabOrder = 0
    end
  end
  object Button1: TButton
    Left = 227
    Top = 7
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 227
    Top = 39
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
end
