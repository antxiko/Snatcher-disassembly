#!/usr/bin/env python3
"""La pagina de la MUSICA (docs/THE-MUSIC.md y docs/es/LA-MUSICA.md) y sus MP3 (docs/musica/).

Las medidas salen de tools/musicas.py (work/musicas_*.json, con la vuelta medida con el estado entero de
los canales). Se publican las MUSICAS: las que vuelven a empezar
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
    """Una pieza por bloque: su titulo, una linea (discos, bytes, como dura) y el reproductor a todo
    lo ancho, fuera de tablas (dentro de una celda el navegador lo aplasta y no se puede tocar),
    con ?v= el sha1 del MP3 para que no se quede el viejo en la cache."""
    import hashlib
    t = MUSICA_TXT[idioma]
    pre = "musica/" if idioma == "en" else "../musica/"
    c = t["columnas"]
    L = ["# " + t["titulo"], "", t["intro"], ""]
    for x in ms:
        if not es_musica(x):
            continue
        if x["acaba"]:
            como = t["acaba"] % seg(x["cuadros"], idioma)
        elif x["vuelta"] is None:
            como = t["sin_vuelta"]
        else:
            como = t["vuelve"] % (seg(x["vuelta"], idioma), seg(x["cuadros"] - x["vuelta"], idioma))
        mp3 = os.path.join(RAIZ, "docs", "musica", nombre(x))
        v = hashlib.sha1(open(mp3, "rb").read()).hexdigest()[:8] if os.path.exists(mp3) else ""
        L += ["## " + t["pieza"] % (x["disco"], x["pos"]), "",
              "%s: %s &middot; %s: %d &middot; %s" % (c[1], ", ".join(str(d) for d in x["discos"]),
                                                      c[2], x["largo"], como), "",
              '<audio controls preload="none" src="%s%s?v=%s"></audio>' % (pre, nombre(x), v), ""]
    ef = [x for x in ms if not es_musica(x)]
    L += ["", t["efectos"] % ", ".join(t["pieza"] % (x["disco"], x["pos"]) for x in ef), "", t["como"], ""]
    return chr(10).join(L) + chr(10)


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
