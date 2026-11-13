# lanza_dibujos.ps1 -salida work/dibujos -lista "disco pos ..." [-espera 6]
param([string]$salida, [string]$lista, [string]$espera = "6", [string]$modo = "dibujo", [string]$maquina = "Sony_HB-F900")
New-Item -ItemType Directory -Force $salida | Out-Null
$env:DIBUJOS_SALIDA = $salida
$env:DIBUJOS_LISTA = $lista
$env:DIBUJOS_ESPERA = $espera
$env:DIBUJOS_MODO = $modo
$args_ = @("-machine", $maquina, "-ext", "Konami_Snatcher_Sound_Cartridge", "-diska", "work/run/snatcher1.dsk", "-script", "tools/omsx_dibujos.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
