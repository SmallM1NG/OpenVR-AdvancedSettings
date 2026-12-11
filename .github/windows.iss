#define Builder GetEnv("GITHUB_ACTOR")
#define BuilderRepo GetEnv("GITHUB_SERVER_URL") + "/" + GetEnv("GITHUB_REPOSITORY")
#define Upstream "https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings"
[Setup]
DisableDirPage=no
DisableWelcomePage=no
LicenseFile=..\LICENSE
AppPublisherURL={#Upstream}
SetupArchitecture=x64
AppName=OpenVR Advanced Settings
AppVersion={#Version}
DefaultDirName={localappdata}\Programs\OpenVR Advanced Settings
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputBaseFilename=AdvancedSettings-{#Version}-Windows-x64-Setup
UninstallDisplayIcon={app}\AdvancedSettings.exe
[Files]
Source: "{#Payload}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
[Messages]
WelcomeLabel2=Original repository:%n{#Upstream}%n%nBuilder: {#Builder}%nBuilder repository:%n{#BuilderRepo}%n%nClick Next to continue.
[Tasks]
Name: startmenu; Description: "Create a Start menu shortcut"
Name: desktop; Description: "Create a desktop shortcut"; Flags: unchecked
[Icons]
Name: "{userprograms}\OpenVR Advanced Settings"; Filename: "{app}\AdvancedSettings.exe"; WorkingDir: "{app}"; Tasks: startmenu
Name: "{userdesktop}\OpenVR Advanced Settings"; Filename: "{app}\AdvancedSettings.exe"; WorkingDir: "{app}"; Tasks: desktop
