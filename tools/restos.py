#!/usr/bin/env python3
"""Que hay en un tramo que nadie lee: relleno, o una copia de bytes que estan en otro sitio.

Cuando Konami grabo los discos, cada fichero se escribio por sectores enteros desde la
memoria: lo que quedaba detras de lo util era lo que habia en esa memoria (restos de
otros programas, del depurador, del propio cargador). Este programa parte el tramo en
pedazos: RELLENO (un byte repetido, 8 o mas), COPIA de otro fichero (16 bytes o mas
iguales en otro sitio de los tres discos, se elige la mas larga) y SUELTO (lo demas).

Uso: restos.py <fichero hex> <desde hex> <hasta hex>    (desplazamientos dentro del fichero)
     restos.py --todo                                    los sobrantes conocidos (SOBRANTES)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco                    # noqa: E402

MIN = 16

# Los tramos de fichero que ningun codigo lee (medido: lo que lee cada lectura esta en
# tools/modulos.py y tools/mapa.py). (fichero, desde, hasta)
SOBRANTES = [
    (0x00, 0x180, 0x200), (0x01, 0x180, 0x200), (0x02, 0x180, 0x200),
    (0x45, 0x400, 0x3C00), (0x46, 0x400, 0x1600),
]


def ficheros():
    d = disco.discos()
    out = {}
    for i, dd, s, k in disco.ficheros(d):
        out[i] = d[dd][s * disco.SECTOR:(s + k) * disco.SECTOR]
    return out


def indice(fs):
    """{16 bytes: [(fichero, desplazamiento)]} para buscar copias deprisa."""
    ix = {}
    for i, b in fs.items():
        for o in range(0, len(b) - MIN + 1):
            ix.setdefault(b[o:o + MIN], []).append((i, o))
    return ix


def explica(fs, ix, f, a, e):
    b = fs[f]
    out = []
    o = a
    while o < e:
        x = b[o]
        n = 1
        while o + n < e and b[o + n] == x:
            n += 1
        if n >= 8:
            out.append(("relleno", o, o + n, "%02X" % x))
            o += n
            continue
        mejor = None
        for (g, p) in ix.get(b[o:o + MIN], []):
            if g == f and abs(p - o) < MIN:
                continue
            k = MIN
            while o + k < e and p + k < len(fs[g]) and fs[g][p + k] == b[o + k]:
                k += 1
            if mejor is None or k > mejor[0]:
                mejor = (k, g, p)
        if mejor and o + MIN <= e:
            k, g, p = mejor
            out.append(("copia", o, o + k, "f%02X+%X" % (g, p)))
            o += k
            continue
        if out and out[-1][0] == "suelto" and out[-1][2] == o:
            out[-1] = ("suelto", out[-1][1], o + 1, "")
        else:
            out.append(("suelto", o, o + 1, ""))
        o += 1
    return out


def main(argv):
    fs = ficheros()
    ix = indice(fs)
    tramos = SOBRANTES if argv[0] == "--todo" else [(int(argv[0], 16), int(argv[1], 16), int(argv[2], 16))]
    for f, a, e in tramos:
        r = explica(fs, ix, f, a, e)
        tot = {}
        for k, x, y, _ in r:
            tot[k] = tot.get(k, 0) + y - x
        print("f%02X %X-%X: %s" % (f, a, e, ", ".join("%s %d" % kv for kv in sorted(tot.items()))))
        for k, x, y, q in r:
            if y - x >= 8 or k != "suelto":
                print("   %-7s %5X-%5X %5d %s" % (k, x, y, y - x, q))


if __name__ == "__main__":
    main(sys.argv[1:])
