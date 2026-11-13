#!/usr/bin/env python3
"""Snatcher ejecutado de verdad para pintar: el Z80 y el V9938 de tools/msx2run.py con la
maquina que el juego espera, y los tres discos servidos desde los .dsk.

La maquina (la que se monta aqui, no una concreta):
- slot 0: la BIOS (atrapada por su direccion, como en msx2run.py); slot 1: el cartucho de
  sonido (SCC+ con 64 KB de RAM en 8 bancos de 8 KB); slot 3: la RAM principal de 64 KB.
  Ningun slot expandido (EXPTBL 0xFCC1-0xFCC4 = 0) y RAMAD0-3 (0xF341-0xF344) = 3.
- El puerto 0xA8 elige el slot de cada pagina; ENASLT (0x0024) hace lo mismo para una.
- El SCC+: escribir en 0x5000-0x57FF, 0x7000-0x77FF, 0x9000-0x97FF o 0xB000-0xB7FF pone el
  banco de 0x4000, 0x6000, 0x8000 o 0xA000; 0xBFFE/0xBFFF es el registro de modo: con el
  bit 4 toda la RAM se escribe (y los registros de banco no cambian nada); sin el, los bits
  0-2 dejan escribir la RAM de las ventanas 0x4000, 0x6000 y 0x8000. Un banco con el bit 7
  en 0xA000 son los registros de sonido: se apuntan y no se guardan.
- El disco: el cargador lee siempre por `lectura` (f04 0xC399: A = fichero, HL = desde,
  DE = destino, BC = cuantos); aqui se atrapa y se copian los bytes del fichero de su disco
  (la tabla de 0xC6CC dice cual), sin cambiar de disquete.

Uso: s = Snatcher(); s.arranca(); s.cuadro(60); s.foto("x.png")
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco                              # noqa: E402
from modulos import bytes_de              # noqa: E402
from msx2run import Msx, ParadaZ80, V9938   # noqa: E402


class V9938G6(V9938):
    """El V9938 en SCREEN 7 (G6): 512 x 212, 16 colores, 256 bytes por linea, 2 paginas en
    los 128 KB. Las ordenes son las de msx2run.py con esa geometria."""

    def punto(self, x, y):
        b = self.vram[((y & 511) * 256 + ((x & 511) >> 1)) & 0x1FFFF]
        return b >> 4 if not x & 1 else b & 15

    def pon(self, x, y, c, op=0):
        if op & 8 and c == 0:
            return
        o = ((y & 511) * 256 + ((x & 511) >> 1)) & 0x1FFFF
        d = self.vram[o] >> 4 if not x & 1 else self.vram[o] & 15
        c = {0: c, 1: d & c, 2: d | c, 3: d ^ c, 4: (~c) & 15}[op & 7]
        if not x & 1:
            self.vram[o] = (self.vram[o] & 0x0F) | (c << 4)
        else:
            self.vram[o] = (self.vram[o] & 0xF0) | c

    def byte(self, x, y):
        return self.vram[((y & 511) * 256 + ((x & 511) >> 1)) & 0x1FFFF]

    def pon_byte(self, x, y, v):
        self.vram[((y & 511) * 256 + ((x & 511) >> 1)) & 0x1FFFF] = v

    def orden(self, v):
        if v >> 4 == 0xE:                   # YMMM: de DX al borde (511)
            sy, dx = self._w(34, 35) & 1023, self._w(36, 37) & 511
            dy, ny = self._w(38, 39) & 1023, (self._w(42, 43) & 1023) or 1024
            ix = -1 if self.r[45] & 4 else 1
            iy = -1 if self.r[45] & 8 else 1
            fin = 512 if ix > 0 else -1
            for j in range(ny):
                for x in range(dx, fin, 2 * ix):
                    self.pon_byte(x, dy + iy * j, self.byte(x, sy + iy * j))
            return
        V9938.orden(self, v)

    def pagina(self, pag, alto=212):
        """La pagina pag de SCREEN 7 como imagen (PIL), 512 x alto."""
        from PIL import Image
        im = Image.new("RGB", (512, alto))
        px = im.load()
        base = pag * 256
        pal = [self.rgb(c) for c in range(16)]
        for y in range(alto):
            o = (base + y) * 256
            fila = self.vram[o:o + 256]
            for i, b in enumerate(fila):
                px[2 * i, y] = pal[b >> 4]
                px[2 * i + 1, y] = pal[b & 15]
        return im

LECTURA = 0xC399
DISCO_METIDO = 0xC301      # f04: lee el sector 0 y devuelve su byte 0x1D (0, 1, 2)
RAM, CART, BIOS = 3, 1, 0


class Snatcher(Msx):
    def __init__(self):
        self.D = disco.discos()
        self.F = {i: (d, s, k) for i, d, s, k in disco.ficheros(self.D)}
        self.ram = bytearray(0x10000)
        self.scc = bytearray(0x10000)
        self.modo = 0
        self.vent = [0, 1, 2, 3]            # banco de 0x4000, 0x6000, 0x8000, 0xA000
        self.slot = [BIOS, BIOS, CART, RAM]
        self.sonido = []
        self.lecturas = []
        self.iff = 0
        self.esperando = False
        self.reloj = 0
        self.cuadros = 0
        self.discos_pedidos = []
        super().__init__(bytes(0x8000), msx2=True)
        self.vdp.__class__ = V9938G6
        self.maq.escribe = self._puerto_escribe
        self.maq.lee = self._puerto_lee
        self._vista_todo()
        # variables del sistema
        for a in range(0xFCC1, 0xFCC5):
            self._escribir(a, 0)
        for a in range(0xF341, 0xF345):
            self._escribir(a, RAM)
        for a in (0xFD9A, 0xFD9F, 0xFF25):
            self._escribir(a, 0xC9)
        self._escribir(0xF37D, 0xC9)

    # --------------------------------------------------------------- memoria
    def pon_banco(self, ventana, banco):      # msx2run lo llama al crearse: aqui no
        pass

    def _vista(self, pag):
        a = pag * 0x4000
        s = self.slot[pag]
        if s == RAM:
            self.mem[a:a + 0x4000] = self.ram[a:a + 0x4000]
        elif s == CART and pag in (1, 2):
            for w in (0, 1):
                v = (pag - 1) * 2 + w
                b = self.vent[v]
                d = a + w * 0x2000
                if v == 3 and b & 0x80:
                    self.mem[d:d + 0x2000] = bytes([0xFF]) * 0x2000
                else:
                    o = (b & 7) * 0x2000
                    self.mem[d:d + 0x2000] = self.scc[o:o + 0x2000]
        else:
            self.mem[a:a + 0x4000] = bytes(0x4000)
            if pag == 0:
                self.mem[0x0006] = self.mem[0x0007] = 0x98
                self.mem[0x002B] = 0x11

    def _vista_todo(self):
        for p in range(4):
            self._vista(p)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        pag = d >> 14
        s = self.slot[pag]
        if s == RAM:
            self.ram[d] = v
            self.mem[d] = v
        elif s == CART and pag in (1, 2):
            w = (d - 0x4000) >> 13
            if d in (0xBFFE, 0xBFFF):
                self.modo = v
                return
            ram = self.modo & 0x10 or (w < 3 and self.modo & (1 << w))
            if ram:
                b = self.vent[w]
                if w == 3 and b & 0x80:
                    self.sonido.append((d, v))
                    return
                self.scc[(b & 7) * 0x2000 + (d & 0x1FFF)] = v
                self.mem[d] = v
                return
            if (d & 0x1800) == 0x1000:
                self.vent[w] = v
                self._vista(pag)
            elif w == 3 and self.vent[3] & 0x80:
                self.sonido.append((d, v))

    def _puerto_escribe(self, p, v):
        p &= 0xFF
        if p == 0xA8:
            self.slot = [(v >> (2 * i)) & 3 for i in range(4)]
            self._vista_todo()
            return
        type(self.maq).escribe(self.maq, p, v)

    def _puerto_lee(self, p):
        p &= 0xFF
        if p == 0xA8:
            return sum(s << (2 * i) for i, s in enumerate(self.slot))
        return type(self.maq).lee(self.maq, p)

    # --------------------------------------------------------------- BIOS
    def bios(self, pc):
        if pc in (0x0024, 0x000C, 0x0014):               # ENASLT, RDSLT y WRSLT dejan las interrupciones apagadas
            self.iff = 0
        if pc == 0x0024:                                  # ENASLT
            pag = (self.h >> 6) & 3
            self.slot[pag] = self.a & 3
            self._vista(pag)
            return
        if pc == 0x000C:                                  # RDSLT: A slot, HL direccion
            hl = (self.h << 8) | self.l
            pag = hl >> 14
            antes = self.slot[pag]
            self.slot[pag] = self.a & 3
            self._vista(pag)
            self.a = self.mem[hl]
            self.slot[pag] = antes
            self._vista(pag)
            return
        if pc == 0x0014:                                  # WRSLT: A slot, HL direccion, E valor
            hl = (self.h << 8) | self.l
            pag = hl >> 14
            antes = self.slot[pag]
            self.slot[pag] = self.a & 3
            self._vista(pag)
            self._escribir(hl, self.e)
            self.slot[pag] = antes
            self._vista(pag)
            return
        if pc == 0x0020:                                  # DCOMPR
            hl = (self.h << 8) | self.l
            de = (self.d << 8) | self.e
            self.f = (self.f & ~0x41) | (0x40 if hl == de else 0) | (0x01 if hl < de else 0)
            return
        if pc == 0x005F and self.a == 7:                  # CHGMOD 7: SCREEN 7
            for r, x in ((0, 0x0A), (1, 0x60), (2, 0x1F), (5, 0xF7), (6, 0x1E),
                         (8, 0x08), (9, 0x80), (11, 0x01)):
                self.pon_registro(r, x)
            return
        if pc in (0x0069, 0x00C0, 0x0156, 0x0090):        # CLRSPR, BEEP, KILBUF, GICINI
            self.bios_rara.append(pc)
            return
        Msx.bios(self, pc)

    def _una(self):
        op = self.mem[self.pc]
        if op == 0xF3:
            self.iff = 0
        elif op == 0xFB:
            self.iff = 1
        elif op == 0x76:                                  # halt: hasta la interrupcion
            self.esperando = True
            return
        if op & 0xC7 == 0xC7:                             # rst: a la BIOS como un call
            self._push((self.pc + 1) & 0xFFFF)
            self.pc = op & 0x38
            return
        Msx._una(self)

    # --------------------------------------------------------------- disco
    def lectura(self):
        f = self.a
        hl = (self.h << 8) | self.l
        de = (self.d << 8) | self.e
        bc = (self.b << 8) | self.c
        d, s, k = self.F[f]
        o = s * disco.SECTOR + hl
        datos = self.D[d][o:o + bc]
        for i, x in enumerate(datos):
            self._escribir(de + i, x)
        self.lecturas.append((f, hl, de, bc))

    REGS = ("a", "f", "b", "c", "d", "e", "h", "l", "ix", "iy", "af_", "bc_", "de_", "hl_")

    def interrupcion(self):
        """La de la BIOS (0x0038): guarda los registros, H.KEYI (0xFD9A), H.TIMI (0xFD9F)."""
        guarda = [getattr(self, r) for r in self.REGS]
        self.iff = 0
        self.vdp.f = 0x80
        self.cuadros += 1
        for gancho in (0xFD9A, 0xFD9F):
            self._sub(gancho)
        for r, v in zip(self.REGS, guarda):
            setattr(self, r, v)
        self.iff = 1

    def _sub(self, donde):
        pc, pasos = self.pc, self.pasos
        self._push(pc)
        self._push(0xFFFD)
        self.pc = donde
        n = 0
        while self.pc != 0xFFFD:
            n += 1
            if n > 20_000_000:
                raise ParadaZ80("gancho 0x%04X sin volver (pc=0x%04X)" % (donde, self.pc))
            self._paso()                 # el gancho puede hacer ei y esperar otra interrupcion
        self.pc = self._pop()
        self.pasos = pasos

    def _paso(self, con_int=True):
        pc = self.pc
        if con_int:
            self.reloj += 1
            if self.reloj >= self.POR_CUADRO or self.esperando:
                if self.iff:
                    self.reloj = 0
                    self.esperando = False
                    if self.mem[pc] == 0x76:
                        self.pc = pc = (pc + 1) & 0xFFFF
                    self.interrupcion()
                    return
                if self.esperando:
                    raise ParadaZ80("halt con di en 0x%04X" % pc)
        if pc == DISCO_METIDO:
            # el disco que pide el guion (0xB700): el cambio de disquete se hace solo
            q = self.mem[0xB700]
            self.a = q if q < 3 else 0
            self.discos_pedidos.append(self.a)
            self.pc = self._pop()
            return
        if pc == LECTURA:
            self.lectura()
            self.pc = self._pop()
            return
        if pc < 0x4000 and self.slot[0] == BIOS:
            self.bios(pc)
            self.pc = self._pop()
            return
        if pc == 0xF37D:
            raise ParadaZ80("BDOS 0x%02X fuera de lectura" % self.c)
        self._una()

    POR_CUADRO = 8000            # instrucciones entre dos interrupciones (3,58 MHz / 60, unos 7,5 ciclos cada una)

    def corre(self, desde, tope=200_000_000, hasta=None):
        centinela = 0xFFFE
        if hasta is None:
            self.sp = (self.sp - 2) & 0xFFFF
            self._escribir16(self.sp, centinela)
        self.pc = desde
        self.pasos = 0
        fin = hasta if hasta is not None else centinela
        while self.pc != fin:
            self.pasos += 1
            if self.pasos > tope:
                raise ParadaZ80("mas de %d instrucciones (pc=0x%04X)" % (tope, self.pc))
            self._paso()
        return
        while False:
            pc = self.pc
            if pc == LECTURA:
                self.lectura()
                self.pc = self._pop()
                continue
            if pc < 0x4000 and self.slot[0] == BIOS:
                self.bios(pc)
                self.pc = self._pop()
                continue
            if pc == 0xF37D:
                raise ParadaZ80("BDOS 0x%02X fuera de lectura" % self.c)
            self.pasos += 1
            if self.pasos > tope:
                raise ParadaZ80("mas de %d instrucciones (pc=0x%04X)" % (tope, self.pc))
            self._una()

    # --------------------------------------------------------------- uso
    def arranca(self):
        """Lo que deja el sector 1 (f03): el cargador en 0xC000; y su inicio hasta la espera."""
        f04 = bytes_de("f04", self.D)
        for i, x in enumerate(f04):
            self._escribir(0xC000 + i, x)
        self.sp = 0xF000
        self.corre(0xC000, hasta=0xC005)

    def cuadro(self, n=1):
        """Sigue ejecutando (desde donde se quedo) hasta que pasen n interrupciones."""
        fin = self.cuadros + n
        while self.cuadros < fin:
            self._paso()

    def foto(self, ruta, pagina=None, escala=1):
        """La pagina que se ve (R2) o la pedida; SCREEN 7 es 512 x 212 con pixeles el doble de
        altos que de anchos: se guarda a 512 x 424 (escala 1)."""
        if pagina is None:
            pagina = (self.vdp.r[2] >> 5) & 1
        im = self.vdp.pagina(pagina)
        im.resize((512 * escala, 424 * escala)).save(ruta)


if __name__ == "__main__":
    s = Snatcher()
    s.arranca()
    print("arrancado: pasos", s.pasos, "lecturas", len(s.lecturas), "bios rara", s.bios_rara[:10])


def _pulsa(self, fila, bit, cuadros=4, despues=0):
    """Pulsa la tecla (fila, bit) de la matriz unos cuadros y la suelta."""
    self.teclas[fila] = 0xFF & ~(1 << bit)
    self.cuadro(cuadros)
    self.teclas.pop(fila, None)
    self.cuadro(despues)


def _guarda(self, ruta):
    import pickle
    pickle.dump(self, open(ruta, "wb"))


def carga(ruta):
    import pickle
    return pickle.load(open(ruta, "rb"))


Snatcher.pulsa = _pulsa
Snatcher.guarda = _guarda
ESPACIO, RETURN, ESC = (8, 0), (7, 7), (7, 2)
ARRIBA, ABAJO, IZQUIERDA, DERECHA = (8, 5), (8, 6), (8, 4), (8, 7)
