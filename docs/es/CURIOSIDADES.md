# Curiosidades

## El depurador de Konami, dentro del disco

El fichero 44 del disco 1 (módulo f44) es **el depurador que usaba Konami para probar el guion**. Está en el
disco vendido, pero no se carga nunca:

- El cargador lo llamaba en dos sitios y las dos llamadas apuntan **al `ret` de justo antes**: 0xC12D llama a
  0xC0C7 (un `ret`) en vez de a 0xC0C8, que ponía el banco 8 en 0x6000 y saltaba allí; 0xC351 y el
  controlador de sonido (0x8259, 0x8276) llaman a 0xC102 (otro `ret`) en vez de a 0xC103.
- En la tabla de estados del motor (0x4084), el estado que lo leía del disco empieza con un `jr` que se salta
  la carga (0x40B1).

Lo que hacía se lee en su código. Reconoce 21 letras (tabla 0x62DF), pero solo 10 tienen orden
(tabla 0x60EF):

| Letra | Letrero | Qué hace |
|---|---|---|
| S | STP SET MODE | pide 4 cifras y las pone en 0xB540: salta a esa escena del guion |
| H | HISTORY | enseña el historial: el cargador apuntaba ahí cada lectura de disco y el sonido cada petición |
| K | KEY DISP MODE | enseña 8 x 8 variables del guion desde la que se pida |
| W | WORK DISPLAY | pide banco y dirección y vuelca 16 x 8 bytes |
| E | CLOSE MODE (Y?) | sale del depurador |
| M | KEY SET MODE | pone una variable del guion |
| L | COMMAND LISTING | lista 17 órdenes del guion desde una dirección, con su nombre |
| N | KILL (C:CHR_LD/S:SOUND/D:DEBUGER/L:LIFE_CNTL (R:CHR_REC)) | apaga partes del juego (abajo) |
| A | KEY ALL CLEAR? (Y) | borra las variables |
| I | | quita el error pendiente |

**KILL** escribe `ret` en el código: con S, en el sonido de cada cuadro y en las peticiones de sonido; con D,
en la parada por error (0xC26F). El letrero promete además C (*CHR_LD*) y R (*CHR_REC*), pero las dos hacen
**lo mismo que la S**. Y con **L (LIFE_CNTL)** pone el bit 0 de 0xB566: **el protagonista ya no recibe
daño**. La rutina de daño del motor (`dano`, 0x6D99) sigue mirando ese bit y se sale si está puesto; en el
juego vendido nadie más lo toca.

Para listar el guion, el depurador lleva los **nombres de 95 órdenes** (0x690B): `end`, `if`, `then`, `else`,
`new_pos`, `talk`, `scene_set`, `cmd_load`… El motor vendido tiene una tabla de 137 (0x502A): 43 dan error y
31 no hacen nada; el guion de los discos usa las demás.

## Una clave que nadie llama

En el motor, en 0x5694, hay una rutina sin ninguna llamada. Mira lo último que se ha escrito con el teclado
(0xB750, donde va el nombre del protagonista): si empieza por «ドイ» (*Doi*, en Shift-JIS 0x8368 0x8344) y
siguen **12 cifras hexadecimales** (6 bytes) cuyos bytes 0, 2 y 4, y 1, 3 y 5, dan 0 con XOR, pone la
**variable del guion** que dicen los bytes 3 y 1 al **valor** del byte 4: cualquier variable, a cualquier
valor. Ningún módulo tiene los bytes 94 56 (la dirección); en los discos solo salen dentro de textos y
gráficos.

## La mira

En los tiroteos, la mira tiene 9 casillas que se ordenan como un teclado numérico (tabla 0x7EE2, de la 1 a la
9: 1-3 abajo, 7-9 arriba). Se dispara con la cifra o con **J K L** (1, 2, 3) y **U I O** (4, 5, 6): la fila
de arriba no tiene letra (0x7D57, y lo mismo en el módulo f0C). Los disparos se cuentan en BCD en 0xB5A2 y la
cuenta **se queda en 99** (`daa` y `ret z`).

## Las voces

Cada letra que escribe un personaje suena con un pitido (cargador 0xC8EF). No hay uno por personaje: la tabla
de 0xC94C da a cada uno uno de **6 pitidos**, y 7 se quedan sin voz. 0xDB80 y el bit 1 de 0xB880 los apagan.

## Una instrucción dentro de otra

