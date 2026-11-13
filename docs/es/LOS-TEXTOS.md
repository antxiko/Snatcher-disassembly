# Los textos

Todo el texto del juego está sacado de los discos, página a página, en `textos/` (f0E-f10 son las páginas de
texto de cada disco; f11-f13, las del guion, que el motor lee cuando la posición es impar). Lo saca
`tools/texto.py` leyendo las palabras como el intérprete de texto del motor (f05 0x76B4): letras Shift-JIS,
códigos 0xFFxx (salto de línea, color, velocidad, centrar…) y 0xFDxx, el nombre de quien habla, de la tabla
del motor (0x700C). Aquí van los de la apertura, traducidos.

## La apertura (disco 1, fichero 11)

| Posición | Original | Traducción |
|---|---|---|
| 0029F | １９９１年 ６月 ６日 モスクワ / 『チェルノ－トン研究所』、謎の大爆発。 / 当時、秘かに開発中であった細菌（バイオ）兵器 / 『ルシファ－（魔王）α』が大気中に洩れる / バイオ・ハザ－ド（生物災害）が発生。 | 6 de junio de 1991, Moscú. Una explosión misteriosa en el «Instituto Chernoton». El arma bacteriológica (bio) que se desarrollaba allí en secreto, «Lucifer (el Diablo) α», se escapa a la atmósfera y provoca una catástrofe biológica. |
| 00395 | 上昇気流に乗った『ルシファ－α』は / 東欧諸国、ユ－ラシア大陸の約８０％を壊滅。 / ・・・・この時、世界の半分が死滅した。 / この史上最大のバイオ・ハザ－ドは後に『大惨事』と言われる。 | Llevado por las corrientes de aire, «Lucifer-α» arrasa los países del Este, alrededor del 80 % del continente euroasiático... En ese momento muere la mitad del mundo. La mayor catástrofe biológica de la historia se llamará después «el Gran Desastre». |
| 00471 | しかし、この時、半世紀後に / 恐るべき真の『バイオ・ハザ－ド』が来るであろうことを / 誰が想像したであろうか・・・ | Pero, entonces, ¿quién iba a imaginar que medio siglo después llegaría la verdadera y terrible «catástrofe biológica»...? |
| 00537 | ・・・・５０年後 | ...50 años después |
| 00599 | 人類は異常な危機に直面していた。 / 謎の生命体、バイオロイドの出現である。 / 国籍、目的、正体不明。某国の新兵器か？ / 外界からの侵略者（エイリアン）か？ | La humanidad se enfrentaba a una crisis sin precedentes: la aparición de unas formas de vida misteriosas, los bioroides. Nacionalidad, objetivo, identidad: desconocidos. ¿Un arma nueva de algún país? ¿Invasores de fuera (alienígenas)? |
| 00663 | 彼等は冬になると現れ、人を殺害、 / 秘かに本人とすり替り、社会に浸透していく。 / 人工の皮膚を纏い、汗をかき、血を流すこともできる。 / 極めて、有機的、かつ無機体そのもの。 / オリジナルとの見分けはほとんどつかない。 | Aparecen cuando llega el invierno, matan a una persona, ocupan su lugar en secreto y se infiltran en la sociedad. Visten piel artificial, sudan y hasta sangran. Extremadamente orgánicos y, a la vez, inorgánicos del todo. Casi no se les distingue del original. |
| 0075F | 彼等は人の身体を奪い（スナッチ）、すり替わることから、 / 『スナッチャ－』と呼ばれた・・・ | Como roban (*snatch*) el cuerpo de las personas y ocupan su lugar, se les llamó «Snatchers»... |

(La barra / separa las líneas, que el motor centra con los códigos 0xFF39 y 0xFF3A.)

## El nombre del protagonista

| Posición | Original | Traducción |
|---|---|---|
| 007E5 | 名前をキ－ボ－ドで登録して下さい | Escribe tu nombre con el teclado |
| 008CB | 「・・・・ＴＨＸ＿１１０５、『ギリアン・シ－ド』・・・・ / ネオ・コウベ・シティのニュ－ロン・コンピュ－タ、『アルファビル』に登録しました」 | «...THX_1105, "Gillian Seed"... registrado en "Alphaville", el ordenador neuronal de Neo Kobe City» |
| 00839 | メタル・ギアｍｋ＿２です。・・・御久しぶりです。必ず、帰ってくると信じてました。 / それでは捜査を再開しましょう？何番をロ－ドしますか？ | Soy Metal Gear mk-II... Cuánto tiempo. Sabía que volverías. ¿Seguimos con la investigación? ¿Qué número cargo? |

En la 008CB el nombre va con el código 0xFD00: si se ha registrado otro, sale ese.

## JUNKER (disco 2, fichero 0F, 04F20)

Una página del disco 2, «『ＪＵＮＫＥＲの正式名称』» (*el nombre completo de JUNKER*), lo explica:
«Ｊｕｄｇｅｍｅｎｔ（判定する） Ｕｎｉｎｆｅｃｔｅｄ（感染されていない） Ｎａｋｅｄ（純粋な） Ｋｉｎｄ（人類）
ａｎｄ … Ｅｘｅｃｕｔｅ（処理する） Ｒａｎｇｅｒ（特捜隊）», es decir, la unidad que *juzga* si alguien es
*humano puro, no contagiado* y, si hace falta, lo *ejecuta*. Las páginas de al lado cuentan la historia
del mundo del juego: la «Tercera Guerra Mundial» de 2005-2006, «la guerra de medio año».

## Las frases del mapa

En [El mapa](EL-MAPA.html), cada escena lleva la primera frase de su primera página, con su traducción; son
114 frases y 68 opciones de menú, traducidas a mano en `tools/traducciones.py`.
