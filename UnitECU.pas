unit UnitECU;

interface

uses
   Windows, Messages, Classes, Dialogs, SysUtils, ComCtrls;

type
  TECU = class(TComponent)
    private
      function NumSensH: byte;
      function NumSensP: byte;
    public
      Eeprom1 : array[0..255] of Byte;
      Eeprom2 : array[0..255] of Byte;
      BlockVersion : array[0..15] of Byte;
      property NumberOfSensorHeight  : Byte read NumSensH;
      property NumberOfSensorPressure: Byte read NumSensP;
end;

var
  ECU: TECU;

implementation

function TECU.NumSensH: byte;
begin
  Result := ((ECU.Eeprom1[$60] and $10) shr 4) +  //количество датчиков 4-й и 5-й
            ((ECU.Eeprom1[$60] and $20) shr 5);  //биты (начиная с 0) байта конфигурации);
end;

function TECU.NumSensP: byte;
begin
  Result := ((ECU.Eeprom1[$60] and $04) shr 2) +  //количество датчиков 2-й и 3-й
            ((ECU.Eeprom1[$60] and $08) shr 3);  //биты (начиная с 0) байта конфигурации);
end;

end.
 