#!/usr/bin/env python3
"""Desensambla un tramo de un modulo para mirarlo: ver.py <modulo> <desde> <hasta>"""
import os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS
RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
m, a, b = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
org = MODULOS[m][3]
d = open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read()
t = os.path.join(RAIZ, "work", "_ver.bin")
open(t, "wb").write(d[a - org:b - org + 1])
o = subprocess.run(["z80dasm", "-a", "-g", hex(a), t], capture_output=True, text=True).stdout
for ln in o.splitlines():
    if ln.startswith(";") or "org" in ln or not ln.strip():
        continue
    print(ln.replace("\t\t\t", " ").replace("\t\t", " ").replace("\t", " "))
