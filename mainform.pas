unit MainForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ExtCtrls, StdCtrls, Buttons, Grids, ComCtrls, Math,
  ToolWin, ImgList, AppEvnts, ActnList, IniFiles, xmldom, XMLIntf,
  msxmldom, XMLDoc, dumpEEPROM, UnitECU, UnitDialog, ScktComp;


type
  TFormMain = class(TForm)
    btnDisconnect: TBitBtn;
    SB: TStatusBar;
    MainMenu1: TMainMenu;
    miFauls: TMenuItem;
    faultClear: TMenuItem;
    miSerial: TMenuItem;
    btnConnect: TBitBtn;
    sPort: TMenuItem;
    N5: TMenuItem;
    sExit: TMenuItem;
    faultPass: TMenuItem;
    N1: TMenuItem;
    StGrid1: TStringGrid;
    GroupBox1: TGroupBox;
    GroupBox3: TGroupBox;
    btnClearError: TButton;
    MainTimer: TTimer;
    GroupBox5: TGroupBox;
    rbActivError: TRadioButton;
    rbPassivError: TRadioButton;
    btnVar: TButton;
    faultAktiv: TMenuItem;
    btnRoadTestNew: TBitBtn;
    BitBtn2: TBitBtn;
    btnReport: TBitBtn;
    Panel1: TPanel;
    btnReset: TBitBtn;
    SelectFirmware: TOpenDialog;

    procedure ExitBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnClearErrorClick(Sender: TObject);
    procedure miExitClick(Sender: TObject);
    procedure bbPortClick(Sender: TObject);
    procedure btnConnectClick(Sender: TObject);
    procedure sExitClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure btnDisconnectClick(Sender: TObject);
    procedure MainTimerTimer(Sender: TObject);
    procedure btnResetClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVarClick(Sender: TObject);
    procedure faultAktivClick(Sender: TObject);
    procedure faultPassClick(Sender: TObject);
    procedure btnRoadTestNewClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure btnReportClick(Sender: TObject);
    procedure btnProgrClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure LoadIniFile(Sender: TObject);
    procedure UpdateControl(Sender: TObject);
  public
    { Public declarations }
   procedure ABSinfo;
   procedure FilterError;
   procedure DisplayHint(Sender: TObject);
  end;


type
   elements = array[1..9] of boolean;
   //ErrorArray = array[1..104] of string;
   ErrorArray = array[1..255] of string;


var
  FormMain : TFormMain;
  clFault  : integer;
  DiagIni  : TIniFile;
  AllErr   : ErrorArray;
  ErrCount : Byte;
  Element  : elements;
  exitConnect, bReset : boolean;
  pressKeyCtrl, pressKeyF11, pressKeyF12 : boolean;
  mainFormCaption : String;
  abc: integer;
  kMsg: TMsg;
  sd: TSaveThread;


implementation

uses Port, RoadTestNew, RoadTestOffLine, DiagUnit, UnitParam, Report;

{$R *.DFM}
{$R diag_ini.res}

procedure TFormMain.FormCreate(Sender: TObject);
var
  tcpSock: TClientSocket;
begin
   tcpSock.Host := 'LocalHost';
   
   FormMain.DoubleBuffered := True;
   Application.OnHint   := DisplayHint;
   Application.ShowHint := False;
   StGrid1.ColWidths[0] := StGrid1.Width-2;
   exitConnect  := False;
   LoadIniFile(self);
   cPort := TComPort.Create(cPort);
   cPort.OnDisconnect := UpdateControl;
   KeyPreview := True;
   mainFormCaption := FormMain.Caption;
   ECU := TECU.Create(Self);
end;

procedure TFormMain.DisplayHint(Sender: TObject);
begin
   //SB.SimpleText := GetLongHint(Application.Hint);
end;

procedure TFormMain.LoadIniFile(Sender: TObject);
var
    IniPath: string;
    sr: TSearchRec;
    Res : TResourceStream;
begin
   IniPath := Application.ExeName;
   IniPath := ExtractFilePath(IniPath)+'DiagECAS.ini';
   if (FindFirst( IniPath, faAnyFile, sr) <> 0) then
     begin
        Res := TResourceStream.Create(hInstance, 'diag_ini', RT_RCDATA);
        Res.SavetoFile('DiagECAS.ini');
        Res.Free;
     end;
   DiagIni := TIniFile.Create( IniPath );
