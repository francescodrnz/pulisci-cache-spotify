# Pulizia Cache Spotify

Script PowerShell che pulisce automaticamente la cache di Spotify ad ogni avvio di Windows, quando supera una soglia configurabile.

## Problema

Spotify con audio lossless genera gigabyte di cache che occupano spazio prezioso sul disco. Questo script risolve il problema in modo completamente automatico e silenzioso.

## Come funziona

Ad ogni login a Windows, lo script controlla la dimensione della cache di Spotify. Se supera la soglia configurata (default: 5GB), chiude Spotify, pulisce la cache e lo riapre. L'utente riceve un popup di notifica con i GB liberati.

## Installazione

1. Scarica `pulizia_spotify.ps1`
2. Tasto destro sul file → **Esegui con PowerShell**
3. Fatto. Lo script si installa da solo e gira ad ogni avvio

Lo script crea automaticamente:
- `%APPDATA%\Scripts\pulizia_spotify.ps1` — la logica di pulizia
- `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\pulizia_spotify.vbs` — il lanciatore automatico

## Configurazione

Apri `%APPDATA%\Scripts\pulizia_spotify.ps1` e modifica la riga:

```powershell
$sogliaGB = 5
```

Cambia `5` con il valore in GB che preferisci.

## Requisiti

- Windows 10 / 11
- Spotify installato (versione desktop)
- PowerShell 5.1 o superiore (incluso di default in Windows)

## Disinstallazione

Elimina questi due file:
- `%APPDATA%\Scripts\pulizia_spotify.ps1`
- `%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\pulizia_spotify.vbs`

## Note

La cache di Spotify si trova in `%LOCALAPPDATA%\Spotify\Storage`. Lo script non tocca nient'altro.