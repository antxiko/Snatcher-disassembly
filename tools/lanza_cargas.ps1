# lanza_cargas.ps1 -salida work/cargas.txt -seg 120 [-maquina Sony_HB-F900] [-teclas "t fila bit ..."] [-fotos "t ..."] [-discos "t n ..."] [-vram f]
param([string]$salida, [string]$seg = "120", [string]$maquina = "Sony_HB-F900", [string]$teclas = "", [string]$fotos = "", [string]$discos = "", [string]$vram = "")
$env:CARGAS_VRAM = $vram
$env:CARGAS_TECLAS = $teclas
$env:CARGAS_FOTOS = $fotos
$env:CARGAS_DISCOS = $discos
$env:CARGAS_SALIDA = $salida
$env:CARGAS_SEG = $seg
$args_ = @("-machine", $maquina, "-ext", "Konami_Snatcher_Sound_Cartridge", "-diska", "work/run/snatcher1.dsk", "-script", "tools/omsx_cargas.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -WorkingDirectory (Get-Location) -Wait -WindowStyle Minimized
