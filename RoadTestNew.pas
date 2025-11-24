unit RoadTestNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Math,
  Dialogs, StdCtrls, Buttons, TeEngine, Series, ExtCtrls, TeeProcs, Chart, ConvUtils, UnitECU;

type
  TFormRoadTest = class(TForm)
    Chart1: TChart;
    Series1: TFastLineSeries;
    Series2: TFastLineSeries;
    Series3: TFastLineSeries;
    Series4: TFastLineSeries;
    Series5: TFastLineSeries;
    Series6: TFastLineSeries;
    Series8: TFastLineSeries;
    btnSave: TBitBtn;
    btnQuit: TBitBtn;
    btnStop: TBitBtn;
    btnStart: TBitBtn;
    Timer1: TTimer;
    GroupBox1: TGroupBox;
    LabelTime: TLabel;
    Label4: TLabel;
    chb4: TCheckBox;
    chb5: TCheckBox;
    Label5: TLabel;
    chb6: TCheckBox;
    Label6: TLabel;
    chb1: TCheckBox;
    Label1: TLabel;
    btnLoad: TBitBtn;
    SaveDialog1: TSaveDialog;
    Label2: TLabel;
    chb2: TCheckBox;
    chb3: TCheckBox;
    Label3: TLabel;
    OpenDialog1: TOpenDialog;
    Series9: TFastLineSeries;
    Label7: TLabel;
    chb7: TCheckBox;
    Series7: TFastLineSeries;
    chb8: TCheckBox;
    Label8: TLabel;
    procedure btnStopClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Chart1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure btnStartClick(Sender: TObject);
    procedure btnQuitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Timer1Timer(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure chb1Click(Sender: TObject);
    procedure btnLoadClick(Sender: TObject);
  private
    { Private declarations }
    procedure InitOsc(Sender: TObject);
    procedure Osciloscope(Sender: TObject);
  public
    { Public declarations }
  end;

  TRoad1Thread = class(TThread)
  private
  protected
      procedure Execute; override;
  end;



const
   CaptionBase : string = 'Телеметрия';

var
  FormRoadTest: TFormRoadTest;
  Road1Thread : TRoad1Thread;
  bStartOsc, bStopOsc, bOscReady, bDataReady, bExitClick : boolean;
  speed, cnt1, cnt2 : integer;


implementation

uses DiagUnit;

{$R *.dfm}

procedure TFormRoadTest.FormActivate(Sender: TObject);
begin
   Road1Thread := TRoad1Thread.Create(True);
   FormRoadTest.DoubleBuffered  := True;
   Chart1.DoubleBuffered := True;
   Timer1.Enabled := True;
end;

procedure TFormRoadTest.Timer1Timer(Sender: TObject);
begin
   Timer1.Enabled := False;
   Road1Thread.Resume;
   btnStartClick(nil);
end;

procedure TFormRoadTest.InitOsc(Sender: TObject);
begin
   bExitClick := False;
   bOscReady := False;
   bDataReady := False;
   bStopOsc := False;
   bStartOsc := True;
   Chart1.UndoZoom;
   Series1.Clear;
   Series1.LinePen.Visible := false;
   Series2.Clear;
   Series3.Clear;
   Series4.Clear;
   Series5.Clear;
   Series6.Clear;
   Series7.Clear;
   Series8.Clear;
   Series9.Clear;
   fillmemory(pointer(@ArrayOfSpeed), sizeof(ArrayOfSpeed), 0);
   fillmemory(pointer(@ArrayForWrite), sizeof(ArrayForWrite), 0);
   Label1.Caption :='Заданный уровень: 0';
   Label2.Caption :='Датчик 1: 0';
   Label3.Caption :='Датчик 2: 0';
   Label4.Caption := 'ДД 1, kPa*3: 0';
   Label5.Caption := 'ДД 2, kPa*3: 0';
   Label6.Caption :='Скорость (км/ч): 0';
   Label7.Caption :='ПДУ: нет команды';
   Label8.Caption :='БЭК: EV = Off, AV = Off';
   LabelTime.Caption := 'Time - 0';
end;

//Start
procedure TFormRoadTest.btnStartClick(Sender: TObject);
begin
   btnStop.Enabled  := True;
   btnStart.Enabled := False;
   btnSave.Enabled  := False;
   btnLoad.Enabled  := False;
   InitOsc(nil);
   Caption := CaptionBase;
   Osciloscope(self);
end;

//Stop
procedure TFormRoadTest.btnStopClick(Sender: TObject);
begin
   bStopOsc  := True;
   bOscReady := False;
   btnStop.Enabled  := False;
   btnStart.Enabled := True;
   btnSave.Enabled  := True;
   btnLoad.Enabled  := True;
end;

//Выход и закрыть форму
procedure TFormRoadTest.btnQuitClick(Sender: TObject);
begin
   bExitClick := True;
   Close;
end;

//Закрыть форму
procedure TFormRoadTest.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   bExitClick := True;
   WaitForSingleObject(Road1Thread.Handle, 2000);
   Road1Thread := nil;
   Chart1.UndoZoom;
   Series1.Clear;
   Series2.Clear;
   Series3.Clear;
   Series4.Clear;
   Series5.Clear;
   Series6.Clear;
   Series7.Clear;
   Series8.Clear;
   Series9.Clear;
   bExitClick := False;
end;

//****************************************************************
//Поток связи Road1
//****************************************************************
procedure TRoad1Thread.Execute;
begin
   FreeOnTerminate := True;
   cnt1 := 0;
   cnt2 := 0;
   repeat
      cPort.SinxroR;//синхро
      cPort.ReadSpeed;
      cnt1 := cnt1 +1;
      if bOscReady then begin
          CopyMemory(pointer(@ArrayForWrite), pointer(@ArrayOfSpeed), sizeof(ArrayOfSpeed));
          fillmemory(pointer(@ArrayOfSpeed), sizeof(ArrayOfSpeed), 0);
          bDataReady := True;
          bOscReady  := False;
          cnt2 := cnt2 + 1;
      end;
      if bStopOsc then fillmemory(pointer(@ArrayOfSpeed), sizeof(ArrayOfSpeed), 0);
   until (not cPort.Connected) or bExitClick;
   cPort.RoadTstE; // Код завершения дорожных испытаний
   sleep(50);
   if cPort.Connected then cPort.ReadSpeed; //Очистить буфер
end;

//******************************************************************************
//******************************************************************************
//******************************************************************************


//******************************************************************************
//******************************************************************************
// Осциллограф
//******************************************************************************
//******************************************************************************

procedure TFormRoadTest.Osciloscope(Sender: TObject);
var
   Time : real;
   cPointer, endPointer, nPointer, n, nn, crc, cnt_err, sum : integer;
   i : real;
   data : array[0..8] of byte;
   olddata: array[0..8] of byte;
   RCUcommand: set of byte;
begin
   fillmemory(pointer(@olddata), sizeof(olddata), 0);
   RCUcommand := [3, 4, $10, $11, $0D, $0E, $0F, $FF];
   Time := 0;
   Chart1.BottomAxis.Minimum := 0;
   Chart1.BottomAxis.Maximum := 20;
   nPointer := 0;
   cnt_err := 0;
   sleep(1000);
   repeat
      bOscReady := True;
      repeat
         Application.ProcessMessages;
         if ModalResult = mrCancel then //проверка для закрытия модальной формы
            begin                       //кнопкой закрыть форму
                bExitClick := True;
                Close;
            end;
      until bDataReady or (not cPort.Connected) or bStopOsc or bExitClick;
      if bExitClick then Exit;
      bDataReady := False;
      cPointer := 0;
      endPointer := ArrayForWrite[65534]*256 + ArrayForWrite[65535];
      repeat
         case nPointer of
            0: begin //$FF
                  data[0] := ArrayForWrite[cPointer];
                  inc(nPointer);
                  inc(cPointer);
                  if ArrayForWrite[cPointer-1] <> $0FF then nPointer := 0;
                  if cPointer = endPointer then break;
               end;
            1..7: begin
                      data[nPointer] := ArrayForWrite[cPointer];
                      inc(nPointer);
                      inc(cPointer);
                      if cPointer = endPointer then break;
                   end;
            8: begin
                  data[8] := ArrayForWrite[cPointer];

                  if Series1.YValues.Count = 0 then Series1.AddXY(Time, data[1])
                     else
                        Series1.AddXY(Time, Series1.YValues.Last);
                  Series1.AddXY(Time, data[1]); //DefineLevel
                  //Edit1.Text := inttostr(Trunc(data[1]*256*0.125));//Обороты

                  if Series2.YValues.Count = 0 then Series2.AddXY(Time, data[2])
                     else
                        Series2.AddXY(Time, Series2.YValues.Last);
                  Series2.AddXY(Time, data[2]); //Level 1

                  if Series3.YValues.Count = 0 then Series3.AddXY(Time, data[3])
                     else
                        Series3.AddXY(Time, Series3.YValues.Last);
                  Series3.AddXY(Time, data[3]); //Level 2

                  n := 0;
                  if data[4] > 15 then n := Trunc( (data[4]*0.01961/0.004505 - 44.4) / 3 );
                  if Series4.YValues.Count = 0 then Series4.AddXY(Time, n)
                     else
                        Series4.AddXY(Time, Series4.YValues.Last);
                  Series4.AddXY(Time, n); //SensData[2] - ДД 1

                  n := 0;
                  if data[5] > 15 then n := Trunc( (data[5]*0.01961/0.004505 - 44.4) / 3 );
                  if Series5.YValues.Count = 0 then Series5.AddXY(Time, n)
                     else
                        Series5.AddXY(Time, Series5.YValues.Last);
                  Series5.AddXY(Time, n); //SensData[3] - ДД 2

                  if Series6.YValues.Count = 0 then Series6.AddXY(Time, data[6])
                     else
                        Series6.AddXY(Time, Series6.YValues.Last);
                  Series6.AddXY(Time, data[6]); //CarSpeed

                  if not (data[7] in RCUcommand) then data[7] := 0;
                  if Series7.YValues.Count = 0 then Series7.AddXY(Time, data[7])
                     else
                        Series7.AddXY(Time, Series7.YValues.Last);
                  Series7.AddXY(Time, data[7]); //RCU

                  if Series8.YValues.Count = 0 then Series8.AddXY(Time, data[8]*5)
                     else
                        Series8.AddXY(Time, Series8.YValues.Last);
                  Series8.AddXY(Time, data[8]*5); //OutByte

                  Time := Time + 0.025;

                  if Time > Chart1.BottomAxis.Maximum then
                     begin
                        Chart1.BottomAxis.Maximum := Chart1.BottomAxis.Maximum + 20;
                        Chart1.BottomAxis.Minimum := Chart1.BottomAxis.Minimum + 20;
                     end;
                  nPointer := 0;
                  inc(cPointer);
                  if cPointer = endPointer then break;
               end;
         end; //end case      
      until (cPointer = endPointer) or bStopOsc or bExitClick or (not cPort.Connected);

   until bStopOsc or bExitClick or (not cPort.Connected);

end;


procedure TFormRoadTest.Chart1MouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
var
   X1 : double;
   n, nn, nS : integer;
   s1, s2, s3 : string;
begin
   if X < Series2.CalcXPosValue(0) then Exit;
   Series9.Clear;
   Series9.AddXY(Series9.XScreenToValue(X), 0);
   Series9.AddXY(Series9.XScreenToValue(X), 400);
   X1 := Series2.XScreenToValue(X);
   n := trunc(X1/0.025);
   if X1 < Series2.XValues.MaxValue then
      begin
         Label1.Caption := 'Заданный уровень: '  + Format('%d', [trunc(Series1.YValue[(n*2)+1])]);
         Label2.Caption := 'Датчик 1: '    + Format('%d', [trunc(Series2.YValue[(n*2)+1])]);
         Label3.Caption := 'Датчик 2: '    + Format('%d', [trunc(Series3.YValue[(n*2)+1])]);
         //Label4.Caption := 'ДД 1, kPa*3: ' + Format('%d', [trunc(Series4.YValue[(n*2)+1])]);
         //Label5.Caption := 'ДД 2, kPa*3: ' + Format('%d', [trunc(Series5.YValue[(n*2)+1])]);
         Label6.Caption := 'Скорость (км/ч): ' + Format('%d', [trunc(Series6.YValue[(n*2)+1])]);
         LabelTime.Caption := 'Time - ' + Format('%3.3f', [X1]);

         nn := trunc( Series4.YValue[(n*2)+1] );
         Label4.Caption := 'ДД 1, kPa*3: ' + Format('%d', [nn]);
         nn := trunc( Series5.YValue[(n*2)+1] );
         Label5.Caption := 'ДД 2, kPa*3: ' + Format('%d', [nn]);

         nn := trunc(Series7.YValue[(n*2)+1]);
         case nn of
            0:    s1 := 'нет команды';
            3:    s1 := 'Поднять';
            4:    s1 := 'Опустить';
            $10:  s1 := 'память М1';
            $11:  s1 := 'память М2';
            $0D:  s1 := 'Норм. уровень';
            $0E:  s1 := 'сохранить М1';
            $0F:  s1 := 'сохранить М2';
            $FF:  s1 := 'Стоп';
           else
              s1 := 'нет команды';
         end;
         Label7.Caption :='ПДУ: ' + s1;

         nS := ECU.NumberOfSensorHeight;
         s1 := ''; s2 := ''; s3 := '';
         nn := trunc(Series8.YValue[(n*2)+1]);
         case nn of
            0:  begin s1 := 'Off'; s2 := 'Off'; if nS=2 then s3 := 'Off'; end;
            5:  begin s1 := 'Off'; s2 := 'On';  if nS=2 then s3 := 'Off'; end;
            10: begin s1 := 'Off'; s2 := 'Off'; if nS=2 then s3 := 'On'; end;
            15: begin s1 := 'Off'; s2 := 'On';  if nS=2 then s3 := 'On'; end;
            20: begin s1 := 'On';  s2 := 'Off'; if nS=2 then s3 := 'Off'; end;
            25: begin s1 := 'On';  s2 := 'On';  if nS=2 then s3 := 'Off'; end;
            30: begin s1 := 'On';  s2 := 'Off'; if nS=2 then s3 := 'On'; end;
            35: begin s1 := 'On';  s2 := 'On';  if nS=2 then s3 := 'On'; end;
         end;

         Label8.Caption := 'ЭБК: ' + 'EV = ' + s1 + #13#10 + '       AV1 = ' + s2;
         if nS = 2 then Label8.Caption := Label8.Caption + #13#10 + '       AV2 = ' + s3;

      end;
end;


procedure TFormRoadTest.chb1Click(Sender: TObject);
begin
   if chb1.Checked then Series1.LinePen.Visible := true
                   else Series1.LinePen.Visible := false;
   if chb2.Checked then Series2.LinePen.Visible := true
                   else Series2.LinePen.Visible := false;
   if chb3.Checked then Series3.LinePen.Visible := true
                   else Series3.LinePen.Visible := false;
   if chb4.Checked then Series4.LinePen.Visible := true
                   else Series4.LinePen.Visible := false;
   if chb5.Checked then Series5.LinePen.Visible := true
                   else Series5.LinePen.Visible := false;
   if chb6.Checked then Series6.LinePen.Visible := true
                   else Series6.LinePen.Visible := false;
   if chb7.Checked then Series7.LinePen.Visible := true
                   else Series7.LinePen.Visible := false;
   if chb8.Checked then Series8.LinePen.Visible := true
                   else Series8.LinePen.Visible := false;
end;


procedure TFormRoadTest.btnSaveClick(Sender: TObject);
var
   fDouble  : File of double;
   i, n, nnn : integer;
   b, d, nn : double;
   s : string;
   newVal: Double;
   CurFamily: TConvFamily;
   FromType, ToType: TConvType;
   FamilyList: TConvFamilyArray;
begin
   nn := Trunc(Series1.YValues.Count);
   n :=  Trunc(Series1.YValues.Count);
   SaveDialog1.FileName := Format('RoadTest %s', [FormatDateTime('yyyymmddhhnnss', Now)]);
   if SaveDialog1.Execute then
     begin
         Screen.Cursor := crHourglass; //песочные часы
         AssignFile(fDouble, SaveDialog1.FileName+'.isp');
         Rewrite(fDouble);
         Write(fDouble, nn); //число отсчетов
         for nnn := 0 to Chart1.SeriesCount - 2 do
            for i := 0 to n-1 do
               begin
                  b := Chart1.Series[nnn].XValue[i];
                  Write(fDouble, b);
                  b := Chart1.Series[nnn].YValue[i];
                  Write(fDouble, b);
               end;

         b := $00000000000010;//сигнатура для определения версии файла
                              //будем считать, что последний байт это версия, т.е. 10
         Write(fDouble, b);

         CloseFile(fDouble);
         Screen.Cursor := crDefault; //стандартный курсор
     end;

end;

procedure TFormRoadTest.btnLoadClick(Sender: TObject);
var
   fByte : File of byte;
   fInt  : File of integer;
   fDouble  : File of double;
   fText : TextFile;
   bx, by : double;
   i, j, n, nnn : integer;
   nn : double;
   s : string;
   hexstr: string;
   Time : real;
begin
   if OpenDialog1.Execute then
     begin
        InitOsc(nil);
        AssignFile(fDouble, OpenDialog1.FileName);
        Reset(fDouble);
        Read(fDouble, nn); //число отсчетов
        n := trunc(nn);
        Time := 0;
        for nnn := 0 to Chart1.SeriesCount - 2 do begin
           Time := 0;
           for i := 0 to n-1 do
              begin
                 Read(fDouble, bx);
                 Read(fDouble, by);
                 Chart1.Series[nnn].AddNullXY(bx,by,'');
              end;
           end;
        sleep(100);
        Read(fDouble, bx);
        s := '';
        if bx <> $00000000000010 then s := 'Неправильная версия файла.';
        CloseFile(fDouble);
        if s = '' then s := ExtractFileName(OpenDialog1.FileName);
        Caption := CaptionBase + ' (файл)' + ' - ' + s;
     end;
end;



end.
