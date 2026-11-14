# The music

The tunes are in files 3E, 3F and 40, one per disk: records with a two-byte length and the data after it. The first 20 are the same on all three; each disk adds its own (7, 11 and 10): 48 in all. Here they play by **running the game's own sound driver** (module f0D, in banks 6 and 7 of the SCC+ cartridge) frame by frame in tools/snatcher_run.py, with the data where the game puts it (0xA520) and the call it uses (0xC815); what it writes to the PSG and the SCC+ is synthesised to MP3 (tools/musicas.py). Each piece is named by its disk and its position in the file, which is the number the game asks for it by.

## Disk 1, 0x0002

Disks: 1, 2, 3 &middot; Bytes: 571 &middot; a 0:25 intro and a 0:26 loop

<audio controls preload="none" src="musica/d1_0002.mp3?v=103acc0a"></audio>

## Disk 1, 0x023F

Disks: 1, 2, 3 &middot; Bytes: 996 &middot; a 0:25 intro and a 0:40 loop

<audio controls preload="none" src="musica/d1_023F.mp3?v=ab2a639b"></audio>

## Disk 1, 0x0625

Disks: 1, 2, 3 &middot; Bytes: 1043 &middot; a 0:06 intro and a 0:51 loop

<audio controls preload="none" src="musica/d1_0625.mp3?v=779cb1b3"></audio>

## Disk 1, 0x0A3A

Disks: 1, 2, 3 &middot; Bytes: 888 &middot; a 0:31 intro and a 0:32 loop

<audio controls preload="none" src="musica/d1_0A3A.mp3?v=3128de77"></audio>

## Disk 1, 0x0DB4

Disks: 1, 2, 3 &middot; Bytes: 440 &middot; 0:12, and ends

<audio controls preload="none" src="musica/d1_0DB4.mp3?v=67928dd2"></audio>

## Disk 1, 0x0F6E

Disks: 1, 2, 3 &middot; Bytes: 720 &middot; a 0:31 intro and a 0:44 loop

<audio controls preload="none" src="musica/d1_0F6E.mp3?v=fd7f7826"></audio>

## Disk 1, 0x1240

Disks: 1, 2, 3 &middot; Bytes: 562 &middot; a 0:15 intro and a 0:18 loop

<audio controls preload="none" src="musica/d1_1240.mp3?v=52d08eff"></audio>

## Disk 1, 0x1474

Disks: 1, 2, 3 &middot; Bytes: 564 &middot; a 0:15 intro and a 0:18 loop

<audio controls preload="none" src="musica/d1_1474.mp3?v=2e4a3188"></audio>

## Disk 1, 0x16AA

Disks: 1, 2, 3 &middot; Bytes: 496 &middot; a 0:03 intro and a 0:32 loop

<audio controls preload="none" src="musica/d1_16AA.mp3?v=e8c7e960"></audio>

## Disk 1, 0x189C

Disks: 1, 2, 3 &middot; Bytes: 1127 &middot; a 0:17 intro and a 0:29 loop

<audio controls preload="none" src="musica/d1_189C.mp3?v=cc61cd0c"></audio>

## Disk 1, 0x1D05

Disks: 1, 2, 3 &middot; Bytes: 644 &middot; 0:30, and ends

<audio controls preload="none" src="musica/d1_1D05.mp3?v=ea1aa63e"></audio>

## Disk 1, 0x1F8B

Disks: 1, 2, 3 &middot; Bytes: 310 &middot; a 0:03 intro and a 0:23 loop

<audio controls preload="none" src="musica/d1_1F8B.mp3?v=c6c195b4"></audio>

## Disk 1, 0x20C3

Disks: 1, 2, 3 &middot; Bytes: 604 &middot; a 0:14 intro and a 0:25 loop

<audio controls preload="none" src="musica/d1_20C3.mp3?v=41d1d3ec"></audio>

## Disk 1, 0x2321

Disks: 1, 2, 3 &middot; Bytes: 925 &middot; a 0:02 intro and a 0:33 loop

<audio controls preload="none" src="musica/d1_2321.mp3?v=2d63b25e"></audio>

## Disk 1, 0x26C0

Disks: 1, 2, 3 &middot; Bytes: 129 &middot; a 0:01 intro and a 0:07 loop

<audio controls preload="none" src="musica/d1_26C0.mp3?v=eb18211c"></audio>

## Disk 1, 0x2743

Disks: 1, 2, 3 &middot; Bytes: 257 &middot; a 0:04 intro and a 0:22 loop

<audio controls preload="none" src="musica/d1_2743.mp3?v=ac73ac9c"></audio>

## Disk 1, 0x2846

Disks: 1, 2, 3 &middot; Bytes: 157 &middot; a 0:03 intro and a 0:14 loop

<audio controls preload="none" src="musica/d1_2846.mp3?v=540d5b3e"></audio>

## Disk 1, 0x28E5

Disks: 1, 2, 3 &middot; Bytes: 2017 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d1_28E5.mp3?v=0bf43569"></audio>

## Disk 1, 0x30C8

Disks: 1, 2, 3 &middot; Bytes: 182 &middot; a 0:09 intro and a 0:09 loop

<audio controls preload="none" src="musica/d1_30C8.mp3?v=cc8128fc"></audio>

## Disk 1, 0x3180

Disks: 1, 2, 3 &middot; Bytes: 1370 &middot; a 0:32 intro and a 0:42 loop

<audio controls preload="none" src="musica/d1_3180.mp3?v=c1d616d9"></audio>

## Disk 1, 0x36DC

Disks: 1 &middot; Bytes: 938 &middot; a 0:38 intro and a 0:51 loop

<audio controls preload="none" src="musica/d1_36DC.mp3?v=781748d6"></audio>

