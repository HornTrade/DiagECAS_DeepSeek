unit UnitParam;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, StdCtrls, ComCtrls, Buttons, xmldom, XMLIntf, msxmldom,
  XMLDoc, ExtCtrls, TeEngine, Series, TeeProcs, Chart, Mask, UnitECU, UnitDialog;

type
  TFormConfigur = class(TForm)
    StatusBar: TStatusBar;
    TimerParametr: TTimer;
    PageControl: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    cntSensP: TEdit;
    GroupBox4: TGroupBox;
    Label2: TLabel;
    GroupBox5: TGroupBox;
    cbCan: TCheckBox;
    cbTaho: TCheckBox;
    StrGrid1: TStringGrid;
    btnUp: TBitBtn;
    btnDown: TBitBtn;
    eUpperLevel1: TEdit;
    eNormLevel1: TEdit;
    eLowerLevel1: TEdit;
    btnFixUp1: TBitBtn;
    btnFixNorm1: TBitBtn;
    btnFixLow1: TBitBtn;
    Label3: TLabel;
    Label5: TLabel;
    Label4: TLabel;
    ChartLevel: TChart;
    TimerMoveUp: TTimer;
    TimerMoveDown: TTimer;
    btnSaveLevel: TBitBtn;
    Label7: TLabel;
    Label8: TLabel;
    btnSaveInFile: TBitBtn;
    btnLoadFromFile: TBitBtn;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
    cntSensH: TEdit;
    cbWabcoSens: TCheckBox;
    cbWabcoRcu: TCheckBox;
    Label6: TLabel;
    eUpperLevel2: TEdit;
    btnFixUp2: TBitBtn;
    Label9: TLabel;
    eNormLevel2: TEdit;
    btnFixNorm2: TBitBtn;
    Label10: TLabel;
    eLowerLevel2: TEdit;
    btnFixLow2: TBitBtn;
    btnLeft: TSpeedButton;
    btnRight: TSpeedButton;
    Series1: TFastLineSeries;
    Series2: TFastLineSeries;
    BitBtn1: TBitBtn;
    btnInvertSens1: TSpeedButton;
    btnInvertSens2: TSpeedButton;
    GroupBox1: TGroupBox;
    btnConfig: TRadioButton;
    btnWorkMode: TRadioButton;
    procedure FormShow(Sender: TObject);
    procedure TimerParametrTimer(Sender: TObject);
    procedure StrGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure btnFixUp1Click(Sender: TObject);
    procedure btnFixUp2Click(Sender: TObject);
    procedure btnFixNorm1Click(Sender: TObject);
    procedure btnFixNorm2Click(Sender: TObject);
    procedure btnFixLow1Click(Sender: TObject);
    procedure btnFixLow2Click(Sender: TObject);
    procedure btnConfigClick(Sender: TObject);
    procedure btnWorkModeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSaveLevelClick(Sender: TObject);
    procedure CreatePB;
    procedure btnUpMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnUpMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TimerMoveUpTimer(Sender: TObject);
    procedure btnDownMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnDownMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TimerMoveDownTimer(Sender: TObject);
    procedure btnUpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnUpKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDownKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDownKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FillCell(Sender: TObject; var Data: array of byte);
    procedure RepaintControls(Sender: TObject);
    procedure btnSaveInFileClick(Sender: TObject);
    procedure btnLoadFromFileClick(Sender: TObject);
    procedure cntSensHKeyPress(Sender: TObject; var Key: Char);
    procedure btnLeftClick(Sender: TObject);
    procedure btnRightClick(Sender: TObject);
    procedure cntSensPKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnInvertSens2Click(Sender: TObject);
    procedure btnInvertSens1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormConfigur: TFormConfigur;
  CurrentLevel1, CurrentLevel2 : byte;
  UpperLevel1, LowerLevel1, NormalLevel1: byte;
  UpperLevel2, LowerLevel2, NormalLevel2: byte;
  fixUpperLevel1, fixLowerLevel1, fixNormal1 : boolean;
  fixUpperLevel2, fixLowerLevel2, fixNormal2 : boolean;
  flConfig, flWorkMode, flSignLevel, flMoveUp, flMoveDown, flSave : boolean;
  flLeftSens, flRightSens: boolean;
  flInvertSet1, flInvertSet2, flInvertClr1, flInvertClr2 : boolean;
  mainCaption: string;


implementation

uses DiagUnit, MainForm;

var
   PB_dump : TProgressBar;
   Time : Real;

{$R *.dfm}

procedure TFormConfigur.FormCreate(Sender: TObject);
begin
  KeyPreview := True;
  btnInvertSens1.Caption := 'Инвертировать'#10#13'показания';
  btnInvertSens2.Caption := 'Инвертировать'#10#13'показания';
end;