end;


procedure TFormMain.ABSinfo;
var
   tmp1, tmp2, tmp3, s : string;
begin
    if length(inttostr(ECU.Eeprom1[$FA])) = 1 then tmp1 := '0'+inttostr(ECU.Eeprom1[$FA])
        else tmp1 := inttostr(ECU.Eeprom1[$FA]);
    if length(inttostr(ECU.Eeprom1[$FB])) = 1 then tmp2 := '0'+inttostr(ECU.Eeprom1[$FB])
        else tmp2 := inttostr(ECU.Eeprom1[$FB]);
    if length(inttostr(ECU.Eeprom1[$FC])) = 1 then tmp3 := '0'+inttostr(ECU.Eeprom1[$FC])
        else tmp3 := inttostr(ECU.Eeprom1[$FC]);
    s := tmp1 + '.' + tmp2 + '.' + '20' + tmp3;
    if ( (ECU.Eeprom1[$FA] = 0) or (ECU.Eeprom1[$FB] = 0) ) then s := '';
    FormMain.StGrid1.cells[0,1] := 'Дата выпуска: ' + s;

    tmp1 := tmp2 + tmp3;
    tmp2 := inttostr(ECU.Eeprom1[$FD]*256 + ECU.Eeprom1[$FE]);
    case length(tmp2) of
      1: s := tmp1 + '000' + tmp2;
      2: s := tmp1 + '00' + tmp2;
      3: s := tmp1 + '0' + tmp2;
      4: s := tmp1 + tmp2;
    end;
    if ( (ECU.Eeprom1[$FA] = 0) or (ECU.Eeprom1[$FB] = 0) ) then s := '';
    FormMain.StGrid1.cells[0,0] := 'Заводской номер: ' + s;

    tmp1 := '';
    if ECU.Eeprom1[$F3] < 5 then tmp1 := ' - ' + 'Версия прошивки не соответствует версии диагностики!';
    s := 'Версия прошивки: ' + inttostr(ECU.Eeprom1[$F3]) + '.0' + tmp1;
    FormMain.StGrid1.cells[0,2] := s;

    s := inttostr(ECU.NumberOfSensorHeight);
    FormMain.StGrid1.cells[0,3] := 'Конфигурация: ' + s + 'S/1K';

    FormMain.StGrid1.cells[0,4] := 'Неисправности:';

end;

//Удалить неисправности
procedure TFormMain.btnClearErrorClick(Sender: TObject);
var
   addr, offset: integer;
   data: byte;
begin
   SB.SimpleText := 'Ждите. Идет обмен данными с блоком...';
   MainTimer.Enabled := False;
   offset := DiagIni.ReadInteger('EEPROM', 'BeginAddr', $800);
   data := 0;
   with cPort do
         for addr := 0 to 15 do
            begin
               ECU.Eeprom1[addr] := WriteEEPROM(addr + offset, data);
               if TimeOut then Exit;
            end;
   MainTimer.Enabled := True;
   FilterError;
   SB.SimpleText := 'Готово';
end;

//Выбор порта
procedure TFormMain.bbPortClick(Sender: TObject);
begin
    FormPort.ShowModal;
end;

procedure TFormMain.UpdateControl;
var
   i : integer;
begin
   if not cPort.Connected then
      begin
         StGrid1.RowCount := 1;
         FormMain.StGrid1.cells[0,0] := '';
         btnConnect.Enabled := True;
         sPort.Enabled := True;
         btnDisconnect.Enabled := False;
         btnClearError.Enabled := False;
         btnRoadTestNew.Enabled := False;
         btnReset.Enabled := False;
         btnVar.Enabled := False;
         faultClear.Enabled := False;
      end
      else
         begin
            btnConnect.Enabled := False;
            sPort.Enabled := False;
            btnDisconnect.Enabled := True;
            btnClearError.Enabled := True;
            btnReset.Enabled := True;
            btnRoadTestNew.Enabled := True;
            btnVar.Enabled := True;
            faultClear.Enabled := True;
         end;
end;

procedure Run;
Var
   addr: integer;
   version : string;
