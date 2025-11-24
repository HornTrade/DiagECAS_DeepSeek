program DiagECAS;

uses
  Forms,
  Windows,
  Messages,
  mainform in 'mainform.pas' {FormMain},
  diagunit in 'DiagUnit.pas',
  Port in 'Port.pas' {FormPort},
  RoadTestNew in 'RoadTestNew.pas' {FormRoadTest},
  RoadTestOffLine in 'RoadTestOffLine.pas' {FormRoadTestOffLine},
  UnitParam in 'UnitParam.pas' {FormConfigur},
  Report in 'Report.pas' {FormReport},
  dumpEEPROM in 'dumpEEPROM.pas' {FormEEPROM},
  Mylog in 'Mylog.pas',
  HRTimer in 'HRTimer.pas',
  UnitECU in 'UnitECU.pas',
  UnitDialog in 'UnitDialog.pas';

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TFormMain, FormMain);
  Application.CreateForm(TFormPort, FormPort);
  Application.CreateForm(TFormRoadTest, FormRoadTest);
  Application.CreateForm(TFormRoadTestOffLine, FormRoadTestOffLine);
  Application.CreateForm(TFormConfigur, FormConfigur);
  Application.CreateForm(TFormReport, FormReport);
  Application.CreateForm(TFormEEPROM, FormEEPROM);
  Application.Run;
end.
