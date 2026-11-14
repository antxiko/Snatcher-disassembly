#!/usr/bin/env python3
"""La musica de Snatcher EJECUTANDO su controlador de sonido (modulo f0D, en los bancos 6-7 del
cartucho SCC+) en tools/snatcher_run.py, y sintetizada a MP3.

Lo que se sabe del controlador (listado de f0D) y se usa aqui:
- Las musicas estan en los ficheros 3E, 3F y 40 (uno por disco): registros con 2 bytes de largo y
  los datos detras, uno tras otro desde la posicion 2 (los 20 primeros, iguales en los tres
  ficheros). El juego los carga a la RAM libre desde 0xA520 (0x8052) y los toca por su posicion.
- Tocar unos datos: f04 musica_hl (0xC815) pone los bancos 6-7 y llama a 0x8315 con HL = los datos
  (la cabecera de 0x12 bytes: que canales usa y desde donde) y DE = el numero; con H >= 0xA4 la
  prioridad es la de musica (0x1F).
- Cada cuadro, la interrupcion del cargador da un paso al controlador (0xC04F); los 8 canales
  (desde 0x9DD9, 0x3D bytes cada uno) escriben en el PSG por la BIOS (WRTPSG) y en el SCC+
  (0xB800-0xB8AF con el banco 0x80 en 0xA000: 5 ondas de 32 bytes, periodos, volumenes y canales).
- Un canal acaba con el byte 0xFF; las musicas vuelven atras con las ordenes 0xFB/0xFC. La vuelta se
  halla como en el resto de la serie: el cuadro en el que el estado de los 8 canales se repite
  (entero, contadores de repeticion incluidos).

Uso: python3 tools/musicas.py lista | mide | mp3 [disco pos ...]
"""
import hashlib
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.join(AQUI, "..")
sys.path.insert(0, AQUI)
import guion                                   # noqa: E402
from snatcher_run import carga                 # noqa: E402

TITULO = os.path.join(RAIZ, "work", "titulo.pkl")
DATOS = 0xA520                                 # donde los carga el juego (banco 7 + 0x520)
CANALES = (0x9DD9, 0x9FC0)                     # el estado de los 8 canales (banco 6)
MUESTREO = 44100
RELOJ_PSG = 1789772.5
VOLUMEN = (0.0, 0.0137, 0.0205, 0.0291, 0.0423, 0.0618, 0.0847, 0.1369,
           0.1691, 0.2647, 0.3527, 0.4499, 0.5704, 0.6873, 0.8482, 1.0)


def registros(disco):
    """[(posicion, datos)] del fichero 3E + disco (0-2)."""
    f = guion.fichero(0x3E + disco)
    o, out = 2, []
    while o + 2 <= len(f):
        n = f[o] | f[o + 1] << 8
        if n == 0:
            o += 2
            continue
        if o + 2 + n > len(f):
            break
        out.append((o, bytes(f[o + 2:o + 2 + n])))
        o += 2 + n
    return out


def lista():
    """Cada musica distinta una vez: (disco del primero que la trae, posicion, datos, discos)."""
    vistos = {}
    for d in range(3):
        for pos, datos in registros(d):
            h = hashlib.sha1(datos).hexdigest()
            if h in vistos:
                vistos[h][3].append(d + 1)
            else:
                vistos[h] = [d, pos, datos, [d + 1]]
    return list(vistos.values())