## Disk 1, 0x3A88

Disks: 1 &middot; Bytes: 1506 &middot; a 1:07 intro and a 1:12 loop

<audio controls preload="none" src="musica/d1_3A88.mp3?v=c8ad7136"></audio>

## Disk 1, 0x406C

Disks: 1 &middot; Bytes: 2363 &middot; a 0:58 intro and a 0:44 loop

<audio controls preload="none" src="musica/d1_406C.mp3?v=2665eb48"></audio>

## Disk 1, 0x4B10

Disks: 1 &middot; Bytes: 1495 &middot; a 0:38 intro and a 0:51 loop

<audio controls preload="none" src="musica/d1_4B10.mp3?v=14d55631"></audio>

## Disk 1, 0x50E9

Disks: 1 &middot; Bytes: 345 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d1_50E9.mp3?v=f10b7f2e"></audio>

## Disk 1, 0x5244

Disks: 1 &middot; Bytes: 1304 &middot; 0:13, and ends

<audio controls preload="none" src="musica/d1_5244.mp3?v=e42aec85"></audio>

## Disk 2, 0x36DC

Disks: 2 &middot; Bytes: 803 &middot; a 0:25 intro and a 0:08 loop

<audio controls preload="none" src="musica/d2_36DC.mp3?v=b89ac54a"></audio>

## Disk 2, 0x3A01

Disks: 2 &middot; Bytes: 712 &middot; a 0:42 intro and a 0:42 loop

<audio controls preload="none" src="musica/d2_3A01.mp3?v=9ce924fc"></audio>

## Disk 2, 0x3CCB

Disks: 2 &middot; Bytes: 547 &middot; a 0:25 intro and a 0:51 loop

<audio controls preload="none" src="musica/d2_3CCB.mp3?v=f6f218e8"></audio>

## Disk 2, 0x3EF0

Disks: 2 &middot; Bytes: 1565 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d2_3EF0.mp3?v=59585172"></audio>

## Disk 2, 0x450F

Disks: 2 &middot; Bytes: 1377 &middot; a 0:54 intro and a 1:48 loop

<audio controls preload="none" src="musica/d2_450F.mp3?v=ec4d9251"></audio>

## Disk 2, 0x4A72

Disks: 2 &middot; Bytes: 235 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d2_4A72.mp3?v=e4ee3410"></audio>

## Disk 2, 0x4B5F

Disks: 2 &middot; Bytes: 168 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d2_4B5F.mp3?v=03f78921"></audio>

## Disk 2, 0x4C09

Disks: 2 &middot; Bytes: 234 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d2_4C09.mp3?v=64cd23bc"></audio>

## Disk 2, 0x4DD3

Disks: 2 &middot; Bytes: 1727 &middot; a 1:14 intro and a 0:16 loop

<audio controls preload="none" src="musica/d2_4DD3.mp3?v=7a837825"></audio>

## Disk 2, 0x54B4

Disks: 2 &middot; Bytes: 439 &middot; a 0:02 intro and a 0:25 loop

<audio controls preload="none" src="musica/d2_54B4.mp3?v=2e04c0af"></audio>

## Disk 3, 0x3777

Disks: 3 &middot; Bytes: 643 &middot; a 0:03 intro and a 0:44 loop

<audio controls preload="none" src="musica/d3_3777.mp3?v=30b892bc"></audio>

## Disk 3, 0x39FC

Disks: 3 &middot; Bytes: 582 &middot; a 0:37 intro and a 0:38 loop

<audio controls preload="none" src="musica/d3_39FC.mp3?v=aa4b2479"></audio>

## Disk 3, 0x3C44

Disks: 3 &middot; Bytes: 701 &middot; a 0:37 intro and a 0:38 loop

<audio controls preload="none" src="musica/d3_3C44.mp3?v=15d7a2dd"></audio>

## Disk 3, 0x3F03

Disks: 3 &middot; Bytes: 842 &middot; a 0:01 intro and a 0:19 loop

<audio controls preload="none" src="musica/d3_3F03.mp3?v=2f94b188"></audio>

## Disk 3, 0x424F

Disks: 3 &middot; Bytes: 561 &middot; a 0:40 intro and a 0:40 loop

<audio controls preload="none" src="musica/d3_424F.mp3?v=087ffdd8"></audio>

## Disk 3, 0x4482

Disks: 3 &middot; Bytes: 706 &middot; a 0:29 intro and a 0:32 loop

<audio controls preload="none" src="musica/d3_4482.mp3?v=32b60678"></audio>

## Disk 3, 0x4746

Disks: 3 &middot; Bytes: 1814 &middot; a 0:32 intro and a 0:59 loop

<audio controls preload="none" src="musica/d3_4746.mp3?v=fc32a6b4"></audio>

## Disk 3, 0x4E5E

Disks: 3 &middot; Bytes: 133 &middot; a 0:01 intro and a 0:08 loop

<audio controls preload="none" src="musica/d3_4E5E.mp3?v=99ddc969"></audio>

## Disk 3, 0x4EE5

Disks: 3 &middot; Bytes: 477 &middot; does not repeat within 4 minutes (here, 4 minutes and a fade)

<audio controls preload="none" src="musica/d3_4EE5.mp3?v=ad098a39"></audio>


Not published, as they are effects (loops under 5 s or pieces under 10 s): Disk 1, 0x49A9, Disk 2, 0x4CF5, Disk 3, 0x36DC.

The loop is found as in the rest of the series: the frame at which the state of the driver's 8 channels (from 0x9DD9, 0x3D bytes each) repeats, leaving out the counters of the repeat orders (0xFB and 0xFC). The MP3s that loop play the whole loop and 8 more seconds with a fade. The music has not been checked against openMSX.