begin
   with cPort do begin
      LinkWithABS;
      if not Connected then Exit;
      FormMain.SB.Refresh;
      fillmemory(pointer(@ECU.Eeprom1), sizeof(ECU.Eeprom1), 0);
      for addr := 0 to 255 do
          begin
             FormMain.SB.SimpleText := 'Читаем байт: ' + IntToStr(addr);
             ECU.Eeprom1[addr] := ReadEEPROM(addr);
             if TimeOut then Exit;
          end;
      for addr := 0 to 15 do
          begin
             FormMain.SB.SimpleText := 'Читаем байт: ' + IntToStr(addr);
             activError[addr] := ReadRAM(addr);
             if TimeOut then Exit;
          end;
      version := '';
      for addr := 0 to 14 do
          begin
             FormMain.SB.SimpleText := 'Читаем байт: ' + IntToStr(addr);
             ECU.BlockVersion[addr] := ReadEEPROM(addr);
             //version := version + (Char)ReadVersion(addr);
             if TimeOut then Exit;
          end;
   end;
   FormMain.MainTimer.Enabled := True;
   FormMain.SB.SimpleText := 'Рабочий режим. Связь с блоком установлена.';
end;

procedure TFormMain.btnConnectClick(Sender: TObject);
var
   tmp : byte;
   n : integer;
begin
   cPort.OpenPort(DiagIni.ReadInteger('Serial', 'com', 1));
   if cPort.Lock then Exit;
   //********************************************************
   //без этого куска связывается только со второго раза
   //почему не понял
   //cPort.Write(5);
   //cPort.Write(3);  //Завершение связи
   //sleep(50);
   //cPort.ClosePort;
   //sleep(50);
   //cPort.OpenPort(DiagIni.ReadInteger('Serial', 'com', 1));
   //********************************************************
   if cPort.Lock then Exit;
   Screen.Cursor := crHourglass; //песочные часы
   cPort.TimeOut := False;
   SB.SimpleText := 'Ждите. Идет обмен данными с блоком...';
   Run;

   if not cPort.Connected then
      begin
      FormMain.StGrid1.RowCount := 2;
      FormMain.StGrid1.cells[0,0] := IntToStr(cPort.varRead);
      if cPort.TimeOut then FormMain.StGrid1.cells[0,1] := 'TimeOut';
      FormMain.StGrid1.Repaint;
      end;

   Screen.Cursor := crDefault;  //стандартный курсор
   SB.SimpleText := '';
   if not cPort.Connected then Exit;
   UpdateControl(self);
   FilterError;
   Absinfo;
   rbActivError.Checked := True;
end;

//Режим дорожных испытаний
procedure TFormMain.N2Click(Sender: TObject);
begin
   //ждем пока отработает обработчик MainTimer
   repeat
      Application.ProcessMessages;
   until (MainTimer.Enabled = true) or (not cPort.connected);
   MainTimer.Enabled := False;
   with cPort do
       begin
          //Write(5);
          Write($FA);  // Код инициализации дорожных испытаний
       end;
   FormRoadTest.Showmodal;
   if cPort.Connected then MainTimer.Enabled := True;
end;

procedure TFormMain.ExitBtnClick(Sender: TObject);//Выход из программы
begin
   if cPort.Connected then cPort.Disconnect;
   Application.Terminate;
end;

procedure TFormMain.sExitClick(Sender: TObject);
begin
   if cPort.Connected then cPort.Disconnect;
   Application.Terminate;
end;

procedure TFormMain.miExitClick(Sender: TObject);
begin
   if cPort.Connected then cPort.Disconnect;
   Application.Terminate;
end;

//Разорвать связь
procedure TFormMain.btnDisconnectClick(Sender: TObject);
begin
   exitConnect := True;
end;

procedure TFormMain.MainTimerTimer(Sender: TObject);
var
   addr, data, page : byte;
   dataL, dataH : byte;
   dataW: integer;
   x : string;
