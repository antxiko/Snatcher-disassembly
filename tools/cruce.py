#!/usr/bin/env python3
"""Trazado cruzado: cada modulo llama a los otros por direccion absoluta.

Traza cada modulo de tools/modulos.py con z80trace (entradas de src/comun.entries +
src/<m>.entries + las que le dan los otros), mira sus llamadas y saltos fuera de el
y, si caen dentro de otro modulo que este EN MEMORIA A LA VEZ, las apunta como
entradas de ese otro (work/<m>.todas.entries). Repite hasta que no sale ninguna nueva.

Dos modulos se ven si uno es fijo (grupo None: cargador y motor) o si son del mismo
grupo. Los saltos de un modulo a otro de distinto grupo solo cuentan si estan en
ASIGNADAS (el banco o la carga estan comprobados en el codigo). Los destinos que no
caen en ningun modulo visible se listan al final: son los que faltan por situar.

Uso: cruce.py            (deja work/<m>.trace.json y work/<m>.blocks de cada modulo)
"""
import json
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
os.chdir(RAIZ)

# modulo destino -> {(modulo que llama, direccion de la llamada)}: comprobado en el codigo
ASIGNADAS = {
    # f00 0xC048: jp 0xB000 tras leer el sector 1 (f03) en 0xB000
    "f03": {("f00", 0xC048)},
    # 0xC04F: bancos 6/7 puestos en 0xC03F-0xC048 y jp 0x8585; 0xD31F tras ld a,6 / call 0xC2D1;
    # 0xC895, 0xC8A7, 0xC8C2, 0xC7B8 tras call 0xC27F (= bancos 6/7)
    "f0D": {("f04", 0xC0BA), ("f04", 0xD31F), ("f04", 0xC895), ("f04", 0xC8A7),
            ("f04", 0xC8C2), ("f04", 0xC7B8), ("f04", 0xC818)},
    # inicio 0xD2C5-0xD2E4: banco 2, fichero 46 leido en 0x8000 y call 0x8000/0x8164/0x80B8
    "f46": {("f04", 0xD2DE), ("f04", 0xD2E1), ("f04", 0xD2E4)},
    # motor 0x408E (estado 0 de 0xDB10): lee el fichero 06 en 0x8000 y call 0x8000; estado 1 call 0x806D
    "f06": {("f05", 0x409F), ("f05", 0x40A7)},
    # f06 0x8079-0x808A: lee el fichero 0B en 0xD200 y call 0xD200 / 0xD27D
    "f0B": {("f06", 0x8087), ("f06", 0x808A)},
    # f04 0xC5BE-0xC5C9: lee el fichero 0A en 0x8000 y jp 0x8056
    "f0A": {("f04", 0xC5C9), ("f04", 0xC075)},
    # f04 0xC0C8-0xC0E1 (MUERTO): banco 8 en 0x6000 (ld (0x7000),a) y call 0x6000
    "f44": {("f04", 0xC0E1)},
    # f04 0xC538 lee el fichero 09 al banco 1 (= 0x7000); 0xC529 call 0x701C y 0xC4E1 call 0x7000
    "f09": {("f04", 0xC529), ("f04", 0xC4E1)},
    # f04 0xC075: desde la interrupcion si 0xDB73 != 0, y 0xDB73 solo lo pone f0A (0x807E)
    # (el f0A de verdad: el cruce lo anade al grupo f0A)
    # f05 0x4461-0x44BA: VRAM 0xC000*2 (f08) -> 0x7000, call 0x71AA, y vuelta a dejar el motor
    "f08": {("f05", 0x4482)},
    # 0xDB81 = 1 lo pone f04 0xC566 al leer el fichero 07 en 0x9000
    "f07": {("f05", 0x466F), ("f05", 0x6C59)},
    # 0xDBB7 = 1 lo pone f05 0x7984 al leer el fichero 0C en 0x9400
    "f0C": {("f05", 0x4532), ("f05", 0x699B)},
    # 0xDBBE bit 7 lo pone f04 0xC5D5 al leer el fichero 45 en 0x9400; 0xB5DA solo lo mira f45
    "f45": {("f05", 0x457F), ("f05", 0x5DE7), ("f05", 0x6C71), ("f05", 0x6319)},
}


def duenos_de(m, desde, a):
    """Los modulos donde cae el destino `a` de la llamada de `m` en `desde`: los que
    estan en memoria con `m` (fijos o de su grupo) o los comprobados en ASIGNADAS."""
    g = MODULOS[m][4]
    asignados = [m2 for m2, s2 in ASIGNADAS.items() if (m, desde) in s2]
    r = []
    for m2, (f2, d2, largo2, org2, g2, _) in MODULOS.items():
        if m2 == m or not org2 <= a < org2 + largo2:
            continue
        if asignados and m2 not in asignados:
            continue      # la llamada tiene dueno comprobado: solo va a el
        if (g2 is not None and g != g2) and (m, desde) not in ASIGNADAS.get(m2, ()):
            continue
        r.append(m2)
    return r


def lee_entradas(p):
    s = set()
    if os.path.exists(p):
        for ln in open(p):
            ln = ln.split("#")[0].strip()
            if ln and not ln.startswith("!"):
                s.add(int(ln.split()[0], 0))
    return s


def traza(m, extra):
    org = MODULOS[m][3]
    ent = "work/%s.todas.entries" % m
    with open(ent, "w") as f:
        f.write(open("src/comun.entries").read() + "\n")
        if os.path.exists("src/%s.entries" % m):
            f.write(open("src/%s.entries" % m).read() + "\n")
        for a in sorted(extra):
            f.write("0x%04X   # cruce\n" % a)
    subprocess.run([sys.executable, "tools/z80trace.py", "work/%s.bin" % m, hex(org), ent, "work/" + m,
                    "src/%s.nocode" % m], check=True, stdout=subprocess.DEVNULL)
    return json.load(open("work/%s.trace.json" % m))["externos"]


def main():
    subprocess.run([sys.executable, "tools/modulos.py", "corta"], check=True)
    extra = {m: set() for m in MODULOS}
    vuelta = 0
    while True:
        vuelta += 1
        nuevos = 0
        externos = {m: traza(m, extra[m]) for m in MODULOS}
        sinsitio = {}
        for m, ex in externos.items():
            for desde, a in ex:
                hecho = False
                for m2 in duenos_de(m, desde, a):
                    hecho = True
                    if a not in extra[m2]:
                        extra[m2].add(a)
                        nuevos += 1
                if not hecho and a >= 0x4000:
                    sinsitio.setdefault(a, []).append("%s@%04X" % (m, desde))
        print("vuelta %d: %d entradas nuevas" % (vuelta, nuevos))
        if not nuevos:
            break
    tot_c = tot = 0
    for m in MODULOS:
        r = json.load(open("work/%s.trace.json" % m))["report"]
        tot_c += r["code_bytes"]
        tot += r["code_bytes"] + r["data_bytes"]
        print("%-4s codigo %5d de %5d (%5.1f %%), ciegos %d" % (m, r["code_bytes"], r["code_bytes"] + r["data_bytes"],
                                                             100 * r["coverage"], r["blind_jumps"]))
    print("total codigo %d de %d" % (tot_c, tot))
    subprocess.run([sys.executable, "tools/externos.py"], check=True)
    print("destinos sin modulo:")
    for a in sorted(sinsitio):
        print("  %04X <- %s" % (a, " ".join(sinsitio[a][:6])))


if __name__ == "__main__":
    main()
