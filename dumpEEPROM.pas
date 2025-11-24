unit dumpEEPROM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Buttons, ExtCtrls, ComCtrls, UnitECU;

type
  TFormEEPROM = class(TForm)
    CloseDump: TButton;
    bbSaveEprom: TBitBtn;
    pcMCUSelect: TPageControl;
    tsMCU1: TTabSheet;
    sg1: TStringGrid;
    Bevel1: TBevel;
    SB_dump: TStatusBar;
    BitBtn1: TBitBtn;
    procedure CloseDumpClick(Sender: TObject);
    procedure FillDump(Sender: TObject);
    procedure bbSaveEpromClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure RefreshEEPROM(Sender: TObject);
  private
    { Private declarations }
     procedure CreatePB;
  public
    { Public declarations }
  end;

var
  FormEEPROM: TFormEEPROM;



implementation
uses DiagUnit, MainForm;

var
   PB_dump : TProgressBar;
   changeArray : array[0..255] of byte;

{$R *.DFM}

procedure TFormEEPROM.FormCreate(Sender: TObject);
begin
   KeyPreview := True;
end;

procedure TFormEEPROM.FormShow(Sender: TObject);
Var
    hexstr: string;
    i : integer;
begin
   hexstr := '0123456789ABCDEF';
   sg1.cells[0, 0] := '';
   for i := 1 to 16 do
      begin
         sg1.cells[0, i] := ' 0'+hexstr[i];
         sg1.cells[i, 0] := ' 0'+hexstr[i];
      end;
   FillDump(nil);
end;


procedure TFormEEPROM.CloseDumpClick(Sender: TObject);
begin
   Close;
end;

procedure TFormEEPROM.bbSaveEpromClick(Sender: TObject);
Var
   i, j, addr, offset, countChange : integer;
   s : string;
begin
   try
      for i := 0 to 15 do
         for j := 0 to 15 do
            begin
               changeArray [16*i+j] := strtoint(formEEPROM.sg1.cells[j+1, i+1]);
            end;
      except on EConvertError do
          begin
              s := 'Введено неверное значение по адресу: ' + IntToHex(16*i+j, 2);
              Application.MessageBox( PChar(s), 'Ошибка',
                                      MB_OK+MB_ICONEXCLAMATION+MB_APPLMODAL);
              Exit;
          end;
   end;
   //Контрольная сумма EEPROM
   j := 0;
   addr := DiagIni.ReadInteger('CRC', 'BeginAddr', 0);
   for i := addr to addr + changeArray[addr] - 1 do j := j + changeArray[i];
   changeArray [DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0)] := Hi(j);
   changeArray [DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0) + 1] := Lo(j);
   //ждем пока отработает обработчик MainTimer
   repeat
      Application.ProcessMessages;
   until (FormMain.MainTimer.Enabled = true) or (not cPort.connected);
   FormMain.MainTimer.Enabled := False;
   if not cPort.connected then exit;
   SB_dump.SimpleText := 'Ждите. Идет сохранение данных...';
   CreatePB; //Создать прогресc бар
   SB_dump.Refresh;
   countChange := 0;
   for addr := 0 to 255 do
        if changeArray[addr] <> ECU.Eeprom1[addr] then inc(countChange);
   i := 0;
   offset := DiagIni.ReadInteger('EEPROM', 'BeginAddr', $800);
   with cPort do
      for addr := 0 to 255 do
         begin
            if changeArray[addr] = ECU.Eeprom1[addr] then continue;
            ECU.Eeprom1[addr] := WriteEEPROM(addr + offset, changeArray[addr]);
            PB_dump.Position := Trunc((PB_dump.Width/countChange)*i);
            inc(i);
            if TimeOut then break;
         end;
   PB_dump.Destroy; //Удалить  прогресc бар
   SB_dump.SimpleText := 'Данные сохранены.';
   ZeroMemory(pointer(@changeArray), sizeof(changeArray));
   formEEPROM.FillDump(nil);
   if cPort.connected then FormMain.MainTimer.Enabled := True;
end;

procedure TFormEEPROM.RefreshEEPROM(Sender: TObject);
var
   addr : integer;
begin
//ждем пока отработает обработчик MainTimer
   repeat
      Application.ProcessMessages;
   until (FormMain.MainTimer.Enabled = true) or (not cPort.connected);
   FormMain.MainTimer.Enabled := False;
   if not cPort.connected then exit;
   SB_dump.SimpleText := 'Ждите. Идет чтение данных...';
   CreatePB; //Создать прогресc бар
   SB_dump.Refresh;
   with cPort do
      for addr := 0 to 255 do
         begin
            ECU.Eeprom1[addr] := ReadEEPROM( addr );
            PB_dump.Position := Trunc((PB_dump.Width/256)*addr);
            if TimeOut then break;
         end;
   PB_dump.Destroy; //Удалить  прогресc бар
   SB_dump.SimpleText := 'Данные прочитаны.';
   ZeroMemory(pointer(@changeArray), sizeof(changeArray));
   formEEPROM.FillDump(nil);
   if cPort.connected then FormMain.MainTimer.Enabled := True;
end;

procedure TFormEEPROM.FillDump(Sender: TObject);
Var
    i, j, addr : integer;
begin
   for i := 0 to 15 do
      for j := 0 to 15 do
         begin
            addr := 16*i+j;
            sg1.cells[j+1, i+1] := inttostr(ECU.Eeprom1[addr]);
         end;
   sg1.Update;      
end;

procedure TFormEEPROM.CreatePB;
begin
   PB_dump := TProgressBar.Create(formEEPROM);
   PB_dump.Parent := SB_dump;
   PB_dump.Left := Trunc(SB_dump.Width/3);
   PB_dump.Top := 2;
   PB_dump.Height := SB_dump.Height-2;
   PB_dump.Width := Trunc(SB_dump.Width*2/3)-1;
   PB_dump.Min := 0;
   PB_dump.Max := PB_dump.Width;
   PB_dump.Step := 1;
end;

procedure TFormEEPROM.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      VK_F2  : bbSaveEpromClick(Self);
      VK_F3  : RefreshEEPROM(Self);
      VK_F10 : Close;
   end;
   sleep(50);
end;















end.
