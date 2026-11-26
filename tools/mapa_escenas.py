#!/usr/bin/env python3
"""El MAPA del avance del juego, para la web: cada escena del guion (tools/guion.py) con su dibujo
(tools/dibujos.py), el texto con el que empieza (textos/, la primera pagina que pide) y a donde se
puede ir desde ella (las ordenes 0x60 de la escena y de sus menus, con la opcion que lleva).

Uso: python3 tools/mapa_escenas.py [titulos]  -> work/mapa.json (o la lista de titulos)
"""
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import guion          # noqa: E402
import texto          # noqa: E402

NOMBRES = texto.nombres()


def textos():
    t = {}
    for n in (0x0E, 0x0F, 0x10, 0x11, 0x12, 0x13):
        for ln in open(os.path.join(RAIZ, "textos", "f%02X.txt" % n), encoding="utf-8"):
            m = re.match(r"^\[([0-9A-F]{5})\] (.*)", ln)
            if m:
                t[(n, int(m.group(1), 16))] = m.group(2).strip()
    return t


def limpia(t):
    """Sin codigos de control; [FDxx] y [nombre xx] con el nombre del motor."""
    t = re.sub(r"\[FF[0-9A-F]{2}(?: [0-9A-F]{4})*\]", "", t)
    t = re.sub(r"\[FD([0-9A-F]{2})\]", lambda m: NOMBRES.get(int(m.group(1), 16), "?"), t)
    t = re.sub(r"\[nombre ([0-9A-F]{2})\]", lambda m: "[%s]" % NOMBRES.get(int(m.group(1), 16), "?"), t)
    return t.replace("　", " ").strip()


def titulo(t):
    """La primera frase dicha: lo de dentro de las primeras comillas, y quien la dice."""
    m = re.match(r"^\[([^\]]+)\]「([^」]*)」?", t)
    if m:
        return m.group(1), m.group(2).strip()
    return "", t[:80]


def mapa():
    g = guion.grafo()
    tx = textos()
    dib = {}
    for d in (1, 2, 3):
        p = os.path.join(RAIZ, "work", "dibujos_%d.json" % d)
        if os.path.exists(p):
            for x in json.load(open(p)):
                dib[(x["disco"], x["pos"])] = x["png"]
    out = {}
    for k, n in g.items():
        d = n["disco"]
        quien, frase = "", ""
        for p in n["paginas"]:
            t = tx.get(((0x11 if p & 1 else 0x0E) + d - 1, p))
            if t and limpia(t):          # las paginas de control (FF3B, FF3C) no tienen frase
                quien, frase = titulo(limpia(t))
                break
        png = next((dib[(d, p)] for p in n["dibujos"] if dib.get((d, p))), None)
        salidas = {}
        for p, e in n["salidas"]:
            if p == n["pos"] or "%d:%04X" % (d, p) not in g:
                continue
            e = limpia(e).replace(" / ", " > ").replace("?", "").strip(" >")
            salidas.setdefault("%d:%04X" % (d, p), set()).add(e)
        out[k] = {"disco": d, "pos": n["pos"], "entrada": n["entrada"], "png": png, "quien": quien,
                  "frase": frase, "salidas": {t: sorted(x for x in es if x) for t, es in salidas.items()},
                  "discos": sorted({x for x in n["discos"] if x != 0xFF})}
    return out


if __name__ == "__main__":
    m = mapa()
    if len(sys.argv) > 1 and sys.argv[1] == "titulos":
        fr = sorted({n["frase"] for n in m.values() if n["frase"]})
        op = sorted({o for n in m.values() for es in n["salidas"].values() for e in es for o in e.split(" > ")})
        print("\n".join(fr))
        print("----")
        print("\n".join(op))
    else:
        json.dump(m, open(os.path.join(RAIZ, "work", "mapa.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
        print(len(m), "escenas")
