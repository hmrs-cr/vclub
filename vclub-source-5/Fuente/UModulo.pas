unit UModulo;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2007  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

    This program is free software; you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation; either version 2 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111, USA.
}

{ Modulo de datos - maneja a nivel interno todo lo relacionado con la base de datos }

{ $Id: UModulo.pas,v 1.34 2007/07/31 21:41:46 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Variants,Graphics,
  Controls, Forms, Dialogs, Db, ZDataSet, DBCtrls, DBGrids, HMUtils, ShellAPI,
  ZAbstractRODataset, ZAbstractDataset, ZAbstractTable, ZConnection, ZSQLProcessor,
  ZDbcIntfs, CreateDB, UProgressGUI;

type
  TRestoreMode = (rmAppend, rmReplase);

  TModulo = class(TDataModule)
    tblClientes: TZTable;
    dsClientes: TDataSource;
    tblPeliculas: TZTable;
    dsAlquiladas: TDataSource;
    dsPeliculas: TDataSource;
    qryMorosos: TZQuery;
    dsMorosos: TDataSource;
    tblConta: TZTable;
    dsConta: TDataSource;
    tblClientesCarned: TStringField;
    tblClientesNombre: TStringField;
    tblClientesDireccion: TStringField;
    tblClientesTelefono: TStringField;
    tblClientesCedula: TStringField;
    tblClientesEMail: TStringField;
    tblClientesNacimiento: TDateField;
    tblClientesFoto: TStringField;
    tblClientesNotas: TMemoField;
    tblPeliculasCodigo: TStringField;
    tblPeliculasTitulo: TStringField;
    tblPeliculasGenero: TStringField;
    tblPeliculasFormato: TStringField;
    tblPeliculasDuracion: TStringField;
    tblPeliculasCopias: TSmallintField;
    tblPeliculasDisponible: TSmallintField;
    tblPeliculasAno: TStringField;
    tblPeliculasActorPrincipal: TStringField;
    tblPeliculasDirector: TStringField;
    tblPeliculasFoto: TStringField;
    tblPeliculasNotas: TMemoField;
    qryMorososClienteId: TStringField;
    tblPeliculasPrecio: TFloatField;
    tblAlquiladas: TZTable;
    tblAutoriza: TZTable;
    dsAutoriza: TDataSource;
    tblVistas: TZTable;
    qryAlquiladasClientes: TZQuery;
    qryAlquiladasPeliculas: TZQuery;
    dsAlquiladasPeliculas: TDataSource;
    dsAlquiladasClientes: TDataSource;
    qryAlquiladasClientesId: TStringField;
    qryAlquiladasClientesClienteId: TStringField;
    qryAlquiladasClientesPeliculaId: TStringField;
    qryAlquiladasClientesDevolucion: TDateField;
    qryAlquiladasClientesPrecio: TFloatField;
    qryAlquiladasPeliculasId: TStringField;
    qryAlquiladasPeliculasClienteId: TStringField;
    qryAlquiladasPeliculasPeliculaId: TStringField;
    qryAlquiladasPeliculasDevolucion: TDateField;
    qryAlquiladasPeliculasPrecio: TFloatField;
    qryAlquiladasPeliculasPagada: TBooleanField;
    qryAlquiladasClientesRetraso: TIntegerField;
    qryAlquiladasPeliculasCliente: TStringField;
    qryAlquiladasClientesPelicula: TStringField;
    qryAlquiladasClientesPagada: TBooleanField;
    tblClientesAltamenteMoroso: TBooleanField;
    tblDeudas: TZTable;
    qryAlquiladasClientesMultaCancelada: TBooleanField;
    qryDeudosos: TZQuery;
    qryDeudososClienteId: TStringField;
    qryDeudososClienteNombre: TStringField;
    dsDeudosos: TDataSource;
    qryAlquiladasClientesDeudaId: TIntegerField;
    qryAlquiladasClientesContaId: TIntegerField;
    tblClientesCortesiaCount: TSmallintField;
    qryAlquiladasClientesCortesia: TBooleanField;
    tblClientesAnuladasCount: TSmallintField;
    qryAlquiladasClientesFecha: TDateTimeField;
    qryAlquiladasPeliculasFecha: TDateTimeField;
    qryAutoriza: TZQuery;
    qryAutorizaClienteId: TStringField;
    qryAutorizaNombre: TStringField;
    qryAutorizaCedula: TStringField;
    qryAutorizaRelacion: TStringField;
    tblFormatos: TZTable;
    dsFormatos: TDataSource;
    tblFormatosMulta: TFloatField;
    tblFormatosFormato: TStringField;
    qryAutorizaFoto: TStringField;
    qryAlquiladasClientesContaIds: TMemoField;
    DBConnection: TZConnection;
    qryConta: TZReadOnlyQuery;
    qryContaId: TIntegerField;
    qryContaFecha: TDateField;
    qryContaHora: TTimeField;
    qryContaCarnedCliente: TStringField;
    qryContaIngreso: TFloatField;
    qryContaConsepto: TStringField;
    qryContaCliente: TStringField;
    qryAlquiladas: TZQuery;
    qryAlquiladasDevolucion: TDateField;
    qryAlquiladasPelicula: TStringField;
    qryAlquiladasClienteId: TStringField;
    qryAlquiladasPeliculaId: TStringField;
    qryAlquiladasCliente: TStringField;
    qryMorososNombre: TStringField;
    qryDeudososTotal: TFloatField;
    RestoreSQLProcessor: TZSQLProcessor;
    SQLProcessor: TZSQLProcessor;
    procedure DataModuleCreate(Sender: TObject);
    procedure tblClientesAfterScroll(DataSet: TDataSet);
    procedure tblClientesBeforeDelete(DataSet: TDataSet);
    procedure tblPeliculasBeforeDelete(DataSet: TDataSet);
    procedure tblPeliculasAfterScroll(DataSet: TDataSet);
    procedure tblPeliculasFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure tblPeliculasPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblClientesPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure qryAlquiladasClientesPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure GuardarCambios(DataSet: TDataSet);
    procedure tblPeliculasAfterInsert(DataSet: TDataSet);
    procedure tblClientesAfterInsert(DataSet: TDataSet);
    procedure MantenerTabla(DataSet: TDataSet);    
    procedure tblClientesFilterRecord(DataSet: TDataSet;
      var Accept: Boolean);
    procedure tblPeliculasCopiasChange(Sender: TField);
    procedure DataSetBeforeOpen(DataSet: TDataSet);
    procedure tblClientesCalcFields(DataSet: TDataSet);
    procedure tblPeliculasCalcFields(DataSet: TDataSet);
    procedure tblClientesAfterPost(DataSet: TDataSet);
    procedure tblPeliculasAfterPost(DataSet: TDataSet);
    procedure NoOpenIfNoIsAdmin(DataSet: TDataSet);
    procedure tblClientesBeforePost(DataSet: TDataSet);
    procedure tblPeliculasBeforePost(DataSet: TDataSet);
    procedure qryAlquiladasClientesAfterDelete(DataSet: TDataSet);
    procedure qryMorososBeforeOpen(DataSet: TDataSet);
    procedure DBConnectionBeforeConnect(Sender: TObject);
    procedure qryAlquiladasClientesCalcFields(DataSet: TDataSet);
    procedure qryAlquiladasClientesBeforeDelete(DataSet: TDataSet);
    procedure tblClientesNewRecord(DataSet: TDataSet);
    procedure DBConnectionAfterConnect(Sender: TObject);
    procedure UpdateLockFields(DataSet: TDataSet);
    procedure qryAutorizaNewRecord(DataSet: TDataSet);
    procedure qryAutorizaPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblFormatosBeforeEdit(DataSet: TDataSet);
    procedure tblFormatosPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure tblFormatosBeforeDelete(DataSet: TDataSet);
    procedure tblFormatosShowGridEditor(DataSet: TDataSet);
    procedure qryAutorizaShowGridEditor(DataSet: TDataSet);
    procedure qryAutorizaCalcFields(DataSet: TDataSet);
    procedure qryAutorizaBeforeDelete(DataSet: TDataSet);
    procedure qryAutorizaAfterScroll(DataSet: TDataSet);
    procedure qryAutorizaAfterPost(DataSet: TDataSet);
    procedure AutorizaFieldChange(Sender: TField);
    procedure RestoreSQLProcessorError(Processor: TZSQLProcessor;
      StatementIndex: Integer; E: Exception;
      var ErrorHandleAction: TZErrorHandleAction);
    procedure qryAlquiladasClientesAfterPost(DataSet: TDataSet);
    procedure tblClientesBeforeEdit(DataSet: TDataSet);
    procedure tblPeliculasBeforeEdit(DataSet: TDataSet);
  private
    FNotOpenTables: Boolean;
    FNotConnectDataBase: Boolean;
    NotUpdateRegistryBackupInfo, OpenDone: Boolean;
    FNewCliente: Boolean;
    FExecuteManualTriggers: Boolean;
    {FlushCount,} FlushLimit: Integer;
    BackupDateTime: TDateTime;
    AutoBackupDir: string;
    FAutoRefreshDataSet: Boolean;
    FAlquiladasSelectedList: TStringList;
  public
    DelOldAutobackups, Cerrando, 
    AutorizaRecordModified: Boolean;
    PeliCodigoOldValue, CliCarnedOldValue, AutorizaOldFotoValue: String;
    FDBEngineEmbeded: Boolean;
    FAutoBackupProgressForm: TProgresFrm;

    constructor CreateNotOpen;

    function CreateDBCreator(aDataBaseName: string = ''): TDBCreator;

    function MustDoAutoBackup: Boolean;
    procedure ExecuteSQL(const aSQL: string);
    procedure SaltarACliente(ClienteId: string);
    procedure SaltarAPelicula(PeliculaId: string);
    procedure OpenSession;
    procedure CloseSession;
    procedure HandleConnectException(E: Exception);
    procedure BloquearDataControls(Contenedor: TWinControl; Bloquear: Boolean);
    procedure LlamarACliente;
    procedure MensajeACliente;
    function TodalDeudosos: Double;

    function IsKeyViolException(E: Exception): Boolean;

    procedure AgregarPeliculaACliente(Const Devolucion: TDateTime);
    Function BuscarPelicula(Const Id: String): Boolean;
    procedure CambiarNacimientoDeCliente(Const Fecha: TDate);
    procedure AbrirTabla(const Tabla: TZTable; AbortIfNoOpen: Boolean = True);
    function DSGuardarCambios(DS: TDataSet): Boolean;
    procedure CopiarRegistros(Const Tabla: TDataSet; Const Dir: String;
      CallBackProc: TProcedure = nil);
    procedure RestaurarRegistros(Const Tabla: TZTable; Const Dir: String;
      AMode: TRestoreMode = rmAppend);
    procedure AgregarALlaVistas;

    procedure DisableAllControls;
    procedure EnableAllControls;
    procedure RefreshAllDataSets;

    procedure CreateDataBase(const ADataBaseName: string = '');

    function DatabaseDirectory: string;

    function AddContaEntry(const Consepto, ClienteId: string;
      const Monto: Double): Integer;
    function AddDeudaEntry(const Consepto, ClienteId: string;
      const Monto: Double): Integer;

    procedure LockFields(DataSet: TDataSet; const Lock: Boolean);
    procedure LockAllFields(const Lock: Boolean);

    procedure UpdatePeliculasDisponibleCount(const ValueToAdd: Integer);

    function PeliculasCountByCliente(const CountAnuladas: Boolean): Integer;
    procedure UpdateClientesCortesiaCount(const ValueToAdd: Integer);
    function EstaPeliculaSePaga: Boolean;
    function EstaPeliculaTieneDeuda: Boolean;

    function GetRecordCount(const TableName: string): Integer;
    procedure GetFormatoList(List: TStrings);
    procedure CheckDefaultFormatoList;

    function ImagesPath: string;

    procedure RefreshDataSetIfNeeded(DS: TDataSet);

    procedure StartAutoBackupProgressForm(const TotalReg: Integer);
    procedure UpdateAutoBackupProgressForm;
    procedure EndAutoBackupProgressForm;

    procedure SetAlquiladasSelected(const AlquiladaId: string;
      const NewVal: Boolean);
    function GetAlquiladasSelected(const AlquiladaId: string): Boolean;
    function GetAlquiladasSelectedCount: Integer;
    function GetAlquiladasSelectedTitles: string;

    // Los triggers de MySQL Embedded son bastante problematicos
    // por eso se usa este metodo de "trigger manuales" cuando se esta en modo
    // incrustado
    procedure ExecManualTriggerOnUpdateClienteId(const OldClienteId,
      NewClienteId: string);
    procedure ExecManualTriggerOnUpdatePeliculaId(const OldPeliculaId,
      NewPeliculaId: string);
  end;

const
  diaCompactacion = 4;
  eKeyViol = 9729;

  SCli = 'CLI';
  SPel = 'PEL';

  sImagesDir = 'images';

  sVCLubSQLExt = '.vcsql';

var
  Modulo: TModulo;
  DemoData: Boolean;
  BackUpDir: String;

  AlternateDataDir: String = '';
  AlternateBackUpDir: String = '';

const
  SDataDir = 'DataDir';
  SCharSetsDir = 'CharsetsDir';
  sLanguageDir = 'LanguageDir';
  sMySQLDataDir = 'MySQLDataDir';
//  SPrivateDir = 'PrivateDir';
  SBackUpDir = 'BackUpDir';
  SOWorkDir = 'WorkDir';

procedure CheckNoBasia(DS: TDataSet; const Msg: String = '');
function VarToDate(const V: Variant): TDate;
procedure EditRec(const Ds: TDataSet);
procedure PostRec(const Ds: TDataSet);

{ RestructTable y InternalRestructTable ya no se usan con ZeozDBO
  pero se mantiene su declaracion solo para referecias
procedure RestructTable(Table: TZTable);
procedure InternalRestructTable(Table: TZTable; const Pack: Boolean;
  PassPhrase: string);}

function DataDir: String;
function GetBackUpDir: String;

function Date2SQLDate(const Date: TDate): string;

function GetSelectedList(List: TStringList; const ValId: string): Boolean;
procedure SetSelectedList(var List: TStringList; const ValId: string;
  const NewVal: Boolean);
implementation

uses UPrinsipal, UOpciones, UAgregarPeliculas, UEditPelicula, UEditCliente,
     HMConsts, UCopia, ComCtrls, CommCtrl, UClientesVistaForm, UPeliculasVistaForm,
     USeguridad, HMRegistry, InstanceControl, VClubConsts, UFormatos,
  UClientesAdicional, UCobrar, UDuplicateEntry, SQLQueries, UDBParamsFrm,
   ZPlainMySql5 {$IFDEF VCLUB_USE_SQLMON},ZSqlMonitor{$ENDIF},
  ExceptionHandler;

{$R *.DFM}


{ Rutanas utilitarias }

function GetSelectedList(List: TStringList; const ValId: string): Boolean;
var
  I: Integer;
begin
  Result := (List <> nil) and List.Find(ValId, I);
end;

procedure SetSelectedList(var List: TStringList; const ValId: string;
  const NewVal: Boolean);
var
  I: Integer;
begin
  if List = nil then
  begin
    List := TStringList.Create;
    List.Sorted := True;
    List.Duplicates := dupIgnore;
  end;

  if NewVal then
    List.Add(ValId)
  else begin
    if List.Find(ValId, I) then
      List.Delete(I);
  end;
end;

var
  FNoSaveDataDir: Boolean;

function Date2SQLDate(const Date: TDate): string;
begin
  Result := FormatDateTime(SSQLDateFormat, Date);
end;

function Time2SQLTime(const Date: TTime): string;
begin
  Result := FormatDateTime(SSQLTimeFormat, Date);
end;

function DateTime2SQLDateTime(const Date: TDateTime): string;
begin
  Result := FormatDateTime(SSQLDateTimeFormat, Date);
end;

var
  gMySQLOptionsCommaText: string = '';
function ReadMySQLOptionsCommaText: string;
begin
   if gMySQLOptionsCommaText = '' then
     gMySQLOptionsCommaText := Reg.ReadString(srDBMySQLEmbededArgs, sDefaultMySQLEmbededArgs);
   Result := gMySQLOptionsCommaText;
end;

function ReadMySQLParam(const ParamName: string): string;
begin
  with TStringList.Create do
  try
    CommaText := ReadMySQLOptionsCommaText;
    Result := Values[ParamName];
  finally
    Free;
  end;
end;

function DataDir: String;
begin
  if AlternateDataDir = '' then
  begin
    Result := ReadXOption(SDataDir, VClubWorkPath + 'Data');
    AlternateDataDir := Result;
    if not FNoSaveDataDir then
      WriteXOption(SDataDir, Result, True);
  end
    else
      Result := AlternateDataDir;
  if not DirectoryExists(Result) then
    ForceDirectories(Result);
end;

function CharsetsDir: string;
begin
  Result := ReadXOption(SCharSetsDir, ReadMySQLParam('--character-sets-dir'));
  if Result = '' then
    Result := IncludeTrailingPathDelimiter(DataDir) + 'share\charsets'
end;

function LanguageDir: string;
begin
  Result := ReadXOption(sLanguageDir, ReadMySQLParam('--language'));
  if Result = '' then
    Result := IncludeTrailingPathDelimiter(DataDir) + 'share\spanish';
end;

function MySQLDataDir: string;
begin
  Result := ReadXOption(sMySQLDataDir, ReadMySQLParam('--datadir'));
  if Result = '' then
    Result := IncludeTrailingPathDelimiter(DataDir) + 'data';
end;

Function GetBackUpDir: String;
Begin
  if AlternateBackUpDir = '' then
  begin
    Result := ReadXOption(SBackUpDir, VClubWorkPath + 'Respaldo');
    AlternateBackupDir := Result;
    //WriteXOption(SBackUpDir, Result, True);
  end
    else
      Result := AlternateBackupDir;
  if not DirectoryExists(Result) then
    ForceDirectories(Result);
end;


procedure CheckNoBasia(DS: TDataSet; const Msg: String = '');
begin
  if DS.IsEmpty then
  begin
    if Msg <> '' then
      InfoDlg(Msg);
    SysUtils.Abort;
  end;
end;

procedure PostRec(const Ds: TDataSet);
begin
  if Ds.State in [dsInsert, dsEdit] then
    Ds.Post;
end;

procedure EditRec(const Ds: TDataSet);
begin
  if (Ds.State <> dsInsert) and (Ds.State <> dsEdit) then
    Ds.Edit;
end;

function VarToDate(const V: Variant): TDate;
begin
  Result := 0;
  if V <> Null then
   Result := V;
end;

(*procedure InternalRestructTable(Table: TZTable; const Pack: Boolean;
  PassPhrase: string);
begin
{ RestructTable y InternalRestructTable ya no se usan con ZeozDBO
  pero se mantiene su declaracion solo para referecias }
end;

procedure RestructTable(Table: TZTable);
begin
{ RestructTable y InternalRestructTable ya no se usan con ZeozDBO
  pero se mantiene su declaracion solo para referecias }
  InternalRestructTable(Table, True, SequirityOptions.DBPdxPassword);
end;*)

 { TModulo }

function TModulo.IsKeyViolException(E: Exception): Boolean;
begin
  Result := E is EZDatabaseError and (EZDatabaseError(E).ErrorCode = 1062);
end;

procedure TModulo.SaltarACliente(ClienteId: String);
begin
  if tblClientes.Locate(tblClientesCarned.FieldName, ClienteId, [loCaseInsensitive]) then
    VC2MainForm.SetPag(VC2MainForm.ClientesSec);
end;

procedure TModulo.SaltarAPelicula(PeliculaId: string);
begin
  if BuscarPelicula(PeliculaId) then
    VC2MainForm.SetPag(VC2MainForm.PeliculasSec);
end;

procedure TModulo.OpenSession;

  procedure CheckTablesExists;
  var
    C: Integer;
    Table: TVCTables;
    DBCreator: TDBCreator;
    LostTables: TStrings;
    LostTablesStr: string;
  begin
    DBCreator := CreateDBCreator;
    LostTables := TStringList.Create;
    try
      for Table := Low(TVCTables) to High(TVCTables) do
         if not DBCreator.TableExists(Table) then
           LostTables.AddObject(VClubTableNames[Table], TObject(Table));
      if LostTables.Count > 0 then
      begin
        LostTablesStr := '';
        for C := 0 to LostTables.Count - 1 do
          LostTablesStr := LostTablesStr + '      ' + LostTables[C] + sLineBreak;
        if ErrorDlg(Format(SFaltanTablas, [LostTablesStr]),
          MB_YESNO or MB_ICONERROR) = mrYes then
        begin
          for C := 0 to LostTables.Count - 1 do
            DBCreator.CreateTable(TVCTables(LostTables.Objects[C]));
        end;
      end;
    finally
      LostTables.Free;
      DBCreator.Free;
    end;
  end;

  procedure ReadMySQLArgs(Props: TStrings);
  const
    sServArg = 'ServerArgument%d=%s';
  var
    C: Integer;
  begin
    with TStringList.Create do
    try
      CommaText := ReadMySQLOptionsCommaText;
      Values['--datadir'] := MySQLDataDir;
      Values['--character-sets-dir'] := CharsetsDir;
      Values['--language'] := LanguageDir;
      for C := 0 to Count - 1 do
        Props.Add(Format(sServArg, [C + 1, Strings[C]]));
    finally
      Free;
    end;
    // Para ahorrar unos cuantos bytes de memoria
    gMySQLOptionsCommaText := '';
  end;

begin
  Cerrando := False;
  DelOldAutobackups := False;

  try
    BackUpDir := GetBackUpDir;

    with Reg do
    begin
      FDBEngineEmbeded := ReadBool(srDBMySQLEmbeded, True);
      if FDBEngineEmbeded then
      begin
        DBConnection.Protocol := sZeosDriverMySQLEmbded;
        DBConnection.Properties.Text := 'compress=yes' + sLineBreak +
                                        'dbless=no' + sLineBreak +
                                        'useresult=no' + sLineBreak +
                                        'timeout=30';
        ReadMySQLArgs(DBConnection.Properties);
      end else
      begin
        DBConnection.Protocol := sZeosDriverMySQL;
        DBConnection.HostName := ReadString(srDBHostName, DBConnection.HostName);
        DBConnection.User := ReadString(srDBUserName, DBConnection.User);
        DBConnection.Password := ReadString(srDBPassword, DBConnection.Password);
        DBConnection.Port := ReadInteger(srDBPort, DBConnection.Port);
      end;
      if DemoData then
          DBConnection.Database := ReadString(srDBDatabaseNameDemoMySQL, 'hmvclubdemo')
       else
          DBConnection.Database := ReadString(srDBDatabaseNameMySQL, 'hmvclub');
    end;


    if FNotConnectDataBase then
      Exit;

    with CreateDBCreator do
    try
      if not DataBaseExists then
      begin
        if ErrorDlg(SNoDataBase, MB_YESNO or MB_ICONERROR) = mrYes then
        begin
          CreateDatabase;
          CreateTables;
          CreateTriggers;
        end;
      end;
    finally
      Free;
    end;

    DBConnection.Connect;
  except
    on E: Exception do
      HandleConnectException(E);
  end;

  if FNotOpenTables then
    Exit;

  try
    CheckTablesExists;
  except
    Application.HandleException(Self);
  end;

  OpenDone := False;
  try
    AbrirTabla(tblClientes);
    AbrirTabla(tblPeliculas);
    AbrirTabla(tblFormatos);
    qryAlquiladasClientes.Open;
    qryAlquiladasPeliculas.Open;
  except
    Application.HandleException(Self);
  end;
  OpenDone := tblClientes.Active and  tblPeliculas.Active;
end;

procedure TModulo.CloseSession;
var
  C: Cardinal;
  Tabla: TZTable;
begin
  FreeAndNil(FAlquiladasSelectedList);
  for C := 0 to ComponentCount - 1 do
   if Components[C] is TZTable then
   begin
     Tabla := TZTable(Components[C]);
     if Tabla.Active then
       Tabla.Close
     else
       // Para que se ejecute el evento BeforeClose
       /// Solo si las copias de respaldo automaticas estas activadas
       if MustDoAutoBackup then
       begin
         if Assigned(Tabla.BeforeClose) and not FNotOpenTables then
         begin
           Tabla.Open;
           Tabla.Close;
         end;
       end;
   end;
   DBConnection.Disconnect;
end;

Procedure TModulo.BloquearDataControls(Contenedor: TWinControl; Bloquear: Boolean);

  Function SeBloquea(Field: TField): Boolean;
  var
    DS: TDataSet;
  Begin
    if Field <> nil then DS := Field.DataSet else DS := nil;
    Result := Bloquear and (DS <> nil) and (not DS.IsEmpty) and (DS.State <> dsInsert);
  end;

const
  Colors: Array[Boolean] of TColor = (clWindow, clBtnface);

var
  C: Integer;
  Control: TControl;
Begin
  if Contenedor <> nil then
  For C := 0 to Contenedor.ControlCount - 1 do
  begin
    Control := Contenedor.Controls[C];
    if Control is TWinControl then
    Begin
      BloquearDataControls(TWinControl(Control), Bloquear);
      if Control is TDBEdit then
      with TDBEdit(Control)  do
      begin
        ReadOnly := SeBloquea(Field);
        if Reg.ReadBool(SChangeReadOnlyColor, True) then
          Color := Colors[ReadOnly];
      end else
      if Control is TDBMemo then
      with TDBMemo(Control) do
      begin
        ReadOnly := SeBloquea(Field);
        if Reg.ReadBool(SChangeReadOnlyColor, True) then
          Color := Colors[ReadOnly];
      end else
      if Control is TDBComboBox then
      with TDBComboBox(Control) do
      begin
        ReadOnly := SeBloquea(Field);
        if Reg.ReadBool(SChangeReadOnlyColor, True) then
          Color := Colors[ReadOnly];
      end else
      if Control is TDateTimePicker then
      with TDateTimePicker(Control) do
      begin
        Enabled := not SeBloquea(tblClientesNacimiento);
        if Reg.ReadBool(SChangeReadOnlyColor, True) then
          Color := Colors[not Enabled];
      end;
    end;
  end;
end;


procedure TModulo.AgregarALlaVistas;
begin
  with TZQuery.Create(Self) do
  try
    BeforeOpen := DataSetBeforeOpen;
    SQL.Text := Format(SSQLSelectFromVistas,
      [tblClientesCarned.Value, qryAlquiladasClientesPeliculaId.Value]);
   Open;
    if RecordCount > 0 then
    begin
      Edit;
      FieldByName('LastDate').AsDateTime := qryAlquiladasClientesFecha.Value;
      FieldByName('LastReturn').AsDateTime := Date;
      with FieldByName('Count') do
        AsInteger := AsInteger + 1;
      Post;
      Close;
    end else
    begin
      Close;
      SQL.Text := Format(SSQLInsertIntoVistas, [tblClientesCarned.Value,
       qryAlquiladasClientesPeliculaId.Value, Date2SQLDate(qryAlquiladasClientesFecha.Value), '1',
         Date2SQLDate(Date)]);
      ExecSQL;
      Close;
    end;
  finally
    Free;
  end;
end;

function GetUniqueDateString: string;
// Devuelve un valor unico segun la fecha, hora y tiempo de ejecución de OS
const
  sFormatDateTime = 'dddd mm/dd/yyyy hh:nn:ss:zzz';
begin
  Result := FormatDateTime(sFormatDateTime, Now) + ' - ' + IntToHex(GetTickCount, 4);
end;

function GetAlquiladaId: string;
// Calcula un hash MD5 para que sirba de Id para las peliculas alquiladas.
begin
  Result := MD5OfString(GetUniqueDateString);
end;

function GetUniqueId32: Longint;
// Calcula un hash de 32 bits para que sirba de Id unico para las entradas
// de conta.db y deudas.db. Se usa un hash de 32 bits en lugar del MD5 para
// mantener compativilidad con datos de versiones anteriores.
var
   Str: string;
begin
  Str := GetUniqueDateString;
  Result := GetCRC32(PChar(Str)^, Length(Str));
end;

procedure TModulo.AgregarPeliculaACliente(Const Devolucion: TDateTime);
begin
  if tblPeliculasDisponible.Value > 0 then
  begin
    if tblClientesCarned.Value <> '' then
    begin
      qryAlquiladasClientes.Append;
      qryAlquiladasClientesClienteId.Value := tblClientesCarned.Value;
      qryAlquiladasClientesPeliculaId.Value := tblPeliculasCodigo.Value;
      qryAlquiladasClientesFecha.Value := Now;
      qryAlquiladasClientesPrecio.Value := tblPeliculasPrecio.Value;
      qryAlquiladasClientesDevolucion.Value := Devolucion;
      qryAlquiladasClientesPagada.Value := False;
      qryAlquiladasClientesCortesia.Value := False;
      qryAlquiladasClientesMultaCancelada.Value := False;
      qryAlquiladasClientesId.Value := GetAlquiladaId;
      PostRec(qryAlquiladasClientes);
      UpdatePeliculasDisponibleCount(-1);
      qryAlquiladas.Close;
    end
      else
        AtencionDlg(Format(SNoValidCarned, [tblClientesNombre.Value]) + sLineBreak + SCarnedAtLeast1Char);
  end else
    AtencionDlg(Format(SNoDisponibles, [tblPeliculasTitulo.Value]));
end;

Function TModulo.BuscarPelicula(Const Id: String): Boolean;
Begin
  Result := (tblPeliculasCodigo.Value = Id) or
    tblPeliculas.Locate(tblPeliculasCodigo.FieldName, Id, [loCaseInsensitive]);
end;

Procedure TModulo.LlamarACliente;
Begin
  Llamar(tblClientesNombre.Value, tblClientesTelefono.Value);
end;

Procedure TModulo.MensajeACliente;
Begin
  ShellExecute(Application.Handle, nil,
   PChar('mailto:' + tblClientesEMail.Value),
     nil, nil, 1);
end;

Procedure TModulo.CambiarNacimientoDeCliente(Const Fecha: TDate);
Begin
  EditRec(tblClientes);
  tblClientesNacimiento.Value := Fecha;
end;


procedure TModulo.DataModuleCreate(Sender: TObject);
begin
{$IFDEF VCLUB_USE_SQLMON}
  with TZSQLMonitor.Create(Self) do
  begin
    AutoSave := True;
    Active := True;
    FileName := IncludeTrailingPathDelimiter(DatabaseDirectory) + 'slqmon.log';
  end;
{$ENDIF}
  try
    FlushLimit := Reg.ReadInteger(SFlushLimit, 0);
    FAutoRefreshDataSet := Reg.ReadBool(srDBAutoRefreshDatasets, True);
  except end;
  BackupDateTime := 0;
  NotUpdateRegistryBackupInfo := False;
  AutoBackupDir := '';
  OpenSession;
  FExecuteManualTriggers := Reg.ReadBool(srDBUseManualTriggers, FDBEngineEmbeded);
end;

procedure TModulo.tblClientesAfterScroll(DataSet: TDataSet);
begin
  if (VC2MainForm <> nil) and (not tblClientes.ControlsDisabled) then
  with VC2MainForm do
  begin
   ApplicationHint;
   if AgregarPeliculasFrm <> nil then
     AgregarPeliculasFrm.CalcularFachaDevolucion;
   if ClientesVistaForm <> nil then
   begin
     ClientesVistaForm.CargarFoto;
     ClientesVistaForm.UpdateMoroLbl;
   end;
   AgregarPeliculasFrm.Caption := Format(SAgregarALista, [tblClientesNombre.Value]);
  end;
  if (VC2MainForm <> nil) then
    VC2MainForm.PeliculasGrd.FirstColumnCheckChecked := False;
  FreeAndNil(FAlquiladasSelectedList);
end;

procedure TModulo.tblClientesBeforeDelete(DataSet: TDataSet);
begin
  if not SequirityOptions.OpBorraClientes then
    CheckIfAdmin;

  if PreguntaDlg(Format(SBorrarCliente, [tblClientesNombre.Value]),
    mbPreguntaDefBtn2) <> mrYes then SysUtils.Abort;
  DeleteFile(tblClientesFoto.Value);

  try
    VC2MainForm.PagControlChange(nil);
    qryAlquiladasClientes.DisableControls;
    try
      qryAlquiladasClientes.First;
      while qryAlquiladasClientes.RecordCount > 0 do
        qryAlquiladasClientes.Delete;
     finally
       qryAlquiladasClientes.EnableControls;
     end;
  except
    { nada }
  end;
end;

procedure TModulo.tblPeliculasBeforeDelete(DataSet: TDataSet);
begin
  if not SequirityOptions.OpBorraPeliculas then
    CheckIfAdmin;

  if PreguntaDlg(Format(SBorrarPelicula, [tblPeliculasTitulo.Value]),
    mbPreguntaDefBtn2) <> mrYes then SysUtils.Abort;
  DeleteFile(tblPeliculasFoto.Value);
end;

procedure TModulo.tblPeliculasAfterScroll(DataSet: TDataSet);
begin
  if (VC2MainForm <> nil) and (not tblPeliculas.ControlsDisabled) then
  with VC2MainForm do
  begin
    ApplicationHint;
    if PeliculasVistaForm <> nil then
       PeliculasVistaForm.CargarFoto;

     if AgregarPeliculasFrm <> nil then
     AgregarPeliculasFrm.CodigoPelicula.Text :=
       tblPeliculasCodigo.Value;
  end;
end;

procedure TModulo.tblPeliculasFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
Var
  Campo: TField;
begin
  Accept := True;

  if tblPeliculas.Filter <> '' then
    Exit;

  if VC2MainForm <> nil then
  with VC2MainForm do
  begin
    Campo := TField(PeliculasCampos.Items.Objects[PeliculasCampos.ItemIndex]);
    if Campo = nil then
      Exit;

    case Campo.DataType of
      ftInteger: Accept := EsNumero(PeliculasValor.Text) and
                 (Campo.AsInteger = StrToInt(PeliculasValor.Text));
      ftDate, ftString: Accept := TextoEn(PeliculasValor.Text, Campo.AsString);
    end;
  end;
end;

procedure TModulo.tblPeliculasPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if IsKeyViolException(E) then
  begin
    AtencionDlg(Format(SYaPelicula, [tblPeliculasCodigo.Value]));
    VC2MainForm.ResetFocusCtrl(nil, nbInsert);
    SysUtils.Abort;
  end;
end;

procedure TModulo.tblClientesPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if IsKeyViolException(E) then
  begin
    AtencionDlg(Format(SYaCliente, [tblClientesCarned.Value]));
    VC2MainForm.ResetFocusCtrl(nil, nbInsert);
    SysUtils.Abort;
  end;
end;

procedure TModulo.qryAlquiladasClientesPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if IsKeyViolException(E) then
  begin
    EditRec(qryAlquiladasClientes);
    qryAlquiladasClientesId.Value := GetAlquiladaId;
    Action := daRetry;
  end;
end;

procedure TModulo.GuardarCambios(DataSet: TDataSet);
begin
  { Al usar un gerstor de base de datos real ya no es nesesario guardar
    los cambios manuelmente pero ses deja el metodo para refercia futura
    pos si algun dia se vuelve a usar }
end;

procedure TModulo.tblPeliculasAfterInsert(DataSet: TDataSet);
begin
  if (VC2MainForm <> nil) and (VC2MainForm.PeliculasVistaRegilla <> nil) then
  if EditPelicula then
    PostRec(tblPeliculas)
  else
    tblPeliculas.Cancel;
end;

procedure TModulo.tblClientesAfterInsert(DataSet: TDataSet);
begin
  if (VC2MainForm <> nil) and (VC2MainForm.ClientesVistaRegilla <> nil) then
  if EditCliente then
    PostRec(tblClientes)
  else
    tblClientes.Cancel;
end;

procedure UpdateAutoBackupProgress;
begin
  Modulo.UpdateAutoBackupProgressForm;
end;

procedure TModulo.MantenerTabla(DataSet: TDataSet);
Var
  Tabla: TZTable;

  Procedure UpdEstatus(Const S: String);
  Begin
    if VC2MainForm = nil then Exit;
    VC2MainForm.UpdateStatusSimpleText(Format(S, [Tabla.TableName]));
  end;


begin
  if (not MustDoAutoBackup) or (not OpenDone) or DemoData or (VC2MainForm = nil) or
    (not VC2MainForm.Cerrando)  then Exit;
  Cerrando := True;

  Tabla := TZTable(DataSet);
  with Tabla do
  begin
    DisableControls;
    BeforeClose := nil;
    MasterSource := nil;
    Filtered := False;
  end;

  DelOldAutobackups := True;
  
  if BackupDateTime = 0 then
    BackupDateTime := Now;

  if AutoBackupDir = '' then
  begin
    AutoBackUpDir := IncludeTrailingPathDelimiter(BackupDir) +
    FormatDateTime('"vclub-autobackup-"mm"-"dd"-"yy"-"hh"-"nn"-"ss', BackupDateTime);
  end;

  with Tabla do
  begin
    if not DirectoryExists(AutoBackUpDir) then
      ForceDirectories(AutoBackUpDir);
      
    UpdEstatus(Format(SRespaldando, [Tabla.TableName]));
    CopiarRegistros(Tabla, AutoBackUpDir, UpdateAutoBackupProgress);

    if not NotUpdateRegistryBackupInfo then
    begin
      Reg.WriteDateTime(SUltimaA, BackupDateTime);
      Reg.WriteString(SAutoRespDir, AutoBackUpDir);
      NotUpdateRegistryBackupInfo := True;
    end;
  end;
end;

Var
   TmpDBPath: String = '';

procedure TModulo.tblClientesFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
Var
  Campo: TField;
begin
  Accept := True;

  if tblClientes.Filter <> '' then
    Exit;

  if VC2MainForm <> nil then
  with VC2MainForm do
  begin
    Campo := TField(ClientesCampos.Items.Objects[ClientesCampos.ItemIndex]);
    if Campo = nil then
      Exit;
      
    case Campo.DataType of
      ftInteger: Accept := EsNumero(ClientesValor.Text) and
                 (Campo.AsInteger = StrToIntDef(ClientesValor.Text, 0));
      ftBoolean, ftDate, ftString: Accept := TextoEn(ClientesValor.Text, Campo.AsString)
    end;
  end;
end;

procedure TModulo.tblPeliculasCopiasChange(Sender: TField);
begin
  if (tblPeliculas.State = dsInsert) then
    tblPeliculasDisponible.Value := Sender.AsInteger;
end;

procedure TModulo.DataSetBeforeOpen(DataSet: TDataSet);
begin
  if DataSet is TZAbstractRODataset then
    TZAbstractRODataset(DataSet).Connection := DBConnection;
  { Ya no se nesisata abrir la base de datos de manera exclusiba
  if DataSet is TZTable then
    TZTable(DataSet).Exclusive := DataExclusive; }
end;

procedure TModulo.AbrirTabla(const Tabla: TZTable; AbortIfNoOpen: Boolean = True);
begin
  try
    Tabla.Close;
    Tabla.Open;
  except
    Application.HandleException(Self);
    if (not Tabla.Active) and AbortIfNoOpen then
      ErrorFatal;
  end;
end;

function TModulo.DSGuardarCambios(DS: TDataSet): Boolean;
begin
  Result := True;
  try
    if (DS <> nil) and (DS.State in [dsInsert, dsEdit]) then
    begin
      if Reg.ReadBool(SAskChanges, True) then
        case PreguntaDlg(SDSGuardarCambios, mbPreguntaCancelar) of
          mrYes: DS.Post;
          mrNo: DS.Cancel;
          mrCancel: Result := False;
        end
      else
        DS.Post;
    end;
  except
    Application.HandleException(Self);
    Result := False;
  end;
end;


procedure TModulo.RestaurarRegistros(Const Tabla: TZTable; Const Dir: String;
      AMode: TRestoreMode = rmAppend);
begin
  if MismoDir(DatabaseDirectory, Dir) then
   DataBaseError(SMismoDir);

  RestoreSQLProcessor.Connection := DBConnection;

  RestoreSQLProcessor.Script.Clear;
  if AMode = rmReplase then
  begin
    RestoreSQLProcessor.Script.Add(sSQLBeginTransaction);
    RestoreSQLProcessor.Script.Add(Format('TRUNCATE TABLE  %s;', [Tabla.TableName]));
    RestoreSQLProcessor.Script.Add(sSQLEndTransaction);
    RestoreSQLProcessor.Execute;
  end;

  RestoreSQLProcessor.LoadFromFile(IncludeTrailingPathDelimiter(Dir) +
    ChangeFileExt(Tabla.TableName, sVClubSQLExt));
  RestoreSQLProcessor.Execute;
  RestoreSQLProcessor.Script.Clear;
end;

procedure TModulo.CopiarRegistros(Const Tabla: TDataSet; Const Dir: String;
  CallBackProc: TProcedure = nil);
var
  Bookmark: TBookmark;
  FileStream: TFileStream;
  Field: TField;
  C: Integer;
  SQLStatament, ColumnNames,
  ColumnValues: string;
  TableName: string;

const
  ColDelim = ', ';

  procedure WriteToFile(const S: string);
  begin
    FileStream.Write(PChar(S)^, Length(S));
  end;


  procedure TrimLastColDelim(var S: string);

    function HaveLastColDelim: Boolean;
    var
      Last: PChar;
    begin
      Result := False;
      if Length(S) >= Length(ColDelim) then
      begin
        Last := AnsiLastChar(S) - Length(ColDelim) + 1;
        Result := Last = ColDelim;
      end;
    end;

  begin
    if HaveLastColDelim then
      SetLength(S, Length(S) - Length(ColDelim)); 
  end;

  function GetHeader: string;
  var
    Serv, DBase, User, Table: string;
    ZTable: TZTable;
  begin
    Serv := '';
    DBase := '';
    User := '';
    Table := Tabla.Name;
    if Tabla is TZTable then
    begin
      ZTable := TZTable(Tabla);
      if FDBEngineEmbeded then
        Serv := 'Embedded'
      else
        Serv := ZTable.Connection.HostName;
      DBase := ZTable.Connection.Database;
      User := ZTable.Connection.User;
      Table := ZTable.TableName; 
    end;
    Result := Format(sBackupHeader, [NombreProd, Version,
      Serv, DBase, Table, User, Tabla.RecordCount,
      Date2SQLDate(Now), Time2SQLTime(Now)]);
  end;

begin
  if MismoDir(DatabaseDirectory, Dir) then
    DataBaseError(SMismoDir);

  if not DirectoryExists(Dir) then
    ForceDirectories(Dir);

  if Tabla.Active then
  begin
    Bookmark := Tabla.GetBookmark;
    try
      if Tabla is TZTable then
        TableName := TZTable(Tabla).TableName
      else
        TableName := Tabla.Name;

      FileStream := TFileStream.Create(IncludeTrailingPathDelimiter(Dir) +
        ChangeFileExt(TableName, sVClubSQLExt), fmCreate);
      try
        WriteToFile(GetHeader);
        ColumnNames := '';
        for C := 0 to Tabla.FieldCount - 1 do
        if Tabla.Fields[C].FieldKind = fkData then
        begin
          ColumnNames := ColumnNames + Tabla.Fields[C].FieldName;
          if C < Tabla.FieldCount - 1 then
            ColumnNames := ColumnNames + ColDelim;
        end;
        TrimLastColDelim(ColumnNames);

        WriteToFile(sSQLBeginTransaction + sLineBreak);
        Tabla.First;
        while not Tabla.Eof do
        begin
          ColumnValues := '';
          for C := 0 to Tabla.FieldCount - 1 do
          begin
            Field := Tabla.Fields[C];
            if Field.FieldKind = fkData then
            begin
              if Field.IsNull then
                ColumnValues := ColumnValues + 'NULL'
              else
              case Field.DataType of
                ftFloat, ftCurrency: ColumnValues := ColumnValues + Format('''%s''', [MyFloat2Str(Field.AsFloat)]);
                ftBoolean:
                   if Field.AsBoolean then
                     ColumnValues := ColumnValues +  '''Y'''
                   else
                     ColumnValues := ColumnValues +  '''N''';
                ftDate:
                  ColumnValues := ColumnValues + Format('''%s''', [Date2SQLDate(Field.AsDateTime)]);
                ftTime:
                  ColumnValues := ColumnValues + Format('''%s''', [Time2SQLTime(Field.AsDateTime)]);
                ftDateTime, ftTimeStamp:
                  ColumnValues := ColumnValues + Format('''%s''', [DateTime2SQLDateTime(Field.AsDateTime)]);
              else
                ColumnValues:= ColumnValues + Format('''%s''',
                  [StringReplace(Field.AsString, '''', '''''', [rfReplaceAll])]);
              end;
              if C <> Tabla.FieldCount - 1 then
                ColumnValues := ColumnValues + ColDelim;
            end;
          end;
          TrimLastColDelim(ColumnValues);
          SQLStatament := Format('INSERT INTO %s (%s) VALUES(%s);',
            [TableName, ColumnNames, ColumnValues]) + sLineBreak;
          if Assigned(CallBackProc) then
            CallBackProc;
          WriteToFile(SQLStatament);
          Tabla.Next;
        end;
        WriteToFile(sSQLEndTransaction);
      finally
        FileStream.Free;
      end;
      if Tabla.BookmarkValid(Bookmark) then
        Tabla.GotoBookmark(Bookmark);
    finally
      Tabla.FreeBookmark(Bookmark);
    end;
  end;
end;


function EscapeInvalidFileNameChars(const S: string): string;
const
  InvalidFileNameCharsCount = 9;
  InvalidFileNameChars: array[1..InvalidFileNameCharsCount] of Char = ('\','/',
    ':','?','*','"','<','>','|');
var
  C: Integer;
begin
  Result := S;
  for C := 1 to InvalidFileNameCharsCount do
    Result := StringReplace(Result, InvalidFileNameChars[C],
      '#' + IntToStr(Ord(InvalidFileNameChars[C])), [rfReplaceAll]);
end;

procedure TModulo.tblClientesCalcFields(DataSet: TDataSet);
begin
  tblClientesFoto.Value := ImagesPath + SCLi + EscapeInvalidFileNameChars(tblClientesCarned.Value) + '.jpg';
end;

procedure TModulo.tblPeliculasCalcFields(DataSet: TDataSet);
begin
  tblPeliculasFoto.Value := ImagesPath + SPel + EscapeInvalidFileNameChars(tblPeliculasCodigo.Value) + '.jpg';
end;

procedure TModulo.tblClientesAfterPost(DataSet: TDataSet);
var
  ConseptoAfiliacion: string;
  CuotaAfiliacion: Double;
begin
  if CliCarnedOldValue <> tblClientesCarned.Value then
  begin
    try
      if FExecuteManualTriggers then
      begin
        ExecManualTriggerOnUpdateClienteId(CliCarnedOldValue, tblClientesCarned.Value);
        qryAlquiladasClientes.Refresh;
      end;
    except
      { nada }
    end;
    RenameFile(ExtractFilePath(tblClientesFoto.Value) + SCli +
      CliCarnedOldValue + '.jpg', tblClientesFoto.Value);
  end;
  CliCarnedOldValue := tblClientesCarned.Value;
  GuardarCambios(DataSet);
  UpdateLockFields(DataSet);
  if FNewCliente and Reg.ReadBool(SAutoCobrarAfiliacion,
    {$IFDEF VCLUB_CUSTOM_BUILD_VIDEO_CENTRO}True{$ELSE}False{$ENDIF}) then
  begin
    ConseptoAfiliacion := Reg.ReadString(sConseptoAfiliacion, sDefaultConseptoAfiliacion);
    CuotaAfiliacion := Reg.ReadFloat(sCuotaAfiliacion, 2000);
    if Cobrar(ConseptoAfiliacion, CuotaAfiliacion) <> mrOk then
    begin
      if Reg.ReadBool(sAutoAddDeudaAfiliacion, True) then
      begin
        AddDeudaEntry(ConseptoAfiliacion, tblClientesCarned.Value, CuotaAfiliacion);
        VC2MainForm.UpdateMorosoLabel;
      end;
    end;
  end;
  FNewCliente := False;
end;

procedure TModulo.tblPeliculasAfterPost(DataSet: TDataSet);
begin
  if PeliCodigoOldValue <> tblPeliculasCodigo.Value then
  begin
    try
      if FExecuteManualTriggers then
      begin
        ExecManualTriggerOnUpdatePeliculaId(PeliCodigoOldValue, tblPeliculasCodigo.Value);
        qryAlquiladasPeliculas.Refresh;
      end;
    except
     { nada }
    end;
    RenameFile(ExtractFilePath(tblPeliculasFoto.Value) + SPel +
      PeliCodigoOldValue + '.jpg', tblPeliculasFoto.Value);
  end;
  PeliCodigoOldValue := tblPeliculasCodigo.Value;
  GuardarCambios(DataSet);
  UpdateLockFields(DataSet);
end;


///////////////////////////////////////////////////////////////////////////////

procedure InitDirs;
var
  C: Integer;
  Param: String;
begin
  for C := ParamCount - 1 downto 1 do
  begin
    Param := ParamStr(C);
    if SameText(Param, SDataDir + ':') then
      AlternateDataDir := ParamStr(C + 1) else
    if SameText(Param, SBackUpDir + ':') then
      AlternateBackupDir := ParamStr(C + 1) else
    if SameText(Param, SWorkDir + ':') then
      {* Setup workdir *}
  end;
  if DirectoryExists(VClubExePath + '_TestData') then
  begin
    FNoSaveDataDir := True;
    AlternateDataDir := VClubExePath + '_TestData';
  end;
end;

procedure TModulo.NoOpenIfNoIsAdmin(DataSet: TDataSet);
begin
  if ((DataSet = tblPeliculas) and (not SequirityOptions.OpAgregaPeliculas)) or
     ((DataSet = tblClientes) and (not SequirityOptions.OpAgregaClientes)) then
       CheckIfAdmin;

  if not EsAdministrador then
    LockFields(DataSet, False);
end;

procedure TModulo.tblClientesBeforePost(DataSet: TDataSet);

  procedure CheckValue(const Value, ErrorMessage: String);
  begin
    if Value = '' then
      ErrorDlg(ErrorMessage);
  end;

begin
  if tblClientesCarned.Value = '' then
  begin
    ErrorDlg(SCarnedAtLeast1Char);
    if (ClientesVistaFormCurInst <> nil) and (ClientesVistaFormCurInst.Visible) then
      ClientesVistaFormCurInst.CarnedEdt.SetFocus;
    SysUtils.Abort;
  end;
  if tblClientesNombre.Value = '' then
  begin
    ErrorDlg(SClienteAtLeast1Char);
    if (ClientesVistaFormCurInst <> nil) and (ClientesVistaFormCurInst.Visible) then
      ClientesVistaFormCurInst.NombreEdt.SetFocus;
    SysUtils.Abort;
  end;
  if tblClientesCedula.Value = '' then
  begin
    ErrorDlg(SCedulaAtLeast1Char);
    if (ClientesVistaFormCurInst <> nil) and (ClientesVistaFormCurInst.Visible) then
      ClientesVistaFormCurInst.CedulaEdt.SetFocus;
    SysUtils.Abort;
  end;
  if not CheckForDuplicate(ckCedula, tblClientesCedula.Value) then
    SysUtils.Abort;
  if not CheckForDuplicate(ckNombre, tblClientesNombre.Value) then
    SysUtils.Abort;
  FNewCliente := tblClientes.State = dsInsert;
end;

procedure TModulo.tblPeliculasBeforePost(DataSet: TDataSet);
begin
  if tblPeliculasCodigo.Value = '' then
  begin
    ErrorDlg(SCodigoAtLeast1Char);
    if (PeliculasVistaFormCurInst <> nil) and PeliculasVistaFormCurInst.Visible then
      PeliculasVistaFormCurInst.CodigoEdt.SetFocus;
    SysUtils.Abort;
  end;
  if tblPeliculasTitulo.Value = '' then
  begin
    ErrorDlg(STituloAtLeast1Char);
    if (PeliculasVistaFormCurInst <> nil) and PeliculasVistaFormCurInst.Visible then
      PeliculasVistaFormCurInst.TituloEdt.SetFocus;
    SysUtils.Abort;
  end;
  if tblPeliculasCopias.Value <= 0 then
  begin
    ErrorDlg(SCantidadMayor0);
    if (PeliculasVistaFormCurInst <> nil) and PeliculasVistaFormCurInst.Visible then
      PeliculasVistaFormCurInst.CopiasEdt.SetFocus;
    SysUtils.Abort;
  end;
  if tblPeliculasPrecio.Value <= 0 then
  begin
    ErrorDlg(SPrecioMayor0);
    if (PeliculasVistaFormCurInst <> nil) and PeliculasVistaFormCurInst.Visible then
      PeliculasVistaFormCurInst.PrecioEdt.SetFocus;
    SysUtils.Abort;
  end;
end;

procedure TModulo.qryAlquiladasClientesAfterDelete(DataSet: TDataSet);
begin
  GuardarCambios(DataSet);
  if qryMorosos.Active then
     qryMorosos.Refresh;
  if qryAlquiladas.Active then
    qryAlquiladas.Refresh;
  if (VC2MainForm <> nil) and (VC2MainForm.ClientesVistaForm <> nil) then
    VC2MainForm.ClientesVistaForm.UpdateMoroLbl;
end;

procedure TModulo.qryMorososBeforeOpen(DataSet: TDataSet);
begin
  DataSetBeforeOpen(DataSet);
  qryMorosos.SQL.Text := Format(SSQLMorosos, [Date2SQLDate(Date)]);
end;

procedure TModulo.DisableAllControls;
var
  C: Integer;
begin
  for C := 0 to ComponentCount - 1 do
    if Components[C] is TDataSet then
      TDataSet(Components[C]).DisableControls;
end;

procedure TModulo.EnableAllControls;
var
  C: Integer;
begin
  for C := ComponentCount - 1 downto 0 do
    if Components[C] is TDataSet then
      TDataSet(Components[C]).EnableControls;
end;

procedure TModulo.RefreshAllDataSets;
var
  C: Integer;
begin
  for C := 0 to ComponentCount - 1 do
    if Components[C] is TDataSet then
      with TDataSet(Components[C]) do
        if Active then Refresh;
end;

procedure TModulo.CreateDataBase(const ADataBaseName: string = '');
begin
  CloseSession;
  with CreateDBCreator(ADataBaseName) do
  try
    CreateDatabase;
    CreateTables;
    CreateTriggers;
  finally
    Free;
  end;
end;

function TModulo.DatabaseDirectory: string;
begin
    Result := DataDir;
end;

constructor TModulo.CreateNotOpen;
begin
  FNotOpenTables := True;
  FNotConnectDataBase := True;
  inherited Create(Application);
end;

procedure TModulo.DBConnectionBeforeConnect(Sender: TObject);
begin
  { Con ZeozDBO ya no es nesesario este evento pero se mantiene para referncia
    futara }
end;

procedure TModulo.qryAlquiladasClientesCalcFields(DataSet: TDataSet);
begin
  qryAlquiladasClientesRetraso.Value := DifDias(Date, qryAlquiladasClientesDevolucion.Value);
end;

procedure TModulo.qryAlquiladasClientesBeforeDelete(DataSet: TDataSet);
begin
  if BuscarPelicula(qryAlquiladasClientesPeliculaId.Value) then
    UpdatePeliculasDisponibleCount(1);
  SetAlquiladasSelected(qryAlquiladasClientesId.Value, False);
end;

procedure TModulo.tblClientesNewRecord(DataSet: TDataSet);
begin
  tblClientesAltamenteMoroso.Value := False;
end;

function TModulo.AddContaEntry(const Consepto, ClienteId: string;
  const Monto: Double): Integer;
begin
  with TZReadOnlyQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    BeforeOpen := DataSetBeforeOpen;
    repeat
      Close;
      Result := GetUniqueId32;
      SQL.Text := Format(sSQLSelectIdFromConta, [Result]);
      Open;
    until RecordCount = 0;

    Close;
    SQL.Text := Format(sSQLInsertConta, [Result, Date2SQLDate(SysUtils.Date),
    Time2SQLTime(SysUtils.Time), ClienteId, MyFloat2Str(Monto), Consepto]);
    ExecSQL;
  finally
    Free;
  end;
  if qryConta.Active then
    qryConta.Refresh;
end;

function TModulo.AddDeudaEntry(const Consepto, ClienteId: string;
  const Monto: Double): Integer;
begin
  with TZReadOnlyQuery.Create(Self) do
  try
    Connection := Modulo.DBConnection;
    BeforeOpen := DataSetBeforeOpen;
    repeat
      Close;
      Result := GetUniqueId32;
      SQL.Text := Format(sSQLSelectIdFromDeudas, [Result]);
      Open;
    until RecordCount = 0;

    Close;
    SQL.Text := Format(sSQLInsertDeudas, [Result, Date2SQLDate(SysUtils.Date),
    Time2SQLTime(SysUtils.Time), ClienteId, MyFloat2Str(Monto), Consepto]);
    ExecSQL;
  finally
    Free;
  end;
  qryDeudosos.Close;
end;

procedure TModulo.DBConnectionAfterConnect(Sender: TObject);
begin
  { Con ZeozDBO ya no es nesesario este evente pero se mantiene para referncia
    futara }
end;

procedure TModulo.LockFields(DataSet: TDataSet; const Lock: Boolean);
var
  NotInLockedDataSets: Boolean;

  function GetLockFields: TSetOfInteger;
  begin
    Result := [];
    NotInLockedDataSets := False;
    if DataSet = tblClientes then
      Result := SequirityOptions.ClientesModFields
    else if DataSet = tblPeliculas then
      Result := SequirityOptions.PeliculasModFields
    else
      NotInLockedDataSets := True;
  end;

var
  C: Integer;
  LockFields: TSetOfInteger;
begin
  LockFields := GetLockFields;
  if NotInLockedDataSets then
    Exit;
  for C := 0 to DataSet.FieldCount - 1 do
  begin
    if Lock then
      DataSet.FieldList[C].ReadOnly := (not (C in LockFields))
    else
      DataSet.FieldList[C].ReadOnly := False;
  end;
end;

procedure TModulo.LockAllFields(const Lock: Boolean);
begin
  LockFields(tblClientes, Lock);
  LockFields(tblPeliculas, Lock);
end;

procedure TModulo.UpdateLockFields(DataSet: TDataSet);
begin
  if not EsAdministrador then
    LockFields(DataSet, True);
end;

procedure TModulo.UpdatePeliculasDisponibleCount(
  const ValueToAdd: Integer);
var
  SaveDisponibleReadOnly: Boolean;
begin
  RefreshDataSetIfNeeded(tblPeliculas);
  EditRec(tblPeliculas);
  SaveDisponibleReadOnly := tblPeliculasDisponible.ReadOnly;
  tblPeliculasDisponible.ReadOnly := False;
  try
    tblPeliculasDisponible.Value := tblPeliculasDisponible.Value + ValueToAdd;
  finally
    tblPeliculasDisponible.ReadOnly := SaveDisponibleReadOnly;
  end;
  PostRec(tblPeliculas);
end;

function TModulo.PeliculasCountByCliente(const CountAnuladas: Boolean): Integer;
begin
  with TZQuery.Create(Self) do
  try
    BeforeOpen := DataSetBeforeOpen;
    Sql.Text := Format(SSQLPeliCountByCliente, [tblClientesCarned.Value]);
    Open;
    Result := FieldByName('Total').AsInteger;
  finally
    Free;
  end;
  Inc(Result, qryAlquiladasClientes.RecordCount);
  if CountAnuladas then
    Inc(Result, tblClientesAnuladasCount.Value);
end;

procedure TModulo.UpdateClientesCortesiaCount(const ValueToAdd: Integer);
var
  SaveReadOnly: Boolean;
  NewValue: Integer;
begin
  EditRec(tblClientes);
  SaveReadOnly := tblClientesCortesiaCount.ReadOnly;
  tblClientesCortesiaCount.ReadOnly := False;
  try
    NewValue := tblClientesCortesiaCount.Value + ValueToAdd;
    NoNegativo(NewValue);
    tblClientesCortesiaCount.Value := NewValue;
  finally
    tblClientesCortesiaCount.ReadOnly := SaveReadOnly;
  end;
  PostRec(tblClientes);
end;

function TModulo.EstaPeliculaSePaga: Boolean;
begin
  Result := (not qryAlquiladasClientesPagada.Value) and
    (not qryAlquiladasClientesCortesia.Value);
end;

function TModulo.EstaPeliculaTieneDeuda: Boolean;
begin
  Result := (not qryAlquiladasClientesMultaCancelada.Value) and
    (qryAlquiladasClientesRetraso.Value > 0);
end;

function TModulo.GetRecordCount(const TableName: string): Integer;
begin
  with TZReadOnlyQuery.Create(Self) do
  try
    BeforeOpen := DataSetBeforeOpen;
    SQL.Text := 'SELECT COUNT(*) AS Total FROM ' + TableName;
    Open;
    Result := FieldByName('Total').AsInteger;
  finally
    Free;
  end;
end;

procedure TModulo.qryAutorizaNewRecord(DataSet: TDataSet);
begin
  qryAutorizaClienteId.Value := tblClientesCarned.Value;
end;

procedure TModulo.qryAutorizaPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if IsKeyViolException(E) then
  begin
    AtencionDlg(SNoDupli);
    SysUtils.Abort;
  end;
end;


procedure TModulo.tblFormatosBeforeEdit(DataSet: TDataSet);
begin
  if (not SequirityOptions.OpModOpciones) then
     CheckIfAdmin;
end;

procedure TModulo.GetFormatoList(List: TStrings);
begin
  CheckDefaultFormatoList;
  List.BeginUpdate;
  tblFormatos.DisableControls;
  try
    List.Clear;
    tblFormatos.First;
    while not tblFormatos.Eof do
    begin
      List.Add(Modulo.tblFormatosFormato.Value);
      tblFormatos.Next;
    end;
  finally
    tblFormatos.EnableControls;
    List.EndUpdate;
  end
end;

procedure TModulo.tblFormatosPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
  if IsKeyViolException(E) then
  begin
    AtencionDlg(Format(SFormatoDuplicado, [tblFormatosFormato.Value]));
    tblFormatosShowGridEditor(DataSet);
    SysUtils.Abort;
  end;
end;

procedure TModulo.tblFormatosBeforeDelete(DataSet: TDataSet);
begin
  tblFormatosBeforeEdit(DataSet);
  if PreguntaDlg(Format(SBorrarFormato, [tblFormatosFormato.Value]),
    mbPreguntaDefBtn2) <> mrYes then SysUtils.Abort;
end;

procedure TModulo.CheckDefaultFormatoList;
var
  MultaDefault: Double;
  SaveBeforePost: TDataSetNotifyEvent;
begin
  if tblFormatos.RecordCount = 0 then
  begin
    // Se desactiva el evento BeforePost para pasar por alto el sistema de
    // "seguridad"
    SaveBeforePost := tblFormatos.BeforePost;
    tblFormatos.BeforePost := nil;
    try
      MultaDefault := Reg.ReadFloat(SMontoExtraV, 200);
      tblFormatos.Append;
      tblFormatosFormato.Value := sDVD;
      tblFormatosMulta.Value :=  Reg.ReadFloat(SMontoExtraD, MultaDefault);
      tblFormatos.Append;
      tblFormatosFormato.Value := sVHS;
      tblFormatosMulta.Value :=  MultaDefault;
      PostRec(tblFormatos);
    finally
      tblFormatos.BeforePost := SaveBeforePost;
    end;
  end;
end;

procedure TModulo.tblFormatosShowGridEditor(DataSet: TDataSet);
begin
  if FormatosFrm <> nil then
    FormatosFrm.FormatosGrid.ShowEditor;
end;

procedure TModulo.qryAutorizaShowGridEditor(DataSet: TDataSet);
begin
  if ClientesAdicionalFrm <> nil then
    ClientesAdicionalFrm.DBGrid.ShowEditor;
end;

procedure TModulo.qryAutorizaCalcFields(DataSet: TDataSet);

  function GetRecordHash: string;
  begin
    Result := qryAutorizaNombre.Value + qryAutorizaCedula.Value + qryAutorizaRelacion.Value;
    Result := IntToHex(GetCRC32(PChar(Result)^, Length(Result)), 4);
  end;

begin
  qryAutorizaFoto.Value := ImagesPath + SCLi + EscapeInvalidFileNameChars(qryAutorizaClienteId.Value) +
      Format('-%s.jpg', [GetRecordHash]);
end;

procedure TModulo.qryAutorizaBeforeDelete(DataSet: TDataSet);
begin
  DeleteFile(qryAutorizaFoto.Value);
end;

procedure TModulo.qryAutorizaAfterScroll(DataSet: TDataSet);
begin
  AutorizaOldFotoValue := qryAutorizaFoto.Value;
  AutorizaRecordModified := False;
  if ClientesAdicionalFrm <> nil then
    ClientesAdicionalFrm.CargarFoto;
end;

procedure TModulo.qryAutorizaAfterPost(DataSet: TDataSet);
begin
  if AutorizaRecordModified then
    RenameFile(AutorizaOldFotoValue, qryAutorizaFoto.Value);
  AutorizaOldFotoValue := qryAutorizaFoto.Value;
end;

procedure TModulo.AutorizaFieldChange(Sender: TField);
begin
  AutorizaRecordModified := True;
end;

function TModulo.ImagesPath: string;
begin
  Result := IncludeTrailingPathDelimiter(DatabaseDirectory) + sImagesDir + PathDelim;
end;

procedure TModulo.ExecuteSQL(const aSQL: string);
begin
  with TZSQLProcessor.Create(nil) do
  try
    Connection := DBConnection;
    Script.Text := aSQL;
    Execute;
  finally
    Free;
  end;
end;

function TModulo.CreateDBCreator(aDataBaseName: string = ''): TDBCreator;
begin
  if aDataBaseName = '' then
    aDataBaseName := DBConnection.Database;
  Result := TDBCreator.Create(FDBEngineEmbeded, DBConnection.Properties,
     ADataBaseName, DBConnection.HostName, DBConnection.User,
       DBConnection.Password);
end;

procedure TModulo.RestoreSQLProcessorError(Processor: TZSQLProcessor;
  StatementIndex: Integer; E: Exception;
  var ErrorHandleAction: TZErrorHandleAction);
begin
  ErrorHandleAction := eaSkip;
  HandleException(Processor, E, True);
end;

function TModulo.TodalDeudosos: Double;
var
  SavePos: TBookmark;
begin
  Result := 0.0;
  SavePos := qryDeudosos.GetBookmark;
  qryDeudosos.DisableControls;
  try
    qryDeudosos.First;
    while not qryDeudosos.Eof do
    begin
      Result := qryDeudososTotal.Value + Result;
      qryDeudosos.Next;
    end;
    qryDeudosos.GotoBookmark(SavePos);
  finally
    qryDeudosos.EnableControls;
    qryDeudosos.FreeBookmark(SavePos);
  end;
end;

procedure TModulo.qryAlquiladasClientesAfterPost(DataSet: TDataSet);
begin
  if qryAlquiladas.Active then
    qryAlquiladas.Refresh;
end;


procedure TModulo.RefreshDataSetIfNeeded(DS: TDataSet);
begin
  if FDBEngineEmbeded or (not FAutoRefreshDataSet) then
    Exit;
  DS.Refresh;
end;

function TModulo.MustDoAutoBackup: Boolean;

  function EsDiaPar: Boolean;
  var
    Dia, Mes, Ano: Word;
  begin
    DecodeDate(Date, Ano, Mes, Dia);
    Result := Dia mod 2 = 0;
  end;

begin
  Result := EsDiaPar and (not Reg.ReadBool(SCopiaDes, DefCopiaDes));
end;

procedure TModulo.EndAutoBackupProgressForm;
begin
    FreeAndNil(FAutoBackupProgressForm);
end;

procedure TModulo.StartAutoBackupProgressForm(const TotalReg: Integer);
begin
  FAutoBackupProgressForm := TProgresFrm.Create(nil);
  FAutoBackupProgressForm.InitProgress(TotalReg);
  FAutoBackupProgressForm.Caption := SCopiandoDatos;
end;

procedure TModulo.UpdateAutoBackupProgressForm;
begin
  if FAutoBackupProgressForm = nil then
    Exit;
  if FAutoBackupProgressForm.Canceled then
    ABort;
  FAutoBackupProgressForm.UpdateProgress;
end;

function TModulo.GetAlquiladasSelected(const AlquiladaId: string): Boolean;
begin
  Result := GetSelectedList(FAlquiladasSelectedList, AlquiladaId);
end;

procedure TModulo.SetAlquiladasSelected(const AlquiladaId: string;
  const NewVal: Boolean);
begin
  SetSelectedList(FAlquiladasSelectedList, AlquiladaId, NewVal);
end;

function TModulo.GetAlquiladasSelectedCount: Integer;
begin
  if FAlquiladasSelectedList = nil then
    Result := 0
  else
    Result := FAlquiladasSelectedList.Count;
end;

function TModulo.GetAlquiladasSelectedTitles: string;
begin
  Result := sLineBreak + sLineBreak;
  qryAlquiladasClientes.First;
  while not qryAlquiladasClientes.Eof do
  begin
    if GetAlquiladasSelected(qryAlquiladasClientesId.Value) then
      Result := Result + '    ' + qryAlquiladasClientesPelicula.Value + sLineBreak;
    qryAlquiladasClientes.Next;
  end;
end;

procedure TModulo.HandleConnectException(E: Exception);

  procedure CheckConnected(E: Exception);
  begin
    if not DBConnection.Connected then
    begin
      EditDBParams(Format(sSQLConnectError, [E.Message]));
      Halt(1);
    end;
  end;

begin
  //ShowMEssage(E.ClassName);
  if E is EZSQLException then
  begin
    //ShowMessage(IntToStr(EZSQLException(E).ErrorCode));
    case EZSQLException(E).ErrorCode of
      2005: begin
               EditDBParams(Format(sNoSeConectoMySQLnoHost, [DBConnection.Database]));
               Halt(1);
             end;
      2003: begin
               EditDBParams(Format(sNoSeConectoMySQL, [DBConnection.Database]));
               Halt(1);
             end;
       1045: begin
               EditDBParams(Format(sNoSeConectoMySQLBadUser, [DBConnection.Database]));
               Halt(1);
             end;
       1130: begin
               EditDBParams(Format(SNoRemoteHostAllwed, [DBConnection.User,
                 DBConnection.Database, DBConnection.HostName]));
               Halt(1);
             end;
             // Aparantemente aunque se de este error la applicacion sigue teniendo
             // acceso a la base de datos y puede leer y modificar datos
       1044: ErrorDlg(E.Message + sLineBreak + sLineBreak +
                Format(SNoRemoteHostAllwed, [DBConnection.User,
                   DBConnection.Database, DBConnection.HostName]));
       else
         CheckConnected(E);
     end;
   end else
     CheckConnected(E);
     if (FDBEngineEmbeded and (not LibraryLoaderEmbedded.Loaded)) or not LibraryLoader.Loaded then
       ErrorFatal(sNolibMySQL);
end;

procedure TModulo.ExecManualTriggerOnUpdateClienteId(const OldClienteId,
  NewClienteId: string);
const
  sOldClienteId = 'OLD.Carned';
  sNewClienteId = 'NEW.Carned';
var
  S: string;
begin
  with TVClubSQLDataDefinitionScript.Create do
  try
    S := StringReplace(GetTriggerExecBodyScript(vctOnUpdateClienteId),
      sOldClienteId, Format('''%s''', [OldClienteId]), [rfReplaceAll, rfIgnoreCase]);
    S := StringReplace(S, sNewClienteId, Format('''%s''', [NewClienteId]),
      [rfReplaceAll, rfIgnoreCase]);
    SQLProcessor.Script.Text := S;
    SQLProcessor.Execute;
  finally
    Free;
  end;
end;

procedure TModulo.ExecManualTriggerOnUpdatePeliculaId(const OldPeliculaId,
  NewPeliculaId: string);
const
  sOldPeliculaId = 'OLD.Codigo';
  sNewPeliculaId = 'NEW.Codigo';
var
  S: string;
begin
  with TVClubSQLDataDefinitionScript.Create do
  try
    S := StringReplace(GetTriggerExecBodyScript(vctOnUpdatePeliculaId),
      sOldPeliculaId, Format('''%s''', [OldPeliculaId]), [rfReplaceAll, rfIgnoreCase]);
    S := StringReplace(S, sNewPeliculaId, Format('''%s''', [NewPeliculaId]),
      [rfReplaceAll, rfIgnoreCase]);
    SQLProcessor.Script.Text := S;
    SQLProcessor.Execute;
  finally
    Free;
  end;
end;

procedure TModulo.tblClientesBeforeEdit(DataSet: TDataSet);
begin
  CliCarnedOldValue := tblClientesCarned.Value;
end;

procedure TModulo.tblPeliculasBeforeEdit(DataSet: TDataSet);
begin
  PeliCodigoOldValue := tblPeliculasCodigo.Value;
end;

initialization
  try
    DemoData := FindCmdLineSwitch('DemoData', SC, True);
    InitDirs;
  except
    { No quiero que por un error minimo el programa deje de funcionar }
  end;
finalization
end.
