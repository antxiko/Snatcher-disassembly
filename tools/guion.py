#!/usr/bin/env python3
"""El guion de Snatcher leido de los discos: escenas, menus y por donde se pasa de una a otra.

Lo que se sabe del motor (f05) y se usa aqui:
- El guion son palabras de 16 bits. 0xFFxx es una orden (xx, tabla de 0x502A); las palabras que
  la siguen, hasta la orden siguiente, son sus parametros (asi salta el propio motor, orden 0x63,
  y asi las lista el depurador de Konami, f44 0x670C). Una palabra con el byte alto 0x81-0x9F o
  0xE0-0xEF es una letra Shift-JIS (byte alto primero).
- ESCENA: un registro del fichero 17 + disco, 0x200 bytes desde su posicion (f05 0x72CC; la
  posicion es el desplazamiento en bytes). La cabecera del fichero (0x40 bytes) da 11 entradas.
- 0x60 p: la escena siguiente = p (f05 0x4D1E, a 0xB540).
- 0x65 p / 0x73 n p: el dibujo = registro p del fichero 14 + disco (0x4E0E -> 0xB536 -> f08).
- 0x5F p / 0x6E p: el menu = registro p del fichero 1A + disco (0x500 bytes, f05 0x72DA).
- 0x57 p: una pagina: p par, fichero 0E + disco; impar, 11 + disco (f05 0x44EA), 0x400 bytes.
- 0x78 n: el disco que hace falta (0xFF = el mismo), f05 0x4D79.
- En los menus, el texto que va delante de las ordenes es el nombre de la opcion; 0x25 separa
  opciones y 0x0F/0x06 abren y cierran submenus.

Uso: python3 tools/guion.py [json]   -> el grafo (resumen, o JSON con todo)
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco                       # noqa: E402

D = disco.discos()
F = {i: (d, s, k) for i, d, s, k in disco.ficheros(D)}


def fichero(n):
    d, s, k = F[n]
    return D[d][s * disco.SECTOR:(s + k) * disco.SECTOR]


def es_letra(x):
    hi = x >> 8
    return 0x81 <= hi <= 0x9F or 0xE0 <= hi <= 0xEF


def letra(x):
    try:
        return bytes([x >> 8, x & 0xFF]).decode("shift_jis")
    except UnicodeDecodeError:
        return "?"


# cuantas palabras lleva cada orden (las que leen con lee_palabra 0x41E3 en su rutina de f05);
# las demas, las que haya hasta la orden siguiente que no sean letras
PARAMS = {0x09: 0, 0x50: 1, 0x51: 2, 0x52: 2, 0x57: 1, 0x58: 1, 0x59: 1, 0x5A: 1, 0x5F: 1, 0x60: 1,
          0x65: 1, 0x6C: 1, 0x6E: 1, 0x73: 2, 0x75: 1, 0x76: 1, 0x78: 1, 0x7B: 2, 0x7C: 1, 0x7E: 1,
          0x06: 0, 0x0F: 0, 0x10: 0, 0x13: 0, 0x20: 0, 0x21: 0, 0x22: 0, 0x25: 0, 0x26: 0, 0x44: 0,
          0x61: 0, 0x64: 0, 0x69: 0, 0x00: 0}


def fichas(f, o, largo, corta=True):
    """[(orden, [parametros])] y textos como ('txt', 'cadena'), desde o y hasta largo bytes.
    0xFDxx dentro de un texto es un nombre (0xFD00 = el protagonista): sale como [FDxx]."""
    out = []
    txt = ""
    i = o
    fin = min(o + largo, len(f) - 1)
    faltan = 0
    while i < fin:
        x = f[i] | f[i + 1] << 8
        i += 2
        if faltan:
            out[-1][1].append(x)
            faltan -= 1
            continue
        if x >> 8 == 0xFF:
            if txt:
                out.append(("txt", txt))
                txt = ""
            out.append([x & 0xFF, []])
            faltan = PARAMS.get(x & 0xFF, 0)
            if x & 0xFF == 0x00 and corta:               # la orden 0x00: el motor se para ahi (0x4ABC)
                break
            continue
        if es_letra(x):
            txt += letra(x)
            continue
        if x >> 8 == 0xFD:
            txt += "[FD%02X]" % (x & 0xFF)
            continue
        if txt:
            out.append(("txt", txt))
            txt = ""
        if out and isinstance(out[-1], list) and out[-1][0] not in PARAMS:
            out[-1][1].append(x)
        else:
            out.append(("suelta", x))
    if txt:
        out.append(("txt", txt))
    return out


def escena(disco_, pos):
    return fichas(fichero(0x17 + disco_), pos, 0x200)


def menu(disco_, pos):
    return fichas(fichero(0x1A + disco_), pos, 0x500)


def pagina(disco_, pos):
    n = (0x11 if pos & 1 else 0x0E) + disco_
    return fichas(fichero(n), pos, 0x400)


def saltos(fs, con_etiqueta=False):
    """Lo que interesa de una lista de fichas: escenas siguientes (con la opcion del menu
    que lleva a cada una), dibujos, menus, paginas y discos."""
    r = {"escenas": [], "dibujos": [], "menus": [], "paginas": [], "discos": []}
    camino = []           # las opciones abiertas (submenus)
    ultimo = None
    for t in fs:
        if isinstance(t, tuple):
            if t[0] == "txt":
                ultimo = t[1]
            continue
        op, p = t
        if op == 0x0F and ultimo:                    # abre submenu
            camino.append(ultimo)
            ultimo = None
        elif op == 0x06 and camino:                  # cierra
            camino.pop()
        elif op == 0x60 and p:
            r["escenas"].append((p[0], " / ".join(camino + ([ultimo] if ultimo else [])) if con_etiqueta else ""))
        elif op == 0x65 and p:
            r["dibujos"].append(p[0])
        elif op == 0x73 and len(p) >= 2:
            r["dibujos"].append(p[1])
        elif op in (0x5F, 0x6E) and p:
            r["menus"].append(p[0])
        elif op == 0x57 and p:
            r["paginas"].append(p[0])
        elif op == 0x78 and p:
            r["discos"].append(p[0])
    return r


def grafo():
    nodos = {}
    for d in range(3):
        f = fichero(0x17 + d)
        cab = [f[i] | f[i + 1] << 8 for i in range(0, 0x16, 2)]
        cola = [(p, "entrada %d" % k) for k, p in enumerate(cab) if p]
        vistos_menu = set()
        while cola:
            pos, _ = cola.pop(0)
            clave = "%d:%04X" % (d + 1, pos)
            if clave in nodos or pos >= len(f):
                continue
            s = saltos(escena(d, pos))
            nodo = {"disco": d + 1, "pos": pos, "entrada": pos in cab, "dibujos": s["dibujos"],
                    "menus": s["menus"], "paginas": s["paginas"], "discos": s["discos"],
                    "salidas": [(p, "") for p, _ in s["escenas"]]}
            for m in s["menus"]:
                sm = saltos(menu(d, m), con_etiqueta=True)
                nodo["salidas"] += sm["escenas"]
                nodo["dibujos"] += sm["dibujos"]
                vistos_menu.add(m)
            nodos[clave] = nodo
            for p, etq in nodo["salidas"]:
                cola.append((p, etq))
    return nodos


if __name__ == "__main__":
    g = grafo()
    if len(sys.argv) > 1 and sys.argv[1] == "json":
        json.dump(g, sys.stdout, ensure_ascii=False, indent=1)
    else:
        for d in (1, 2, 3):
            ns = [n for n in g.values() if n["disco"] == d]
            print("disco %d: %d escenas, %d salidas, %d dibujos distintos" % (
                d, len(ns), sum(len(n["salidas"]) for n in ns), len({x for n in ns for x in n["dibujos"]})))
