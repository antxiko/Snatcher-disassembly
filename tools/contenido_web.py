#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de Snatcher.

jekyll.py, make_web.py y mapa_web.py son la maquinaria y no llevan dentro el nombre de ningun
juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-11-14): MODULOS = tools/modulos.py; CODIGO y DATOS =
bytes de codigo trazado (work/<m>.trace.json, bloques "c") y el resto de los 17 modulos;
RUTINAS, INSTRUCCIONES y COMENTARIOS = tools/densidad.py sobre los 17 listados (suma de "de N"
rutinas y de "N instrucciones, M comentarios"). SECTORES = 3 discos x 1.440.
"""

NOMBRE = "Snatcher"
EDITOR = "Konami"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/Snatcher-disassembly"
SHA1 = ("fc08624f1a85f44e333f13304069def6889b4898", "30c7fe07d320abb281ba5d473d853bfa7785248b",
        "c088e3e1b0d771c42b1c474c064be146afc6564e")

SECTORES = 4320
FICHEROS = 71
MODULOS = 17
CODIGO = 35104
DATOS = 27360
RUTINAS = 2194
INSTRUCCIONES = 18020
COMENTARIOS = 4180
ESCENAS = 251          # tools/guion.py: 76 + 114 + 61
DIBUJOS = 154          # docs/imagenes/dibujos (171 PNG) sin los 17 de DIBUJOS_FUERA


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("Los tres discos", "de los discos"), "en": ("The three disks", "disk")}

CIFRAS = {
    "es": [(mil(SECTORES, "es"), "sectores en tres discos, cada uno con su due&ntilde;o"),
           (str(MODULOS), "m&oacute;dulos de c&oacute;digo, reensamblados byte a byte"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (str(ESCENAS), "escenas del guion en el mapa"),
           (str(DIBUJOS), "dibujos pintados por el propio motor"),
           ("45", "m&uacute;sicas tocadas por su controlador"),
           (densidad("es") + " %", "del listado comentado")],
    "en": [(mil(SECTORES, "en"), "sectors on three disks, each with its owner"),
           (str(MODULOS), "code modules, reassembled byte for byte"),
           (mil(CODIGO, "en"), "bytes of code"),
           (str(ESCENAS), "script scenes on the map"),
           (str(DIBUJOS), "pictures painted by the engine itself"),
           ("45", "tunes played by its driver"),
           (densidad("en") + "%", "of the listing commented")],
}

PIE_LEGAL = {
    "es": "<em>Snatcher</em> (スナッチャー) es un juego de Konami para MSX2, de 1988, en tres discos de 720 KB "
          "con un cartucho de sonido SCC+. Todos los derechos siguen siendo de sus titulares. Este trabajo es de "
          "preservaci&oacute;n, estudio y documentaci&oacute;n, y las im&aacute;genes de los discos no se "
          "distribuyen.",
    "en": "<em>Snatcher</em> (スナッチャー) is a 1988 Konami game for the MSX2, on three 720 KB disks with an SCC+ "
          "sound cartridge. All rights remain with their holders. This is preservation, study and documentation "
          "work, and the disk images are not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Snatcher - desensamblado comentado",
        claim="Una aventura de detectives en Neo Kobe: Gillian Seed, investigador de JUNKER, persigue a los "
              "Snatchers, robots que matan a una persona y ocupan su lugar. Se juega eligiendo &oacute;rdenes de "
              "un men&uacute; numerado, con Metal Gear, un robot navegador, al lado. Tres discos que se piden "
              "unos a otros y un cartucho de sonido SCC+ con 64 KB de RAM y ninguna ROM. Las 251 escenas del "
              "guion est&aacute;n en un <b>mapa</b> (con spoilers) y sus 154 dibujos salen de <b>ejecutar el "
              "motor del juego</b>; uno, cotejado con openMSX: 0 bytes distintos.",
        ficha=["Konami - <b>(c) 1988</b>",
               "<b>3 discos</b> de 720 KB y cartucho de sonido <b>SCC+</b>",
               "<b>MSX2</b>", "Volcados <b>fc08624f / 30c7fe07 / c088e3e1</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada dibujo sale de <b>ejecutar el motor del juego</b> desde "
              "los discos en un Z80 y un V9938 escritos para esto (tools/snatcher_run.py), y <b>c&oacute;digo "
              "nuestro lo pinta</b> desde la VRAM.",
    ),
    "en": dict(
        titulo="Snatcher - commented disassembly",
        claim="A detective adventure in Neo Kobe: Gillian Seed, a JUNKER investigator, hunts the Snatchers, robots "
              "that kill a person and take their place. It is played by choosing commands from a numbered menu, "
              "with Metal Gear, a navigator robot, at your side. Three disks that ask for each other and an SCC+ "
              "sound cartridge with 64 KB of RAM and no ROM at all. The 251 scenes of the script are on a "
              "<b>map</b> (with spoilers) and their 154 pictures come from <b>running the game's engine</b>; one, "
              "checked against openMSX: 0 bytes different.",
        ficha=["Konami - <b>(c) 1988</b>",
               "<b>3 disks</b> of 720 KB and an <b>SCC+</b> sound cartridge",
               "<b>MSX2</b>", "Dumps <b>fc08624f / 30c7fe07 / c088e3e1</b>"],
        aviso="<b>There are no screenshots here.</b> Every picture comes from <b>running the game's engine</b> "
              "from the disks on a Z80 and a V9938 written for this (tools/snatcher_run.py), and <b>our own code "
              "paints it</b> from the VRAM.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the opening, Neo Kobe, the command menu, Metal Gear, the Tricycle and JUNKER headquarters (no spoilers)",
      "la apertura, Neo Kobe, el men&uacute; de &oacute;rdenes, Metal Gear, el Tricycle y el cuartel de JUNKER "
      "(sin spoilers)"),
     ("THE-MAP.html", "EL-MAPA.html", "The map (spoilers)", "El mapa (spoilers)",
      "all 251 scenes of the script, disk by disk, with their pictures and where each one leads",
      "las 251 escenas del guion, disco a disco, con sus dibujos y adonde lleva cada una"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune on the three disks, played by the game's own sound driver",
      "todas las m&uacute;sicas de los tres discos, tocadas por el propio controlador de sonido del juego"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "the opening narration and the first dialogues, with their translation, and where the whole text is",
      "la narraci&oacute;n de la apertura y los primeros di&aacute;logos, con su traducci&oacute;n, y d&oacute;nde "
      "est&aacute; el texto entero")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "Konami's debugger left inside, a cheat code nobody calls, invincibility, the 3x3 aim and what is still "
      "not known",
      "el depurador de Konami que se qued&oacute; dentro, una clave que nadie llama, la invencibilidad, la mira "
      "de 3x3 y lo que a&uacute;n no se sabe")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the three disks, their 71 files, the 17 modules, the sound cartridge, the script and the tools",
      "rehacer los tres discos, sus 71 ficheros, los 17 m&oacute;dulos, el cartucho de sonido, el guion y las "
      "herramientas")],
]

VIEJAS = {}

LOGOTIPO = "dibujos/d1_020D.png"

# Dibujos que NO se publican (mirados uno a uno en hojas, 2026-11-14): en negro o de un solo color (registros
# del fichero 14 sin dibujo propio), con el hueco negro de un OBJETO que el motor pone encima en el juego y
# tools/dibujos.py no pinta, o trozos de una secuencia.
DIBUJOS_FUERA = {
    "d1_01E3.png", "d1_0201.png", "d1_0207.png", "d1_0219.png", "d1_037C.png",
    "d2_01E3.png", "d2_0201.png", "d2_026B.png", "d2_0290.png", "d2_03C2.png", "d2_0600.png",
    "d3_038C.png", "d3_03A8.png", "d3_041D.png", "d3_0483.png", "d3_061E.png", "d3_0637.png",
}

# Los nombres de quien habla, de la tabla del motor (f05 0x700C; tools/texto.py nombres())
NOMBRES_PERSONAJES = {
    "ギリアン": ("Gillian", "Gillian"), "メタルギア": ("Metal Gear", "Metal Gear"), "ミカ": ("Mika", "Mika"),
    "受付嬢": ("Receptionist", "Recepcionista"), "局長": ("The chief", "El jefe"), "ハリ－": ("Harry", "Harry"),
    "ギブスン": ("Gibson", "Gibson"), "カトリ－ヌ": ("Katrina", "Katrina"), "ナポレオン": ("Napoleon", "Napoleón"),
    "イザベラ": ("Isabella", "Isabella"), "マスタ－": ("The bartender", "El dueño del bar"),
    "ジェミ－": ("Jamie", "Jamie"), "イワン": ("Ivan", "Iván"), "リサ": ("Lisa", "Lisa"),
    "陳　周鳳": ("Chin Shuuhou", "Chin Shuuhou"), "アナウンス": ("Announcement", "Anuncio"),
    "レゲエのおっさん": ("The reggae guy", "El tío del reggae"), "お面ライダ－": ("Omen Rider", "Omen Rider"),
    "エイリヤン": ("Alien", "Alien"), "おかねさん": ("Okane-san", "Okane-san"), "Ｈ２Ｏ": ("H2O", "H2O"),
    "呼び込み": ("Barker", "El que capta clientes"), "通行人": ("Passer-by", "Transeúnte"),
    "運転手": ("Driver", "Conductor"), "福井さん": ("Fukui-san", "Fukui-san"), "女": ("Woman", "Mujer"),
    "男": ("Man", "Hombre"), "店員": ("Shop assistant", "Dependiente"), "客": ("Customer", "Cliente"),
}

MAPA_TXT = {
    "es": dict(
        titulo="El mapa (spoilers)",
        aviso="> **Aviso: esta p&aacute;gina destripa el juego entero.** Est&aacute;n todas las escenas, con "
              "sus dibujos y sus frases, tambi&eacute;n las del final. Si vas a jugarlo, vuelve despu&eacute;s.",
        intro="El guion de Snatcher est&aacute; partido en **escenas**: cada una es un registro del fichero 17 "
              "del disco en el que est&aacute; (0x200 bytes desde su posici&oacute;n) con &oacute;rdenes del "
              "int&eacute;rprete del motor: qu&eacute; dibujo poner (orden 0x65), qu&eacute; men&uacute; "
              "ense&ntilde;ar (0x5F), qu&eacute; p&aacute;ginas de texto (0x57) y a qu&eacute; escena pasar "
              "(0x60). Este mapa sale de leer esas &oacute;rdenes en los discos (tools/guion.py): de cada escena, "
              "las escenas a las que lleva, ella misma o la opci&oacute;n de su men&uacute; que se elija. Los "
              "dibujos los pinta el propio motor (tools/dibujos.py), y la frase es la primera de la primera "
              "p&aacute;gina que pide la escena, con su traducci&oacute;n. Que una escena lleve a otra no dice "
              "*cu&aacute;ndo*: muchas salidas dependen de variables del guion (lo que ya se ha visto o hablado). "
              "En el esquema de cada disco, las cajas naranjas son las 11 entradas de su cabecera, las azules "
              "tienen dibujo y las grises no; se pincha una caja para ir a su ficha.",
        disco="Disco %d: %d escenas",
        discos=["El primero: el arranque (aviso, dedicatoria, t&iacute;tulo) y la apertura empiezan en la escena "
                "0D00; la 0F2C, al final de la apertura, pide el disco 2. Lleva tambi&eacute;n escenas de Neo "
                "Kobe que vuelven a pedir el disco 2 (1338 y 17A2).",
                "El juego empieza de verdad aqu&iacute;: la escena 09CA es la primera de la cabecera, y la "
                "0DAE, la recepci&oacute;n del cuartel de JUNKER, es la primera que espera una orden del "
                "jugador.",
                "El tercero; su escena 1C18 vuelve a pedir el disco 1."],
        escena="Disco %d, escena %04X",
        pide_disco="Pide el disco: %s.",
        lleva="Lleva a:",
    ),
    "en": dict(
        titulo="The map (spoilers)",
        aviso="> **Warning: this page spoils the whole game.** Every scene is here, with its pictures and its "
              "lines, the ending ones too. If you are going to play it, come back afterwards.",
        intro="Snatcher's script is split into **scenes**: each one is a record of file 17 of the disk it lives "
              "on (0x200 bytes from its position) with orders for the engine's interpreter: which picture to show "
              "(order 0x65), which menu (0x5F), which text pages (0x57) and which scene to go to next (0x60). This "
              "map comes from reading those orders on the disks (tools/guion.py): for every scene, the scenes it "
              "leads to, by itself or through the option of its menu that is chosen. The pictures are painted by "
              "the engine itself (tools/dibujos.py), and the line is the first one of the first page the scene asks "
              "for, with its translation. That a scene leads to another does not say *when*: many exits depend on "
              "script variables (what has already been seen or talked about). In each disk's diagram, orange boxes "
              "are the 11 entries of its header, blue ones have a picture and grey ones do not; click a box to go "
              "to its card.",
        disco="Disk %d: %d scenes",
        discos=["The first one: the boot (notice, dedication, title) and the opening start at scene 0D00; scene "
                "0F2C, at the end of the opening, asks for disk 2. It also carries Neo Kobe scenes that ask for "
                "disk 2 again (1338 and 17A2).",
                "The game proper starts here: scene 09CA is the first of the header, and 0DAE, the reception of "
                "JUNKER headquarters, is the first one that waits for an order from the player.",
                "The third one; its scene 1C18 asks for disk 1 again."],
        escena="Disk %d, scene %04X",
        pide_disco="Asks for disk: %s.",
        lleva="Leads to:",
    ),
}

MUSICA_TXT = {
    "es": dict(
        titulo="La m&uacute;sica",
        intro="Las m&uacute;sicas est&aacute;n en los ficheros 3E, 3F y 40, uno por disco: registros con dos bytes de "
              "largo y los datos detr&aacute;s. Los 20 primeros son iguales en los tres; cada disco a&ntilde;ade los "
              "suyos (7, 11 y 10): 48 en total. Aqu&iacute; suenan **ejecutando el controlador de sonido del juego** "
              "(m&oacute;dulo f0D, en los bancos 6 y 7 del cartucho SCC+) cuadro a cuadro en tools/snatcher_run.py, "
              "con los datos donde los pone el juego (0xA520) y la llamada que usa &eacute;l (0xC815); lo que escribe "
              "en el PSG y en el SCC+ se sintetiza a MP3 (tools/musicas.py). Cada pieza se nombra por su disco y su "
              "posici&oacute;n en el fichero, que es el n&uacute;mero con el que la pide el juego.",
        columnas=["Pieza", "Discos", "Bytes", "Duraci&oacute;n", "Escuchar"],
        pieza="Disco %d, 0x%04X",
        vuelve="entrada de %s y bucle de %s",
        acaba="%s, y acaba",
        sin_vuelta="no se repite en 4 minutos (aqu&iacute;, 4 minutos y fundido)",
        efectos="No se publican, por ser efectos (bucles de menos de 5 s o piezas de menos de 10 s): %s.",
        como="La vuelta se halla como en el resto de la serie: el cuadro en el que el estado de los 8 canales del "
             "controlador (desde 0x9DD9, 0x3D bytes cada uno) se repite, sin contar los contadores de las "
             "&oacute;rdenes de repetici&oacute;n (0xFB y 0xFC). Los MP3 que vuelven a empezar dan la vuelta "
             "entera y 8 s m&aacute;s con fundido. Las m&uacute;sicas no est&aacute;n cotejadas con openMSX.",
    ),
    "en": dict(
        titulo="The music",
        intro="The tunes are in files 3E, 3F and 40, one per disk: records with a two-byte length and the data "
              "after it. The first 20 are the same on all three; each disk adds its own (7, 11 and 10): 48 in "
              "all. Here they play by **running the game's own sound driver** (module f0D, in banks 6 and 7 of "
              "the SCC+ cartridge) frame by frame in tools/snatcher_run.py, with the data where the game puts it "
              "(0xA520) and the call it uses (0xC815); what it writes to the PSG and the SCC+ is synthesised to "
              "MP3 (tools/musicas.py). Each piece is named by its disk and its position in the file, which is the "
              "number the game asks for it by.",
        columnas=["Piece", "Disks", "Bytes", "Length", "Listen"],
        pieza="Disk %d, 0x%04X",
        vuelve="a %s intro and a %s loop",
        acaba="%s, and ends",
        sin_vuelta="does not repeat within 4 minutes (here, 4 minutes and a fade)",
        efectos="Not published, as they are effects (loops under 5 s or pieces under 10 s): %s.",
        como="The loop is found as in the rest of the series: the frame at which the state of the driver's 8 "
             "channels (from 0x9DD9, 0x3D bytes each) repeats, leaving out the counters of the repeat orders "
             "(0xFB and 0xFC). The MP3s that loop play the whole loop and 8 more seconds with a fade. The music "
             "has not been checked against openMSX.",
    ),
}
