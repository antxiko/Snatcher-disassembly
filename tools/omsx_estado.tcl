# omsx_estado.tcl - guion por ESTADO: cada paso espera a que la palabra de una direccion valga
# algo, deja pasar unos segundos y pulsa una tecla (o vuelca). Al final vuelca VRAM, paleta, la
# memoria vista por el Z80 y la RAM del cartucho (para cotejar con tools/snatcher_run.py).
# ESTADO_SALIDA prefijo; ESTADO_PASOS "dir valor espera fila bit ..." (fila -1: volcar y salir)
set throttle off
# las variables del motor (0x8000-0xBFFF, bancos 2-3) se leen de la RAM del cartucho, no de la
# memoria del Z80, que en la interrupcion puede tener otra cosa en la pagina 2
proc w16 {a} {
    set d "Konami Snatcher SCC+ Cartridge RAM"
    if {$a >= 0x8000 && $a < 0xC000} { set a [expr {$a - 0x8000 + 0x4000}] ; set m $d } else { set m memory }
    expr {[debug read $m $a] | ([debug read $m [expr {$a+1}]] << 8)}
}
set ::pasos $::env(ESTADO_PASOS)
proc vuelca {} {
    set p $::env(ESTADO_SALIDA)
    set g [open $p.vram wb]; puts -nonewline $g [debug read_block VRAM 0 0x20000]; puts -nonewline $g [debug read_block {VDP palette} 0 32]; close $g
    set g [open $p.mem wb]; puts -nonewline $g [debug read_block memory 0 0x10000]; close $g
    set d "Konami Snatcher SCC+ Cartridge RAM"
    set g [open $p.scc wb]; puts -nonewline $g [debug read_block $d 0 0x10000]; close $g
    exit
}
proc mira {} {
    if {[llength $::pasos] == 0} { vuelca }
    lassign $::pasos a v espera fila bit
    if {[w16 $a] == $v} {
        set ::pasos [lrange $::pasos 5 end]
        if {$fila < 0} {
            after time $espera vuelca
            return
        }
        set mk [expr {1 << $bit}]
        after time $espera "keymatrixdown $fila $mk; after time 0.2 {keymatrixup $fila $mk; after frame mira}"
        return
    }
    after frame mira
}
after frame mira
after time 900 vuelca
