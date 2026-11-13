# lanza_graba.ps1 -salida work/apertura.bin [-seg 900]
param([string]$salida, [string]$seg = "900", [string]$maquina = "Sony_HB-F900")
$env:GRABA_SALIDA = $salida
$env:GRABA_SEG = $seg
$args_ = @("-machine", $maquina, "-ext", "Konami_Snatcher_Sound_Cartridge", "-diska", "work/run/snatcher1.dsk", "-script", "tools/omsx_graba.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
