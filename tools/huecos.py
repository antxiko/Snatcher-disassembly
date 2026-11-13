#!/usr/bin/env python3
"""Los tramos de cada modulo que ni son codigo trazado ni datos declarados, y que pinta tienen.

Para cada tramo: direccion, longitud, si es relleno (un solo byte repetido), quien le
apunta desde el codigo trazado de CUALQUIER modulo visible (operandos de 16 bits que
caen dentro del tramo: ld rr,nn / ld a,(nn) / call / jp) y los primeros bytes.

Uso: huecos.py [modulo ...] [--min N]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
OPS16 = {0x01, 0x11, 0x21, 0x31, 0x2A, 0x3A, 0x22, 0x32, 0xC3, 0xCD, 0xC2, 0xCA, 0xD2, 0xDA,
         0xE2, 0xEA, 0xF2, 0xFA, 0xC4, 0xCC, 0xD4, 0xDC, 0xE4, 0xEC, 0xF4, 0xFC}


def codigo(m):
    t = json.load(open(os.path.join(RAIZ, "work", m + ".trace.json")))
    c = set()
    for k, a, b in t["blocks"]:
        if k == "c":
            c.update(range(a, b))
    return c


def nocode(m):
    r = []
    p = os.path.join(RAIZ, "src", m + ".nocode")
    if os.path.exists(p):
        for ln in open(p):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                r.append((int(a, 0), int(b, 0)))
    return r


def refs(b, org, c, m):
    r = {}
    for o in range(len(b) - 2):
        a = org + o
        if a not in c:
            continue
        op = b[o]
        k = None
        if op in OPS16:
            k = o + 1
        elif op in (0xDD, 0xFD) and b[o + 1] in (0x21, 0x2A, 0x22):
            k = o + 2
        elif op == 0xED and b[o + 1] in (0x4B, 0x5B, 0x6B, 0x7B, 0x43, 0x53, 0x63, 0x73):
            k = o + 2
        if k is not None and k + 1 < len(b) and a + (k - o) + 1 in c:
            w = b[k] | b[k + 1] << 8
            r.setdefault(w, []).append("%s@%04X" % (m, a))
    return r


def main(argv):
    minimo = 1
    if "--min" in argv:
        i = argv.index("--min")
        minimo = int(argv[i + 1], 0)
        argv = argv[:i] + argv[i + 2:]
    quienes = argv or list(MODULOS)
    todos = {}
    for m in MODULOS:
        b = open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read()
        todos[m] = (b, codigo(m))
    for m in quienes:
        b, c = todos[m]
        org, g = MODULOS[m][3], MODULOS[m][4]
        vis = [m2 for m2 in MODULOS if m2 == m or MODULOS[m2][4] is None or MODULOS[m2][4] == g or g is None]
        rr = {}
        for m2 in vis:
            for w, l in refs(todos[m2][0], MODULOS[m2][3], todos[m2][1], m2).items():
                rr.setdefault(w, []).extend(l)
        nc = nocode(m)
        dentro_nc = lambda a: any(x <= a < y for x, y in nc)
        a = org
        fin = org + len(b)
        print("== %s (org %04X, %d bytes)" % (m, org, len(b)))
        while a < fin:
            if a in c or dentro_nc(a):
                a += 1
                continue
            s = a
            while a < fin and a not in c and not dentro_nc(a):
                a += 1
            tramo = b[s - org:a - org]
            if len(tramo) < minimo:
                continue
            relleno = len(set(tramo)) == 1
            ap = sorted(set(x for w in range(s, a) for x in rr.get(w, [])))
            dentro = sorted(set("%04X" % w for w in range(s, a) if w in rr))
            antes = b[s - org - 1] if s > org else None
            print("%04X-%04X %5d %s antes=%s refs=%s %s %s" % (
                s, a - 1, a - s, "RELLENO %02X" % tramo[0] if relleno else "", "%02X" % antes if antes is not None else "--",
                ",".join(dentro[:6]), " ".join(ap[:4]), tramo[:12].hex()))


if __name__ == "__main__":
    main(sys.argv[1:])