procedure TFormConfigur.FillCell(Sender: TObject; var Data: array of byte);
begin
   StrGrid1.Cells[0, 0] := '№';
   StrGrid1.Cells[1, 0] := 'Описание параметра';
   StrGrid1.Cells[2, 0] := 'Значение';
   StrGrid1.Cells[3, 0] := 'Единицы';

   StrGrid1.Cells[0, 1] := '1';
   StrGrid1.Cells[1, 1] := 'Допуск при выставлении уровня (должен быть более или равен 3)';
   StrGrid1.Cells[2, 1] := inttostr(Data[$59]);
   StrGrid1.Cells[3, 1] := 'Единиц';

   StrGrid1.Cells[0, 2] := '2';
   StrGrid1.Cells[1, 2] := 'Скорость, до которой возможно ручное изменение уровня';
   StrGrid1.Cells[2, 2] := inttostr(Data[$5C]);
   StrGrid1.Cells[3, 2] := 'км/ч';

   StrGrid1.Cells[0, 3] := '3';
   StrGrid1.Cells[1, 3] := 'Скорость, при превышении которой устанавливается I нормальный уровень';
   StrGrid1.Cells[2, 3] := inttostr(Data[$5D]);
   StrGrid1.Cells[3, 3] := 'км/ч';

   StrGrid1.Cells[0, 4] := '4';
   StrGrid1.Cells[1, 4] := 'Скорость, при превышении которой устанавливается II нормальный уровень';
   StrGrid1.Cells[2, 4] := inttostr(Data[$5E]);
   StrGrid1.Cells[3, 4] := 'км/ч';

   StrGrid1.Cells[0, 5] := '5';
   StrGrid1.Cells[1, 5] := 'Пропорциональный коэффициент Kpv для установки целевого уровня';
   StrGrid1.Cells[2, 5] := inttostr(Data[$57]);
   StrGrid1.Cells[3, 5] := '';

   StrGrid1.Cells[0, 6] := '6';
   StrGrid1.Cells[1, 6] := 'Дифференциальный коэффициент Kdv для установки целевого уровня';
   StrGrid1.Cells[2, 6] := inttostr(Data[$58]);
   StrGrid1.Cells[3, 6] := '';

   StrGrid1.Cells[0, 7] := '7';
   StrGrid1.Cells[1, 7] := 'Период импульсов на модуляторы (величина кратная 25 мс)';
   StrGrid1.Cells[2, 7] := inttostr(Data[$53]);
   StrGrid1.Cells[3, 7] := '25 мс';

   StrGrid1.Cells[0, 8] := '8';
   StrGrid1.Cells[1, 8] :=  'Минимальная длительность импульса (величина кратная 25 мс)';
   StrGrid1.Cells[2, 8] := inttostr(Data[$54]);
   StrGrid1.Cells[3, 8] := '25 мс';

   StrGrid1.Cells[0, 9] := '9';
   StrGrid1.Cells[1, 9] := 'Величина изменения уровня с пульта';
   StrGrid1.Cells[2, 9] := inttostr(Data[$56]);
   StrGrid1.Cells[3, 9] := 'Единиц';

   StrGrid1.Cells[0, 10] := '10';
   StrGrid1.Cells[1, 10] := 'Характеристический коэффициент тахографа';
   StrGrid1.Cells[2, 10] := inttostr(Data[$4C] * 256 + Data[$4D]);
   StrGrid1.Cells[3, 10] := '';

   StrGrid1.Cells[0, 11] := '11';
   StrGrid1.Cells[1, 11] := 'Задержка включения регулирования в неподвижном состоянии (величина кратная 25 мс)';
   StrGrid1.Cells[2, 11] := inttostr(Data[$6D]);
   StrGrid1.Cells[3, 11] := '25 мс';

   StrGrid1.Cells[0, 12] := '12';
   StrGrid1.Cells[1, 12] := 'Задержка включения регулирования при движении (величина кратная 10 секундам)';
   StrGrid1.Cells[2, 12] := inttostr(Data[$6E]);
   StrGrid1.Cells[3, 12] := '10 сек';

   StrGrid1.Cells[0, 13] := '13';
   StrGrid1.Cells[1, 13] := 'Верхний уровень ЛЕВЫЙ';
   StrGrid1.Cells[2, 13] := inttostr(Data[$5A]);
   StrGrid1.Cells[3, 13] := 'Единиц';

   StrGrid1.Cells[0, 14] := '14';
   StrGrid1.Cells[1, 14] := 'Нижний уровень ЛЕВЫЙ';
   StrGrid1.Cells[2, 14] := inttostr(Data[$5B]);
   StrGrid1.Cells[3, 14] := 'Единиц';

   StrGrid1.Cells[0, 15] := '15';
   StrGrid1.Cells[1, 15] := 'Нормальный уровень ЛЕВЫЙ';
   StrGrid1.Cells[2, 15] := inttostr(Data[$44]);
   StrGrid1.Cells[3, 15] := 'Единиц';

   StrGrid1.Cells[0, 16] := '16';
   StrGrid1.Cells[1, 16] := 'Верхний уровень ПРАВЫЙ';
   StrGrid1.Cells[2, 16] := inttostr(Data[$76]);
   StrGrid1.Cells[3, 16] := 'Единиц';

   StrGrid1.Cells[0, 17] := '17';
   StrGrid1.Cells[1, 17] := 'Нижний уровень ПРАВЫЙ';
   StrGrid1.Cells[2, 17] := inttostr(Data[$77]);
   StrGrid1.Cells[3, 17] := 'Единиц';

   StrGrid1.Cells[0, 18] := '18';
   StrGrid1.Cells[1, 18] := 'Нормальный уровень ПРАВЫЙ';
   StrGrid1.Cells[2, 18] := inttostr(Data[$75]);
   StrGrid1.Cells[3, 18] := 'Единиц';

   cbCan.Checked  := Data[$60] and $01 = $01;
   cbTaho.Checked := Data[$60] and $02 = $02;

   cntSensH.Text := inttostr(ECU.NumberOfSensorHeight);
   cntSensP.Text := inttostr(ECU.NumberOfSensorPressure);

   if(ECU.NumberOfSensorHeight = 1) then flLeftSens := True;

   cbWabcoSens.Checked := Data[$52] and $01 = $01;
   cbWabcoRcu.Checked  := Data[$51] and $01 = $01;

   btnInvertSens1.Down := Data[$80] and $01 = $01;
   btnInvertSens2.Down := Data[$80] and $02 = $02;

   if  (Data[$6C] <> 0) then begin     //режим конфигурирования
             btnConfig.Checked := True;
             Caption := mainCaption + ': Режим конфигурирования';
          end
      else begin
             btnWorkMode.Checked := True;
             Caption := mainCaption + ': Рабочий режим';
           end;

