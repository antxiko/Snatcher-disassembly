#!/usr/bin/env python3
"""Mide en cada PNG de docs/imagenes/dibujos el rectangulo negro mas grande (todo color 0 de la
paleta: el negro puro) y los colores distintos. Un rectangulo negro grande dentro de un dibujo es
casi siempre el sitio de un OBJETO que el motor pinta encima en el juego y que tools/dibujos.py
no pinta (ver PREGUNTAS ABIERTAS); un dibujo de 1-2 colores, un registro sin dibujo propio."""
import glob
import os
import sys
from PIL import Image


def rect_max(m, w, h):
    alto = [0] * w
    mejor = 0
    for y in range(h):
        for x in range(w):
            alto[x] = alto[x] + 1 if m[y * w + x] else 0
        pila = []
        for x in range(w + 1):
            a = alto[x] if x < w else 0
            ini = x
            while pila and pila[-1][1] >= a:
                ini, aa = pila.pop()
                mejor = max(mejor, aa * (x - ini))
            pila.append((ini, a))
    return mejor


def mide(ruta):
    im = Image.open(ruta).convert("RGB")
    im = im.resize((im.width // 4, im.height // 8))
    w, h = im.size
    px = list(im.getdata())
    negro = [p == (0, 0, 0) for p in px]
    return rect_max(negro, w, h) / float(w * h), len(set(px))


if __name__ == "__main__":
    for f in sorted(glob.glob(os.path.join(sys.argv[1] if len(sys.argv) > 1 else "docs/imagenes/dibujos", "*.png"))):
        r, c = mide(f)
        if r > 0.08 or c <= 3:
            print("%-12s hueco %4.0f %%  colores %d" % (os.path.basename(f), 100 * r, c))
