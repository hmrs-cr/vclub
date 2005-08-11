unit UMemo;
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

{ $Id: UMemo.pas,v 1.3.2.1 2005/05/09 21:38:26 hm Exp $ } 
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DB, UIStateForm;

type
  TMemoFrm = class(TUIStateForm)
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  MemoFrm: TMemoFrm;

Procedure VerMemo(F: TField);
implementation

{$R *.DFM}

Procedure VerMemo(F: TField);
Begin
  if MemoFrm = nil then
     MemoFrm := TMemoFrm.Create(Application);

  with MemoFrm do
  Begin
    Memo1.Text := F.AsString;
    Caption := F.DataSet.Name + ' - ' + F.FieldName;
    Show;
  end;
end;

procedure TMemoFrm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  MemoFrm := nil;
end;

end.
