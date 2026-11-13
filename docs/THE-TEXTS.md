# The texts

All the game's text is taken from the disks, page by page, in `textos/` (f0E-f10 are each disk's text pages;
f11-f13, the script pages, which the engine reads when the position is odd). `tools/texto.py` extracts them
by reading the words the way the engine's text interpreter does (f05 0x76B4): Shift-JIS letters, 0xFFxx codes
(line break, colour, speed, centring…) and 0xFDxx, the name of whoever speaks, from the engine's table (0x700C).
Here are the ones of the opening, translated.

## The opening (disk 1, file 11)

| Position | Original | Translation |
|---|---|---|
| 0029F | １９９１年 ６月 ６日 モスクワ / 『チェルノ－トン研究所』、謎の大爆発。 / 当時、秘かに開発中であった細菌（バイオ）兵器 / 『ルシファ－（魔王）α』が大気中に洩れる / バイオ・ハザ－ド（生物災害）が発生。 | 6 June 1991, Moscow. A mysterious explosion at the "Chernoton Institute". The germ (bio) weapon being developed there in secret, "Lucifer (the Devil) α", leaks into the atmosphere and causes a biological disaster. |
| 00395 | 上昇気流に乗った『ルシファ－α』は / 東欧諸国、ユ－ラシア大陸の約８０％を壊滅。 / ・・・・この時、世界の半分が死滅した。 / この史上最大のバイオ・ハザ－ドは後に『大惨事』と言われる。 | Carried by rising air currents, "Lucifer-α" wipes out the countries of Eastern Europe, about 80% of the Eurasian continent... At that moment half the world dies. The greatest biological disaster in history will later be called "the Catastrophe". |
| 00471 | しかし、この時、半世紀後に / 恐るべき真の『バイオ・ハザ－ド』が来るであろうことを / 誰が想像したであろうか・・・ | But who, back then, could have imagined that half a century later the true, terrifying "biohazard" would come...? |
| 00537 | ・・・・５０年後 | ...50 years later |
| 00599 | 人類は異常な危機に直面していた。 / 謎の生命体、バイオロイドの出現である。 / 国籍、目的、正体不明。某国の新兵器か？ / 外界からの侵略者（エイリアン）か？ | Mankind faced an extraordinary crisis: the appearance of mysterious life forms, the bioroids. Nationality, purpose, identity: unknown. A new weapon of some country? Invaders from outside (aliens)? |
| 00663 | 彼等は冬になると現れ、人を殺害、 / 秘かに本人とすり替り、社会に浸透していく。 / 人工の皮膚を纏い、汗をかき、血を流すこともできる。 / 極めて、有機的、かつ無機体そのもの。 / オリジナルとの見分けはほとんどつかない。 | They appear when winter comes, kill a person, secretly take their place and seep into society. They wear artificial skin, sweat and can even bleed. Utterly organic, and yet completely inorganic. They can hardly be told from the original. |
| 0075F | 彼等は人の身体を奪い（スナッチ）、すり替わることから、 / 『スナッチャ－』と呼ばれた・・・ | Because they steal (*snatch*) people's bodies and take their place, they were called "Snatchers"... |

(The slash / separates the lines, which the engine centres with codes 0xFF39 and 0xFF3A.)

## The hero's name

| Position | Original | Translation |
|---|---|---|
| 007E5 | 名前をキ－ボ－ドで登録して下さい | Type your name on the keyboard |
| 008CB | 「・・・・ＴＨＸ＿１１０５、『ギリアン・シ－ド』・・・・ / ネオ・コウベ・シティのニュ－ロン・コンピュ－タ、『アルファビル』に登録しました」 | "...THX_1105, 'Gillian Seed'... registered in 'Alphaville', the neuron computer of Neo Kobe City" |
| 00839 | メタル・ギアｍｋ＿２です。・・・御久しぶりです。必ず、帰ってくると信じてました。 / それでは捜査を再開しましょう？何番をロ－ドしますか？ | This is Metal Gear mk-II... It has been a while. I knew you would come back. Shall we resume the investigation? Which number shall I load? |

At 008CB the name goes with code 0xFD00: if another one was registered, that one appears.

## JUNKER (disk 2, file 0F, 04F20)

A page of disk 2, «『ＪＵＮＫＥＲの正式名称』» (*JUNKER's full name*), explains it:
«Ｊｕｄｇｅｍｅｎｔ（判定する） Ｕｎｉｎｆｅｃｔｅｄ（感染されていない） Ｎａｋｅｄ（純粋な） Ｋｉｎｄ（人類）
ａｎｄ … Ｅｘｅｃｕｔｅ（処理する） Ｒａｎｇｅｒ（特捜隊）», that is, the unit that *judges* whether someone is
*pure, uninfected human* and, if need be, *executes* them. The pages next to it tell the history of the game's
world: the "Third World War" of 2005-2006, "the half-year war".

## The lines of the map

On [The map](THE-MAP.html), every scene carries the first line of its first page, with its translation; there
are 114 lines and 68 menu options, translated by hand in `tools/traducciones.py`.
