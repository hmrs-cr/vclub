unit HMDBGrid;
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

// Esta es una nueva DBGrid con un mejor soporte para la rueda del ratón
// y otras pequeñas mejoras.

{ $Id: HMDBGrid.pas,v 1.3 2007/07/13 20:34:06 ranametal Exp $ }

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids;

type
  TCanSelectColEvent = procedure (Sender: TObject; Column: TColumn;
     Var Canselect: Boolean) of object;
  TFirstColumnCheckCheckedChangeEvent = procedure(Sender: TObject;
    NewCheckedVal: Boolean) of object;

  THMDBGrid = class(TDBGrid)
  private
    FCanSelectCol: TCanSelectColEvent;
    FOnFirstColumnCheckCheckedChange: TFirstColumnCheckCheckedChangeEvent;
    FFirstColumnChecks: Boolean;
    FFirstColumnCheckChecked: Boolean;
    procedure SetFirstColumnCheckChecked(const Value: Boolean);
  protected
    function DoMouseWheelDown(Shift: TShiftState;
      MousePos: TPoint): Boolean; override;
    function DoMouseWheelUp(Shift: TShiftState;
       MousePos: TPoint): Boolean; override;
    function SelectCell(ACol, ARow: Longint): Boolean;  override;
    procedure DblClick; override;
    procedure TitleClick(Column: TColumn); override;
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DoPageUp;
    procedure DoPageDown;
    function GetDataCellUnderMouse: TGridCoord;
    procedure ShowEditor;
  published
    property FirstColumnChecks: Boolean read FFirstColumnChecks write FFirstColumnChecks;
    property FirstColumnCheckChecked: Boolean read FFirstColumnCheckChecked write SetFirstColumnCheckChecked;
    Property OnCanSelectCol: TCanSelectColEvent  Read FCanSelectCol write FCanSelectCol;
    property OnFirstColumnCheckCheckedChange: TFirstColumnCheckCheckedChangeEvent
      read FOnFirstColumnCheckCheckedChange write FOnFirstColumnCheckCheckedChange;
    Property OnResize;
  end;

Procedure Register;
implementation
uses
  EditGrd, HMUtils;

procedure Register;
begin
  RegisterComponents('Data Controls', [THMDBGrid]);
end;


procedure THMDBGrid.TitleClick(Column: TColumn);
begin
  if (FFirstColumnChecks and (Column.Index = 0)) then
  begin
    FFirstColumnCheckChecked := not FFirstColumnCheckChecked;
    if Assigned(FOnFirstColumnCheckCheckedChange) then
      FOnFirstColumnCheckCheckedChange(Self, FFirstColumnCheckChecked);
    Repaint;
  end;
  inherited TitleClick(Column);
end;

constructor THMDBGrid.Create(AOwner: TComponent);
Begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
end;


procedure THMDBGrid.DblClick;
var
  Cell: TGridCoord;
begin
  Cell := GetDataCellUnderMouse;
  if (Cell.Y = -1) and not(FFirstColumnChecks and (Cell.X = 0)) then
    EditGrid(Self, Cell.X)
  else
    inherited DblClick;
end;

Function THMDBGrid.DoMouseWheelDown(Shift: TShiftState; MousePos: TPoint): Boolean;
var
  Key: Word;
Begin
  Result := True;
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
  begin
    Key := VK_DOWN;
    KeyDown(Key, []);
  end;
end;

Function THMDBGrid.DoMouseWheelUp(Shift: TShiftState; MousePos: TPoint): Boolean;
var
  Key: Word;
Begin
  Result := True;
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
  begin
    Key := VK_UP;
    KeyDown(Key, []);
  end;
end;


procedure THMDBGrid.DoPageDown;
begin
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.MoveBy(VisibleRowCount);
end;

procedure THMDBGrid.DoPageUp;
begin
  if Assigned(DataLink.DataSet) and (DataLink.DataSet.Active) then
    DataLink.DataSet.MoveBy(-VisibleRowCount);
end;

procedure THMDBGrid.DrawCell(ACol, ARow: Integer; ARect: TRect;
  AState: TGridDrawState);
begin
  inherited DrawCell(ACol, ARow, ARect, AState);
  if FFirstColumnChecks and (gdFixed in AState) and (RawToDataColumn(ACol) = 0) then
    DrawCheckBox(Canvas, ARect, FFirstColumnCheckChecked);
end;

function THMDBGrid.GetDataCellUnderMouse: TGridCoord;
var
  Point: TPoint;
begin
  Point := ScreenToClient(Mouse.CursorPos);
  Result := MouseCoord(Point.X, Point.Y);
  Result.X := RawToDataColumn(Result.X);
  if dgTitles in Options then
    Dec(Result.Y);
end;

function THMDBGrid.SelectCell(ACol, ARow: Longint): Boolean;
begin
  Result := inherited SelectCell(ACol, ARow);
  if Assigned(FCanSelectCol) then
    FCanSelectCol(Self, Columns[RawToDataColumn(ACol)], Result);
end;

procedure THMDBGrid.ShowEditor;
begin
  Self.Show;
  inherited ShowEditor;
  Self.SetFocus;
end;

procedure THMDBGrid.SetFirstColumnCheckChecked(const Value: Boolean);
begin
  if Value <> FFirstColumnCheckChecked then
  begin
    FFirstColumnCheckChecked := Value;
    if Assigned(FOnFirstColumnCheckCheckedChange) then
      FOnFirstColumnCheckCheckedChange(Self, FFirstColumnCheckChecked);
  end;
end;

end.

