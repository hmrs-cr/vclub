unit UBorrarIngresos;
{
    HM VClub - una base de datos para Video Clubs (locales de alquiler de VHS y DVD)
    Copyright (C) 2001-2005 Hector Mauricio Rodríguez Segura [ranametal at users.sourceforge.net]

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

{ $Id: UBorrarIngresos.pas,v 1.2.2.3 2005/05/09 21:38:24 hm Exp $ }
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, UIStateForm, DBTables;

type
  TBorrarIngresosFrm = class(TUIStateForm)
    Label1: TStaticText;
    Picker1: TDateTimePicker;
    CancelarBtn: TButton;
    BorrarBtn: TButton;
    StaticText1: TStaticText;
    Picker2: TDateTimePicker;
    procedure BorrarBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  BorrarIngresosFrm: TBorrarIngresosFrm;

implementation

uses HMUtils, HMConsts, UModulo, UPrinsipal, VClubConsts;

{$R *.DFM}

procedure TBorrarIngresosFrm.BorrarBtnClick(Sender: TObject);
var
  C: Integer;
begin
  if PreguntaDlg(SBorrarIngresosPrompt, mbPreguntaDefBtn2) <> mrYes then
    Exit;
  Hide;
  Application.ProcessMessages;
  Screen.Cursor := crHourGlass;
  VC2MainForm.UpdStd(SBorrando);
  try
    with Modulo do
    begin
      C := tblConta.RecordCount;
      Database.Execute(Format(sSQLDeleteConta, [Date2BDEDate(Picker1.Date),
        Date2BDEDate(Picker2.Date)]));
      tblConta.Refresh;
      Dec(C, tblConta.RecordCount);
    end;
  finally
    Screen.Cursor := crDefault;
    VC2MainForm.UpdStd('');
  end;
  InfoDlg(Format(SBorrardoInfo, [C]));
  Close;
end;

procedure TBorrarIngresosFrm.FormCreate(Sender: TObject);
begin
  Picker1.Date := Date;
  Picker2.Date := Date;
end;

end.