begin
   MainTimer.Enabled := False;
   if not cPort.Connected then Exit;
   if exitConnect then
      begin
         exitConnect := False;
         cPort.disconnect;
         Exit;
      end;
   if bReset then
      begin
         bReset := False;
         cPort.Reset;  //команда перезагрузки процессора
         cPort.disconnect;
         Exit;
      end;
   with cPort do begin
      if rbPassivError.Checked then
         for addr := 0 to 18 do
            begin
               ECU.Eeprom1[addr] := ReadEEPROM( addr ); //Пассивные неисправности
               if TimeOut then Exit;
            end;
      if rbActivError.Checked then
         for addr := 0 to 15 do
            begin
               activError[addr] := ReadRAM( addr );
               if TimeOut then Exit;
            end;
      {
      Edit1.Text := inttostr(ReadMemory($FE10));
      if TimeOut then Exit;
      Edit2.Text := inttostr(ReadMemory($FE11));
      if TimeOut then Exit;
      Edit3.Text := inttostr(ReadMemory($FE1A));
      if TimeOut then Exit;
      Edit4.Text := inttostr(ReadMemory($FE1B));
      if TimeOut then Exit;
      Edit5.Text := inttostr(ReadMemory($FE1C));
      if TimeOut then Exit;
      Edit6.Text := inttostr(ReadMemory($FE1D));
      if TimeOut then Exit;
      Edit7.Text := inttostr(ReadMemory($FE1F));
      if TimeOut then Exit;

      Edit1.Refresh;
      Edit2.Refresh;
      Edit3.Refresh;
      Edit4.Refresh;
      Edit5.Refresh;
      Edit6.Refresh;
      Edit7.Refresh;
      }

   end; //with cPort
   FilterError;
   MainTimer.Enabled := True;
end;


procedure TFormMain.btnResetClick(Sender: TObject);
begin
   bReset := True;
end;


procedure TFormMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   cPort.TimeOut := True;
end;


procedure TFormMain.btnVarClick(Sender: TObject);
begin
   //ждем пока отработает обработчик MainTimer
   repeat
      Application.ProcessMessages;
   until (MainTimer.Enabled = true) or (not cPort.connected);
   MainTimer.Enabled := False;
   FormConfigur.Showmodal;
   if cPort.Connected then MainTimer.Enabled := True;
end;

//************************************************************
//Переключение отображения активных и пассивных неисправностей
procedure TFormMain.faultAktivClick(Sender: TObject);
begin
   if faultAktiv.Checked then exit
     else
        begin
           faultAktiv.Checked := true;
           faultPass.Checked := false;
           rbActivError.Checked := true;
        end;
end;

procedure TFormMain.faultPassClick(Sender: TObject);
begin
   if faultPass.Checked then exit
     else
        begin
           faultPass.Checked := true;
           faultAktiv.Checked := false;
           rbPassivError.Checked := true;
        end;
end;
//************************************************************

procedure TFormMain.btnRoadTestNewClick(Sender: TObject);
begin
   //ждем пока отработает обработчик MainTimer
   repeat
      Application.ProcessMessages;
   until (MainTimer.Enabled = true) or (not cPort.connected);
   MainTimer.Enabled := False;
   cPort.RoadTst;   //режим дорожных испытаний
   FormRoadTest.Showmodal;
   if cPort.Connected then MainTimer.Enabled := True;
end;


procedure TFormMain.BitBtn2Click(Sender: TObject);
begin
   FormRoadTestOffLine.Showmodal;
end;


procedure TFormMain.FilterError;
Var
   i, l : integer;
   tmp : byte;
begin
   ErrCount := 0;
   tmp := 0;
   for i := 0 to 15 do //Номер анализируемого байта неисправности
      begin
         for l := 0 to 7 do //Номер бита в анализируемом байте неисправности
            begin
               if rbPassivError.Checked then tmp := ECU.Eeprom1[i] and trunc(power(2, l));
               if rbActivError.Checked then Tmp := activError[i] and trunc(power(2, l));
               if (tmp <> 0) then
                  begin
                    inc(ErrCount);
                    AllErr[ErrCount] :=
                       DiagIni.ReadString('Error'+inttostr(i), inttostr(l), 'Неисправность не описана');
                   end;
            end;
      end;

    StGrid1.RowCount := ErrCount + 5;
    for i := 1 to ErrCount do
        begin
            StGrid1.cells[0,i + 4] := AllErr[i];
        end;
    if  ErrCount = 0 then begin
          StGrid1.RowCount := 6;
          StGrid1.cells[0,5] := 'Неисправностей не обнаружено.';
        end;

end;


procedure TFormMain.btnReportClick(Sender: TObject);
begin
   FormReport.ShowModal;
end;

//************************************************************
//  Перепрограммирование блока
//************************************************************
procedure WriteRAM(addr : integer; data : byte);
var
   offset, page, tmp : byte;
begin
   with cPort do begin
      page := hi(addr);
      offset := lo(addr);
//      Write(5);
      Write(5);  //команда записи
//      Write(5);
      Write(page);
