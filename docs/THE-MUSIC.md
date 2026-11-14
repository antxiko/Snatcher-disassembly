# The music

The tunes are in files 3E, 3F and 40, one per disk: records with a two-byte length and the data after it. The first 20 are the same on all three; each disk adds its own (7, 11 and 10): 48 in all. Here they play by **running the game's own sound driver** (module f0D, in banks 6 and 7 of the SCC+ cartridge) frame by frame in tools/snatcher_run.py, with the data where the game puts it (0xA520) and the call it uses (0xC815); what it writes to the PSG and the SCC+ is synthesised to MP3 (tools/musicas.py). Each piece is named by its disk and its position in the file, which is the number the game asks for it by.

| Piece | Disks | Bytes | Length | Listen |
|---|---|---|---|---|
| Disk 1, 0x0002 | 1, 2, 3 | 571 | a 0:25 intro and a 0:26 loop | <audio controls preload="none" src="musica/d1_0002.mp3"></audio> |
| Disk 1, 0x023F | 1, 2, 3 | 996 | a 0:25 intro and a 0:40 loop | <audio controls preload="none" src="musica/d1_023F.mp3"></audio> |
| Disk 1, 0x0625 | 1, 2, 3 | 1043 | a 0:06 intro and a 0:51 loop | <audio controls preload="none" src="musica/d1_0625.mp3"></audio> |
| Disk 1, 0x0A3A | 1, 2, 3 | 888 | a 0:31 intro and a 0:32 loop | <audio controls preload="none" src="musica/d1_0A3A.mp3"></audio> |
| Disk 1, 0x0DB4 | 1, 2, 3 | 440 | 0:12, and ends | <audio controls preload="none" src="musica/d1_0DB4.mp3"></audio> |
| Disk 1, 0x0F6E | 1, 2, 3 | 720 | a 0:31 intro and a 0:44 loop | <audio controls preload="none" src="musica/d1_0F6E.mp3"></audio> |
| Disk 1, 0x1240 | 1, 2, 3 | 562 | a 0:15 intro and a 0:18 loop | <audio controls preload="none" src="musica/d1_1240.mp3"></audio> |
| Disk 1, 0x1474 | 1, 2, 3 | 564 | a 0:15 intro and a 0:18 loop | <audio controls preload="none" src="musica/d1_1474.mp3"></audio> |
| Disk 1, 0x16AA | 1, 2, 3 | 496 | a 0:03 intro and a 0:32 loop | <audio controls preload="none" src="musica/d1_16AA.mp3"></audio> |
| Disk 1, 0x189C | 1, 2, 3 | 1127 | a 0:17 intro and a 0:29 loop | <audio controls preload="none" src="musica/d1_189C.mp3"></audio> |
| Disk 1, 0x1D05 | 1, 2, 3 | 644 | 0:30, and ends | <audio controls preload="none" src="musica/d1_1D05.mp3"></audio> |
| Disk 1, 0x1F8B | 1, 2, 3 | 310 | a 0:03 intro and a 0:23 loop | <audio controls preload="none" src="musica/d1_1F8B.mp3"></audio> |
| Disk 1, 0x20C3 | 1, 2, 3 | 604 | a 0:14 intro and a 0:25 loop | <audio controls preload="none" src="musica/d1_20C3.mp3"></audio> |
| Disk 1, 0x2321 | 1, 2, 3 | 925 | a 0:02 intro and a 0:33 loop | <audio controls preload="none" src="musica/d1_2321.mp3"></audio> |
| Disk 1, 0x26C0 | 1, 2, 3 | 129 | a 0:01 intro and a 0:07 loop | <audio controls preload="none" src="musica/d1_26C0.mp3"></audio> |
| Disk 1, 0x2743 | 1, 2, 3 | 257 | a 0:04 intro and a 0:22 loop | <audio controls preload="none" src="musica/d1_2743.mp3"></audio> |
| Disk 1, 0x2846 | 1, 2, 3 | 157 | a 0:03 intro and a 0:14 loop | <audio controls preload="none" src="musica/d1_2846.mp3"></audio> |
| Disk 1, 0x28E5 | 1, 2, 3 | 2017 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d1_28E5.mp3"></audio> |
| Disk 1, 0x30C8 | 1, 2, 3 | 182 | a 0:09 intro and a 0:09 loop | <audio controls preload="none" src="musica/d1_30C8.mp3"></audio> |
| Disk 1, 0x3180 | 1, 2, 3 | 1370 | a 0:32 intro and a 0:42 loop | <audio controls preload="none" src="musica/d1_3180.mp3"></audio> |
| Disk 1, 0x36DC | 1 | 938 | a 0:38 intro and a 0:51 loop | <audio controls preload="none" src="musica/d1_36DC.mp3"></audio> |
| Disk 1, 0x3A88 | 1 | 1506 | a 1:07 intro and a 1:12 loop | <audio controls preload="none" src="musica/d1_3A88.mp3"></audio> |
| Disk 1, 0x406C | 1 | 2363 | a 0:58 intro and a 0:44 loop | <audio controls preload="none" src="musica/d1_406C.mp3"></audio> |
| Disk 1, 0x4B10 | 1 | 1495 | a 0:38 intro and a 0:51 loop | <audio controls preload="none" src="musica/d1_4B10.mp3"></audio> |
| Disk 1, 0x50E9 | 1 | 345 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d1_50E9.mp3"></audio> |
| Disk 1, 0x5244 | 1 | 1304 | 0:13, and ends | <audio controls preload="none" src="musica/d1_5244.mp3"></audio> |
| Disk 2, 0x36DC | 2 | 803 | a 0:25 intro and a 0:08 loop | <audio controls preload="none" src="musica/d2_36DC.mp3"></audio> |
| Disk 2, 0x3A01 | 2 | 712 | a 0:42 intro and a 0:42 loop | <audio controls preload="none" src="musica/d2_3A01.mp3"></audio> |
| Disk 2, 0x3CCB | 2 | 547 | a 0:25 intro and a 0:51 loop | <audio controls preload="none" src="musica/d2_3CCB.mp3"></audio> |
| Disk 2, 0x3EF0 | 2 | 1565 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d2_3EF0.mp3"></audio> |
| Disk 2, 0x450F | 2 | 1377 | a 0:54 intro and a 1:48 loop | <audio controls preload="none" src="musica/d2_450F.mp3"></audio> |
| Disk 2, 0x4A72 | 2 | 235 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d2_4A72.mp3"></audio> |
| Disk 2, 0x4B5F | 2 | 168 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d2_4B5F.mp3"></audio> |
| Disk 2, 0x4C09 | 2 | 234 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d2_4C09.mp3"></audio> |
| Disk 2, 0x4DD3 | 2 | 1727 | a 1:14 intro and a 0:16 loop | <audio controls preload="none" src="musica/d2_4DD3.mp3"></audio> |
| Disk 2, 0x54B4 | 2 | 439 | a 0:02 intro and a 0:25 loop | <audio controls preload="none" src="musica/d2_54B4.mp3"></audio> |
| Disk 3, 0x3777 | 3 | 643 | a 0:03 intro and a 0:44 loop | <audio controls preload="none" src="musica/d3_3777.mp3"></audio> |
| Disk 3, 0x39FC | 3 | 582 | a 0:37 intro and a 0:38 loop | <audio controls preload="none" src="musica/d3_39FC.mp3"></audio> |
| Disk 3, 0x3C44 | 3 | 701 | a 0:37 intro and a 0:38 loop | <audio controls preload="none" src="musica/d3_3C44.mp3"></audio> |
| Disk 3, 0x3F03 | 3 | 842 | a 0:01 intro and a 0:19 loop | <audio controls preload="none" src="musica/d3_3F03.mp3"></audio> |
| Disk 3, 0x424F | 3 | 561 | a 0:40 intro and a 0:40 loop | <audio controls preload="none" src="musica/d3_424F.mp3"></audio> |
| Disk 3, 0x4482 | 3 | 706 | a 0:29 intro and a 0:32 loop | <audio controls preload="none" src="musica/d3_4482.mp3"></audio> |
| Disk 3, 0x4746 | 3 | 1814 | a 0:32 intro and a 0:59 loop | <audio controls preload="none" src="musica/d3_4746.mp3"></audio> |
| Disk 3, 0x4E5E | 3 | 133 | a 0:01 intro and a 0:08 loop | <audio controls preload="none" src="musica/d3_4E5E.mp3"></audio> |
| Disk 3, 0x4EE5 | 3 | 477 | does not repeat within 4 minutes (here, 4 minutes and a fade) | <audio controls preload="none" src="musica/d3_4EE5.mp3"></audio> |

Not published, as they are effects (loops under 5 s or pieces under 10 s): Disk 1, 0x49A9, Disk 2, 0x4CF5, Disk 3, 0x36DC.

The loop is found as in the rest of the series: the frame at which the state of the driver's 8 channels (from 0x9DD9, 0x3D bytes each) repeats, leaving out the counters of the repeat orders (0xFB and 0xFC). The MP3s that loop play the whole loop and 8 more seconds with a fade. The music has not been checked against openMSX.

