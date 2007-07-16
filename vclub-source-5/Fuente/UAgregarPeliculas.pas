unit UAgregarPeliculas;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2004  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{ $Id: UAgregarPeliculas.pas,v 1.2 2007/07/10 19:07:09 ranametal Exp $ }

interface

{$I Config.inc} { Prueba para las tag }

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, HMUtils, DBCtrls;

type
  TAgregarPeliculasFrm = class(TForm)
    AgregarBtn: TButton;
    Button3: TButton;
    NewGroupBox1: TGroupBox;
    BuscarPeliculaBtn: TButton;
    Label1: TLabel;
    CodigoPelicula: TEdit;
    Preguntar: TCheckBox;
    GroupBox1: TGroupBox;
    Button1: TButton;
    Devolucion: TDateTimePicker;
    procedure Button3Click(Sender: TObject);
    procedure AgregarBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure BuscarPeliculaBtnClick(Sender: TObject);
    procedure CodigoPeliculaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FInternalAlphaBlendVal: Byte;
    procedure WMExitSizeMove(var Msg: TMessage); message WM_EXITSIZEMOVE;
    procedure WMNCActivate(var Msg: TMessage); message WM_NCACTIVATE;
    procedure WMEnterSizeMove(var Msg: TMessage); message WM_ENTERSIZEMOVE;  
  public
    Procedure Cargar;
    Procedure Guardar;
    procedure CalcularFachaDevolucion;
  end;

var
   AgregarPeliculasFrm: TAgregarPeliculasFrm;

procedure CrearAPF;
procedure FreeAPF;
implementation

uses UModulo, UPrinsipal, HMConsts, UOpciones, UBuscarPelicula, HMRegistry,
  VClubConsts;

{$R *.DFM}

const
  SPeliBase = 'PeliFrm|';
  SPeliFrmLeft = SPeliBase + 'Left';
  SPeliFrmTop = SPeliBase + 'Top';
  SPeliFecha = SPeliBase + 'Fecha';
  SPeliVisible = SPeliBase + 'Visible';
  SPeliPreguntar = SPeliBase + 'Preguntar';
  SPeliAlphaBlend = SPeliBase + 'AlphaBlend';
  SPeliAlphaBlendValue = SPeliBase + 'AlphaBlendValue';

procedure CrearAPF;
Begin
  if AgregarPeliculasFrm <> nil then Exit;
  AgregarPeliculasFrm := TAgregarPeliculasFrm.Create(nil);
end;

Procedure FreeAPF;
Begin
  if AgregarPeliculasFrm = nil then Exit;
  AgregarPeliculasFrm.Guardar;
  FreeAndNil(AgregarPeliculasFrm);
end;

procedure TAgregarPeliculasFrm.Button3Click(Sender: TObject);
begin
  Close;
end;

procedure TAgregarPeliculasFrm.AgregarBtnClick(Sender: TObject);

  function EsClienteMoroso: Boolean;
  begin
    Result := False;

    if (Reg.ReadBool(SIgnoreMorosWarning, False)) or (not (GetKeyState(VK_SHIFT) >= 0)) then
      Exit;

    Result := VC2MainForm.EsClienteActualAltamenteMoroso or
       VC2MainForm.EsClienteActualMoroso;

    if Result then
      AtencionDlg(Format(SClienteMoroso, [Modulo.tblClientesNombre.Value]));
  end;

  function YaLaTiene: Boolean;
  begin
    with Modulo do
    begin
      Result := qryAlquiladasClientes.Locate(qryAlquiladasClientesPeliculaId.FieldName,
         CodigoPelicula.Text, []) and (AtencionDlg(Format(SYaLaTiene, [tblClientesNombre.Value,
           tblPeliculasTitulo.Value]), mbAtencionPregunta) <> mrYes);
    end;
  end;

  function NoEstaSeguro: Boolean;
  begin
    with Modulo do
    Result := Preguntar.Checked and (PreguntaDlg(Format(SAlquilar, [tblClientesNombre.Value,
      tblPeliculasTitulo.Value])) <> mrYes);
  end;

  function FechaInvalida: Boolean;
  begin
    Result := Devolucion.Date < Date;
    if Result then
      AtencionDlg(SFechaPasada);
  end;

  function NoHayCopiasDisponibles: Boolean;
  begin
    Result := not (Modulo.tblPeliculasDisponible.Value > 0);
    if Result then
      AtencionDlg(Format(SNoDisponibles, [Modulo.tblPeliculasTitulo.Value]));
  end;

