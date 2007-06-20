object ClientesAdicionalFrm: TClientesAdicionalFrm
  Left = 93
  Top = 73
  BorderStyle = bsDialog
  BorderWidth = 8
  ClientHeight = 364
  ClientWidth = 658
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TNewGroupBox
    Left = 0
    Top = 0
    Width = 657
    Height = 225
    Caption = 'Personas autorizadas por el cliente'
    TabOrder = 0
    object Bevel1: TBevel
      Left = 8
      Top = 22
      Width = 641
      Height = 30
    end
    object DBGrid: THMDBGrid
      Left = 152
      Top = 55
      Width = 497
      Height = 162
      DataSource = Modulo.dsAutoriza
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'Nombre'
          Width = 199
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Cedula'
          Width = 102
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Relacion'
          Width = 153
          Visible = True
        end>
    end
    object DBNavigator1: TDBNavigator
      Left = 10
      Top = 25
      Width = 231
      Height = 25
      DataSource = Modulo.dsAutoriza
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost]
      Flat = True
      TabOrder = 1
    end
    object ClientesFotoPanel: TPanel
      Left = 8
      Top = 60
      Width = 137
      Height = 153
      Caption = 'SIN IMAGEN'
      TabOrder = 2
      object Foto: TImage
        Tag = 25
        Left = 1
        Top = 1
        Width = 135
        Height = 151
        Hint = 'Foto|Fotograf'#237'a del cliente. Doble click para agregar una imagen'
        Align = alClient
        PopupMenu = PopupMenu1
        Stretch = True
        OnDblClick = FotoDblClick
      end
    end
  end
  object Button1: TButton
    Left = 582
    Top = 333
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 494
    Top = 333
    Width = 75
    Height = 25
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = Button2Click
  end
  object NewGroupBox1: TNewGroupBox
    Left = 0
    Top = 232
    Width = 657
    Height = 89
    TabOrder = 3
    object StaticText1: TStaticText
      Left = 16
      Top = 16
      Width = 633
      Height = 49
      AutoSize = False
      Caption = 
        'Marque esta casilla si este cliente tiene deudas pendientes con ' +
        'usted. Esto har'#225' que el nombre del cliente se despliegue en colo' +
        'r rojo. Use el campo de notas para especificar que es lo que el ' +
        'cliente debe o tiene pendiente.'
      TabOrder = 0
    end
    object DBCheckBox1: TDBCheckBox
      Left = 16
      Top = 64
      Width = 273
      Height = 17
      Caption = 'Cliente altamente moroso'
      DataField = 'AltamenteMoroso'
      DataSource = Modulo.dsClientes
      TabOrder = 1
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object AbrirFotoDlg: TOpenPictureDialog
    Left = 8
    Top = 120
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 48
    Top = 120
    object Cargar1: TMenuItem
      Caption = 'Cargar'
      OnClick = FotoDblClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar1Click
    end
  end
end
