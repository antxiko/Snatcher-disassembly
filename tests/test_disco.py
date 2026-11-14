"""Lo que el desensamblado afirma de los tres discos, comprobado sobre los discos."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco                                   # noqa: E402
from modulos import MODULOS, bytes_de, situacion   # noqa: E402

D = disco.discos()


def mod(m):
    return bytes_de(m, D)


def w(b, org, a):
    return b[a - org] | b[a - org + 1] << 8


class Discos(unittest.TestCase):
    def test_sha1_de_los_tres_discos(self):
        for ln in open(os.path.join(RAIZ, "tools", "discos.sha1")):
            h, n = ln.split()
            self.assertEqual(hashlib.sha1(open(os.path.join(RAIZ, n), "rb").read()).hexdigest(), h, n)

    def test_tabla_de_ficheros(self):
        f = disco.ficheros(D)
        self.assertEqual(len(f), 0x47)
        # los tres primeros son el sector 0 de cada disco
        self.assertEqual([(dd, s) for _, dd, s, _ in f[:3]], [(0, 0), (1, 0), (2, 0)])
        # los ficheros de cada disco cubren el disco entero, sin huecos
        for dd in range(3):
            tot = sum(k for _, d2, _, k in f if d2 == dd)
            self.assertEqual(tot, disco.N_SECTORES)


class Modulos(unittest.TestCase):
    def test_org_del_makefile_igual_que_modulos(self):
        mk = open(os.path.join(RAIZ, "Makefile")).read()
        org = dict(re.findall(r"(?m)^ORG_(\w+)\s*=\s*(0x[0-9A-F]+)", mk))
        self.assertEqual(set(org), set(MODULOS))
        for m, v in org.items():
            self.assertEqual(int(v, 16), MODULOS[m][3], m)
        lista = re.search(r"(?m)^MODULOS\s*=\s*(.*)$", mk).group(1).split()
        self.assertEqual(lista, list(MODULOS))

    def test_modulos_no_se_pisan(self):
        usados = {}
        for m in MODULOS:
            dd, o, n = situacion(m, D)
            for x in range(o, o + n):
                self.assertNotIn((dd, x), usados, m)
                usados[(dd, x)] = m

    def test_listados_reensamblan(self):
        for m in MODULOS:
            p = os.path.join(RAIZ, "work", m + ".out.bin")
            if not os.path.exists(p):
                self.skipTest("falta make verify")
            self.assertEqual(open(p, "rb").read(), mod(m), m)


class Arranque(unittest.TestCase):
    def test_disco_1_mira_el_sector_1_y_los_otros_no(self):
        # disco 1: ld a,(0xB000) / cp 0xE5 / jr z ; discos 2 y 3: jp 0xB000 directo
        self.assertEqual(mod("f00")[0x41:0x47], bytes.fromhex("3a00b0fee528"))
        for m in ("f01", "f02"):
            self.assertEqual(mod(m)[0x41:0x44], bytes.fromhex("c300b0"))

    def test_cola_del_sector_0_es_un_trozo_del_cargador(self):
        f04 = mod("f04")
        for m in ("f00", "f01", "f02"):
            s = mod(m)
            self.assertEqual(s[0x103:0x180], f04[0x103:0x180], m)


class Depurador(unittest.TestCase):
    def test_el_estado_que_carga_el_depurador_no_se_usa(self):
        f05 = mod("f05")
        # tabla de estados detras de call 0x4158 en 0x4081
        t = [w(f05, 0x4000, 0x4084 + 2 * i) for i in range(5)]
        self.assertEqual(t, [0x408E, 0x40A7, 0x40B1, 0x40D9, 0x454C])
        self.assertEqual(f05[0x40B1 - 0x4000:0x40B3 - 0x4000], bytes([0x18, 0xEF]))   # jr 0x40A2
        # y el codigo que lo carga, saltado: fichero 44 al banco 8
        self.assertEqual(f05[0x40B7 - 0x4000:0x40C1 - 0x4000], bytes.fromhex("3e08cdddc2cdfbc23e44"))

    def test_las_llamadas_al_depurador_van_al_ret_de_antes(self):
        f04 = mod("f04")
        self.assertEqual(f04[0xC12D - 0xC000:0xC130 - 0xC000], bytes.fromhex("cdc7c0"))
        self.assertEqual(f04[0xC0C7 - 0xC000], 0xC9)
        self.assertEqual(f04[0xC351 - 0xC000:0xC354 - 0xC000], bytes.fromhex("cd02c1"))
        self.assertEqual(f04[0xC102 - 0xC000], 0xC9)
        # 0xC0C8 pone el banco 8 en 0x6000 y llama 0x6000
        self.assertEqual(f04[0xC0D9 - 0xC000:0xC0E4 - 0xC000], bytes.fromhex("3e08320070cdfbc2cd0060"))

    def test_nombres_de_las_ordenes_en_el_depurador(self):
        f44 = mod("f44")
        i = 0x90B
        nombres = []
        while f44[i]:
            j = f44.index(0, i + 1)
            nombres.append(f44[i + 1:j].decode())
            i = j + 1
        self.assertEqual(len(nombres), 95)
        self.assertEqual(nombres[0x5C], "cmd_load")
        f05 = mod("f05")
        self.assertEqual(w(f05, 0x4000, 0x502A + 2 * 0x5C), 0x4B61)   # la orden 0x5C del motor


class Interprete(unittest.TestCase):
    def test_orden_5c_salta_por_27_palabras(self):
        f05 = mod("f05")
        self.assertEqual(f05[0x4B71 - 0x4000:0x4B74 - 0x4000], bytes.fromhex("112779"))
        t = [w(f05, 0x4000, 0x7927 + 2 * i) for i in range(27)]
        self.assertTrue(all(0x4000 <= a < 0x8000 or 0xC000 <= a < 0xD600 for a in t))
        self.assertEqual(f05[0x795D - 0x4000], 0x3A)    # detras de la tabla, codigo (ld a,(nn))

    def test_tabla_del_sonido_47_palabras(self):
        f0D = mod("f0D")
        t = [w(f0D, 0x8000, 0x8E37 + 2 * i) for i in range(48)]
        self.assertTrue(all(0x8E95 <= a < 0x9300 for a in t[:47]))
        self.assertEqual(t[47], 0x7EE1)   # la 48 ya es el codigo de 0x8E95


if __name__ == "__main__":
    unittest.main()


class Listados(unittest.TestCase):
    def test_ninguna_rutina_floja(self):
        """Ninguna rutina de 6 instrucciones o mas con menos del 10 % comentado (tools/densidad.py)."""
        for m in MODULOS:
            lineas = open(os.path.join(RAIZ, "src", "snatcher_%s.asm" % m), encoding="utf-8").read().splitlines()
            bloques, n, c = [], 0, 0
            for ln in lineas:
                if re.match(r"^[A-Za-z_][A-Za-z_0-9]*:", ln):
                    if n:
                        bloques.append((n, c))
                    n = c = 0
                    continue
                mm = re.match(r"^\t.*;([0-9a-f]{4})(.*)$", ln)
                if mm:
                    n += 1
                    c += ";" in mm.group(2)
            if n:
                bloques.append((n, c))
            flojas = [b for b in bloques if b[0] >= 6 and b[1] * 100 // b[0] < 10]
            self.assertEqual(flojas, [], m)

    def test_mapa_sin_interrogantes(self):
        import mapa
        for i, dd, s, k in disco.ficheros(D):
            t, txt = mapa.describe(i, dd)
            self.assertNotEqual(t, "?", "f%02X" % i)

    def test_saltos_fuera_del_modulo_con_nombre(self):
        """Todo call/jp a una direccion fija lleva el nombre del destino: el de otro modulo
        (tools/externos.py), el de la BIOS o el del sistema (src/sistema.sym), o una nota."""
        sin = []
        for m in MODULOS:
            for ln in open(os.path.join(RAIZ, "src", "snatcher_%s.asm" % m), encoding="utf-8"):
                if re.match(r"^\s+(call|jp)\s+([a-z]+,)?0[0-9a-f]{4}h", ln):
                    if not re.search(r";[0-9a-f]{4}\s+;", ln):
                        sin.append((m, ln.strip()))
        self.assertEqual(sin, [])

    def test_cada_modulo_al_40_por_ciento(self):
        """Cada modulo con el 40 % de sus instrucciones comentadas a mano (tools/densidad.py:
        el nombre automatico de la BIOS o de otro modulo no cuenta)."""
        import subprocess
        for m in MODULOS:
            out = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"),
                                  os.path.join(RAIZ, "src", "snatcher_%s.asm" % m)],
                                 capture_output=True, text=True, check=True).stdout
            i, c = map(int, re.search(r"(\d+) instrucciones, (\d+) comentarios", out).groups())
            self.assertGreaterEqual(c * 100, 40 * i, "%s: %d de %d" % (m, c, i))


class Datos(unittest.TestCase):
    """Los formatos de tools/formatos.py recorren los ficheros de datos byte a byte."""

    @classmethod
    def setUpClass(cls):
        import formatos
        cls.f = formatos
        cls.m = formatos.mide()

    def test_listas_de_escena_encadenadas(self):
        """14-16: listas de ordenes una tras otra desde 0; cada dibujo del guion es una lista que
        acaba donde acaba una de la cadena (algunos empiezan a mitad de otra: comparten la cola)."""
        import guion
        import dibujos
        self.assertEqual({f: v[0] for f, v in self.m["listas"].items()}, {0x14: 125, 0x15: 143, 0x16: 137})
        dentro = 0
        for d, pos in dibujos.lista():
            b = guion.fichero(0x14 + d)
            ls, fin = self.f.lista_cadena(b)
            r = self.f.lista(b, pos)
            self.assertIsNotNone(r, (d, hex(pos)))
            self.assertIn(r[1], {e for a, e, o in ls}, (d, hex(pos)))
            dentro += pos not in {a for a, e, o in ls}
        self.assertEqual(dentro, 2)

    def test_registros_encadenados_y_referenciados(self):
        """20-22: registros con su largo desde 0; todo registro que nombra una lista es uno de ellos."""
        import guion
        self.assertEqual({f: v[:2] for f, v in self.m["registros"].items()},
                         {0x20: (156, 54), 0x21: (187, 46), 0x22: (192, 54)})
        for d in range(3):
            regs, fin = self.f.cadena20(guion.fichero(0x20 + d))
            inicios = {p for p, n in regs}
            for a, b, ords in self.f.lista_cadena(guion.fichero(0x14 + d))[0]:
                for o, par in ords:
                    if o in self.f.ESCENA + self.f.OBJETO:
                        self.assertIn(par[0] | par[1] << 8, inicios, (d, hex(a), hex(o)))

    def test_graficos_se_descomprimen(self):
        """Los 535 registros descomprimen sus graficos con el alto que piden, salvo 13 medidos."""
        raros = {(d, p) for d, p, *_ in self.m["raros"]}
        self.assertEqual(raros, {(1, 0x0E9E), (1, 0x0F0A), (1, 0x3026), (1, 0x3053), (2, 0x0EEE),
                                 (2, 0x0F5A), (2, 0x3076), (2, 0x30A3), (3, 0x0E9E), (3, 0x0F0A),
                                 (3, 0x2A68), (3, 0x2A9D), (3, 0x572F)})

    def test_lo_que_sobra(self):
        """Fuera de listas, registros y graficos: cabeceras del empaquetador y restos medidos."""
        tot = sum(e - a for f, a, e in self.f.tramos_sobrantes(self.m))
        cab = sum(e - a for f, a, e in self.f.tramos_sobrantes(self.m) if self.f.es_cabecera(f, a, e, self.m))
        self.assertEqual((tot, cab), (1174 + 62205 + 872 + 9565, 1174))


class Musica(unittest.TestCase):
    def test_el_controlador_lee_cada_musica_entera(self):
        """tools/musica_leida.json (el controlador ejecutado): las 48 musicas distintas, y de cada una
        los bytes que no lee al tocarla (ninguno salvo las medidas en SIN_LEER)."""
        import json
        import musicas
        p = os.path.join(RAIZ, "tools", "musica_leida.json")
        if not os.path.exists(p):
            self.skipTest("falta tools/musica_leida.py todas")
        r = json.load(open(p))
        self.assertEqual(set(r), {"%d_%04X" % (d + 1, pos) for d, pos, datos, discos in musicas.lista()})
        datos = {"%d_%04X" % (d + 1, pos): x for d, pos, x, discos in musicas.lista()}
        raros = {}
        for k, v in r.items():
            self.assertEqual(v["bytes"] - v["leidos"], len(v["sin_leer"]), k)
            otros = [i for i in v["sin_leer"] if datos[k][i] != 0xFF]
            if otros:
                raros[k] = (otros[0], otros[-1])
        # sin leer: los 0xFF de fin de canal que van detras de un salto atras, y un tramo de 29
        # bytes de 2_3EF0 detras de una llamada (0xF9) de la que no se vuelve
        self.assertEqual(raros, {"2_3EF0": (493, 521)})

    def test_cada_mp3_dura_lo_que_su_medida(self):
        """docs/musica: el MP3 de cada musica dura sus cuadros medidos (+ 8 s de fundido si vuelve
        a empezar). La 1_2321 se publico con 15,6 s de 43,6 por una vuelta falsa (2026-11-14)."""
        import musica_web
        ms = musica_web.medidas()
        if not ms:
            self.skipTest("falta tools/musicas.py mide")
        for x in ms:
            if not musica_web.es_musica(x):
                continue
            ruta = os.path.join(RAIZ, "docs", "musica", musica_web.nombre(x))
            cuadros = x["cuadros"] + (480 if x["vuelta"] is not None else 0)
            self.assertAlmostEqual(os.path.getsize(ruta) / 8000, cuadros / 60, delta=1.0, msg=ruta)
