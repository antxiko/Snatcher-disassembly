#!/usr/bin/env python3
"""Los tres discos de Snatcher partidos en los ficheros de la tabla del cargador.

Ningun disco es de MSX-DOS. El sector 0 trae un arranque propio que lee el sector 1
en 0xB000, y este lee los sectores 2-12 del disco 1 en 0xC000: el cargador. El
cargador tiene en 0xC6CC una tabla de 71 palabras, una por fichero: disco = w >> 13,
primer sector = (w >> 2) & 0x7FF. Los ficheros no dicen su tamano (cada lectura
da desplazamiento y bytes): aqui un fichero va de su sector al siguiente comienzo
del mismo disco. Lo que este programa dice de cada fichero lo LEE de esa tabla.

Uso:
    disco.py lista                 numero disco sector sectores
    disco.py corta <dir>           escribe <dir>/fXX.bin de cada fichero
"""
import os
import sys

SECTOR = 512
N_SECTORES = 1440
CARGADOR_SECTOR, CARGADOR_N, CARGADOR_ORG = 2, 11, 0xC000
TABLA = 0xC6CC
N_FICHEROS = 0x47
RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def discos():
    return [open(os.path.join(RAIZ, "snatcher%d.dsk" % n), "rb").read() for n in (1, 2, 3)]


def ficheros(d):
    """[(numero, disco 0-2, primer sector, sectores)]"""
    c = d[0][CARGADOR_SECTOR * SECTOR:(CARGADOR_SECTOR + CARGADOR_N) * SECTOR]
    o = TABLA - CARGADOR_ORG
    t = []
    for i in range(N_FICHEROS):
        w = c[o + 2 * i] | c[o + 2 * i + 1] << 8
        assert w & 3 == 0
        t.append((i, w >> 13, (w >> 2) & 0x7FF))
    out = []
    for i, dd, s in t:
        sig = [s2 for j, d2, s2 in t if d2 == dd and s2 > s]
        fin = min(sig) if sig else N_SECTORES
        out.append((i, dd, s, fin - s))
    return out


def main():
    d = discos()
    if sys.argv[1] == "lista":
        for i, dd, s, k in ficheros(d):
            print("%02X %d %4d %4d" % (i, dd + 1, s, k))
    elif sys.argv[1] == "corta":
        os.makedirs(sys.argv[2], exist_ok=True)
        for i, dd, s, k in ficheros(d):
            open(os.path.join(sys.argv[2], "f%02X.bin" % i), "wb").write(d[dd][s * SECTOR:(s + k) * SECTOR])


if __name__ == "__main__":
    main()
