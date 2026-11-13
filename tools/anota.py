#!/usr/bin/env python3
"""Mete notas (lineas C/L/B/D de mkasm) en la parte a mano de src/<modulo>.notes, antes de
la seccion de explica.py. Una C o L de la misma direccion que ya estuviera se sustituye.

Uso: anota.py <modulo> < notas
"""
import os
import sys

MARCA = "# --- explica.py:"
m = sys.argv[1]
p = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src", m + ".notes")
s = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
mano, auto = (s.split(MARCA, 1) + [""])[:2]
nuevas = [l.rstrip() for l in sys.stdin.read().splitlines() if l.strip()]
clave = lambda l: tuple(l.split()[:2]) if l.split()[0] in ("C", "L") else None
quitar = {clave(l) for l in nuevas if clave(l)}
viejas = [l for l in mano.rstrip("\n").splitlines() if not (l.strip() and l.split()[0] in ("C", "L") and clave(l) in quitar)]
out = "\n".join(viejas + nuevas) + "\n"
if auto:
    out += MARCA + auto
open(p, "w", encoding="utf-8", newline="\n").write(out)
print("%s: %d notas" % (m, len(nuevas)))