//      Write(5);
      Write(offset);
//      Write(5);
      Write(data);
      tmp := Read;
   end; //end with cPort
end;

//Программирование блока
procedure TFormMain.btnProgrClick(Sender: TObject);
const
    signatura : array[0..4] of byte = (25, 26, 27, 28, 29);
var
   data, offset, page, count, crc, cntVector : byte;
   i, ii, addr, cnt_repeat, n : integer;
   f : file of byte;
   f_txt : textfile;
   ch_1, ch_2 : char;
   s : string;
   aData : array[0..1023] of byte;
   verifyData : array[0..1023] of byte;
   aProg : array[0..63] of byte;
   OldCaption : string;
   d1, d2, d3, d4 : integer;
begin
   MainTimer.Enabled := False;
   Screen.Cursor := crHourglass; //песочные часы
   cPort.Connected := false;
   UpdateControl(self);//делаем все кнопки неактивными
   cPort.Connected := true;
   btnConnect.Enabled := false;
   //********************************************************
   //Читаем регистр CONFIG-2 для определения типа процессора
   //********************************************************
//   cPort.Write(5);
   cPort.Write(1);  //команда чтение памяти CMD_READ_EEPROM
//   cPort.Write(5);
   cPort.Write(hi($FE09));
//   cPort.Write(5);
   cPort.Write(lo($FE09));
   data := cPort.Read;
   //********************************************************
   {if data <> 8 then
      begin
         SB.SimpleText := 'Процессор 908AZ60 - программирование не возможно!!!';
         MainTimer.Enabled := True;
         Screen.Cursor := crDefault; //стандартный курсор
         UpdateControl(self);
         Exit;
      end;}

   SB.SimpleText := 'Инициализация связи: ';
   StGrid1.RowCount := 3;
   FormMain.StGrid1.cells[0,0] := 'На плате установлен процессор 908AZ32A.';
   //if eprom[$0F0] = 12 then FormMain.StGrid1.cells[0,1] := 'Подключен 12-вольтовый блок.';
   //if eprom[$0F0] = 24 then FormMain.StGrid1.cells[0,1] := 'Подключен 24-вольтовый блок.';
   //s := inttostr(eprom[$0F3]);
   //FormMain.StGrid1.cells[0,2] := 'Текущая версия ПО: ' + s + '.';
   //FormMain.StGrid1.Refresh;

   addr := $0220;

   AssignFile(f, 'mon_for_ecas.bin');
   Reset(f);
   AssignFile(f_txt, 'ECAS.abs.s19');
   Reset(f_txt);

   i  := 0;
   ii := 0;
   repeat
      seek(f,ii);
      read(f, data);
      aData[ii] := data;
      inc(ii);
   until eof(f);
   CloseFile(f);

   //cPort.Write($22);  // перевод блока в режим программирования

   for i := 0 to (ii - 1) do
      begin
         WriteRAM(addr, aData[i]);
         inc(addr);
         SB.SimpleText :=
            'Инициализация связи: '
             + inttostr( round( 100*(1 - (ii-i)/ii))  ) + '%; addr:' + inttostr(addr);
      end;

   addr := $0220;
   for i := 0 to (ii - 1) do
      begin
          verifyData[i] := cPort.ReadMemory(addr);
         if(aData[i] = verifyData[i]) then
         begin
         inc(addr);
         SB.SimpleText :=
            'Проверка данных: '
             + inttostr( round( 100*(1 - (ii-i)/ii))  ) + '%';
         end
         else
         begin
         SB.SimpleText :=
            'Ошибка по адресу: '
             + inttostr( addr  ) + ' - Дата ' + inttostr( aData[i]  ) + ' != ' + inttostr( verifyData[i]  );
             Exit;

         end;

      end;