end;

procedure TFormConfigur.RepaintControls(Sender: TObject);
begin
   if ECU.NumberOfSensorHeight > 1 then
      begin
        btnLeft.Visible     := True;
        btnRight.Visible    := True;
        btnFixUp2.Visible   := True;
        btnFixNorm2.Visible := True;
        btnFixLow2.Visible  := True;
        Label6.Visible      := True;
        Label9.Visible      := True;
        Label10.Visible     := True;
        eUpperLevel2.Visible:= True;
        eNormLevel2.Visible := True;
        eLowerLevel2.Visible:= True;
        btnFixUp1.Enabled   := False;
        btnFixNorm1.Enabled := False;
        btnFixLow1.Enabled  := False;
        btnFixUp2.Enabled   := False;
        btnFixNorm2.Enabled := False;
        btnFixLow2.Enabled  := False;
        btnInvertSens1.Visible := True;
        btnInvertSens2.Visible := True;
      end
      else
        begin
          btnLeft.Visible     := False;
          btnRight.Visible    := False;
          btnFixUp2.Visible   := False;
          btnFixNorm2.Visible := False;
          btnFixLow2.Visible  := False;
          Label6.Visible      := False;
          Label9.Visible      := False;
          Label10.Visible     := False;
          eUpperLevel2.Visible:= False;
          eNormLevel2.Visible := False;
          eLowerLevel2.Visible:= False;
          btnFixUp1.Enabled   := True;
          btnFixNorm1.Enabled := True;
          btnFixLow1.Enabled  := True;
          btnInvertSens2.Visible := False;
        end;
end;

procedure TFormConfigur.FormShow(Sender: TObject);
var
   i : integer;
   Data : array[0..255] of byte;
begin

   TimerParametr.Enabled := True;

   PageControl.ActivePageIndex := 0;

   mainCaption := Caption;

   fixUpperLevel1 := false;
   fixNormal1 := false;
   fixLowerLevel1 := false;
   fixUpperLevel2 := false;
   fixNormal2 := false;
   fixLowerLevel2 := false;

   ChartLevel.DoubleBuffered := True;
   ChartLevel.UndoZoom;
   Series1.Clear;
   Series2.Clear;
   Time := 0;
   ChartLevel.BottomAxis.Minimum := 0;
   ChartLevel.BottomAxis.Maximum := 20;

   btnFixUp1.Caption   := 'Зафиксировать';
   btnFixNorm1.Caption := 'Зафиксировать';
   btnFixLow1.Caption  := 'Зафиксировать';
   btnFixUp2.Caption   := 'Зафиксировать';
   btnFixNorm2.Caption := 'Зафиксировать';
   btnFixLow2.Caption  := 'Зафиксировать';

   RepaintControls(Self);

   CopyMemory(pointer(@Data), pointer(@ECU.Eeprom1), sizeof(ECU.Eeprom1));
   FillCell(Self, Data);

end;

procedure TFormConfigur.TimerParametrTimer(Sender: TObject);
var
   tmp, addr, cnt, i : integer;
   b: byte;
