object Modulo: TModulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 120
  Top = 57
  Height = 681
  Width = 904
  object tblClientes: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterScroll = tblClientesAfterScroll
    OnCalcFields = tblClientesCalcFields
    OnFilterRecord = tblClientesFilterRecord
    BeforeInsert = NoOpenIfNoIsAdmin
    AfterInsert = tblClientesAfterInsert
    BeforeEdit = tblClientesBeforeEdit
    BeforePost = tblClientesBeforePost
    AfterPost = tblClientesAfterPost
    AfterCancel = UpdateLockFields
    BeforeDelete = tblClientesBeforeDelete
    AfterDelete = GuardarCambios
    OnPostError = tblClientesPostError
    OnNewRecord = tblClientesNewRecord
    TableName = 'Clientes'
    Properties.Strings = (
      'KeyFields=Carned')
    Left = 132
    Top = 80
    object tblClientesCarned: TStringField
      Tag = 1
      DisplayLabel = 'Carnet'
      FieldName = 'Carned'
      Size = 16
    end
    object tblClientesNombre: TStringField
      Tag = 1
      FieldName = 'Nombre'
      Size = 64
    end
    object tblClientesDireccion: TStringField
      Tag = 1
      DisplayLabel = 'Direcci'#243'n'
      FieldName = 'Direccion'
      Size = 128
    end
    object tblClientesTelefono: TStringField
      Tag = 1
      DisplayLabel = 'Tel'#233'fono'
      FieldName = 'Telefono'
      Size = 64
    end
    object tblClientesCedula: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero de identificaci'#243'n'
      FieldName = 'Cedula'
      Size = 32
    end
    object tblClientesEMail: TStringField
      Tag = 1
      DisplayLabel = 'E-Mail'
      FieldName = 'EMail'
      Size = 64
    end
    object tblClientesNacimiento: TDateField
      Tag = 1
      DisplayLabel = 'Fecha de nacimiento'
      FieldName = 'Nacimiento'
    end
    object tblClientesAltamenteMoroso: TBooleanField
      DisplayLabel = 'Altamente Moroso'
      FieldName = 'AltamenteMoroso'
    end
    object tblClientesCortesiaCount: TSmallintField
      DisplayLabel = '-'
      FieldName = 'CortesiaCount'
    end
    object tblClientesAnuladasCount: TSmallintField
      DisplayLabel = '-'
      FieldName = 'AnuladasCount'
    end
    object tblClientesNotas: TMemoField
      FieldName = 'Notas'
      BlobType = ftMemo
    end
    object tblClientesFoto: TStringField
      FieldKind = fkCalculated
      FieldName = 'Foto'
      Size = 255
      Calculated = True
    end
  end
  object dsClientes: TDataSource
    DataSet = tblClientes
    Left = 188
    Top = 80
  end
  object tblPeliculas: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterScroll = tblPeliculasAfterScroll
    OnCalcFields = tblPeliculasCalcFields
    OnFilterRecord = tblPeliculasFilterRecord
    BeforeInsert = NoOpenIfNoIsAdmin
    AfterInsert = tblPeliculasAfterInsert
    BeforeEdit = tblPeliculasBeforeEdit
    BeforePost = tblPeliculasBeforePost
    AfterPost = tblPeliculasAfterPost
    AfterCancel = UpdateLockFields
    BeforeDelete = tblPeliculasBeforeDelete
    AfterDelete = GuardarCambios
    OnPostError = tblPeliculasPostError
    TableName = 'Peliculas'
    Properties.Strings = (
      'KeyFields=Codigo')
    Left = 592
    Top = 72
    object tblPeliculasCodigo: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'Codigo'
      Size = 16
    end
    object tblPeliculasTitulo: TStringField
      Tag = 1
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'Titulo'
      Size = 64
    end
    object tblPeliculasGenero: TStringField
      Tag = 1
      FieldName = 'Genero'
      Size = 16
    end
    object tblPeliculasFormato: TStringField
      Tag = 1
      FieldName = 'Formato'
      Size = 8
    end
    object tblPeliculasDuracion: TStringField
      DisplayLabel = 'Duraci'#243'n'
      FieldName = 'Duracion'
      Size = 8
    end
    object tblPeliculasPrecio: TFloatField
      Tag = 1
      FieldName = 'Precio'
      currency = True
    end
    object tblPeliculasCopias: TSmallintField
      FieldName = 'Copias'
      OnChange = tblPeliculasCopiasChange
    end
    object tblPeliculasDisponible: TSmallintField
      FieldName = 'Disponible'
    end
    object tblPeliculasAno: TStringField
      Tag = 1
      DisplayLabel = 'A'#241'o'
      FieldName = 'Ano'
      Size = 8
    end
    object tblPeliculasActorPrincipal: TStringField
      Tag = 1
      DisplayLabel = 'Actor principal'
      FieldName = 'Actor'
      Size = 32
    end
    object tblPeliculasDirector: TStringField
      Tag = 1
      FieldName = 'Director'
      Size = 32
    end
    object tblPeliculasNotas: TMemoField
      FieldName = 'Notas'
      BlobType = ftMemo
    end
    object tblPeliculasFoto: TStringField
      FieldKind = fkCalculated
      FieldName = 'Foto'
      Size = 255
      Calculated = True
    end
  end
  object dsPeliculas: TDataSource
    DataSet = tblPeliculas
    Left = 656
    Top = 72
  end
  object tblAlquiladas: TZTable
    Connection = DBConnection
    AutoCalcFields = False
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    TableName = 'Alquiladas'
    Left = 368
    Top = 272
  end
  object dsAlquiladas: TDataSource
    DataSet = qryAlquiladas
    Left = 400
    Top = 328
  end
  object tblConta: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    Filtered = True
    TableName = 'Conta'
    Left = 368
    Top = 160
  end
  object dsMorosos: TDataSource
    DataSet = qryMorosos
    Left = 184
    Top = 399
  end
  object qryMorosos: TZQuery
    Connection = DBConnection
    BeforeOpen = qryMorososBeforeOpen
    Filtered = True
    SQL.Strings = (
      
        'SELECT DISTINCT ClienteId, Nombre FROM Alquiladas, Clientes WHER' +
        'E '
      
        'Devolucion < '#39'2007-07-02'#39'  AND ClienteId = Carned ORDER BY Clien' +
        'teId')
    Params = <>
    Properties.Strings = (
      'KeyFields=ClienteId')
    Left = 120
    Top = 400
    object qryMorososClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryMorososNombre: TStringField
      FieldName = 'Nombre'
      Size = 64
    end
  end
  object dsConta: TDataSource
    DataSet = qryConta
    Left = 392
    Top = 208
  end
  object tblAutoriza: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    TableName = 'Autoriza'
    MasterFields = 'Carned'
    MasterSource = dsClientes
    Left = 161
    Top = 163
  end
  object dsAutoriza: TDataSource
    DataSet = qryAutoriza
    Left = 185
    Top = 216
  end
  object tblVistas: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    TableName = 'Vistas'
    Left = 104
    Top = 592
  end
  object qryAlquiladasClientes: TZQuery
    Connection = DBConnection
    SortedFields = 'Fecha'
    BeforeOpen = DataSetBeforeOpen
    OnCalcFields = qryAlquiladasClientesCalcFields
    AfterPost = qryAlquiladasClientesAfterPost
    BeforeDelete = qryAlquiladasClientesBeforeDelete
    AfterDelete = qryAlquiladasClientesAfterDelete
    OnPostError = qryAlquiladasClientesPostError
    SQL.Strings = (
      'SELECT * FROM Alquiladas WHERE ClienteId = :Carned'
      'ORDER BY Fecha DESC')
    Params = <
      item
        DataType = ftUnknown
        Name = 'Carned'
        ParamType = ptUnknown
      end>
    DataSource = dsClientes
    IndexFieldNames = 'Fecha Asc'
    Left = 96
    Top = 304
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Carned'
        ParamType = ptUnknown
      end>
    object qryAlquiladasClientesId: TStringField
      FieldName = 'Id'
      Origin = '"Alquiladas".Id'
      Size = 32
    end
    object qryAlquiladasClientesClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = 'VCLUBDB."Alquiladas".ClienteId'
      Size = 16
    end
    object qryAlquiladasClientesPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = '"Alquiladas".PeliculaId'
      Size = 16
    end
    object qryAlquiladasClientesDevolucion: TDateField
      FieldName = 'Devolucion'
      Origin = '"Alquiladas".Devolucion'
    end
    object qryAlquiladasClientesPrecio: TFloatField
      FieldName = 'Precio'
      Origin = '"Alquiladas".Precio'
    end
    object qryAlquiladasClientesPelicula: TStringField
      FieldKind = fkLookup
      FieldName = 'Pelicula'
      LookupDataSet = tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object qryAlquiladasClientesRetraso: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Retraso'
      Calculated = True
    end
    object qryAlquiladasClientesPagada: TBooleanField
      FieldName = 'Pagada'
      Origin = '"Alquiladas".Pagada'
    end
    object qryAlquiladasClientesMultaCancelada: TBooleanField
      FieldName = 'MultaCancelada'
      Origin = '"Alquiladas".MultaCancelada'
    end
    object qryAlquiladasClientesDeudaId: TIntegerField
      FieldName = 'DeudaId'
      Origin = '"Alquiladas".DeudaId'
    end
    object qryAlquiladasClientesContaId: TIntegerField
      FieldName = 'ContaId'
      Origin = '"Alquiladas".ContaId'
    end
    object qryAlquiladasClientesCortesia: TBooleanField
      FieldName = 'Cortesia'
      Origin = '"Alquiladas".Cortesia'
    end
    object qryAlquiladasClientesFecha: TDateTimeField
      FieldName = 'Fecha'
      Origin = '"Alquiladas".Fecha'
    end
    object qryAlquiladasClientesContaIds: TMemoField
      FieldName = 'ContaIds'
      BlobType = ftMemo
    end
  end
  object qryAlquiladasPeliculas: TZQuery
    Connection = DBConnection
    SortedFields = 'Fecha'
    BeforeOpen = DataSetBeforeOpen
    SQL.Strings = (
      'SELECT * FROM Alquiladas WHERE PeliculaId = :Codigo'
      'ORDER BY Fecha DESC')
    Params = <
      item
        DataType = ftUnknown
        Name = 'Codigo'
        ParamType = ptUnknown
      end>
    DataSource = dsPeliculas
    IndexFieldNames = 'Fecha Asc'
    Left = 571
    Top = 145
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'Codigo'
        ParamType = ptUnknown
      end>
    object qryAlquiladasPeliculasCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
    object qryAlquiladasPeliculasId: TStringField
      FieldName = 'Id'
      Origin = '"Alquiladas".Id'
      Size = 32
    end
    object qryAlquiladasPeliculasClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = '"Alquiladas".ClienteId'
      Size = 16
    end
    object qryAlquiladasPeliculasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = '"Alquiladas".PeliculaId'
      Size = 16
    end
    object qryAlquiladasPeliculasDevolucion: TDateField
      FieldName = 'Devolucion'
      Origin = '"Alquiladas".Devolucion'
    end
    object qryAlquiladasPeliculasPrecio: TFloatField
      FieldName = 'Precio'
      Origin = '"Alquiladas".Precio'
    end
    object qryAlquiladasPeliculasPagada: TBooleanField
      FieldName = 'Pagada'
      Origin = '"Alquiladas".Pagada'
    end
    object qryAlquiladasPeliculasFecha: TDateTimeField
      FieldName = 'Fecha'
      Origin = '"Alquiladas".Fecha'
    end
  end
  object dsAlquiladasPeliculas: TDataSource
    DataSet = qryAlquiladasPeliculas
    Left = 681
    Top = 144
  end
  object dsAlquiladasClientes: TDataSource
    DataSet = qryAlquiladasClientes
    Left = 207
    Top = 304
  end
  object tblDeudas: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    TableName = 'Deudas'
    Left = 144
    Top = 480
  end
  object qryDeudosos: TZQuery
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    SQL.Strings = (
      
        'SELECT ClienteId, SUM(Monto) AS Total FROM Deudas GROUP BY Clien' +
        'teId')
    Params = <>
    Properties.Strings = (
      'KeyFields=ClienteId')
    Left = 104
    Top = 536
    object qryDeudososClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = '"Deudas".ClienteId'
      Size = 16
    end
    object qryDeudososClienteNombre: TStringField
      FieldKind = fkLookup
      FieldName = 'ClienteNombre'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
    object qryDeudososTotal: TFloatField
      FieldName = 'Total'
      currency = True
    end
  end
  object dsDeudosos: TDataSource
    DataSet = qryDeudosos
    Left = 176
    Top = 536
  end
  object qryAutoriza: TZQuery
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    AfterScroll = qryAutorizaAfterScroll
    OnCalcFields = qryAutorizaCalcFields
    AfterInsert = qryAutorizaShowGridEditor
    AfterPost = qryAutorizaAfterPost
    BeforeDelete = qryAutorizaBeforeDelete
    OnPostError = qryAutorizaPostError
    OnNewRecord = qryAutorizaNewRecord
    SQL.Strings = (
      'SELECT * FROM Autoriza WHERE ClienteId = :Carned'
      '')
    Params = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
        Size = 17
      end>
    DataSource = dsClientes
    Left = 128
    Top = 216
    ParamData = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
        Size = 17
      end>
    object qryAutorizaClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = '"Autoriza".ClienteId'
      Size = 16
    end
    object qryAutorizaNombre: TStringField
      FieldName = 'Nombre'
      Origin = '"Autoriza".Nombre'
      OnChange = AutorizaFieldChange
      Size = 64
    end
    object qryAutorizaCedula: TStringField
      FieldName = 'Cedula'
      Origin = '"Autoriza".Cedula'
      OnChange = AutorizaFieldChange
      Size = 32
    end
    object qryAutorizaRelacion: TStringField
      FieldName = 'Relacion'
      Origin = '"Autoriza".Relacion'
      OnChange = AutorizaFieldChange
      Size = 32
    end
    object qryAutorizaFoto: TStringField
      FieldKind = fkCalculated
      FieldName = 'Foto'
      Size = 255
      Calculated = True
    end
  end
  object tblFormatos: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterInsert = tblFormatosShowGridEditor
    BeforePost = tblFormatosBeforeEdit
    AfterPost = GuardarCambios
    BeforeDelete = tblFormatosBeforeDelete
    AfterDelete = GuardarCambios
    OnPostError = tblFormatosPostError
    TableName = 'Formatos'
    Left = 592
    Top = 224
    object tblFormatosFormato: TStringField
      FieldName = 'Formato'
      Size = 16
    end
    object tblFormatosMulta: TFloatField
      FieldName = 'Multa'
      currency = True
    end
  end
  object dsFormatos: TDataSource
    DataSet = tblFormatos
    Left = 648
    Top = 224
  end
  object DBConnection: TZConnection
    Protocol = 'mysql-5'
    HostName = 'localhost'
    Database = 'hmvclub'
    User = 'root'
    Password = 'rana'
    Properties.Strings = (
      'timeout=-1')
    BeforeConnect = DBConnectionBeforeConnect
    AfterConnect = DBConnectionAfterConnect
    Left = 368
    Top = 8
  end
  object qryConta: TZReadOnlyQuery
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    SQL.Strings = (
      'SELECT * FROM Conta')
    Params = <>
    Properties.Strings = (
      'KeyFields=Id')
    Left = 344
    Top = 208
    object qryContaId: TIntegerField
      FieldName = 'Id'
    end
    object qryContaFecha: TDateField
      FieldName = 'Fecha'
    end
    object qryContaHora: TTimeField
      FieldName = 'Hora'
    end
    object qryContaCarnedCliente: TStringField
      DisplayLabel = 'Carnet'
      FieldName = 'CarnedCliente'
      Size = 16
    end
    object qryContaIngreso: TFloatField
      FieldName = 'Ingreso'
      currency = True
    end
    object qryContaConsepto: TStringField
      FieldName = 'Consepto'
      Size = 48
    end
    object qryContaCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'CarnedCliente'
      Size = 64
      Lookup = True
    end
  end
  object qryAlquiladas: TZQuery
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    SQL.Strings = (
      'SELECT * FROM Alquiladas')
    Params = <>
    Properties.Strings = (
      'KeyFields=PeliculaId,ClienteId')
    Left = 336
    Top = 328
    object qryAlquiladasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
    end
    object qryAlquiladasPelicula: TStringField
      FieldKind = fkLookup
      FieldName = 'Pelicula'
      LookupDataSet = tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object qryAlquiladasClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryAlquiladasDevolucion: TDateField
      FieldName = 'Devolucion'
    end
    object qryAlquiladasCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
  end
  object RestoreSQLProcessor: TZSQLProcessor
    ParamCheck = False
    Params = <>
    Connection = DBConnection
    Delimiter = ';'
    OnError = RestoreSQLProcessorError
    Left = 336
    Top = 96
  end
  object SQLProcessor: TZSQLProcessor
    ParamCheck = False
    Params = <>
    Connection = DBConnection
    Delimiter = ';'
    OnError = RestoreSQLProcessorError
    Left = 440
    Top = 96
  end
end
