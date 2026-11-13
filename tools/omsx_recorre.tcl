# omsx_recorre.tcl - del titulo a la partida (espacio en 0D52, "1" en 0D9C: sin registrar el nombre)
# y despues espacio cada RECORRE_CADA segundos; apunta cada cambio de escena (0xB528) y de
# dibujo (0xB538) con el tiempo. RECORRE_SALIDA fichero; RECORRE_SEG segundos emulados.
set throttle off
proc w16 {a} {
    set d "Konami Snatcher SCC+ Cartridge RAM"
    if {$a >= 0x8000 && $a < 0xC000} { set a [expr {$a - 0x8000 + 0x4000}] ; set m $d } else { set m memory }
    expr {[debug read $m $a] | ([debug read $m [expr {$a+1}]] << 8)}
}
set ::f [open $::env(RECORRE_SALIDA) w]
set ::antes ""
set ::fase 0
set ::metido 0
# el disco que pide el guion (0xB700: 0, 1, 2) se mete solo
proc disco {} {
    set q [debug read {Konami Snatcher SCC+ Cartridge RAM} [expr {0xB700-0x8000+0x4000}]]
    if {$q < 3 && $q != $::metido} {
        diska work/run/snatcher[expr {$q+1}].dsk
        set ::metido $q
        puts $::f [format "t=%.2f DISCO %d" [machine_info time] [expr {$q+1}]]
    }
}
proc pulsa {fila bit} {
    set mk [expr {1 << $bit}]
    keymatrixdown $fila $mk
    after time 0.15 "keymatrixup $fila $mk"
}
proc mira {} {
    set e [w16 0xB528]; set d [w16 0xB538]
    set ahora [format "%04X %04X" $e $d]
    if {$ahora ne $::antes} {
        puts $::f [format "t=%.2f escena=%04X dibujo=%04X disco=%d" [machine_info time] $e $d [debug read {Konami Snatcher SCC+ Cartridge RAM} [expr {0xB700-0x8000+0x4000}]]]
        flush $::f
        set ::antes $ahora
        if {$::fase == 0 && $e == 0x0D52} { after time 2 {pulsa 8 0}; set ::fase 1 }
        if {$::fase == 1 && $e == 0x0D9C} { after time 2 {pulsa 0 1}; set ::fase 2; after time 4 espacios }
    }
    disco
    after time 0.1 mira
}
proc espacios {} {
    pulsa 8 0
    after time $::env(RECORRE_CADA) espacios
}
after time 1 mira
after time $::env(RECORRE_SEG) { close $::f; exit }