begin

   TimerParametr.Enabled := false;

   if (ECU.Eeprom1[$6C] = 0) then begin //если нет режима конфигурирования
      UpperLevel1  := ECU.Eeprom1[$5A];
      LowerLevel1  := ECU.Eeprom1[$5B];
      NormalLevel1 := ECU.Eeprom1[$44];
      UpperLevel2  := ECU.Eeprom1[$76];
      LowerLevel2  := ECU.Eeprom1[$77];
      NormalLevel2 := ECU.Eeprom1[$75];
   end;

   CurrentLevel1 := cPort.ReadCurLevHS1;
   CurrentLevel2 := cPort.ReadCurLevHS2;

   if (ECU.Eeprom1[$6C] <> 0) then begin //режим конфигурирования
      if not fixUpperLevel1 then UpperLevel1  := CurrentLevel1;
      if not fixLowerLevel1 then LowerLevel1  := CurrentLevel1;
      if not fixNormal1     then NormalLevel1 := CurrentLevel1;
      if not fixUpperLevel2 then UpperLevel2  := CurrentLevel2;
      if not fixLowerLevel2 then LowerLevel2  := CurrentLevel2;
      if not fixNormal2     then NormalLevel2 := CurrentLevel2;
   end;

   eUpperLevel1.Text := inttostr(UpperLevel1);
   eLowerLevel1.Text := inttostr(LowerLevel1);
   eNormLevel1.Text  := inttostr(NormalLevel1);
   eUpperLevel2.Text := inttostr(UpperLevel2);
   eLowerLevel2.Text := inttostr(LowerLevel2);
   eNormLevel2.Text  := inttostr(NormalLevel2);

   Series1.AddXY(Time, CurrentLevel1);
   Series2.AddXY(Time, CurrentLevel2);

   Time := Time + TimerParametr.Interval/1000;
   if Time > ChartLevel.BottomAxis.Maximum then
     begin
        ChartLevel.BottomAxis.Maximum := ChartLevel.BottomAxis.Maximum + 20;
        ChartLevel.BottomAxis.Minimum := ChartLevel.BottomAxis.Minimum + 20;
     end;

   if flConfig then begin
     if ECU.Eeprom1[$6C] = 0 then begin
        ECU.Eeprom1[$6C] := cPort.WriteEEPROM($86C, 1);//запись флага конфигурирования
        tmp := ECU.Eeprom1[$3E] * 256 + ECU.Eeprom1[$3F] + 1;//пересчет контрольной суммы
        ECU.Eeprom1[$3E] := cPort.WriteEEPROM($83E, Hi(tmp));//запись контрольной суммы
        ECU.Eeprom1[$3F] := cPort.WriteEEPROM($83F, Lo(tmp));
        Caption := mainCaption + ': Режим конфигурирования';
     end;
     flConfig := False;
   end;

   if flWorkMode then begin
     if ECU.Eeprom1[$6C] = 1 then begin
        ECU.Eeprom1[$6C] := cPort.WriteEEPROM($86C, 0);
        tmp := ECU.Eeprom1[$3E] * 256 + ECU.Eeprom1[$3F] - 1;
        ECU.Eeprom1[$3E] := cPort.WriteEEPROM($83E, Hi(tmp));
        ECU.Eeprom1[$3F] := cPort.WriteEEPROM($83F, Lo(tmp));
        Caption := mainCaption + ': Рабочий режим';
     end;
     flWorkMode := False;
   end;

   if flInvertSet1 then begin
     tmp := ECU.Eeprom1[$80] or $01;
     ECU.Eeprom1[$80] := cPort.WriteEEPROM($880, tmp);
     flInvertSet1 := False;
   end;
   if flInvertClr1 then begin
     tmp := ECU.Eeprom1[$80] and $FE;
     ECU.Eeprom1[$80] := cPort.WriteEEPROM($880, tmp);
     flInvertClr1 := False;
   end;

   if flInvertSet2 then begin
     tmp := ECU.Eeprom1[$80] or $02;
     ECU.Eeprom1[$80] := cPort.WriteEEPROM($880, tmp);
     flInvertSet2 := False;
   end;
   if flInvertClr2 then begin
     tmp := ECU.Eeprom1[$80] and $FD;
     ECU.Eeprom1[$80] := cPort.WriteEEPROM($880, tmp);
     flInvertClr2 := False;
   end;


   if flMoveUp or flMoveDown then begin
      if flLeftSens or flRightSens then
         begin
            i := 0;
            if flMoveUp then i := 4;
            i := i or integer(flLeftSens) or (integer(flRightSens) shl 1);
            cPort.TestMod(i); //OutByte - байт управления модуляторами
         end;
      flMoveUp   := False;
      flMoveDown := False;
   end;

   if flSave then begin
      flSave := False;
      try
        ECU.Eeprom1[$59] := strtoint(StrGrid1.Cells[2, 1]);//Допуск при выставлении уровня
        ECU.Eeprom1[$5C] := strtoint(StrGrid1.Cells[2, 2]);//Скорость ручного изменения уровня
        ECU.Eeprom1[$5D] := strtoint(StrGrid1.Cells[2, 3]);//Скорость устанавления I нормального уровеня
        ECU.Eeprom1[$5E] := strtoint(StrGrid1.Cells[2, 4]);//Скорость устанавления II нормального уровеня
        ECU.Eeprom1[$57] := strtoint(StrGrid1.Cells[2, 5]);//Пропорциональный коэффициент
        ECU.Eeprom1[$58] := strtoint(StrGrid1.Cells[2, 6]);//Дифференциальный коэффициент
        ECU.Eeprom1[$53] := strtoint(StrGrid1.Cells[2, 7]);//Период импульсов на модуляторы
        ECU.Eeprom1[$54] := strtoint(StrGrid1.Cells[2, 8]);//Минимальная длительность импульса
        ECU.Eeprom1[$56] := strtoint(StrGrid1.Cells[2, 9]);//Величина изменения уровня с пульта
        ECU.Eeprom1[$4C] := strtoint(StrGrid1.Cells[2, 10]) div 256;
        ECU.Eeprom1[$4D] := strtoint(StrGrid1.Cells[2, 10]) mod 256;
        ECU.Eeprom1[$6D] := strtoint(StrGrid1.Cells[2, 11]);//Задержка вкл регул в неподвижном состоянии
        ECU.Eeprom1[$6E] := strtoint(StrGrid1.Cells[2, 12]);//Задержка вкл регул при движении
        ECU.Eeprom1[$5A] := strtoint(StrGrid1.Cells[2, 13]);//UpperLevel1
        ECU.Eeprom1[$5B] := strtoint(StrGrid1.Cells[2, 14]);//LowerLevel1
        ECU.Eeprom1[$44] := strtoint(StrGrid1.Cells[2, 15]);//NormalLevel1
        if (ECU.Eeprom1[$44] - 6) > ((ECU.Eeprom1[$44]+ECU.Eeprom1[$5B])/2) then //Второй траспортный уровень
            ECU.Eeprom1[$45] := ECU.Eeprom1[$44] - 6
            else
               ECU.Eeprom1[$45] := Round((ECU.Eeprom1[$44]+ECU.Eeprom1[$5B])/2);
        ECU.Eeprom1[$76] := strtoint(StrGrid1.Cells[2, 16]);//UpperLevel2
        ECU.Eeprom1[$77] := strtoint(StrGrid1.Cells[2, 17]);//LowerLevel2
        ECU.Eeprom1[$75] := strtoint(StrGrid1.Cells[2, 18]);//NormalLevel2
        if (ECU.Eeprom1[$75] - 6) > ((ECU.Eeprom1[$75]+ECU.Eeprom1[$77])/2) then //Второй траспортный уровень
            ECU.Eeprom1[$46] := ECU.Eeprom1[$75] - 6
            else
               ECU.Eeprom1[$46] := Round((ECU.Eeprom1[$75]+ECU.Eeprom1[$77])/2);
      
        {Байт конфигурации:
          Bit 0 - SpeedCAN    0x01
          Bit 1 - SpeedTaho   0x02
          Bit 2 - OneSensP    0x04 - один датчик давления
          Bit 3 - TwoSensP    0x08 - второй датчик давления
          Bit 4 - OneSensH    0x10 - один датчик перемещения
          Bit 5 - TwoSensH    0x20 - второй датчик перемещения
          Bit 6 - ThreeSensH  0x40 - третий датчик перемещения
          Bit 7 - ThreeSensP  0x80 - третий датчик давления
        }
        if cbCan.Checked then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $01
           else
               ECU.Eeprom1[$60] := ECU.Eeprom1[$60] and $FE;
        if cbTaho.Checked then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $02
           else
               ECU.Eeprom1[$60] := ECU.Eeprom1[$60] and $FD;
        ECU.Eeprom1[$60] := ECU.Eeprom1[$60] and $C3;
        if StrToInt(cntSensH.Text) = 1 then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $10;
        if StrToInt(cntSensH.Text) = 2 then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $30;
        if StrToInt(cntSensP.Text) = 1 then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $04;
        if StrToInt(cntSensP.Text) = 2 then ECU.Eeprom1[$60] := ECU.Eeprom1[$60] or $0C;

        if cbWabcoSens.Checked then ECU.Eeprom1[$52] := 1
           else
               ECU.Eeprom1[$52] := 0;
        if cbWabcoRcu.Checked then ECU.Eeprom1[$51] := 1
           else
               ECU.Eeprom1[$51] := 0;

      except
        StatusBar.SimpleText := 'Неверное значение.';
        if cPort.connected then TimerParametr.Enabled := True;
        Exit;
      end;
      //Контрольная сумма EEPROM
      addr := DiagIni.ReadInteger('CRC', 'BeginAddr', 64);
      cnt := ECU.Eeprom1[DiagIni.ReadInteger('CRC', 'BeginAddr', 64)];
      tmp := 0;
      for i := addr to (addr + cnt - 1) do tmp := tmp + ECU.Eeprom1[i];
      ECU.Eeprom1 [DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0)] := Hi(tmp);
      ECU.Eeprom1 [DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0) + 1] := Lo(tmp);
      StatusBar.SimpleText := 'Ждите. Идет сохранение данных...';
      CreatePB; //Создать прогресc бар
      StatusBar.Refresh;
      addr := DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0);
      for i := addr to (addr + cnt + 1) do begin
          ECU.Eeprom1[i] := cPort.WriteEEPROM(i + $800, ECU.Eeprom1[i]);
          PB_dump.Position := Trunc((PB_dump.Width/cnt)*i);
          if cPort.TimeOut then break;
         end;
      PB_dump.Destroy; //Удалить  прогресc бар
      StatusBar.SimpleText := 'Данные сохранены.';
      RepaintControls(Self);
   end;//end flSave

   if cPort.connected then TimerParametr.Enabled := True;

