; Instalador do Windows (Inno Setup). Gerado pelo GitHub Actions: veja .github/workflows/build.yml
#define AppName "ElectraCad"
#define AppVersion "2.1"
[Setup]
AppId={{B3C0E1A2-7A55-4E0B-9E2C-0ECA00000001}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=ElectraCad
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
OutputDir=..\saida
OutputBaseFilename=ElectraCad_Setup
SetupIconFile=..\assets\ElectraCad.ico
UninstallDisplayIcon={app}\ElectraCad.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
[Tasks]
Name: "desktopicon"; Description: "Criar atalho na área de trabalho"; Flags: unchecked
Name: "assoc"; Description: "Abrir arquivos .dxf e .dwg com o ElectraCad"; Flags: unchecked
[Files]
Source: "..\dist\ElectraCad\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion
[Icons]
Name: "{group}\ElectraCad"; Filename: "{app}\ElectraCad.exe"
Name: "{autodesktop}\ElectraCad"; Filename: "{app}\ElectraCad.exe"; Tasks: desktopicon
[Registry]
Root: HKA; Subkey: "Software\Classes\.dxf\OpenWithProgids"; ValueType: string; ValueName: "ElectraCad.cad"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKA; Subkey: "Software\Classes\.dwg\OpenWithProgids"; ValueType: string; ValueName: "ElectraCad.cad"; ValueData: ""; Flags: uninsdeletevalue; Tasks: assoc
Root: HKA; Subkey: "Software\Classes\ElectraCad.cad"; ValueType: string; ValueData: "Desenho CAD (ElectraCad)"; Flags: uninsdeletekey; Tasks: assoc
Root: HKA; Subkey: "Software\Classes\ElectraCad.cad\shell\open\command"; ValueType: string; ValueData: """{app}\ElectraCad.exe"" ""%1"""; Tasks: assoc
[Run]
Filename: "{app}\ElectraCad.exe"; Description: "Abrir o ElectraCad"; Flags: nowait postinstall skipifsilent
