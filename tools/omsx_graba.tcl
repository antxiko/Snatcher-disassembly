# omsx_graba.tcl - GRABA LA APERTURA tal como la pinta el juego: del titulo (espacio en 0D52, "1" en 0D9C:
# sin registrar el nombre) y, desde ahi, cada GRABA_CADA cuadros, la pagina que se ve de la VRAM
# (0xD400 bytes de SCREEN 7), la paleta (32) y R2 al fichero GRABA_SALIDA; el espacio cada 3 s, como un
# jugador; se para cuando el guion pide el disco 2 (0xB700 = 1) o a los GRABA_SEG segundos.
set throttle off
set ::RAM "Konami Snatcher SCC+ Cartridge RAM"
proc cart {a} { expr {$a - 0x8000 + 0x4000} }
proc w16 {a} { expr {[debug read $::RAM [cart $a]] | ([debug read $::RAM [expr {[cart $a]+1}]] << 8)} }
set ::g [open $::env(GRABA_SALIDA) wb]
set ::log [open $::env(GRABA_SALIDA).log w]
proc apunta {x} { puts $::log [format "t=%.2f %s" [machine_info time] $x]; flush $::log }
set ::fase 0
set ::n 0
proc pulsa {fila bit} {
    set mk [expr {1 << $bit}]
    keymatrixdown $fila $mk
    after time 0.15 "keymatrixup $fila $mk"
}
proc espacios {} { if {$::fase == 2} { pulsa 8 0; after time 3 espacios } }
proc mira {} {
    set e [w16 0xB528]
    if {$::fase == 0 && $e == 0x0D52} { set ::fase 1; apunta titulo; after time 2 {pulsa 8 0} }
    if {$::fase == 1 && $e == 0x0D9C} { set ::fase 2; apunta nombre; after time 2 {pulsa 0 1}; after time 4 espacios; after time 2 graba }
    if {$::fase == 2 && [debug read $::RAM [cart 0xB700]] == 1} { fin; return }
    after time 0.1 mira
}
proc graba {} {
    if {[catch graba2 err]} { apunta "ERROR $err" }
}
proc graba2 {} {
    puts -nonewline $::g [debug read_block VRAM 0 0xD400]
    puts -nonewline $::g [debug read_block {VDP palette} 0 32]
    puts -nonewline $::g [debug read_block {VDP regs} 2 1]
    incr ::n
    after frame "after frame {after frame {after frame {after frame {after frame {after frame {after frame {after frame {after frame {after frame {after frame graba}}}}}}}}}}}"
}
proc fin {} { apunta "FIN $::n cuadros"; close $::g; close $::log; exit }
after time 1 mira
after time $::env(GRABA_SEG) fin