var
  ModCortesiaCount, CortesiaCount: Integer;
{$IFDEF VCLUB_USE_SUPERUSER}
const
  SSuperUserCarned = '###SUPER*USER###';
{$ENDIF}
begin
  Screen.Cursor := crHourGlass;
  try
    CheckNoBasia(Modulo.tblClientes);
    if not Reg.ReadBool(soptNoSelectAllEdit, False) then
    begin
      CodigoPelicula.SetFocus;
      CodigoPelicula.SelectAll;
    end;
    with Modulo do
    begin
      RefreshDataSetIfNeeded(tblPeliculas);
      if BuscarPelicula(CodigoPelicula.Text) then
      begin
        if EsClienteMoroso or NoHayCopiasDisponibles or YaLaTiene or
          FechaInvalida or NoEstaSeguro then Exit;
        AgregarPeliculaACliente(Devolucion.Date);
        VC2MainForm.ApplicationHint;

  {$IFDEF VCLUB_USE_SUPERUSER}
        if tblClientesCarned.Value = SSuperUserCarned then
        begin
          EditRec(qryAlquiladasClientes);
          qryAlquiladasClientesCortesia.Value := True;
          PostRec(qryAlquiladasClientes);
        end else
  {$ENDIF}
        begin
          CortesiaCount := Reg.ReadInteger(SCortesiaCount, 0);
          if CortesiaCount > 0 then
          begin
            ModCortesiaCount := PeliculasCountByCliente(True) mod CortesiaCount;
            if ModCortesiaCount = 0 then
            begin
              tblClientes.Edit;
              UpdateClientesCortesiaCount(1);
              PostRec(tblClientes);
              InfoDlg(Format(SClienteCortesia, [tblClientesNombre.Value,
                tblClientesCortesiaCount.Value]));
            end;
          end;
        end;
      end else
         AtencionDlg(Format(SNoCodigo, [CodigoPelicula.Text]));
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TAgregarPeliculasFrm.FormShow(Sender: TObject);
begin
  if Modulo = nil then Exit;
  CodigoPelicula.Text :=
   Modulo.tblPeliculasCodigo.Value;
  Caption := Format(SAgregarALista, [Modulo.tblClientesNombre.Value]);
  ActiveControl := CodigoPelicula;
end;

procedure TAgregarPeliculasFrm.Cargar;
begin
   Left := Reg.ReadInteger(SPeliFrmLeft, Left);
   Top := Reg.ReadInteger(SPeliFrmTop, Top);
   Devolucion.Date := Reg.ReadDateTime(SPeliFecha, Date);
   Visible := Reg.ReadBool(SPeliVisible, Visible);
   Preguntar.Checked := Reg.ReadBool(SPeliPreguntar, True);
end;

Procedure TAgregarPeliculasFrm.Guardar;
Begin
  with Reg do
  Begin
    WriteInteger(SPeliFrmLeft, Left);
    WriteInteger(SPeliFrmTop, Top);
    WriteDateTime(SPeliFecha, Devolucion.Date);
    WriteBool(SPeliVisible, Visible);
    WriteBool(SPeliPreguntar, Preguntar.Checked);
  end;
end;

procedure TAgregarPeliculasFrm.CalcularFachaDevolucion;
var
  Fecha: TDate;

  function Dias: Integer;
  var
    C: Integer;
    SaltarDom, SaltarSab: Boolean;
  begin
    Result := 0;
    SaltarDom := Reg.ReadBool(SSaltarDomingo, True);
    SaltarSab := Reg.ReadBool(SSaltarSabado, False);
    for C := Trunc(Date) to Trunc(Fecha) do
    begin
      if SaltarDom and (DayOfWeek(C) = 1) then Inc(Result);
      if SaltarSab and (DayOfWeek(C) = 7) then Inc(Result);
    end;
  end;

begin
  Fecha := Date + Reg.ReadInteger(SDiasAlquiler, 5);
  Devolucion.Date :=  Fecha + Dias;
end;

procedure TAgregarPeliculasFrm.Button1Click(Sender: TObject);
begin
  CalcularFachaDevolucion;
end;


procedure TAgregarPeliculasFrm.BuscarPeliculaBtnClick(Sender: TObject);
begin
  with TBuscarPeliculaFrm.Create(Self) do
  try
    if ShowModal = mrOK then
      CodigoPelicula.Text := qryPeliculasCodigo.Value;
  finally
    Free;
  end;
end;

procedure TAgregarPeliculasFrm.CodigoPeliculaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_DOWN:
      begin
        Key := 0;
        BuscarPeliculaBtn.Click;
      end;
    VK_RETURN, Ord('*'):
      begin
        Key := 0;
        AgregarBtn.Click;
      end;
  end;
end;

procedure TAgregarPeliculasFrm.FormActivate(Sender: TObject);
begin
  if not Reg.ReadBool(soptNoSelectAllEdit, False) then
  begin
    CodigoPelicula.SetFocus;
    CodigoPelicula.SelectAll;
  end;
end;

procedure TAgregarPeliculasFrm.WMEnterSizeMove(var Msg: TMessage);
begin
  AlphaBlendValue := FInternalAlphaBlendVal;
  inherited;
end;

procedure TAgregarPeliculasFrm.WMExitSizeMove(var Msg: TMessage);
begin
  AlphaBlendValue := 255;
  inherited;
end;

procedure TAgregarPeliculasFrm.WMNCActivate(var Msg: TMessage);
begin
  if Boolean(Msg.WParam) then
    AlphaBlendValue := 255
  else
    AlphaBlendValue := FInternalAlphaBlendVal;
  inherited;
end;

procedure TAgregarPeliculasFrm.FormCreate(Sender: TObject);
begin
  AlphaBlend := IsWinNT and Reg.ReadBool(SPeliAlphaBlend, True);
  FInternalAlphaBlendVal := 255;
  if AlphaBlend then
    FInternalAlphaBlendVal := Reg.ReadInteger(SPeliAlphaBlendValue, 225);
end;

end.
