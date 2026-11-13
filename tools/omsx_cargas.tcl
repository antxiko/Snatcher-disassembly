# omsx_cargas.tcl - apunta cada lectura de fichero del cargador (0xC399: A=fichero
# de la tabla 0xC6CC, HL=desplazamiento, DE=destino, BC=bytes) con quien la pide (la
# pila), los bancos del cartucho de sonido (0xDB05-0xDB08) y el tiempo emulado.
# CARGAS_SALIDA fichero de texto; CARGAS_SEG segundos emulados
# CARGAS_TECLAS "t fila bit ..." (pulsa 0,4 s); CARGAS_FOTOS "t ..."; CARGAS_VRAM fichero
# CARGAS_DISCOS "t n ..." cambia la disquetera A al disco n en el segundo t
set ::f [open $::env(CARGAS_SALIDA) w]
set throttle off
proc w16 {a} { expr {[debug read memory $a] | ([debug read memory [expr {$a+1}]] << 8)} }
proc apunta {donde} {
    set sp [reg sp]
    set b ""
    foreach p {0xDB05 0xDB06 0xDB07 0xDB08} { append b [format " %02X" [debug read memory $p]] }
    puts $::f [format "%s t=%.3f A=%02X BC=%04X DE=%04X HL=%04X pila=%04X,%04X,%04X bancos=%s" \
        $donde [machine_info time] [reg a] [reg bc] [reg de] [reg hl] [w16 $sp] [w16 [expr {$sp+2}]] [w16 [expr {$sp+4}]] $b]
    flush $::f
}
debug set_bp 0xC399 {[debug read memory 0xC399] == 0xF3} { apunta CARGA }
debug set_bp 0xC301 {[debug read memory 0xC301] == 0xF3} { apunta DISCO }
if {[info exists ::env(CARGAS_TECLAS)]} {
    foreach {t fila bit} $::env(CARGAS_TECLAS) {
        set mk [expr {1 << $bit}]
        after time $t "keymatrixdown $fila $mk; puts \$::f {TECLA $t $fila $bit}; after time 0.4 {keymatrixup $fila $mk}"
    }
}
if {[info exists ::env(CARGAS_DISCOS)]} {
    foreach {t n} $::env(CARGAS_DISCOS) {
        after time $t "diska work/run/snatcher$n.dsk; puts \$::f {CAMBIO $t disco $n}"
    }
}
if {[info exists ::env(CARGAS_FOTOS)]} {
    foreach t $::env(CARGAS_FOTOS) { after time $t "screenshot -raw -prefix $::env(CARGAS_SALIDA)_t$t" }
}
after time $::env(CARGAS_SEG) {
    if {[info exists ::env(CARGAS_VRAM)] && $::env(CARGAS_VRAM) ne ""} {
        set g [open $::env(CARGAS_VRAM) wb]
        puts -nonewline $g [debug read_block VRAM 0 0x20000]
        puts -nonewline $g [debug read_block {VDP palette} 0 32]
        close $g
    }
    screenshot -raw -prefix $::env(CARGAS_SALIDA)
    close $::f; exit
}
