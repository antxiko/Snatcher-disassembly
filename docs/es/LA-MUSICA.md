# La m&uacute;sica

Las m&uacute;sicas est&aacute;n en los ficheros 3E, 3F y 40, uno por disco: registros con dos bytes de largo y los datos detr&aacute;s. Los 20 primeros son iguales en los tres; cada disco a&ntilde;ade los suyos (7, 11 y 10): 48 en total. Aqu&iacute; suenan **ejecutando el controlador de sonido del juego** (m&oacute;dulo f0D, en los bancos 6 y 7 del cartucho SCC+) cuadro a cuadro en tools/snatcher_run.py, con los datos donde los pone el juego (0xA520) y la llamada que usa &eacute;l (0xC815); lo que escribe en el PSG y en el SCC+ se sintetiza a MP3 (tools/musicas.py). Cada pieza se nombra por su disco y su posici&oacute;n en el fichero, que es el n&uacute;mero con el que la pide el juego.

## Disco 1, 0x0002

Discos: 1, 2, 3 &middot; Bytes: 571 &middot; entrada de 0:25 y bucle de 0:26

<audio controls preload="none" src="../musica/d1_0002.mp3?v=103acc0a"></audio>

## Disco 1, 0x023F

Discos: 1, 2, 3 &middot; Bytes: 996 &middot; entrada de 0:25 y bucle de 0:40

<audio controls preload="none" src="../musica/d1_023F.mp3?v=ab2a639b"></audio>

## Disco 1, 0x0625

Discos: 1, 2, 3 &middot; Bytes: 1043 &middot; entrada de 0:06 y bucle de 0:51

<audio controls preload="none" src="../musica/d1_0625.mp3?v=779cb1b3"></audio>

## Disco 1, 0x0A3A

Discos: 1, 2, 3 &middot; Bytes: 888 &middot; entrada de 0:31 y bucle de 0:32

<audio controls preload="none" src="../musica/d1_0A3A.mp3?v=3128de77"></audio>

## Disco 1, 0x0DB4

Discos: 1, 2, 3 &middot; Bytes: 440 &middot; 0:12, y acaba

<audio controls preload="none" src="../musica/d1_0DB4.mp3?v=67928dd2"></audio>

## Disco 1, 0x0F6E

Discos: 1, 2, 3 &middot; Bytes: 720 &middot; entrada de 0:31 y bucle de 0:44

<audio controls preload="none" src="../musica/d1_0F6E.mp3?v=fd7f7826"></audio>

## Disco 1, 0x1240

Discos: 1, 2, 3 &middot; Bytes: 562 &middot; entrada de 0:15 y bucle de 0:18

<audio controls preload="none" src="../musica/d1_1240.mp3?v=52d08eff"></audio>

## Disco 1, 0x1474

Discos: 1, 2, 3 &middot; Bytes: 564 &middot; entrada de 0:15 y bucle de 0:18

<audio controls preload="none" src="../musica/d1_1474.mp3?v=2e4a3188"></audio>

## Disco 1, 0x16AA

Discos: 1, 2, 3 &middot; Bytes: 496 &middot; entrada de 0:03 y bucle de 0:32

<audio controls preload="none" src="../musica/d1_16AA.mp3?v=e8c7e960"></audio>

## Disco 1, 0x189C

Discos: 1, 2, 3 &middot; Bytes: 1127 &middot; entrada de 0:17 y bucle de 0:29

<audio controls preload="none" src="../musica/d1_189C.mp3?v=cc61cd0c"></audio>

## Disco 1, 0x1D05

Discos: 1, 2, 3 &middot; Bytes: 644 &middot; 0:30, y acaba

<audio controls preload="none" src="../musica/d1_1D05.mp3?v=ea1aa63e"></audio>

## Disco 1, 0x1F8B

Discos: 1, 2, 3 &middot; Bytes: 310 &middot; entrada de 0:03 y bucle de 0:23

<audio controls preload="none" src="../musica/d1_1F8B.mp3?v=c6c195b4"></audio>

## Disco 1, 0x20C3

