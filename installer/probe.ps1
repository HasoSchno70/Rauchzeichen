# Prueft einen fertigen Installer: still in einen eigenen Ordner installieren,
# das Programm ohne fremdes GTK im Suchweg starten, alles wieder entfernen.
#
#     installer/probe.ps1 -Setup installer\output\Rauchzeichen-Setup-1.0.1.exe
param([Parameter(Mandatory)][string]$Setup)
$ErrorActionPreference = 'Stop'
$name = 'rauchzeichen-probe-' + [IO.Path]::GetRandomFileName()
$ort = Join-Path ([IO.Path]::GetTempPath()) $name
$ziel = "$ort\programm"
New-Item -ItemType Directory $ort | Out-Null

function Starten([string[]]$argumente) {
    $i = New-Object Diagnostics.ProcessStartInfo "$ziel\Rauchzeichen.exe"
    $i.Arguments = $argumente -join ' '
    $i.UseShellExecute = $false
    $i.RedirectStandardOutput = $true
    $i.StandardOutputEncoding = [Text.Encoding]::UTF8
    $i.EnvironmentVariables['PATH'] = "$env:SystemRoot\System32;$env:SystemRoot"
    $i.EnvironmentVariables['RAUCHZEICHEN_HINTEN'] = '1'
    $i.EnvironmentVariables['RAUCHZEICHEN_RUHE_MS'] = '300'
    $i.EnvironmentVariables['RAUCHZEICHEN_DATEN'] = "$ort\daten"
    # Die Pruefstimme des Moduls narrator statt des Modells (2,4 GB)
    $i.EnvironmentVariables['RAUCHZEICHEN_STIMME'] = 'test'
    $i.EnvironmentVariables['RAUCHZEICHEN_STIMME_QUELLE'] = 'http://127.0.0.1:9'
    $i.EnvironmentVariables['RAUCHZEICHEN_STUMM'] = '30'
    $i.EnvironmentVariables.Remove('DHRT_GTK_PATH')
    return [Diagnostics.Process]::Start($i)
}

$p = Start-Process (Resolve-Path $Setup) -ArgumentList '/VERYSILENT', '/CURRENTUSER', '/SUPPRESSMSGBOXES', '/NORESTART', "/DIR=`"$ziel`"" -PassThru -Wait
if ($p.ExitCode -ne 0) { throw "Der Installer endet mit $($p.ExitCode)" }
$symbol = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Rauchzeichen.lnk'
try {
    if (-not (Test-Path $symbol)) { throw "Auf dem Desktop liegt keine Verknuepfung ($symbol)" }
    'Desktop: Verknuepfung da'

    # 1. Die Selbstprobe: tippt, sichert, sucht und endet
    $p = Starten '--probe'
    $aus = $p.StandardOutput.ReadToEnd()
    $p.WaitForExit()
    if ($p.ExitCode -ne 0 -or $aus -notmatch '(?m)^Start: ') { throw "Die Selbstprobe scheitert ($($p.ExitCode)): $aus" }
    "Selbstprobe: $(($aus -split "`n").Count) Zeilen"

    # 2. Das Hoerbuch: startet das Sprechprogramm (narrator\narrator_engine.exe)?
    $p = Starten '--probe-hoerstimme'
    $aus = $p.StandardOutput.ReadToEnd()
    $p.WaitForExit()
    if ($aus -notmatch '(?m)^\s+02 Am Fluss\.wav: 24000 Hz') { throw "Das Hoerbuch mit der Pruefstimme scheitert ($($p.ExitCode)): $aus" }
    'Hoerbuch: gesprochen'

    # 3. Woher kommt GTK, und sind die Sinnbilder da? Der Bildlader fuer SVG
    #    wird nur geladen, wenn GTK welche gefunden hat.
    $p = Starten @()
    Start-Sleep 8
    $p.Refresh()
    if ($p.HasExited) { throw "Das Programm endet von selbst ($($p.ExitCode))" }
    $teile = $p.Modules | ForEach-Object FileName
    $p.Kill()
    $fremd = $teile | Where-Object { $_ -notlike "$env:SystemRoot\*" -and $_ -notlike "*\$name\programm\*" }
    if (-not ($teile -like '*\gtk3\bin\libgtk-3-0.dll')) { throw 'GTK ist nicht das mitgelieferte' }
    if (-not ($teile -like '*loaders*svg*')) { throw 'Der Bildlader fuer SVG ist nicht geladen -- die Sinnbilder fehlen' }
    if ($fremd) { throw "Fremde Teile geladen: $($fremd -join ', ')" }
    "GTK und Sinnbilder: aus dem Programmordner"
} finally {
    $p = Start-Process "$ziel\unins000.exe" -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru -Wait
    Start-Sleep 3
}
if (Test-Path $ziel) { throw "Nach dem Entfernen ist $ziel noch da" }
if (Test-Path $symbol) { throw "Nach dem Entfernen liegt $symbol noch auf dem Desktop" }
'Entfernt: ja'
