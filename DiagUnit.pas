unit DiagUnit;

interface

uses
   Windows, Messages, Classes, Dialogs, SysUtils, ComCtrls, mainform;

type
  TComPort = class(TComponent)
    private
      FOnDisconnect : TNotifyEvent;
      COMTimeOut    : TCommTimeouts;
      DCB  : TDCB;
      Stat : TCOMStat;
      hCOM : THandle;
      BufIn : array[0..4095] of Byte;
      BufOut : array[0..4095] of Byte;
      procedure      TimeIsUp(Sender: TObject);
    public
      nPort         : integer;
      varRead       : Byte;
      TimeOut       : Boolean;
      Connected     : Boolean;
      Lock          : Boolean;
      property       OnDisconnect : TNotifyEvent read FOnDisconnect write FOnDisconnect;
      constructor    Create(AOwner: TComponent);override;
      destructor     Destroy;override;
      procedure      disconnect;
      procedure      SetPort(Baud : integer);
      procedure      OpenPort(numberPort : integer);
      procedure      ClosePort;
      procedure      LinkWithABS;
      function       Read: byte;
      procedure      ReadSpeed;
      procedure      Write(Data: byte);
      function       ReadEEPROM(Addr: integer): byte;
      function       ReadVersion(Addr: integer): byte;
      function       ReadRAM(Addr: integer): byte;
      function       ReadMemory(Addr: integer): byte;
      function       WriteEEPROM(Addr: integer; Data: byte): byte;
      function       ReadCurLevHS1: byte;
      function       ReadCurLevHS2: byte;
      procedure      SinxroR;
      procedure      RoadTst;
      procedure      RoadTstE;
      procedure      Reset;
      procedure      TestMod(OutByte : byte);
end;

var
    cPort         : TCOMPort;
    activError    : array[0..15] of byte;
    ArrayOfSpeed  : Array[0..65535] of byte;
    ArrayForWrite : Array[0..65535] of byte;



implementation


constructor TCOMPort.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  TimeOut := False;
end;

destructor TCOMPort.Destroy;
begin
  inherited Destroy;
end;

procedure TCOMPort.ClosePort;
begin
   if hCOM <> 0 then CloseHandle(hCOM);
   nPort := 0;
   hCOM := 0;
end;

procedure  TCOMPort.OpenPort(numberPort : integer);
var
   errors : integer;
