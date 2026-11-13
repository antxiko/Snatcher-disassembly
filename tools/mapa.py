#!/usr/bin/env python3
"""El mapa de los tres discos: que es cada fichero de la tabla del cargador y quien lo lee.

Cada disco esta partido ENTERO en ficheros (la tabla de 0xC6CC: un fichero va de su
primer sector al siguiente comienzo del mismo disco). Aqui va, para cada fichero, que
es y donde esta medido (el codigo que lo lee). Los ficheros que son codigo estan en
tools/modulos.py; si el modulo no cubre el fichero entero, lo que sobra se dice aqui.

Uso: mapa.py              un renglon por fichero
     mapa.py sectores     disco, sectores y fichero de cada tramo
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco                    # noqa: E402
from modulos import MODULOS     # noqa: E402

# Los ficheros que van por triplicado (uno en cada disco): el motor los pide con el
# numero del disco 1 y les suma el disco que esta metido (0xB701) en 0x44F8.
POR_DISCO = {
    0x0E: ("texto", "PAGINAS DE TEXTO del disco {d}: palabras Shift-JIS y codigos 0xFFxx/0xFDxx; 0x400 en 0x9000 "
                    "(f05 0x732B) o, con cabecera 0xFD03-06, en 0x9400 (f05 0x7354); 0x44EA suma 3 si la posicion es impar"),
    0x11: ("guion", "GUION del disco {d}: las posiciones impares de 0x44EA (0x0E + 3) y la precarga de f04 0xCB71 "
                    "(registros de palabras que acaban en 0xFFFF)"),
    0x14: ("escenas", "registros de 0x60 bytes del disco {d}: f05 0x6E9E (precarga) y 0x445E (a 0xB6A0, que lee f08 0x71AA)"),
    0x17: ("escenas", "registros del disco {d}: f05 0x72D7 (0x200 a 0xA000) y f04 0xCB0E (precarga de 0x204)"),
    0x1A: ("escenas", "registros del disco {d}: f05 0x72E5 (0x500 a 0xA200) y f04 0xCB3D (precarga de 0x504)"),
    0x1D: ("escenas", "registros del disco {d}: f05 0x4CE0 y 0x72F3 (0xA00 a 0xA900) y f04 0xCB6B (precarga de 0xA04)"),
    0x20: ("escenas", "registros de GRAFICOS del disco {d}: 0x800 en 0x9800 (f08 0x70EF, cabecera de 2 bytes = largo; "
                      "f05 0x6EC1 en la precarga); dicen que fichero de graficos y desde donde"),
    0x3E: ("musica", "MUSICAS del disco {d}: f0D 0x8068 (cabecera de 2 bytes) y 0x80A3, a los bancos 6-7"),
}
GRAFICOS = range(0x23, 0x3B)   # 8 por disco: f08 0x707F/0x710D leen 0x2E00 a los bancos 4-5 en 0x9000

SUELTOS = {
    0x3B: ("fuente", "FUENTE KANJI (dibujos): f0B 0xD23B y 0xD25D, a la RAM principal 0x4E00-0xB5FF"),
    0x3C: ("fuente", "f0B 0xD26B: 0x600 a la RAM principal en 0xBA00"),
    0x3D: ("fuente", "FUENTE KANJI (indice): 1612 codigos Shift-JIS; f0B 0xD222, a la RAM principal 0x4000"),
    0x41: ("final", "datos del programa del disco 2 (f0A): f04 0xC5A0 (0x1E00 al banco 0 en 0x8200) y 0xC5B8 (0x2000 al banco 1)"),
    0x42: ("musica", "datos del controlador de sonido: f04 0xD294, 0x400 a 0xA120 en los bancos 6-7"),
    0x43: ("partidas", "PARTIDAS GUARDADAS: f09 0x7175 las lee y 0x71E5 las escribe (BDOS 0x30)"),
}


def describe(i, dd):
    """(tipo, descripcion) del fichero i (disco dd 0-2)."""
    mods = [m for m, v in MODULOS.items() if v[0] == i]
    if mods:
        return ("codigo", "modulo %s: %s" % (mods[0], MODULOS[mods[0]][5]))
    for base, (t, txt) in POR_DISCO.items():
        if base <= i < base + 3:
            return (t, txt.format(d=i - base + 1))
    if i in GRAFICOS:
        return ("graficos", "GRAFICOS del disco %d: los lee f08 (0x707F, 0x710D) donde digan los registros de 0x20-0x22"
                % (dd + 1))
    if i in SUELTOS:
        return SUELTOS[i]
    return ("?", "?")


def main():
    d = disco.discos()
    fs = disco.ficheros(d)
    if len(sys.argv) > 1 and sys.argv[1] == "sectores":
        for dd in range(3):
            for i, d2, s, k in sorted((x for x in fs if x[1] == dd), key=lambda x: x[2]):
                print("disco %d %4d-%4d f%02X %-8s %s" % (dd + 1, s, s + k - 1, i, *describe(i, dd)))
        return
    for i, dd, s, k in fs:
        t, txt = describe(i, dd)
        print("f%02X disco %d %4d+%3d %-8s %s" % (i, dd + 1, s, k, t, txt))


if __name__ == "__main__":
    main()
