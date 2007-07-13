object Modulo: TModulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 278
  Top = 141
  Height = 544
  Width = 711
  object tblClientes: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterScroll = tblClientesAfterScroll
    OnCalcFields = tblClientesCalcFields
    OnFilterRecord = tblClientesFilterRecord
    BeforeInsert = NoOpenIfNoIsAdmin
    AfterInsert = tblClientesAfterInsert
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
    Left = 28
    Top = 72
    object tblClientesCarned: TStringField
      DisplayLabel = 'Carnet'
      FieldName = 'Carned'
      OnChange = tblClientesCarnedChange
      Size = 16
    end
    object tblClientesNombre: TStringField
      FieldName = 'Nombre'
      Size = 64
    end
    object tblClientesDireccion: TStringField
      DisplayLabel = 'Direcci'#243'n'
      FieldName = 'Direccion'
      Size = 128
    end
    object tblClientesTelefono: TStringField
      DisplayLabel = 'Tel'#233'fono'
      FieldName = 'Telefono'
      Size = 64
    end
    object tblClientesCedula: TStringField
      DisplayLabel = 'N'#250'mero de identificaci'#243'n'
      FieldName = 'Cedula'
      Size = 32
    end
    object tblClientesEMail: TStringField
      DisplayLabel = 'E-Mail'
      FieldName = 'EMail'
      Size = 64
    end
    object tblClientesNacimiento: TDateField
      DisplayLabel = 'Fecha de nacimiento'
      FieldName = 'Nacimiento'
    end
    object tblClientesFoto: TStringField
      FieldKind = fkCalculated
      FieldName = 'Foto'
      Size = 255
      Calculated = True
    end
    object tblClientesNotas: TMemoField
      FieldName = 'Notas'
      BlobType = ftMemo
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
  end
  object dsClientes: TDataSource
    DataSet = tblClientes
    Left = 84
    Top = 72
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
    BeforePost = tblPeliculasBeforePost
    AfterPost = tblPeliculasAfterPost
    AfterCancel = UpdateLockFields
    BeforeDelete = tblPeliculasBeforeDelete
    AfterDelete = GuardarCambios
    OnPostError = tblPeliculasPostError
    TableName = 'Peliculas'
    Properties.Strings = (
      'KeyFields=Codigo')
    Left = 312
    Top = 72
    object tblPeliculasCodigo: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'Codigo'
      OnChange = tblPeliculasCodigoChange
      Size = 16
    end
    object tblPeliculasTitulo: TStringField
      DisplayLabel = 'T'#237'tulo'
      FieldName = 'Titulo'
      Size = 64
    end
    object tblPeliculasGenero: TStringField
      FieldName = 'Genero'
      Size = 16
    end
    object tblPeliculasFormato: TStringField
      FieldName = 'Formato'
      Size = 8
    end
    object tblPeliculasPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
    object tblPeliculasDuracion: TStringField
      DisplayLabel = 'Duraci'#243'n'
      FieldName = 'Duracion'
      Size = 8
    end
    object tblPeliculasAno: TStringField
      DisplayLabel = 'A'#241'o'
      FieldName = 'Ano'
      Size = 8
    end
    object tblPeliculasActorPrincipal: TStringField
      DisplayLabel = 'Actor principal'
      FieldName = 'Actor'
      Size = 32
    end
    object tblPeliculasDirector: TStringField
      FieldName = 'Director'
      Size = 32
    end
    object tblPeliculasCopias: TSmallintField
      FieldName = 'Copias'
      OnChange = tblPeliculasCopiasChange
    end
    object tblPeliculasDisponible: TSmallintField
      FieldName = 'Disponible'
    end
    object tblPeliculasFoto: TStringField
      FieldKind = fkCalculated
      FieldName = 'Foto'
      Size = 255
      Calculated = True
    end
    object tblPeliculasNotas: TMemoField
      FieldName = 'Notas'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dsPeliculas: TDataSource
    DataSet = tblPeliculas
    Left = 368
    Top = 72
  end
  object tblAlquiladas: TZTable
    Connection = DBConnection
    AutoCalcFields = False
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    TableName = 'Alquiladas'
    Left = 176
    Top = 160
    object tblAlquiladasId: TStringField
      FieldName = 'Id'
      Size = 32
    end
    object tblAlquiladasClienteId: TStringField
      DisplayLabel = 'Carnet'
      FieldName = 'ClienteId'
      Size = 16
    end
    object tblAlquiladasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Size = 16
    end
    object tblAlquiladasDevolucion: TDateField
      FieldName = 'Devolucion'
    end
    object tblAlquiladasPagada: TBooleanField
      FieldName = 'Pagada'
    end
    object tblAlquiladasPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
    object tblAlquiladasCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'ClienteId'
      Size = 64
      Lookup = True
    end
    object tblAlquiladasPelicula: TStringField
      FieldKind = fkLookup
      FieldName = 'Pelicula'
      LookupDataSet = tblPeliculas
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Titulo'
      KeyFields = 'PeliculaId'
      Size = 64
      Lookup = True
    end
    object tblAlquiladasMultaCancelada: TBooleanField
      FieldName = 'MultaCancelada'
    end
    object tblAlquiladasDeudaId: TIntegerField
      FieldName = 'DeudaId'
    end
    object tblAlquiladasContaId: TIntegerField
      FieldName = 'ContaId'
    end
    object tblAlquiladasCortesia: TBooleanField
      FieldName = 'Cortesia'
    end
    object tblAlquiladasFecha: TDateTimeField
      FieldName = 'Fecha'
    end
    object tblAlquiladasSelected: TBooleanField
      FieldName = 'Selected'
    end
    object tblAlquiladasMultaSelected: TBooleanField
      FieldName = 'MultaSelected'
    end
    object tblAlquiladasContaIds: TMemoField
      FieldName = 'ContaIds'
      BlobType = ftMemo
    end
  end
  object dsAlquiladas: TDataSource
    DataSet = qryAlquiladas
    Left = 240
    Top = 160
  end
  object tblConta: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    Filtered = True
    TableName = 'Conta'
    Left = 176
    Top = 264
    object tblContaHora: TTimeField
      FieldName = 'Hora'
    end
    object tblContaFecha: TDateField
      FieldName = 'Fecha'
    end
    object tblContaCarnedCliente: TStringField
      DisplayLabel = 'Carnet'
      FieldName = 'CarnedCliente'
      Size = 16
    end
    object tblContaCliente: TStringField
      FieldKind = fkLookup
      FieldName = 'Cliente'
      LookupDataSet = tblClientes
      LookupKeyFields = 'Carned'
      LookupResultField = 'Nombre'
      KeyFields = 'CarnedCliente'
      Size = 64
      Lookup = True
    end
    object tblContaIngreso: TFloatField
      FieldName = 'Ingreso'
      currency = True
    end
    object tblContaConsepto: TStringField
      DisplayLabel = 'Concepto'
      FieldName = 'Consepto'
      Size = 48
    end
    object tblContaId: TIntegerField
      FieldName = 'Id'
    end
  end
  object dsMorosos: TDataSource
    DataSet = qryMorosos
    Left = 240
    Top = 208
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
    Left = 176
    Top = 208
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
    Left = 240
    Top = 264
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
    Left = 17
    Top = 147
  end
  object dsAutoriza: TDataSource
    DataSet = qryAutoriza
    Left = 106
    Top = 147
  end
  object tblVistas: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    TableName = 'Vistas'
    Left = 208
    Top = 392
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
    Left = 56
    Top = 208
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
    Left = 344
    Top = 208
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
    Left = 344
    Top = 264
  end
  object dsAlquiladasClientes: TDataSource
    DataSet = qryAlquiladasClientes
    Left = 56
    Top = 264
  end
  object tblDeudas: TZTable
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    TableName = 'Deudas'
    Left = 56
    Top = 328
    object tblDeudasFecha: TDateField
      FieldName = 'Fecha'
    end
    object tblDeudasHora: TTimeField
      FieldName = 'Hora'
    end
    object tblDeudasClienteId: TStringField
      DisplayLabel = 'Carnet'
      FieldName = 'ClienteId'
      Size = 16
    end
    object tblDeudasMonto: TFloatField
      FieldName = 'Monto'
    end
    object tblDeudasConsepto: TStringField
      DisplayLabel = 'Concepto'
      FieldName = 'Consepto'
      Size = 48
    end
    object tblDeudasSelected: TBooleanField
      FieldName = 'Selected'
    end
    object tblDeudasId: TIntegerField
      FieldName = 'Id'
    end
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
    Left = 24
    Top = 384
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
    Left = 88
    Top = 384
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
    Left = 64
    Top = 128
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
    Left = 344
    Top = 336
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
    Left = 400
    Top = 336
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
    Left = 200
    Top = 32
  end
  object SQLProcessor: TZSQLProcessor
    Params = <>
    Connection = DBConnection
    Delimiter = ';'
    OnError = SQLProcessorError
    Left = 544
    Top = 48
  end
  object qryConta: TZReadOnlyQuery
    Connection = DBConnection
    BeforeOpen = DataSetBeforeOpen
    SQL.Strings = (
      'SELECT * FROM Conta')
    Params = <>
    Properties.Strings = (
      'KeyFields=Id')
    Left = 176
    Top = 320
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
    Left = 200
    Top = 120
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
end
