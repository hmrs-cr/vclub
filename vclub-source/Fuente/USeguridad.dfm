object SeguridadFrm: TSeguridadFrm
  Left = 315
  Top = 121
  BorderStyle = bsDialog
  BorderWidth = 8
  Caption = 'Opciones de seguridad'
  ClientHeight = 398
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 330
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 330
    Top = 32
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    ModalResult = 2
    TabOrder = 2
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 313
    Height = 393
    ActivePage = TabSheet1
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Opciones'
      object NewGroupBox1: TNewGroupBox
        Left = 8
        Top = 175
        Width = 289
        Height = 170
        Caption = 'Cambiar clave'
        TabOrder = 2
        object Label3: TStaticText
          Left = 16
          Top = 120
          Width = 119
          Height = 17
          Caption = 'Con&firmar nueva clave:'
          FocusControl = ConfirmarEdt
          TabOrder = 2
        end
        object Label2: TStaticText
          Left = 16
          Top = 72
          Width = 74
          Height = 17
          Caption = '&Nueva clave:'
          FocusControl = NuevaEdt
          TabOrder = 3
        end
        object ConfirmarEdt: TEdit
          Left = 16
          Top = 138
          Width = 177
          Height = 21
          PasswordChar = '*'
          TabOrder = 1
        end
        object NuevaEdt: TEdit
          Left = 16
          Top = 89
          Width = 177
          Height = 21
          PasswordChar = '*'
          TabOrder = 0
        end
        object StaticText4: TStaticText
          Left = 16
          Top = 24
          Width = 257
          Height = 41
          AutoSize = False
          Caption = 
            'Si lo desea puede establecer una clave de administrador para evi' +
            'tar alteraci'#243'n malintencionada o accidental en los datos.'
          TabOrder = 4
        end
      end
      object NewGroupBox2: TNewGroupBox
        Left = 8
        Top = 8
        Width = 289
        Height = 73
        Caption = 'Al iniciar entrar en modo'
        TabOrder = 0
        object AdminChk: TRadioButton
          Left = 16
          Top = 24
          Width = 113
          Height = 17
          Caption = '&Administrador'
          TabOrder = 0
        end
        object OperadorChk: TRadioButton
          Left = 16
          Top = 48
          Width = 113
          Height = 17
          Caption = '&Operador'
          TabOrder = 1
        end
      end
      object SolicitarClaveChk: TCheckBox
        Left = 8
        Top = 133
        Width = 209
        Height = 17
        Caption = '&Solicitar clave al iniciar'
        TabOrder = 1
      end
      object StaticText3: TStaticText
        Left = 8
        Top = 88
        Width = 289
        Height = 41
        AutoSize = False
        Caption = 
          'Si marca esta casilla la clave de administrador ser'#225' solicitada ' +
          'al ingresar al programa. Si olvida o pierde la clave no podr'#225' us' +
          'ar el programa.'
        TabOrder = 3
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Politicas de seguridad'
      ImageIndex = 1
      object PageControl2: TPageControl
        Left = 0
        Top = 0
        Width = 305
        Height = 365
        ActivePage = TabSheet5
        Align = alClient
        TabOrder = 0
        object TabSheet5: TTabSheet
          Caption = 'Varios'
          ImageIndex = 2
          object StaticText1: TStaticText
            Left = 8
            Top = 8
            Width = 281
            Height = 41
            AutoSize = False
            Caption = 'Marque las opciones que pueden ser realizadas por el operador:'
            TabOrder = 0
          end
          object DoBackupChk: TCheckBox
            Left = 32
            Top = 48
            Width = 257
            Height = 17
            Caption = 'Hacer copias de seguridad.'
            TabOrder = 1
          end
          object RestoreBackupChk: TCheckBox
            Left = 32
            Top = 72
            Width = 257
            Height = 17
            Caption = 'Restaurar copias de seguridad.'
            TabOrder = 2
          end
          object AddDeudasChk: TCheckBox
            Left = 32
            Top = 96
            Width = 257
            Height = 17
            Caption = 'Agregar deudas de clientes.'
            TabOrder = 3
          end
          object DelDeudasChk: TCheckBox
            Left = 32
            Top = 120
            Width = 249
            Height = 17
            Caption = 'Eliminar deudas de clientes.'
            TabOrder = 4
          end
          object ModOpChk: TCheckBox
            Left = 32
            Top = 144
            Width = 249
            Height = 17
            Caption = 'Modificar opciones del programa'
            TabOrder = 5
          end
          object NewGroupBox5: TNewGroupBox
            Left = 8
            Top = 216
            Width = 281
            Height = 105
            TabOrder = 6
            object EncryptDBChk: TCheckBox
              Left = 8
              Top = 0
              Width = 137
              Height = 17
              Caption = 'Encriptar base de datos'
              TabOrder = 0
              OnClick = EncryptDBChkClick
            end
            object StaticText2: TStaticText
              Left = 8
              Top = 24
              Width = 265
              Height = 41
              AutoSize = False
              Caption = 
                'Escriba la palabra clave para encriptar la base de datos. No es ' +
                'necesario que la recuerde al menos que desee abrir la base de da' +
                'tos con otros programas.'
              TabOrder = 1
            end
            object DBPdxPasswordEdt: TEdit
              Left = 8
              Top = 72
              Width = 265
              Height = 21
              MaxLength = 15
              PasswordChar = '*'
              TabOrder = 2
            end
          end
          object OpModificaFechaDevolucionChk: TCheckBox
            Left = 32
            Top = 168
            Width = 257
            Height = 17
            Caption = 'Modificar la fecha de devoluci'#243'n de las pel'#237'culas'
            TabOrder = 7
          end
        end
        object TabSheet3: TTabSheet
          Caption = 'Datos de clientes'
          object NewGroupBox3: TNewGroupBox
            Left = 8
            Top = 56
            Width = 282
            Height = 265
            Caption = 'Permitir al operador modificar los siguientes datos'
            TabOrder = 2
            object ClientesFieldList: TListView
              Left = 8
              Top = 24
              Width = 265
              Height = 233
              Checkboxes = True
              Columns = <
                item
                  Width = 210
                end>
              ReadOnly = True
              ShowColumnHeaders = False
              TabOrder = 0
              ViewStyle = vsReport
            end
          end
          object OpAddClientesChk: TCheckBox
            Left = 8
            Top = 8
            Width = 281
            Height = 17
            Caption = 'Permitir al operador agregar nuevos clientes'
            TabOrder = 0
          end
          object OpDelClientesChk: TCheckBox
            Left = 8
            Top = 32
            Width = 281
            Height = 17
            Caption = 'Permitir al operador eliminar clientes'
            TabOrder = 1
          end
        end
        object TabSheet4: TTabSheet
          Caption = 'Datos de pel'#237'culas'
          ImageIndex = 1
          object OpAddPelisChk: TCheckBox
            Left = 8
            Top = 8
            Width = 281
            Height = 17
            Caption = 'Permitir al operador agregar nuevas pel'#237'culas'
            TabOrder = 0
          end
          object OpDelPelisChk: TCheckBox
            Left = 8
            Top = 32
            Width = 281
            Height = 17
            Caption = 'Permitir al operador eliminar pel'#237'culas'
            TabOrder = 1
          end
          object NewGroupBox4: TNewGroupBox
            Left = 8
            Top = 56
            Width = 282
            Height = 265
            Caption = 'Permitir al operador modificar los siguientes datos'
            TabOrder = 2
            object PeliculasFieldList: TListView
              Left = 8
              Top = 24
              Width = 265
              Height = 233
              Checkboxes = True
              Columns = <
                item
                  Width = 210
                end>
              ReadOnly = True
              ShowColumnHeaders = False
              TabOrder = 0
              ViewStyle = vsReport
            end
          end
        end
      end
    end
  end
end
