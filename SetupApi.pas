unit SetupAPI;

interface

uses
  Windows;

const
  DIGCF_PRESENT         = $00000002;
  DIGCF_ALLCLASSES      = $00000004;
  DIGCF_DEVICEINTERFACE = $00000010;
  SPDRP_DEVICEDESC      = 0;
  SPDRP_FRIENDLYNAME    = $0000000C;
  SPDRP_ENUMERATOR_NAME = $00000016;
  SPDRP_HARDWAREID      = $00000001;
  SPDRP_LOCATION_INFORMATION = $0000000D; //не заработало
  SPDRP_LOWERFILTERS    = $00000012; //не заработало
  SPDRP_PHYSICAL_DEVICE_OBJECT_NAME = $0000000E;
  SPDRP_SERVICE         = $00000004;
  SPDRP_UI_NUMBER_DESC_FORMAT = $0000001D; //не заработало
  SPDRP_UPPERFILTERS    = $00000011;
  SPDRP_ADDRESS         = $0000001C; //не заработало
  SPDRP_CLASS           = $00000007;

  DIF_PROPERTYCHANGE = 18;

  DICS_ENABLE = 1;
  DICS_FLAG_GLOBAL = 1;
  DICS_DISABLE = 2;

type

  HDEVINFO = pointer;
  lptr = ^DWORD;

  DI_FUNCTION = pointer;

  PSP_DEVINFO_DATA = ^SP_DEVINFO_DATA;
  SP_DEVINFO_DATA = record
    cbSize: DWORD;
    ClassGuid: TGUID;
    DevInst: DWORD;
    Reserved: DWORD;
  end;

  PSP_CLASSINSTALL_HEADER = ^SP_CLASSINSTALL_HEADER;
  SP_CLASSINSTALL_HEADER = record
    cbSize: DWORD;
    InstallFunction: DI_FUNCTION; { (DIF code) }
  end;

  PSP_PROPCHANGE_PARAMS = ^SP_PROPCHANGE_PARAMS;
  SP_PROPCHANGE_PARAMS = record
    ClassInstallHeader: SP_CLASSINSTALL_HEADER;
    StateChange: DWORD;
    Scope: DWORD;
    HwProfile: DWORD;
  end;

  PSP_CLASSIMAGELIST_DATA = ^SP_CLASSIMAGELIST_DATA;
  SP_CLASSIMAGELIST_DATA = record
    cbSize: DWORD;
    ImageList: HWND;
    Reserved: DWORD;
  end;


//
// Device interface information structure (references a device
// interface that is associated with the device information
// element that owns it).
//
  PSP_DEVICE_INTERFACE_DATA = ^SP_DEVICE_INTERFACE_DATA;
  SP_DEVICE_INTERFACE_DATA = record
    cbSize: DWORD;
    ClassGuid: TGUID;
    Flags: DWORD;
    Reserved: DWORD;
  end;

  PSP_DEVICE_INTERFACE_DETAIL_DATA=^SP_DEVICE_INTERFACE_DETAIL_DATA;
  SP_DEVICE_INTERFACE_DETAIL_DATA = record
    cbSize : DWORD;
    DevicePath: Char;
  end;


//
// Flags for SP_DEVICE_INTERFACE_DATA.Flags field.
//
const
  SPINT_ACTIVE  = $00000001;
  SPINT_DEFAULT = $00000002;
  SPINT_REMOVED = $00000004;

 


function SetupDiGetClassDevs(
                             const ClassGuid: PGUID;
                             Enumerator: PChar;
                             hwndParent: HWND;
                             Flags: DWORD): HDEVINFO; stdcall;
  external 'Setupapi.dll' name 'SetupDiGetClassDevsA';

function SetupDiEnumDeviceInterfaces(
                                     DeviceInfoSet: HDEVINFO;
                                     DeviceInfoData: PSP_DEVINFO_DATA;
                                     const ClassGuid: PGUID;
                                     MemberIndex: DWORD;
                                     var DeviceInterfaceData: SP_DEVICE_INTERFACE_DATA): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiEnumDeviceInterfaces';

function SetupDiGetDeviceInterfaceDetail(
                                         DeviceInfoSet: HDEVINFO;
                                         DeviceInterfaceData: PSP_DEVICE_INTERFACE_DATA;
                                         DeviceInterfaceDetailData: PSP_DEVICE_INTERFACE_DETAIL_DATA;
                                         DeviceInterfaceDetailDataSize: DWORD;
                                         RequiredSize: lptr;
                                         DeviceInfoData: PSP_DEVINFO_DATA) : Boolean; stdcall;
  external 'SetupAPI.dll' name 'SetupDiGetDeviceInterfaceDetailA';

 function SetupDiEnumDeviceInfo(DeviceInfoSet: HDEVINFO; MemberIndex: DWORD;
  DeviceInfoData: PSP_DEVINFO_DATA): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiEnumDeviceInfo';

function SetupDiGetDeviceRegistryProperty(DeviceInfoSet: HDEVINFO;
  DeviceInfoData: PSP_DEVINFO_DATA; Propertys: DWORD; PropertyRegDataType: PWORD;
  PropertyBuffer: PByte; PropertyBufferSize: DWORD; RequiredSize: PWORD): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiGetDeviceRegistryPropertyA';

function SetupDiDestroyDeviceInfoList(DeviceInfoSet: HDEVINFO): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiDestroyDeviceInfoList';

function SetupDiClassNameFromGuid(ClassGuid: PGUID; ClassName: PChar;
  ClassNameSize: DWORD; RequiredSize: PDWORD): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiClassNameFromGuidA';

function SetupDiSetClassInstallParams(DeviceInfoSet: HDEVINFO ;
  DeviceInfoData: PSP_DEVINFO_DATA; ClassInstallParams: PSP_CLASSINSTALL_HEADER;
  ClassInstallParamsSize: DWORD): Boolean stdcall;
  external 'Setupapi.dll' name 'SetupDiSetClassInstallParamsA';

function SetupDiCallClassInstaller(InstallFunction: DI_FUNCTION;
  DeviceInfoSet: HDEVINFO; DeviceInfoData: PSP_DEVINFO_DATA): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiCallClassInstaller';

function SetupDiGetClassImageList(ClassImageListData: PSP_CLASSIMAGELIST_DATA): Boolean;
  stdcall; external 'Setupapi.dll' name 'SetupDiGetClassImageList';

function SetupDiDestroyClassImageList(ClassImageListData: PSP_CLASSIMAGELIST_DATA):
  Boolean; stdcall; external 'Setupapi.dll' name 'SetupDiDestroyClassImageList';

function SetupDiGetClassImageIndex(ClassImageListData: PSP_CLASSIMAGELIST_DATA;
  ClassGuid: PGUID; ImageIndex: PINT): Boolean; stdcall;
  external 'Setupapi.dll' name 'SetupDiGetClassImageIndex';

implementation

end.