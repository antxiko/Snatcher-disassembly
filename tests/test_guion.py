"""El guion leido como lo lee el motor: lo que encontro FX (2026-11) al traducir el juego.

- 0x33 y 0x3D llevan su palabra de musica (dos si la primera es 0xEExx sin ser 0xEEFF): detras
  ya no queda ningun trozo suelto que parezca texto.
- 0x23 y 0x7F llevan una lista de posiciones hasta la orden siguiente; las que caen en el rango
  de las letras ya no salen como texto.
- El menu 1 no es un registro del fichero 1A: quita el menu; el grafo no lo cuenta.
"""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def guion(test):
    for n in ("snatcher1.dsk", "snatcher2.dsk", "snatcher3.dsk"):
        if not os.path.exists(os.path.join(RAIZ, n)):
            test.skipTest("sin %s" % n)
    import guion as g
    return g


class LasOrdenes(unittest.TestCase):
    def test_nada_suelto_detras_de_la_musica(self):
        g = guion(self)
        raros = 0
        for d in range(3):
            f = g.fichero(0x1A + d)
            fs = g.fichas(f, 0, len(f), corta=False)
            for i, t in enumerate(fs[:-1]):
                if isinstance(t, list) and t[0] in (0x33, 0x3D) and isinstance(fs[i + 1], tuple):
                    raros += 1
        self.assertEqual(raros, 0)          # eran 324 con el guion de antes

    def test_las_listas_no_son_texto(self):
        g = guion(self)
        fs = g.escena(0, 0x158E)
        self.assertEqual(fs[0], [0x7F, [0xFE01, 0x30B4, 0xFE02, 0x0C62, 0x015E, 0x0C32,
                                        0xFE03, 0x30BD, 0x4E4D, 0x4056]])
        self.assertIn([0x23, [0x023F, 0x0625, 0x8E51, 0x8C1F, 0x8486]], fs)

    def test_ningun_menu_en_posicion_impar(self):
        g = guion(self)
        gr = g.grafo()
        impares = sorted({(k, m) for k, n in gr.items() for m in n.get("menus", []) if m & 1})
        self.assertEqual(impares, [])       # el menu 1 salia en siete escenas
        self.assertEqual(len(gr), 251)


if __name__ == "__main__":
    unittest.main()
