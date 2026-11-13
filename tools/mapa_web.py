#!/usr/bin/env python3
"""Escribe la pagina del MAPA (docs/THE-MAP.md y docs/es/EL-MAPA.md): cada escena del guion con su
dibujo, la primera frase que se dice en ella (japones y traduccion) y las escenas a las que lleva,
con la opcion del menu que lleva a cada una; y un esquema por disco (SVG) con las escenas por
profundidad desde la primera. Los datos salen de tools/mapa_escenas.py; las traducciones de
tools/traducciones.py; los dibujos que no se publican (huecos de objetos, registros sin dibujo
propio) de contenido_web.DIBUJOS_FUERA.

Uso: python3 tools/mapa_web.py
"""
import html
import os
import sys
from collections import deque

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import guion                     # noqa: E402
import mapa_escenas              # noqa: E402
import traducciones              # noqa: E402
from contenido_web import DIBUJOS_FUERA, NOMBRES_PERSONAJES, MAPA_TXT   # noqa: E402


def ancla(k):
    return "d" + k.replace(":", "-")


def profundidades(m, d):
    f = guion.fichero(0x17 + d - 1)
    cab = [f[i] | f[i + 1] << 8 for i in range(0, 0x16, 2)]
    prof = {}
    for e in cab:
        k = "%d:%04X" % (d, e)
        if k not in m or k in prof:
            continue
        prof[k] = 0 if not prof else max(prof.values()) + 1
        q = deque([k])
        while q:
            x = q.popleft()
            for t in m[x]["salidas"]:
                if t in m and t not in prof:
                    prof[t] = prof[x] + 1
                    q.append(t)
    for k in m:
        if m[k]["disco"] == d and k not in prof:
            prof[k] = max(prof.values()) + 1
    return prof


def svg(m, d, prof, idioma):
    """Las escenas de un disco por niveles (filas) y flechas a donde llevan; cada caja enlaza a su ficha."""
    filas = {}
    for k, p in prof.items():
        filas.setdefault(p, []).append(k)
    for p in filas:
        filas[p].sort(key=lambda k: m[k]["pos"])
    W, H, MX, MY = 64, 22, 10, 36
    ancho = max(len(v) for v in filas.values()) * (W + MX) + MX
    alto = (max(filas) + 1) * (H + MY) + MY
    pos = {}
    for p, ks in filas.items():
        off = (ancho - len(ks) * (W + MX)) // 2
        for i, k in enumerate(ks):
            pos[k] = (off + MX // 2 + i * (W + MX), MY // 2 + p * (H + MY))
    out = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 %d %d" style="width:100%%;max-width:%dpx;'
           'height:auto;background:#10141c;border-radius:6px" font-family="monospace" font-size="10">' % (ancho, alto, ancho)]
    out.append('<defs><marker id="f%d" markerWidth="6" markerHeight="6" refX="5" refY="3" orient="auto">'
               '<path d="M0,0 L6,3 L0,6 z" fill="#6c7a96"/></marker></defs>' % d)
    for k, (x, y) in pos.items():
        for t in m[k]["salidas"]:
            if t in pos and t != k:
                tx, ty = pos[t]
                out.append('<line x1="%d" y1="%d" x2="%d" y2="%d" stroke="#3d4a63" stroke-width="1" '
                           'marker-end="url(#f%d)"/>' % (x + W // 2, y + H, tx + W // 2, ty, d))
    for k, (x, y) in pos.items():
        n = m[k]
        color = "#2b6cb0" if n["png"] else "#4a5568"
        if n["entrada"]:
            color = "#b7791f"
        out.append('<a href="#%s"><rect x="%d" y="%d" width="%d" height="%d" rx="3" fill="%s"/>'
                   '<text x="%d" y="%d" fill="#fff" text-anchor="middle">%04X</text></a>'
                   % (ancla(k), x, y, W, H, color, x + W // 2, y + 15, n["pos"]))
    out.append("</svg>")
    return "".join(out)


def nombre(q, idioma):
    return NOMBRES_PERSONAJES.get(q, (q, q))[0 if idioma == "en" else 1]


def tr(t, idioma, T):
    x = T.get(t)
    if not x:
        return ""
    return x[0] if idioma == "en" else x[1]


def pagina(idioma):
    T = traducciones.tabla()
    m = mapa_escenas.mapa()
    for k, n in m.items():
        if n["png"] in DIBUJOS_FUERA:
            n["png"] = None
            for p in guion.grafo()[k]["dibujos"]:
                otro = "d%d_%04X.png" % (n["disco"], p)
                if otro not in DIBUJOS_FUERA and os.path.exists(os.path.join(RAIZ, "docs", "imagenes", "dibujos", otro)):
                    n["png"] = otro
                    break
    txt = MAPA_TXT[idioma]
    img = "imagenes/dibujos/" if idioma == "en" else "../imagenes/dibujos/"
    L = ["# " + txt["titulo"], "", txt["aviso"], "", txt["intro"], ""]
    for d in (1, 2, 3):
        prof = profundidades(m, d)
        ks = sorted(prof, key=lambda k: (prof[k], m[k]["pos"]))
        L += ["## " + txt["disco"] % (d, len(ks)), "", txt["discos"][d - 1], "", svg(m, d, prof, idioma), ""]
        for k in ks:
            n = m[k]
            L.append('<h3 id="%s">%s</h3>' % (ancla(k), txt["escena"] % (d, n["pos"])))
            L.append("")
            if n["png"]:
                L.append('<img src="%s%s" alt="%s" width="352" loading="lazy">' % (
                    img, n["png"], txt["escena"] % (d, n["pos"])))
                L.append("")
            if n["frase"]:
                quien = nombre(n["quien"], idioma)
                t = tr(n["frase"], idioma, T)
                L.append("> %s%s" % ("**%s**: " % html.escape(quien) if quien else "", html.escape(n["frase"])))
                if t:
                    L.append(">")
                    L.append("> *%s*" % html.escape(t))
                L.append("")
            if n["discos"]:
                L.append(txt["pide_disco"] % ", ".join(str(x + 1) for x in n["discos"]))
                L.append("")
            if n["salidas"]:
                L.append(txt["lleva"])
                L.append("")
                for t, ops in sorted(n["salidas"].items(), key=lambda x: m[x[0]]["pos"] if x[0] in m else 0):
                    et = " / ".join("%s (%s)" % (html.escape(o), html.escape(" > ".join(
                        tr(x, idioma, T) or x for x in o.split(" > ")))) for o in ops)
                    L.append("- [%s](#%s)%s" % (txt["escena"] % (m[t]["disco"], m[t]["pos"]), ancla(t),
                                                ": " + et if et else ""))
                L.append("")
    return "\n".join(L) + "\n"


def main():
    for idioma, ruta in (("en", "docs/THE-MAP.md"), ("es", "docs/es/EL-MAPA.md")):
        p = os.path.join(RAIZ, ruta)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        open(p, "w", encoding="utf-8").write(pagina(idioma))
        print(ruta)


if __name__ == "__main__":
    main()