end;

procedure TFormConfigur.StrGrid1SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
   if ACol = 2 then StrGrid1.Options := StrGrid1.Options + [goEditing]
      else
         StrGrid1.Options := StrGrid1.Options - [goEditing];
end;


procedure TFormConfigur.btnFixUp1Click(Sender: TObject);
begin
   UpperLevel1 := CurrentLevel1;
   fixUpperLevel1 := not fixUpperLevel1;
   eUpperLevel1.Text := inttostr(UpperLevel1);
   eUpperLevel1.Enabled := not fixUpperLevel1;
   if fixUpperLevel1 then begin
         btnFixUp1.Caption := 'Изменить';
         StrGrid1.Cells[2, 13] := eUpperLevel1.Text;
      end
      else
         btnFixUp1.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnFixNorm1Click(Sender: TObject);
begin
   NormalLevel1 := CurrentLevel1;
   fixNormal1 := not fixNormal1;
   eNormLevel1.Text := inttostr(NormalLevel1);
   eNormLevel1.Enabled := not fixNormal1;
   if fixNormal1 then begin
        btnFixNorm1.Caption := 'Изменить';
        StrGrid1.Cells[2, 15] := eNormLevel1.Text;
      end
      else
         btnFixNorm1.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnFixLow1Click(Sender: TObject);