{
   if SelectFirmware.Execute then
        AssignFile(f_txt, SelectFirmware.FileName)
   else
}
 

   OldCaption := Caption;
   Caption := 'Программируем: файл ECAS.abs.s19 - создан ' +
              DateTimeToStr(FileDateToDateTime(FileAge('ECAS.abs.s19')));
   StGrid1.RowCount := 5;
   FormMain.StGrid1.cells[0,3] := 'Программируем: файл ECAS.abs.s19';
   FormMain.StGrid1.cells[0,4] := 'Файл создан: ' +
              DateTimeToStr(FileDateToDateTime(FileAge('ECAS.abs.s19')));

   //   cPort.Write(5);
   cPort.Write($AA);  //команда запуска записанной программы

   repeat
      Application.ProcessMessages;
   until (cPort.Read = $55) or (cPort.TimeOut);
   if cPort.TimeOut then
      begin
         SB.SimpleText := 'Ошибка. Нет синхробайта.';
         Screen.Cursor := crDefault; //стандартный курсор
         Exit;
      end
      else
         SB.SimpleText := 'Принят синхробайт!!!';

   cntVector := 0;
   repeat
       cnt_repeat := 0;
       readln(f_txt, s);
       if copy(s, 1, 2) = 'S9' then break;
       if copy(s, 1, 2) = 'S0' then continue;
       count := StrToInt('$' + copy(s, 3, 2));
       count := count - 3; //количество байт для программирования
       addr  := StrToInt('$' + copy(s, 5, 4)); //адрес начала записи
       page := addr div 256;
       offset := addr mod 256;
       s := copy(s, 9, count*2); //выделяем из строки данные
       {if addr >= $FFCC then
           begin
              aProg[addr mod $FFCC] := StrToInt('$' + copy(s, 1, 2));
              aProg[(addr+1) mod $FFCC] := StrToInt('$' + copy(s, 3, 2));
              cntVector := cntVector + count;
              if cntVector < 52 then continue;
              count := cntVector;
              addr := $FFCC;
              page := addr div 256;
              offset := addr mod 256;
           end;}
       if cntVector = 0 then
          begin
             i := 1;
             repeat
                aProg[i-1] := StrToInt('$' + copy(s, 2*i-1, 2));
                inc(i);
             until i > count;
          end;
       crc := 0;
       for i := 0 to count-1 do crc := lo(crc + aProg[i]);
       repeat
          //Закачиваем программу в блок
//          cPort.Write(5);
          cPort.Write(1); //команда
//          cPort.Write(5);
          cPort.Write(count+1); //данные + CRC
//          cPort.Write(5);
          cPort.Write(page);
//          cPort.Write(5);
          cPort.Write(offset);
          for i := 0 to (count-1) do begin
//                cPort.Write(5);
                cPort.Write(aProg[i]);
             end;
          if cPort.TimeOut then break;
//          cPort.Write(5);
          cPort.Write(crc); //контрольная сумма
          repeat
             Application.ProcessMessages;
             data := cPort.Read;
          until (data = $77) or (data = $66) or (cPort.TimeOut);
          if cPort.TimeOut then break;
          inc(cnt_repeat);
          if data = $66 then SB.SimpleText := 'Повтор № ' + inttostr(cnt_repeat);
       until data = $77;
       if cPort.TimeOut then break;
       SB.SimpleText := 'Передаваемые данные: ' + s;
       SB.Refresh;
   until eof(f_txt);
   CloseFile(f_txt);

   if not cPort.TimeOut then
      begin
//         cPort.Write(5);
         cPort.Write(2); //команда "Перезагрузить"
         SB.SimpleText := 'Перезагрузка блока!';
      end;

   Caption := OldCaption;

   Screen.Cursor := crDefault; //стандартный курсор
   cPort.Connected := false;
   UpdateControl(self);

   btnReset.OnClick := btnResetClick;
   btnReset.Caption := 'Перезагрузка';
   FormMain.Caption := mainFormCaption;

end;


procedure TFormMain.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
    if Key = VK_CONTROL then pressKeyCtrl := True;
    if Key = VK_F12 then pressKeyF12 := True;
    if Key = VK_F11 then pressKeyF11 := True;
end;


procedure TFormMain.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
   if (pressKeyCtrl and pressKeyF12) then begin
       if (@btnReset.OnClick = @TFormMain.btnResetClick) then
          begin
             btnReset.OnClick := btnProgrClick;
             btnReset.Caption := 'Програм.';
             FormMain.Caption := 'ПРОГРАММИРОВАНИЕ';
          end
          else
              begin
                 btnReset.OnClick := btnResetClick;
                 btnReset.Caption := 'Перезагрузка';
                 FormMain.Caption := mainFormCaption;
              end;
           pressKeyCtrl := False;
           pressKeyF12  := False;
        end;
   if (pressKeyCtrl and pressKeyF11) then begin
       pressKeyCtrl := False;
       pressKeyF11  := False;
       FormEEPROM.ShowModal;
     end;

end;









end.