begin
   Lock := False;
   nPort := numberPort;
   if hCOM <> 0 then CloseHandle(hCOM);
   hCOM := CreateFile(PChar('\\.\COM' + IntToStr(nPort)),
                      Generic_Read or Generic_Write,0,nil,
                      Open_Existing,0,0);
   errors := GetLastError;
   If hCOM = Invalid_Handle_Value then
      begin
          ShowMessage('Не могу открыть порт'#13#10 + 'Ошибка №: ' + inttostr(errors));
          Lock := True;
          ClosePort;
          Exit;
       end;
   SetupComm(hCOM,4096,4096);
{Если установить ReadIntervalTimeout и
 ReadTotalTimeoutMultiplier в значение MAXDWORD, а
 ReadTotalTimeoutConstant в значение большее чем нуль и
 меньше чем MAXDWORD, то когда вызывается функция ReadFile
 происходит одно из следующего:
·	Если имеются любые символы во входном буфере,
        ReadFile возвращается немедленно с символами в буфере.
·	Если символы во входном буфере отсутствуют,
        ReadFile ждет, пока символ не прибывает и затем немедленно возвращается.
·	Если в пределах времени, указанного в ReadTotalTimeoutConstant,
        символ не прибывает, то ReadFile завершается.}
   COMTimeOut.ReadIntervalTimeout := MAXDWORD;
   COMTimeOut.ReadTotalTimeoutMultiplier := MAXDWORD;
   COMTimeOut.ReadTotalTimeoutConstant := 2500;
   COMTimeOut.WriteTotalTimeoutMultiplier := 0;
   COMTimeOut.WriteTotalTimeoutConstant := 2500;
   SetCommTimeouts(hCOM, COMTimeOut);
   SetPort(9600);
//IF not ADAPTER
   EscapeCommFunction( hCOM, SETDTR);
end;

//Установка Baud Rate
procedure  TCOMPort.SetPort(Baud: integer);
var
  fDtrControl, errors, Bytes : dword;
begin
  // read settings
  If Not GetCommState( hCOM, DCB) Then
  Begin
     // can't read
     ShowMessage('Не удается прочитать данные');
     Exit;
  End;
   ClearCommError(hCOM, Errors, @Stat);
   ReadFile(hCOM, BufIn, Stat.cbInQue, Bytes, nil);
   with DCB do
      begin
         BaudRate:= Baud;
         ByteSize:=8;//SETRTS
         Parity:=NOPARITY;
         StopBits:=OneStopBit;
      end;
   if not SetCommState(hCOM,DCB) then ShowMessage('Порт не настроен.');

end;

procedure TCOMPort.LinkWithABS;
begin
   Connected := false;
   //Write(5);
   //Write(16); //режим диагностики
//   Write(5);
   Write($AA);
//   Write(5);
   Write($BB);
//   Write(5);
   Write($CC);
//   Write(5);
   Write($DD);
//   Write(5);
   Write($EE);
//   Write(5);
   Write($FF);
   repeat
      sleep(0);
      varRead := Read;
   //until (varRead = $55) or (TimeOut);
   until (varRead > 0) or (TimeOut);
   if not TimeOut then Connected := true;
end;

//Ожидание данных в буфере и чтение
function TCOMPort.Read;
var
  Bytes : dWord;
begin
   Read := 0;
   fillmemory(pointer(@BufIn), sizeof(BufIn), 0);
   ReadFile(hCom,BufIn,1,Bytes,nil);
    if Bytes = 0 then
      TimeIsUp(Self)
      else
         Read := BufIn[0];
end;

procedure TCOMPort.ReadSpeed;
var
  Bytes : dWord;
  i, addr : integer;
  BufInLocal : array[0..4095] of byte;
begin
   fillmemory(pointer(@BufInLocal), sizeof(BufInLocal), 0);
   ReadFile(hCom,BufInLocal,4096,Bytes,nil);
   if Bytes = 0 then
      TimeIsUp(Self)
      else
         begin
            addr := ArrayOfSpeed[65534]*256 + ArrayOfSpeed[65535];
            for i := 0 to Bytes-1 do ArrayOfSpeed[addr+i] := BufInLocal[i];
            addr := addr + integer(Bytes);
            ArrayOfSpeed[65534] := hi(addr);
            ArrayOfSpeed[65535] := lo(addr);
           end;
end;

//Запись данных в буфер
procedure TCOMPort.Write(Data : byte);
var
   Bytes  : dword;
begin
// IF ADAPTER
   BufOut[0] := 5;
   WriteFile(hCom,BufOut,1,Bytes,nil);

   BufOut[0] := Data;
   WriteFile(hCom,BufOut,1,Bytes,nil);
end;

function TCOMPort.ReadEEPROM(Addr: integer): byte;
begin
//  Write(5);
  Write(1);
//  Write(5);
  Write(hi(Addr+$800));
//  Write(5);
  Write(lo(Addr+$800));
  result := Read;
end;

function TCOMPort.ReadVersion(Addr: integer): byte;
begin
//  Write(5);
  Write(1);
//  Write(5);
  Write(hi(Addr+$FD00));
//  Write(5);
  Write(lo(Addr+$FD00));
  result := Read;
end;

function TCOMPort.ReadCurLevHS1: byte;
begin
//  Write(5);
  Write(7);
  result := Read;
end;

function TCOMPort.ReadCurLevHS2: byte;
begin
//  Write(5);
  Write(8);
  result := Read;
end;

procedure TCOMPort.SinxroR;
begin
//  Write(5);
  Write(77);
end;

procedure TCOMPort.RoadTst;
begin
//  Write(5);
  Write($FA);
end;

procedure TCOMPort.Reset;
begin
//  Write(5);
  Write(99);
end;

procedure TCOMPort.RoadTstE;
begin
//  Write(5);
  Write(0);
end;

procedure TCOMPort.TestMod(OutByte : byte);
begin
//  Write(5); //команда адаптеру
  Write(6); //команда передачи байта OutByte
//  Write(5); //команда адаптеру
  Write(OutByte);
end;

function TCOMPort.WriteEEPROM(Addr: integer; Data: byte): byte;
begin
//  Write(5);
  Write(2);     //команда записи в EEPROM
//  Write(5);
  Write(hi(Addr));
//  Write(5);
  Write(lo(Addr));
//  Write(5);
  Write(Data);
  result := Read;
end;

function TCOMPort.ReadRAM(Addr: integer): byte;
var
   offset, page : byte;
begin
//  Write(5);
  Write(1);
//  Write(5);
  Write(hi(Addr + $50));
//  Write(5);
  Write(lo(Addr + $50));
  result := Read;
end;

function TCOMPort.ReadMemory(Addr: integer): byte;
var
   offset, page : byte;
begin
//  Write(5);
  Write(1);
//  Write(5);
  Write(hi(Addr));
//  Write(5);
  Write(lo(Addr));
  result := Read;
end;


procedure TCOMPort.disconnect;
begin
//  Write(5);
  Write(3);  //Завершение связи
  connected := false;
  ClosePort;
  if assigned(FOnDisconnect) then FOnDisconnect(self);
end;

{Обработчик TimerOut для COM порта}
procedure TCOMPort.TimeIsUp(Sender: TObject);
begin
   TimeOut := True;
   Connected := False;
   ClosePort;
   MessageBox(0, 'Нет связи с блоком.', 'WARNING', mb_IconInformation + mb_OK + mb_TaskModal);
   if assigned(FOnDisconnect) then FOnDisconnect(self);
end;




end.
