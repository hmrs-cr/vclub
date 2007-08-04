program pdx2sql;

uses
  Forms,
  UMain in 'UMain.pas' {MainFrom},
  PdxDataToSQLData in 'PdxDataToSQLData.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainFrom, MainFrom);
  Application.Run;
end.
