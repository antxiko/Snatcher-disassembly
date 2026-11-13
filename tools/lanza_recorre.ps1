# lanza_recorre.ps1 -salida work/run/x.txt -seg 600 -cada 3
param([string]$salida, [string]$seg = "600", [string]$cada = "3", [string]$maquina = "Sony_HB-F900")
$env:RECORRE_SALIDA = $salida
$env:RECORRE_SEG = $seg
$env:RECORRE_CADA = $cada
$args_ = @("-machine", $maquina, "-ext", "Konami_Snatcher_Sound_Cartridge", "-diska", "work/run/snatcher1.dsk", "-script", "tools/omsx_recorre.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
