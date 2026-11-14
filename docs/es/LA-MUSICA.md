# La m&uacute;sica

Las m&uacute;sicas est&aacute;n en los ficheros 3E, 3F y 40, uno por disco: registros con dos bytes de largo y los datos detr&aacute;s. Los 20 primeros son iguales en los tres; cada disco a&ntilde;ade los suyos (7, 11 y 10): 48 en total. Aqu&iacute; suenan **ejecutando el controlador de sonido del juego** (m&oacute;dulo f0D, en los bancos 6 y 7 del cartucho SCC+) cuadro a cuadro en tools/snatcher_run.py, con los datos donde los pone el juego (0xA520) y la llamada que usa &eacute;l (0xC815); lo que escribe en el PSG y en el SCC+ se sintetiza a MP3 (tools/musicas.py). Cada pieza se nombra por su disco y su posici&oacute;n en el fichero, que es el n&uacute;mero con el que la pide el juego.

| Pieza | Discos | Bytes | Duraci&oacute;n | Escuchar |
|---|---|---|---|---|
| Disco 1, 0x0002 | 1, 2, 3 | 571 | entrada de 0:25 y bucle de 0:26 | <audio controls preload="none" src="../musica/d1_0002.mp3"></audio> |
| Disco 1, 0x023F | 1, 2, 3 | 996 | entrada de 0:25 y bucle de 0:40 | <audio controls preload="none" src="../musica/d1_023F.mp3"></audio> |
| Disco 1, 0x0625 | 1, 2, 3 | 1043 | entrada de 0:06 y bucle de 0:51 | <audio controls preload="none" src="../musica/d1_0625.mp3"></audio> |
| Disco 1, 0x0A3A | 1, 2, 3 | 888 | entrada de 0:31 y bucle de 0:32 | <audio controls preload="none" src="../musica/d1_0A3A.mp3"></audio> |
| Disco 1, 0x0DB4 | 1, 2, 3 | 440 | 0:12, y acaba | <audio controls preload="none" src="../musica/d1_0DB4.mp3"></audio> |
| Disco 1, 0x0F6E | 1, 2, 3 | 720 | entrada de 0:31 y bucle de 0:44 | <audio controls preload="none" src="../musica/d1_0F6E.mp3"></audio> |
| Disco 1, 0x1240 | 1, 2, 3 | 562 | entrada de 0:15 y bucle de 0:18 | <audio controls preload="none" src="../musica/d1_1240.mp3"></audio> |
| Disco 1, 0x1474 | 1, 2, 3 | 564 | entrada de 0:15 y bucle de 0:18 | <audio controls preload="none" src="../musica/d1_1474.mp3"></audio> |
| Disco 1, 0x16AA | 1, 2, 3 | 496 | entrada de 0:03 y bucle de 0:32 | <audio controls preload="none" src="../musica/d1_16AA.mp3"></audio> |
| Disco 1, 0x189C | 1, 2, 3 | 1127 | entrada de 0:17 y bucle de 0:29 | <audio controls preload="none" src="../musica/d1_189C.mp3"></audio> |
| Disco 1, 0x1D05 | 1, 2, 3 | 644 | 0:30, y acaba | <audio controls preload="none" src="../musica/d1_1D05.mp3"></audio> |
| Disco 1, 0x1F8B | 1, 2, 3 | 310 | entrada de 0:03 y bucle de 0:23 | <audio controls preload="none" src="../musica/d1_1F8B.mp3"></audio> |
| Disco 1, 0x20C3 | 1, 2, 3 | 604 | entrada de 0:14 y bucle de 0:25 | <audio controls preload="none" src="../musica/d1_20C3.mp3"></audio> |
| Disco 1, 0x2321 | 1, 2, 3 | 925 | entrada de 0:02 y bucle de 0:33 | <audio controls preload="none" src="../musica/d1_2321.mp3"></audio> |
| Disco 1, 0x26C0 | 1, 2, 3 | 129 | entrada de 0:01 y bucle de 0:07 | <audio controls preload="none" src="../musica/d1_26C0.mp3"></audio> |
| Disco 1, 0x2743 | 1, 2, 3 | 257 | entrada de 0:04 y bucle de 0:22 | <audio controls preload="none" src="../musica/d1_2743.mp3"></audio> |
| Disco 1, 0x2846 | 1, 2, 3 | 157 | entrada de 0:03 y bucle de 0:14 | <audio controls preload="none" src="../musica/d1_2846.mp3"></audio> |
| Disco 1, 0x28E5 | 1, 2, 3 | 2017 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d1_28E5.mp3"></audio> |
| Disco 1, 0x30C8 | 1, 2, 3 | 182 | entrada de 0:09 y bucle de 0:09 | <audio controls preload="none" src="../musica/d1_30C8.mp3"></audio> |
| Disco 1, 0x3180 | 1, 2, 3 | 1370 | entrada de 0:32 y bucle de 0:42 | <audio controls preload="none" src="../musica/d1_3180.mp3"></audio> |
| Disco 1, 0x36DC | 1 | 938 | entrada de 0:38 y bucle de 0:51 | <audio controls preload="none" src="../musica/d1_36DC.mp3"></audio> |
| Disco 1, 0x3A88 | 1 | 1506 | entrada de 1:07 y bucle de 1:12 | <audio controls preload="none" src="../musica/d1_3A88.mp3"></audio> |
| Disco 1, 0x406C | 1 | 2363 | entrada de 0:58 y bucle de 0:44 | <audio controls preload="none" src="../musica/d1_406C.mp3"></audio> |
| Disco 1, 0x4B10 | 1 | 1495 | entrada de 0:38 y bucle de 0:51 | <audio controls preload="none" src="../musica/d1_4B10.mp3"></audio> |
| Disco 1, 0x50E9 | 1 | 345 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d1_50E9.mp3"></audio> |
| Disco 1, 0x5244 | 1 | 1304 | 0:13, y acaba | <audio controls preload="none" src="../musica/d1_5244.mp3"></audio> |
| Disco 2, 0x36DC | 2 | 803 | entrada de 0:25 y bucle de 0:08 | <audio controls preload="none" src="../musica/d2_36DC.mp3"></audio> |
| Disco 2, 0x3A01 | 2 | 712 | entrada de 0:42 y bucle de 0:42 | <audio controls preload="none" src="../musica/d2_3A01.mp3"></audio> |
| Disco 2, 0x3CCB | 2 | 547 | entrada de 0:25 y bucle de 0:51 | <audio controls preload="none" src="../musica/d2_3CCB.mp3"></audio> |
| Disco 2, 0x3EF0 | 2 | 1565 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d2_3EF0.mp3"></audio> |
| Disco 2, 0x450F | 2 | 1377 | entrada de 0:54 y bucle de 1:48 | <audio controls preload="none" src="../musica/d2_450F.mp3"></audio> |
| Disco 2, 0x4A72 | 2 | 235 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d2_4A72.mp3"></audio> |
| Disco 2, 0x4B5F | 2 | 168 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d2_4B5F.mp3"></audio> |
| Disco 2, 0x4C09 | 2 | 234 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d2_4C09.mp3"></audio> |
| Disco 2, 0x4DD3 | 2 | 1727 | entrada de 1:14 y bucle de 0:16 | <audio controls preload="none" src="../musica/d2_4DD3.mp3"></audio> |
| Disco 2, 0x54B4 | 2 | 439 | entrada de 0:02 y bucle de 0:25 | <audio controls preload="none" src="../musica/d2_54B4.mp3"></audio> |
| Disco 3, 0x3777 | 3 | 643 | entrada de 0:03 y bucle de 0:44 | <audio controls preload="none" src="../musica/d3_3777.mp3"></audio> |
| Disco 3, 0x39FC | 3 | 582 | entrada de 0:37 y bucle de 0:38 | <audio controls preload="none" src="../musica/d3_39FC.mp3"></audio> |
| Disco 3, 0x3C44 | 3 | 701 | entrada de 0:37 y bucle de 0:38 | <audio controls preload="none" src="../musica/d3_3C44.mp3"></audio> |
| Disco 3, 0x3F03 | 3 | 842 | entrada de 0:01 y bucle de 0:19 | <audio controls preload="none" src="../musica/d3_3F03.mp3"></audio> |
| Disco 3, 0x424F | 3 | 561 | entrada de 0:40 y bucle de 0:40 | <audio controls preload="none" src="../musica/d3_424F.mp3"></audio> |
| Disco 3, 0x4482 | 3 | 706 | entrada de 0:29 y bucle de 0:32 | <audio controls preload="none" src="../musica/d3_4482.mp3"></audio> |
| Disco 3, 0x4746 | 3 | 1814 | entrada de 0:32 y bucle de 0:59 | <audio controls preload="none" src="../musica/d3_4746.mp3"></audio> |
| Disco 3, 0x4E5E | 3 | 133 | entrada de 0:01 y bucle de 0:08 | <audio controls preload="none" src="../musica/d3_4E5E.mp3"></audio> |
| Disco 3, 0x4EE5 | 3 | 477 | no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido) | <audio controls preload="none" src="../musica/d3_4EE5.mp3"></audio> |

No se publican, por ser efectos (bucles de menos de 5 s o piezas de menos de 10 s): Disco 1, 0x49A9, Disco 2, 0x4CF5, Disco 3, 0x36DC.

La vuelta se halla como en el resto de la serie: el cuadro en el que el estado de los 8 canales del controlador (desde 0x9DD9, 0x3D bytes cada uno) se repite, sin contar los contadores de las &oacute;rdenes de repetici&oacute;n (0xFB y 0xFC). Los MP3 que vuelven a empezar dan la vuelta entera y 8 s m&aacute;s con fundido. Las m&uacute;sicas no est&aacute;n cotejadas con openMSX.

