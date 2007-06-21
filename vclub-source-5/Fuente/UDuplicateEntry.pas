unit UDuplicateEntry;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2005  Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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


{ $Id: UDuplicateEntry.pas,v 1.1 2007/06/20 23:05:29 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ZDataSet, Grids, DBGrids, HMDBGrid,
  ZAbstractRODataset, ZAbstractDataset;

type
  TCheckKind = (ckCedula, ckNombre);
  
  TDuplicateEntryFrm = class(TForm)
    HMDBGrid1: THMDBGrid;
    Query: TZQuery;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    DataSource1: TDataSource;
    QueryCarned: TStringField;
    QueryNombre: TStringField;
    QueryCedula: TStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure QueryFilterRecord(DataSet: TDataSet; var Accept: Boolean);
  private
    IgnoreList: TStrings;
    FCheckKind: TCheckKind;
  public
    { Public declarations }
  end;

var
  DuplicateEntryFrm: TDuplicateEntryFrm;

function CheckForDuplicate(const CheckKind: TCheckKind; const Value: string): Boolean;
implementation

uses
  UModulo, HMRegistry;

//número de cédula
// nombre

{$R *.dfm}

function CheckForDuplicate(const CheckKind: TCheckKind; const Value: string): Boolean;
const
  FieldNames: array[TCheckKind] of string = ('Cedula', 'Nombre');
  LabelText: array[TCheckKind] of string = ('número de cédula', 'nombre');
begin
  with TDuplicateEntryFrm.Create(Application) do
  try
    FCheckKind := CheckKind;
    Query.SQL.Text := Format(Query.SQL.Text, [FieldNames[CheckKind], Value]);
    Query.BeforeOpen := Modulo.DataSetBeforeOpen;
    Query.Open;
    if (Query.RecordCount = 0) or
      // Arregalar esto.
     ((Query.RecordCount = 1) and (Modulo.tblClientes.State = dsEdit)) then
    begin
      Result := True;
      Exit;
    end;
    Label1.Caption := Format(Label1.Caption, [LabelText[CheckKind], LabelText[CheckKind]]);
    Result := ShowModal = mrOK;
  finally
    Free;
  end;
end;

procedure TDuplicateEntryFrm.FormCreate(Sender: TObject);
const
  OptionNames: array[TCheckKind] of string = ('IgnoreCedulaList', 'IgnoreNombreList');
begin
  IgnoreList := TStringList.Create;
  IgnoreList.CommaText := Reg.ReadString(OptionNames[FCheckKind], '');
  Query.Filtered := IgnoreList.Count > 0;
end;

procedure TDuplicateEntryFrm.FormDestroy(Sender: TObject);
begin
  IgnoreList.Free;
end;

procedure TDuplicateEntryFrm.QueryFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
var
  S: String;
  C: Integer;
begin
  if FCheckKind = ckCedula then
    S := QueryCedula.Value
  else
    S := QueryNombre.Value;
  for C := 0 to IgnoreList.Count - 1 do
    if SameText(S, IgnoreList[C]) then
    begin
      Accept := False;
      Break;
    end;
end;

end.
