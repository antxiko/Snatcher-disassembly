#!/usr/bin/env python3
"""Pinta un dibujo ejecutando el motor (tools/dibujos.py) y guarda el registro de 0x9800, la VRAM
y 0xD200 en work/sonda_D_PPPP.pkl, para cotejar los descompresores de tools/formatos.py.

Uso: sonda_dibujo.py <disco> <posicion hex>
"""
import sys, pickle, time
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import dibujos
disco, pos = int(sys.argv[1]), int(sys.argv[2], 16)
t = time.time()
s, caja = dibujos.pinta(disco - 1, pos)
m = s.mem
rec = bytes(m[0x9800 + i] for i in range(0x40))
out = {'caja': caja, 'rec': rec, 'vram1': bytes(s.vdp.vram[0x10000:0x20000]), 'vram0': bytes(s.vdp.vram[0:0x10000]),
       'd200': bytes(m[0xD200 + i] for i in range(0x800)), 'scc': bytes(s.scc), 't': time.time() - t}
# la tabla de colores de los bancos 4-5 no se ve en mem plana: se guarda lo que haya en 0x8000 ahora
pickle.dump(out, open('work/sonda_%d_%04X.pkl' % (disco, pos), 'wb'))
print(caja, rec[:0x30].hex(), out['t'])
