; Inno-Setup-Skript fuer Rauchzeichen; installer\bauen.dh ruft es auf:
;   ISCC.exe /DFassung=1.0.1 /DStufe=<fertiger Programmordner> rauchzeichen.iss
;
; Fuer den angemeldeten Nutzer oder fuer alle (der Installer fragt), samt
; Startmenue und Projektdateien (.rauch). .md und .txt nimmt Rauchzeichen
; keinem anderen Programm weg, es steht dort nur unter "Oeffnen mit".
; Texte und Einstellungen des Nutzers bleiben beim Entfernen liegen.

#ifndef Fassung
  #error Fassung fehlt -- ueber installer\bauen.dh bauen
#endif

[Setup]
AppId={{B0E4A7C2-6D1F-4E85-9C37-58A2F1D90E6B}
AppName=Rauchzeichen
AppVersion={#Fassung}
AppVerName=Rauchzeichen {#Fassung}
AppPublisher=Hans Schnorrenberger
AppPublisherURL=https://github.com/HasoSchno70/Rauchzeichen
AppSupportURL=https://github.com/HasoSchno70/Rauchzeichen/issues
VersionInfoVersion={#Fassung}
DefaultDirName={autopf}\Rauchzeichen
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
SetupIconFile=rauchzeichen.ico
UninstallDisplayIcon={app}\Rauchzeichen.exe
ChangesAssociations=yes

[Languages]
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
de.Schreiben=Schreiben, vom Brief bis zum Buch
en.Schreiben=Writing, from a letter to a book
de.Projekt=Rauchzeichen-Projekt
en.Projekt=Rauchzeichen project
de.Verknuepfen=Projekte (.rauch) mit Rauchzeichen öffnen
en.Verknuepfen=Open projects (.rauch) with Rauchzeichen

[Tasks]
; Bis 1.0 hiess die Aufgabe "desktop" und war abgewaehlt. Inno merkt sich die
; Auswahl unter dem Namen -- nur ein neuer Name ist auch beim Erneuern an.
Name: "schreibtisch"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"
Name: "projekte"; Description: "{cm:Verknuepfen}"

[InstallDelete]
; Beim Erneuern: keine Reste eines frueheren GTK neben dem neuen
Type: filesandordirs; Name: "{app}\gtk3"

[Files]
Source: "{#Stufe}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Rauchzeichen"; Filename: "{app}\Rauchzeichen.exe"; Comment: "{cm:Schreiben}"; WorkingDir: "{userdocs}"
Name: "{autodesktop}\Rauchzeichen"; Filename: "{app}\Rauchzeichen.exe"; Comment: "{cm:Schreiben}"; WorkingDir: "{userdocs}"; Tasks: schreibtisch

[Registry]
Root: HKA; Subkey: "Software\Classes\.rauch"; ValueType: string; ValueName: ""; ValueData: "Rauchzeichen.Projekt"; Flags: uninsdeletevalue uninsdeletekeyifempty; Tasks: projekte
Root: HKA; Subkey: "Software\Classes\Rauchzeichen.Projekt"; ValueType: string; ValueName: ""; ValueData: "{cm:Projekt}"; Flags: uninsdeletekey; Tasks: projekte
Root: HKA; Subkey: "Software\Classes\Rauchzeichen.Projekt\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\Rauchzeichen.exe,0"; Tasks: projekte
Root: HKA; Subkey: "Software\Classes\Rauchzeichen.Projekt\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Rauchzeichen.exe"" ""%1"""; Tasks: projekte
Root: HKA; Subkey: "Software\Classes\Applications\Rauchzeichen.exe"; ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Rauchzeichen"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Rauchzeichen.exe\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Rauchzeichen.exe"" ""%1"""
Root: HKA; Subkey: "Software\Classes\Applications\Rauchzeichen.exe\SupportedTypes"; ValueType: string; ValueName: ".md"; ValueData: ""
Root: HKA; Subkey: "Software\Classes\Applications\Rauchzeichen.exe\SupportedTypes"; ValueType: string; ValueName: ".markdown"; ValueData: ""
Root: HKA; Subkey: "Software\Classes\Applications\Rauchzeichen.exe\SupportedTypes"; ValueType: string; ValueName: ".txt"; ValueData: ""

[Run]
Filename: "{app}\Rauchzeichen.exe"; Description: "{cm:LaunchProgram,Rauchzeichen}"; Flags: nowait postinstall skipifsilent
