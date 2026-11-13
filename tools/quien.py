#!/usr/bin/env python3
"""Donde aparece una palabra (direccion) en los binarios de los modulos y en los ficheros: quien.py <dir> ..."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS
RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
for x in sys.argv[1:]:
    a = int(x, 16)
    w = bytes([a & 255, a >> 8])
    out = []
    for m in MODULOS:
        d = open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read()
        org = MODULOS[m][3]
        i = d.find(w)
        while i >= 0:
            pre = d[i - 1] if i else None
            out.append("%s@%04X%s" % (m, org + i, "(op %02X)" % pre if pre is not None else ""))
            i = d.find(w, i + 1)
    print("%04X: %s" % (a, " ".join(out[:14])))
