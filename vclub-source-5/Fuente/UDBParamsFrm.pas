unit UDBParamsFrm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TParamsFrm = class(TForm)
    AceptarBtn: TButton;
    CancelarBtn: TButton;
    Label1: TLabel;
    IconImage: TImage;
    Notebook: TNotebook;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    HostNameEdit: TEdit;
    UsuarioEdit: TEdit;
    PassEdit: TEdit;
    DBNameEdit: TEdit;
    Label17: TLabel;
    MySQLEmbeddedArgumentsEdt: TMemo;
    Label11: TLabel;
    DataBaseTipeComboBox: TComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure DataBaseTipeComboBoxChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ParamsFrm: TParamsFrm;

function EditDBParams(const LabelText: string = ''; IconId: PChar = IDI_HAND): Boolean;
implementation

uses UOpciones, HMRegistry, UModulo;

{$R *.dfm}

function EditDBParams(const LabelText: string = ''; IconId: PChar = IDI_HAND): Boolean;
begin
  ParamsFrm := TParamsFrm.Create(Application);
  try
    if LabelText <> '' then
      ParamsFrm.Label1.Caption := LabelText;
    if IconId <> nil then
      ParamsFrm.IconImage.Picture.Icon.Handle := LoadIcon(0, IconId);
    Result := ParamsFrm.ShowModal = mrOk;
  finally
    FreeAndNil(ParamsFrm);
  end;
end;

procedure TParamsFrm.FormCreate(Sender: TObject);
begin
  with Reg do
  begin
    HostNameEdit.Text := ReadString(srDBHostName,  Modulo.DBConnection.HostName);
    UsuarioEdit.Text := ReadString(srDBUserName, Modulo.DBConnection.User);
    PassEdit.Text := ReadString(srDBPassword, Modulo.DBConnection.Password);
    DBNameEdit.Text := ReadString(srDBDatabaseNameMySQL, Modulo.DBConnection.Database);
    if ReadBool(srDBMySQLEmbeded, True) then
      DataBaseTipeComboBox.ItemIndex := 0
    else
      DataBaseTipeComboBox.ItemIndex := 1;
    DataBaseTipeComboBoxChange(DataBaseTipeComboBox);
    MySQLEmbeddedArgumentsEdt.Lines.CommaText := Reg.ReadString(srDBMySQLEmbededArgs, sDefaultMySQLEmbededArgs);
  end;
end;

procedure TParamsFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if ModalResult = mrOk then
  with Reg do
  begin
      WriteString(srDBHostName,  HostNameEdit.Text);
      WriteString(srDBUserName, UsuarioEdit.Text);
      WriteString(srDBPassword, PassEdit.Text);
      WriteString(srDBDatabaseNameMySQL, DBNameEdit.Text);
      WriteString(srDBMySQLEmbededArgs, MySQLEmbeddedArgumentsEdt.Lines.CommaText);
      WriteBool(srDBMySQLEmbeded, DataBaseTipeComboBox.ItemIndex = 0);
  end;
end;

procedure TParamsFrm.FormShow(Sender: TObject);
begin
  MessageBeep(MB_ICONERROR);
end;

procedure TParamsFrm.DataBaseTipeComboBoxChange(Sender: TObject);
begin
  Notebook.PageIndex := DataBaseTipeComboBox.ItemIndex;
end;

end.
