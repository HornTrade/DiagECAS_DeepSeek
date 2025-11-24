unit Port;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, SetupApi;

type
  TFormPort = class(TForm)
    Button1: TButton;
    Button2: TButton;
    ComboBox1: TComboBox;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure CreateListComPort(Sender: TObject);
    procedure EnumComPorts(List:TStrings);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPort: TFormPort;

implementation

uses MainForm;

{$R *.DFM}

procedure TFormPort.EnumComPorts(List:TStrings);
const
  //GUID_SERENUM_BUS_ENUMERATOR : TGuid = '{4D36E978-E325-11CE-BFC1-08002BE10318}';
  GUID_CLASS_COMPORT : TGuid = '{86E0D1E0-8089-11D0-9CE4-08003E301F73}';
var
  DevInfo       : HDEVINFO;
  DevInfoData   : PSP_DEVINFO_DATA;
  devData       : SP_DEVICE_INTERFACE_DATA;
  devDetailData : PSP_DEVICE_INTERFACE_DETAIL_DATA;
  Size          : DWORD;
  err, n        : integer;
  res           : boolean;
  s             : string;
  data          : PBYTE;
begin
  DevInfo := SetupDiGetClassDevs(@GUID_CLASS_COMPORT, nil, 0,
                                 DIGCF_PRESENT OR DIGCF_DEVICEINTERFACE);
  if DevInfo=HDEVINFO(INVALID_HANDLE_VALUE) then Exit;
  try
    n:=0;
    getmem(DevInfoData, sizeof(SP_DEVINFO_DATA));
    DevInfoData.cbSize := sizeof(SP_DEVINFO_DATA);
    while SetupDiEnumDeviceInfo(DevInfo,
                                n,
                                DevInfoData) do begin
         err := getlasterror;
         Size := 0;
         res := SetupDiGetDeviceRegistryProperty(DevInfo,
                                                 DevInfoData,
                                                 SPDRP_FRIENDLYNAME,
                                                 nil,
                                                 nil,
                                                 0,
                                                 @Size);
         getmem(data, Size);
         res := SetupDiGetDeviceRegistryProperty(DevInfo,
                                                 DevInfoData,
                                                 SPDRP_FRIENDLYNAME,
                                                 nil,
                                                 data,
                                                 Size,
                                                 nil);
         err := getlasterror;
         s := pchar(data);
         List.Add(s);
         Inc(n);
       end;
  finally
    SetupDiDestroyDeviceInfoList(DevInfo);
  end;
end;


procedure TFormPort.CreateListComPort(Sender: TObject);
var
  ts      : TStrings;
  i, ii, n   : integer;
  s : string;
begin

   ts := TStringList.Create;

   EnumComPorts(ts);

   ComboBox1.Items.Assign(ts);

   ts.Free;

   ComboBox1.ItemIndex := 0;

   if ComboBox1.Items.Count > 1 then begin
      for n := 0 to ComboBox1.Items.Count-1 do begin
         ComboBox1.ItemIndex := n;
         i := Pos('COM', ComboBox1.Text) + 3;
         if i = 0 then continue;
         s  := Copy(ComboBox1.Text, i, Length(ComboBox1.Text) + 1 - i);
         ii := Pos( ')', s ) - 1;
         if DiagIni.ReadInteger('Serial', 'com', 1) <>
             strtoint( copy( s, 1, ii ) ) then continue;
         break;
      end;
   end;

end;

procedure TFormPort.FormShow(Sender: TObject);
begin
   CreateListComPort(Self);
end;

procedure TFormPort.Button1Click(Sender: TObject);
var
   n, i, ii : integer;
   s : string;
begin
   i  := Pos('COM', ComboBox1.Text) + 3;
   s  := Copy(ComboBox1.Text, i, Length(ComboBox1.Text) + 1 - i);
   ii := Pos( ')', s ) - 1;
   n :=  strtoint( copy( s, 1, ii ) );
   DiagIni.WriteInteger('Serial', 'com', n);
   FormPort.Close;
end;

procedure TFormPort.Button2Click(Sender: TObject);
begin
   FormPort.Close;
end;


end.
