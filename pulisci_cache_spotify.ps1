$appdataScripts = "$env:APPDATA\Scripts"
$destinazionePs1 = "$appdataScripts\pulizia_spotify.ps1"
$startupDir = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$destinazioneVbs = "$startupDir\pulizia_spotify.vbs"

Add-Type -AssemblyName System.Windows.Forms

# --- AUTOINSTALLAZIONE ---
if (-not (Test-Path $destinazioneVbs)) {
    try {
        New-Item -ItemType Directory -Force -Path $appdataScripts | Out-Null
        Copy-Item $MyInvocation.MyCommand.Path $destinazionePs1 -Force

        $vbsContent = @"
Dim ps1
ps1 = "%APPDATA%\Scripts\pulizia_spotify.ps1"
Set shell = CreateObject("WScript.Shell")
shell.Run "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & shell.ExpandEnvironmentStrings(ps1) & """", 0, False
"@
        $vbsContent | Out-File -FilePath $destinazioneVbs -Encoding ASCII

        [System.Windows.Forms.MessageBox]::Show(
            "Installazione completata!`nLo script viene eseguito automaticamente ad ogni avvio.",
            "Pulizia Spotify - Installazione",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
    }
    catch {
        [System.Windows.Forms.MessageBox]::Show(
            "Errore durante l'installazione:`n$($_.Exception.Message)",
            "Pulizia Spotify - Errore",
            [System.Windows.Forms.MessageBoxButtons]::OK,
            [System.Windows.Forms.MessageBoxIcon]::Error) | Out-Null
        exit
    }
}

# --- PULIZIA ---
$cachePath = "$env:LOCALAPPDATA\Spotify\Data"
$spotifyExe = "$env:APPDATA\Spotify\Spotify.exe"
$sogliaGB = 5

if (-not (Test-Path $cachePath)) {
    $cachePath = "$env:LOCALAPPDATA\Spotify\Storage"
    if (-not (Test-Path $cachePath)) { exit }
}

$size = (Get-ChildItem $cachePath -Recurse -ErrorAction SilentlyContinue | 
         Measure-Object -Property Length -Sum).Sum / 1GB

if ($size -lt $sogliaGB) { exit }

Start-Sleep -Seconds 30

$wasRunning = $false
if (Get-Process -Name "Spotify" -ErrorAction SilentlyContinue) {
    $wasRunning = $true
    Stop-Process -Name "Spotify" -Force
    Start-Sleep -Seconds 2
}

Remove-Item "$cachePath\*" -Recurse -Force

if ($wasRunning -and (Test-Path $spotifyExe)) {
    Start-Sleep -Seconds 2
    Start-Process $spotifyExe
}

[System.Windows.Forms.MessageBox]::Show(
    "Cache Spotify pulita!`n$([math]::Round($size, 2)) GB liberati.",
    "Pulizia Spotify",
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null