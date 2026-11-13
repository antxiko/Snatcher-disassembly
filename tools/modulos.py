#!/usr/bin/env python3
"""Los modulos de CODIGO de los tres discos: de que fichero salen, cuanto se lee y donde se ejecutan.

Un modulo se llama como el fichero de la tabla del cargador (0xC6CC) del que sale. Lo
que no esta aqui es dato (lo explica tools/mapa.py). Cada direccion de carga esta
medida en el codigo que lee el fichero (la columna `quien`).

GRUPO: que esta en memoria a la vez. None = fijo (cargador en 0xC000, motor en los
bancos 0-1 del cartucho = 0x4000-0x7FFF). Los demas comparten la pagina 2 (0x8000-
0xBFFF) o se cargan encima de otro y solo se ven con su grupo.

Uso: modulos.py lista          nombre fichero desde largo org
     modulos.py org <nombre>
     modulos.py corta          escribe work/<nombre>.bin
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disco   # noqa: E402

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")

# nombre: (fichero, desde, largo, org, grupo, quien lo carga y que es)
MODULOS = {
    "f00": (0x00, 0, 0x200, 0xC000, "arranque", "sector 0 del disco 1: arranque (el MSX lo lee en 0xC000 y llama 0xC01E)"),
    "f01": (0x01, 0, 0x200, 0xC000, "arranque", "sector 0 del disco 2 (salta a 0xB000 sin mirar)"),
    "f02": (0x02, 0, 0x200, 0xC000, "arranque", "sector 0 del disco 3 (igual que el del disco 2)"),
    "f03": (0x03, 0, 0x200, 0xB000, "arranque", "sector 1 del disco 1: f00 0xC03C lo lee en 0xB000; lee el cargador"),
    "f04": (0x04, 0, 0x1600, 0xC000, None, "EL CARGADOR: f03 lee los sectores 2-12 en 0xC000"),
    "f05": (0x05, 0, 0x4000, 0x4000, None, "EL MOTOR: f04 0xD251/0xD26A lo lee a los bancos 0-1 del cartucho (0x4000-0x7FFF)"),
    "f06": (0x06, 0, 0x600, 0x8000, "f06", "puesta en marcha: f05 0x409C lo lee en 0x8000 (estado 0 de 0xDB10)"),
    "f0B": (0x0B, 0, 0x200, 0xD200, "f0B", "f06 0x8084 lo lee en 0xD200: carga la fuente a la RAM y f08 a la VRAM"),
    "f46": (0x46, 0, 0x400, 0x8000, "f46", "f04 0xD2D8 lo lee al banco 2 en 0x8000 (call 0x8000/0x8164/0x80B8)"),
    "f0D": (0x0D, 0, 0x1E00, 0x8000, "sonido", "controlador de sonido: f04 0xD286 lo lee a los bancos 6-7 (0x8000)"),
    "f08": (0x08, 0, 0x1000, 0x7000, "m7", "otra parte alta del motor: f0B 0xD288 lo guarda en la VRAM 0x18000"),
    "f09": (0x09, 0, 0x200, 0x7000, "m7b", "parche de 0x7000-0x71FF: f04 0xC53F lo lee al banco 1 (0x9000 = 0x7000)"),
    "f07": (0x07, 0, 0x800, 0x9000, "f07", "f04 0xC569 lo lee en 0x9000; f05 0x466F lo llama"),
    "f0C": (0x0C, 0, 0x400, 0x9400, "f0C", "f05 0x7987 lo lee en 0x9400 (0xDBB7 = 1); f05 0x4532 salta a 0x9402"),
    "f45": (0x45, 0, 0x400, 0x9400, "f45", "f04 0xC5D7 lo lee en 0x9400 (0xDBBE bits 0 y 7); f05 0x457F salta a 0x940A"),
    "f0A": (0x0A, 0, 0x3800, 0x8000, "f0A", "OTRO PROGRAMA: f04 0xC5BE lo lee en 0x8000 y salta a 0x8056"),
    "f44": (0x44, 0, 0x1200, 0x6000, "f44", "EL DEPURADOR de Konami: solo lo carga f05 0x40BF, en un estado que nunca se usa"),
}


def bytes_de(nombre, d=None):
    f, desde, largo, org, g, _ = MODULOS[nombre]
    d = d or disco.discos()
    for i, dd, s, k in disco.ficheros(d):
        if i == f:
            b = d[dd][s * disco.SECTOR + desde:s * disco.SECTOR + desde + largo]
            assert len(b) == largo, nombre
            return b
    raise KeyError(nombre)


def situacion(nombre, d=None):
    """(disco 0-2, desplazamiento en bytes dentro del disco, largo)"""
    f, desde, largo, org, g, _ = MODULOS[nombre]
    d = d or disco.discos()
    for i, dd, s, k in disco.ficheros(d):
        if i == f:
            return dd, s * disco.SECTOR + desde, largo
    raise KeyError(nombre)


def main():
    if sys.argv[1] == "lista":
        for n, (f, desde, largo, org, g, q) in MODULOS.items():
            print("%-4s %02X %05X %05X %04X  %s" % (n, f, desde, largo, org, q))
    elif sys.argv[1] == "org":
        print("0x%04X" % MODULOS[sys.argv[2]][3])
    elif sys.argv[1] == "corta":
        d = disco.discos()
        os.makedirs(os.path.join(RAIZ, "work"), exist_ok=True)
        for n in MODULOS:
            open(os.path.join(RAIZ, "work", n + ".bin"), "wb").write(bytes_de(n, d))


if __name__ == "__main__":
    main()
