#!/usr/bin/env python3
"""Los dibujos del juego PINTADOS POR EL MOTOR: tools/snatcher_run.py arranca los discos hasta el
titulo y, para cada dibujo que pide el guion (orden 0x65: un registro del fichero 14 + disco), se
ejecuta la carga del propio motor (f05 escena_carga, 0x440D: el registro a 0xB6A0, f08 desde la
VRAM, sus graficos de los ficheros 20-22 y 23-3A, la paleta) y se recorta el recuadro que deja en
0xB586 (esquina: columna, fila) y 0xB588 (tamano), en casillas de 8 pixeles.

Las interrupciones siguen (la musica se apaga contando cuadros), pero con 0xDB12 = 1: el motor
"ya esta trabajando" y la interrupcion no ejecuta el juego (f04 0xC07B).

Cotejo (2026-11-14): el dibujo 0x2AE del disco 2 (la recepcion de JUNKER) da la misma VRAM que
openMSX en todo el recuadro (lineas 8-119, 352 pixeles): 0 bytes distintos, y la misma paleta.

Uso: python3 tools/dibujos.py [disco]   -> docs/imagenes/dibujos/dN_XXXX.png y work/dibujos_N.json
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import guion                                      # noqa: E402
from snatcher_run import Snatcher, carga          # noqa: E402

TITULO = os.path.join(RAIZ, "work", "titulo.pkl")
SALIDA = os.path.join(RAIZ, "docs", "imagenes", "dibujos")


def titulo():
    if not os.path.exists(TITULO):
        s = Snatcher()
        s.arranca()
        s.cuadro(2900)
        s.guarda(TITULO)
    return carga(TITULO)


def lista():
    """(disco 0-2, posicion) de todos los dibujos que pide el guion: escenas y sus menus."""
    g = guion.grafo()
    out = set()
    for n in g.values():
        for p in n["dibujos"]:
            if 0 < p < len(guion.fichero(0x14 + n["disco"] - 1)):
                out.add((n["disco"] - 1, p))
    return sorted(out)


def pinta(disco, pos):
    s = titulo()
    w = lambda a: s.mem[a] | s.mem[a + 1] << 8   # noqa: E731
    for a, v in ((0xBFFE, 0x20), (0x5000, 0), (0x7000, 1), (0x9000, 2), (0xB000, 3), (0xBFFE, 0x30)):
        s._escribir(a, v)
    for a, v in ((0xB700, disco), (0xB701, disco), (0xDB1E, 0), (0xDB12, 1),
                 (0xB536, pos & 0xFF), (0xB537, pos >> 8)):
        s._escribir(a, v)
    s.vdp.vram[0:0x10000] = bytes(0x10000)      # la pagina que se ve, en negro: lo que no pinte el dibujo no sale
    s.iff = 1
    s.sp = 0xF000
    s.corre(0x440D)
    col, fila = w(0xB586) >> 8, w(0xB586) & 0xFF
    ancho, alto = w(0xB588) >> 8, w(0xB588) & 0xFF
    caja = (col * 8, fila * 8, (col + ancho) * 8, (fila + alto) * 8)
    return s, caja


def main():
    discos = [int(sys.argv[1]) - 1] if len(sys.argv) > 1 else [0, 1, 2]
    os.makedirs(SALIDA, exist_ok=True)
    for d in discos:
        hechos = []
        for dd, pos in lista():
            if dd != d:
                continue
            s, caja = pinta(d, pos)
            nombre = "d%d_%04X.png" % (d + 1, pos)
            x0, y0, x1, y1 = caja
            if x1 <= x0 or y1 <= y0:
                hechos.append({"disco": d + 1, "pos": pos, "caja": caja, "png": None})
                continue
            im = s.vdp.pagina(0).crop((x0, y0, x1, y1))
            if not any(s.vdp.vram[y * 256 + x0 // 2:y * 256 + x1 // 2].strip(bytes(1)) for y in range(y0, y1)):
                hechos.append({"disco": d + 1, "pos": pos, "caja": caja, "png": None, "vacio": True})
                print(nombre, caja, "VACIO", flush=True)
                continue
            im = im.resize((im.width, im.height * 2))
            im.save(os.path.join(SALIDA, nombre))
            hechos.append({"disco": d + 1, "pos": pos, "caja": caja, "png": nombre})
            print(nombre, caja, flush=True)
        json.dump(hechos, open(os.path.join(RAIZ, "work", "dibujos_%d.json" % (d + 1)), "w"), indent=1)


if __name__ == "__main__":
    main()