begin
  LowerLevel1 := CurrentLevel1;
   fixLowerLevel1 := not fixLowerLevel1;
   eLowerLevel1.Text := inttostr(LowerLevel1);
   eLowerLevel1.Enabled := not fixLowerLevel1;
   if fixLowerLevel1 then begin
         btnFixLow1.Caption := 'Изменить';
         StrGrid1.Cells[2, 14] := eLowerLevel1.Text;
      end
      else
         btnFixLow1.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnFixNorm2Click(Sender: TObject);
begin
   NormalLevel2 := CurrentLevel2;
   fixNormal2 := not fixNormal2;
   eNormLevel2.Text := inttostr(NormalLevel2);
   eNormLevel2.Enabled := not fixNormal2;
   if fixNormal2 then begin
         btnFixNorm2.Caption := 'Изменить';
         StrGrid1.Cells[2, 18] := eNormLevel2.Text;
      end
      else
         btnFixNorm2.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnFixUp2Click(Sender: TObject);
begin
   UpperLevel2 := CurrentLevel2;
   fixUpperLevel2 := not fixUpperLevel2;
   eUpperLevel2.Text := inttostr(UpperLevel2);
   eUpperLevel2.Enabled := not fixUpperLevel2;
   if fixUpperLevel2 then begin
         btnFixUp2.Caption := 'Изменить';
         StrGrid1.Cells[2, 16] := eUpperLevel2.Text;
      end
      else
         btnFixUp2.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnFixLow2Click(Sender: TObject);
begin
   LowerLevel2 := CurrentLevel2;
   fixLowerLevel2 := not fixLowerLevel2;
   eLowerLevel2.Text := inttostr(LowerLevel2);
   eLowerLevel2.Enabled := not fixLowerLevel2;
   if fixLowerLevel2 then begin
         btnFixLow2.Caption := 'Изменить';
         StrGrid1.Cells[2, 17] := eLowerLevel2.Text;
      end
      else
         btnFixLow2.Caption := 'Зафиксировать';
end;

procedure TFormConfigur.btnConfigClick(Sender: TObject);
begin
   flConfig := True;
end;

procedure TFormConfigur.btnWorkModeClick(Sender: TObject);
begin
   flWorkMode := True;
end;

procedure TFormConfigur.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   //ждем пока отработает обработчик Timer
   repeat
      Application.ProcessMessages;
   until (TimerParametr.Enabled = true) or (not cPort.connected);
   TimerParametr.Enabled := false;
   ChartLevel.UndoZoom;
   Series1.Clear;
   Series2.Clear;
   btnLeft.Down := False;
   btnRight.Down := False;
   Caption := mainCaption;
end;

procedure TFormConfigur.btnSaveLevelClick(Sender: TObject);
begin
   flSave := True;
end;

procedure TFormConfigur.CreatePB;
begin
   PB_dump := TProgressBar.Create(FormConfigur);
   PB_dump.Parent := StatusBar;
   PB_dump.Left := Trunc(StatusBar.Width/3);
   PB_dump.Top := 2;
   PB_dump.Height := StatusBar.Height-2;
   PB_dump.Width := Trunc(StatusBar.Width*2/3)-1;
   PB_dump.Min := 0;
   PB_dump.Max := PB_dump.Width;
   PB_dump.Step := 1;
