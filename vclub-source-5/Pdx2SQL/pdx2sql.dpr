program pdx2sql;

uses
  Forms,
  UMain in 'UMain.pas' {MainFrom},
  CreateDB in '..\Fuente\Utilidades\CreateDB.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainFrom, MainFrom);
  Application.Run;
end.
