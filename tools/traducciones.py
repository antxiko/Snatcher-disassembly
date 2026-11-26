#!/usr/bin/env python3
"""Traducciones a mano (ingles y castellano) de las frases con las que empieza cada escena del
mapa y de las opciones de los menus que llevan de una escena a otra.

El japones sale de los discos (tools/mapa_escenas.py titulos, en el mismo orden que aqui); este
fichero solo guarda las traducciones, en ese orden, y las empareja con el original al cargarlo:
asi no se reescribe a mano ningun texto del juego. [ギリアン] es el nombre del protagonista
(0xFD00/0xFD01 en el texto: Gillian Seed).
"""
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))

FRASES = [
    ("", ""),
    ("《JUNKER shooting training system, \"Junker's Eye\"》", "《Sistema de tiro de JUNKER, «Junker's Eye»》"),
    ("Still, to fire the blaster you have to draw it first. When you shoot, draw the blaster with the SHIFT key. "
     "All right?", "Eso sí, para disparar el bláster hay que empuñarlo antes. Para disparar, empuña el bláster con "
     "la tecla SHIFT. ¿De acuerdo?"),
    ("Gillian, this is outside your apartment", "Gillian, estamos delante de tu piso"),
    ("This is Gillian's living room", "Es el salón de Gillian"),
    ("This is Gillian's bathroom", "Es el baño de Gillian"),
    ("Mr Gillian Seed? I do apologise...", "¿El señor Gillian Seed? Disculpe usted..."),
    ("Gillian! Did you find Katrina?", "¡Gillian! ¿Has encontrado a Katrina?"),
    ("Gillian! Quick, go to the old man!", "¡Gillian! ¡Rápido, ve con el viejo!"),
    ("\"...THX_1105, 'Gillian Seed'...", "«...THX_1105, 'Gillian Seed'..."),
    ("Inside 'Outer Heaven'", "Dentro del 'Outer Heaven'"),
    ("Outside 'Outer Heaven'", "Delante del 'Outer Heaven'"),
    ("Outside the 'Altamira'", "Delante del 'Altamira'"),
    ("Inside 'Joy Division'", "Dentro de la 'Joy Division'"),
    ("Outside 'Joy Division'", "Delante de la 'Joy Division'"),
    ("We are on the 'Tricycle'. Where to?", "Estamos en el 'Tricycle'. ¿Adónde vamos?"),
    ("We have arrived at 'QUEEN' hospital", "Hemos llegado al hospital 'QUEEN'"),
    ("Ah, that neon sign! It is the same one left in Little John's memory!",
     "¡Ah, ese letrero de neón! ¡Es el mismo que quedó en la memoria de Little John!"),
    ("Ah! This is...", "¡Ah! Esto es..."),
    ("Ah! Someone is lying on the ground", "¡Ah! Hay alguien tirado en el suelo"),
    ("You have destroyed the computer. So the investigation ends here...",
     "Has destruido el ordenador. Así que la investigación termina aquí..."),
    ("Oh, Harry is back... Gillian, this is the JUNKER mechanic, 'Harry Benson'",
     "Vaya, Harry ha vuelto... Gillian, este es el mecánico de JUNKER, 'Harry Benson'"),
    ("Huh? We have come out somewhere strange. Ah! This place is...!",
     "¿Eh? Hemos salido a un sitio raro. ¡Ah! ¡Esto es...!"),
    ("Ugh!", "¡Uf!"),
    ("Hmm... this alone does not prove that 'Freddy Nielsen' is a Snatcher",
     "Mmm... con esto solo no se puede asegurar que 'Freddy Nielsen' sea un Snatcher"),
    ("Hey, Gillian. What's up? Working hard, I see", "Hombre, Gillian. ¿Qué tal? Dándolo todo, ¿eh?"),
    ("Oh... Gillian. I've grown old... ugh! Look at the state of me",
     "Ah... eres tú, Gillian. Me he hecho viejo... ¡uf! Mírame cómo estoy"),
    ("Ohhh! So I had a home to go back to too?", "¡Ohhh! ¿Así que yo también tenía una casa a la que volver?"),
    ("Something is wrong!! The Tricycle is out of control!!", "¡¡Algo va mal!! ¡¡El Tricycle se ha desbocado!!"),
    ("This is the detectives' room of the JUNKER investigators (runners).",
     "Esta es la sala de detectives de los investigadores de JUNKER (runners)."),
    ("This is the mechanics room. All the gear and weapons the JUNKER (runners) use are made here. Oh? Harry does "
     "not seem to be in right now...", "Este es el taller. Todo el equipo y las armas que usan los JUNKER (runners) "
     "se hacen aquí. ¿Vaya? Parece que Harry no está ahora..."),
    ("This is the shooting room. The JUNKER practise here and sharpen their aim",
     "Esta es la sala de tiro. Los JUNKER practican aquí y afinan la puntería"),
    ("This is the computer room of JUNKER headquarters. It is networked with every database in the country, so "
     "any information can be pulled out freely", "Esta es la sala de ordenadores del cuartel de JUNKER. Está "
     "conectada con todas las bases de datos del país, así que se puede sacar cualquier información"),
    ("Hey, out of the way! Don't stand in the middle of the road!", "¡Eh, quita de en medio! ¡No te plantes en mitad "
     "de la calle!"),
    ("This is the JUNKER's own vehicle, the 'Tricycle'. It runs on three wheels, hovers and flies at high speed. "
     "It is basically a VTOL, so it can rise straight up even in tight spots", "Este es el vehículo propio de "
     "JUNKER, el 'Tricycle'. Rueda sobre tres ruedas, va en colchón de aire y vuela a gran velocidad. En el fondo "
     "es un VTOL, así que puede subir en vertical incluso en sitios estrechos"),
    ("Of course! The figure that vanished at the ruined factory where Gibson was killed used this tunnel too",
     "¡Claro! La figura que desapareció de golpe en la fábrica abandonada donde mataron a Gibson también usó "
     "este túnel"),
    ("That's right. Before the army took me in three years ago, I remember nothing at all...",
     "Así es. De antes de que el ejército me recogiera hace tres años no recuerdo absolutamente nada..."),
    ("First, how do we get out of here?", "Antes, hay que ver cómo salimos de aquí"),
    ("Well then, let us go over your report...", "Bien, repasemos tu informe..."),
    ("Where shall I show you first?", "¿Por dónde empezamos la visita?"),
    ("How far does this go?", "¿Hasta dónde llega esto?"),
    ("Find Katrina, whatever it takes. Before it is too late", "Encuentra a Katrina, cueste lo que cueste. "
     "Antes de que sea demasiado tarde"),
    ("Sit down, Gillian. It's safer in the crowd", "Siéntate, Gillian. Entre la gente se está más seguro"),
    ("It's no good! It's over!", "¡No hay nada que hacer! ¡Se acabó!"),
    ("So you're the new JUNKER...", "Así que tú eres el nuevo JUNKER..."),
    ("Hm? It's too dark to see anything", "¿Eh? Está tan oscuro que no se ve nada"),
    ("Near Ivan Rodriguez's house", "Cerca de la casa de Iván Rodríguez"),
    ("This is Ourin hospital", "Es el hospital Ourin"),
    ("Gibson's living room", "El salón de Gibson"),
    ("Gibson's study", "El estudio de Gibson"),
    ("Outside Gibson's house", "Delante de la casa de Gibson"),
    ("The computer room", "La sala de ordenadores"),
    ("The computer room. What will you do?", "La sala de ordenadores. ¿Qué hacemos?"),
    ("We have arrived at Jean-Jack Gibson's house. What now?", "Hemos llegado a la casa de Jean-Jack Gibson. "
     "¿Qué hacemos?"),
    ("I can hear something like a timer. Please turn the volume all the way up",
     "Se oye algo como un temporizador. Sube el volumen al máximo"),
    ("We got in a taxi", "Hemos subido a un taxi"),
    ("The detectives' room", "La sala de detectives"),
    ("The detectives' room. What will you do?", "La sala de detectives. ¿Qué hacemos?"),
    ("Inside the Tricycle. The computer is driving.", "Dentro del Tricycle. Conduce el ordenador."),
    ("Napoleon has gone home...", "Napoleón se ha ido..."),
    ("To meet Napoleon you have to contact him by videophone", "Para ver a Napoleón hay que contactar con él "
     "por videoteléfono"),
    ("Ah, ah... aaatchoo! ... Excuse me", "Ah, ah... ¡aaachís! ... Perdón"),
    ("Perfect! Next, try the intermediate level.", "¡Perfecto! Ahora prueba el nivel intermedio."),
    ("Freddy's living room", "El salón de Freddy"),
    ("Freddy's bathroom", "El baño de Freddy"),
    ("This is Freddy Nielsen's apartment block. Number 202, on the second floor up there",
     "Es el bloque de pisos de Freddy Nielsen. El 202, en la segunda planta de ahí arriba"),
    ("We have come out in front of Freddy Nielsen's place", "Hemos salido delante de la casa de Freddy Nielsen"),
    ("The front desk", "La recepción"),
    ("Mika, are you all right?", "Mika, ¿estás bien?"),
    ("The mechanics room", "El taller"),
    ("The mechanics room. Oh? Harry still isn't back... he must be off drinking somewhere again. Surely?",
     "El taller. ¿Vaya? Harry aún no ha vuelto... estará otra vez bebiendo por ahí. ¿Seguro?"),
    ("The mechanics room... the old man seems to be out", "El taller... parece que el viejo no está"),
    ("...ugh, mm...", "...uf, mm..."),
    ("...so this is a Snatcher", "...así que esto es un Snatcher"),
    ("...listen, I can hear something", "...escucha, se oye algo"),
    ("...S-somehow, al-right... no, I seem to be fine. My language circuit is a bit off, though...",
     "...B-bueno, de algu-na manera... no, parece que estoy bien. Aunque el circuito del lenguaje me falla un "
     "poco..."),
    ("...we've been thrown out", "...nos han echado"),
    ("...I am sorry. I am... Katrina, Gibson's daughter...", "...Disculpe. Soy... Katrina, la hija de Gibson..."),
    ("Meanwhile, the 'floppy disk' with Gibson's research revealed a crucial weakness of the Snatchers. It seems "
     "that because Gibson found it out... the Snatchers killed him", "Mientras tanto, el 'disquete' con la "
     "investigación de Gibson desveló un punto débil fundamental de los Snatchers. Parece que por saberlo... los "
     "Snatchers acabaron con Gibson"),
    ("Freeze! Gillian Seed", "¡Quieto! Gillian Seed"),
    ("The motion signal is gone...", "La señal de movimiento ha desaparecido..."),
    ("Motion detected! Something is moving", "¡Movimiento detectado! Algo se mueve"),
    ("It seems to lead underground", "Parece que baja al subsuelo"),
    ("Reporting...", "Informo..."),
    ("The shooting room", "La sala de tiro"),
    ("The shooting room. What will you do?", "La sala de tiro. ¿Qué hacemos?"),
    ("The chief's office", "El despacho del jefe"),
    ("The chief's office... oh? There is something on the desk", "El despacho del jefe... ¿eh? Hay algo en la mesa"),
    ("The chief's office... the chief seems to be out", "El despacho del jefe... parece que el jefe no está"),
    ("We are inside the factory", "Estamos dentro de la fábrica"),
    ("We have arrived at the ruined factory. What now?", "Hemos llegado a la fábrica abandonada. ¿Qué hacemos?"),
    ("We have arrived at the ruined factory", "Hemos llegado a la fábrica abandonada"),
    ("Welcome back, Gillian. I'm glad to see you safe again", "Bienvenido, Gillian. Me alegra verte sano y salvo "
     "otra vez"),
    ("Welcome back, Gillian. So? Is the investigation going well?", "Bienvenido, Gillian. ¿Qué tal? ¿Avanza la "
     "investigación?"),
    ("The clue is Little John's 'memory'...?", "¿La pista es la 'memoria' de Little John...?"),
    ("There's no time. Let's get out of here, quick!", "¡No hay tiempo! ¡Salgamos de aquí, rápido!"),
    ("The headquarters corridor", "El pasillo del cuartel"),
    ("Could this really be the hospital Gibson spoke of, 'the Snatchers' maintenance hospital'?",
     "¿Será este de verdad el hospital del que hablaba Gibson, 'el hospital de mantenimiento de los Snatchers'?"),
    ("Where shall I show you next?", "¿Qué te enseño ahora?"),
    ("My father's study. Nothing has been touched since yesterday. It is as it was before he died",
     "El estudio de mi padre. No se ha tocado nada desde ayer. Está como antes de que muriera"),
    ("We have come out into the hospital corridor", "Hemos salido al pasillo del hospital"),
    ("We are inside the hospital... this seems to be reception", "Estamos dentro del hospital... esto parece la "
     "recepción"),
    ("It is long past the agreed time. Hasn't Napoleon gone home?", "Ha pasado mucho de la hora acordada. "
     "¿No se habrá ido Napoleón?"),
    ("Dead end", "Sin salida"),
    ("The back yard", "El patio de atrás"),
    ("Look! ... Light!!", "¡Mira! ... ¡¡Luz!!"),
    ("We've been thrown out...", "Nos han echado..."),
    ("!", "¡!"),
    ("We went into room 1", "Hemos entrado en la habitación 1"),
    ("We went into room 2", "Hemos entrado en la habitación 2"),
    ("Room 202... this is it", "La 202... es aquí"),
    ("We are outside room 301", "Estamos delante de la 301"),
    ("JUNKER headquarters. How may I help you?", "Cuartel de JUNKER. ¿En qué puedo ayudarle?"),
    ("We have arrived at JUNKER headquarters. What now?", "Hemos llegado al cuartel de JUNKER. ¿Qué hacemos?"),
]