end;

//кнопка btnUp нажата мышкой
procedure TFormConfigur.btnUpMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   TimerMoveUp.Enabled := True;
   flMoveUp := True;
end;

//кнопка btnUp нажата "пробелом" или "PageUp"
procedure TFormConfigur.btnUpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_SPACE) then begin
      TimerMoveUp.Enabled := True;
      flMoveUp := True;
   end;
end;

//кнопка btnUp отпущена мышкой
procedure TFormConfigur.btnUpMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   TimerMoveUp.Enabled := False;
end;

//кнопка btnUp отпущена "пробелом" или "PageUp"
procedure TFormConfigur.btnUpKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   TimerMoveUp.Enabled := False;
end;

//таймер связанный с кнопкой btnUp
procedure TFormConfigur.TimerMoveUpTimer(Sender: TObject);
begin
   flMoveUp := True;
end;

//кнопка btnDown нажата мышкой
procedure TFormConfigur.btnDownMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   TimerMoveDown.Enabled := True;
   flMoveDown := True;
end;

//кнопка btnDown нажата "пробелом" или "PageDown"
procedure TFormConfigur.btnDownKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_SPACE) then begin
      TimerMoveDown.Enabled := True;
      flMoveDown := True;
   end;
end;

//кнопка btnDown отпущена мышкой
procedure TFormConfigur.btnDownMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   TimerMoveDown.Enabled := False;
end;

procedure TFormConfigur.btnDownKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   TimerMoveDown.Enabled := False;
end;

//таймер связанный с кнопкой btnDown
procedure TFormConfigur.TimerMoveDownTimer(Sender: TObject);
begin
   flMoveDown := True;
end;

//нажата кнопка "PageUp" или "PageDown"
procedure TFormConfigur.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      VK_PRIOR : begin
                   TimerMoveUp.Enabled := True;
                   flMoveUp := True;
                   Exit;
                 end;
      VK_NEXT : begin
                   TimerMoveDown.Enabled := True;
                   flMoveDown := True;
                   Exit;
                end;
   end;
end;

//отпущена кнопка "PageUp" или "PageDown"
procedure TFormConfigur.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case Key of
      VK_PRIOR : TimerMoveUp.Enabled := False;
      VK_NEXT : TimerMoveDown.Enabled := False;
   end;
end;

procedure TFormConfigur.btnSaveInFileClick(Sender: TObject);
var
   fByte : File of byte;
   b : byte;
begin
   if SaveDialog1.Execute then
     begin
         AssignFile(fByte, SaveDialog1.FileName);
         Rewrite(fByte);

         b := strtoint(StrGrid1.Cells[2, 1]);//Допуск при выставлении уровня
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 2]);//Скорость ручного изменения уровня
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 3]);//Скорость устанавления I нормального уровеня
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 4]);//Скорость устанавления II нормального уровеня
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 5]);//Пропорциональный коэффициент
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 6]);//Дифференциальный коэффициент
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 7]);//Период импульсов на модуляторы
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 8]);//Минимальная длительность импульса
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 9]);//Величина изменения уровня с пульта
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 10]) div 256;
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 10]) mod 256;
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 11]);//Задержка вкл регул в неподвижном состоянии
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 12]);//Задержка вкл регул при движении
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 13]);//UpperLevel1
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 14]);//LowerLevel1
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 15]);//NormalLevel1
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 16]);//UpperLevel2
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 17]);//LowerLevel2
         Write(fByte, b);
         b := strtoint(StrGrid1.Cells[2, 18]);//NormalLevel2
         Write(fByte, b);

         if cbCan.Checked then b := ECU.Eeprom1[$60] or $01
           else
               b := ECU.Eeprom1[$60] and $FE;
         if cbTaho.Checked then b := b or $02
           else
               b := b and $FD;
         b := b or (StrToInt(cntSensH.Text) shl 4);
         Write(fByte, b);

         b := ECU.Eeprom1[$80];//Инверсия показаний датчиков перемещения
         Write(fByte, b);

         CloseFile(fByte);
     end;

end;

procedure TFormConfigur.btnLoadFromFileClick(Sender: TObject);
var
   fByte : File of byte;
   b : byte;
   Data : array[0..255] of byte;
