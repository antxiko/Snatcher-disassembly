#!/usr/bin/env python3
"""Rehace los TRES discos: los bytes de cada modulo de codigo salen de su listado
reensamblado (work/<modulo>.out.bin) y el resto, del disco original. Cada disco tiene
que dar el mismo sha1 que el original.

Uso: rehace_dsk.py <work>
"""
import hashlib
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco                      # noqa: E402
from modulos import MODULOS, situacion   # noqa: E402

SHA1 = ["fc08624f1a85f44e333f13304069def6889b4898",
        "30c7fe07d320abb281ba5d473d853bfa7785248b",
        "c088e3e1b0d771c42b1c474c064be146afc6564e"]


def main(work):
    d = disco.discos()
    out = [bytearray(x) for x in d]
    puestos = [bytearray(len(x)) for x in d]
    for m in MODULOS:
        p = os.path.join(work, m + ".out.bin")
        if not os.path.exists(p):
            print("FALLO: falta %s (ensambla antes los listados)" % p)
            return 1
        b = open(p, "rb").read()
        dd, o, largo = situacion(m, d)
        if len(b) != largo:
            print("FALLO: %s tiene %d bytes, no %d" % (p, len(b), largo))
            return 1
        if any(puestos[dd][o:o + largo]):
            print("FALLO: %s pisa a otro modulo" % m)
            return 1
        out[dd][o:o + largo] = b
        puestos[dd][o:o + largo] = b"\x01" * largo
    mal = 0
    for i in range(3):
        open(os.path.join(work, "reensamblado%d.dsk" % (i + 1)), "wb").write(out[i])
        h = hashlib.sha1(out[i]).hexdigest()
        n = sum(puestos[i])
        print("  disco %d: %6d bytes de los listados; %s %s" % (i + 1, n, h, "OK" if h == SHA1[i] else "DIFIERE"))
        mal += h != SHA1[i]
    if mal:
        return 1
    print("OK: los tres discos salen byte a byte")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
