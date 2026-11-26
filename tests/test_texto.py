"""Los textos de textos/ cortados donde entra el guion (lo encontro FX, 2026-11).

Toda posicion a la que el guion manda leer una pagina (orden 0x57) tiene que ser el principio
de una pagina en textos/: si no, la pagina sale con lo de delante pegado (en f12 0x6637 salia
"f9" delante del texto del jefe Cunningham).
"""
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def hace_falta_los_discos(test):
    for n in ("snatcher1.dsk", "snatcher2.dsk", "snatcher3.dsk"):
        if not os.path.exists(os.path.join(RAIZ, n)):
            test.skipTest("sin %s" % n)


def paginas_de(f):
    with open(os.path.join(RAIZ, "textos", "f%02X.txt" % f), encoding="utf-8") as fh:
        return {int(m.group(1), 16): m.group(2) for m in re.finditer(r"^\[([0-9A-F]{5})\] (.*)$", fh.read(), re.M)}


class LasPaginas(unittest.TestCase):
    def test_el_guion_entra_siempre_al_principio_de_una_pagina(self):
        hace_falta_los_discos(self)
        import texto
        fuera = []
        for f, ps in texto.apuntadas().items():
            inicios = paginas_de(f)
            fuera += ["f%02X %05X" % (f, p) for p in sorted(ps) if p not in inicios]
        self.assertEqual(fuera, [])

    def test_cunningham_sin_nada_delante(self):
        self.assertTrue(paginas_de(0x12)[0x6639].startswith("[局長]"))

    def test_los_restos_marcados(self):
        """Cada FFFF FFFE (fin de fichero de la herramienta) y lo de detras hasta la primera pagina
        con texto salen como lo que son; ni una entrada del guion cae dentro."""
        hace_falta_los_discos(self)
        import disco
        import texto
        d = disco.discos()
        fs = {i: d[dd][s * 512:(s + k) * 512] for i, dd, s, k in disco.ficheros(d)}
        r = {f: texto.restos(fs[f], texto.INICIO[f], texto.FIN.get(f, len(fs[f]))) for f in texto.INICIO}
        self.assertEqual(r[0x0E], [(0x66BE, 0x6802)])
        self.assertEqual(r[0x13], [(0xD83B, 0xDA97), (0xE579, 0xE639), (0xE65D, 0xE851)])
        entra = texto.apuntadas()
        for f, tramos in r.items():
            pags = paginas_de(f)
            for a, z in tramos:
                self.assertTrue(pags[a].startswith("[no es texto"), "f%02X %05X" % (f, a))
                self.assertFalse([p for p in entra[f] if a <= p < z], "f%02X %05X" % (f, a))

    def test_cada_traduccion_con_su_frase(self):
        """La tabla de traducciones empareja POR ORDEN con lo que da el mapa: si una frase
        entra o sale, las de detras se corren sin que cambie la cuenta. Unas parejas fijas."""
        hace_falta_los_discos(self)
        import traducciones
        t = traducciones.tabla()
        self.assertEqual(t["『ＱＵＥＥＮ』病院です"][0], "'QUEEN' hospital here.")
        self.assertEqual(t["『ＱＵＥＥＮ』病院に着きました"][0], "We have arrived at 'QUEEN' hospital")
        self.assertEqual(t["あっ！これは・・・"][0], "Ah! This is...")
        self.assertEqual(t["パソコン壊す"][0], "smash the computer")
        self.assertEqual(t["書斎へ戻る"][0], "back to the study")


if __name__ == "__main__":
    unittest.main()