begin
   if OpenDialog1.Execute then
     begin
         AssignFile(fByte, OpenDialog1.FileName);
         Reset(fByte);
         Read(fByte, Data[$59]);//Допуск при выставлении уровня
         Read(fByte, Data[$5C]);//Скорость ручного изменения уровня
         Read(fByte, Data[$5D]);//Скорость устанавления I нормального уровеня
         Read(fByte, Data[$5E]);//Скорость устанавления II нормального уровеня
         Read(fByte, Data[$57]);//Пропорциональный коэффициент
         Read(fByte, Data[$58]);//Дифференциальный коэффициент
         Read(fByte, Data[$53]);//Период импульсов на модуляторы
         Read(fByte, Data[$54]);//Минимальная длительность импульса
         Read(fByte, Data[$56]);//Величина изменения уровня с пульта
         Read(fByte, Data[$4C]);
         Read(fByte, Data[$4D]);
         Read(fByte, Data[$6D]);//Задержка вкл регул в неподвижном состоянии
         Read(fByte, Data[$6E]);//Задержка вкл регул при движении
         Read(fByte, Data[$5A]);//UpperLevel1
         Read(fByte, Data[$5B]);//LowerLevel1
         Read(fByte, Data[$44]);//NormalLevel1
         Read(fByte, Data[$76]);//UpperLevel2
         Read(fByte, Data[$77]);//LowerLevel2
         Read(fByte, Data[$75]);//NormalLevel2
         Read(fByte, Data[$60]);//Config
         Read(fByte, Data[$80]);//Инверсия показаний датчиков перемещения
         CloseFile(fByte);

         if (Data[$80] and $01) = $01 then flInvertSet1 := True
            else
                flInvertClr1 := True;
         if (Data[$80] and $02) = $02 then flInvertSet2 := True
            else
                flInvertClr2 := True;

         FillCell(Self, Data);
     end;

end;

//ограничение на ввод количества датчиков
procedure TFormConfigur.cntSensHKeyPress(Sender: TObject; var Key: Char);
begin
   if not (Key in ['1'..'2']) then Key := '1';
   cntSensH.SelectAll;
end;

procedure TFormConfigur.cntSensPKeyPress(Sender: TObject; var Key: Char);
begin
   if not (Key in ['0'..'2']) then Key := '0';
   cntSensP.SelectAll;
end;

procedure TFormConfigur.btnLeftClick(Sender: TObject);
begin
   if btnLeft.Down then
      begin
         flLeftSens := True;
         btnFixUp1.Enabled   := True;
         btnFixNorm1.Enabled := True;
         btnFixLow1.Enabled  := True;
      end
      else
         begin
            flLeftSens := False;
            btnFixUp1.Enabled   := False;
            btnFixNorm1.Enabled := False;
            btnFixLow1.Enabled  := False;
         end;
end;

procedure TFormConfigur.btnRightClick(Sender: TObject);
begin
   if btnRight.Down then
      begin
         flRightSens := True;
         btnFixUp2.Enabled   := True;
         btnFixNorm2.Enabled := True;
         btnFixLow2.Enabled  := True;
      end
      else
         begin
            flRightSens := False;
            btnFixUp2.Enabled   := False;
            btnFixNorm2.Enabled := False;
            btnFixLow2.Enabled  := False;
         end;
end;

//Сброс флага автоконфигурирования
procedure TFormConfigur.BitBtn1Click(Sender: TObject);
var
   addr, cnt, tmp, i: integer;
begin
   cntSensH.Text := '1';
   cntSensP.Text := '0';
   ECU.Eeprom1[$60] := 3;//в байте конфигурации оставляем
                         //биты SpeedCAN (0x01) и SpeedTaho (0x02)
   //Контрольная сумма EEPROM
   addr := DiagIni.ReadInteger('CRC', 'BeginAddr', 64);
   cnt  := ECU.Eeprom1[DiagIni.ReadInteger('CRC', 'BeginAddr', 64)];
   tmp  := 0;
   for i := addr to (addr + cnt - 1) do tmp := tmp + ECU.Eeprom1[i];
   addr := DiagIni.ReadInteger('CRC', 'AddrSumEeprom', 0);

   ECU.Eeprom1 [addr]   := cPort.WriteEEPROM($800 + addr, Hi(tmp));
   ECU.Eeprom1 [addr+1] := cPort.WriteEEPROM($800 + addr + 1, Lo(tmp));
   ECU.Eeprom1[$81] := cPort.WriteEEPROM($800 + $81, 0);//сброс флага автоконфигурирования
   ECU.Eeprom1[$60] := cPort.WriteEEPROM($800 + $60, ECU.Eeprom1[$60]);//в байте конфигурации оставляем
                                                                       //биты SpeedCAN (0x01) и SpeedTaho (0x02)


   MessageBox(0, 'Для выполнения автоматической конфигурации'
              + #13#10 + 'перезагрузите блок.', 'WARNING',
              mb_IconInformation + mb_OK + mb_TaskModal);
end;

procedure TFormConfigur.btnInvertSens2Click(Sender: TObject);
begin
   if btnInvertSens2.Down then
      begin
         flInvertSet2 := True;
         flInvertClr2 := False;
      end
      else
         begin
            flInvertSet2 := False;
            flInvertClr2 := True;
         end;

end;

procedure TFormConfigur.btnInvertSens1Click(Sender: TObject);
begin
  if btnInvertSens1.Down then
      begin
         flInvertSet1 := True;
         flInvertClr1 := False;
      end
      else
         begin
            flInvertSet1 := False;
            flInvertClr1 := True;
         end;
end;





end.