Discos: 1, 2, 3 &middot; Bytes: 604 &middot; entrada de 0:14 y bucle de 0:25

<audio controls preload="none" src="../musica/d1_20C3.mp3?v=41d1d3ec"></audio>

## Disco 1, 0x2321

Discos: 1, 2, 3 &middot; Bytes: 925 &middot; entrada de 0:02 y bucle de 0:33

<audio controls preload="none" src="../musica/d1_2321.mp3?v=2d63b25e"></audio>

## Disco 1, 0x26C0

Discos: 1, 2, 3 &middot; Bytes: 129 &middot; entrada de 0:01 y bucle de 0:07

<audio controls preload="none" src="../musica/d1_26C0.mp3?v=eb18211c"></audio>

## Disco 1, 0x2743

Discos: 1, 2, 3 &middot; Bytes: 257 &middot; entrada de 0:04 y bucle de 0:22

<audio controls preload="none" src="../musica/d1_2743.mp3?v=ac73ac9c"></audio>

## Disco 1, 0x2846

Discos: 1, 2, 3 &middot; Bytes: 157 &middot; entrada de 0:03 y bucle de 0:14

<audio controls preload="none" src="../musica/d1_2846.mp3?v=540d5b3e"></audio>

## Disco 1, 0x28E5

Discos: 1, 2, 3 &middot; Bytes: 2017 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d1_28E5.mp3?v=0bf43569"></audio>

## Disco 1, 0x30C8

Discos: 1, 2, 3 &middot; Bytes: 182 &middot; entrada de 0:09 y bucle de 0:09

<audio controls preload="none" src="../musica/d1_30C8.mp3?v=cc8128fc"></audio>

## Disco 1, 0x3180

Discos: 1, 2, 3 &middot; Bytes: 1370 &middot; entrada de 0:32 y bucle de 0:42

<audio controls preload="none" src="../musica/d1_3180.mp3?v=c1d616d9"></audio>

## Disco 1, 0x36DC

Discos: 1 &middot; Bytes: 938 &middot; entrada de 0:38 y bucle de 0:51

<audio controls preload="none" src="../musica/d1_36DC.mp3?v=781748d6"></audio>

## Disco 1, 0x3A88

Discos: 1 &middot; Bytes: 1506 &middot; entrada de 1:07 y bucle de 1:12

<audio controls preload="none" src="../musica/d1_3A88.mp3?v=c8ad7136"></audio>

## Disco 1, 0x406C

Discos: 1 &middot; Bytes: 2363 &middot; entrada de 0:58 y bucle de 0:44

<audio controls preload="none" src="../musica/d1_406C.mp3?v=2665eb48"></audio>

## Disco 1, 0x4B10

Discos: 1 &middot; Bytes: 1495 &middot; entrada de 0:38 y bucle de 0:51

<audio controls preload="none" src="../musica/d1_4B10.mp3?v=14d55631"></audio>

## Disco 1, 0x50E9

Discos: 1 &middot; Bytes: 345 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d1_50E9.mp3?v=f10b7f2e"></audio>

## Disco 1, 0x5244

Discos: 1 &middot; Bytes: 1304 &middot; 0:13, y acaba

<audio controls preload="none" src="../musica/d1_5244.mp3?v=e42aec85"></audio>

## Disco 2, 0x36DC

Discos: 2 &middot; Bytes: 803 &middot; entrada de 0:25 y bucle de 0:08

<audio controls preload="none" src="../musica/d2_36DC.mp3?v=b89ac54a"></audio>

## Disco 2, 0x3A01

Discos: 2 &middot; Bytes: 712 &middot; entrada de 0:42 y bucle de 0:42

<audio controls preload="none" src="../musica/d2_3A01.mp3?v=9ce924fc"></audio>

## Disco 2, 0x3CCB

Discos: 2 &middot; Bytes: 547 &middot; entrada de 0:25 y bucle de 0:51

<audio controls preload="none" src="../musica/d2_3CCB.mp3?v=f6f218e8"></audio>

## Disco 2, 0x3EF0

