unit Mylog;

interface

uses Windows, HRTimer;

type
  //TArrayLog = array[0..1048575] of integer;

  TLogArray = class
    protected
      StartTime: Double;
      cnt: integer;
      LogArray: array[0..1048575] of integer;
      HRT : THRTimer;
      function GetValue(index: integer): integer;
    public
      property BeginTime: Double read StartTime;
      property Index: integer read cnt;
      property Value[index: integer]: integer read GetValue;
      constructor Create; overload;
      destructor  Destroy; override;
      function AddValue(Value: integer): integer;
  end;

var
  Log1, Log2 : TLogArray;
  Hroad: HWND;


implementation

constructor TLogArray.Create;
begin
  inherited;
  //HRT := THRTimer.Create;
  //HRT.StartTimer;
  //tm := HRT.ReadTimer;
  cnt := 0;
  fillmemory(pointer(@LogArray), sizeof(LogArray), 0);
end;

destructor TLogArray.Destroy;
begin
   inherited;
end;

function TLogArray.AddValue(Value: integer): integer;
begin
  LogArray[cnt] := Value;
  inc(cnt);
  if cnt > 1048575 then cnt := 1048575;
  Result := cnt;
end;

function TLogArray.GetValue(index: integer): integer;
begin
   if index > cnt then begin Result := -1; Exit; end;
   Result := LogArray[index];
end;

end.
