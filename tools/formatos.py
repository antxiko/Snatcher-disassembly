#!/usr/bin/env python3
"""LOS FORMATOS DE LOS DATOS, byte a byte, escritos a partir del codigo que los lee.

LISTAS DE ORDENES DE ESCENA (ficheros 14-16): f05 lee 0x60 bytes desde la posicion que pide el guion
(0x65/0x73) a 0xB6A0 y f08 0x71B1 las ejecuta: un byte de orden (0 = fin; 1-0x26 por la tabla de
f08 0x71C6) y sus parametros (PARAMETROS; 0x04/0x0D llevan una lista de (palabra, byte) hasta la
palabra 0, que f08 0x7B88 lee DOS veces: primero quita esos objetos, despues los cambia de capa).
Cada fichero es una cadena de listas desde la posicion 0 (lista_cadena).

REGISTROS DE ESCENA Y DE OBJETO (ficheros 20-22): una cadena desde la posicion 0 de registros con
su largo en los 2 primeros bytes (incluidos), y palabras 0x0000 sueltas entre grupos; al final, un
resto que ya no es cadena. Un registro de ESCENA lleva +6 = 0x2A (sus ordenes empiezan detras de
una cabecera de 0x2A bytes); los demas son de OBJETO.
  escena (f08 0x70C2, en 0x9800): +0 largo, +2 desplazamiento (0xB5AC/0xB5AD), +4 forma (0/1),
     +6 0x2A, +8 fichero de graficos (bit 7: + disco), +9 posicion, +0x0D 8 colores (paleta 8-15,
     tabla f04 0xCD70), +0x15 7 palabras: patron de los colores 1-7 (0xFFFF ninguno; si no,
     4 bytes del fichero 3C desde N * 4), +0x25 (a 0xB596), +0x26 fila y columna, +0x28 alto y
     ancho (en casillas de 8 pixeles), +0x2A ordenes de animacion (f05 0x5ABD) hasta 0xE0.
  objeto (f08 0x7010): +0 largo, +4 (a +0x1F), +6 desplazamiento de sus animaciones, +8 fichero
     de graficos, +9 posicion, +0x0B numero del objeto - 1, +0x15 patrones como la escena.

GRAFICOS (ficheros 23-3A): f08 lee 0x2E00 bytes del fichero y posicion que dice el registro
(0x9808 fichero, con el bit 7 + disco; 0x9809 posicion) en 0x9000 y los descomprime a un bufer
de 8 lineas (0x8800, D * 0x20 bytes, D = el ancho en casillas de 8 pixeles) que va mandando a
la VRAM (pagina 1) franja a franja. Dos formas, segun +4 del registro (0x9804):

  forma 1 (0, f08 0x7717): un flujo de NIBBLES (alto primero). Control:
     c = 0          -> cabecera larga: dos nibbles mas = un byte b; b = 0 fin;
                       b con el bit 7: copia de b & 0x7F nibbles; sin el: repeticion b veces
     c con el bit 3 -> copia de c & 7 nibbles
     c sin el bit 3 -> repeticion: el nibble siguiente, c veces
     Cada nibble es un pixel (un indice de color); cada franja pasa por la tabla de patrones
     de 0x8000 (8 filas x 16 colores x 8 columnas: f08 0x7A55) antes de ir a la VRAM. Los
     OBJETOS (f08 0x7566) usan la misma forma 1, en dibujos de 0x40 bytes (16 x 8 pixeles).
  forma 2 (1, f08 0x77C9): POR PLANOS. Cabecera de 0x10 bytes: 8 sin uso aqui (se copian a
     0xD208) y 4 palabras = desplazamientos (desde el principio) de los planos de valor 8, 4, 2
     y 1. Cada plano es un flujo de bytes con control: 0 fin; bit 7 = copia de N bytes; sin el
     = el byte siguiente N veces. Cada byte da 8 pixeles (bit 7 el de la izquierda) y suma el
     valor del plano a los que tienen el bit. Si el primer byte del plano 8 es 0x80, ese plano
     esta lleno (todos los pixeles + 8) y no se lee. Cada franja sigue donde se quedo cada
     plano; se acaba cuando el plano 8 (o el 4, si el 8 esta lleno) llega a su 0 al empezar una
     franja. Cada nibble pasa por 0xD200 + nibble antes de la VRAM.

MUSICAS (ficheros 3E-40, f0D 0x8052): una palabra 0x0000 y una cadena de registros: 2 bytes de largo
(sin contarse) y los datos, que el controlador copia a su RAM libre (0xA520 en adelante). Los datos:
+0 que canales usa (bit 7 el 1 ... bit 0 el 8), +1 la prioridad, y una palabra por canal usado con el
desplazamiento de su flujo (cabecera de 0x12). Cada flujo: bytes de 0xD0 a 0xFE son ordenes (tabla de
f0D 0x8E37: octava, tempo, envolventes, vibrato, portamento, llamadas, repeticiones...), 0xFF acaba
el canal y lo demas son notas segun el modo del canal (f0D 0x86FD). La cobertura se mide EJECUTANDO
el controlador (tools/musica_leida.py: los bytes de cada musica que lee al tocarla hasta que da la
vuelta o se calla), en tools/musica_leida.json.

COTEJO (2026-11-14, tools/snatcher_run.py ejecutando f05 0x440D; tools/sonda_dibujo.py): el dibujo
d2 0x2AE (forma 2) y el d2 0x2CD (forma 1, con patrones en los colores 1 y 2) dan, descomprimidos
aqui, la misma pagina 0 que el motor en TODOS los pixeles salvo las casillas donde el motor pone
objetos encima (la ventana y el personaje del primero; las nueve ventanas del segundo).

Uso: formatos.py resumen        la cobertura de los ficheros 14-16, 20-22 y 23-3A, y los raros
     formatos.py sobras         lo que sobra: cabecera del empaquetador (00 y la palabra de largo
                                de la imagen siguiente, 2-4 bytes), relleno, copia de otro sitio
                                o suelto (tools/restos.py)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))


def forma1(datos, ancho):
    """(franjas, bytes leidos, nibbles que sobran al final). Cada franja = 8 lineas de ancho * 4
    bytes (dos pixeles por byte), tal como quedan en 0x8800 ANTES de la tabla de patrones."""
    n = ancho * 0x20
    pos = [0, True]                  # byte, nibble alto?

    def nib():
        b = datos[pos[0]]
        if pos[1]:
            pos[1] = False
            return b >> 4
        pos[1] = True
        pos[0] += 1
        return b & 15
    franjas, buf = [], []

    def pon(v):
        buf.append(v)
        if len(buf) == 2 * n:
            franjas.append(bytes((buf[i] << 4) | buf[i + 1] for i in range(0, 2 * n, 2)))
            buf.clear()
    while True:
        c = nib()
        if c == 0:
            b = (nib() << 4) | nib()
            if b == 0:
                break
            if b & 0x80:
                for _ in range(b & 0x7F):
                    pon(nib())
            else:
                v = nib()
                for _ in range(b):
                    pon(v)
        elif c & 8:
            for _ in range(c & 7):
                pon(nib())
        else:
            v = nib()
            for _ in range(c):
                pon(v)
    return franjas, pos[0] + (0 if pos[1] else 1), len(buf)


class Plano:
    """Un flujo de un plano de la forma 2: control (0 fin, bit 7 copia, si no repeticion)."""

    def __init__(self, datos, desde, valor):
        self.d, self.p, self.valor = datos, desde, valor
        self.modo, self.quedan, self.fin = None, 0, False
        self.maximo = desde

    def byte(self):
        """El byte siguiente del plano, o None si se acabo (control 0)."""
        if self.quedan == 0:
            c = self.d[self.p]
            self.p += 1
            if c == 0:
                self.fin = True
                self.maximo = max(self.maximo, self.p)
                return None
            self.quedan = c & 0x7F
            self.modo = "copia" if c & 0x80 else "repite"
            if self.modo == "repite":
                self.rep = self.d[self.p]
                self.p += 1
        self.quedan -= 1
        if self.modo == "copia":
            v = self.d[self.p]
            self.p += 1
        else:
            v = self.rep
        self.maximo = max(self.maximo, self.p)
        return v


def forma2(datos, ancho, tope=64):
    """(franjas, bytes leidos, None): cada franja = 8 lineas de ancho * 4 bytes, ANTES de 0xD200."""
    n = ancho * 0x20
    off = [datos[8 + 2 * i] | datos[9 + 2 * i] << 8 for i in range(4)]
    lleno8 = datos[off[0]] == 0x80
    planos = [Plano(datos, o, v) for o, v in zip(off, (8, 4, 2, 1))]
    if lleno8:
        planos[0].maximo = off[0] + 1
    franjas = []
    for k in range(tope):
        buf = [0] * (2 * n)
        acabado = False
        for i, pl in enumerate(planos):
            if i == 0 and lleno8:
                for j in range(2 * n):
                    buf[j] += 8
                continue
            j = 0
            while j < 2 * n:
                if pl.fin:
                    break
                v = pl.byte()
                if v is None:
                    # al empezar la franja, el plano que manda (8, o 4 si el 8 esta lleno) acaba
                    if j == 0 and k > 0 and (i == 0 or (i == 1 and lleno8)):
                        acabado = True
                    break
                for b in range(8):
                    if v & (0x80 >> b):
                        buf[j + b] += pl.valor
                j += 8
            if acabado:
                break
        if acabado:
            break
        franjas.append(bytes(((buf[i] & 15) << 4) | (buf[i + 1] & 15) for i in range(0, 2 * n, 2)))
    usados = max(max(p.maximo for p in planos), 0x10)
    return franjas, usados, None


PARAMETROS = {1: 2, 2: 4, 3: 4, 5: 0, 6: 2, 7: 0, 8: 2, 9: 0, 0x0A: 2, 0x0B: 4, 0x0C: 0, 0x0E: 0,
              0x0F: 0, 0x10: 4, 0x11: 2, 0x12: 2, 0x13: 0, 0x14: 4, 0x15: 4, 0x16: 4, 0x17: 4, 0x18: 0,
              0x19: 0, 0x1A: 7, 0x1B: 2, 0x1C: 4, 0x1D: 4, 0x1E: 0, 0x1F: 0, 0x20: 0, 0x21: 0, 0x22: 0,
              0x23: 4, 0x24: 0, 0x25: 0, 0x26: 4}
ESCENA = (1, 6, 8, 0x0A, 0x11, 0x1B)                            # la palabra: un registro de escena
OBJETO = (2, 3, 0x0B, 0x10, 0x14, 0x16, 0x17, 0x1C, 0x1D, 0x23)  # la primera palabra: un objeto


def lista(b, p):
    """([(orden, parametros)], fin) de la lista de ordenes de escena desde p; None si no lo es."""
    ords, q = [], p
    while q < len(b):
        o = b[q]
        q += 1
        if o == 0:
            return ords, q
        if o > 0x26:
            return None
        if o in (4, 0x0D):
            par = []
            while True:
                if q + 2 > len(b):
                    return None
                w = b[q] | b[q + 1] << 8
                q += 2
                if w == 0:
                    break
                par.append((w, b[q]))
                q += 1
            ords.append((o, par))
            continue
        n = PARAMETROS[o]
        if q + n > len(b):
            return None
        ords.append((o, bytes(b[q:q + n])))
        q += n
    return None


def lista_cadena(b):
    """([(desde, hasta, ordenes)], fin): las listas una tras otra desde 0, y donde se acaba."""
    out, p = [], 0
    while p < len(b):
        r = lista(b, p)
        if r is None:
            break
        out.append((p, r[1], r[0]))
        p = r[1]
    return out, p


def cadena20(b):
    """([(posicion, largo)], fin): los registros encadenados desde 0 (0x0000 = separador)."""
    p, out = 0, []
    while p + 2 <= len(b):
        n = b[p] | b[p + 1] << 8
        if n == 0:
            p += 2
            continue
        if n < 4 or n > 0x800 or p + n > len(b):
            break
        out.append((p, n))
        p += n
    return out, p


def es_escena(r):
    return (r[6] | r[7] << 8) == 0x2A


def graficos_de(r, disco):
    """(fichero, posicion) de los graficos de un registro del fichero 20 + disco (0-2)."""
    f = r[8]
    return ((f & 0x7F) + disco if f & 0x80 else f), r[9] | r[10] << 8


def descomprime(r, datos):
    """(franjas, bytes leidos, nibbles que sobran, alto que pide) de los graficos de un registro."""
    if es_escena(r):
        fr, usados, resto = (forma1 if r[4] == 0 else forma2)(datos, r[0x29])
        return fr, usados, resto, r[0x28]
    fr, usados, resto = forma1(datos, 2)                    # objetos: dibujos de 0x40 bytes
    return fr, usados, resto, None


def mide():
    """Todo lo que se sabe medir: {'listas': ..., 'registros': ..., 'graficos': ..., 'raros': [...]}"""
    import guion
    out = {"listas": {}, "registros": {}, "graficos": {}, "raros": []}
    for d in range(3):
        b = guion.fichero(0x14 + d)
        ls, fin = lista_cadena(b)
        out["listas"][0x14 + d] = (len(ls), fin, len(b))
    usados = {}
    out["inicios"] = {}
    for d in range(3):
        b = guion.fichero(0x20 + d)
        regs, fin = cadena20(b)
        ne = sum(1 for p, n in regs if es_escena(b[p:p + n]))
        out["registros"][0x20 + d] = (len(regs), ne, fin, len(b))
        for p, n in regs:
            r = b[p:p + n]
            gf, gp = graficos_de(r, d)
            fr, us, resto, alto = descomprime(r, guion.fichero(gf)[gp:gp + 0x2E00])
            usados.setdefault(gf, set()).update(range(gp, gp + us))
            out["inicios"].setdefault(gf, set()).add(gp)
            if (alto is not None and len(fr) != alto) or resto:
                out["raros"].append((d + 1, p, "escena" if alto is not None else "objeto", len(fr), alto, resto))
    import musicas
    out["musica"] = {}
    for d in range(3):
        regs = musicas.registros(d)
        fin = regs[-1][0] + 2 + len(regs[-1][1])
        out["musica"][0x3E + d] = (len(regs), fin, len(guion.fichero(0x3E + d)))
    for gf in sorted(usados):
        out["graficos"][gf] = (len(usados[gf]), len(guion.fichero(gf)), usados[gf])
    return out


def resumen():
    m = mide()
    print("LISTAS DE ESCENA (14-16)")
    for f, (n, fin, largo) in m["listas"].items():
        print("  f%02X: %d listas encadenadas, hasta 0x%X de 0x%X" % (f, n, fin, largo))
    print("REGISTROS (20-22)")
    for f, (n, ne, fin, largo) in m["registros"].items():
        print("  f%02X: %d registros (%d escenas, %d objetos), hasta 0x%X de 0x%X" % (f, n, ne, n - ne, fin, largo))
    print("MUSICAS (3E-40)")
    for f, (n, fin, largo) in m["musica"].items():
        print("  f%02X: %d musicas encadenadas desde 2, hasta 0x%X de 0x%X" % (f, n, fin, largo))
    print("GRAFICOS (23-3A): bytes que descomprime algun registro")
    for f, (n, largo, _) in m["graficos"].items():
        print("  f%02X: %d de %d" % (f, n, largo))
    print("RAROS (franjas distintas del alto, o nibbles que sobran al acabar):")
    for x in m["raros"]:
        print("  disco %d 0x%04X %s: %d franjas, alto %s, sobran %s" % x)


def tramos_sobrantes(m=None):
    """[(fichero, desde, hasta)]: lo que no es lista, registro ni grafico descomprimido."""
    import guion
    m = m or mide()
    out = []
    for f, (n, fin, largo) in m["listas"].items():
        if fin < largo:
            out.append((f, fin, largo))
    for f, (n, ne, fin, largo) in m["registros"].items():
        if fin < largo:
            out.append((f, fin, largo))
    for f, (n, fin, largo) in m["musica"].items():
        if fin < largo:
            out.append((f, fin, largo))
    for f, (n, largo, usados) in m["graficos"].items():
        i = 0
        while i < largo:
            if i in usados:
                i += 1
                continue
            j = i
            while j < largo and j not in usados:
                j += 1
            out.append((f, i, j))
            i = j
    return out


def es_cabecera(f, a, e, m):
    """Un tramo de 2 a 5 bytes justo delante de una imagen: la palabra de largo del empaquetador
    (y uno a tres 00 delante) que el motor no lee: va a los graficos por la posicion del registro.
    Medido: en 363 de 396 imagenes seguidas, la palabra + su posicion da el 00 de la siguiente."""
    if f not in m["graficos"] or not 2 <= e - a <= 5 or e not in m["inicios"].get(f, ()):
        return False
    import guion
    g = guion.fichero(f)
    return e - a == 2 or not any(g[a:e - 2])


def sobras():
    """Cada tramo sobrante partido en relleno / copia de otro sitio / suelto (tools/restos.py)."""
    import restos
    fs = restos.ficheros()
    ix = restos.indice(fs)
    tot = {}
    m = mide()
    for f, a, e in tramos_sobrantes(m):
        if es_cabecera(f, a, e, m):
            tot["cabecera"] = tot.get("cabecera", 0) + e - a
            continue
        r = restos.explica(fs, ix, f, a, e)
        t = {}
        for k, x, y, _ in r:
            t[k] = t.get(k, 0) + y - x
            tot[k] = tot.get(k, 0) + y - x
        print("f%02X %5X-%5X %5d: %s" % (f, a, e, e - a, ", ".join("%s %d" % kv for kv in sorted(t.items()))))
    print("total:", ", ".join("%s %d" % kv for kv in sorted(tot.items())))


def main():
    if sys.argv[1] == "resumen":
        resumen()
    elif sys.argv[1] == "sobras":
        sobras()


if __name__ == "__main__":
    main()
