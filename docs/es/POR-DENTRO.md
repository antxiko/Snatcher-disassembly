# Por dentro

## Rehacer los tres discos

    make verify     # reensambla los 17 módulos con pasmo y rehace los tres .dsk, comparados por sha1
    make test       # tests/test_disco.py: lo que se afirma de los discos, comprobado sobre los discos

Hacen falta los tres volcados de la colección TOSEC (*Snatcher (1988)(Konami)(JP)(Disk N of 3)[SCC].dsk*),
que no se distribuyen, con estos sha1:

| Disco | sha1 |
|---|---|
| 1 | fc08624f1a85f44e333f13304069def6889b4898 |
| 2 | 30c7fe07d320abb281ba5d473d853bfa7785248b |
| 3 | c088e3e1b0d771c42b1c474c064be146afc6564e |

`tools/rehace_dsk.py` monta cada disco con los módulos reensamblados y el resto de sus ficheros: los tres salen
iguales byte a byte.

## Los 71 ficheros

Los discos no usan MSX-DOS: el cargador lleva una **tabla de 71 ficheros** (0xC6CC, una palabra cada uno: el
disco en los 3 bits altos y el sector en los siguientes) que cubre los tres discos enteros, sin huecos.
`tools/mapa.py` dice qué es cada uno (y un test comprueba que ninguno queda sin explicar):

| Ficheros | Qué son |
|---|---|
| 00-02 | el sector 0 de cada disco (el arranque) |
| 03-0D, 44-46 | código: los 17 módulos (abajo) |
| 0E-10 | páginas de texto de cada disco |
| 11-13 | el guion de cada disco (páginas de posición impar) |
| 14-16 | las listas de dibujo de cada disco (registros de 0x60 bytes que lee f08) |
| 17-19 | las escenas del guion (registros de 0x200 bytes; cabecera con 11 entradas) |
| 1A-1C | los menús (0x500 bytes) |
| 1D-1F | listas del guion (0xA00 bytes) |
| 20-22 | los registros de gráficos (dicen qué fichero de gráficos y desde dónde) |
| 23-3A | los gráficos, ocho ficheros por disco |
| 3B-3D | la fuente kanji: dibujos, otro trozo e índice de 1.612 códigos |
| 3E-40 | las músicas de cada disco |
| 41 | los datos del programa de los créditos (f0A) |
| 42 | datos del controlador de sonido |
| 43 | las partidas guardadas |

## Los 17 módulos

| Módulo | Disco | ORG | Bytes | Qué es |
|---|---|---|---|---|
| f00 | 1 | 0xC000 | 512 | el sector 0 del disco 1: el arranque |
| f01, f02 | 2, 3 | 0xC000 | 512 | el sector 0 de los discos 2 y 3 (saltan a 0xB000 sin mirar) |
| f03 | 1 | 0xB000 | 512 | el sector 1: lee el cargador |
| f04 | 1 | 0xC000 | 5.632 | **el cargador**: ficheros, bancos, interrupción, teclado, sonido, VDP |
| f05 | 1 | 0x4000 | 16.384 | **el motor**, en los bancos 0-1 del cartucho: el guion, el texto, los objetos |
| f06 | 1 | 0x8000 | 1.536 | la puesta en marcha |
| f0B | 1 | 0xD200 | 512 | carga la fuente kanji a la RAM y f08 a la VRAM |
| f46 | 1 | 0x8000 | 1.024 | rutinas del banco 2 |
| f0D | 1 | 0x8000 | 7.680 | **el controlador de sonido**, en los bancos 6-7 |
| f08 | 1 | 0x7000 | 4.096 | **los gráficos**: guardado en la VRAM (0x18000) y puesto en 0x7000 cuando hace falta |
| f09 | 1 | 0x7000 | 512 | grabar y cargar la partida |
| f07 | 2 | 0x9000 | 2.048 | el campo de tiro (Junker's Eye) |
| f0C | 1 | 0x9400 | 1.024 | la mira de 9 casillas |
| f45 | 3 | 0x9400 | 1.024 | otra mira, que se mueve en 8 direcciones |
| f0A | 2 | 0x8000 | 14.336 | otro programa: los créditos, con texto comprimido |
| f44 | 1 | 0x6000 | 4.608 | el depurador de Konami, que no se carga nunca ([Curiosidades](CURIOSIDADES.html)) |

En total, 35.104 bytes de código y 27.360 de datos dentro de los módulos; 2.194 rutinas y 18.020 instrucciones
con 6.001 comentarios (33,3 %), ninguna rutina floja (un test lo vigila).

## El arranque

El sector 0 del disco 1 se engancha a H.STKE y lee el sector 1 en 0xB000; ese lee los sectores 2-12 (el
cargador) en 0xC000 y salta allí. El cargador busca el cartucho de sonido en los slots, lee el motor a sus
bancos 0 y 1, el controlador de sonido a los 6 y 7, se pone en H.KEYI y se queda esperando: **todo lo demás
pasa en la interrupción**, que cada cuadro da un paso al sonido y, cada dos, al motor.

## El cartucho de sonido

El cartucho es un SCC+ con **64 KB de RAM y ninguna ROM**, en 8 bancos de 8 KB: el motor (0-1), sus variables
(2-3), una caché de lecturas (4-5) y el controlador de sonido (6-7). Se cambia de banco escribiendo en
0x5000, 0x7000, 0x9000 y 0xB000; el registro de modo (0xBFFE) decide si se escribe en la RAM (0x30) o en esos
registros (0x20).

## El guion

El motor interpreta un guion de palabras de 16 bits: 0xFFxx es una orden y las palabras que la siguen, sus
parámetros. Las escenas (fichero 17) piden un dibujo (0x65), un menú (0x5F), páginas de texto (0x57) y la
escena siguiente (0x60); las variables viven en bits y bytes de 0xB800, 0xBB00-0xBB50 y 0xA850-0xA8A0. El
texto tiene su propio intérprete (0x76B4). Todo eso es lo que lee `tools/guion.py` para el [mapa](EL-MAPA.html).

## Las herramientas

| Herramienta | Qué hace |
|---|---|
| tools/snatcher_run.py | el juego ejecutado: Z80 (tools/z80run.py), V9938 en SCREEN 7, los slots, el SCC+ con su RAM, interrupciones, y el disco servido desde los .dsk |
| tools/dibujos.py | pinta cada dibujo del guion ejecutando la carga del motor (0x440D); el de la recepción de JUNKER, cotejado con openMSX: **0 bytes distintos** en todo el recuadro y la misma paleta |
| tools/guion.py, tools/mapa_escenas.py, tools/mapa_web.py | el guion de los discos, el mapa y su página |
| tools/texto.py | el texto entero, a `textos/` |
| tools/omsx_recorre.tcl | recorre el juego en openMSX con el cartucho de sonido, pulsando teclas según el estado del juego y cambiando de disco cuando lo pide |
| tools/modulos.py, cruce.py, mkasm.py, explica.py | la tabla de módulos, el trazado y el listado comentado |
