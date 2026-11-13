# The game

*Snatcher* is a 1988 Konami adventure for the MSX2: a detective novel that moves forward by choosing commands
from a menu. It comes on **three 720 KB disks** that ask for each other and with an **SCC+ sound cartridge**
that has no ROM: it is 64 KB of RAM where the game loads its engine and its music driver. This page spoils
nothing; the whole journey is on [The map](THE-MAP.html).

Every picture on this site is painted by **the game's own engine**, run from the disks (tools/dibujos.py):
they are not screenshots.

## The boot

Disk 1 shows the Konami logo, a notice («この物語はフィクションであり…», *this story is fiction…*), a
dedication («…全ての『サイバー・パンカー』に捧げる», *to all the "cyberpunkers"*) and the title.

<img src="imagenes/dibujos/d1_020D.png" alt="The title" width="352">

Then it asks whether to **register a name** (0 yes, 1 no): the name typed on the keyboard becomes the hero's,
and the text puts it wherever code 0xFD00 goes. Without one, he is **Gillian Seed**.

## The opening

«１９９１年 ６月 ６日 モスクワ»: on 6 June 1991 a laboratory in Moscow blows up and a biological weapon,
*Lucifer-α*, escapes and kills half the world. It is "the great disaster". Fifty years later the
**bioroids** appear: they come in winter, kill a person and take their place with artificial skin, sweat and
blood. Because they steal the body (*snatch*), they are called **Snatchers** (the whole narration, with its
translation, is on [The texts](THE-TEXTS.html)).

<img src="imagenes/dibujos/d1_0213.png" alt="The laboratory of the opening" width="352">

## Neo Kobe

The action takes place in **Neo Kobe City**. The hero has just joined **JUNKER**, the unit that hunts
Snatchers; the game itself spells out the name: *Judgement Uninfected Naked Kind and Execute Ranger*.

<img src="imagenes/dibujos/d1_0237.png" alt="Neo Kobe at night" width="352">
<img src="imagenes/dibujos/d2_02D6.png" alt="A street in Neo Kobe" width="352">

## How it is played

Each scene shows a picture, the text of whoever is speaking and, on the right, a **numbered menu**. Options
are chosen with the digit keys. At the reception of JUNKER headquarters, for instance, the menu is
«0 中に入る 1 見る 2 調べる» (*go in, look, investigate*) and the receptionist says
«ＪＵＮＫＥＲ本部です。何の御用でしょう？» (*JUNKER headquarters, how may I help you?*). The usual commands are
見る (look), 調べる (investigate), 話す (talk) and 聞く (ask), and many open a submenu (look → the street, the
neon signs, the adverts…).

<img src="imagenes/dibujos/d2_02AE.png" alt="The JUNKER reception" width="352">

## Metal Gear

At the hero's side goes **Metal Gear mk-II** («メタル・ギアｍｋ＿２»), a navigator robot. It announces every
place on arrival («『アルタミラ』前です», *we are outside the Altamira*) and keeps the saved game: when it is
loaded again it says «御久しぶりです。必ず、帰ってくると信じてました» (*it has been a while; I knew you would
come back*). Other characters appear on its screen, with its name on the frame.

<img src="imagenes/dibujos/d1_0191.png" alt="Someone on Metal Gear's screen" width="352">

## The Tricycle

The JUNKER move around in the **Tricycle** («トライサイクル»), which drives, hovers and flies. On board, Metal
Gear asks where to go and the menu lists the destinations: JUNKER headquarters, the hero's house, Gibson's,
the Altamira, the Outer Heaven, J_Division, Ivan's house and Freddy's (scene 01E6 of disk 1; the same menu on
disk 2, scene 0206, adds the Ourin and Queen hospitals).

<img src="imagenes/dibujos/d1_0002.png" alt="The Tricycle cockpit" width="352">

## JUNKER headquarters

Headquarters has a detectives' room, the chief's office, the mechanic's workshop, the computer room
("networked with every database in the country") and the **shooting room**, with a training system,
*Junker's Eye*, of four levels.

<img src="imagenes/dibujos/d2_049B.png" alt="The Junker's Eye shooting booth" width="352">

In shoot-outs you aim at one cell of a 3 x 3 grid: with the digits 1-9, like a numeric keypad (1-3 the bottom
row, 7-9 the top one), or with **J K L** and **U I O**, which stand for 1-3 and 4-6: the top row can only be
reached with the digits (engine, 0x7D57). To fire the blaster you have to draw it first with **SHIFT**, as the
training itself explains.

## The sound

The SCC+ cartridge is pure RAM: the loader puts the sound driver (module f0D) in its banks 6 and 7 and gives it
one frame at every interrupt. The music is read from files 3E-40 (one batch per disk).