OPCIONES = [
    ("'Door 1'", "'Puerta 1'"), ("'Door 2'", "'Puerta 2'"), ("'Door 3'", "'Puerta 3'"),
    ("around", "alrededor"), ("nape of the neck", "la nuca"), ("Okane-san", "Okane-san"),
    ("Omen Rider", "Omen Rider"), ("Outer Heaven", "Outer Heaven"),
    ("outside the Altamira", "delante del Altamira"), ("Ivan's house", "casa de Iván"),
    ("Ourin hospital", "hospital Ourin"), ("don't use the Gaudi", "no usar la Gaudi"),
    ("Gibson's house", "casa de Gibson"), ("Gillian's house", "casa de Gillian"),
    ("Queen hospital", "hospital Queen"), ("sneeze", "estornudar"), ("computer room", "sala de ordenadores"),
    ("computer room", "sala de ordenadores"), ("sticker", "pegatina"),
    ("open the shutter", "abrir la persiana"), ("shower booth", "ducha"), ("save A", "grabar A"),
    ("save B", "grabar B"), ("save C", "grabar C"), ("take a taxi", "coger un taxi"),
    ("chessboard", "tablero de ajedrez"), ("table", "mesa"), ("detectives' room", "sala de detectives"),
    ("smash the computer", "romper el ordenador"), ("Freddy's house", "casa de Freddy"),
    ("front desk", "recepción"), ("booth", "cabina"), ("mechanics room", "taller"),
    ("turn on the light", "encender la luz"), ("level 1", "nivel 1"), ("level 2", "nivel 2"),
    ("level 3", "nivel 3"), ("level 4", "nivel 4"), ("underwear", "ropa interior"), ("go inside", "entrar"),
    ("register again", "volver a registrarse"), ("ahead", "delante"), ("move forward", "avanzar"),
    ("register a name", "registrar un nombre"), ("barker", "el que capta clientes"), ("go outside", "salir"),
    ("start", "empezar"), ("the room", "la habitación"), ("shooting room", "sala de tiro"),
    ("chief's office", "despacho del jefe"), ("back to the living room", "volver al salón"),
    ("go to the living room", "ir al salón"), ("go into the shop", "entrar en la tienda"),
    ("corridor", "pasillo"), ("move back", "retroceder"), ("back to the study", "volver al estudio"),
    ("back to the study", "volver al estudio"), ("go to the study", "ir al estudio"),
    ("start from the beginning", "empezar desde el principio"),
    ("the stain on the desk", "la mancha de la mesa"), ("go into the bathroom", "entrar en el baño"),
    ("go to the bathroom", "ir al baño"), ("don't register", "no registrarse"), ("window", "ventana"),
    ("tension", "tensión"), ("go out front", "salir a la calle"),
    ("go to the back yard", "ir al patio de atrás"), ("talk", "hablar"), ("get in the car", "subir al coche"),
    ("get out of the car", "bajar del coche"), ("approach", "acercarse"), ("liquor", "licor"),
    ("go to room 301", "ir a la 301"), ("JUNKER headquarters", "cuartel de JUNKER"),
    ("J_Division", "J_Division"),
]


def tabla():
    """{japones: (ingles, castellano)} emparejando por orden con la lista que da el mapa."""
    r = subprocess.run([sys.executable, os.path.join(AQUI, "mapa_escenas.py"), "titulos"],
                       capture_output=True, encoding="utf-8", env=dict(os.environ, PYTHONIOENCODING="utf-8"))
    lineas = r.stdout.splitlines()
    corte = lineas.index("----")
    frases = lineas[:corte]
    opciones = [x for x in lineas[corte + 1:] if x]
    if len(frases) != len(FRASES) or len(opciones) != len(OPCIONES):
        raise SystemExit("las traducciones no casan: %d/%d frases, %d/%d opciones" % (
            len(frases), len(FRASES), len(opciones), len(OPCIONES)))
    t = dict(zip(frases, FRASES))
    t.update(zip(opciones, OPCIONES))
    return t


if __name__ == "__main__":
    t = tabla()
    print(len(t), "traducciones")
