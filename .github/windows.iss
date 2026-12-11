[Setup]
AppName=OpenVR Advanced Settings
AppVersion={#Version}
DefaultDirName={localappdata}\Programs\OpenVR Advanced Settings
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputBaseFilename=AdvancedSettings-{#Version}-Windows-x64-Setup
UninstallDisplayIcon={app}\AdvancedSettings.exe
[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
[Icons]
Name: "{userprograms}\OpenVR Advanced Settings"; Filename: "{app}\AdvancedSettings.exe"; WorkingDir: "{app}"
