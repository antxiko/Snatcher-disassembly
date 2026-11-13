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
# Una C nueva NO pisa la C que ya habia en esa direccion (se pierde lo que decia): se
# salta y se avisa. "C!" la sustituye a proposito.
ya = {tuple(l.split()[:2]) for l in mano.splitlines() if l.strip() and l.split()[0] == "C"}
saltadas = [l for l in nuevas if l.split()[0] == "C" and tuple(l.split()[:2]) in ya]
nuevas = [("C" + l[2:]) if l.startswith("C! ") else l for l in nuevas if l not in saltadas]
for l in saltadas:
    print("  ya comentada, se deja: " + l)
clave = lambda l: tuple(l.split()[:2]) if l.split()[0] in ("C", "L") else None
quitar = {clave(l) for l in nuevas if clave(l)}
viejas = [l for l in mano.rstrip("\n").splitlines() if not (l.strip() and l.split()[0] in ("C", "L") and clave(l) in quitar)]
todas = viejas + nuevas
vistos = {}
for l in todas:
    p_ = l.split()
    if len(p_) >= 3 and p_[0] == "L":
        if p_[2] in vistos and vistos[p_[2]] != p_[1]:
            sys.exit("FALLO: la etiqueta %s ya esta en %s (y ahora en %s)" % (p_[2], vistos[p_[2]], p_[1]))
        vistos[p_[2]] = p_[1]
out = "\n".join(todas) + "\n"
if auto:
    out += MARCA + auto
open(p, "w", encoding="utf-8", newline="\n").write(out)
print("%s: %d notas" % (m, len(nuevas)))
