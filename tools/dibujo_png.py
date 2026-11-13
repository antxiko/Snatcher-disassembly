#!/usr/bin/env python3
"""Un volcado de tools/omsx_dibujos.tcl a PNG: la pagina que se ve (R2) de SCREEN 7 con la
paleta del VDP, a 512 x 424 (el pixel de SCREEN 7 es el doble de alto que de ancho)."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from snatcher_run import V9938G6       # noqa: E402


def lee(pref):
    v = V9938G6.__new__(V9938G6)
    V9938G6.__init__(v)
    d = open(pref + ".vram", "rb").read()
    v.vram[:] = d[:0x20000]
    p = d[0x20000:0x20020]
    v.pal = [((p[2 * i] >> 4) & 7, p[2 * i + 1] & 7, p[2 * i] & 7) for i in range(16)]
    r = open(pref + ".regs", "rb").read()
    v.r[:len(r)] = r
    return v


def png(pref, salida, pagina=None):
    v = lee(pref)
    if pagina is None:
        pagina = (v.r[2] >> 5) & 1
    v.pagina(pagina).resize((512, 424)).save(salida)
    return v


if __name__ == "__main__":
    v = png(sys.argv[1], sys.argv[2])
    print("R2=%02X R1=%02X" % (v.r[2], v.r[1]))
