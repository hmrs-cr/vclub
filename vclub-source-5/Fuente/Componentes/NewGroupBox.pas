unit NewGroupBox;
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

{ $Id: NewGroupBox.pas,v 1.1 2005/08/11 19:47:48 ranametal Exp $ }

interface

{$I Config.inc}

uses
  Classes, Controls, ComCtrls, StdCtrls;

type
{$IFDEF VCLUB_VCL_GROUPBOX}
  TNewGroupBox = class(TGroupBox);
{$ELSE}
  TNewGroupBox = class(TWinControl)
  private
    //FAddTrailingSpaces: Boolean;
    function GetCaption: TCaption;
    procedure SetCaption(Value: TCaption);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    constructor Create(AOwner: TComponent); override;
    //property AddTrailingSpaces: Boolean read FAddTrailingSpaces write FAddTrailingSpaces;
  published
    property Align;
    property Anchors;
    property BiDiMode;
    property Caption: TCaption read GetCaption write SetCaption;
    property Color;
    property Constraints;
    property Ctl3D;
    property DockSite;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDockDrop;
    property OnDockOver;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnGetSiteInfo;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
    property OnUnDock;
  end;
{$ENDIF}

procedure Register;
implementation

uses
  Windows, CommCtrl;

procedure Register;
begin
  RegisterComponents('HM NIS Edit', [TNewGroupBox]);
end;


{ TNewGroupBox }

{$IFNDEF VCLUB_VCL_GROUPBOX}
constructor TNewGroupBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := [csAcceptsControls, csSetCaption];
  //FAddTrailingSpaces := True;
//  ParentColor := False;
  Width := 185;
  Height := 105;
end;

procedure TNewGroupBox.CreateParams(var Params: TCreateParams);
begin 
  inherited CreateParams(Params);
  CreateSubClass(Params, 'BUTTON');
  Params.Style := Params.Style or BS_GROUPBOX;
  Params.ExStyle := Params.ExStyle or WS_EX_TRANSPARENT;
end;

function TNewGroupBox.GetCaption: TCaption;
begin
  Result := inherited Caption;
end;

procedure TNewGroupBox.SetCaption(Value: TCaption);
begin
  if Value <> '' then
  begin
    if (Value[1] = '"') and (Value[Length(Value)] = '"') then
    begin
      Delete(Value, 1, 1);
      SetLength(Value, Length(Value) - 1);
    end;
    //if FAddTrailingSpaces then Value := ' ' + Value + ' ';
  end;
  inherited Caption := Value;
end;
{$ENDIF}

end.
