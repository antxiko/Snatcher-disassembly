#!/usr/bin/env python3
"""Las lecturas de disco que hace el codigo trazado, con sus argumentos.

Para cada modulo trazado (work/<m>.blocks), desensambla con z80dasm y busca cada
CALL/JP a las entradas de lectura del cargador (0xC356, 0xC36A, 0xC373, 0xC381).
Hacia atras, dentro de las 14 instrucciones anteriores y sin cruzar una etiqueta
ni un RET/JP, recoge la ultima carga de A, HL, DE y BC. Lo que no es constante
sale tal cual (p. ej. "ld a,(0b701h); add a,017h").
"""
import os
import re
import subprocess
import sys

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
os.chdir(RAIZ)
LEE = {"0c356h", "0c36ah", "0c373h", "0c381h", "l6a8eh", "06a8eh", "l_6a8e", "l_c36a", "l_c356", "l_c373", "l_c381", "l_c553", "0c553h"}


def lista(m, b, org):
    """Instrucciones de los bloques de codigo de work/<m>.trace.json, una a una."""
    import json
    data = open(b, "rb").read()
    ins = []
    for k, ini, fin in json.load(open("work/%s.trace.json" % m))["blocks"]:
        if k != "c":
            continue
        tmp = "work/_bloque.bin"
        open(tmp, "wb").write(data[ini - org:fin - org])
        out = subprocess.run(["z80dasm", "-a", "-l", "-g", hex(ini), tmp],
                             capture_output=True, text=True).stdout
        ins.append(("ETQ", None))
        for ln in out.splitlines():
            if ln.endswith(":") and not ln.startswith("	"):
                ins.append(("ETQ", None))
                continue
            mm = re.match(r"	(\S+)\s*(.*?)\s*;([0-9a-f]{4})$", ln)
            if mm:
                ins.append((mm.group(1) + " " + mm.group(2), int(mm.group(3), 16)))
    return ins


def main():
    mods = [l.split() for l in sys.argv[1:]] if len(sys.argv) > 1 else None
    sys.path.insert(0, "tools")
    from modulos import MODULOS
    for m, v in MODULOS.items():
        org = v[3]
        ins = lista(m, "work/%s.bin" % m, org)
        for i, (t, a) in enumerate(ins):
            if a is None:
                continue
            op = t.split()
            if op[0] in ("call", "jp") and op[-1].split(",")[-1] in LEE:
                regs = {}
                j = i - 1
                while j >= 0 and i - j <= 14:
                    tj, aj = ins[j]
                    if aj is None or tj.split()[0] in ("ret", "jp", "jr") and "," not in tj:
                        break
                    mm = re.match(r"ld (a|hl|de|bc|h|l|b|c),(.*)", tj)
                    if mm and mm.group(1) not in regs:
                        regs[mm.group(1)] = mm.group(2)
                    if tj.startswith("add a,") and "a" not in regs:
                        regs["a"] = "?+" + tj[6:]
                    j -= 1
                print("%-8s %04X %-8s A=%-10s HL=%-8s DE=%-8s BC=%-8s" % (
                    m, a, op[-1].split(",")[-1][1:5].upper(), regs.get("a", "-"), regs.get("hl", "-"),
                    regs.get("de", "-"), regs.get("bc", "-")))


if __name__ == "__main__":
    main()
