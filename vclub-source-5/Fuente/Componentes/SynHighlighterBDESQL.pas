unit SynHighlighterBDESQL;

{ $Id: SynHighlighterBDESQL.pas,v 1.2 2007/07/09 19:54:25 ranametal Exp $ }

{$I SynEdit.inc}

interface

uses
  SysUtils, Classes,
  {$IFDEF SYN_CLX}
  Qt, QControls, QGraphics,
  {$ELSE}                      
  Windows, Messages, Controls, Graphics,
  {$ENDIF}
  SynEditTypes, SynEditHighlighter, SynHighlighterHashEntries;

type
  TtkTokenKind = (tkComment, tkIdentifier, tkKey, tkNull, tkNumber, tkSpace,
    tkString, tkSymbol {,pstkVariable});

  TRangeState = (rsUnknown, rsString, rsCStyleComment);

  TProcTableProc = procedure of object;

  TSynHighlighterBDESQL = class(TSynCustomHighlighter)
  private
    fLine: PChar;
    fLineNumber: integer;
    fProcTable: array[#0..#255] of TProcTableProc;

    Run: longint;
    fStringLen: integer;
    fToIdent: PChar;
    fTokenPos: integer;
    fTokenID: TtkTokenKind;
    fRange: TRangeState;

    StringOpenChar: char;

    fCommentAttri: TSynHighlighterAttributes;
    fVariableAttri: TSynHighlighterAttributes;
    fIdentifierAttri: TSynHighlighterAttributes;
    fKeyAttri: TSynHighlighterAttributes;
    fNumberAttri: TSynHighlighterAttributes;
    fSpaceAttri: TSynHighlighterAttributes;
    fStringAttri: TSynHighlighterAttributes;
    FSymbolAttri: TSynHighlighterAttributes;

    fKeywords: TSynHashEntryList;

    function KeyHash(ToHash: PChar): integer;
    function KeyComp(const aKey: string): boolean;
    procedure NullProc;
    procedure SpaceProc;
    procedure IdentProc;
    procedure NumberProc;
    procedure StringOpenProc;
    procedure StringProc;
    procedure UnknownProc;
    procedure SymbolProc;
    procedure CStyleCommentOpenProc;
    procedure CStyleCommentProc;
    procedure CommentOpenProc;
    procedure CommentProc;
    procedure DoAddKeyword(AKeyword: string; AKind: integer);
    procedure MakeMethodTables;
  protected
    function GetIdentChars: TSynIdentChars; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function IdentKind(MayBe: PChar): TtkTokenKind;
    function GetDefaultAttribute(Index: integer): TSynHighlighterAttributes;
      override;
    function GetRange: Pointer; override;
    procedure ResetRange; override;
    procedure SetRange(Value: Pointer); override;
    function GetEol: boolean; override;
    function GetToken: string; override;
    function GetTokenAttribute: TSynHighlighterAttributes; override;
    function GetTokenID: TtkTokenKind;
    function GetTokenKind: integer; override;
    function GetTokenPos: integer; override;
    procedure Next; override;
    procedure SetLine(NewValue: string; LineNumber: integer); override;
  published
    property SpaceAttri: TSynHighlighterAttributes read fSpaceAttri write fSpaceAttri;
    property IdentifierAttri: TSynHighlighterAttributes
      read fIdentifierAttri write fIdentifierAttri;
    property KeyAttri: TSynHighlighterAttributes read fKeyAttri write fKeyAttri;
    property NumberAttri: TSynHighlighterAttributes read fNumberAttri write fNumberAttri;
    property StringAttri: TSynHighlighterAttributes read fStringAttri write fStringAttri;
    property SymbolAttri: TSynHighlighterAttributes read FSymbolAttri write FSymbolAttri;
    property CommentAttri: TSynHighlighterAttributes read fCommentAttri write fCommentAttri;
    property VariableAttri: TSynHighlighterAttributes
      read fVariableAttri write fVariableAttri;
  end;

implementation

uses
  SynEditStrConst;

const
  TSynSpecialChars = ['À'..'Ö', 'Ø'..'ö', 'ø'..'ÿ'];
  TSynValidStringChars = ['_', '0'..'9', 'A'..'Z', 'a'..'z'] + TSynSpecialChars;

resourcestring
  SYNS_AttrSymbol = 'Symbol';

var
  Identifiers: array[#0..#255] of bytebool;
  mHashTable: array[#0..#255] of integer;

const
  KeyWords: String =
  'ACTIVE,ADD,ALL,AFTER,ALTER,AND,ANY,AS,ASC,ASCENDING,ATAUTO,AUTOINC,AVGBASE_NAME,BEFORE,BEGIN,'+
  'BETWEEN,BLOB,BOOLEAN,BOTH,BY,BYTES,CACHE,CAST,CHAR,CHARACTER,CHECK,CHECK_POINT_LENGTH,COLLATE,'+
  'COLUMN,COMMIT,COMMITTED,COMPUTED,CONDITIONAL,CONSTRAINT,CONTAINING,COUNT,CREATE,CSTRING,CURRENT,'+
  'CURSOR,DATABASE,DATE,DAY,DEBUG,DEC,DECIMAL,DECLARE,DEFAULT,DELETE,DESC,DESCENDING,DISTINCT,'+
  'DO,DOMAIN,DOUBLE,DROPELSEEND,ENTRY_POINT,ESCAPE,EXCEPTION,EXECUTE,EXISTS,EXIT,EXTERNAL,EXTRACT,'+
  'FILE,FILTER,FLOAT,FOR,FOREIGN,FROM,FULL,FUNCTION,GDSCODE,GENERATOR,GEN_ID,GRANT,GROUP,GROUP_COMMIT_WAIT_TIME,'+
  'HAVING,HOUR,IF,IN,INT,INACTIVE,INDEX,INNER,INPUT_TYPE,INSERT,INTEGER,INTO,IS,ISOLATION,JOIN,KEY,'+
  'LONG,LENGTH,LOGFILE,LOWER,LEADING,LEFT,LEVEL,LIKE,LOG_BUFFER_SIZE,MANUAL,MAX,MAXIMUM_SEGMENT,'+
  'MERGE,MESSAGE,MIN,MINUTE,MODULE_NAME,MONEY,MONTH,NAMES,NATIONAL,NATURAL,NCHAR,NO,NOT,NULL,'+
  'NUM_LOG_BUFFERS,NUMERIC,OF,ON,ONLY,OPTION,OR,ORDER,OUTER,OUTPUT_TYPE,OVERFLOW,PAGE_SIZE,'+
  'PAGE,PAGES,PARAMETER,PASSWORD,PLAN,POSITION,POST_EVENT,PRECISION,PROCEDURE,PROTECTED,PRIMARY,'+
  'PRIVILEGES,RAW_PARTITIONS,RDB$DB_KEY,READ,REAL,RECORD_VERSION,REFERENCES,RESERV,RESERVING,'+
  'RETAIN,RETURNING_VALUES,RETURNS,REVOKE,RIGHT,ROLLBACK,SECOND,SEGMENT,SELECT,SET,SHARED,SHADOW,'+
  'SCHEMA,SINGULAR,SIZE,SMALLINT,SNAPSHOT,SOME,SORT,SQLCODE,STABILITY,STARTING,STARTS,STATISTICS,'+
  'SUB_TYPE,SUBSTRING,SUM,SUSPEND,TABLE,THEN,TIME,TIMESTAMP,TIMEZONE_HOUR,TIMEZONE_MINUTE,'+
  'TO,TRAILING,TRANSACTION,TRIGGER,TRIM,UNCOMMITTED,UNION,UNIQUE,UPDATE,UPPER,USER,VALUE,VALUES,'+
  'VARCHAR,VARIABLE,VARYING,VIEW,WAIT,WHEN,WHERE,WHILE,WITH,WORK,WRITE,YEAR,' +
  'DROP,SHOW,LIMIT,TRUNCATE';

procedure MakeIdentTable;
var
  c: char;
begin
  FillChar(Identifiers, SizeOf(Identifiers), 0);
  for c := 'a' to 'z' do
    Identifiers[c] := True;
  for c := 'A' to 'Z' do
    Identifiers[c] := True;
  for c := '0' to '9' do
    Identifiers[c] := True;

  Identifiers['_'] := True;

  FillChar(mHashTable, SizeOf(mHashTable), 0);
  mHashTable['_'] := 1;
  for c := 'a' to 'z' do
    mHashTable[c] := 2 + Ord(c) - Ord('a');
  for c := 'A' to 'Z' do
    mHashTable[c] := 2 + Ord(c) - Ord('A');
end;

function TSynHighlighterBDESQL.KeyHash(ToHash: PChar): integer;
begin
  Result := 0;
  while Identifiers[ToHash^] do
  begin
    {$IFOPT Q-}
    Result := 7 * Result + mHashTable[ToHash^];
    {$ELSE}
    Result := (7 * Result + mHashTable[ToHash^]) and $FFFFFF;
    {$ENDIF}
    inc(ToHash);
  end;
  Result := Result and $1FF;
  fStringLen := ToHash - fToIdent;
end;

function TSynHighlighterBDESQL.KeyComp(const aKey: string): boolean;
var
  i: integer;
  pKey1, pKey2: PChar;
begin
  pKey1 := fToIdent;
  pKey2 := pointer(aKey);
  for i := 1 to fStringLen do
  begin
    if mHashTable[pKey1^] <> mHashTable[pKey2^] then
    begin
      Result := False;
      exit;
    end;
    Inc(pKey1);
    Inc(pKey2);
  end;
  Result := True;
end;

function TSynHighlighterBDESQL.IdentKind(MayBe: PChar): TtkTokenKind;
var
  Entry: TSynHashEntry;
begin
  fToIdent := MayBe;
  Entry := fKeywords[KeyHash(MayBe)];
  while Assigned(Entry) do
  begin
    if Entry.KeywordLen > fStringLen then
      break
    else if Entry.KeywordLen = fStringLen then
      if KeyComp(Entry.Keyword) then
      begin
        Result := TtkTokenKind(Entry.Kind);
        exit;
      end;
    Entry := Entry.Next;
  end;
  Result := tkIdentifier;
end;

procedure TSynHighlighterBDESQL.MakeMethodTables;
var
  I: char;
begin
  for I := #0 to #255 do
    case I of
      #0: fProcTable[I] := NullProc;
      #1..#32: fProcTable[I] := SpaceProc;
      '0'..'9': fProcTable[I] := NumberProc;
      'A'..'Z', 'a'..'z', '_' : fProcTable[I] := IdentProc;
      '/': fProcTable[I] :=  CStyleCommentOpenProc;
      '-': fProcTable[I] := CommentOpenProc;
      '|', '*', '<', '>', ',', '=', '~', '!', '^', '(', ')':
        fProcTable[I] := SymbolProc;
      '"', '''', '`': fProcTable[I] := StringOpenProc;
      else
        fProcTable[I] := UnknownProc;
    end;
end;

constructor TSynHighlighterBDESQL.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  fKeywords := TSynHashEntryList.Create;

  fCommentAttri := TSynHighlighterAttributes.Create(SYNS_AttrComment);
  fCommentAttri.Style := [fsItalic];
  fCommentAttri.Foreground := clNavy;
  AddAttribute(fCommentAttri);

  fIdentifierAttri := TSynHighlighterAttributes.Create(SYNS_AttrIdentifier);
  fIdentifierAttri.Foreground := clWindowText;
  AddAttribute(fIdentifierAttri);

  fKeyAttri := TSynHighlighterAttributes.Create(SYNS_AttrReservedWord);
  fIdentifierAttri.Foreground := clWindowText;
  fKeyAttri.Style := [fsBold];
  AddAttribute(fKeyAttri);

  fNumberAttri := TSynHighlighterAttributes.Create(SYNS_AttrNumber);
  fNumberAttri.Foreground := clGreen;
  AddAttribute(fNumberAttri);

  fSpaceAttri := TSynHighlighterAttributes.Create(SYNS_AttrSpace);
  AddAttribute(fSpaceAttri);

  fStringAttri := TSynHighlighterAttributes.Create(SYNS_AttrString);
  fStringAttri.Foreground := clRed;
  AddAttribute(fStringAttri);

  FSymbolAttri := TSynHighlighterAttributes.Create(SYNS_AttrSymbol);
  FSymbolAttri.Foreground := clBlue;
  AddAttribute(FSymbolAttri);

  SetAttributesOnChange(DefHighlightChange);
  EnumerateKeywords(Ord(tkKey), KeyWords, IdentChars, DoAddKeyword);
  MakeMethodTables;
end;

destructor TSynHighlighterBDESQL.Destroy;
begin
  fKeywords.Free;
  inherited Destroy;
end;

procedure TSynHighlighterBDESQL.SetLine(NewValue: string; LineNumber: integer);
begin
  fLine := PChar(NewValue);
  Run := 0;
  fLineNumber := LineNumber;
  Next;
end;

procedure TSynHighlighterBDESQL.IdentProc;
begin
  fTokenID := IdentKind(fLine + Run);
  Inc(Run, fStringLen);
end;

procedure TSynHighlighterBDESQL.UnknownProc;
begin
  inc(Run);
  fTokenID := tkIdentifier;
end;

procedure TSynHighlighterBDESQL.NullProc;
begin
  fTokenID := tkNull;
end;

procedure TSynHighlighterBDESQL.SpaceProc;
begin
  fTokenID := tkSpace;
  repeat
    Inc(Run);
  until (fLine[Run] > #32) or (fLine[Run] = #0);
end;

procedure TSynHighlighterBDESQL.CStyleCommentOpenProc;
begin
  if (fLine[Run + 1] = '*') then
  begin
    Inc(Run);
    fRange := rsCStyleComment;
    CStyleCommentProc;
    fTokenID := tkComment;
  end else
    SymbolProc;
end;

procedure TSynHighlighterBDESQL.CStyleCommentProc;
begin
  case fLine[Run] of
     #0: NullProc;
     #1..#32: SpaceProc;
  else
    begin
      fTokenID := tkComment;
      repeat
        if (fLine[Run] = '*') and
           (fLine[Run + 1] = '/') then
        begin
          Inc(Run, 2);
          fRange := rsUnKnown;
          Break;
        end;
        if not (fLine[Run] in [#0, #10, #13]) then
          Inc(Run);
      until fLine[Run] in [#0, #10, #13];
    end;
  end;
end;

procedure TSynHighlighterBDESQL.NumberProc;
var
  charset: set of char;
begin
  fTokenID := tkNumber;
  if (Length(fLine) > Run + 2) and (fLine[Run] = '0') and (fLine[Run + 1] = 'x') then
  begin
    Inc(Run);
    charset := ['0'..'9', 'A'..'F', 'a'..'f'];//hex
  end
  else
    charset := ['0'..'9'];//dec or octal
  repeat
    Inc(Run);
  until not (fLine[Run] in charset);
end;

procedure TSynHighlighterBDESQL.StringOpenProc;
begin
  fRange := rsString;
  StringOpenChar := fLine[Run];
  StringProc;
end;

procedure TSynHighlighterBDESQL.StringProc;
begin
  case fLine[Run] of
     #0: NullProc;
  else begin
    fTokenID := tkString;
    repeat
      Inc(Run);
    until fLine[Run] in [StringOpenChar, #0, #10, #13];
    if fLine[Run] = StringOpenChar then
    begin
      Inc(Run);
      fRange := rsUnKnown;
    end;
  end;
  end;
end;

procedure TSynHighlighterBDESQL.Next;
begin
  fTokenPos := Run;
  case fRange of
    rsCStyleComment: CStyleCommentProc;
    rsString: StringProc;
  else
    begin
      fRange := rsUnknown;
      fProcTable[fLine[Run]];
    end;
  end;
end;

function TSynHighlighterBDESQL.GetDefaultAttribute(Index: integer): TSynHighlighterAttributes;
begin
  Result := nil;
end;

function TSynHighlighterBDESQL.GetEol: boolean;
begin
  Result := (fTokenId = tkNull);
end;

function TSynHighlighterBDESQL.GetToken: string;
var
  Len: longint;
begin
  Len := Run - fTokenPos;
  SetString(Result, (FLine + fTokenPos), Len);
end;

function TSynHighlighterBDESQL.GetTokenAttribute: TSynHighlighterAttributes;
begin
  case fTokenID of
    tkComment: Result := fCommentAttri;
    tkIdentifier: Result := fIdentifierAttri;
    tkKey: Result := fKeyAttri;
    tkNumber: Result := fNumberAttri;
    tkSpace: Result := fSpaceAttri;
    tkString: Result := fStringAttri;
    tkSymbol: Result := FSymbolAttri;
    else
      Result := nil;
  end;
end;

function TSynHighlighterBDESQL.GetTokenKind: integer;
begin
  Result := Ord(fTokenId);
end;

function TSynHighlighterBDESQL.GetTokenID: TtkTokenKind;
begin
  Result := fTokenId;
end;

function TSynHighlighterBDESQL.GetTokenPos: integer;
begin
  Result := fTokenPos;
end;

function TSynHighlighterBDESQL.GetIdentChars: TSynIdentChars;
begin
  Result :=  TSynValidStringChars;
end;

procedure TSynHighlighterBDESQL.DoAddKeyword(AKeyword: string; AKind: integer);
var
  HashValue: integer;
begin
  HashValue := KeyHash(PChar(AKeyword));
  fKeywords[HashValue] := TSynHashEntry.Create(AKeyword, AKind);
end;

procedure TSynHighlighterBDESQL.ResetRange;
begin
  fRange := rsUnknown;
end;

procedure TSynHighlighterBDESQL.SetRange(Value: Pointer);
begin
  fRange := TRangeState(Value);
end;

function TSynHighlighterBDESQL.GetRange: Pointer;
begin
  Result := Pointer(fRange);
end;

procedure TSynHighlighterBDESQL.SymbolProc;
begin
  fTokenID := tkSymbol;
  Inc(Run);
end;

procedure TSynHighlighterBDESQL.CommentOpenProc;
begin
  if (fLine[Run + 1] = '-') then
  begin
    Inc(Run);
    fRange := rsCStyleComment;
    CommentProc;
    fTokenID := tkComment;
  end else
    SymbolProc;
end;

procedure TSynHighlighterBDESQL.CommentProc;
begin
  case fLine[Run] of
     #0: NullProc;
     #1..#32: SpaceProc;
  else
    begin
      fTokenID := tkComment;
      repeat
        if not (fLine[Run] in [#0, #10, #13]) then
          Inc(Run);
      until fLine[Run] in [#0, #10, #13];
      fRange := rsUnKnown;
    end;
  end;
end;

initialization
  MakeIdentTable;
end.

