unit RoadTestOffLine;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Math,
  Dialogs, StdCtrls, Buttons, TeEngine, Series, ExtCtrls, TeeProcs, Chart,
  ComCtrls, Grids;

type
  TFormRoadTestOffLine = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    OpenDialog1: TOpenDialog;
    btnLoad: TBitBtn;
    BitBtn2: TBitBtn;
    Chart1: TChart;
    Series1: TFastLineSeries;
    Series2: TFastLineSeries;
    Series3: TFastLineSeries;
    Series4: TFastLineSeries;
    Series5: TFastLineSeries;
    Series6: TFastLineSeries;
    Series7: TFastLineSeries;
    Series8: TFastLineSeries;
    GroupBox1: TGroupBox;
    LabelTime: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    chb4: TCheckBox;
    chb5: TCheckBox;
    chb6: TCheckBox;
    chb1: TCheckBox;
    chb2: TCheckBox;
    chb3: TCheckBox;
    Series9: TFastLineSeries;
    Label7: TLabel;
    chb7: TCheckBox;
    Label8: TLabel;
    chb8: TCheckBox;
    procedure Chart1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure btnLoadClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chb1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    procedure InitOsc(Sender: TObject);
  public
    { Public declarations }
  end;


const
   CaptionBase : string = 'Телеметрия (файл)';

var
  FormRoadTestOffLine: TFormRoadTestOffLine;


implementation

uses MainForm;


var
    eeprom : array[0..255] of byte;


{$R *.dfm}


procedure TFormRoadTestOffLine.FormShow(Sender: TObject);
var
   i, j : integer;
   hexstr: string;
begin
   Chart1.DoubleBuffered := True;
   InitOsc(nil);
end;


procedure TFormRoadTestOffLine.InitOsc(Sender: TObject);
begin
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
   Label1.Caption :='Заданный уровень: 0';
   Label2.Caption :='Датчик 1 (АЦП): 0';
   Label3.Caption :='Датчик 2 (АЦП): 0';
   Label4.Caption := 'Датчик 1 (фильтр): 0';
   Label5.Caption := 'Датчик 2 (фильтр): 0';
   Label6.Caption :='Скорость, км/ч: 0';
   Label7.Caption :='ПДУ: нет команды';
   Label8.Caption :='БЭК: EV = Off, AV = Off';
   LabelTime.Caption := 'Time - 0';
   Caption := CaptionBase;
end;


procedure TFormRoadTestOffLine.Chart1MouseMove(Sender: TObject; Shift: TShiftState; X,Y: Integer);
var
   X1 : double;
   n, nn, nS : integer;
   s1, s2, s3 : string;
begin
   if X < Series1.CalcXPosValue(0) then Exit;
   Series9.Clear;
   Series9.AddXY(Series9.XScreenToValue(X), 0);
   Series9.AddXY(Series9.XScreenToValue(X), 400);
   X1 := Series1.XScreenToValue(X);
   n := trunc(X1/0.025);
   if X1 < Series1.XValues.MaxValue then
      begin
         Label1.Caption :='Заданный уровень: ' + Format('%d', [trunc(Series1.YValues.Value[n])]);
         Label2.Caption :='Датчик 1 (АЦП): ' + Format('%d', [trunc(Series2.YValues.Value[n])]);
         Label3.Caption :='Датчик 2 (АЦП): ' + Format('%d', [trunc(Series3.YValues.Value[n])]);
         Label4.Caption :='Датчик 1 (фильтр): ' + Format('%d', [trunc(Series4.YValues.Value[n])]);
         Label5.Caption:= 'Датчик 2 (фильтр): ' + Format('%d', [trunc(Series5.YValues.Value[n])]);
         Label6.Caption :='Скорость, км/ч: ' + Format('%d', [trunc(Series6.YValues.Value[n])]);
         LabelTime.Caption := 'Time - ' + Format('%3.3f', [X1]);

         nn := trunc(Series7.YValue[(n*2)+1]);
         case nn of
            0:    s1 := 'нет команды';
            3:    s1 := 'Поднять';
            4:    s1 := 'Опустить';
            $10:  s1 := 'память М1';
            $11:  s1 := 'память М2';
            $0D:  s1 := 'Норм. уровень';
            $FF:  s1 := 'Стоп';
           else
              s1 := inttostr(nn);
         end;
         Label7.Caption :='ПДУ: ' + s1;

         s1 := ''; s2 := ''; s3 := '';
         nn := trunc(Series8.YValue[(n*2)+1]);
         case nn of
            0:  begin s1 := 'Off'; s2 := 'Off'; s3 := 'Off'; end;
            5:  begin s1 := 'Off'; s2 := 'On';  s3 := 'Off'; end;
            10: begin s1 := 'Off'; s2 := 'Off'; s3 := 'On'; end;
            15: begin s1 := 'Off'; s2 := 'On';  s3 := 'On'; end;
            20: begin s1 := 'On';  s2 := 'Off'; s3 := 'Off'; end;
            25: begin s1 := 'On';  s2 := 'On';  s3 := 'Off'; end;
            30: begin s1 := 'On';  s2 := 'Off'; s3 := 'On'; end;
            35: begin s1 := 'On';  s2 := 'On';  s3 := 'On'; end;
         end;

         Label8.Caption := 'ЭБК: ' + 'EV = ' + s1 + #13#10 + '       AV1 = ' + s2 + 
                           #13#10 + '       AV2 = ' + s3;
         
      end;
end;


procedure TFormRoadTestOffLine.chb1Click(Sender: TObject);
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


procedure TFormRoadTestOffLine.btnLoadClick(Sender: TObject);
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
        Caption := CaptionBase + ' - ' + s;
     end;
end;

procedure TFormRoadTestOffLine.BitBtn2Click(Sender: TObject);
begin
   Close;
end;






end.
