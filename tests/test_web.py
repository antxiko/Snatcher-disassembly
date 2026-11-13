"""La web, comprobada contra los listados y los discos: las cifras de la portada, los dibujos, las
traducciones del mapa, los pares de paginas y los nombres de otros juegos de la serie."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
DOCS = os.path.join(RAIZ, "docs")
DIBUJOS = os.path.join(DOCS, "imagenes", "dibujos")

# Los demas juegos de la serie (la lista de la serie). "Metal Gear" NO esta: en Snatcher es el robot
# navegador que acompana al protagonista (Metal Gear mk-II, en el texto y en la tabla de nombres del motor).
OTROS_JUEGOS = (
    "Tennis", "Pitfall", "Temptations", "Stardust", "Ale Hop", "Colt 36",
    "Antarctic", "Athletic Land", "Monkey Academy", "F-1 Spirit", "Pippols",
    "Time Pilot", "Frogger", "Super Cobra", "Billiards", "Mahjong",
    "Hyper Rally", "Nemesis", "Demonia", "Cabbage", "Hole in One",
    "Casio World Open", "3D Golf", "Konami's Baseball", "Yie Ar Kung-Fu",
    "King's Valley", "Sky Jaguar", "Mopi Ranger", "Descubrimiento",
    "War in Middle Earth", "Ping Pong", "Road Fighter",
    "Hyper Sports", "Hyper Olympic", "Goonies", "Knightmare", "Twin Bee",
    "Circus Charlie", "Comic Bakery", "Magical Tree",
    "King Kong", "Vampire Killer", "Q*bert", "Qbert", "Quarth",
    "Space Manbow", "Salamander", "Parodius", "Usas", "Galious",
    "Goemon", "Hinotori", "Shalom", "Rastan", "Dunk Shot", "Pennant",
    "Game Master", "Synthesizer", "Majutsushi", "Sparkie", "Juno First",
    "Crazy Train", "Pooyan", "Ski Command", "Exciting Baseball", "Exciting Jockey",
    "Pachinko", "Car Fighter", "Ice World", "Sindbad", "Eagle Fighter", "Exoide", "Ninpouchou",
    "Mangetsu", "Koneko", "Moai", "Stone of Wisdom", "Seal of Hades", "Youkai", "Issun", "Game Land",
    "Uranai", "Fortune", "omikuji",
)

PARES = [("THE-GAME.md", "EL-JUEGO.md"), ("THE-MAP.md", "EL-MAPA.md"), ("THE-MUSIC.md", "LA-MUSICA.md"),
         ("THE-TEXTS.md", "LOS-TEXTOS.md"),
         ("CURIOSITIES.md", "CURIOSIDADES.md"), ("UNDER-THE-HOOD.md", "POR-DENTRO.md")]


def lee(ruta):
    with open(ruta, encoding="utf-8") as f:
        return f.read()


def imagenes(texto):
    return re.findall(r'src="(?:\.\./)?imagenes/([^"]+)"', texto) + re.findall(r"\]\((?:\.\./)?imagenes/([^)]+)\)", texto)


class LasCifras(unittest.TestCase):
    def setUp(self):
        import contenido_web
        self.w = contenido_web

    def test_codigo_y_datos_de_los_17_modulos(self):
        import disco
        from modulos import MODULOS, bytes_de
        D = disco.discos()
        c = d = 0
        for m in MODULOS:
            p = os.path.join(RAIZ, "work", m + ".trace.json")
            if not os.path.exists(p):
                self.skipTest("falta make trace")
            n = sum(b - a for k, a, b in json.load(open(p))["blocks"] if k == "c")
            c += n
            d += len(bytes_de(m, D)) - n
        self.assertEqual((c, d), (self.w.CODIGO, self.w.DATOS))
        self.assertEqual(len(MODULOS), self.w.MODULOS)

    def test_rutinas_instrucciones_y_comentarios(self):
        import subprocess
        from modulos import MODULOS
        r = i = c = 0
        for m in MODULOS:
            out = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                                  os.path.join(RAIZ, "src", "snatcher_%s.asm" % m)],
                                 capture_output=True, text=True, check=True).stdout
            a, b, cc = re.search(r"de (\d+)\s+---- en total: (\d+) instrucciones, (\d+) comentarios", out).groups()
            r += int(a)
            i += int(b)
            c += int(cc)
        self.assertEqual((r, i, c), (self.w.RUTINAS, self.w.INSTRUCCIONES, self.w.COMENTARIOS))

    def test_sectores_ficheros_y_escenas(self):
        import disco
        import guion
        self.assertEqual(self.w.SECTORES, 3 * disco.N_SECTORES)
        self.assertEqual(self.w.FICHEROS, len(disco.ficheros(disco.discos())))
        self.assertEqual(self.w.ESCENAS, len(guion.grafo()))

    def test_dibujos(self):
        pngs = set(os.listdir(DIBUJOS))
        self.assertTrue(self.w.DIBUJOS_FUERA <= pngs)
        self.assertEqual(self.w.DIBUJOS, len(pngs - self.w.DIBUJOS_FUERA))

    def test_la_ficha_dice_los_tres_volcados(self):
        sha = open(os.path.join(RAIZ, "tools", "discos.sha1")).read().split()[0::2]
        self.assertEqual(tuple(sha), self.w.SHA1)
        for idioma in ("es", "en"):
            ficha = " ".join(self.w.PORTADA[idioma]["ficha"])
            for s in sha:
                self.assertIn(s[:8], ficha)


class LasPaginas(unittest.TestCase):
    def test_los_pares_existen_y_tienen_las_mismas_imagenes(self):
        for en, es in PARES:
            a = lee(os.path.join(DOCS, en))
            b = lee(os.path.join(DOCS, "es", es))
            self.assertEqual(sorted(imagenes(a)), sorted(imagenes(b)), en)

    def test_cada_imagen_nombrada_existe_y_no_esta_descartada(self):
        from contenido_web import DIBUJOS_FUERA
        for en, es in PARES:
            for t in (lee(os.path.join(DOCS, en)), lee(os.path.join(DOCS, "es", es))):
                for im in imagenes(t):
                    self.assertTrue(os.path.exists(os.path.join(DOCS, "imagenes", im)), im)
                    self.assertNotIn(os.path.basename(im), DIBUJOS_FUERA)

    def test_cada_musica_nombrada_existe_y_todas_se_usan(self):
        a = re.findall(r'src="musica/([^"]+)"', lee(os.path.join(DOCS, "THE-MUSIC.md")))
        b = re.findall(r'src="\.\./musica/([^"]+)"', lee(os.path.join(DOCS, "es", "LA-MUSICA.md")))
        self.assertEqual(a, b)
        self.assertEqual(sorted(a), sorted(os.listdir(os.path.join(DOCS, "musica"))))
        self.assertEqual(len(a), 45)

    def test_el_mapa_avisa_de_spoilers(self):
        self.assertIn("spoil", lee(os.path.join(DOCS, "THE-MAP.md")).lower())
        self.assertIn("destripa", lee(os.path.join(DOCS, "es", "EL-MAPA.md")))

    def test_las_traducciones_casan_con_el_japones(self):
        import traducciones
        t = traducciones.tabla()
        self.assertEqual(len(t), len(traducciones.FRASES) + len(traducciones.OPCIONES))


class OtrosJuegos(unittest.TestCase):
    def _revisa(self, ruta):
        texto = re.sub(r'data:image/[^"]+', "", lee(ruta))     # las imagenes embebidas de la portada no cuentan
        for j in OTROS_JUEGOS:
            self.assertNotIn(j, texto, "%s nombra %s" % (ruta, j))

    def test_la_web_no_nombra_otro(self):
        for raiz, _, ficheros in os.walk(DOCS):
            for fn in ficheros:
                if fn.endswith((".md", ".html")) and not fn.startswith("_"):
                    self._revisa(os.path.join(raiz, fn))

    def test_las_herramientas_de_la_web_no_nombran_otro(self):
        for fn in ("contenido_web.py", "make_web.py", "jekyll.py", "mapa_web.py", "estilo_web.py"):
            self._revisa(os.path.join(RAIZ, "tools", fn))


if __name__ == "__main__":
    unittest.main()