En 0x4E2A está `or 0xAF` (F6 AF). Pero el motor llama también a 0x4E2B, el segundo byte: ahí ese AF es
`xor a`, y lo que sigue pone 0xB51F a 0. Una sola tira de bytes, dos rutinas.

## El reparto

La tabla de nombres del motor (0x700C) es el reparto del juego: Gillian, Metal Gear, Mika, la recepcionista,
el jefe, Harry, Gibson, Katrina, Napoleón, Isabella, Jamie, Iván, Lisa, Chin Shuuhou... y algún secundario
curioso: «お面ライダー» (*Omen Rider*: お面 es «máscara»; suena a Kamen Rider), «レゲエのおっさん»
(*el tío del reggae*), una «エイリヤン» (*alien*) y «福井さん» (*Fukui-san*), que da el parte del tiempo de
Neo Kobe («本日のネオ・コウベの天気予報を御伝えします»).

## Qué disco hay metido

Cada disco lleva su número en el byte 0x1D de su sector 0 (0, 1 y 2). El cargador (0xC301) lee ese sector y
lo devuelve; la orden 0x78 del guion dice qué disco hace falta y el motor compara (0x4D79).

## Lo que se teclea

En algunos menús el juego pide escribir algo con el teclado: un teléfono, una contraseña, un nombre. La orden
0x6A del guion compara lo escrito (0xB750) palabra a palabra con lo que lleva detrás, y cada respuesta buena
va en su propia 0x6A. Son, entre otras: los teléfonos 691107 y 395644 (los dos, en la posición 0x0724 y
0x076E del fichero de menús de cada disco), las contraseñas de Napoleón «オワッタ» (0x0CFE) y «テンカ»
(0x0DE6), y el 815883 de la puerta de la casa de Gibson (disco 3).

Y en el **fichero de personas de la Gaudí** (menús del disco 2, de 0x4414 a 0x45B4), entre los nombres que
se pueden buscar, hay **dieciséis del equipo de Konami**, en katakana: マツイナオキ, オオタヨシヒコ,
コジマヒデオ, キノシタトミハル, アダチトシヤ, トヨハラコウジ, オザワマサヒコ, フクイヒロユキ, ミナミヨシキ,
サクライマサシ, イワモトシュウコ, シクマサノリ, ナカニシヨシカズ, イカリコマサヒロ, ミズタニイク y
グシケンノリコ. Entre ellos, コジマヒデオ: Hideo Kojima. Cada uno va detrás de su orden 0x6A, como las
respuestas de verdad.

Lo encontró FX (Félix Espina) al traducir el juego, y aquí está comprobado en los discos.

## Preguntas abiertas

- **Los objetos.** Hay registros del fichero 14 que no son un fondo sino un objeto que el motor pone encima
  de la escena (órdenes 0x02, 0x03 y 0x16 de f08: un personaje, una cosa). `tools/dibujos.py` pinta los
  fondos ejecutando la carga del motor, pero esos objetos no salen. Por eso 17 dibujos no se publican: 9 en
  negro o de un color, 5 con el hueco de un objeto, 2 trozos de secuencia y 1 raro (lista en
  `tools/contenido_web.py`, DIBUJOS_FUERA).
- **La música, sin cotejar.** Las 45 de [La música](LA-MUSICA.html) salen de ejecutar el controlador del juego,
  pero no están cotejadas con openMSX.
- **La apertura en movimiento.** No hay GIF de la apertura: grabarla en openMSX se quedó en la pantalla del nombre
  y no salió nada; aquí solo están sus dibujos, en [El mapa](EL-MAPA.html).
- **Cuándo se pasa de una escena a otra.** El mapa dice adónde lleva cada escena, no con qué condición: las
  salidas dependen de variables del guion.
- **El banco 8.** El cargador cargaba el depurador al banco 8, pero el cartucho de Snatcher solo tiene 64 KB
  (bancos 0-7). Quizá el de desarrollo tenía más.
- Los nombres a partir de 0xFD2F salen de otra tabla del motor (0x7077) y en el mapa no están resueltos.
- **Las ventanas del texto.** FX midió que la del diálogo (0xB5E0) tiene 30 columnas y el texto empieza en
  la 7 tras el nombre de quien habla, y que la del menú (0xB600) tiene 10. No está comprobado aquí.
- **Las páginas repetidas del disco 3.** Detrás de las marcas de fin de fichero (FFFF FFFE) del fichero de
  textos 0x13, 50 de las 54 páginas con texto son copias exactas de páginas de antes. No se sabe si el motor
  llega a ellas.
