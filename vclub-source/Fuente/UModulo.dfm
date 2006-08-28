object Modulo: TModulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 101
  Top = 109
  Height = 551
  Width = 711
  object Database: TDatabase
    DatabaseName = 'VClubDB'
    DriverName = 'STANDARD'
    Params.Strings = (
      'PATH=Z:\Documentos\Proyectos\VCLUB\Data')
    SessionName = 'Default'
    AfterConnect = DatabaseAfterConnect
    BeforeConnect = DatabaseBeforeConnect
    Left = 200
    Top = 8
  end
  object tblClientes: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    BeforeInsert = NoOpenIfNoIsAdmin
    AfterInsert = tblClientesAfterInsert
    BeforePost = tblClientesBeforePost
    AfterPost = tblClientesAfterPost
    AfterCancel = UpdateLockFields
    BeforeDelete = tblClientesBeforeDelete
    AfterDelete = GuardarCambios
    AfterScroll = tblClientesAfterScroll
    OnCalcFields = tblClientesCalcFields
    OnNewRecord = tblClientesNewRecord
    OnPostError = tblClientesPostError
    DatabaseName = 'VClubDB'
    FilterOptions = [foCaseInsensitive]
    OnFilterRecord = tblClientesFilterRecord
    FieldDefs = <
      item
        Name = 'Carned'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Nombre'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'Direccion'
        DataType = ftString
        Size = 128
      end
      item
        Name = 'Telefono'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'Cedula'
        DataType = ftString
        Size = 32
      end
      item
        Name = 'E-mail'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'Fecha de nacimiento'
        DataType = ftDate
      end
      item
        Name = 'AltamenteMoroso'
        DataType = ftBoolean
      end
      item
        Name = 'CortesiaCount'
        DataType = ftSmallint
      end
      item
        Name = 'AnuladasCount'
        DataType = ftSmallint
      end
      item
        Name = 'Notas'
        DataType = ftMemo
        Size = 1
      end>
    IndexDefs = <
      item
        Name = 'tblClientesIndex1'
        Fields = 'Carned'
        Options = [ixPrimary, ixUnique]
      end
      item
        Name = 'Por nombre'
        Fields = 'Nombre'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por carnet'
        Fields = 'Carned'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por c'#233'dula'
        Fields = 'Cedula'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por E-mail'
        Fields = 'E-mail'
        Options = [ixCaseInsensitive]
      end>
    StoreDefs = True
    TableName = 'Clientes.db'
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
      FieldName = 'Cedula'
      Size = 32
    end
    object tblClientesEMail: TStringField
      FieldName = 'E-Mail'
      Size = 64
    end
    object tblClientesNacimiento: TDateField
      FieldName = 'Fecha de nacimiento'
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
      Size = 1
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
  object tblPeliculas: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    BeforeInsert = NoOpenIfNoIsAdmin
    AfterInsert = tblPeliculasAfterInsert
    BeforePost = tblPeliculasBeforePost
    AfterPost = tblPeliculasAfterPost
    AfterCancel = UpdateLockFields
    BeforeDelete = tblPeliculasBeforeDelete
    AfterDelete = GuardarCambios
    AfterScroll = tblPeliculasAfterScroll
    OnCalcFields = tblPeliculasCalcFields
    OnPostError = tblPeliculasPostError
    DatabaseName = 'VClubDB'
    FilterOptions = [foCaseInsensitive]
    OnFilterRecord = tblPeliculasFilterRecord
    FieldDefs = <
      item
        Name = 'Codigo'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Titulo'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'Genero'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Formato'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'Duracion'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'Precio'
        DataType = ftFloat
      end
      item
        Name = 'Copias'
        DataType = ftSmallint
      end
      item
        Name = 'Disponible'
        DataType = ftSmallint
      end
      item
        Name = 'A'#241'o'
        DataType = ftString
        Size = 8
      end
      item
        Name = 'Actor principal'
        DataType = ftString
        Size = 32
      end
      item
        Name = 'Director'
        DataType = ftString
        Size = 32
      end
      item
        Name = 'Notas'
        DataType = ftMemo
        Size = 1
      end>
    IndexDefs = <
      item
        Name = 'tblPeliculasIndex1'
        Fields = 'Codigo'
        Options = [ixPrimary, ixUnique]
      end
      item
        Name = 'Por precio'
        Fields = 'Precio'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por actor principal'
        Fields = 'Actor principal'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por c'#243'digo'
        Fields = 'Codigo'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por t'#237'tulo'
        Fields = 'Titulo'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Por genero'
        Fields = 'Genero'
        Options = [ixCaseInsensitive]
      end>
    StoreDefs = True
    TableName = 'Peliculas.db'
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
    object tblPeliculasDuracion: TStringField
      DisplayLabel = 'Duraci'#243'n'
      FieldName = 'Duracion'
      Size = 8
    end
    object tblPeliculasCopias: TSmallintField
      FieldName = 'Copias'
      OnChange = tblPeliculasCopiasChange
    end
    object tblPeliculasDisponible: TSmallintField
      FieldName = 'Disponible'
    end
    object tblPeliculasAno: TStringField
      FieldName = 'A'#241'o'
      Size = 8
    end
    object tblPeliculasActorPrincipal: TStringField
      FieldName = 'Actor principal'
      Size = 32
    end
    object tblPeliculasDirector: TStringField
      FieldName = 'Director'
      Size = 32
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
    object tblPeliculasPrecio: TFloatField
      FieldName = 'Precio'
      currency = True
    end
  end
  object dsPeliculas: TDataSource
    DataSet = tblPeliculas
    Left = 368
    Top = 72
  end
  object tblAlquiladas: TTable
    AutoCalcFields = False
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    DatabaseName = 'VClubDB'
    OnFilterRecord = tblAlquiladasFilterRecord
    FieldDefs = <
      item
        Name = 'Id'
        DataType = ftString
        Size = 32
      end
      item
        Name = 'ClienteId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'PeliculaId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Fecha'
        DataType = ftDateTime
      end
      item
        Name = 'Devolucion'
        DataType = ftDate
      end
      item
        Name = 'Precio'
        DataType = ftFloat
      end
      item
        Name = 'Pagada'
        DataType = ftBoolean
      end
      item
        Name = 'MultaCancelada'
        DataType = ftBoolean
      end
      item
        Name = 'DeudaId'
        DataType = ftInteger
      end
      item
        Name = 'ContaId'
        DataType = ftInteger
      end
      item
        Name = 'Cortesia'
        DataType = ftBoolean
      end
      item
        Name = 'Selected'
        DataType = ftBoolean
      end
      item
        Name = 'MultaSelected'
        DataType = ftBoolean
      end
      item
        Name = 'ContaIds'
        DataType = ftMemo
      end>
    IndexDefs = <
      item
        Name = 'tblAlquiladasIndex1'
        Fields = 'Id'
        Options = [ixPrimary, ixUnique]
      end
      item
        Name = 'Pelicula'
        Fields = 'PeliculaId'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Cliente'
        Fields = 'ClienteId'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'Fecha'
        Fields = 'Fecha'
        Options = [ixDescending]
      end>
    IndexName = 'Fecha'
    StoreDefs = True
    TableName = 'Alquiladas.db'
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
  end
  object dsAlquiladas: TDataSource
    DataSet = tblAlquiladas
    Left = 240
    Top = 160
  end
  object tblConta: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    OnPostError = tblContaPostError
    DatabaseName = 'VClubDB'
    Filtered = True
    OnFilterRecord = tblContaFilterRecord
    FieldDefs = <
      item
        Name = 'Id'
        DataType = ftInteger
      end
      item
        Name = 'Fecha'
        DataType = ftDate
      end
      item
        Name = 'Hora'
        DataType = ftTime
      end
      item
        Name = 'CarnedCliente'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Ingreso'
        DataType = ftFloat
      end
      item
        Name = 'Consepto'
        DataType = ftString
        Size = 48
      end>
    IndexDefs = <
      item
        Name = 'tblContaIndex1'
        Fields = 'Id'
        Options = [ixPrimary, ixUnique]
      end
      item
        Name = 'Fecha'
        Fields = 'Fecha;Hora'
        Options = [ixDescending]
      end>
    IndexName = 'Fecha'
    StoreDefs = True
    TableName = 'Conta.db'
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
  object qryMorosos: TQuery
    BeforeOpen = qryMorososBeforeOpen
    DatabaseName = 'VClubDB'
    Filtered = True
    Left = 176
    Top = 208
    object qryMorososClienteId: TStringField
      FieldName = 'ClienteId'
      Size = 16
    end
    object qryMorososCliente: TStringField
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
  object dsConta: TDataSource
    DataSet = tblConta
    Left = 240
    Top = 264
  end
  object tblAutoriza: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    DatabaseName = 'VClubDB'
    FieldDefs = <
      item
        Name = 'ClienteId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Nombre'
        DataType = ftString
        Size = 64
      end
      item
        Name = 'Cedula'
        DataType = ftString
        Size = 32
      end
      item
        Name = 'Relacion'
        DataType = ftString
        Size = 32
      end>
    IndexDefs = <
      item
        Name = 'tblAutorizaIndex1'
        Fields = 'ClienteId;Nombre;Cedula;Relacion'
        Options = [ixPrimary, ixUnique]
      end
      item
        Name = 'Alfabetico'
        Fields = 'Nombre'
        Options = [ixCaseInsensitive]
      end
      item
        Name = 'PorCliente'
        Fields = 'ClienteId'
        Options = [ixCaseInsensitive]
      end>
    IndexName = 'PorCliente'
    MasterFields = 'Carned'
    MasterSource = dsClientes
    StoreDefs = True
    TableName = 'Autoriza.DB'
    Left = 17
    Top = 147
  end
  object dsAutoriza: TDataSource
    DataSet = qryAutoriza
    Left = 106
    Top = 147
  end
  object tblVistas: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    DatabaseName = 'VClubDB'
    FieldDefs = <
      item
        Name = 'ClienteId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'PeliculaId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'LastDate'
        DataType = ftDate
      end
      item
        Name = 'Count'
        DataType = ftSmallint
      end
      item
        Name = 'LastReturn'
        DataType = ftDate
      end>
    IndexDefs = <
      item
        Name = 'tblVistasIndex1'
        Fields = 'ClienteId;PeliculaId'
        Options = [ixPrimary, ixUnique]
      end>
    StoreDefs = True
    TableName = 'Vistas.db'
    Left = 208
    Top = 344
  end
  object qryAlquiladasClientes: TQuery
    BeforeOpen = DataSetBeforeOpen
    AfterPost = GuardarCambios
    BeforeDelete = qryAlquiladasClientesBeforeDelete
    AfterDelete = qryAlquiladasClientesAfterDelete
    OnCalcFields = qryAlquiladasClientesCalcFields
    OnPostError = qryAlquiladasClientesPostError
    DatabaseName = 'VClubDB'
    DataSource = dsClientes
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM Alquiladas WHERE ClienteId = :Carned'
      'ORDER BY Fecha DESC')
    Left = 56
    Top = 208
    ParamData = <
      item
        DataType = ftString
        Name = 'Carned'
        ParamType = ptUnknown
      end>
    object qryAlquiladasClientesId: TStringField
      FieldName = 'Id'
      Origin = 'VCLUBDB."Alquiladas.DB".Id'
      Size = 32
    end
    object qryAlquiladasClientesClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = 'VCLUBDB."Alquiladas.DB".ClienteId'
      Size = 16
    end
    object qryAlquiladasClientesPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = 'VCLUBDB."Alquiladas.DB".PeliculaId'
      Size = 16
    end
    object qryAlquiladasClientesDevolucion: TDateField
      FieldName = 'Devolucion'
      Origin = 'VCLUBDB."Alquiladas.DB".Devolucion'
    end
    object qryAlquiladasClientesPrecio: TFloatField
      FieldName = 'Precio'
      Origin = 'VCLUBDB."Alquiladas.DB".Precio'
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
      Origin = 'VCLUBDB."Alquiladas.DB".Pagada'
    end
    object qryAlquiladasClientesMultaCancelada: TBooleanField
      FieldName = 'MultaCancelada'
      Origin = 'VCLUBDB."Alquiladas.DB".MultaCancelada'
    end
    object qryAlquiladasClientesDeudaId: TIntegerField
      FieldName = 'DeudaId'
      Origin = 'VCLUBDB."Alquiladas.DB".DeudaId'
    end
    object qryAlquiladasClientesContaId: TIntegerField
      FieldName = 'ContaId'
      Origin = 'VCLUBDB."Alquiladas.DB".ContaId'
    end
    object qryAlquiladasClientesCortesia: TBooleanField
      FieldName = 'Cortesia'
      Origin = 'VCLUBDB."Alquiladas.DB".Cortesia'
    end
    object qryAlquiladasClientesFecha: TDateTimeField
      FieldName = 'Fecha'
      Origin = 'VCLUBDB."Alquiladas.DB".Fecha'
    end
    object qryAlquiladasClientesContaIds: TMemoField
      FieldName = 'ContaIds'
      BlobType = ftMemo
    end
  end
  object qryAlquiladasPeliculas: TQuery
    BeforeOpen = DataSetBeforeOpen
    DatabaseName = 'VClubDB'
    DataSource = dsPeliculas
    SQL.Strings = (
      'SELECT * FROM Alquiladas WHERE PeliculaId = :Codigo '
      'ORDER BY Fecha DESC')
    Left = 344
    Top = 208
    ParamData = <
      item
        DataType = ftString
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
      Origin = 'VCLUBDB."Alquiladas.DB".Id'
      Size = 32
    end
    object qryAlquiladasPeliculasClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = 'VCLUBDB."Alquiladas.DB".ClienteId'
      Size = 16
    end
    object qryAlquiladasPeliculasPeliculaId: TStringField
      FieldName = 'PeliculaId'
      Origin = 'VCLUBDB."Alquiladas.DB".PeliculaId'
      Size = 16
    end
    object qryAlquiladasPeliculasDevolucion: TDateField
      FieldName = 'Devolucion'
      Origin = 'VCLUBDB."Alquiladas.DB".Devolucion'
    end
    object qryAlquiladasPeliculasPrecio: TFloatField
      FieldName = 'Precio'
      Origin = 'VCLUBDB."Alquiladas.DB".Precio'
    end
    object qryAlquiladasPeliculasPagada: TBooleanField
      FieldName = 'Pagada'
      Origin = 'VCLUBDB."Alquiladas.DB".Pagada'
    end
    object qryAlquiladasPeliculasFecha: TDateTimeField
      FieldName = 'Fecha'
      Origin = 'VCLUBDB."Alquiladas.DB".Fecha'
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
  object tblDeudas: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterPost = GuardarCambios
    AfterDelete = GuardarCambios
    OnPostError = tblDeudasPostError
    DatabaseName = 'VClubDB'
    FieldDefs = <
      item
        Name = 'Id'
        Attributes = [faReadonly]
        DataType = ftInteger
      end
      item
        Name = 'Fecha'
        DataType = ftDate
      end
      item
        Name = 'Hora'
        DataType = ftTime
      end
      item
        Name = 'ClienteId'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Monto'
        DataType = ftFloat
      end
      item
        Name = 'Consepto'
        DataType = ftString
        Size = 48
      end
      item
        Name = 'Selected'
        DataType = ftBoolean
      end>
    IndexDefs = <
      item
        Name = 'tblDeudasIndex1'
        Fields = 'Id'
        Options = [ixPrimary, ixUnique]
      end>
    StoreDefs = True
    TableName = 'Deudas.db'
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
  object qryDeudosos: TQuery
    BeforeOpen = DataSetBeforeOpen
    AfterOpen = qryDeudososAfterOpen
    DatabaseName = 'VClubDB'
    SQL.Strings = (
      
        'SELECT ClienteId, SUM(Monto) AS Total FROM Deudas GROUP BY Clien' +
        'teId')
    Left = 24
    Top = 384
    object qryDeudososClienteId: TStringField
      FieldName = 'ClienteId'
      Origin = 'VCLUBDB."Deudas.DB".ClienteId'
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
      Origin = 'VCLUBDB."Deudas.DB".Monto'
      currency = True
    end
  end
  object dsDeudosos: TDataSource
    DataSet = qryDeudosos
    Left = 88
    Top = 384
  end
  object qryAutoriza: TQuery
    BeforeOpen = DataSetBeforeOpen
    AfterInsert = qryAutorizaShowGridEditor
    AfterPost = qryAutorizaAfterPost
    BeforeDelete = qryAutorizaBeforeDelete
    AfterScroll = qryAutorizaAfterScroll
    OnCalcFields = qryAutorizaCalcFields
    OnNewRecord = qryAutorizaNewRecord
    OnPostError = qryAutorizaPostError
    DatabaseName = 'VClubDB'
    DataSource = dsClientes
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM Autoriza WHERE ClienteId = :Carned'
      '')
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
      Origin = 'VCLUBDB."Autoriza.DB".ClienteId'
      Size = 16
    end
    object qryAutorizaNombre: TStringField
      FieldName = 'Nombre'
      Origin = 'VCLUBDB."Autoriza.DB".Nombre'
      OnChange = AutorizaFieldChange
      Size = 64
    end
    object qryAutorizaCedula: TStringField
      FieldName = 'Cedula'
      Origin = 'VCLUBDB."Autoriza.DB".Cedula'
      OnChange = AutorizaFieldChange
      Size = 32
    end
    object qryAutorizaRelacion: TStringField
      FieldName = 'Relacion'
      Origin = 'VCLUBDB."Autoriza.DB".Relacion'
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
  object tblFormatos: TTable
    BeforeOpen = DataSetBeforeOpen
    BeforeClose = MantenerTabla
    AfterInsert = tblFormatosShowGridEditor
    BeforePost = tblFormatosBeforeEdit
    AfterPost = GuardarCambios
    BeforeDelete = tblFormatosBeforeDelete
    AfterDelete = GuardarCambios
    OnPostError = tblFormatosPostError
    DatabaseName = 'VClubDB'
    FieldDefs = <
      item
        Name = 'Formato'
        DataType = ftString
        Size = 16
      end
      item
        Name = 'Multa'
        DataType = ftFloat
      end>
    IndexDefs = <
      item
        Name = 'tblFormatosIndex1'
        Fields = 'Formato'
        Options = [ixPrimary, ixUnique]
      end>
    StoreDefs = True
    TableName = 'Formatos.db'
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
end
