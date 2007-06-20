unit DBDateTimePicker;
{
Name       : DBDateTimePicker
Component  : Free | With Source
Platform   : D5 | D6

Author     : Stefano Carfagna
Company    : Data Ware srl
Home Page  : www.data-ware.it 
Home Page  : www.eurolandia.it

Description: 
============
This small component allow to use DateTimePicker component linked to a database "Date Time Field".
It is usefull also as an example to link a component to a database field.
I found it very usefull.


To install :
============
- Choose from the delphi menu : Component -> Install Component
- Select the unit file name   : DBDateTimePicker.pas
- Package		      : dclusr.dpk (you can choose the package)

Build the package.

In the "Data Controls" Palette the new compoent will appear.


Comments   :
============
Send any comments to scarfagna@data-ware.it }

{ $Id: DBDateTimePicker.pas,v 1.1 2005/08/11 19:47:48 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, DbCtrls, Db;

type
  TDBDateTimePicker = class(TDateTimePicker)
  private
    { private declarations }

    // ...
    FDataLink: TFieldDataLink;
    // by HM
    FSaveFormat: string;

    procedure dataChange(Sender: TObject);
    procedure updateData(Sender: TObject);

    // datasource property
    procedure setDataSource(Value: TDataSource);
    function  getDataSource: TDataSource;

    // datafield property
    procedure setDataField(const value : string);
    function  getDataField : string;

    // field linked to the control
    function  getField : TField;

    procedure CNNotify(var Message: TWMNotify); message CN_NOTIFY;

    // enter & exit
    procedure CMExit(var Message: TCMExit); message CM_EXIT;

  public
    { public declarations }

    // constructor & distructor
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;

    // change
    procedure Change; override;

    // field linked to the control
    property Field      : TField      read getField;

  published
    { published declarations }

    // data field
    property DataField  : string      read getDataField  write setDataField;
    // data source
    property DataSource : TDataSource read getDataSource write setDataSource;
  end;

const
  sEmptyDateFormat = 'gg';

procedure Register;

implementation
uses
  CommCtrl;

constructor TDBDateTimePicker.create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FDataLink                 := TFieldDataLink.Create;
  FDataLink.Control         := Self;
  FDataLink.OnDataChange    := DataChange;
  FDataLink.OnUpdateData    := UpdateData;
  // by HM
  FSaveFormat := Format;
end;

destructor TDBDateTimePicker.destroy;
begin
  FDataLink.free;
  FDataLink := nil;

  inherited destroy;
end;

procedure TDBDateTimePicker.dataChange(Sender: TObject);
begin
  // is it a valid field ?
  if fDataLink.field <> nil then
  begin
    // set database date time
    // by HM
    if fDataLink.field.IsNull then
    begin
      if Format <> sEmptyDateFormat then
        FSaveFormat := Format;
      Format := sEmptyDateFormat;
    end  else
    begin
      Format := FSaveFormat;
      DateTime := fDataLink.field.asDateTime;
    end;
  end;
end;

procedure TDBDateTimePicker.UpdateData(Sender: TObject);
begin
  // is it a valid field ?
  if fDataLink.field <> nil then begin
    fDataLink.field.asDateTime := dateTime;
  end;
end;

function TDBDateTimePicker.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBDateTimePicker.SetDataSource(Value: TDataSource);
begin
  if not (FDataLink.DataSourceFixed and (csLoading in ComponentState)) then
    FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBDateTimePicker.GetDataField: string;
begin
  result := fDataLink.FieldName;
end;

procedure TDBDateTimePicker.SetDataField(const Value: string);
begin
  fDataLink.FieldName := Value;
end;

function TDBDateTimePicker.getField : TField;
begin
  result := FDataLink.field;
end;

// change
procedure TDBDateTimePicker.change;
begin
  // a change as been done to the field on database
  if fDataLink.edit then begin
    // call inherited change
    inherited Change;

    // set modifed status on data link
    fDataLink.modified;

    // by HM
    Format := FSaveFormat;    
  end;
end;

procedure TDBDateTimePicker.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    SetFocus;
    raise;
  end;

  inherited;
end;

procedure TDBDateTimePicker.CNNotify(var Message: TWMNotify);
begin
  with Message, NMHdr^ do
  begin
    Result := 0;
    case code of
    DTN_CLOSEUP,
    DTN_DATETIMECHANGE,
    DTN_DROPDOWN,
    DTN_USERSTRING:
      if not FDataLink.CanModify then
        Exit;
    end;
  end;
  inherited;
end;

procedure Register;
begin
  RegisterComponents('Data Controls', [TDBDateTimePicker]);
end;

end.