def toca(datos, numero, maximo=60 * 240):
    """(cuadros, vuelta, acaba): las escrituras de cada cuadro [(registro, valor)] (el SCC+ como
    0x100 + desplazamiento desde 0xB800), el cuadro al que vuelve y si los canales se callan."""
    s = carga(TITULO)
    for a, v in ((0xBFFE, 0x20), (0x5000, 0), (0x7000, 1), (0x9000, 2), (0xB000, 3), (0xBFFE, 0x30)):
        s._escribir(a, v)
    s._escribir(0xDB12, 1)                      # la interrupcion no ejecuta el juego, solo el sonido
    s.iff = 0
    s.sp = 0xF000
    s.h, s.l = 0, 0                             # parar todo (0x0000: 0x844E)
    s.corre(0xC88C)
    s.scc[7 * 0x2000 + (DATOS - 0xA000):7 * 0x2000 + (DATOS - 0xA000) + len(datos)] = datos
    s.h, s.l = DATOS >> 8, DATOS & 0xFF
    s.d, s.e = numero >> 8, numero & 0xFF
    s.sp = 0xF000
    s.corre(0xC815)
    s.pc, s.sp, s.iff = 0xC005, 0xF000, 1
    a, b = CANALES
    o = 6 * 0x2000 + (a - 0x8000)
    cuadros, vistos = [], {}
    for n in range(maximo):
        s.psg_escrito.clear()
        s.sonido.clear()
        s.cuadro(1)
        cuadros.append(list(s.psg_escrito) + [(0x100 + d - 0xB800, v) for d, v in s.sonido if 0xB800 <= d < 0xB8B0])
        estado = bytes(s.scc[o:o + (b - a)])
        if not any(estado[k * 0x3D] for k in range(8)):      # ningun canal en marcha
            return cuadros, None, True
        # El estado ENTERO, con los contadores de las repeticiones (0xFB +5, 0xFC +6): sin ellos una
        # repeticion a medias parece la vuelta (2026-11-14: la 1_2321 se cortaba en 457 cuadros y el
        # controlador no llegaba a leer 417 de sus 925 bytes; con ellos, 2137 y la lee entera).
        h = hashlib.sha1(estado).digest()
        if h in vistos:
            return cuadros, vistos[h], False
        vistos[h] = n + 1
    return cuadros, None, False


def sintetiza(cuadros, hz=60):
    import numpy as np
    regs = [0] * 16
    regs[7] = 0xB8
    por_cuadro = MUESTREO / hz
    fase = [0.0, 0.0, 0.0]
    lfsr, ruido_fase, ruido_bit = 1, 0.0, 0
    env_fase = 0.0
    salida, acumulado = [], 0.0
    ondas = [[0] * 32 for _ in range(5)]        # SCC+: una onda por canal
    per, vol, on = [0] * 5, [0] * 5, 0
    sfase = [0.0] * 5
    for escr in cuadros:
        for r, v in escr:
            if r >= 0x100:
                o = r - 0x100
                if o < 0xA0:
                    ondas[o >> 5][o & 31] = v - 256 if v > 127 else v
                elif o < 0xAA:
                    c = (o - 0xA0) >> 1
                    per[c] = (per[c] & 0xF00) | v if not o & 1 else (per[c] & 0xFF) | ((v & 0x0F) << 8)
                elif o < 0xAF:
                    vol[o - 0xAA] = v & 0x0F
                elif o == 0xAF:
                    on = v
                continue
            regs[r & 15] = v
            if (r & 15) == 13:
                env_fase = 0.0
        acumulado += por_cuadro
        n = int(acumulado)
        acumulado -= n
        t = np.arange(n)
        mezcla = np.zeros(n)
        npr = (regs[6] & 0x1F) or 1
        paso_r = RELOJ_PSG / (16 * npr) / MUESTREO
        pos = ruido_fase + paso_r * t
        cambios = int(pos[-1]) if n else 0
        bits = np.empty(cambios + 1, dtype=bool)
        bits[0] = ruido_bit
        for k in range(1, cambios + 1):
            nuevo = (lfsr ^ (lfsr >> 3)) & 1
            lfsr = (lfsr >> 1) | (nuevo << 16)
            bits[k] = lfsr & 1
        ruido = bits[pos.astype(int)]
        ruido_bit = bits[-1]
        ruido_fase = (ruido_fase + paso_r * n) - cambios
        ep = (regs[11] | (regs[12] << 8)) or 1
        paso_e = RELOJ_PSG / (256 * ep) / MUESTREO * 16
        epos = env_fase + paso_e * t
        forma = regs[13] & 0x0F
        idx = epos.astype(int)
        ciclo, dentro = idx // 16, idx % 16
        sube = (forma & 4) != 0
        if forma < 8:
            env = np.where(ciclo == 0, dentro if sube else 15 - dentro, 0)
        else:
            alterna, sostiene = (forma & 2) != 0, (forma & 1) != 0
            if sostiene:
                fin = (15 if sube else 0) ^ (15 if alterna else 0)
                env = np.where(ciclo == 0, dentro if sube else 15 - dentro, fin)
            else:
                dir_ = (ciclo % 2 == 1) if alterna else np.zeros(n, bool)
                env = np.where(dir_ ^ sube, dentro, 15 - dentro)
        env_fase += paso_e * n
        for c in range(3):
            tp = (regs[2 * c] | ((regs[2 * c + 1] & 0x0F) << 8)) or 1
            f = RELOJ_PSG / (16 * tp)
            tono_off, ruido_off = (regs[7] >> c) & 1, (regs[7] >> (c + 3)) & 1
            if f >= MUESTREO / 2:
                tono = np.full(n, 0.5)
            else:
                tono = (((fase[c] + f / MUESTREO * t) % 1.0) < 0.5).astype(float)
            fase[c] = (fase[c] + f / MUESTREO * n) % 1.0
            puerta = np.maximum(tono, tono_off) * np.maximum(ruido, ruido_off)
            v = regs[8 + c]
            nivel = np.array(VOLUMEN)[env.astype(int)] if v & 0x10 else VOLUMEN[v & 0x0F]
            mezcla += puerta * nivel
        for c in range(5):
            if not (on >> c) & 1 or not vol[c]:
                continue
            f = 3579545.0 / (32 * (per[c] + 1))
            if f > 20000:
                continue
            onda = np.array(ondas[c], dtype=float) / 128.0
            ph = sfase[c] + f / MUESTREO * t
            mezcla += 0.45 * (vol[c] / 15.0) * onda[(ph * 32).astype(int) % 32]
            sfase[c] = (sfase[c] + f / MUESTREO * n) % 1.0
        salida.append(mezcla)
    onda = np.concatenate(salida) if salida else np.zeros(0)
    if len(onda) > 2205:
        onda = onda - np.convolve(onda, np.ones(2205) / 2205, mode="same")
    pico = np.max(np.abs(onda)) or 1.0
    return (onda / pico * 0.9 * 32767).astype(np.int16)


