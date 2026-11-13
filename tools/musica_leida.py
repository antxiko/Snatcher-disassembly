#!/usr/bin/env python3
"""Que bytes de cada musica lee el controlador de sonido (f0D) al tocarla: se ejecuta como en
tools/musicas.py (toca: hasta que el estado de los 8 canales se repite o se callan) y se apuntan
las lecturas de la CPU dentro de los datos (0xA520 en el banco 7). Resultado: tools/musica_leida.json
(las 48 musicas distintas; ~1 minuto cada una).

Uso: musica_leida.py todas | musica_leida.py <disco> <posicion hex>
"""
import sys, time, json; import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import musicas
from musicas import DATOS
def cobertura(datos, numero, maximo=60*240, contadores=False):
    leidos=set()
    orig=musicas.carga
    def carga2(p):
        s=orig(p)
        leer=s._leer
        def _leer(d, s=s, leer=leer):
            d&=0xFFFF
            if DATOS <= d < DATOS+len(datos) and s.vent[3]==7 and s.slot[2]==1:
                leidos.add(d-DATOS)
            return leer(d)
        s._leer=_leer
        return s
    musicas.carga=carga2
    try:
        r=toca_completa(datos, numero, maximo) if contadores else musicas.toca(datos, numero, maximo)
    finally:
        musicas.carga=orig
    return leidos, r
def toca_completa(datos, numero, maximo):
    """Como musicas.toca, pero la vuelta se mide con el estado ENTERO de los canales (con los
    contadores de las repeticiones 0xFB/0xFC): musicas.toca los quita para hallar la vuelta de la
    musica, y con ellos fuera una repeticion parece la vuelta antes de tiempo."""
    # copia de musicas.toca sin borrar los contadores
    codigo = open(musicas.__file__, encoding='utf-8').read()
    ini = codigo.index('def toca(')
    fin = codigo.index(chr(10) + 'def ', ini + 5)
    txt = codigo[ini:fin].replace('e[k * 0x3D + 5] = e[k * 0x3D + 6] = 0', 'pass').replace('def toca(', 'def _toca(')
    ns = dict(musicas.__dict__)
    exec(txt, ns)
    return ns['_toca'](datos, numero, maximo)


def todas(parte=0, de=1, salida=os.path.join(os.path.dirname(os.path.abspath(__file__)), 'musica_leida.json')):
    import os
    hechos = json.load(open(salida)) if os.path.exists(salida) else {}
    hechas = {}
    for q in os.listdir(os.path.dirname(salida)):
        if q.startswith('musica_leida') and q.endswith('.json'):
            hechas.update(json.load(open(os.path.join(os.path.dirname(salida), q))))
    for i, (d, pos, datos, discos) in enumerate(musicas.lista()):
        if i % de != parte or '%d_%04X' % (d + 1, pos) in hechas:
            continue
        k = '%d_%04X' % (d + 1, pos)
        if k in hechos:
            continue
        t = time.time()
        le, (cu, vu, ac) = cobertura(datos, pos)
        hechos[k] = {'bytes': len(datos), 'leidos': len(le), 'sin_leer': sorted(set(range(len(datos))) - le),
                     'cuadros': len(cu), 'vuelta': vu, 'acaba': ac, 'discos': discos}
        json.dump(hechos, open(salida, 'w'), indent=0)
        print(k, len(datos), len(le), round(time.time() - t), flush=True)

if __name__=='__main__' and sys.argv[1]=='todas':
    if len(sys.argv) > 3:
        todas(int(sys.argv[2]), int(sys.argv[3]), os.path.join(os.path.dirname(os.path.abspath(__file__)), 'musica_leida_%s.json' % sys.argv[2]))
    else:
        todas()

if __name__=='__main__' and sys.argv[1]!='todas':
    d=int(sys.argv[1]); pos=int(sys.argv[2],16)
    datos=dict(musicas.registros(d-1))[pos]
    t=time.time()
    le,(cu,vu,ac)=cobertura(datos,pos,contadores=len(sys.argv)>3)
    print('bytes',len(datos),'leidos',len(le),'cuadros',len(cu),'vuelta',vu,'acaba',ac,'s',round(time.time()-t,1))
    print('sin leer',[i for i in range(len(datos)) if i not in le][:40])
