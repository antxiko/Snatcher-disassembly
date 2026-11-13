#!/usr/bin/env python3
"""Para cada hueco (tools/huecos.py) que empieza justo detras de un fin de flujo
(ret, jp, jr, jp (hl)), lee instrucciones seguidas hasta el siguiente fin de flujo y
dice si PARECE codigo: ninguna instruccion rara (rst 38h, ld r,r de relleno, halt,
ED sin definir), al menos 3 instrucciones y sin salirse del hueco. Solo es una
pista para mirar: la decision va en src/<m>.entries con su porque.

Uso: sondea.py <modulo> ...
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS          # noqa: E402
from z80trace import BASE_LEN, ED_LEN4, IDX_DISP   # noqa: E402
import huecos                        # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
FIN = {0xC9, 0xC3, 0x18, 0xE9}
RARAS = {0xFF, 0x76, 0x40, 0x49, 0x52, 0x5B, 0x64, 0x6D, 0x7F, 0xC7, 0xCF, 0xD7, 0xDF, 0xE7, 0xEF, 0xF7}
ED_OK = set(range(0x40, 0x80)) | {0xA0, 0xA1, 0xA2, 0xA3, 0xA8, 0xA9, 0xAA, 0xAB,
                                  0xB0, 0xB1, 0xB2, 0xB3, 0xB8, 0xB9, 0xBA, 0xBB}


def largo(b, i):
    op = b[i]
    if op == 0xCB:
        return 2
    if op == 0xED:
        if b[i + 1] not in ED_OK:
            return None
        return 4 if b[i + 1] in ED_LEN4 else 2
    if op in (0xDD, 0xFD):
        o2 = b[i + 1]
        if o2 == 0xCB:
            return 4
        if o2 in (0x21, 0x22, 0x2A):
            return 4
        if o2 == 0x36:
            return 4
        if o2 in IDX_DISP:
            return 3
        if o2 in (0xE1, 0xE5, 0xE9, 0xF9, 0x23, 0x2B, 0x09, 0x19, 0x29, 0x39, 0xE3):
            return 2
        return None
    return BASE_LEN[op]


def sonda(b, org, s, e):
    i = s - org
    n = 0
    while i < e - org:
        op = b[i]
        if op in RARAS:
            return "rara %02X en %04X" % (op, org + i), n
        k = largo(b, i)
        if k is None:
            return "ilegal en %04X" % (org + i), n
        n += 1
        if op in FIN or (op in (0xDD, 0xFD) and b[i + 1] == 0xE9):
            return "ok hasta %04X" % (org + i + k - 1), n
        i += k
    return "se sale del hueco", n


def main(argv):
    for m in argv:
        b = open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read()
        org = MODULOS[m][3]
        c = huecos.codigo(m)
        nc = huecos.nocode(m)
        a = org
        while a < org + len(b):
            if a in c or any(x <= a < y for x, y in nc):
                a += 1
                continue
            s = a
            while a < org + len(b) and a not in c and not any(x <= a < y for x, y in nc):
                a += 1
            antes = b[s - org - 1] if s > org else None
            v, n = sonda(b, org, s, a)
            marca = "  <== MIRAR" if v.startswith("ok") and n >= 3 and antes in FIN else ""
            print("%s %04X-%04X %4d antes=%s %-26s %3d instr%s" % (
                m, s, a - 1, a - s, "%02X" % antes if antes is not None else "--", v, n, marca))


if __name__ == "__main__":
    main(sys.argv[1:])
