unit UnitDialog;

interface

uses
   Windows, Messages, Classes, Dialogs, SysUtils, ComCtrls, Forms;

type

  TSaveThread = class(TThread)
      ResultSaveDialog: Boolean;
      constructor Create;
      destructor  Destroy;override;
      function Start: Boolean;
    private
    protected
      SaveDialog: TSaveDialog;
      procedure Execute; override;
      function GetFileName: String;
      procedure FFileName(Name: String);
    published
      property FileName: String read GetFileName write FFileName;
  end;




implementation

constructor TSaveThread.Create;
begin
  inherited Create(True);
  SaveDialog := TSaveDialog.Create(nil);
end;

destructor TSaveThread.Destroy;
begin
  SaveDialog.Destroy;
  Terminate;
  inherited;
end;

function TSaveThread.Start: Boolean;
begin
   Self.Resume;
   repeat
       Application.ProcessMessages;
   until Suspended;
   Result := ResultSaveDialog;
end;

function TSaveThread.GetFileName: String;
begin
   Result := SaveDialog.FileName;
end;

procedure TSaveThread.FFileName(Name: String);
begin
   SaveDialog.FileName := Name;
end;

//****************************************************************
//Поток диалога сохранения файла
//****************************************************************
procedure TSaveThread.Execute;
begin
   //FreeOnTerminate := True;
  repeat
    ResultSaveDialog := False;
    ResultSaveDialog := SaveDialog.Execute;
    Suspend;
   until Terminated;
end;

//******************************************************************************
//******************************************************************************
//******************************************************************************


end.
