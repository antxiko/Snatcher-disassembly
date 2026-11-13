#!/usr/bin/env python3
"""El nombre de cada destino que esta en OTRO modulo.

Un `jp 0cdf6h` del motor no dice nada; con el nombre que tiene 0xCDF6 en el cargador
(vdp_copia) se lee solo. Para cada llamada o salto de un modulo fuera de si mismo
(trace.json "externos") busca el modulo dueno con la misma regla que el trazado cruzado
(tools/cruce.py: en memoria a la vez, o comprobado en ASIGNADAS) y el nombre que ese
destino tiene alli (directiva L de sus notas, o L_XXXX si solo lo marco el trazador).
Deja work/<m>.ext.json = {direccion de la instruccion: "f04 vdp_copia"}, que
tools/mkasm.py pone como comentario. Lo que no tiene dueno se queda sin nombre (y el
test lo cuenta).

Uso: externos.py   (despues de cruce.py)
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS          # noqa: E402
from cruce import duenos_de          # noqa: E402   (cruce hace chdir a la raiz)


def etiquetas(m):
    et = {}
    for ln in open("src/%s.notes" % m, encoding="utf-8"):
        p = ln.split()
        if len(p) >= 3 and p[0] == "L":
            et[int(p[1], 0)] = p[2]
    return et


def nombre(m2, a, et, entradas):
    if a in et[m2]:
        return et[m2][a]
    if a in entradas[m2]:
        return "L_%04X" % a
    return None


def main():
    et = {m: etiquetas(m) for m in MODULOS}
    tr = {m: json.load(open("work/%s.trace.json" % m)) for m in MODULOS}
    entradas = {m: set(tr[m]["entries"]) for m in MODULOS}
    sin = 0
    for m in MODULOS:
        ext = {}
        for desde, a in tr[m]["externos"]:
            nombres = []
            for m2 in duenos_de(m, desde, a):
                n = nombre(m2, a, et, entradas)
                nombres.append("%s %s" % (m2, n or "0x%04X" % a))
            if nombres:
                ext["%d" % desde] = " o ".join(nombres)
            else:
                sin += 1
        json.dump(ext, open("work/%s.ext.json" % m, "w"), indent=0, sort_keys=True)
    print("externos.py: destinos fuera de su modulo sin dueno: %d" % sin)


if __name__ == "__main__":
    main()