Discos: 2 &middot; Bytes: 1565 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d2_3EF0.mp3?v=59585172"></audio>

## Disco 2, 0x450F

Discos: 2 &middot; Bytes: 1377 &middot; entrada de 0:54 y bucle de 1:48

<audio controls preload="none" src="../musica/d2_450F.mp3?v=ec4d9251"></audio>

## Disco 2, 0x4A72

Discos: 2 &middot; Bytes: 235 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d2_4A72.mp3?v=e4ee3410"></audio>

## Disco 2, 0x4B5F

Discos: 2 &middot; Bytes: 168 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d2_4B5F.mp3?v=03f78921"></audio>

## Disco 2, 0x4C09

Discos: 2 &middot; Bytes: 234 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d2_4C09.mp3?v=64cd23bc"></audio>

## Disco 2, 0x4DD3

Discos: 2 &middot; Bytes: 1727 &middot; entrada de 1:14 y bucle de 0:16

<audio controls preload="none" src="../musica/d2_4DD3.mp3?v=7a837825"></audio>

## Disco 2, 0x54B4

Discos: 2 &middot; Bytes: 439 &middot; entrada de 0:02 y bucle de 0:25

<audio controls preload="none" src="../musica/d2_54B4.mp3?v=2e04c0af"></audio>

## Disco 3, 0x3777

Discos: 3 &middot; Bytes: 643 &middot; entrada de 0:03 y bucle de 0:44

<audio controls preload="none" src="../musica/d3_3777.mp3?v=30b892bc"></audio>

## Disco 3, 0x39FC

Discos: 3 &middot; Bytes: 582 &middot; entrada de 0:37 y bucle de 0:38

<audio controls preload="none" src="../musica/d3_39FC.mp3?v=aa4b2479"></audio>

## Disco 3, 0x3C44

Discos: 3 &middot; Bytes: 701 &middot; entrada de 0:37 y bucle de 0:38

<audio controls preload="none" src="../musica/d3_3C44.mp3?v=15d7a2dd"></audio>

## Disco 3, 0x3F03

Discos: 3 &middot; Bytes: 842 &middot; entrada de 0:01 y bucle de 0:19

<audio controls preload="none" src="../musica/d3_3F03.mp3?v=2f94b188"></audio>

## Disco 3, 0x424F

Discos: 3 &middot; Bytes: 561 &middot; entrada de 0:40 y bucle de 0:40

<audio controls preload="none" src="../musica/d3_424F.mp3?v=087ffdd8"></audio>

## Disco 3, 0x4482

Discos: 3 &middot; Bytes: 706 &middot; entrada de 0:29 y bucle de 0:32

<audio controls preload="none" src="../musica/d3_4482.mp3?v=32b60678"></audio>

## Disco 3, 0x4746

Discos: 3 &middot; Bytes: 1814 &middot; entrada de 0:32 y bucle de 0:59

<audio controls preload="none" src="../musica/d3_4746.mp3?v=fc32a6b4"></audio>

## Disco 3, 0x4E5E

Discos: 3 &middot; Bytes: 133 &middot; entrada de 0:01 y bucle de 0:08

<audio controls preload="none" src="../musica/d3_4E5E.mp3?v=99ddc969"></audio>

## Disco 3, 0x4EE5

Discos: 3 &middot; Bytes: 477 &middot; no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)

<audio controls preload="none" src="../musica/d3_4EE5.mp3?v=ad098a39"></audio>


No se publican, por ser efectos (bucles de menos de 5 s o piezas de menos de 10 s): Disco 1, 0x49A9, Disco 2, 0x4CF5, Disco 3, 0x36DC.

La vuelta se halla como en el resto de la serie: el cuadro en el que el estado de los 8 canales del controlador (desde 0x9DD9, 0x3D bytes cada uno) se repite, sin contar los contadores de las &oacute;rdenes de repetici&oacute;n (0xFB y 0xFC). Los MP3 que vuelven a empezar dan la vuelta entera y 8 s m&aacute;s con fundido. Las m&uacute;sicas no est&aacute;n cotejadas con openMSX.

