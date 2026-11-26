#!/usr/bin/env python3
"""El texto de Snatcher: lee los ficheros de paginas (0x0E-0x10) palabra a palabra
como lo hace el interprete de texto del motor (f05 0x76B4).

Formato (medido en el motor):
  0xFFxx   codigo de control. 0x25 salto de linea (y 0x0D0A, que 0x7895 cambia por
           0xFF25); 0x2B fin de pagina (y cualquier xx fuera de 0x25-0x54, 0x76E5);
           llevan parametros (palabras detras): 0x2E color (0x7834), 0x30 (0x784C),
           0x33 orden al cargador (0x7723, call 0xC7D2), 0x37 dos (0x771A -> 0x5317),
           0x3B escribe un byte en una direccion (0x7745 -> 0x41D6: direccion, valor).
  0xFDxx   nombre de quien habla: 0x01-0x2E de la tabla de 0x700C del motor, el resto de
           0x7077; 0xFD00 = sigue en el texto de 0x6FF0 y vuelve (0x78A3, 0x791B).
  0x00xx   pausa (0x76C5: pone 0xDB7D).
  otro     un caracter Shift-JIS (0x7517 lo dibuja con la fuente kanji).

Los ficheros 0x11-0x13 son igual, pero en posiciones IMPARES: el motor (0x44EA) lee el
0x0E (+disco) si la posicion es par y el 0x11 (+disco) si es impar.

Donde acaba el texto: FIN guarda, por fichero, el final de la ultima pagina buena
(medido con `texto.py --fin`: detras, en una ventana de 64 palabras, mas de 8 que no son
Shift-JIS). Lo de detras es un resto (tools/restos.py).

Uso: texto.py <fichero hex>          la pagina de cada posicion, en Shift-JIS legible
     texto.py --cuenta               palabras de cada clase en 0x0E-0x13
     texto.py --fin                  donde acaba el texto de cada fichero
     texto.py --escribe <dir>        textos/<fichero>.txt de los seis
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco    # noqa: E402

PARAMS = {0x2E: 1, 0x30: 1, 0x33: 1, 0x37: 2, 0x3B: 2}
NOMBRE_FF = {0x25: "\n", 0x2B: "[fin]"}


def palabras(b, o=0):
    """(posicion, clase, valor, params) de cada palabra desde o hasta el final."""
    i = o
    while i + 1 < len(b):
        w = b[i] | b[i + 1] << 8
        if w == 0x0D0A:
            w = 0xFF25
        hi, lo = w >> 8, w & 255
        if hi == 0xFF:
            n = PARAMS.get(lo, 0) if 0x25 <= lo <= 0x54 else 0
            ps = [b[i + 2 + 2 * k] | b[i + 3 + 2 * k] << 8 for k in range(n)]
            yield i, "ff", lo, ps
            i += 2 + 2 * n
        elif hi == 0xFD:
            yield i, "fd", lo, []
            i += 2
        elif hi == 0:
            yield i, "pausa", lo, []
            i += 2
        else:
            yield i, "car", w, []
            i += 2


_NOMBRES = {}


def nombres():
    """{xx de 0xFDxx: nombre}, leido de la tabla de 0x700C del motor (0x78C7): cada
    entrada apunta a un byte de color y palabras Shift-JIS hasta 0xFFxx. 0xFD00 es el
    texto de 0x6FF0 (el nombre del protagonista)."""
    if not _NOMBRES:
        from modulos import bytes_de
        m = bytes_de("f05")

        def lee(a):
            s, i = "", a + 1
            while m[i - 0x4000 + 1] != 0xFF:
                s += bytes([m[i - 0x4000 + 1], m[i - 0x4000]]).decode("cp932", "replace")
                i += 2
            return s.strip("　")
        _NOMBRES[0] = lee(0x6FEF)
        for k in range(0x2E):
            a = m[0x300C + 2 * k] | m[0x300D + 2 * k] << 8
            n = lee(a)
            if n:
                _NOMBRES[k + 1] = n
    return _NOMBRES


def legible(clase, v, ps):
    if clase == "car":
        try:
            return bytes([v >> 8, v & 255]).decode("cp932")
        except UnicodeDecodeError:
            return "{%04X}" % v
    if clase == "ff":
        if v in NOMBRE_FF:
            return NOMBRE_FF[v]
        return "[FF%02X%s]" % (v, "".join(" %04X" % p for p in ps))
    if clase == "fd":
        n = nombres().get(v)
        return "[%s]" % n if n else "[nombre %02X]" % v
    return "[pausa %02X]" % v


FIN = {0x10: 0xB03C, 0x11: 0x96E7, 0x12: 0xFBDD}
INICIO = {0x0E: 0, 0x0F: 0, 0x10: 0, 0x11: 1, 0x12: 1, 0x13: 1}


def valido(w):
    try:
        bytes([w >> 8, w & 255]).decode("cp932")
        return True
    except UnicodeDecodeError:
        return False


def fin_medido(b, o):
    ws = list(palabras(b, o))
    malo = [1 if cl == "car" and not valido(v) else 0 for _, cl, v, _ in ws]
    for k, (p, cl, v, _) in enumerate(ws):
        if cl == "ff" and v in (0x2B, 0xFF) and sum(malo[k + 1:k + 65]) > 8:
            return p + 2
    return None


def apuntadas():
    """{fichero: posiciones} a las que el guion manda leer una pagina (orden 0x57), escena a
    escena y menu a menu como el motor (tools/guion.py)."""
    import guion
    gr = guion.grafo()
    r = {f: set() for f in INICIO}
    for k, n in gr.items():
        d = int(k.split(":")[0]) - 1
        for p in n.get("paginas", []):
            r[(0x11 if p & 1 else 0x0E) + d].add(p)
        for m in n.get("menus", []):
            for x in guion.menu(d, m):
                if isinstance(x, list) and x[0] == 0x57 and x[1]:
                    q = x[1][0]
                    r[(0x11 if q & 1 else 0x0E) + d].add(q)
    return r


def _tiene_texto(x):
    """Lleva letras japonesas y nada de lo que no es texto ({xxxx}, FFFE, pausa FF)."""
    jp = sum(1 for c in x if 0x3040 <= ord(c) <= 0x30FF or 0x4E00 <= ord(c) <= 0x9FFF)
    return jp > 0 and "{" not in x and "[FFFE]" not in x and "[pausa FF]" not in x


def restos(b, o, fin):
    """[(ini, fin)] de los trozos que no son texto: cada FFFF FFFE -la marca de fin de fichero
    de la herramienta con la que se escribieron los textos- y lo que queda detras de otra
    version del fichero (pausas, trozos de guion de menu, el final de una pagina repetida) hasta
    la primera pagina con texto. (Detras de las marcas de 13, 50 de las 54 paginas con texto son
    copias exactas de paginas de antes; no se sabe si el motor llega a ellas: se dejan.)
    Medido: 0E 0x66BE (un trozo de guion de menu hasta 0x6802), 13 0xD83B, 0xE579 y 0xE65D, y al
    final de 0F y 12 (en 10 y 11 la marca cae detras de FIN). Lo encontro FX (2026-11)."""
    marcas = [i for i in range(o, len(b) - 3, 2) if b[i:i + 4] == bytes([0xFF, 0xFF, 0xFE, 0xFF])]
    if not marcas:
        return []
    vistas, out = set(), []
    todas = _paginas_crudas(b, o, len(b))
    for m in marcas:
        if m >= fin:
            continue
        hasta = fin
        for p, x in todas:
            if p <= m:
                vistas.add(x)
                continue
            if p > m + 2 and _tiene_texto(x):
                hasta = min(p, fin)
                break
        out.append((m, hasta))
    return out


def _paginas_crudas(b, o, fin):
    out, cur, ini = [], [], o
    for i, cl, v, ps in palabras(b[:fin], o):
        if cl == "ff" and v in (0x2B, 0xFF):
            out.append((ini, "".join(cur)))
            cur, ini = [], i + 2
        else:
            cur.append(legible(cl, v, ps))
    return out


def paginas(b, o, fin, entradas=()):
    """[(posicion, texto)] de las paginas desde o hasta fin. Si el guion entra en mitad de una
    (entradas), se corta ahi: lo de delante sale aparte, marcado como que el guion no lo lee.
    Pasa en 0E/0F/10 0x0002 y 0x0018 (paginas de control), 12/13 0x0003 (delante, una pausa 0x0000)
    y 12 0x6639 (delante, la palabra 0x6639). Lo encontro FX (2026-11) al traducir el juego."""
    out, cur, ini = [], [], o
    salta = {a: z for a, z in restos(b, o, fin)}
    hasta = None
    for i, cl, v, ps in palabras(b[:fin], o):
        if hasta is not None:
            if i < hasta:
                continue
            cur, ini, hasta = [], i, None
        if i in salta:
            if cur:
                out.append((ini, "".join(cur)))
            out.append((i, "[no es texto: fin de fichero FFFF FFFE y restos de otra version, hasta %05X]"
                        % salta[i]))
            cur, hasta = [], salta[i]
            continue
        if i in entradas and i != ini:
            out.append((ini, "".join(cur) + "[el guion no lee esto: entra en %05X]" % i))
            cur, ini = [], i
        t = legible(cl, v, ps)
        if cl == "ff" and v in (0x2B, 0xFF):
            out.append((ini, "".join(cur) + ("" if v == 0x2B else "[FFFF]")))
            cur, ini = [], i + 2
        else:
            cur.append(t)
    if cur:
        out.append((ini, "".join(cur)))
    return out


def main(argv):
    d = disco.discos()
    fs = {i: d[dd][s * 512:(s + k) * 512] for i, dd, s, k in disco.ficheros(d)}
    if argv[0] == "--cuenta":
        for f in (0x0E, 0x0F, 0x10, 0x11, 0x12, 0x13):
            c = {}
            for _, cl, v, _ in palabras(fs[f]):
                c[cl] = c.get(cl, 0) + 1
            print("f%02X %s" % (f, c))
        return
    if argv[0] == "--fin":
        for f in INICIO:
            r = fin_medido(fs[f], INICIO[f])
            print("f%02X %s de %X" % (f, "%X" % r if r else "-", len(fs[f])))
        return
    if argv[0] == "--escribe":
        os.makedirs(argv[1], exist_ok=True)
        for f in INICIO:
            fin = FIN.get(f, len(fs[f]))
            if f == 0x0E:
                entra = apuntadas()
            with open(os.path.join(argv[1], "f%02X.txt" % f), "w", encoding="utf-8", newline="\n") as o:
                o.write("# Fichero 0x%02X (disco %d): paginas de texto, una por bloque; [posicion] = desplazamiento\n"
                        "# en el fichero (el que pone el guion). Sale de tools/texto.py; hasta 0x%X.\n\n"
                        % (f, (f - 0x0E) % 3 + 1, fin))
                for p, t in paginas(fs[f], INICIO[f], fin, entra[f]):
                    o.write("[%05X] %s\n" % (p, t.replace("\n", "\n        ")))
        return
    f = int(argv[0], 16)
    out = []
    for i, cl, v, ps in palabras(fs[f]):
        t = legible(cl, v, ps)
        if t == "[fin]":
            out.append("[fin %05X]\n" % i)
        else:
            out.append(t)
    sys.stdout.reconfigure(encoding="utf-8")
    print("".join(out))


if __name__ == "__main__":
    main(sys.argv[1:])
