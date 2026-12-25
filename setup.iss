[Setup]
AppName=AI Dieu Khien May
AppVersion=1.0
DefaultDirName={code:Dir}
DisableDirPage=no
PrivilegesRequired=lowest
OutputBaseFilename=AI_DieuKhien_CaiDat
Compression=lzma2
CloseApplications=yes

[Files]
Source: "dist\AI_DieuKhien\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{userdesktop}\AI Dieu Khien May"; Filename: "{app}\AI_DieuKhien.exe"
Name: "{userprograms}\AI Dieu Khien May"; Filename: "{app}\AI_DieuKhien.exe"
Name: "{userprograms}\AI Dieu Khien May (dien thoai)"; Filename: "{app}\AI_DieuKhien.exe"; Parameters: "--dienthoai"

[Run]
Filename: "{app}\AI_DieuKhien.exe"; Description: "Mo ung dung"; Flags: postinstall nowait

[Code]
function Dir(Param: String): String;
begin
  if DirExists('D:\') then Result := 'D:\AI_DieuKhien'
  else Result := ExpandConstant('{localappdata}\AI_DieuKhien');
end;