def a_mp3(muestras, ruta, fundido_cuadros=0, hz=60):
    import lameenc
    import numpy as np
    m = muestras.astype(float)
    if fundido_cuadros:
        k = min(int(fundido_cuadros * MUESTREO / hz), len(m))
        m[-k:] *= np.linspace(1.0, 0.0, k)
    enc = lameenc.Encoder()
    enc.set_bit_rate(64)
    enc.set_in_sample_rate(MUESTREO)
    enc.set_channels(1)
    enc.set_quality(2)
    open(ruta, "wb").write(enc.encode(m.astype(np.int16).tobytes()) + enc.flush())


def mide(parte=0, de=1, solo=None):
    out = []
    for i, (d, pos, datos, discos) in enumerate(lista()):
        if solo is not None and (d + 1, pos) not in solo:
            continue
        if solo is None and i % de != parte:
            continue
        cuadros, vuelta, acaba = toca(datos, pos)
        out.append({"disco": d + 1, "pos": pos, "largo": len(datos), "discos": discos, "cuadros": len(cuadros),
                    "vuelta": vuelta, "acaba": acaba})
        print(out[-1], flush=True)
    json.dump(out, open(os.path.join(RAIZ, "work", "musicas_%d.json" % parte), "w"), indent=1)


def mp3(disco, pos, ruta, fundido_s=8.0):
    datos = dict(registros(disco - 1))[pos]
    cuadros, vuelta, acaba = toca(datos, pos)
    k = 0
    if vuelta is not None:
        k = int(fundido_s * 60)
        bucle = cuadros[vuelta:]
        cuadros = cuadros + (bucle * (k // len(bucle) + 1))[:k]
    elif not acaba:
        k = int(fundido_s * 60)                 # no vuelve en 4 minutos: se acaba con un fundido
    a_mp3(sintetiza(cuadros), ruta, k)
    return len(cuadros), vuelta


if __name__ == "__main__":
    if sys.argv[1] == "lista":
        for d, pos, datos, discos in lista():
            print("disco %d 0x%04X %5d bytes, en los discos %s" % (d + 1, pos, len(datos), discos))
    elif sys.argv[1] == "mide":
        mide(*(int(x) for x in sys.argv[2:4])) if len(sys.argv) > 3 else mide()
    elif sys.argv[1] == "mp3":
        a = sys.argv[2:]
        for i in range(0, len(a), 2):
            d, p = int(a[i]), int(a[i + 1], 16)
            r = os.path.join(RAIZ, "work", "m_d%d_%04X.mp3" % (d, p))
            print(r, mp3(d, p, r))
