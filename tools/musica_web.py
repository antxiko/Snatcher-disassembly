#!/usr/bin/env python3
"""La pagina de la MUSICA (docs/THE-MUSIC.md y docs/es/LA-MUSICA.md) y sus MP3 (docs/musica/).

Las medidas salen de tools/musicas.py (work/musicas_*.json y, para las que se midieron otra vez sin
los contadores de vueltas, work/remide_*.json). Se publican las MUSICAS: las que vuelven a empezar
con un bucle de 5 s o mas y las que acaban despues de 10 s o mas; lo demas son efectos.

Uso: python3 tools/musica_web.py [mp3]   (con mp3, vuelve a sintetizar los MP3)
"""
import glob
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import musicas                          # noqa: E402
from contenido_web import MUSICA_TXT     # noqa: E402

HZ = 60


def medidas():
    m = {}
    for p in sorted(glob.glob(os.path.join(RAIZ, "work", "musicas_*.json"))):
        for x in json.load(open(p)):
            m[(x["disco"], x["pos"])] = x
    for p in sorted(glob.glob(os.path.join(RAIZ, "work", "remide_*.json"))):
        for x in json.load(open(p)):
            m[(x["disco"], x["pos"])] = x
    return [m[k] for k in sorted(m)]


def es_musica(x):
    if x["acaba"]:
        return x["cuadros"] >= 10 * HZ
    if x["vuelta"] is None:
        return True
    return x["cuadros"] - x["vuelta"] >= 5 * HZ


def nombre(x):
    return "d%d_%04X.mp3" % (x["disco"], x["pos"])


def seg(c, idioma):
    s = "%d:%02d" % (c // (60 * HZ), (c // HZ) % 60)
    return s


def pagina(idioma, ms):
    t = MUSICA_TXT[idioma]
    pre = "musica/" if idioma == "en" else "../musica/"
    L = ["# " + t["titulo"], "", t["intro"], "", "| %s |" % " | ".join(t["columnas"]), "|---|---|---|---|---|"]
    for x in ms:
        if not es_musica(x):
            continue
        if x["acaba"]:
            como = t["acaba"] % seg(x["cuadros"], idioma)
        elif x["vuelta"] is None:
            como = t["sin_vuelta"]
        else:
            como = t["vuelve"] % (seg(x["vuelta"], idioma), seg(x["cuadros"] - x["vuelta"], idioma))
        L.append("| %s | %s | %s | %s | <audio controls preload=\"none\" src=\"%s%s\"></audio> |" % (
            t["pieza"] % (x["disco"], x["pos"]), ", ".join(str(d) for d in x["discos"]), "%d" % x["largo"], como,
            pre, nombre(x)))
    ef = [x for x in ms if not es_musica(x)]
    L += ["", t["efectos"] % ", ".join(t["pieza"] % (x["disco"], x["pos"]) for x in ef), "", t["como"], ""]
    return "\n".join(L) + "\n"


def main():
    ms = medidas()
    if len(sys.argv) > 1 and sys.argv[1] == "mp3":
        os.makedirs(os.path.join(RAIZ, "docs", "musica"), exist_ok=True)
        for x in ms:
            if es_musica(x):
                r = os.path.join(RAIZ, "docs", "musica", nombre(x))
                print(r, musicas.mp3(x["disco"], x["pos"], r), flush=True)
    for idioma, ruta in (("en", "docs/THE-MUSIC.md"), ("es", "docs/es/LA-MUSICA.md")):
        open(os.path.join(RAIZ, ruta), "w", encoding="utf-8").write(pagina(idioma, ms))
        print(ruta)


if __name__ == "__main__":
    main()
