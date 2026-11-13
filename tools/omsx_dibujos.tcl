# omsx_dibujos.tcl - EL JUEGO PINTA CADA DIBUJO: del titulo a la primera escena con menu del disco 2
# (0x0DAE, dibujo 0x02AE) como tools/omsx_recorre.tcl, y alli, para cada (disco, posicion) de
# DIBUJOS_LISTA: mete ese disco, 0xB700/0xB701 = disco y 0xB536 = posicion (lo que hace la orden
# 0x65 del guion: f05 0x4E0E), espera a que el motor lo cargue (0xB538 = posicion) y unos
# segundos, y vuelca VRAM + paleta, registros del VDP y las variables (bancos 2-3 del cartucho).
# DIBUJOS_SALIDA carpeta; DIBUJOS_ESPERA segundos tras cargar.
set throttle off
set ::RAM "Konami Snatcher SCC+ Cartridge RAM"
proc cart {a} { expr {$a - 0x8000 + 0x4000} }
proc w16 {a} { expr {[debug read $::RAM [cart $a]] | ([debug read $::RAM [expr {[cart $a]+1}]] << 8)} }
proc pon16 {a v} { debug write $::RAM [cart $a] [expr {$v & 0xFF}]; debug write $::RAM [expr {[cart $a]+1}] [expr {$v >> 8}] }
set ::f [open $::env(DIBUJOS_SALIDA)/registro.txt w]
set ::lista $::env(DIBUJOS_LISTA)
set ::fase 0
set ::metido 0
proc apunta {txt} { puts $::f [format "t=%.2f %s" [machine_info time] $txt]; flush $::f }
proc pulsa {fila bit} {
    set mk [expr {1 << $bit}]
    keymatrixdown $fila $mk
    after time 0.15 "keymatrixup $fila $mk"
}
proc mete {q} {
    if {$q != $::metido} { diska work/run/snatcher[expr {$q+1}].dsk; set ::metido $q; apunta "DISCO [expr {$q+1}]" }
}
proc espacios {} { if {$::fase == 2} { pulsa 8 0; after time 3 espacios } }
proc llega {} {
    set e [w16 0xB528]; set d [w16 0xB538]
    if {$::fase == 0 && $e == 0x0D52} { set ::fase 1; after time 2 {pulsa 8 0} }
    if {$::fase == 1 && $e == 0x0D9C} { set ::fase 2; after time 2 {pulsa 0 1}; after time 4 espacios }
    if {$::fase == 2} {
        set q [debug read $::RAM [cart 0xB700]]
        if {$q < 3} { mete $q }
        if {$e == 0x0DAE && $d == 0x02AE} { set ::fase 3; apunta "LLEGADO"; after time 15 siguiente; return }
    }
    after time 0.1 llega
}
proc siguiente {} {
    if {[llength $::lista] == 0} { apunta FIN; close $::f; exit }
    set ::d [lindex $::lista 0]; set ::p [lindex $::lista 1]; set ::lista [lrange $::lista 2 end]
    mete $::d
    debug write $::RAM [cart 0xB700] $::d
    debug write $::RAM [cart 0xB701] $::d
    set ::dib0 [w16 0xB538]
    if {$::env(DIBUJOS_MODO) eq "escena"} { pon16 0xB540 $::p } else { pon16 0xB536 $::p }
    set ::limite [expr {[machine_info time] + 60}]
    set ::visto 0
    after time 0.1 espera
}
# dibujo: espera a que 0xB538 sea el pedido. escena: a que 0xB528 sea la pedida y luego a que
# cambie el dibujo (o 20 s sin cambio), y unos segundos mas
proc espera {} {
    if {$::env(DIBUJOS_MODO) eq "escena"} {
        if {!$::visto && [w16 0xB528] == $::p} { set ::visto 1; set ::limite [expr {[machine_info time] + 20}] }
        if {$::visto} { set ::fin [expr {[machine_info time] + 45}]; set ::ultima ""; set ::quietas 0; after time 1 quieta; return }
        if {!$::visto && [machine_info time] > $::limite} { apunta [format "FALLO %d %04X" $::d $::p]; siguiente; return }
        after time 0.1 espera
        return
    }
    if {[w16 0xB538] == $::p} { after time $::env(DIBUJOS_ESPERA) vuelca; return }
    if {[machine_info time] > $::limite} { apunta [format "FALLO %d %04X" $::d $::p]; siguiente; return }
    after time 0.1 espera
}
# la pantalla quieta: la pagina 0 igual dos segundos seguidos y ningun dibujo pendiente (0xB536 = 0)
proc quieta {} {
    set v [debug read_block VRAM 0 0xD400]
    if {$v eq $::ultima && [w16 0xB536] == 0} { incr ::quietas } else { set ::quietas 0 }
    set ::ultima $v
    if {$::quietas >= 2 || [machine_info time] > $::fin} { vuelca; return }
    after time 1 quieta
}
proc vuelca {} {
    set n [format "%s/d%d_%04X" $::env(DIBUJOS_SALIDA) [expr {$::d+1}] $::p]
    set g [open $n.vram wb]; puts -nonewline $g [debug read_block VRAM 0 0x20000]; puts -nonewline $g [debug read_block {VDP palette} 0 32]; close $g
    set g [open $n.regs wb]; puts -nonewline $g [debug read_block {VDP regs} 0 64]; close $g
    set g [open $n.var wb]; puts -nonewline $g [debug read_block $::RAM 0x4000 0x4000]; close $g
    apunta [format "HECHO %d %04X escena=%04X dibujo=%04X" $::d $::p [w16 0xB528] [w16 0xB538]]
    siguiente
}
after time 1 llega
after time 20000 { apunta TIEMPO; close $::f; exit }
