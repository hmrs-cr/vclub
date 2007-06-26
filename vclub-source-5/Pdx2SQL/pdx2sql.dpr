program pdx2sql;

uses
  Forms,
  UMain in 'UMain.pas' {MainFrom},
  Unit1 in 'Unit1.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TMainFrom, MainFrom);
  Application.Run;
end.
