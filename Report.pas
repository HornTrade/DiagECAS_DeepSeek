unit Report;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, OleServer, variants, Word97, WordXP;

type
  TFormReport = class(TForm)
    Print: TBitBtn;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    ButtonQuit: TBitBtn;
    Exp: TBitBtn;
    PrnSetup: TBitBtn;
    cbVehicleGood: TCheckBox;
    cbAccumulatorGood: TCheckBox;
    cbPneumaticGood: TCheckBox;
    cbStarterOff: TCheckBox;
    cbFuseGood: TCheckBox;
    GroupBox1: TGroupBox;
    eRace: TEdit;
    Label17: TLabel;
    Label18: TLabel;
    eNumberChassis: TEdit;
    GroupBox2: TGroupBox;
    SD1: TSaveDialog;
    WA: TWordApplication;
    eTypeVehicle: TEdit;
    Label3: TLabel;
    PrnSetupDialog: TPrinterSetupDialog;
    Label26: TLabel;
    eVendorECU: TEdit;
    Label27: TLabel;
    eNumberECU: TEdit;
    eVendorRCU: TEdit;
    Label5: TLabel;
    GroupBox3: TGroupBox;
    Label12: TLabel;
    eVendorValve: TEdit;
    Label6: TLabel;
    cbTachographGood: TCheckBox;
    eNumberRCU: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    eNumberValve: TEdit;
    GroupBox6: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    eVendorSh: TEdit;
    eNumberSh: TEdit;
    eQuantitySh: TEdit;
    Label9: TLabel;
    GroupBox7: TGroupBox;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    eVendorSp: TEdit;
    eNumberSp: TEdit;
    eQuantitySp: TEdit;
    GroupBox8: TGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    ePlaceMount: TEdit;
    eDateMount: TEdit;
    Label16: TLabel;
    procedure ButtonQuitClick(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure PrnSetupClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormReport: TFormReport;


implementation

uses mainform;

{$R *.DFM}


procedure TFormReport.ButtonQuitClick(Sender: TObject);
begin
   Close;
end;

procedure TFormReport.PrintClick(Sender: TObject);
var
    FileName, FileTemplate, s, s1, s2, s3 : OleVariant;
    What,Which,Count,Name : OLEVariant;
    BM : BookMark;
    i : integer;
begin
      FileTemplate := ExtractFilePath(Application.ExeName) + 'report.dll';

      WA.Documents.Open(FileTemplate,
        	        EmptyParam,EmptyParam,EmptyParam,
	                EmptyParam,EmptyParam,EmptyParam,
	                EmptyParam,EmptyParam,EmptyParam,
                  EmptyParam,EmptyParam,EmptyParam,
                  EmptyParam,EmptyParam);

      for i:= 1 to WA.ActiveDocument.Bookmarks.Count do begin
           s := i;
           BM := WA.ActiveDocument.Bookmarks.Item(s);
           BM.Select;
           if BM.Name = 'Vendor_ECU' then s:= eVendorECU.Text;
           if BM.Name = 'Number_ECU' then s:= eNumberECU.Text;
           if BM.Name = 'Vendor_RCU' then s:= eVendorRCU.Text;
           if BM.Name = 'Number_RCU' then s:= eNumberRCU.Text;
           if BM.Name = 'Vendor_Valve' then s:= eVendorValve.Text;
           if BM.Name = 'Number_Valve' then s:= eNumberValve.Text;
           if BM.Name = 'Vendor_Sh' then s:= eVendorSh.Text;
           if BM.Name = 'Number_Sh' then s:= eNumberSh.Text;
           if BM.Name = 'Quantity_Sh' then s:= eQuantitySh.Text;
           if BM.Name = 'Vendor_Sp' then s:= eVendorSp.Text;
           if BM.Name = 'Number_Sp' then s:= eNumberSp.Text;
           if BM.Name = 'Quantity_Sp' then s:= eQuantitySp.Text;
           if BM.Name = 'Place_Mount' then s:= ePlaceMount.Text;
           if BM.Name = 'Date_Mount' then s:= eDateMount.Text;
           if BM.Name = 'Type_Vehicle' then s:= eTypeVehicle.Text;
           if BM.Name = 'Number_Chassis' then s:= eNumberChassis.Text;
           if BM.Name = 'Race' then s:= eRace.Text;
           if ((BM.Name = 'Vehicle_Good') and (cbVehicleGood.Checked)) then s := 'дю';
           if ((BM.Name = 'Vehicle_Good') and (not cbVehicleGood.Checked)) then s := 'мер';
           if ((BM.Name = 'Pneumatic_Good') and (cbPneumaticGood.Checked)) then s := 'дю';
           if ((BM.Name = 'Pneumatic_Good') and (not cbPneumaticGood.Checked)) then s := 'мер';
           if ((BM.Name = 'Accumulator_Good') and (cbAccumulatorGood.Checked)) then s := 'дю';
           if ((BM.Name = 'Accumulator_Good') and (not cbAccumulatorGood.Checked)) then s := 'мер';
           if ((BM.Name = 'Starter_Off') and (cbStarterOff.Checked)) then s := 'дю';
           if ((BM.Name = 'Starter_Off') and (not cbStarterOff.Checked)) then s := 'мер';
           if ((BM.Name = 'Fuse_Good') and (cbFuseGood.Checked)) then s := 'дю';
           if ((BM.Name = 'Fuse_Good') and (not cbFuseGood.Checked)) then s := 'мер';
           if ((BM.Name = 'Tachograph_Good') and (cbTachographGood.Checked)) then s := 'дю';
           if ((BM.Name = 'Tachograph_Good') and (not cbTachographGood.Checked)) then s := 'мер';
           WA.Selection.Font.Bold := 1;
           WA.Selection.Font.Underline := 1;
           WA.Selection.TypeText(s);
      end;

    if Sender = Print then
        begin
           WA.ActiveDocument.PrintOut(EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                      EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                      EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                      EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                      EmptyParam,EmptyParam);
           sleep(1000);
        end;
    if Sender = Exp then
    if SD1.Execute then
       begin
          FileName := SD1.FileName;
          WA.ActiveDocument.SaveAs(FileName,EmptyParam,EmptyParam,EmptyParam,
                                   EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                   EmptyParam,EmptyParam,EmptyParam,EmptyParam,
                                   EmptyParam,EmptyParam,EmptyParam,EmptyParam);
          sleep(1000);
        end;
    s := wdDoNotSaveChanges;
    WA.ActiveDocument.Close(s,EmptyParam,EmptyParam);
end;

procedure TFormReport.PrnSetupClick(Sender: TObject);
begin
   PrnSetupDialog.Execute;
end;


end.
