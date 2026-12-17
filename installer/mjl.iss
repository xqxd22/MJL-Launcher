; Inno Setup script. The workflow passes:
;   /DAppVersion=1.2.0  /DImpl=java  /DSourceDir=<folder with the built app>
#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef Impl
  #define Impl "app"
#endif
#ifndef SourceDir
  #error SourceDir is required
#endif
#define AppName "MJL Launcher"
#define AppExe "MJLLauncher.exe"

[Setup]
AppId={{6F3A2C1E-8B47-4D95-A0C3-5E7B91D24F08}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=xqxd22
AppPublisherURL=https://mjllauncher.kouereck.workers.dev/
AppSupportURL=https://discord.gg/9NZxGGnGcH
DefaultDirName={autopf}\MJL Launcher
DefaultGroupName=MJL Launcher
DisableProgramGroupPage=yes
OutputDir=..\out
OutputBaseFilename=MJL-Launcher-{#Impl}-{#AppVersion}-Setup
SetupIconFile=..\assets\mjl.ico
UninstallDisplayIcon={app}\{#AppExe}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequiredOverridesAllowed=dialog
ShowLanguageDialog=auto
UsePreviousLanguage=no

; The installer opens in the user's Windows language when it is listed here,
; and otherwise asks which language to use.
[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "german"; MessagesFile: "compiler:Languages\German.isl"
Name: "french"; MessagesFile: "compiler:Languages\French.isl"
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "italian"; MessagesFile: "compiler:Languages\Italian.isl"
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "dutch"; MessagesFile: "compiler:Languages\Dutch.isl"
Name: "polish"; MessagesFile: "compiler:Languages\Polish.isl"
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "ukrainian"; MessagesFile: "compiler:Languages\Ukrainian.isl"
Name: "turkish"; MessagesFile: "compiler:Languages\Turkish.isl"
Name: "japanese"; MessagesFile: "compiler:Languages\Japanese.isl"
Name: "korean"; MessagesFile: "compiler:Languages\Korean.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\MJL Launcher"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\MJL Launcher"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
