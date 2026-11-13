#!/usr/bin/env python3
"""Primera explicacion, medida, de cada tramo de datos de un modulo que aun no tiene nombre.

No adivina que es: dice lo que se puede comprobar, por este orden:

  saltos_XXXX    tabla de saltos detras de un call al despachador (0x4158/0x4164 u otro
                 marcado con !tabla): sus palabras son destinos de codigo trazado
  leido_XXXX     el codigo trazado (de este modulo o de otro que esta en memoria con el)
                 lleva su direccion, o una de dentro, en un operando de 16 bits
  relleno_XXXX   un solo byte repetido
  resto_XXXX     los mismos bytes estan en otro modulo o fichero (tools/restos.py): lo que
                 habia en la memoria cuando se grabo el disco
  suelto_XXXX    nadie lo lee ni lo apunta

Escribe su seccion (entre marcas) en cada src/<modulo>.notes. Lo escrito a mano en las
notas va antes y manda: aqui solo entra lo que queda.

Uso: explica.py [--escribe] [modulo ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import MODULOS     # noqa: E402
import huecos                   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
MARCA_I = "# --- explica.py: lo que se sabe medido de cada tramo sin nombre (no editar a mano) ---"
MARCA_F = "# --- fin de explica.py ---"


def notas_a_mano(m):
    p = os.path.join(RAIZ, "src", m + ".notes")
    if not os.path.exists(p):
        return [], ""
    txt = open(p, encoding="utf-8").read()
    if MARCA_I in txt:
        txt = txt[:txt.index(MARCA_I)].rstrip("\n") + "\n"
    rangos = []
    for ln in txt.splitlines():
        p_ = ln.split()
        if len(p_) >= 3 and p_[0] == "D":
            rangos.append((int(p_[1], 0), int(p_[2], 0)))
    return rangos, txt


def explica(m, todos, refs_vis, ix):
    b, c = todos[m]
    org = MODULOS[m][3]
    t = json.load(open(os.path.join(RAIZ, "work", m + ".trace.json")))
    params = [(a, e) for a, e in t["params"]]
    sitio_param = {}
    for (a, e), (s, ds) in zip(params, t["tablas"]):
        sitio_param[a] = s
    mano, _ = notas_a_mano(m)
    ocupado = set()
    for a, e in mano:
        ocupado.update(range(a, e))
    out = []
    a = org
    fin = org + len(b)
    while a < fin:
        if a in c or a in ocupado:
            a += 1
            continue
        s = a
        while a < fin and a not in c and a not in ocupado:
            a += 1
        tramo = b[s - org:a - org]
        # partir por los parametros en linea
        # y por cada direccion que alguien nombra (una tabla empieza donde la apuntan)
        cortes = sorted(set([s, a] + [x for x, y in params if s < x < a] + [y for x, y in params if s < y < a]
                            + [w for w in range(s + 1, a) if w in refs_vis]))
        for x, y in zip(cortes, cortes[1:]):
            out.append(clasifica(m, b, org, x, y, params, sitio_param, refs_vis, ix))
    return out


def clasifica(m, b, org, x, y, params, sitio_param, refs_vis, ix):
    tramo = b[x - org:y - org]
    for pa, pe in params:
        if pa <= x and y <= pe:
            s = sitio_param.get(pa)
            n = (y - x) // 2
            return (x, y, "saltos_%04X" % x, "tabla de saltos detras de la llamada de 0x%04X (%d palabras)%s"
                    % (s if s else pa - 3, n, "" if (y - x) % 2 == 0 else " y un byte"))
    ap = sorted(set(refs_vis.get(x, [])))
    if ap:
        return (x, y, "leido_%04X" % x, "lo nombran %s (%d bytes)" % (
            ", ".join(ap[:4]) + (" y %d mas" % (len(ap) - 4) if len(ap) > 4 else ""), y - x))
    if len(set(tramo)) == 1:
        return (x, y, "relleno_%04X" % x, "0x%02X repetido; nadie lo lee (%d bytes)" % (tramo[0], y - x))
    if y - x >= 16 and ix is not None:
        import restos
        r = restos.explica(ix[0], ix[1], MODULOS[m][0], x - org + MODULOS[m][1], y - org + MODULOS[m][1])
        cop = [q for k, _, _, q in r if k == "copia"]
        n_cop = sum(e - a for k, a, e, _ in r if k == "copia")
        if n_cop >= (y - x) // 2:
            return (x, y, "resto_%04X" % x, "nadie lo lee; %d de %d bytes son copia de %s (lo que habia en la memoria)"
                    % (n_cop, y - x, ", ".join(sorted(set(cop))[:3])))
    return (x, y, "suelto_%04X" % x, "nadie lo lee ni lo apunta (%d bytes)" % (y - x))


def main(argv):
    escribe = "--escribe" in argv
    quienes = [a for a in argv if not a.startswith("--")] or list(MODULOS)
    todos = {m: (open(os.path.join(RAIZ, "work", m + ".bin"), "rb").read(), huecos.codigo(m)) for m in MODULOS}
    import restos
    fs = restos.ficheros()
    ix = (fs, restos.indice(fs))
    for m in quienes:
        g = MODULOS[m][4]
        # Quien puede nombrar los datos de m: el mismo y los de su grupo; a un modulo fijo
        # (cargador, motor) cualquiera. Un fijo NO cuenta para un modulo de grupo: sus
        # operandos en 0x8000-0xBFFF son sus variables, no los datos del que este cargado.
        vis = [m2 for m2 in MODULOS if m2 == m or (g is not None and MODULOS[m2][4] == g) or g is None]
        refs_vis = {}
        for m2 in vis:
            for w, l in huecos.refs(todos[m2][0], MODULOS[m2][3], todos[m2][1], m2).items():
                refs_vis.setdefault(w, []).extend(l)
        r = explica(m, todos, refs_vis, ix)
        if escribe:
            _, txt = notas_a_mano(m)
            lineas = [MARCA_I] + ["D 0x%04X 0x%04X %s  %s" % e for e in r] + [MARCA_F]
            open(os.path.join(RAIZ, "src", m + ".notes"), "w", encoding="utf-8", newline="\n").write(
                (txt.rstrip("\n") + "\n" if txt.strip() else "") + "\n".join(lineas) + "\n")
        cuenta = {}
        for x, y, n, _ in r:
            k = n.split("_")[0]
            cuenta[k] = cuenta.get(k, 0) + y - x
        print("%-4s %s" % (m, " ".join("%s %d" % kv for kv in sorted(cuenta.items()))))


if __name__ == "__main__":
    main(sys.argv[1:])
