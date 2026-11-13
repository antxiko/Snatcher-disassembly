# El juego

*Snatcher* es una aventura de Konami para MSX2, de 1988: una novela de detectives en la que se avanza
eligiendo órdenes de un menú. Viene en **tres discos de 720 KB** que se piden unos a otros y con un
**cartucho de sonido SCC+** que no tiene ROM: son 64 KB de RAM en los que el juego carga su motor y su
controlador de música. Esta página no destripa nada; el recorrido entero está en [El mapa](EL-MAPA.html).

Todos los dibujos de esta web los pinta **el propio motor del juego**, ejecutado desde los discos
(tools/dibujos.py): no son capturas.

## El arranque

El disco 1 enseña el logotipo de Konami, un aviso («この物語はフィクションであり…», *esta historia es
ficción…*), una dedicatoria («…全ての『サイバー・パンカー』に捧げる», *a todos los «cyberpunkers»*) y el título.

<img src="../imagenes/dibujos/d1_020D.png" alt="El título" width="352">

Después pregunta si se quiere **registrar un nombre** (0 sí, 1 no): el nombre que se escribe con el teclado
pasa a ser el del protagonista, y el texto lo pone donde va el código 0xFD00. Sin nombre, es **Gillian Seed**.

## La apertura

«１９９１年 ６月 ６日 モスクワ»: el 6 de junio de 1991 explota un laboratorio de Moscú y se escapa un arma
biológica, *Lucifer-α*, que mata a la mitad del mundo. Es «el gran desastre». Cincuenta años después
aparecen los **bioroides**: llegan en invierno, matan a una persona y ocupan su lugar con piel artificial,
sudor y sangre. Como roban el cuerpo (*snatch*), se les llama **Snatchers** (la narración entera, con su
traducción, en [Los textos](LOS-TEXTOS.html)).

<img src="../imagenes/dibujos/d1_0213.png" alt="El laboratorio de la apertura" width="352">

## Neo Kobe

La acción pasa en **Neo Kobe City**. El protagonista acaba de entrar en **JUNKER**, la unidad que caza
Snatchers; el propio juego explica el nombre: *Judgement Uninfected Naked Kind and Execute Ranger*.

<img src="../imagenes/dibujos/d1_0237.png" alt="Neo Kobe de noche" width="352">
<img src="../imagenes/dibujos/d2_02D6.png" alt="Una calle de Neo Kobe" width="352">

## Cómo se juega

Cada escena enseña un dibujo, el texto de quien habla y, a la derecha, un **menú numerado**. Se elige con las
cifras. En la recepción del cuartel de JUNKER, por ejemplo, el menú es «0 中に入る 1 見る 2 調べる» (*entrar,
mirar, investigar*) y la recepcionista dice «ＪＵＮＫＥＲ本部です。何の御用でしょう？» (*cuartel de JUNKER,
¿en qué puedo ayudarle?*). Las órdenes habituales son 見る (mirar), 調べる (investigar), 話す (hablar) y 聞く
(preguntar), y muchas abren un submenú (mirar → la calle, los neones, los anuncios…).

<img src="../imagenes/dibujos/d2_02AE.png" alt="La recepción de JUNKER" width="352">

## Metal Gear

Al lado va **Metal Gear mk-II** («メタル・ギアｍｋ＿２»), un robot navegador. Anuncia cada sitio al llegar
(«『アルタミラ』前です», *estamos delante del Altamira*), hace de teléfono y guarda la partida: al volver a
cargar dice «御久しぶりです。必ず、帰ってくると信じてました» (*cuánto tiempo; sabía que volverías*). En su
pantalla, con su nombre en el marco, salen otros personajes.

<img src="../imagenes/dibujos/d1_0191.png" alt="Una llamada en la pantalla de Metal Gear" width="352">

## El Tricycle

Los JUNKER se mueven en el **Tricycle** («トライサイクル»), que rueda, flota y vuela. Al subir, Metal Gear
pregunta adónde ir y el menú da los destinos: el cuartel de JUNKER, la casa del protagonista, la de Gibson,
el Altamira, el Outer Heaven, la J_Division, la casa de Iván y la de Freddy (escena 01E6 del disco 1; el mismo
menú en el disco 2, escena 0206, añade los hospitales Ourin y Queen).

<img src="../imagenes/dibujos/d1_0002.png" alt="La cabina del Tricycle" width="352">

## El cuartel de JUNKER

En el cuartel hay una sala de detectives, el despacho del jefe, el taller del mecánico, la sala de
ordenadores (conectada «con todas las bases de datos del país») y la **sala de tiro**, con un sistema de
entrenamiento, *Junker's Eye*, de cuatro niveles.

<img src="../imagenes/dibujos/d2_049B.png" alt="La cabina de tiro Junker's Eye" width="352">

En los tiroteos se apunta a una casilla de una cuadrícula de 3 x 3: con las cifras 1-9, como un teclado
numérico (1-3 la fila de abajo, 7-9 la de arriba), o con **J K L** y **U I O**, que hacen de 1-3 y 4-6: la
fila de arriba solo se alcanza con las cifras (motor, 0x7D57). Para disparar el bláster hay que empuñarlo
antes con **SHIFT**, como explica el propio entrenamiento.

## El sonido

El cartucho SCC+ es RAM pura: el cargador mete en sus bancos 6 y 7 el controlador de sonido (módulo f0D) y en
cada interrupción le da un cuadro. Las músicas se leen de los ficheros 3E-40 (una tanda por disco).
