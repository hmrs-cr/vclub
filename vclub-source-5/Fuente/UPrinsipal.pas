unit UPrinsipal;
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

{ Ventana principal - la parte mas importante del programa }

{ $Id: UPrinsipal.pas,v 1.23 2007/07/23 20:07:47 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HMUtils, ComCtrls, ToolWin, ExtCtrls, DBCtrls, ImgList, StdCtrls,
  UClientesVistaRegilla, UClientesVistaForm, UPeliculasVistaRegilla,
  UPeliculasVistaForm, EditGrd, Menus, DBGrids, Grids, Db, ZDataSet,
  JPEG, ActnList, Buttons, HMDBGrid, VClubConsts, ZAbstractRODataset,
  ZAbstractDataset, HMSplashScreen;

type
  TVista = (vNinguna, vForm, vGrid);

  TVCInfoTabSheet = class(TTabSheet)
  private
    FOnTabActivated: TNotifyEvent;
    FOnUpdateHint: TNotifyEvent;
  public
    property OnTabActivated: TNotifyEvent read FOnTabActivated write FOnTabActivated;
    property OnUpdateHint: TNotifyEvent read FOnUpdateHint write FOnUpdateHint;
    procedure DoOnTabActivated;
    procedure DoOnUpdateHint;
  end;

  TVC2MainForm = class(TForm)
    PagControl: TPageControl;
    EstadoBar: TStatusBar;
    ClientesSec: TTabSheet;
    PeliculasSec: TTabSheet;
    ClientesHerrBar: TToolBar;
    PeliculasHerrBar: TToolBar;
    ClientesNavegador: TDBNavigator;
    PeliculasNavegador: TDBNavigator;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    BuscarClienteEdt: TEdit;
    ToolButton5: TToolButton;
    ToolButton1: TToolButton;
    Imagenes: TImageList;
    PeliculasIndex: TComboBox;
    PeliculasValor: TEdit;
    ToolButton4: TToolButton;
    PeliculasCampos: TComboBox;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ClientesIndex: TComboBox;
    MorososSec: TTabSheet;
    MorososGrd: THMDBGrid;
    MorososHerBar: TToolBar;
    ClientesDetallePanel: TPanel;
    PeliculasGrd: THMDBGrid;
    Panel4: TPanel;
    Label8: TLabel;
    MostrarVentanaBtn: TButton;
    QuitarPeliculaBtn: TButton;
    CobrarBtn: TButton;
    Bevel1: TBevel;
    Splitter1: TSplitter;
    PeliculasDetallePanel: TPanel;
    ClientesGrd: THMDBGrid;
    Splitter2: TSplitter;
    IngresosSec: TTabSheet;
    IngresosHerBar: TToolBar;
    IngresosGrd: THMDBGrid;
    ContaFecha1: TDateTimePicker;
    ToolButton7: TToolButton;
    InformacionSec: TTabSheet;
    InfoPagCtrl: TPageControl;
    AlquiladasSec: TTabSheet;
    AlquiladasHerBar: TToolBar;
    ToolButton9: TToolButton;
    AlquiladasFecha1: TDateTimePicker;
    AlquiladasGrd: THMDBGrid;
    YaVistasBtn: TButton;
    Panel1: TPanel;
    IngresosLbl: TLabel;
    BuscarPeliculaEdt: TEdit;
    ToolButton20: TToolButton;
    ClientesCampos: TComboBox;
    ClientesValor: TEdit;
    ActionList1: TActionList;
    OpGridCommand: TAction;
    PrintCommand: TAction;
    BloqCtrlCommand: TAction;
    CambiarVistaCommand: TAction;
    ToolButton21: TToolButton;
    ToolButton22: TToolButton;
    ToolButton23: TToolButton;
    ToolButton24: TToolButton;
    ToolButton25: TToolButton;
    ToolButton26: TToolButton;
    ToolButton27: TToolButton;
    ToolButton28: TToolButton;
    ToolButton29: TToolButton;
    ToolButton30: TToolButton;
    ToolButton31: TToolButton;
    ShowWinCommmand: TAction;
    QuitarPeliculaCommand: TAction;
    CobrarCommand: TAction;
    MainMenu: TMainMenu;
    Archivo1: TMenuItem;
    N9: TMenuItem;
    Ayuda1: TMenuItem;
    N5: TMenuItem;
    Ver1: TMenuItem;
    Barradeestado1: TMenuItem;
    N1: TMenuItem;
    N8: TMenuItem;
    Bevel2: TBevel;
    VerClientesCmd: TAction;
    VerPeliculasCmd: TAction;
    VerInfoCmd: TAction;
    Clientes1: TMenuItem;
    Pelculas1: TMenuItem;
    Informacin1: TMenuItem;
    VerBarraHerramientasCmd: TAction;
    Barradeherramientas1: TMenuItem;
    VerBotonesSeccionesCmd: TAction;
    Botonesdesecciones1: TMenuItem;
    VerBarraEstadoCmd: TAction;
    VerDescripcionCmd: TAction;
    Visible1: TMenuItem;
    Mostrardescripcindeobjetos1: TMenuItem;
    VerHinstsCmd: TAction;
    VerayudaflotanteToolTips1: TMenuItem;
    N2: TMenuItem;
    VerOpcionesCmd: TAction;
    Opciones1: TMenuItem;
    Salir1: TMenuItem;
    Contenido1: TMenuItem;
    Acercade1: TMenuItem;
    Copiadeseguridad1: TMenuItem;
    ActualizarCmd: TAction;
    Actualizar1: TMenuItem;
    N15: TMenuItem;
    AnularCmd: TAction;
    SpeedButton1: TButton;
    N16: TMenuItem;
    Mantenimiento1: TMenuItem;
    ToolButton8: TToolButton;
    BorrarIngresosCmd: TAction;
    Copiarpida1: TMenuItem;
    Seguridad1: TMenuItem;
    Opcionesdeseguridad1: TMenuItem;
    N6: TMenuItem;
    Modoadministrador1: TMenuItem;
    Modooperador1: TMenuItem;
    ContaFecha2: TDateTimePicker;
    AlquiladasFecha2: TDateTimePicker;
    ToolButton32: TToolButton;
    ToolButton33: TToolButton;
    Label3: TLabel;
    Label4: TLabel;
    ToolButton6: TToolButton;
    ToolButton34: TToolButton;
    ToolButton35: TToolButton;
    ToolButton37: TToolButton;
    FiltrarAlquiChk: TCheckBox;
    XOpCmd: TAction;
    Botonesdesecciones3: TMenuItem;
    N11: TMenuItem;
    Paletas1: TMenuItem;
    Botonesplanos1: TMenuItem;
    Botones1: TMenuItem;
    N17: TMenuItem;
    Arriba1: TMenuItem;
    Abajo1: TMenuItem;
    Izquierda1: TMenuItem;
    Derecha1: TMenuItem;
    ActualizarInfoDataSetCmd: TAction;
    ToolButton36: TToolButton;
    ToolButton38: TToolButton;
    AlquiladasPeliculasPopup: TPopupMenu;
    PeliAlqInfoItem: TMenuItem;
    PeliAlqJumpItem: TMenuItem;
    AlquiladasClientesPopup: TPopupMenu;
    ClienteAlqInfoItem: TMenuItem;
    ClienteAlqJumpItem: TMenuItem;
    Cambiarfechadedevolucin1: TMenuItem;
    N18: TMenuItem;
    ToolButton39: TToolButton;
    StaticText1: TLabel;
    BuscarMorosoEdt: TEdit;
    MorososPopup: TPopupMenu;
    MorosoInfoItem: TMenuItem;
    MorosoJumpItem: TMenuItem;
    IngresosPopup: TPopupMenu;
    IngresoJumpItem: TMenuItem;
    IngresoInfoItem: TMenuItem;
    AlquiladasPopup: TPopupMenu;
    AlquiladasJumpItem: TMenuItem;
    AlquiladasInfoItem: TMenuItem;
    PeliAlq2InfoItem: TMenuItem;
    PeliAlq2JumpItem: TMenuItem;
    N19: TMenuItem;
    Panel2: TPanel;
    Bevel3: TBevel;
    Button4: TButton;
    Label13: TLabel;
    ToolButton40: TToolButton;
    ToolButton41: TToolButton;
    ToolButton42: TToolButton;
    Button1: TButton;
    DeudasSec: TTabSheet;
    ToolBar1: TToolBar;
    ToolButton43: TToolButton;
    ToolButton44: TToolButton;
    ToolButton45: TToolButton;
    ToolButton46: TToolButton;
    ToolButton47: TToolButton;
    StaticText2: TLabel;
    BuscarDeudososEdt: TEdit;
    DeudososGrd: THMDBGrid;
    DeudososPopup: TPopupMenu;
    DeudososJumpItem: TMenuItem;
    DeudososInfoItem: TMenuItem;
    Cortesia1: TMenuItem;
    N20: TMenuItem;
    Depuracion1: TMenuItem;
    Pginaweb1: TMenuItem;
    N21: TMenuItem;
    ApoDonaciones1: TMenuItem;
    Panel3: TPanel;
    DeudasLbl: TLabel;
    N3: TMenuItem;
    Buscaractualizacin1: TMenuItem;
    CarnedClienteEdt: TEdit;
    ContaFiltByClientChk: TCheckBox;
    ContaFiltByDateChk: TCheckBox;
    YaVistasCommand: TAction;
    AlqFiltByCodChk: TCheckBox;
    AlqFiltByCodEdt: TEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BuscarRegistro(Sender: TObject);
    procedure PagControlChange(Sender: TObject);
    procedure SetTblsIndex(Sender: TObject);
    procedure FiltrarPeliculas(Sender: TObject);
    procedure ResetFocusCtrl(Sender: TObject; Button: TNavigateBtn);
    procedure HandleShorCut(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
    procedure OpenQryAlquiladas(Sender: TObject);
    procedure MorososGrdDblClick(Sender: TObject);
    procedure AlquiladasGrdDblClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure PeliculasGrdDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure PeliculasGrdDblClick(Sender: TObject);
    procedure AbortarTeclas(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ClientesGrdDblClick(Sender: TObject);
    procedure OpenQryIngresos(Sender: TObject);
    procedure InfoPagCtrlChange(Sender: TObject);
    procedure TryBuscarRegistro(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PeliculasValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PeliculasValorChange(Sender: TObject);
    procedure FiltrarClientes(Sender: TObject);
    procedure ClientesValorChange(Sender: TObject);
    procedure ClientesValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PagControlChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure TryDSGuardarCambios(Sender: TObject; Button: TNavigateBtn);
    procedure OpGridCommandExecute(Sender: TObject);
    procedure OpGridCommandUpdate(Sender: TObject);
    procedure PrintCommandExecute(Sender: TObject);
    procedure BloqCtrlCommandExecute(Sender: TObject);
    procedure BloqCtrlCommandUpdate(Sender: TObject);
    procedure CambiarVistaCommandExecute(Sender: TObject);
    procedure CambiarVistaCommandHint(var HintStr: String;
      var CanShow: Boolean);
    procedure ShowWinCommmandExecute(Sender: TObject);
    procedure QuitarPeliculaCommandExecute(Sender: TObject);
    procedure CobrarCommandExecute(Sender: TObject);
    procedure YaVistasCommandExecute(Sender: TObject);
    procedure UpdPeliCommand(Sender: TObject);
    procedure EstadoBarResize(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure MostrarCopiaSeguridad(Sender: TObject);
    procedure CambiarPagina(Sender: TObject);
    procedure UpdateSecCmd(Sender: TObject);
    procedure VerBarraHerramientasCmdExecute(Sender: TObject);
    procedure VerBarraHerramientasCmdUpdate(Sender: TObject);
    procedure VerBotonesSeccionesCmdExecute(Sender: TObject);
    procedure VerBotonesSeccionesCmdUpdate(Sender: TObject);
    procedure EstadoCmdExec(Sender: TObject);
    procedure UpdateEstadoCmd(Sender: TObject);
    procedure VerHinstsCmdExecute(Sender: TObject);
    procedure VerHinstsCmdUpdate(Sender: TObject);
    procedure VerOpcionesCmdExecute(Sender: TObject);
    procedure SalirCmdExecute(Sender: TObject);
    procedure AyudaContenidoCmdExecute(Sender: TObject);
    procedure AcercaCmdExecute(Sender: TObject);
    procedure CopiaCmdExecute(Sender: TObject);
    procedure ActualizarCmdExecute(Sender: TObject);
    procedure InfoPagCtrlChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure ActualizarCmdUpdate(Sender: TObject);
    procedure AnularCmdExecute(Sender: TObject);
    procedure MantenimientoCmdExecute(Sender: TObject);
    procedure BorrarIngresosCmdExecute(Sender: TObject);
    procedure FastCopyCmdExecute(Sender: TObject);
    procedure Opcionesdeseguridad1Click(Sender: TObject);
    procedure Modoadministrador1Click(Sender: TObject);
    procedure Modooperador1Click(Sender: TObject);
    procedure IngresosGrdDblClick(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure ToolButton34Click(Sender: TObject);
    procedure FiltrarAlquiChkClick(Sender: TObject);
    procedure Seguridad1Click(Sender: TObject);
    procedure XOpCmdExecute(Sender: TObject);
    procedure SetPagControlStyle(Sender: TObject);
    procedure SetTabPosition(Sender: TObject);
    procedure ActualizarInfoDataSetCmdExecute(Sender: TObject);
    procedure UpdatePopumenu(Sender: TObject);
    procedure PeliAlqInfoItemClick(Sender: TObject);
    procedure PeliAlqJumpItemClick(Sender: TObject);
    procedure Cambiarfechadedevolucin1Click(Sender: TObject);
    procedure ClienteAlqInfoItemClick(Sender: TObject);
    procedure ClienteAlqJumpItemClick(Sender: TObject);
    procedure BuscarMorosoEdtChange(Sender: TObject);
    procedure PrintCommandUpdate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure DeudososGrdDblClick(Sender: TObject);
    procedure BuscarDeudososEdtChange(Sender: TObject);
    procedure AlquiladasPeliculasPopupPopup(Sender: TObject);
    procedure Cortesia1Click(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure Depuracion1Click(Sender: TObject);
    procedure URLItemClick(Sender: TObject);
    procedure Buscaractualizacin1Click(Sender: TObject);
    procedure Botonesdesecciones1Click(Sender: TObject);
    procedure ContaFiltByDateChkClick(Sender: TObject);
    procedure ContaFiltByClientChkClick(Sender: TObject);
    procedure AlqFiltByCodChkClick(Sender: TObject);
    procedure CarnedClienteEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AlqFiltByCodEdtKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MorososGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DeudososGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AlquiladasGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure IngresosGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ClientesGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PeliculasGrdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Archivo1Click(Sender: TObject);
    procedure PeliculasGrdCellClick(Column: TColumn);
  private
    PV, ShowObjDesc: Boolean;
    ClientesVistaActual, PeliculasVistaActual: TVista;
    InfoLastPage: TTabSheet;
    AgregarPeliculasFrmVisible: Boolean;
    MainPagesFocusCtrl: array[0..2] of TWinControl;
    Procedure ClientesCambiarVista(Vista: TVista);
    Procedure PeliculasCambiarVista(Vista: TVista);
    Procedure WMQueryEndSession(var Msg: TWMQueryEndSession); message WM_QUERYENDSESSION;
    Procedure WMWinIniChange(var Msg: TMessage); message WM_WININICHANGE;
    procedure WMCheckForUpdate(var Msg: TMessage); message HM_CHECK_FOR_UPDATE;
    procedure HMCreateAPF(var Msg: TMessage); message HM_CREATE_APF;
    procedure HMQuitarSplah(var Msg: TMessage); message HM_QUITARSPLASH;
    Procedure SetTabVisible(Valor: Boolean);
    procedure Bloquear(Contenedor: TWinControl; Bloqueado: Boolean);
    procedure ApplicationException(Sender: TObject; E: Exception);
    procedure ApplicationMessage(var Msg: tagMSG; var Handled: Boolean);
    procedure PeliculasGrdFirstColumnCheckCheckedChange(Sender: TObject; NewCheckedVal: Boolean);
  public
    ClientesVistaRegilla: TClientesVistaRegilla;
    ClientesVistaForm: TClientesVistaForm;
    PeliculasVistaRegilla: TPeliculasVistaRegilla;
    PeliculasVistaForm: TPeliculasVistaForm;
    Cerrando: Boolean;

    AutoCloseTables: Boolean;

    function AddInfoTab(const aCaption: string = ''): TVCInfoTabSheet;
    procedure ApplicationHint(Sender: TObject =  nil);
    procedure CheckDemoDataCap;
    procedure UpdStd(const S: String);
    function EsClienteActualMoroso: Boolean;
    function EsClienteActualAltamenteMoroso: Boolean;
    function EsClienteActualDeudoso: Boolean;
{$IFDEF VCLUB_USE_TOOLS}
    procedure ToolItemClick(Sender: TObject);
{$ENDIF}

    function DoPagControlChanging: Boolean;
    procedure SetPag(Pag: TTabSheet);
    procedure UpdateMorosoLabel;
    //procedure RestructAllTables;

    procedure UpdateStatusSimpleText(const S: string);
  end;

const
   STabStyle = 'Opciones|TabStyle';
   STabPos = 'Opciones|TabPos';
   SStatics = 'Opciones|UseStatics';
   SConsultaSQL = 'Opciones|UseConsultaSQL';

var
  VC2MainForm: TVC2MainForm;

function NoHayPaso: Boolean;
procedure InitApplicationTitle;
implementation

uses UModulo, UAgregarPeliculas, UCopia, UOpciones, UCobrar, UYaVistas, UMemo,
  HMConsts,  ShellAPI, UAboutBox,UBorrarIngresos, UWaitFrm, IniFiles, MD5,
  UEditPelicula, UEditCliente, XOpciones, PermUtils, URestore,
  UDeudas{$IFDEF VCLUB_USE_ESTADISTICAS}, UEstadisticas{$ENDIF}, USeguridad, UDebugFrm,
  ExceptionHandler, InstanceControl, HMRegistry, UOnlineUpdate, PrintDBGrid, CreateDB,
  Math, SQLQueries {$IFDEF VCLUB_USE_ADVANCED_SQL}, UConsultaSQL{$ENDIF},ZDbcIntfs,
  UDBParamsFrm, ZPlainMySql5, UProgressGUI;

{$R *.DFM}

procedure InitApplicationTitle;
begin
  Application.Title := NombreProd + ' ' + Version;
end;

function NoHayPaso: Boolean;

   function AppCorriendo: Boolean;
   var
     MultiInst: Boolean;
   begin
     MultiInst := FindCmdLineSwitch('MultInst', SC, True);
     Result := InstanceControl.AppCorriendo(not MultiInst);
     if MultiInst then Result := False;
   end;

   function CheckRestore: Boolean;
   const
     SRestoreParam = '/Restore';
     SRestoreGUIParam = '/RestoreGUI';
   var
     Dir: String;
     ShowGUI, Silence, EsVentana, NSM,
     TablasRestauradas: Boolean;
     ErrorTables: String;
     Hnd: THandle;

     procedure UpdateStatusText(TId: TVCTables);
     begin
       if EsVentana then
         PostMessage(Hnd, HM_RESTORING_TABLE, Ord(TId), 0)
       else if not Silence then
         UpdateWaitForm(GetMsgFromTableId(TId));
     end;

     procedure Restaurar(Tabla: TZTable; const TableId: TVCTables);
     var
       SaveActive: Boolean;
     begin
       SaveActive := Tabla.Active;
       try
          if not Tabla.Active  then
            Tabla.Open;
         if FileExists(IncludeTrailingPathDelimiter(Dir) +
           ChangeFileExt(Tabla.TableName, sVClubSQLExt)) then
         begin
           UpdateStatusText(TableId);
           try
             Modulo.RestaurarRegistros(Tabla, Dir);
             TablasRestauradas := True;
           except
             Application.HandleException(Modulo);
             ErrorTables := ErrorTables + '    ' + Tabla.TableName + sLineBreak;
           end;
         end;
       finally
         Tabla.Active := SaveActive;
       end;
     end;

   begin
     Result := False;
     try
       Dir := ParamStr(2);
       Silence := FindCmdLineSwitch('S', SC, True);
       NSM :=  FindCmdLineSwitch('NSM', SC, True);
       Hnd := FindWindow(PChar(HMAppInstCtrlClassName), PChar(HMAppInstCtrlTitle));
       EsVentana := IsWindow(Hnd);
       TablasRestauradas := False;
       Result := ((ParamStr(1) = SRestoreParam) or (ParamStr(1) = SRestoreGUIParam)) and
         DirectoryExists(Dir);
       if Result then
       begin
         ShowGUI := (ParamStr(1) = SRestoreGUIParam);

         if ShowGUI and EsVentana then
         begin
           SendWMCOPYMessage(Hnd, wmcopyShowRestoreForm, PChar(Dir), Length(Dir));
           Exit;
         end;

         Modulo := TModulo.Create(Application);
         try
           if ShowGUI then
           begin
             ShowRestoreForm(Dir);
             Exit;
           end;
           
           with Modulo do
           begin
             if EsVentana then
               PostMessage(Hnd, HM_INIT_RESTORE_DATA, 0, 0)
             else if not Silence then
               InitWaitForm(SRestoringDataCaption, SWaitWhileRestoringData, 'RESPICON');
             try
               ErrorTables := '';
               Restaurar(tblClientes, vctClientes);
               Restaurar(tblAutoriza, vctAutoriza);
               Restaurar(tblDeudas, vctDeudas);
               Restaurar(tblPeliculas, vctPeliculas);
               Restaurar(tblFormatos, vctFormatos);
               Restaurar(tblVistas, vctVistas);
               Restaurar(tblAlquiladas, vctAlquiladas);
               Restaurar(tblConta, vctConta);
               UpdateStatusText(TVCTables(FotosTID));
               RestoreFotos(IncludeTrailingPathDelimiter(Dir) + 'Img');
             finally
               if EsVentana then
                 PostMessage(Hnd, HM_END_RESTORE_DATA, 0, 0)
             end;
             if (not TablasRestauradas) or (ErrorTables <> '') then
               Abort;
             if (not EsVentana) and (not Silence) then
             begin
               if not NSM then
               begin
                 if ErrorTables = '' then
                   InfoDlg(SRestoreDone);
               end;
             end;
           end;
         finally
           EndWaitForm;
           FreeAndNil(Modulo);
         end;
       end;
     except
        Application.HandleException(Application);
        Halt(1);
     end;
   end;

  function CheckKey: Boolean;
  begin
    Result := True;
    if SequirityOptions.PasswordToStart then
      Result := GetVClubAdminKey;
  end;
{$IFDEF VCLUB_USE_UK}
{$I uk\uk.inc}
{$ENDIF}
  function CheckOptions: Boolean;
  begin
    Result := SameText(ParamStr(1), '/XOptions');
    if Result then
    begin
      ShowXOptions;
      Exit;
    end;
    Result := SameText(ParamStr(1), '/SetupFilePerms');
    if Result then
    begin
      if IsWinNT then
      begin
        SetFileACL(DataDir, SPermUserModify);
        SetFileACL(GetBackUpDir, SPermUserModify);
        if not DirectoryExists(ExtractFilePath(ParamStr(0)) + 'Consultas') then
          ForceDirectories(ExtractFilePath(ParamStr(0)) + 'Consultas'); 
        SetFileACL(ExtractFilePath(ParamStr(0)) + 'Consultas', SPermUserModify);
        if not FileExists(KeysFileName) then
          SaveSequirityOptions;
        SetFileACL(KeysFileName, SPermUserModify);
        if not FileExists(ExceptionLogFileName) then
          CreateExceptionLogFile;
        SetFileACL(ExceptionLogFileName, SPermUserModify);
      end;
      Exit;
    end;
    Result := SameText(ParamStr(1), '/ShowDebugForm');
    if Result then
    begin
      ShowDebugForm;
      Exit;
    end;
    Result := SameText(ParamStr(1), '/CheckForUpdate');
    if Result then
    begin
      if not UpdateWindowExists(HM_SHOW_UPDATE_WINDOW) then
        CheckForUpdate(Str2ConnectionType(ParamStr(2)));
      Exit;
    end;
    Result := SameText(ParamStr(1), '/Banner');
    if Result then
    begin
      InitWaitForm(ParamStr(2), ParamStr(3), 'RESPICON');
      UpdateWaitForm(ParamStr(4));
      while not Application.Terminated do
        Application.ProcessMessages;
      EndWaitForm;
    end;
{$IFDEF VCLUB_USE_UK}
    Result := CheckSetupuk;
    if Result then
      Exit;
{$ENDIF}
  end;

  function CheckRecreateDB: Boolean;
  const
    sRud = '/RUD';
  var
    HaltNow: Boolean;
    DBName: string;
  begin
    Result := ParamStr(1) = '/CreateDB';
    if Result then
    begin
      try
        HaltNow := False;
        repeat
          Modulo := TModulo.CreateNotOpen;
          try
            try
              DBName := ParamStr(2);
              if DBName = sRud then
                DBName := ParamStr(3);
              Modulo.CreateDataBase(DBName);
              HaltNow := True;
            except
              on E: Exception do
              begin
                if E is EZSQLException then
                begin
                  case EZSQLException(E).ErrorCode of
                   2003: begin
                            if not EditDBParams(Format(sNoSeConectoMySQL, [Modulo.DBConnection.Database])) then
                              Abort;
                          end;
                    1045: begin
                            if not EditDBParams(Format(sNoSeConectoMySQLBadUser, [Modulo.DBConnection.Database])) then
                              Abort;
                          end;
                  else
                    raise;
                  end;
                end else
                  if (Modulo.FDBEngineEmbeded and (not LibraryLoaderEmbedded.Loaded)) or
                    not LibraryLoader.Loaded then
                    begin
                      ErrorDlg(sNolibMySQL);
                      Abort;
                    end else
                      raise;
              end;
            end;
            if not (ParamStr(2) = sRud) then
              HaltNow := True;
          finally
            FreeAndNil(Modulo);
          end;
        until HaltNow;
      except
        Application.HandleException(Application);
        Halt(1);
      end;
    end;
  end;

begin
  try
    Result := CheckOptions or CheckRecreateDB or CheckRestore or AppCorriendo or
      (not CheckKey) {$IFDEF VCLUB_USE_UK}or Checkuk{$ENDIF};
  except
    on E: Exception do
    begin
      Result := True;
      Application.HandleException(Application);
    end;
  end;

  if Result then
    Exit;

  if not FindCmdLineSwitch('NCR', SC, True) and ((Screen.Width < 800) and
    (Screen.Height < 600)) then AtencionDlg(SResolucion);

  ApplicationRunning := True;
end;

{ TVCInfoTabSheet }

procedure TVCInfoTabSheet.DoOnTabActivated;
begin
  if Assigned(FOnTabActivated) then
    FOnTabActivated(Self);
end;


procedure TVCInfoTabSheet.DoOnUpdateHint;
begin
  if Assigned(FOnUpdateHint) then
    FOnUpdateHint(Self);
end;

{ TVC2MainForm }

Procedure TVC2MainForm.CheckDemoDataCap;
begin
  if DemoData and (not TextoEn(SDemoData, Caption)) then
    Caption := Caption + SDemoData;
end;

Procedure TVC2MainForm.SetTabVisible(Valor: Boolean);
Var
  C: Integer;
  SaveTab: TTabSheet;
Begin
  SaveTab := PagControl.ActivePage;
  Try
    For C := 0 to PagControl.PageCount - 1 do
     PagControl.Pages[C].TabVisible := Valor;
    Bevel2.Visible := Valor;
  Finally
    PagControl.ActivePage := SaveTab;
  end;
end;


Procedure TVC2MainForm.WMQueryEndSession(var Msg: TWMQueryEndSession);
Begin
  Msg.Result := 0;
  Application.Restore;
  Application.BringToFront;
  if AtencionDlg(SApagar, mbAtencionPregunta) = mrYes then Close;
end;

Const
   SShowHint = 'Opciones|ShowHint';
   SPeliHBV = 'Opciones|PeliculasHerBarVisible';
   SClientHBV = 'Opciones|ClientesHerBarVisible';
   SClientVista = 'Opciones|ClienteVista';
   SPeliVista = 'Opciones|PeliculaVista';
   SClientIdx = 'Opciones|ClientIdx';
   SPeliIdx = 'Opciones|PeliIdx';
   SClientPanelH = 'Opciones|ClientPanelH';
   SPeliPanelH = 'Opciones|PeliPanelH';
   SEstBarVis = 'Opciones|EstBarVisible';
   SShowObjDesc = 'Opciones|ShowObjDesc';
   SClientBloq = 'Opciones|ClientBloq';
   SPeliBloq = 'Opciones|PeliBloq';
   STabVisible = 'Opciones|TabVisible';
   SWinState = 'Opciones|WinState';
   SWinX1 = 'Opciones|WinX1';
   SWinY1 = 'Opciones|WinY1';
   SWinX2 = 'Opciones|WinX2';
   SWinY2 = 'Opciones|WinY2';
   SWinPos = 'Opciones|MainWinPos';

{$IFDEF VCLUB_USE_TOOLS}
type
  TToolMenuItem = class(TMenuItem)
  public
    Command: String;
    Params: String;
    Operation: String;
    Directory: String;
    ShowCmd: Integer;
  end;
{$ENDIF}

{function MySQLLibFileName: string;
begin
  SetLength(Result, 255);
  SetLEngth(Result,
    GetModuleFileName(GetModuleHandle('libmysql.dll'), PChar(Result), 255));
end;}

procedure TVC2MainForm.FormCreate(Sender: TObject);
var
  TmpBmp: TBitmap;
  I: Integer;
  S, S2: string;
  SpellFixed: Boolean;
{$IFDEF VCLUB_USE_TOOLS}
   C, X: Integer;
   ToolsMenu: TMenuItem;
   Item: TToolMenuItem;
   SystemImageList: TImageList;
   SHInfo: TSHFileInfo;

  function ReplaceVars(const S: String): String;
  begin
    Result := StringReplace(S, '$WINDIR', WinDir, [rfReplaceAll]);
  end;
{$ENDIF}

 procedure AddFieldListToStringList(DataSet: TDataSet; StringList: TStrings;
   Limit: Integer = 0; OnlyTagged: Boolean = False);
 var
   I: Integer;
  begin
    if (Limit = 0) or (Limit >= DataSet.FieldCount) then
      Limit := DataSet.FieldCount - 1;
    for I := 0 to Limit do
      if (DataSet.Fields[I].FieldKind = fkData) and (DataSet.Fields[I].DisplayName <> '-')  then
      begin
        if OnlyTagged then
        begin
          if (DataSet.Fields[I].Tag = 1) then
            StringList.AddObject(DataSet.Fields[I].DisplayName, DataSet.Fields[I])
         end else
           StringList.AddObject(DataSet.Fields[I].DisplayName, DataSet.Fields[I]);
      end;
  end;

begin
  if not Assigned(Application.OnException) then
    Application.OnException := ApplicationException;

  Cerrando := False;
  
//  Imagenes.GetResource(rtBitmap, 'TOOLIMAGES', 16, [], clFuchsia);
  Application.OnHint := ApplicationHint;
  Application.OnMessage := ApplicationMessage;

  AlquiladasFecha1.Date := Date;
  AlquiladasFecha2.Date := AlquiladasFecha1.Date;
  ContaFecha1.Date := Date;
  ContaFecha2.Date := ContaFecha1.Date;

  PeliculasIndex.Clear;
  AddFieldListToStringList(Modulo.tblPeliculas, PeliculasIndex.Items, 0, True);

  PeliculasCampos.Items.CLear;
  AddFieldListToStringList(Modulo.tblPeliculas, PeliculasCampos.Items);
  PeliculasCampos.Items.Insert(0, SFiltroAvanzado);
  PeliculasCampos.Items.Insert(0, SNoFiltro);
  PeliculasCampos.ItemIndex := 0;

  ClientesIndex.Clear;
  AddFieldListToStringList(Modulo.tblClientes, ClientesIndex.Items, 0, True);

  ClientesCampos.Clear;
  AddFieldListToStringList(Modulo.tblClientes, ClientesCampos.Items);
  ClientesCampos.Items.Insert(0, SFiltroAvanzado);
  ClientesCampos.Items.Insert(0, SNoFiltro);
  ClientesCampos.ItemIndex := 0;


  PV := True;
  CrearAPF;
  PostMessage(Handle, HM_CREATE_APF, 0, 0);

  with Reg do
  begin
    ResaltarClientesMorosos := ReadBool(SResaltarClientesMorosos, True);

    ClientesSec.Tag := ReadInteger(SClientBloq, 0);
    PeliculasSec.Tag := ReadInteger(SPeliBloq, 0);

    PeliculasHerrBar.Visible := ReadBool(SPeliHBV, PeliculasHerrBar.Visible);
    ClientesHerrBar.Visible := ReadBool(SClientHBV, ClientesHerrBar.Visible);

    Application.ShowHint := ReadBool(SShowHint, True);
    ShowHint := Application.ShowHint;

    case ReadInteger(STabStyle, Ord(tsFlatButtons)) of
      0: Paletas1.Click;
      1: Botones1.Click;
      2: Botonesplanos1.Click;
    end;

    case ReadInteger(STabPos, Ord(tpTop)) of
      0: Arriba1.Click;
      1: Abajo1.Click;
      2: Izquierda1.Click;
      3: Derecha1.Click;
    end;

    ClientesCambiarVista(TVista(ReadInteger(SClientVista, Ord(vForm))));
    PeliculasCambiarVista(TVista(ReadInteger(SPeliVista, Ord(vForm))));

    ClientesIndex.ItemIndex := ReadInteger(SClientIdx,
      ClientesIndex.Items.IndexOfObject(Modulo.tblClientesCarned));
    if ClientesIndex.ItemIndex < 0 then
      ClientesIndex.ItemIndex := ClientesIndex.Items.IndexOfObject(Modulo.tblClientesCarned);
    SetTblsIndex(ClientesIndex);
    Modulo.tblClientes.First;

    PeliculasIndex.ItemIndex := ReadInteger(SPeliIdx,
      PeliculasIndex.Items.IndexOfObject(Modulo.tblPeliculasCodigo));
    if PeliculasIndex.ItemIndex < 0 then
      PeliculasIndex.ItemIndex := PeliculasIndex.Items.IndexOfObject(Modulo.tblPeliculasCodigo);
    SetTblsIndex(PeliculasIndex);
    Modulo.tblPeliculas.First;

    ClientesDetallePanel.Height := ReadInteger(SClientPanelH, ClientesDetallePanel.Height);
    PeliculasDetallePanel.Height := ReadInteger(SPeliPanelH, PeliculasDetallePanel.Height);

    Caption := '';
    for I := ParamCount - 1 downto 1 do
      if ParamStr(I) = '/Caption' then
        Caption := ParamStr(I + 1);
    if Caption = '' then
      Caption :=  ReadString(SCaption, NombreProd + ' ' + Version);
    CheckDemoDataCap;
    Application.Title := Caption;

    Top := ReadInteger(SWinY1, Top);
    Left := ReadInteger(SWinX1, Left);
    Width := ReadInteger(SWinX2, Width);
    Height := ReadInteger(SWinY2, Height);
    WindowState := TWindowState(ReadInteger(SWinState, Ord(WindowState)));

    EstadoBar.Visible := ReadBool(SEstBarVis, EstadoBar.Visible);
    ShowObjDesc := ReadBool(SShowObjDesc, True);
    SetTabVisible(ReadBool(STabVisible, True));

    TmpBmp := TBitmap.Create;
    try
      try
        TmpBmp.LoadFromResourceName(HInstance, 'DBN_REFRESH');
        TmpBmp.Width := Imagenes.Width;
        Imagenes.AddMasked(TmpBmp, clOlive);
        ActualizarCmd.ImageIndex := Imagenes.Count - 1;
        ActualizarInfoDataSetCmd.ImageIndex := ActualizarCmd.ImageIndex;
      except
      end;
    finally
      TmpBmp.Free;
    end;
  end;

  // Primera vez que corre el programa?
  if Reg.ReadBool('FT', True) then
  begin
    if not (Screen.Height > 600) then
      WindowState := wsMaximized;
    Reg.WriteBool('FT', False);
  end;

{$IFDEF VCLUB_USE_TOOLS}
  try
    SystemImageList := TImageList.Create(Self);
    SystemImageList.ShareImages := True;
    SystemImageList.Handle := SHGetFileInfo('', 0, SHInfo, SizeOf(TSHFileInfo),
      SHGFI_SYSICONINDEX or SHGFI_SMALLICON);

    try
      C := Reg.ReadInteger('Tools|Count', 0);
      if C > 0 then
      begin
        ToolsMenu := TMenuItem.Create(Self);
        ToolsMenu.Caption := SHerramientas;
        MainMenu.Items.Insert(MainMenu.Items.IndexOf(Ayuda1), ToolsMenu);
        for X := 1 to C do
        begin
          Item := TToolMenuItem.Create(ToolsMenu);
          Item.Caption := ReplaceVars(Reg.ReadString('Tools\Tool' + IntToStr(X) + '|', ''));
          Item.Command := ReplaceVars(Reg.ReadString('Tools\Tool' + IntToStr(X) + '|Command', ''));
          Item.Params := ReplaceVars(Reg.ReadString('Tools\Tool' + IntToStr(X) + '|Params', ''));
          Item.Operation := ReplaceVars(Reg.ReadString('Tools\Tool' + IntToStr(X) + '|Operation', 'open'));
          Item.Directory := ReplaceVars(Reg.ReadString('Tools\Tool' + IntToStr(X) + '|Directory', VClubWorkPath));
          Item.ShowCmd := Reg.ReadInteger('Tools\Tool' + IntToStr(X) + '|ShowCmd', SW_NORMAL);
          SystemImageList.GetBitmap(ShellIconIndex(Item.Command), Item.Bitmap);
          Item.OnClick := ToolItemClick;
          ToolsMenu.Add(Item);
        end;
      end;
    finally
      SystemImageList.Free;
    end;
  except
    { NADA }
  end;
{$ENDIF}

  // Se cargan las configuraciones de las DBGrids
  LoadGridFromReg(AlquiladasGrd);
  LoadGridFromReg(PeliculasGrd);
  LoadGridFromReg(ClientesGrd);

  PeliculasGrd.FirstColumnChecks := True;
  PeliculasGrd.OnFirstColumnCheckCheckedChange := PeliculasGrdFirstColumnCheckCheckedChange;

  // Esta maniobra es para arreglar los errores de ortografia.
  SpellFixed := Reg.ReadBool(SGrids + '|' +' SpellFixed', False);
  if not SpellFixed then
    S := MorososGrd.Columns[0].Title.Caption;
  LoadGridFromReg(MorososGrd); {}
  if not SpellFixed then
    MorososGrd.Columns[0].Title.Caption := S;

  if not SpellFixed then
  begin
    S := IngresosGrd.Columns[0].Title.Caption;
    S2 := IngresosGrd.Columns[1].Title.Caption;
  end;
  LoadGridFromReg(IngresosGrd); {}
  if not SpellFixed then
  begin
    IngresosGrd.Columns[0].Title.Caption := S;
    IngresosGrd.Columns[1].Title.Caption := S2;
  end;

  if not SpellFixed then
    S := DeudososGrd.Columns[0].Title.Caption;
  LoadGridFromReg(DeudososGrd); {}
  if not SpellFixed then
    DeudososGrd.Columns[0].Title.Caption := S;

  if not SpellFixed then
    Reg.WriteBool(SGrids + '|' +' SpellFixed', True);

  AutoCloseTables := Reg.ReadBool(SAutoCloseTables, True);

  if (ReadXOption('SimpleHelpMenu', '0') = '1') or FindCmdLineSwitch('shm') then
  begin
    Pginaweb1.Visible := False;
    Pginaweb1.Enabled := False;
    ApoDonaciones1.Visible := False;
    ApoDonaciones1.Enabled := False;
    N3.Visible := False;
    Buscaractualizacin1.Visible := False;
    Buscaractualizacin1.Enabled := False;
  end;

  PeliculasGrd.Columns[0].Width := CheckWidth + 4;
  
  PostMessage(Handle, HM_CHECK_FOR_UPDATE, 0, 0);
end;

procedure TVC2MainForm.FormDestroy(Sender: TObject);

  Procedure SalvarOpciones;
  Begin
    With Reg do
    Begin
      WriteInteger(SClientBloq, ClientesSec.Tag);
      WriteInteger(SPeliBloq, PeliculasSec.Tag);

      WriteInteger(SClientVista, Ord(ClientesVistaActual));
      WriteInteger(SPeliVista, Ord(PeliculasVistaActual));

      WriteInteger(SClientPanelH, ClientesDetallePanel.Height);
      WriteInteger(SPeliPanelH, PeliculasDetallePanel.Height);

      if PeliculasIndex.ItemIndex > -1 then
        WriteInteger(SPeliIdx, PeliculasIndex.ItemIndex);
      if ClientesIndex.ItemIndex > -1 then
        WriteInteger(SClientIdx, ClientesIndex.ItemIndex);

      WriteInteger(STabStyle, Ord(PagControl.Style));
      WriteInteger(STabPos, Ord(PagControl.TabPosition));

      WriteBool(SEstBarVis, EstadoBar.Visible);
      WriteBool(SPeliHBV, PeliculasHerrBar.Visible);
      WriteBool(SClientHBV, ClientesHerrBar.Visible);
      WriteBool(SShowObjDesc, ShowObjDesc);
      WriteBool(STabVisible, PagControl.ActivePage.TabVisible);
      WriteBool(SShowHint, ShowHint);
      WriteBool(SResaltarClientesMorosos, ResaltarClientesMorosos);

      WriteBool(SAutoCloseTables, AutoCloseTables);
      WriteInteger(SWinState, Ord(WindowState));
      if WindowState <> wsMaximized then
      Begin
        WriteInteger(SWinY1, Top);
        WriteInteger(SWinX1, Left);
        WriteInteger(SWinX2, Width);
        WriteInteger(SWinY2, Height);
      end;
    end;
  end;

begin
  SalvarOpciones;
  SaveGridToReg(PeliculasGrd);
  SaveGridToReg(ClientesGrd);
  SaveGridToReg(MorososGrd);
  SaveGridToReg(AlquiladasGrd);
  SaveGridToReg(IngresosGrd);
  SaveGridToReg(DeudososGrd);
end;

Procedure TVC2MainForm.ClientesCambiarVista(Vista: TVista);
Begin
  if Vista = vNinguna then Vista := vForm;
  if Vista <> ClientesVistaActual then
  begin
    if Vista = vForm then
    begin
      FreeAndNil(ClientesVistaRegilla);
      ClientesVistaForm := TClientesVistaForm.Create(Self);
      ClientesVistaForm.Parent := ClientesSec;
    end else
    if Vista = vGrid then
    begin
      FreeAndNil(ClientesVistaForm);
      ClientesVistaRegilla := TClientesVistaRegilla.Create(Self);
      ClientesVistaRegilla.Parent := ClientesSec;
    end;
    ClientesVistaActual := Vista;
    ApplicationHint;
  end;
end;

Procedure TVC2MainForm.PeliculasCambiarVista(Vista: TVista);
Begin
  if Vista = vNinguna then Vista := vForm;
  if Vista <> PeliculasVistaActual then
  Begin
    if Vista = vForm then
    Begin
      FreeAndNil(PeliculasVistaRegilla);
      PeliculasVistaForm := TPeliculasVistaForm.Create(Self);
      PeliculasVistaForm.Parent := PeliculasSec;
    end else
    if Vista = vGrid then
    Begin
      FreeAndNil(PeliculasVistaForm);
      PeliculasVistaRegilla := TPeliculasVistaRegilla.Create(Self);
      PeliculasVistaRegilla.Parent := PeliculasSec;
    end;
    PeliculasVistaActual := Vista;
    ApplicationHint;
  end;
end;

procedure TVC2MainForm.ApplicationHint(Sender: TObject = nil);
var
  C: Integer;
begin
  if Modulo.Cerrando then Exit;

  EstadoBar.SimplePanel := ShowObjDesc and (Application.Hint <> '');

  if EstadoBar.SimplePanel then
  Begin
    EstadoBar.SimpleText := IncPunto(Application.Hint);
    Exit;
  end;

  if BloqCtrlCommand.Checked then
    EstadoBar.Panels[2].Text := SCtrlBlq
  else
    EstadoBar.Panels[2].Text := '';

  if PagControl.ActivePage = ClientesSec then
  With Modulo.tblClientes do
  Begin
    if Active then
    Begin
      if Filtered then
        EstadoBar.Panels[1].Text := Format(SFiltradoPor, [ClientesCampos.Items[ClientesCampos.ItemIndex]])
      else
        EstadoBar.Panels[1].Text := '';

      if RecNo > 0 then
      Begin
        if Filtered then
          EstadoBar.Panels[0].Text := Format(STotal, [RecordCount])
        else
          EstadoBar.Panels[0].Text := Format(SEClientes, [RecNo, RecordCount]);
        if Modulo.qryAlquiladasClientes.Active then
          EstadoBar.Panels[0].Text := EstadoBar.Panels[0].Text + SAlquiladas +
             IntToStr(Modulo.qryAlquiladasClientes.RecordCount);
      end
        else
          EstadoBar.Panels[0].Text := SNuevoCliente
    end
      else
        EstadoBar.Panels[0].Text := SNoActiva;
  end else
  if PagControl.ActivePage = PeliculasSec then
  With Modulo.tblPeliculas do
  Begin
    if Active then
    Begin
      if Filtered then
        EstadoBar.Panels[1].Text := Format(SFiltradoPor, [PeliculasCampos.Items[PeliculasCampos.ItemIndex]])
      else
        EstadoBar.Panels[1].Text := '';

      if RecNo > 0 then
      Begin
        if Filtered then
          EstadoBar.Panels[0].Text := Format(STotal, [RecordCount])
        else
          EstadoBar.Panels[0].Text := Format(SEPeliculas, [RecNo, RecordCount]);
        if Modulo.qryAlquiladasPeliculas.Active then
          EstadoBar.Panels[0].Text := EstadoBar.Panels[0].Text + SClientes +
             IntToStr(Modulo.qryAlquiladasPeliculas.RecordCount);
      end
        else
          EstadoBar.Panels[0].Text := SNuevaPelicula
    end
      else
        EstadoBar.Panels[0].Text := SNoActiva;
  end else
  if PagControl.ActivePage = InformacionSec then
  Begin
    if InfoPagCtrl.ActivePage = AlquiladasSec then
    Begin
      EstadoBar.SimplePanel := True;
      if Modulo.qryAlquiladas.Active then
      begin
        if FiltrarAlquiChk.Checked then
        Begin
            if Round(AlquiladasFecha1.Date) = Round(AlquiladasFecha2.Date) then
              EstadoBar.SimpleText := Format(SPeliOtroDia, [FormatDateTime(LongDateFormat, AlquiladasFecha1.Date)])
            else
              EstadoBar.SimpleText := Format(SPeliOtroDiaRango, [FormatDateTime(LongDateFormat,
                AlquiladasFecha1.Date), FormatDateTime(LongDateFormat, AlquiladasFecha2.Date)]);
        end
          else
            EstadoBar.SimpleText := STodasAlquiladas;
        EstadoBar.SimpleText := EstadoBar.SimpleText + '.  ' + Format(STotal,
          [Modulo.qryAlquiladas.RecordCount]);
      end else
         EstadoBar.SimpleText := SNoActiva;
    end else
    if InfoPagCtrl.ActivePage = MorososSec then
    begin
      if Modulo.qryMorosos.Active then
        EstadoBar.Panels[0].Text := Format(STotal, [Modulo.qryMorosos.RecordCount])
      else
        EstadoBar.Panels[0].Text := SNoActiva;
    end else
    if InfoPagCtrl.ActivePage = DeudasSec then
    begin
      if Modulo.qryDeudosos.Active then
      begin
        EstadoBar.Panels[0].Text := Format(STotal, [Modulo.qryDeudosos.RecordCount]);
        DeudasLbl.Caption := Format(STotalDeudas, [FormatNum(Modulo.TodalDeudosos)]);
      end else
        EstadoBar.Panels[0].Text := SNoActiva;
    end else
    if InfoPagCtrl.ActivePage = IngresosSec then
    Begin
      EstadoBar.SimplePanel := True;
      if Modulo.qryConta.Active then
      begin
        if ContaFiltByDateChk.Checked then
        begin
          if Round(ContaFecha1.Date) = Round(ContaFecha2.Date) then
            EstadoBar.SimpleText := Format(SIngresos,  [FormatDateTime(LongDateFormat, ContaFecha1.Date)])
          else
            EstadoBar.SimpleText := Format(SIngresosRango,  [FormatDateTime(LongDateFormat, ContaFecha1.Date),
              FormatDateTime(LongDateFormat, ContaFecha2.Date)]);
        end else
            { TODO: Arreglar aqui: }
            EstadoBar.SimpleText := STotalIngresosAll;
        EstadoBar.SimpleText := EstadoBar.SimpleText + '.  ' + Format(STotal,
          [Modulo.qryConta.RecordCount]);
      end else
        EstadoBar.SimpleText := SNoActiva;
    end else
    Begin
      for C := 0 to InfoPagCtrl.PageCount - 1 do
      if (InfoPagCtrl.ActivePage = InfoPagCtrl.Pages[C]) and
       (InfoPagCtrl.Pages[C] is TVCInfoTabSheet) then
       begin
         TVCInfoTabSheet(InfoPagCtrl.Pages[C]).DoOnUpdateHint;
         Break;
       end;
    end ;
  end;
end;

procedure TVC2MainForm.FormShow(Sender: TObject);
begin
  if PV then
  Begin
    PV := False;
    SetPag(ClientesSec);
    ResetFocusCtrl(nil, nbInsert);
  end;
  if SequirityOptions.StartAsAdmin then
  begin
    EsAdministrador := True;
    Modulo.LockAllFields(False);
  end  else
    Modooperador1.Click;
  if SplashFrm <> nil then
  begin
    SplashFrm.Show;
    SplashFrm.BringToFront;
  end;
  QuitarSplash(Handle);
end;

function DataSetLocateComboBox(DataSet: TDataSet; ComboBox: TComboBox;
  const Text: string; Options: TLocateOptions = [loCaseInsensitive, loPartialKey]): Boolean;
begin
  Result := DataSet.Locate(TField(ComboBox.Items.Objects[ComboBox.ItemIndex]).FieldName,
    Text, Options);
end;

procedure TVC2MainForm.BuscarRegistro(Sender: TObject);
begin
  if (Sender = BuscarClienteEdt) and (BuscarClienteEdt.Text <> '') then
  with Modulo do
  begin
    if DSGuardarCambios(tblClientes) then
    begin
      try
        DataSetLocateComboBox(tblClientes, ClientesIndex, BuscarClienteEdt.Text);
      except
        on E: EDatabaseError do
          { nada }
        else
          raise;
      end;
    end;
  end else
  if (Sender = BuscarPeliculaEdt) and (BuscarPeliculaEdt.Text <> '') then
  with Modulo do
  begin
    if DSGuardarCambios(tblPeliculas) then
    begin
      try
        DataSetLocateComboBox(tblPeliculas, PeliculasIndex, BuscarPeliculaEdt.Text);
      except
        on E: EDatabaseError do
          { nada }
        else
          raise;
      end;
    end;
  end;
  ApplicationHint;
end;

type
  TCustomEditAccess = class(TCustomEdit);

procedure TVC2MainForm.PagControlChange(Sender: TObject);
var
  WinCtrl: TWinControl;
  SaveAutoSelect: Boolean;
begin
  Application.ProcessMessages;
  With Modulo do
  Begin
    if PagControl.ActivePage = ClientesSec then
    Begin
      if ClientesVistaForm <> nil then
        ClientesVistaForm.BlocCtrls;
      RefreshDataSetIfNeeded(tblClientes);
      AgregarPeliculasFrm.Visible := AgregarPeliculasFrmVisible;
    end else
    if PagControl.ActivePage = PeliculasSec then
    Begin
      if PeliculasVistaForm <> nil then
        PeliculasVistaForm.BlocCrtls;
      RefreshDataSetIfNeeded(tblPeliculas);
    end else
    if PagControl.ActivePage = InformacionSec then
    Begin
{$IFDEF VCLUB_USE_ESTADISTICAS}
      AddEstadisticasInfoTabSheet;
{$ENDIF}
{$IFDEF VCLUB_USE_ADVANCED_SQL}
      AddConsultaSQLInfoTabSheet;
{$ENDIF}
      InfoPagCtrlChange(InfoPagCtrl);
    end;
  end;
  ApplicationHint;

  // Para restaurar el foco al control correcto cuando se cambia de pagina
  try
    WinCtrl := MainPagesFocusCtrl[PagControl.ActivePageIndex];
    if WinCtrl <> nil then
    begin
      SaveAutoSelect := True; // <- Solo para evitar el "warning" del compilador
      if WinCtrl is TCustomEdit then
      begin
        SaveAutoSelect := TCustomEditAccess(WinCtrl).AutoSelect;
        TCustomEditAccess(WinCtrl).AutoSelect := False;
      end;
      try
        MainPagesFocusCtrl[PagControl.ActivePageIndex].SetFocus;
      finally
        if WinCtrl is TCustomEdit then
          TCustomEditAccess(WinCtrl).AutoSelect := SaveAutoSelect;
      end;
    end else
    if PagControl.ActivePageIndex in [0..1] then
      ResetFocusCtrl(nil, nbInsert);

    UpdateMorosoLabel;
  except
    { nada }
  end;
end;

procedure TVC2MainForm.SetTblsIndex(Sender: TObject);
begin
  if Sender = PeliculasIndex then
  begin
    Modulo.tblPeliculas.IndexFieldNames :=
       TField(PeliculasIndex.Items.Objects[PeliculasIndex.ItemIndex]).FieldName;
    BuscarRegistro(BuscarPeliculaEdt);
  end else
  if Sender = ClientesIndex then
  begin
    Modulo.tblClientes.IndexFieldNames :=
      TField(ClientesIndex.Items.Objects[ClientesIndex.ItemIndex]).FieldName;
    BuscarRegistro(BuscarClienteEdt);
  end;
  ApplicationHint;
end;

procedure TVC2MainForm.FiltrarPeliculas(Sender: TObject);
Var
  SavePos: TBookmark;
begin
 With Modulo.tblPeliculas do
 Begin
   SavePos := GetBookmark;
   Try
     if PeliculasCampos.ItemIndex = 1 then
       Filter := PeliculasValor.Text
     else
       Filter := '';
     Filtered := (PeliculasCampos.ItemIndex > 0) and (PeliculasValor.Text <> '');
     if BookmarkValid(SavePos) then
       GotoBookmark(SavePos);
   Finally
     FreeBookmark(SavePos);
   end;
 end;

  if PeliculasCampos.Text = SNoFiltro then
    PeliculasValor.Text := '';

  ApplicationHint;
end;

procedure TVC2MainForm.ResetFocusCtrl(Sender: TObject;
  Button: TNavigateBtn);
var
  FocusControl: TWinControl;
  SaveAutoSelect: Boolean;
begin
  if (Button <> nbInsert) then Exit;
  FocusControl := nil;
  if (PagControl.ActivePage = ClientesSec) and (ClientesVistaForm <> nil) then
    FocusControl := ClientesVistaForm.CarnedEdt else
  if (PagControl.ActivePage = PeliculasSec) and (PeliculasVistaForm <> nil) then
    FocusControl := PeliculasVistaForm.CodigoEdt;
  if FocusControl <> nil then
  begin
    SaveAutoSelect := True;
    if FocusControl is TCustomEdit then
    begin
      SaveAutoSelect := TCustomEditAccess(FocusControl).AutoSelect;
      TCustomEditAccess(FocusControl).AutoSelect := False;
    end;
    FocusControl.SetFocus;
    if FocusControl is TCustomEdit then
      TCustomEditAccess(FocusControl).AutoSelect := SaveAutoSelect;
  end;
end;

procedure TVC2MainForm.HandleShorCut(Sender: TObject; var Key: Word;
  Shift: TShiftState);
Var
  Navigator: TDBNavigator;
  Btn: TNavigateBtn;
begin
  Navigator := nil;
  Btn := nbRefresh;

  if PagControl.ActivePage = ClientesSec then
    Navigator := ClientesNavegador else
  if PagControl.ActivePage = PeliculasSec then
    Navigator := PeliculasNavegador;

  if Navigator = nil then
    Exit;

  if (Shift = [ssCtrl]) then
  begin
    case Key of
      VK_HOME: Btn := nbFirst;
      VK_LEFT: Btn := nbPrior;
      VK_RIGHT: Btn := nbNext;
      VK_END: Btn := nbLast;
      VK_INSERT: Btn := nbInsert;
      Ord('G'): if Navigator.DataSource.DataSet.State in [dsInsert, dsEdit] then
                  Btn := nbPost;
      VK_DELETE: if Navigator.DataSource.DataSet.RecordCount > 0 then
                  Btn := nbDelete;
    end;
  end else
  case Key of
    VK_ESCAPE: Btn := nbCancel;
  end;

  if (Btn <> nbRefresh) and Assigned(Navigator) then
  begin
    Navigator.BtnClick(Btn);
    Key := 0;
  end;
end;

procedure TVC2MainForm.OpenQryAlquiladas(Sender: TObject);
begin
  with Modulo do
  begin
    qryAlquiladas.Close;
    qryAlquiladas.SQL.Text := sSQLAlquiladasAll;
    if FiltrarAlquiChk.Checked and (AlqFiltByCodChk.Checked and (AlqFiltByCodEdt.Text <> '')) then
      qryAlquiladas.SQL.Text := Format(sSQLAlquiladasByDateCliente, [Date2SQLDate(AlquiladasFecha1.Date),
        Date2SQLDate(AlquiladasFecha2.Date),  AlqFiltByCodEdt.Text])
    else if FiltrarAlquiChk.Checked then
      qryAlquiladas.SQL.Text := Format(sSQLAlquildasByDate, [Date2SQLDate(AlquiladasFecha1.Date),
        Date2SQLDate(AlquiladasFecha2.Date)])
    else if AlqFiltByCodChk.Checked and (AlqFiltByCodEdt.Text <> '') then
      qryAlquiladas.SQL.Text := Format(sSQLAlquildasByCliente, [AlqFiltByCodEdt.Text]);
    qryAlquiladas.Open;
  end;
  ApplicationHint;
end;

procedure TVC2MainForm.MorososGrdDblClick(Sender: TObject);
begin
  with Modulo do
    SaltarACliente(qryMorososClienteId.Value);
end;

procedure TVC2MainForm.AlquiladasGrdDblClick(Sender: TObject);
begin
  Modulo.SaltarAPelicula(Modulo.qryAlquiladasPeliculaId.Value);
end;

procedure TVC2MainForm.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
Var
  DS: TDataSet;

  procedure DeleteOldAutoBackups;
  var
    DirList: TStringList;
    Found: Integer;
    Sr: TSearchRec;
    I, C: Integer;
  begin
    DirList := TStringList.Create;
    try
      Found := FindFirst(IncludeTrailingPathDelimiter(BackupDir) + 'vclub-autobackup-*', faDirectory, Sr);
      while Found = 0 do
      begin
{$WARN SYMBOL_PLATFORM OFF}
        DirList.Values[IntToStr(Int64(Sr.FindData.ftCreationTime))] := IncludeTrailingPathDelimiter(BackupDir) + Sr.Name;
        Found := FindNext(Sr);
{$WARN SYMBOL_PLATFORM ON}
      end;
      FindClose(Sr);
      DirList.Sort;

      I := Reg.ReadInteger(SAutoBackupCount, 5);
      if I < 1 then I := 1;
      for C := 0 to DirList.Count - (I + 1) do
      begin
        with DirList do
          FileOperation(Values[Names[C]], '', FO_DELETE, FOF_NOCONFIRMATION);
      end;
    finally
      DirList.Free;
    end;
  end;

  function GetAllTablesRecordCount: Integer;
  var
    C: Integer;
    Table: TZTable;
  begin
    Result := 0;
    for C := 0 to Modulo.ComponentCount - 1 do
      if Modulo.Components[C] is TZTable then
      begin
        Table := TZTable(Modulo.Components[C]);
        if Assigned(Table.BeforeClose) then
          Inc(Result, Modulo.GetRecordCount(Table.TableName));
      end;
  end;

begin
  DS := nil;
  if PagControl.ActivePage = PeliculasSec then
    DS := Modulo.tblPeliculas else
  if PagControl.ActivePage = ClientesSec then
    DS := Modulo.tblClientes;

  CanClose := Modulo.DSGuardarCambios(DS);
  if CanClose then
  Begin
{$IFDEF VCLUB_USE_ADVANCED_SQL}
    if ConsultaSQLFrm <> nil then
      ConsultaSQLFrm.PreguntarSQLCambios;
{$ENDIF}
    FreeAPF;
    Screen.Cursor := crHourGlass;
    Enabled := False;
    Cerrando := True;
    if Modulo.MustDoAutoBackup then
      Modulo.StartAutoBackupProgressForm(GetAllTablesRecordCount);
    try
      try
        Modulo.CloseSession;
      except
        on EAbort do
          { NADA }
        else
          raise;
      end;
    finally
      Modulo.EndAutoBackupProgressForm;
    end;
    if Modulo.DelOldAutobackups then
    begin
      UpdateStatusSimpleText(SDeletingOldBackups);
      DeleteOldAutoBackups;
    end;
    UpdateWindowExists(HM_CLOSE_UPDATE_WINDOW);
  end;
end;

procedure TVC2MainForm.PeliculasGrdDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
Var
  FS: TFontStyles;
  SelCount: Integer;
begin
  SelCount := Modulo.GetAlquiladasSelectedCount;

  if DataCol = 0 then
  begin
    PeliculasGrd.Canvas.Brush.Color := Column.Color;
    PeliculasGrd.DefaultDrawColumnCell(Rect, DataCol, Column, State);
    DrawCheckBox(PeliculasGrd.Canvas, Rect, ((gdSelected in State) and (SelCount = 0))
      or Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value));
    Exit;
  end;

  FS := PeliculasGrd.Canvas.Font.Style;

  if (Column.Field = Modulo.qryAlquiladasClientesRetraso) and
  (Column.Field.AsInteger > 0) then Include(FS, fsBold);

  if Modulo.EstaPeliculaSePaga then
    Include(FS, fsItalic);

  if Modulo.qryAlquiladasClientesCortesia.Value then
     PeliculasGrd.Canvas.Font.Color := clBlue;
     
  PeliculasGrd.Canvas.Font.Style := FS;

  if (gdSelected in State) and (SelCount > 0) then
  begin
    PeliculasGrd.Canvas.Brush.Color := PeliculasGrd.Color;
    PeliculasGrd.Canvas.Font.Color := clWindowText;
  end;

  if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
  begin
    PeliculasGrd.Canvas.Brush.Color := clHighlight;
    PeliculasGrd.Canvas.Font.Color := clHighlightText;
  end;

  PeliculasGrd.DefaultDrawColumnCell(Rect, DataCol, Column, State);

  if (gdSelected in State) and (SelCount > 0) then
    DrawFocusRect(PeliculasGrd.Canvas.Handle, Rect)
end;

procedure TVC2MainForm.PeliculasGrdDblClick(Sender: TObject);
begin
  if not (GetKeyState(VK_SHIFT) >= 0) then
    Modulo.SaltarAPelicula(Modulo.qryAlquiladasClientesPeliculaId.Value)
  else if (not (GetKeyState(VK_CONTROL) >= 0)) and
    Modulo.BuscarPelicula(Modulo.qryAlquiladasClientesPeliculaId.Value) then
    EditPelicula;
end;

procedure TVC2MainForm.AbortarTeclas(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (Key in [VK_UP, VK_DOWN, VK_RETURN]) then Abort;
end;

procedure TVC2MainForm.ClientesGrdDblClick(Sender: TObject);
begin
  with Modulo do
    if not (GetKeyState(VK_SHIFT) >= 0) then
       SaltarACliente(qryAlquiladasPeliculasClienteId.Value) else
    if tblClientes.Locate(tblClientesCarned.FieldName, qryAlquiladasPeliculasClienteId.Value,
      [loCaseInsensitive]) then EditCliente;
end;

procedure TVC2MainForm.OpenQryIngresos(Sender: TObject);

  function TotalIngresos: Double;
  begin
    Screen.Cursor := crHourGlass;
    with TZReadOnlyQuery.Create(Self) do
    try
      BeforeOpen := Modulo.DataSetBeforeOpen;

      if ContaFiltByClientChk.Checked and ContaFiltByDateChk.Checked then
        SQL.Text := Format(sSQLTotalIngresByDateCliente, [Date2SQLDate(ContaFecha1.Date), Date2SQLDate(ContaFecha2.Date), CarnedClienteEdt.Text])
      else if ContaFiltByDateChk.Checked then
        SQL.Text := Format(SSQLTotalIngresosDate, [Date2SQLDate(ContaFecha1.Date), Date2SQLDate(ContaFecha2.Date)])
      else if ContaFiltByClientChk.Checked and (CarnedClienteEdt.Text <> '') then
        SQL.Text := Format(sSQLTotalIngresByCliente, [CarnedClienteEdt.Text])
      else
        SQL.Text := SSQLTotalIngresosAll;
      Open;

      try
        Result := FieldByName('Total').AsFloat;
      except
        try
          Result := FieldByName('Total').AsInteger;
        except
          Result := 0;
        end;
      end;
    finally
      Free;
      Screen.Cursor := crDefault;
    end;
  end;

var
  T: Double;
begin
  with Modulo do
  begin
    qryConta.Close;
    if (ContaFiltByClientChk.Checked and (CarnedClienteEdt.Text <> '')) and ContaFiltByDateChk.Checked then
      qryConta.SQL.Text := Format(sSQLIngresByDateCliente, [Date2SQLDate(ContaFecha1.Date),
        Date2SQLDate(ContaFecha2.Date), CarnedClienteEdt.Text])
    else if ContaFiltByDateChk.Checked then
      qryConta.SQL.Text := Format(SSQLIngresosDate, [Date2SQLDate(ContaFecha1.Date),
        Date2SQLDate(ContaFecha2.Date)])
    else if ContaFiltByClientChk.Checked and (CarnedClienteEdt.Text <> '') then
      qryConta.SQL.Text := Format(sSQLIngresByCliente, [CarnedClienteEdt.Text])
    else
      qryConta.SQL.Text := SSQLIngresosAll;
     qryConta.Open;
     T := TotalIngresos;
     if ContaFiltByDateChk.Checked then
     begin
       if Round(ContaFecha1.Date) = Round(ContaFecha2.Date) then
        IngresosLbl.Caption := Format(STotalIngresos,
             [FormatDateTime(LongDateFormat, ContaFecha1.Date),
                  FormatNum(T)])
      else
         IngresosLbl.Caption := Format(STotalIngresosRango,
             [FormatDateTime(LongDateFormat, ContaFecha1.Date),
                FormatDateTime(LongDateFormat, ContaFecha2.Date), FormatNum(T)]);
     end else
         IngresosLbl.Caption := Format(sTotalIngresosAll, [FormatNum(T)]);
    ApplicationHint;
  end;
end;

procedure TVC2MainForm.InfoPagCtrlChange(Sender: TObject);
var
  C: Integer;
begin
  Application.ProcessMessages;
  with Modulo do
  if InfoPagCtrl.ActivePage = MorososSec then
  begin
    if qryMorosos.Active then
      RefreshDataSetIfNeeded(qryMorosos)
    else
      qryMorosos.Open;
  end else
  if InfoPagCtrl.ActivePage = DeudasSec then
  begin
    if qryDeudosos.Active then
      RefreshDataSetIfNeeded(qryDeudosos)
    else
      qryDeudosos.Open;
  end else
  if InfoPagCtrl.ActivePage = AlquiladasSec then
  begin
    if qryAlquiladas.Active then
      RefreshDataSetIfNeeded(qryAlquiladas)
    else
      OpenQryAlquiladas(nil);
    AlqFiltByCodChkClick(nil);
    FiltrarAlquiChkClick(nil);
  end else
  if InfoPagCtrl.ActivePage = IngresosSec then
  begin
    if qryConta.Active then
      RefreshDataSetIfNeeded(qryConta)
    else
      OpenQryIngresos(nil);
    ContaFiltByClientChkClick(nil);
    ContaFiltByDateChkClick(nil);
  end else
  begin
    for C := 0 to InfoPagCtrl.PageCount - 1 do
      if (InfoPagCtrl.ActivePage = InfoPagCtrl.Pages[C]) and
       (InfoPagCtrl.Pages[C] is TVCInfoTabSheet) then
       begin
         TVCInfoTabSheet(InfoPagCtrl.Pages[C]).DoOnTabActivated;
         Break;
       end;
  end;
  ApplicationHint;
end;

procedure TVC2MainForm.TryBuscarRegistro(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key <> VK_RETURN then Exit;
  if Sender = BuscarClienteEdt then
  begin
    if not DataSetLocateComboBox(Modulo.tblClientes, ClientesIndex,
      BuscarClienteEdt.Text, [loCaseInsensitive]) then
        AtencionDlg(Format(SNoCliente, [ClientesIndex.Text, BuscarClienteEdt.Text]));
  end else
  if Sender = BuscarPeliculaEdt then
  begin
    if not DataSetLocateComboBox(Modulo.tblPeliculas, PeliculasIndex,
      BuscarPeliculaEdt.Text, [loCaseInsensitive]) then
        AtencionDlg(Format(SNoPelicula, [PeliculasIndex.Text, BuscarPeliculaEdt.Text]));
  end;
  if not Reg.ReadBool(soptNoSelectAllEdit, False) then
  begin
    TEdit(Sender).SetFocus;
    TEdit(Sender).SelectAll;
  end;
end;

procedure TVC2MainForm.SetPag(Pag: TTabSheet);
begin
  if (PagControl.ActivePage <> Pag) then
  begin
    if DoPagControlChanging then
    begin
      PagControl.ActivePage := Pag;
      PagControlChange(PagControl);
    end;
  end;
end;

procedure TVC2MainForm.PeliculasValorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then FiltrarPeliculas(nil);
end;

procedure TVC2MainForm.PeliculasValorChange(Sender: TObject);
begin
  if PeliculasValor.Text = '' then
    FiltrarPeliculas(Sender);
end;

procedure TVC2MainForm.FiltrarClientes(Sender: TObject);
Var
  SavePos: TBookmark;
begin
  With Modulo.tblClientes do
  Begin
    SavePos := GetBookmark;
    Try
      if ClientesCampos.ItemIndex = 1 then
        Filter := ClientesValor.Text
      else
        Filter := '';
      Filtered := (ClientesCampos.ItemIndex > 0) and  (ClientesValor.Text <> '');
      if BookmarkValid(SavePos) then
        GotoBookmark(SavePos);
    Finally
      FreeBookmark(SavePos);
    end;
  end;

  if ClientesCampos.Text = SNoFiltro then
    ClientesValor.Text := '';

  ApplicationHint;
end;

procedure TVC2MainForm.ClientesValorChange(Sender: TObject);
begin
  if ClientesValor.Text = '' then
    FiltrarClientes(Sender);
end;

procedure TVC2MainForm.ClientesValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then FiltrarClientes(nil);
end;


procedure TVC2MainForm.PagControlChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
  if PagControl.ActivePage = PeliculasSec then
  begin
    AllowChange := Modulo.DSGuardarCambios(Modulo.tblPeliculas);
  end else
  if PagControl.ActivePage = ClientesSec then
  begin
    AllowChange := Modulo.DSGuardarCambios(Modulo.tblClientes);
    if AllowChange then
    begin
      AgregarPeliculasFrmVisible := AgregarPeliculasFrm.Visible;
      AgregarPeliculasFrm.Hide;
    end;
  end{ else
  if if PagControl.ActivePage = InformacionSec then
  begin

  end};

  // Guarda el control activo para restaurarlo al cambiar de pagina
  try MainPagesFocusCtrl[PagControl.ActivePageIndex] := Screen.ActiveControl; except end;
end;

procedure TVC2MainForm.TryDSGuardarCambios(Sender: TObject;
  Button: TNavigateBtn);
begin
  if not (Button in [nbDelete, nbPost, nbCancel]) and
   (not Modulo.DSGuardarCambios(TDBNavigator(Sender).DataSource.DataSet)) then Abort;
end;

procedure TVC2MainForm.OpGridCommandExecute(Sender: TObject);

  function GetInfoPagGrid: TDBGrid;
  begin
    if InfoPagCtrl.ActivePage = MorososSec then
      Result := MorososGrd
    else if InfoPagCtrl.ActivePage = AlquiladasSec then
      Result := AlquiladasGrd
    else if InfoPagCtrl.ActivePage = IngresosSec then
      Result := IngresosGrd
    else 
      Result := DeudososGrd;
  end;

begin
  if (PagControl.ActivePage = ClientesSec) and (ClientesVistaRegilla <> nil) then
    EditGrid(ClientesVistaRegilla.RegillaClientes) else
  if (PagControl.ActivePage = PeliculasSec) and (PeliculasVistaRegilla <> nil) then
    EditGrid(PeliculasVistaRegilla.RegillaPeliculas)
  else if PagControl.ActivePage = InformacionSec then
    EditGrid(GetInfoPagGrid);
end;

procedure TVC2MainForm.OpGridCommandUpdate(Sender: TObject);

  function InfoPagCtrlInGrid: Boolean;
  begin
    Result := (InfoPagCtrl.ActivePage = MorososSec) or
      (InfoPagCtrl.ActivePage = AlquiladasSec) or
      (InfoPagCtrl.ActivePage = IngresosSec) or
      (InfoPagCtrl.ActivePage = DeudasSec);
  end;

begin
  OpGridCommand.Enabled :=
    ((PagControl.ActivePage = ClientesSec) and (ClientesVistaRegilla <> nil)) or
    ((PagControl.ActivePage = PeliculasSec) and (PeliculasVistaRegilla <> nil)) or
    ((PagControl.ActivePage = InformacionSec) and InfoPagCtrlInGrid);
end;

procedure TVC2MainForm.PrintCommandExecute(Sender: TObject);

   function GetClienteByCarned(const Carned: string): string;
   begin
     try
       with Modulo do
         Result := tblClientes.Lookup(tblClientesCarned.FieldName, Carned, tblClientesNombre.FieldName);
     except
       Result := Carned;
     end;
   end;
var
  S: String;
begin
  if PagControl.ActivePage = ClientesSec then
  Begin
    if not Modulo.DSGuardarCambios(Modulo.tblClientes) then Exit;
    if ClientesVistaRegilla <> nil then
        PrintGrid(ClientesVistaRegilla.RegillaClientes, Format(SLClientes, [Caption]))
    else
      with TClientesVistaRegilla.Create(nil) do
      Try
        PrintGrid(RegillaClientes, Format(SLClientes, [Caption]));
      Finally
        Free;
      end;
  end else
  if PagControl.ActivePage = PeliculasSec then
  Begin
    if not Modulo.DSGuardarCambios(Modulo.tblPeliculas) then Exit;
    if PeliculasVistaRegilla <> nil then
      PrintGrid(PeliculasVistaRegilla.RegillaPeliculas, Format(SLPeliculas, [Caption]))
    else
      With TPeliculasVistaRegilla.Create(nil) do
      Try
        PrintGrid(RegillaPeliculas, Format(SLPeliculas, [Caption]));
      Finally
        Free;
      end;
  end else
  if PagControl.ActivePage = InformacionSec then
  Begin
    if InfoPagCtrl.ActivePage = MorososSec then
    Begin
      PrintGrid(MorososGrd, Format(SLMorosos, [Caption]));
    end else
    if InfoPagCtrl.ActivePage = AlquiladasSec then
    Begin
      if Round(AlquiladasFecha1.Date) = Round(AlquiladasFecha2.Date) then
        S := Format(SLAlquiladas, [Caption, DateToStr(AlquiladasFecha1.Date)])
      else
        S := Format(SLAlquiladasRango, [Caption, DateToStr(AlquiladasFecha1.Date), DateToStr(AlquiladasFecha2.Date)]);
      PrintGrid(AlquiladasGrd, S);
    end else
    if InfoPagCtrl.ActivePage = IngresosSec then
    begin
      if ContaFiltByDateChk.Checked then
      begin
        if Round(ContaFecha1.Date) = Round(ContaFecha2.Date) then
          S := Format(SLIngresos, [Caption, DateToStr(ContaFecha1.Date)])
        else
          S := Format(SLIngresosRango, [Caption, DateToStr(ContaFecha1.Date), DateToStr(ContaFecha2.Date)]);
        if ContaFiltByClientChk.Checked and (CarnedClienteEdt.Text <> '') then
          S := S + Format(sPorElCliente, [GetClienteByCarned(CarnedClienteEdt.Text)]);
      end else
        S := Format(sIngresosCliente, [Caption, GetClienteByCarned(CarnedClienteEdt.Text)]);
      PrintGrid(IngresosGrd, S);
    end else
    if InfoPagCtrl.ActivePage = DeudasSec then
    begin
      PrintGrid(DeudososGrd, Caption + SLClientesDeudos);
    end;
  end;
end;

procedure TVC2MainForm.BloqCtrlCommandExecute(Sender: TObject);
Var
  Contenedor: TWinControl;
  Bloq: Boolean;
begin
  Contenedor := nil;
  if PagControl.ActivePage = ClientesSec then
    Contenedor := ClientesSec else
  if PagControl.ActivePage = PeliculasSec then
    Contenedor := PeliculasSec;
  Bloq := not Boolean(Contenedor.Tag);  
  Bloquear(Contenedor, Bloq);
end;

procedure TVC2MainForm.BloqCtrlCommandUpdate(Sender: TObject);
begin
  if PagControl.ActivePage = ClientesSec then
    BloqCtrlCommand.Checked := Boolean(ClientesSec.Tag) else
  if PagControl.ActivePage = PeliculasSec then
    BloqCtrlCommand.Checked := Boolean(PeliculasSec.Tag)
end;

procedure TVC2MainForm.CambiarVistaCommandExecute(Sender: TObject);
begin
  if PagControl.ActivePage = ClientesSec then
  Begin
    if not Modulo.DSGuardarCambios(Modulo.tblClientes) then Exit;
    Case ClientesVistaActual of
      vGrid: ClientesCambiarVista(vForm);
      vForm: ClientesCambiarVista(vGrid);
      vNinguna: ClientesCambiarVista(vForm);
    end;
  end else
  if PagControl.ActivePage = PeliculasSec then
  Begin
    if not Modulo.DSGuardarCambios(Modulo.tblPeliculas) then Exit;
    Case PeliculasVistaActual of
      vForm: PeliculasCambiarVista(vGrid);
      vGrid, vNinguna: PeliculasCambiarVista(vForm);
    end;
  end;
end;

procedure TVC2MainForm.CambiarVistaCommandHint(var HintStr: String;
  var CanShow: Boolean);
Var
  Vista: TVista;
begin
  if PagControl.ActivePage = ClientesSec then
    Vista := ClientesVistaActual else
  if PagControl.ActivePage = PeliculasSec then
    Vista := PeliculasVistaActual else Vista := vNinguna;

  Case Vista of
     vForm: HintStr := SCambiarVistaReg;
     vGrid, vNinguna: HintStr := SCambiarVistaForm;
  end;
end;

procedure TVC2MainForm.ShowWinCommmandExecute(Sender: TObject);
begin
   CheckNoBasia(Modulo.tblClientes, SNoLista);
   if PagControl.ActivePage = ClientesSec then
     AgregarPeliculasFrm.Show;
end;            

procedure TVC2MainForm.QuitarPeliculaCommandExecute(Sender: TObject);

  procedure InternalQuitarPelicula(DeleteAlquilda: Boolean = True);
  begin
    with Modulo do
     begin
       AgregarALlaVistas;

       if EstaPeliculaSePaga and EstaPeliculaTieneDeuda then
         AddDeudaEntry(SAlquiler + ' + ' + SMulta + ': ' + qryAlquiladasClientesPeliculaId.Value,
           Modulo.tblClientesCarned.Value, qryAlquiladasClientesPrecio.Value +
             GetPeliculaMulta(qryAlquiladasClientesPeliculaId.Value, qryAlquiladasClientesDevolucion.Value))
       else if EstaPeliculaSePaga then
         AddDeudaEntry(SAlquiler + ': ' + qryAlquiladasClientesPeliculaId.Value, Modulo.tblClientesCarned.Value,
           qryAlquiladasClientesPrecio.Value) else
       if EstaPeliculaTieneDeuda then
         AddDeudaEntry(SMulta + ': ' + qryAlquiladasClientesPeliculaId.Value, tblClientesCarned.Value, GetPeliculaMulta(qryAlquiladasClientesPeliculaId.Value,
           qryAlquiladasClientesDevolucion.Value));

       if DeleteAlquilda then
         qryAlquiladasClientes.Delete;
     end;
  end;

  procedure AskQuitarAlquiler;
  begin
     if PreguntaDlg(Format(SRegresar,
       [Modulo.tblClientesNombre.Value, Modulo.qryAlquiladasClientesPelicula.Value])) = mrYes then
          InternalQuitarPelicula;
  end;

var
  CurrRec: TBookmark;
  ProgForm: TProgresFrm;
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
  if Modulo.qryAlquiladasClientes.RecordCount = 0 then
  begin
    AtencionDlg(SNoPeliculas);
    Exit;
  end;

  if Modulo.GetAlquiladasSelectedCount = 0  then
  begin
    AskQuitarAlquiler;
  end else
  begin
    CurrRec := Modulo.qryAlquiladasClientes.GetBookmark;
    Modulo.qryAlquiladasClientes.DisableControls;
    try
      if PreguntaDlg(Format(SRegresarVarias, [Modulo.tblClientesNombre.Value,
        Modulo.GetAlquiladasSelectedCount, Modulo.GetAlquiladasSelectedTitles]), mbPreguntaDefBtn2) = mrYes then
      begin
        if Modulo.GetAlquiladasSelectedCount = 1 then
        begin
          Modulo.qryAlquiladasClientes.First;
          while not Modulo.qryAlquiladasClientes.Eof do
          begin
            if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
            begin
              AskQuitarAlquiler;
              Break;
            end;
            Modulo.qryAlquiladasClientes.Next;
          end;
        end else
        begin
          ProgForm := TProgresFrm.Create(nil);
          ProgForm.Caption := sAnulandoAlquiler;
          ProgForm.CancelBtn.Enabled := False;
          ProgForm.CancelBtn.Visible := False;
          try
            Modulo.qryAlquiladasClientes.First;
            ProgForm.InitProgress(Modulo.qryAlquiladasClientes.RecordCount, 400);
            while not Modulo.qryAlquiladasClientes.Eof do
            begin
              if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
                InternalQuitarPelicula
              else
                Modulo.qryAlquiladasClientes.Next;
              ProgForm.UpdateProgress;
            end;
          finally
            ProgForm.EndProgress;
            ProgForm.Free;
          end;
        end;
      end;
      if Modulo.qryAlquiladasClientes.BookmarkValid(CurrRec) then
        Modulo.qryAlquiladasClientes.GotoBookmark(CurrRec)
      else
        Modulo.qryAlquiladasClientes.First;
    finally
      Modulo.qryAlquiladasClientes.EnableControls;
      Modulo.qryAlquiladasClientes.FreeBookmark(CurrRec);
    end;
  end;
  ApplicationHint;
end;

procedure TVC2MainForm.CobrarCommandExecute(Sender: TObject);
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
//  CheckNoBasia(Modulo.qryAlquiladasClientes);
  with Modulo do
  begin
    qryAlquiladasClientes.DisableControls;
    try
      Cobrar;
      
      UpdateMorosoLabel;
    finally
      qryAlquiladasClientes.EnableControls;
    end;
  end;
end;

procedure TVC2MainForm.YaVistasCommandExecute(Sender: TObject);
begin
  if PagControl.ActivePage = ClientesSec then
  begin
    CheckNoBasia(Modulo.tblClientes, SNoLista);
    ShowVistas(svkClientes);
  end else
  if PagControl.ActivePage = PeliculasSec then
  begin
    CheckNoBasia(Modulo.tblPeliculas, SNoLista);
    ShowVistas(svkPeliculas);
  end;
end;

procedure TVC2MainForm.UpdPeliCommand(Sender: TObject);
begin
  TAction(Sender).Enabled := PagControl.ActivePage = ClientesSec;
end;


procedure TVC2MainForm.EstadoBarResize(Sender: TObject);
begin
  if EstadoBar.HandleAllocated then
    InvalidateRect(EstadoBar.Handle, nil, True);
end;

procedure TVC2MainForm.FormActivate(Sender: TObject);
begin
  if MemoFrm <> nil then
    FreeAndNil(MemoFrm);
end;

procedure TVC2MainForm.WMWinIniChange(var Msg: TMessage);

  procedure RepaintControl(Ctrl: TWinControl);
  var
    C: Integer;
    Cmp: TComponent;
  begin
    for C := 0 to Ctrl.ComponentCount - 1 do
    begin
      Cmp := Ctrl.Components[C];
      if Cmp is TWinControl then
      with TWinControl(Cmp) do
      begin
        if Visible then Repaint;
        RepaintControl(TWinControl(Cmp));
      end;
    end;
  end;

begin
  SetThreadLocale(LOCALE_USER_DEFAULT);
  GetFormatSettings;
  RepaintControl(Self);
end;


procedure TVC2MainForm.MostrarCopiaSeguridad(Sender: TObject);
begin
  VerCopiaSeg;
end;

procedure TVC2MainForm.CambiarPagina(Sender: TObject);
begin
  if Sender = VerClientesCmd then
    SetPag(ClientesSec) else
  if Sender = VerPeliculasCmd then
    SetPag(PeliculasSec) else
  if Sender = VerInfoCmd then
    SetPag(InformacionSec);
end;

procedure TVC2MainForm.UpdateSecCmd(Sender: TObject);
begin
  if Sender = VerClientesCmd then
    VerClientesCmd.Checked := PagControl.ActivePage = ClientesSec else
  if Sender = VerPeliculasCmd then
    VerPeliculasCmd.Checked := PagControl.ActivePage = PeliculasSec else
  if Sender = VerInfoCmd then
    VerInfoCmd.Checked := PagControl.ActivePage = InformacionSec
end;

procedure TVC2MainForm.VerBarraHerramientasCmdExecute(Sender: TObject);
begin
  if PagControl.ActivePage = ClientesSec then
    ClientesHerrBar.Visible := not ClientesHerrBar.Visible else
  if PagControl.ActivePage = PeliculasSec then
    PeliculasHerrBar.Visible := not PeliculasHerrBar.Visible;
end;

procedure TVC2MainForm.VerBarraHerramientasCmdUpdate(Sender: TObject);
begin
  if PagControl.ActivePage = ClientesSec then
  Begin
    VerBarraHerramientasCmd.Checked := ClientesHerrBar.Visible;
    VerBarraHerramientasCmd.Visible := True;
  end else
  if PagControl.ActivePage = PeliculasSec then
  Begin
    VerBarraHerramientasCmd.Checked := PeliculasHerrBar.Visible;
    VerBarraHerramientasCmd.Visible := True;
  end
    else
     VerBarraHerramientasCmd.Visible := False;
end;

procedure TVC2MainForm.VerBotonesSeccionesCmdExecute(Sender: TObject);
begin
  SetTabVisible(not PagControl.ActivePage.TabVisible);
end;

procedure TVC2MainForm.VerBotonesSeccionesCmdUpdate(Sender: TObject);
begin
  VerBotonesSeccionesCmd.Checked := PagControl.ActivePage.TabVisible;
end;

procedure TVC2MainForm.EstadoCmdExec(Sender: TObject);
begin
  if Sender = VerBarraEstadoCmd then
    EstadoBar.Visible := not EstadoBar.Visible else
  if Sender = VerDescripcionCmd then
    ShowObjDesc := not ShowObjDesc;
end;

procedure TVC2MainForm.UpdateEstadoCmd(Sender: TObject);
begin
  if Sender = VerBarraEstadoCmd then
    VerBarraEstadoCmd.Checked := EstadoBar.Visible else
  if Sender = VerDescripcionCmd then
    VerDescripcionCmd.Checked := ShowObjDesc;
end;

procedure TVC2MainForm.VerHinstsCmdExecute(Sender: TObject);
begin
  Application.ShowHint := not Application.ShowHint;
  ShowHint := Application.ShowHint;  
end;

procedure TVC2MainForm.VerHinstsCmdUpdate(Sender: TObject);
begin
  VerHinstsCmd.Checked := Application.ShowHint;
end;

procedure TVC2MainForm.VerOpcionesCmdExecute(Sender: TObject);
begin
  if CambiarOpciones then
  Begin
    CheckDemoDataCap;
    Application.Title := Caption;
    UpdateMorosoLabel;
  end;
end;

procedure TVC2MainForm.SalirCmdExecute(Sender: TObject);
begin
  Close;
end;

procedure TVC2MainForm.AyudaContenidoCmdExecute(Sender: TObject);
begin
  Application.HelpJump('Contenido')
end;

procedure TVC2MainForm.AcercaCmdExecute(Sender: TObject);
begin
  with TAboutBoxFrm.Create(nil) do
  try
    ShowModal;
    CheckDemoDataCap;
  finally
    Free;
  end;
end;

procedure TVC2MainForm.CopiaCmdExecute(Sender: TObject);
begin
  VerCopiaSeg;
end;

procedure TVC2MainForm.ActualizarCmdExecute(Sender: TObject);
var
  CurrPeli, CurrCli: string;
begin
  if not Modulo.DSGuardarCambios(Modulo.tblClientes) then
    Abort;
  if  not Modulo.DSGuardarCambios(Modulo.tblPeliculas) then
    Abort; 

  UpdStd(SActualizando);
  Screen.Cursor := crHourGlass;
  Enabled := False;
  try
    CurrCli := Modulo.tblClientesCarned.Value;
    CurrPeli := Modulo.tblPeliculasCodigo.Value;
    Modulo.CloseSession;
    Modulo.OpenSession;
    Modulo.tblClientes.Locate(Modulo.tblClientesCarned.FieldName,
       CurrCli, []);
    Modulo.tblPeliculas.Locate(Modulo.tblPeliculasCodigo.FieldName,
      CurrPeli, []);
  finally
    Screen.Cursor := crDefault;
    Enabled := True;
    ApplicationHint;
  end;
end;

procedure TVC2MainForm.InfoPagCtrlChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
  InfoLastPage := InfoPagCtrl.ActivePage;
end;

procedure TVC2MainForm.ActualizarCmdUpdate(Sender: TObject);
begin
  ActualizarCmd.Enabled := (PagControl.ActivePage = ClientesSec) or
    (PagControl.ActivePage = PeliculasSec);
end;

procedure TVC2MainForm.AnularCmdExecute(Sender: TObject);

  procedure IncAnuldasCount;
  begin
    with TZReadOnlyQuery.Create(nil) do
    try
      Connection := Modulo.DBConnection;
      SQL.Text := Format(sSQLUpdateAnuladasCount,
        [Modulo.tblClientesCarned.Value]);
      ExecSQL
    finally
      Free;
    end;
  end;

  procedure AnularAlquilerPagado(DeleteAlquilda: Boolean = True);
  var
    NewValue: Double;
    C: Integer;
    Field: TField;
    DeudaQuery, ContaQuery: TZQuery;
  begin
    with Modulo do
    begin
      ContaQuery := TZQuery.Create(nil);
      try
        ContaQuery.Connection := DBConnection;
        //ContaQuery.BeforeOpen := DataSetBeforeOpen;
        if qryAlquiladasClientesContaId.Value <> 0 then
        begin
          ContaQuery.SQL.Text := Format(sSQLIngresoFromConta, [qryAlquiladasClientesContaId.Value]);
          ContaQuery.Open;
          if ContaQuery.RecordCount > 0 then
          begin
            Field := ContaQuery.FieldByName('Ingreso');
            NewValue := Field.AsFloat - qryAlquiladasClientesPrecio.Value;
            if NewValue > 0.0 then
            begin
              EditRec(ContaQuery);
              Field.AsFloat := NewValue;
              PostRec(ContaQuery);
            end else
            begin
              //while tblConta.Locate(tblContaId.FieldName, qryAlquiladasClientesContaId.Value, []) do
                ContaQuery.Delete;
            end;
          end;
          ContaQuery.Close;
        end;// else
        with TStringList.Create do
        try
          Text := qryAlquiladasClientesContaIds.Value;
          for C := 0 to Count - 1 do
          begin
            ContaQuery.Close;
            ContaQuery.SQL.Text := Format(sSQLDeleteFromContaById, [Strings[C]]);
            ContaQuery.ExecSQL;
          end;
        finally
          Free;
        end;
      finally
        ContaQuery.Free;
      end;

      if qryConta.Active then
        qryConta.Refresh;

      //****
      if qryAlquiladasClientesDeudaId.Value <> 0 then
      begin
        DeudaQuery := TZQuery.Create(nil);
        try
          DeudaQuery.Connection := DBConnection;
          DeudaQuery.BeforeOpen := DataSetBeforeOpen;
          DeudaQuery.SQL.Text := Format(sSQLMontoFromDeudas, [qryAlquiladasClientesDeudaId.Value]);
          DeudaQuery.Open;
          if DeudaQuery.RecordCount > 0 then
          begin
            Field := DeudaQuery.FieldByName('Monto');
            NewValue := Field.AsFloat - qryAlquiladasClientesPrecio.Value;
            if NewValue > 0.0 then
            begin
              EditRec(DeudaQuery);
              Field.AsFloat := NewValue;
              PostRec(DeudaQuery);
            end else
            begin
              //while tblDeudas.Locate(tblDeudasId.FieldName, qryAlquiladasClientesDeudaId.Value, []) do
                DeudaQuery.Delete;
              if qryDeudosos.Active then
                qryDeudosos.Refresh;
            end;
          end;
        finally
          DeudaQuery.Free;
        end;
      end;
      if DeleteAlquilda then
        qryAlquiladasClientes.Delete;
      IncAnuldasCount;
    end;
  end;


  procedure InternalAnularAlquiler(DeleteAlquilda: Boolean = True);
  begin
    with Modulo do
    begin
       if not EstaPeliculaSePaga then
       begin
         if DifDias(Date, qryAlquiladasClientesFecha.Value) > Reg.ReadInteger(SAAPDaysCount, 0) then
           ErrorDlg(Format(SNoAnular, [qryAlquiladasClientesPelicula.Value]))
         else
           AnularAlquilerPagado(DeleteAlquilda);
       end else
       begin
         if DeleteAlquilda then
           qryAlquiladasClientes.Delete;
         IncAnuldasCount;
       end;
    end;
  end;

  procedure AskAnularCurrent;
  begin
      if PreguntaDlg(Format(SAnularAlquiler, [Modulo.qryAlquiladasClientesPelicula.Value]),
      mbPreguntaDefBtn2) = mrYes then
         InternalAnularAlquiler;
  end;

var
  CurrRec: TBookmark;
  ProgForm: TProgresFrm;
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
  CheckNoBasia(Modulo.qryAlquiladasClientes);     

  if Modulo.GetAlquiladasSelectedCount = 0  then
  begin
    AskAnularCurrent
  end else
  begin
    CurrRec := Modulo.qryAlquiladasClientes.GetBookmark;
    Modulo.qryAlquiladasClientes.DisableControls;
    try
      if Modulo.GetAlquiladasSelectedCount = 1 then
      begin
        Modulo.qryAlquiladasClientes.First;
        while not Modulo.qryAlquiladasClientes.Eof do
        begin
          if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
          begin
            AskAnularCurrent;
            Break;
          end;
          Modulo.qryAlquiladasClientes.Next;
        end;
      end else
      begin
        if PreguntaDlg(Format(SAnularAlquileres, [Modulo.GetAlquiladasSelectedCount,
          Modulo.GetAlquiladasSelectedTitles]),
           mbPreguntaDefBtn2) = mrYes then
        begin
          ProgForm := TProgresFrm.Create(nil);
          ProgForm.Caption := sAnulandoAlquiler;
          ProgForm.CancelBtn.Enabled := False;
          ProgForm.CancelBtn.Visible := False;
          try
            Modulo.qryAlquiladasClientes.First;
            ProgForm.InitProgress(Modulo.qryAlquiladasClientes.RecordCount, 400);
            while not Modulo.qryAlquiladasClientes.Eof do
            begin
              if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
                InternalAnularAlquiler
              else
                Modulo.qryAlquiladasClientes.Next;
              ProgForm.UpdateProgress;
            end;
          finally
            ProgForm.EndProgress;
            ProgForm.Free;
          end;
        end;
      end;
      if Modulo.qryAlquiladasClientes.BookmarkValid(CurrRec) then
        Modulo.qryAlquiladasClientes.GotoBookmark(CurrRec)
      else
        Modulo.qryAlquiladasClientes.First;
    finally
      Modulo.qryAlquiladasClientes.EnableControls;
      Modulo.qryAlquiladasClientes.FreeBookmark(CurrRec);
    end;
  end;

  ApplicationHint;
end;

procedure TVC2MainForm.MantenimientoCmdExecute(Sender: TObject);
begin
  if PreguntaDlg(SRestructurePromp, mbPreguntaDefBtn2) = mrYes then
  begin
    if not (GetKeyState(VK_SHIFT) >= 0) then
      //RestructAllTables
    else begin
      Screen.Cursor := crHourGlass;
      Enabled := False;
      try
        Modulo.DisableAllControls;
        try
          Modulo.CloseSession;
          { TODO :Buscar otra manera de realizar el mantenimiento de
            la abase de datos}
          //RunDBRebuilder;
          ErrorDlg('No implementado');
        finally
          Modulo.OpenSession;        
          Modulo.EnableAllControls;
        end;
      finally
        Enabled := True;
        Screen.Cursor := crDefault;
      end;
    end;
  end;
end;

procedure TVC2MainForm.UpdStd(const S: String);
begin
  Application.OnHint := nil;
  try
    EstadoBar.SimplePanel := True;
    EstadoBar.SimpleText := S;
    EstadoBar.Update;
  finally
    Application.OnHint := ApplicationHint;
    if S = '' then ApplicationHint;
  end;
end;


procedure TVC2MainForm.BorrarIngresosCmdExecute(Sender: TObject);
begin
  CheckIfAdmin;
  BorrarIngresosFrm := TBorrarIngresosFrm.Create(nil);
  try
    BorrarIngresosFrm.ShowModal;
  finally
    FreeAndNil(BorrarIngresosFrm);
  end;
end;

// Seria buena idea que esto se guarde entre sesiones
var LastCopyDir: string = '';

procedure TVC2MainForm.FastCopyCmdExecute(Sender: TObject);
var
  Dir: String;
begin
  if not Modulo.FDBEngineEmbeded then
   Exit;
  Dir := LastCopyDir;
  if SelectDirectory(SDestDir, Dir) and
    FileOperation(ExcludeTrailingPathDelimiter(Modulo.DatabaseDirectory), Dir, FO_COPY) then
    begin
      InfoDlg(SCopiaDone);
      LastCopyDir := Dir;
    end;
end;

procedure TVC2MainForm.Opcionesdeseguridad1Click(Sender: TObject);
begin
  if not DoPagControlChanging then
    Abort;

  if GetVClubAdminKey then
    with TSeguridadFrm.Create(Self) do
    try
      if (ShowModal = mrOK) then
      begin
{$IFDEF VCLUB_USE_ESTADISTICAS}
        AddEstadisticasInfoTabSheet;
{$ENDIF}
{$IFDEF VCLUB_USE_ADVANCED_SQL}
         AddConsultaSQLInfoTabSheet;
{$ENDIF}
         if (not EsAdministrador) then
          Modulo.LockAllFields(True);
      end;
    finally
      Free;
    end;
end;

procedure TVC2MainForm.Modoadministrador1Click(Sender: TObject);
begin
  if EsAdministrador then Exit;

  if not DoPagControlChanging then
    Abort;
  
  if GetVClubAdminKey then
  begin
    EsAdministrador := True;
    Modulo.LockAllFields(False);
{$IFDEF VCLUB_USE_ESTADISTICAS}
    if PagControl.ActivePage = InformacionSec then
      AddEstadisticasInfoTabSheet;
{$ENDIF}
{$IFDEF VCLUB_USE_ADVANCED_SQL}
    if PagControl.ActivePage = InformacionSec then
      AddConsultaSQLInfoTabSheet;
{$ENDIF}
  end;
end;

procedure TVC2MainForm.Modooperador1Click(Sender: TObject);
begin
  if not DoPagControlChanging then
    Abort;

   EsAdministrador := False;
   Modulo.LockAllFields(True);
{$IFDEF VCLUB_USE_ESTADISTICAS}
    if PagControl.ActivePage = InformacionSec then
      AddEstadisticasInfoTabSheet;
{$ENDIF}
{$IFDEF VCLUB_USE_ADVANCED_SQL}
    if PagControl.ActivePage = InformacionSec then
      AddConsultaSQLInfoTabSheet;
{$ENDIF}   
end;

procedure TVC2MainForm.Bloquear(Contenedor: TWinControl; Bloqueado: Boolean);
begin
  Contenedor.Tag := Ord(Bloqueado);
  Modulo.BloquearDataControls(Contenedor,  Bloqueado);
  ApplicationHint;
end;

function TVC2MainForm.EsClienteActualMoroso: Boolean;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    BeforeOpen := Modulo.DataSetBeforeOpen;
    SQL.Text := Format(sSQLClienteMoroso, [Date2SQLDate(Date),
      Modulo.tblClientesCarned.Value]);
    Open;
    Result := RecordCount > 0;
    Close;
  finally
    Free;
  end;
end;

procedure TVC2MainForm.IngresosGrdDblClick(Sender: TObject);
begin
  with Modulo do
    SaltarACliente(qryContaCarnedCliente.Value);
end;

procedure TVC2MainForm.ToolButton6Click(Sender: TObject);
var
  Fecha: TDate;
begin
  Fecha := AlquiladasFecha1.Date;
  if SeleccionarFecha(Fecha) then
  begin
    AlquiladasFecha1.Date := Fecha;
    AlquiladasFecha2.Date := Fecha;
    OpenQryAlquiladas(AlquiladasFecha1);
  end;
end;

procedure TVC2MainForm.ToolButton34Click(Sender: TObject);
var
  Fecha: TDate;
begin
  Fecha := ContaFecha1.Date;
  if SeleccionarFecha(Fecha) then
  begin
    ContaFecha1.Date := Fecha;
    ContaFecha2.Date := Fecha;
    OpenQryIngresos(ContaFecha1);
  end;
end;

procedure TVC2MainForm.FiltrarAlquiChkClick(Sender: TObject);
begin
  ToolButton6.Enabled := FiltrarAlquiChk.Checked;
  AlquiladasFecha1.Enabled := ToolButton6.Enabled;
  AlquiladasFecha2.Enabled := ToolButton6.Enabled;
  if Sender <> nil then
    OpenQryAlquiladas(AlquiladasFecha1);
  ApplicationHint;
end;

procedure TVC2MainForm.Seguridad1Click(Sender: TObject);
begin
  if EsAdministrador then
    Modoadministrador1.Checked := True
  else
    Modooperador1.Checked := True;
end;


procedure TVC2MainForm.XOpCmdExecute(Sender: TObject);
begin
  ShowXOptions;
end;

procedure TVC2MainForm.SetPagControlStyle(Sender: TObject);
begin
  try
    with TMenuItem(Sender) do
    begin
      PagControl.Style := TTabStyle(Tag);
      Checked := True;
    end;
  except
    Application.HandleException(Self);
  end;
end;

procedure TVC2MainForm.SetTabPosition(Sender: TObject);
begin
  try
    with TMenuItem(Sender) do
    begin
      PagControl.TabPosition := TTabPosition(Tag);
      Checked := True;
    end;
  except
    Application.HandleException(Self);
  end;
end;

{$IFDEF VCLUB_USE_TOOLS}
procedure TVC2MainForm.ToolItemClick(Sender: TObject);
begin
  with TToolMenuItem(Sender) do
  begin
    ShellExecute(Handle, PChar(Operation), PChar(Command),
      PChar(Params), PChar(Directory), ShowCmd);
  end;
end;
{$ENDIF}

procedure TVC2MainForm.ActualizarInfoDataSetCmdExecute(Sender: TObject);
begin
  if InfoPagCtrl.ActivePage = DeudasSec then
  begin
    Modulo.qryDeudosos.Close;
    Modulo.qryDeudosos.Open;
  end else
   if InfoPagCtrl.ActivePage = MorososSec then
   begin
     Modulo.qryMorosos.Close;
     Modulo.qryMorosos.Open;
   end;
end;

procedure TVC2MainForm.UpdatePopumenu(Sender: TObject);
var
  DataSet: TDataSet;
begin
  if Sender = MorososPopup then
    DataSet := Modulo.qryMorosos
  else if Sender = IngresosPopup then
    DataSet := Modulo.qryConta
  else if Sender = AlquiladasPopup then
    DataSet := Modulo.qryAlquiladas
  else if Sender = AlquiladasPeliculasPopup then
    DataSet := Modulo.qryAlquiladasClientes
  else if Sender = DeudososPopup then
    DataSet := Modulo.qryDeudosos
  else
    DataSet := Modulo.qryAlquiladasPeliculas;

  if DataSet.RecordCount = 0 then
    Abort;
end;

procedure TVC2MainForm.PeliAlqInfoItemClick(Sender: TObject);
var
  PeliculaId: String;
begin
  if Sender = PeliAlq2InfoItem then
    PeliculaId := Modulo.qryAlquiladasPeliculaId.Value
  else
    PeliculaId := Modulo.qryAlquiladasClientesPeliculaId.Value;
  if Modulo.BuscarPelicula(PeliculaId) then
    EditPelicula;
end;

procedure TVC2MainForm.PeliAlqJumpItemClick(Sender: TObject);
var
  PeliculaId: String;
begin
  if Sender = PeliAlq2JumpItem then
    PeliculaId:= Modulo.qryAlquiladasPeliculaId.Value
  else
    PeliculaId := Modulo.qryAlquiladasClientesPeliculaId.Value;
  Modulo.SaltarAPelicula(PeliculaId);
end;

procedure TVC2MainForm.Cambiarfechadedevolucin1Click(Sender: TObject);
var
  Fecha: TDate;
  Current: TBookmark;
begin
  if (not SequirityOptions.OpModificaFechaDevolucion) then
    CheckIfAdmin;

  if (not EsAdministrador) and EsClienteActualMoroso then
  begin
    ErrorDlg(Format(sNoCambiarFechaMoroso, [Modulo.tblClientesNombre.Value]));
    Exit;
  end;

  Fecha := Modulo.qryAlquiladasClientesDevolucion.Value;
  if SeleccionarFecha(Fecha) then
  begin
    if Modulo.GetAlquiladasSelectedCount = 0 then
    begin
      Modulo.qryAlquiladasClientes.Edit;
      Modulo.qryAlquiladasClientesDevolucion.Value := Fecha;
      Modulo.qryAlquiladasClientes.Post;
    end else
    begin
      Current := Modulo.qryAlquiladasClientes.GetBookmark;
      Modulo.qryAlquiladasClientes.DisableControls;
      try
        Modulo.qryAlquiladasClientes.First;
        while not Modulo.qryAlquiladasClientes.Eof do
        begin
          if Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value) then
          begin
            with TZReadOnlyQuery.Create(nil) do
            try
              Connection := Modulo.DBConnection;
              SQL.Text := Format(sSQLUpdateAlquiladasDevolucion,
                [Date2SQLDate(Fecha), Modulo.qryAlquiladasClientesId.Value]);
              ExecSQL;
            finally
              Free;
            end;
          end;
          Modulo.qryAlquiladasClientes.Next;
        end;
        Modulo.qryAlquiladasClientes.Refresh;
      finally
        if Modulo.qryAlquiladasClientes.BookmarkValid(Current) then
          Modulo.qryAlquiladasClientes.GotoBookmark(Current);
        Modulo.qryAlquiladasClientes.EnableControls;
      end;
    end;
    UpdateMorosoLabel;
  end;
end;

procedure TVC2MainForm.ClienteAlqInfoItemClick(Sender: TObject);
var
  ClienteId: String;
begin
  with Modulo do
  begin
    if Sender = MorosoInfoItem then
      ClienteId := qryMorososClienteId.Value
    else if Sender = IngresoInfoItem then
      ClienteId := qryContaCarnedCliente.Value
    else if Sender = AlquiladasInfoItem then
      ClienteId := qryAlquiladasClienteId.Value
    else if Sender = DeudososInfoItem then
      ClienteId := qryDeudososClienteId.Value
    else
      ClienteId := qryAlquiladasPeliculasClienteId.Value;

    if tblClientes.Locate(tblClientesCarned.FieldName, ClienteId,
       [loCaseInsensitive]) then EditCliente;
  end;
end;

procedure TVC2MainForm.ClienteAlqJumpItemClick(Sender: TObject);
var
  ClienteID: String;
begin
  with Modulo do
  begin
    if Sender = MorosoJumpItem then
      ClienteId := qryMorososClienteId.Value
    else if Sender = IngresoJumpItem then
      ClienteId := qryContaCarnedCliente.Value
    else if Sender = AlquiladasJumpItem then
      ClienteId := qryAlquiladasClienteId.Value
    else if Sender = DeudososJumpItem then
      ClienteId := qryDeudososClienteId.Value
    else
      ClienteId := qryAlquiladasPeliculasClienteId.Value;

    SaltarACliente(ClienteID);
  end;
end;

procedure TVC2MainForm.BuscarMorosoEdtChange(Sender: TObject);
begin
  Modulo.qryMorosos.Locate(Modulo.qryMorososClienteId.FieldName,
    BuscarMorosoEdt.Text, [loCaseInsensitive, loPartialKey]);
end;

function TVC2MainForm.EsClienteActualAltamenteMoroso: Boolean;
begin
  Result := Modulo.tblClientesAltamenteMoroso.Value;
end;

function TVC2MainForm.EsClienteActualDeudoso: Boolean;
begin
  with TZReadOnlyQuery.Create(nil) do
  try
    BeforeOpen := Modulo.DataSetBeforeOpen;
    SQL.Text := Format(sSQLClienteDeudoso, [Modulo.tblClientesCarned.Value]);
    Open;
    Result := RecordCount > 0;
    Close;
  finally
    Free;
  end;
end;

procedure TVC2MainForm.PrintCommandUpdate(Sender: TObject);
begin
//  if (PagControl.ActivePage = InformacionSec) and (InfoPagCtrl.ActivePage = ConsultaSec) then
   // PrintCommand.Enabled := qryConsulta.Active
  //else
    PrintCommand.Enabled := True;
end;

procedure TVC2MainForm.Button1Click(Sender: TObject);
begin
  CheckNoBasia(Modulo.tblClientes, SNoLista);
  MostrarDeudas;
  UpdateMorosoLabel;
end;

function TVC2MainForm.DoPagControlChanging: Boolean;
begin
  Result := True;
  PagControlChanging(PagControl, Result);
end;

procedure TVC2MainForm.DeudososGrdDblClick(Sender: TObject);
begin
  with Modulo do
    SaltarACliente(qryDeudososClienteId.Value);
end;

procedure TVC2MainForm.BuscarDeudososEdtChange(Sender: TObject);
begin
  Modulo.qryDeudosos.Locate(Modulo.qryDeudososClienteId.FieldName,
    BuscarDeudososEdt.Text, [loCaseInsensitive, loPartialKey]);
end;


procedure TVC2MainForm.UpdateMorosoLabel;
begin
  if ClientesVistaForm <> nil then
    ClientesVistaForm.UpdateMoroLbl;
end;

procedure TVC2MainForm.AlquiladasPeliculasPopupPopup(Sender: TObject);
begin
  UpdatePopumenu(Sender);
  Cortesia1.Checked := Modulo.qryAlquiladasClientesCortesia.Value;
  Cortesia1.Enabled := Cortesia1.Checked or ((Modulo.tblClientesCortesiaCount.Value > 0) and
    Modulo.EstaPeliculaSePaga);
  Cortesia1.Visible := Cortesia1.Enabled;
end;

procedure TVC2MainForm.Cortesia1Click(Sender: TObject);
var
  NewCortesiaValue: Boolean;
begin
  Modulo.qryAlquiladasClientes.Edit;
  NewCortesiaValue := not Modulo.qryAlquiladasClientesCortesia.Value;
  Modulo.qryAlquiladasClientesCortesia.Value := NewCortesiaValue;
  PostRec(Modulo.qryAlquiladasClientes);

  Modulo.tblClientes.Edit;
  if NewCortesiaValue then
    Modulo.UpdateClientesCortesiaCount(-1)
  else
    Modulo.UpdateClientesCortesiaCount(1);
  PostRec(Modulo.tblClientes);
end;

procedure TVC2MainForm.ApplicationException(Sender: TObject;
  E: Exception);
begin
  HandleException(Sender, E);
end;

procedure TVC2MainForm.Ayuda1Click(Sender: TObject);
begin
  Depuracion1.Visible := (not (GetKeyState(VK_SHIFT) >= 0));
  Depuracion1.Enabled := Depuracion1.Visible;
  N20.Visible := Depuracion1.Visible;
end;

procedure TVC2MainForm.Depuracion1Click(Sender: TObject);
begin
  ShowDebugForm;
end;

{procedure TVC2MainForm.RestructAllTables;
var
  C: Integer;
begin
  Screen.Cursor := crHourGlass;
  Enabled := False;
  try
    Modulo.DisableAllControls;
    try
      Modulo.CloseSession;
      for C := 0 to Modulo.ComponentCount - 1 do
       if Modulo.Components[C] is TZTable then
       begin
         UpdStd(SRestructurando + '(' + TZTable(Modulo.Components[C]).TableName + ')');
         RestructTable(TZTable(Modulo.Components[C]));
       end;
    finally
      Modulo.OpenSession;
      Modulo.EnableAllControls;
    end;
  finally
    UpdStd('');
    Enabled := True;
    Screen.Cursor := crDefault;
  end;
end;}

procedure TVC2MainForm.URLItemClick(Sender: TObject);
begin
  ShellExecute(Handle, nil, PChar(TMenuItem(Sender).Hint), nil, nil, SW_NORMAL);
end;

procedure TVC2MainForm.UpdateStatusSimpleText(const S: string);
begin
  UpdStd(S);
end;

procedure TVC2MainForm.Buscaractualizacin1Click(Sender: TObject);
begin
  CheckForUpdateNewProc(ctAutoConnect);
end;

procedure TVC2MainForm.WMCheckForUpdate(var Msg: TMessage);
var
  LastCheck: TDateTime;
  DaysCount: Integer;
begin
  Application.ProcessMessages;
  try
    DaysCount := Reg.ReadInteger(SAutoUpdateDaysCount, 15);
    if DaysCount = 0 then Exit;
    LastCheck := Reg.ReadDateTime(SAutoUpdateLastCheck, 0);
    if (LastCheck = 0) or (DifDias(Date, LastCheck) >= DaysCount) then
    begin
      Reg.WriteDateTime(SAutoUpdateLastCheck, Date);
      CheckForUpdateNewProc(ctAsk4Connection);
    end;
  except
    Application.HandleException(Self);
  end;
end;

procedure TVC2MainForm.HMCreateAPF(var Msg: TMessage);
begin
  AgregarPeliculasFrm.Cargar;
  AgregarPeliculasFrm.CalcularFachaDevolucion;
  AgregarPeliculasFrmVisible := AgregarPeliculasFrm.Visible;
end;

procedure TVC2MainForm.Botonesdesecciones1Click(Sender: TObject);
begin
  Abajo1.Enabled := PagControl.Style = tsTabs;
  Izquierda1.Enabled := PagControl.Style = tsTabs;
  Derecha1.Enabled := PagControl.Style = tsTabs;
  Botones1.Enabled := PagControl.TabPosition = tpTop;
  Botonesplanos1.Enabled := PagControl.TabPosition = tpTop;
end;

procedure TVC2MainForm.ApplicationMessage(var Msg: tagMSG; var Handled: Boolean);
begin
  if (Msg.message = WM_KEYDOWN) and (Msg.wParam = VK_F12) then
  begin
    Modoadministrador1.Click;
    Handled := True;
  end;
end;

procedure TVC2MainForm.ContaFiltByDateChkClick(Sender: TObject);
begin
  ContaFecha1.Enabled := ContaFiltByDateChk.Checked;
  ContaFecha2.Enabled := ContaFiltByDateChk.Checked;
  ToolButton34.Enabled := ContaFiltByDateChk.Checked;
  if Sender <> nil then
    OpenQryIngresos(ContaFecha1);
end;

const
  EnableColors: Array[Boolean] of TColor = (clBtnface, clWindow);

procedure TVC2MainForm.ContaFiltByClientChkClick(Sender: TObject);
begin
  CarnedClienteEdt.Enabled := ContaFiltByClientChk.Checked;
  CarnedClienteEdt.Color := EnableColors[CarnedClienteEdt.Enabled];
  if Sender <> nil then
    OpenQryIngresos(ContaFecha1);
end;

procedure TVC2MainForm.AlqFiltByCodChkClick(Sender: TObject);
begin
  AlqFiltByCodEdt.Enabled := AlqFiltByCodChk.Checked;
  AlqFiltByCodEdt.Color := EnableColors[AlqFiltByCodEdt.Enabled];
  if Sender <> nil then
    OpenQryAlquiladas(AlquiladasFecha1);
end;

procedure TVC2MainForm.CarnedClienteEdtKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    OpenQryIngresos(nil);
end;

procedure TVC2MainForm.AlqFiltByCodEdtKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    OpenQryAlquiladas(nil);
end;

procedure TVC2MainForm.MorososGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    MorosoJumpItem.Click;
end;

procedure TVC2MainForm.DeudososGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    DeudososJumpItem.Click;
end;

procedure TVC2MainForm.AlquiladasGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    PeliAlq2JumpItem.Click;
end;

procedure TVC2MainForm.IngresosGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    IngresoJumpItem.Click;
end;

procedure TVC2MainForm.ClientesGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  AbortarTeclas(Sender, Key, Shift);
  if Key = VK_RETURN then
  begin
    ClienteAlqJumpItem.Click;
    Abort;
  end;
end;

procedure TVC2MainForm.PeliculasGrdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  AbortarTeclas(Sender, Key, Shift);
  if Key = VK_RETURN then
  begin
    PeliAlqJumpItem.Click;
    Abort;
  end;
end;

function TVC2MainForm.AddInfoTab(const aCaption: string = ''): TVCInfoTabSheet;
begin
  Result := TVCInfoTabSheet.Create(Self);
  Result.PageControl := InfoPagCtrl;
  Result.Caption := aCaption;
end;

procedure TVC2MainForm.Archivo1Click(Sender: TObject);
begin
  Copiarpida1.Enabled := Modulo.FDBEngineEmbeded;
  Mantenimiento1.Enabled := Modulo.FDBEngineEmbeded;
end;

procedure TVC2MainForm.HMQuitarSplah(var Msg: TMessage);
begin
  QuitarSplash;
end;

procedure TVC2MainForm.PeliculasGrdCellClick(Column: TColumn);
var
  OldVal: Boolean;
begin
  if ((PeliculasGrd.GetDataCellUnderMouse.X = 0) and (Modulo.qryAlquiladasClientes.RecordCount > 0)) or
    ((not (GetKeyState(VK_CONTROL) >= 0))) then
  begin
    OldVal := Modulo.GetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value);
    Modulo.SetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value, not OldVal);
    PeliculasGrd.Repaint;
  end;
end;

procedure TVC2MainForm.PeliculasGrdFirstColumnCheckCheckedChange(
  Sender: TObject; NewCheckedVal: Boolean);
var
  Bookmark: TBookmark;
begin
  Bookmark := Modulo.qryAlquiladasClientes.GetBookmark;
  Modulo.qryAlquiladasClientes.DisableControls;
  try
    Modulo.qryAlquiladasClientes.First;
    while not Modulo.qryAlquiladasClientes.Eof do
    begin
      Modulo.SetAlquiladasSelected(Modulo.qryAlquiladasClientesId.Value, NewCheckedVal);
      Modulo.qryAlquiladasClientes.Next;
    end;
    Modulo.qryAlquiladasClientes.GotoBookmark(Bookmark);
  finally
    Modulo.qryAlquiladasClientes.EnableControls;
    Modulo.qryAlquiladasClientes.FreeBookmark(Bookmark);
  end;
end;

initialization
   Application.HelpFile := VClubExePath + 'VC2.hlp';
end.
