object RespCompConfigFrm: TRespCompConfigFrm
  Left = 214
  Top = 154
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Configurar compresor de copias de respaldo'
  ClientHeight = 126
  ClientWidth = 316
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
  object Label1: TStaticText
    Left = 0
    Top = 0
    Width = 123
    Height = 17
    Caption = '&Compresor (compilador):'
    FocusControl = CompEdt
    TabOrder = 5
  end
  object Label2: TStaticText
    Left = 0
    Top = 48
    Width = 106
    Height = 17
    Caption = '&Linea de comandos:'
    FocusControl = CmdLineEdt
    TabOrder = 6
  end
  object CompEdt: TEdit
    Left = 0
    Top = 16
    Width = 281
    Height = 21
    TabOrder = 0
  end
  object Button1: TButton
    Left = 288
    Top = 16
    Width = 25
    Height = 21
    Caption = '...'
    TabOrder = 1
    OnClick = Button1Click
  end
  object CmdLineEdt: TEdit
    Left = 0
    Top = 64
    Width = 313
    Height = 21
    TabOrder = 2
  end
  object Button2: TButton
    Left = 240
    Top = 96
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 4
  end
  object Button3: TButton
    Left = 152
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 3
  end
  object OpenDlg: TOpenDialog
    Filter = 
      'Archivos ejecutables (*.exe, *.e32)|*.exe;*.e32|Todos los archiv' +
      'os (*.*)|*.*'
    Left = 112
    Top = 96
  end
end
