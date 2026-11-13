# lanza_estado.ps1 -salida work/run/x -pasos "dir valor espera fila bit ..." [-maquina Sony_HB-F900]
param([string]$salida, [string]$pasos = "", [string]$maquina = "Sony_HB-F900")
$env:ESTADO_SALIDA = $salida
$env:ESTADO_PASOS = $pasos
$args_ = @("-machine", $maquina, "-ext", "Konami_Snatcher_Sound_Cartridge", "-diska", "work/run/snatcher1.dsk", "-script", "tools/omsx_estado.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
