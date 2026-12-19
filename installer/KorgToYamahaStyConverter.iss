#define AppName "KorgToYamahaStyConverter"
#define AppVersion "1.0.0"
#define AppExeName "KorgToYamahaStyConverter.exe"

[Setup]
AppId={{B62F3A3A-7A10-4A1E-920E-6D3A3BD4A11A}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=KorgToYamahaStyConverter
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\{#AppExeName}
OutputDir=..\publish
OutputBaseFilename=KorgToYamahaStyConverter-Inno-Setup
SetupIconFile=..\src\KorgToYamahaStyConverter.Wpf\app-icon.ico
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
WizardStyle=modern dynamic

[Languages]
Name: "portuguesebrazil"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Files]
Source: "..\publish\wpf-win-x64\KorgToYamahaStyConverter.Wpf.exe"; DestDir: "{app}"; DestName: "{#AppExeName}"; Flags: ignoreversion
Source: "..\installer\assets\windowsdesktop-runtime-8.0.22-win-x64.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Icons]
Name: "{autoprograms}\{#AppName}\{#AppName}"; Filename: "{app}\{#AppExeName}"; IconFilename: "{app}\{#AppExeName}"
Name: "{autoprograms}\{#AppName}\Desinstalar"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"

[Run]
Filename: "{tmp}\windowsdesktop-runtime-8.0.22-win-x64.exe"; Parameters: "/quiet /norestart"; StatusMsg: "Instalando o Microsoft .NET 8 Desktop Runtime..."; Flags: waituntilterminated runhidden
Filename: "{app}\{#AppExeName}"; Description: "Abrir o aplicativo"; Flags: postinstall skipifsilent nowait
