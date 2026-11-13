; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f06 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x805a  (90 bytes)
; ======================================================================


L_8000:
	call 0ccffh		;8000
	call 0cd4ch		;8003
	ld hl,0805ah		;8006
	call 0cd80h		;8009
	ld bc,00f07h		;800c
	call 00047h		;800f   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,02840h		;8012
	ld bc,0a848h		;8015
	xor a			;8018
	ld d,001h		;8019
	call 0cdb7h		;801b
	ld hl,0810eh		;801e
	ld de,00800h		;8021
	ld bc,00d01h		;8024
	call 0cf04h		;8027
	ld hl,081deh		;802a
	ld de,07000h		;802d
	ld bc,00d02h		;8030
	call 0cf04h		;8033
	ld hl,082aeh		;8036
	ld de,0d800h		;8039
	ld bc,01a03h		;803c
	call 0cf04h		;803f
	ld de,04040h		;8042
	ld hl,080cdh		;8045
	call L_80AD		;8048
	call 0cce9h		;804b
	ld hl,0db78h		;804e
	ld (hl),03ch		;8051
	inc hl			;8053
	ld (hl),031h		;8054
	inc hl			;8056
	ld (hl),000h		;8057
	ret			;8059

; ----------------------------------------------------------------------
; DATOS sin identificar  0x805a..0x806d  (19 bytes)
DATA_805A:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,008h,077h,007h,00fh	; 805a  ....p..`..D..w..
	defb 077h,007h,0ffh	; 806a

; ======================================================================
; CODIGO 0x806d..0x80cd  (96 bytes)
; ======================================================================


L_806D:
	ld hl,0db78h		;806d
	inc hl			;8070
	dec (hl)			;8071
	jr nz,L_809C		;8072
	ld a,001h		;8074
	ld (0db7ah),a		;8076
	ld a,00bh		;8079
	ld hl,00000h		;807b
	ld bc,00200h		;807e
	ld de,0d200h		;8081
	call 0c373h		;8084
	call 0d200h		;8087
	call 0d27dh		;808a
	call 0ccffh		;808d
	call 0cd4ch		;8090
	call 0cccfh		;8093
	ld bc,00007h		;8096
	jp 00047h		;8099   ; BIOS WRTVDP - Writes data in the VDP-register
L_809C:
	ld a,031h		;809c
	sub (hl)			;809e
	ld c,a			;809f
	ld b,0a8h		;80a0
	ld hl,02840h		;80a2
	ld de,02840h		;80a5
	ld a,001h		;80a8
	jp 0cdf6h		;80aa
L_80AD:
	push de			;80ad
L_80AE:
	ld a,(hl)			;80ae
	inc hl			;80af
	ld c,a			;80b0
	inc a			;80b1
	jr z,L_80CB		;80b2
	inc a			;80b4
	jr nz,L_80C2		;80b5
	pop de			;80b7
	ld a,(hl)			;80b8
	inc hl			;80b9
	add a,d			;80ba
	ld d,a			;80bb
	ld a,008h		;80bc
	add a,e			;80be
	ld e,a			;80bf
	jr L_80AD		;80c0
L_80C2:
	ld a,c			;80c2
	call 0cfe6h		;80c3
	call 0d00ah		;80c6
	jr L_80AE		;80c9
L_80CB:
	pop de			;80cb
	ret			;80cc

; ----------------------------------------------------------------------
; DATOS sin identificar  0x80cd..0x8600  (1331 bytes)
DATA_80CD:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 80cd  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 80dd  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 80ed  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 80fd  /01234..........
	defb 0ffh,000h,03fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,003h,0ffh,00fh	; 810d  ..?.?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 811d  ................
	defb 0ffh,0ffh,0c0h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,0fch,000h,0fch	; 812d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,00fh,000h,0ffh,03fh	; 813d  ...............?
	defb 0ffh,00fh,0ffh,03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 814d  ...?.?..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,000h,0f0h	; 815d  ................
	defb 000h,0f0h,000h,0f0h,000h,0c0h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 816d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,00fh,000h,03fh,000h,0ffh,000h	; 817d  ............?...
	defb 0ffh,000h,0ffh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 818d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh	; 819d  ................
	defb 000h,0ffh,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81ad  ................
	defb 000h,003h,0ffh,003h,0ffh,003h,0ffh,00fh,0ffh,00fh,0ffh,00fh,0ffh,03fh,0ffh,03fh	; 81bd  .............?.?
	defb 0ffh,0ffh,000h,0fch,000h,0fch,000h,0f0h,000h,0f0h,000h,0f0h,000h,0c0h,000h,0c0h	; 81cd  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,003h,000h	; 81dd  ................
	defb 00fh,03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81ed  .?.?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0fch,0ffh	; 81fd  ................
	defb 0f0h,0c0h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 820d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 821d  ................
	defb 03fh,000h,00fh,000h,03fh,000h,03fh,000h,0ffh,003h,0ffh,00fh,0ffh,0ffh,0ffh,0ffh	; 822d  ?...?.?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 823d  ................
	defb 0c0h,0ffh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h,0fch,000h,0f0h,000h,000h,000h,000h	; 824d  ................
	defb 000h,000h,000h,000h,00fh,000h,0ffh,003h,0ffh,00fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh	; 825d  ...........?....
	defb 0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,000h,0fch,000h,0f0h,000h,0c0h,000h,0c0h,000h,000h	; 826d  ................
	defb 000h,000h,003h,000h,003h,000h,003h,000h,00fh,000h,00fh,000h,00fh,000h,03fh,000h	; 827d  ..............?.
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 828d  ?...............
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0fch,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0c0h,0ffh	; 829d  ................
	defb 0c0h,00fh,0f0h,00fh,0f0h,03fh,0c0h,03fh,0c0h,03fh,0c3h,0ffh,00fh,0ffh,03fh,0ffh	; 82ad  .....?.?.?....?.
	defb 0ffh,003h,0ffh,00fh,0fch,03fh,0f0h,0ffh,0c3h,0ffh,00fh,0fch,00fh,0f0h,00fh,0c0h	; 82bd  .....?..........
	defb 03fh,003h,0ffh,03fh,0ffh,0ffh,0c0h,0ffh,000h,0fch,000h,0fch,000h,0f0h,000h,0f0h	; 82cd  ?..?............
	defb 000h,0f0h,000h,0ffh,000h,0ffh,0c0h,03fh,0c0h,03fh,0c0h,03fh,0c3h,03fh,0c3h,03fh	; 82dd  .......?.?.?.?.?
	defb 0c3h,03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,03fh,0fch,03fh,0fch,03fh,0fch	; 82ed  .?.?....?.?.?.?.
	defb 03fh,000h,0ffh,000h,0ffh,003h,0fch,003h,0fch,003h,0fch,00fh,0f0h,00fh,0f0h,00fh	; 82fd  ?...............
	defb 0f0h,000h,00fh,000h,03fh,000h,0ffh,000h,0fch,003h,0fch,00fh,0f0h,00fh,0c0h,03fh	; 830d  ....?..........?
	defb 0c0h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,003h,0fch,003h,0fch	; 831d  ................
	defb 003h,03fh,0fch,03fh,0fch,0ffh,0fch,0ffh,03ch,0ffh,03ch,0fch,0fch,0fch,0fch,0fch	; 832d  .?.?....<.<.....
	defb 0fch,000h,0ffh,000h,0ffh,003h,0ffh,003h,0f3h,00fh,0f3h,00fh,0cfh,03fh,0cfh,03fh	; 833d  .............?.?
	defb 00fh,0ffh,003h,0ffh,003h,0fch,00fh,0fch,00fh,0fch,00fh,0f0h,03fh,0f0h,03fh,0f0h	; 834d  ............?.?.
	defb 03fh,0fch,000h,0fch,000h,0f0h,000h,0f0h,000h,0f0h,000h,0c0h,000h,0c0h,000h,0c0h	; 835d  ?...............
	defb 000h,000h,003h,000h,003h,000h,003h,000h,00fh,000h,00fh,000h,00fh,000h,03fh,000h	; 836d  ..............?.
	defb 03fh,0fch,0ffh,0fch,03fh,0fch,03fh,0f0h,03fh,0f0h,03fh,0f0h,00fh,0c0h,00fh,0c0h	; 837d  ?...?.?.?.?.....
	defb 00fh,0c0h,03fh,0c0h,03fh,0c0h,03fh,0f0h,03fh,0f0h,03fh,0f0h,03fh,0fch,00fh,0fch	; 838d  ..?.?.?.?.?.?...
	defb 000h,0c0h,000h,0c0h,000h,0c0h,003h,0c0h,003h,0c0h,00fh,0f0h,03fh,0ffh,0ffh,0ffh	; 839d  ............?...
	defb 0fch,0ffh,0cfh,0ffh,00fh,0ffh,00fh,0ffh,03fh,0fch,03fh,0f0h,03fh,0c0h,0ffh,000h	; 83ad  ........?.?.?...
	defb 0ffh,0f0h,03fh,0f0h,03fh,0f0h,03fh,0c0h,03fh,0c0h,03fh,0c0h,03fh,000h,03fh,000h	; 83bd  ..?.?.?.?.?.?.?.
	defb 03fh,03fh,0c0h,03fh,0c0h,03fh,0c3h,0ffh,003h,0ffh,00fh,0ffh,03fh,0fch,03fh,0fch	; 83cd  ??.?.?......?.?.
	defb 0ffh,03fh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,0c0h,000h,000h	; 83dd  .?..............
	defb 000h,0fch,00fh,0fch,00fh,0fch,00fh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,0ffh,0fch	; 83ed  ........?.?.?...
	defb 0ffh,0f0h,0fch,0f0h,0fch,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h,0ffh,000h	; 83fd  ................
	defb 0ffh,0ffh,03fh,0fch,03fh,0f0h,03fh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,003h,0fch,003h	; 840d  ..?.?.?.........
	defb 0fch,0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,003h,0fch,003h,0fch,003h,0fch,00fh,0f0h,00fh	; 841d  ................
	defb 0f0h,000h,03fh,000h,0c0h,003h,03fh,003h,030h,003h,03fh,003h,030h,000h,0c0h,000h	; 842d  ..?...?.0.?.0...
	defb 03fh,0c0h,000h,030h,000h,00ch,000h,0cch,000h,00ch,000h,0cch,000h,030h,000h,0c0h	; 843d  ?..0.........0..
	defb 000h,000h,0afh,032h,0aah,0dbh,03eh,014h,0cdh,0f8h,044h,011h,0a0h,0b6h,001h,060h	; 844d  ...2..>...D....`
	defb 000h,0cdh,04ch,06bh,021h,000h,0c0h,011h,000h,070h,001h,000h,010h,0cdh,01eh,0cch	; 845d  ..Lk!....p......
	defb 0cdh,075h,0c2h,011h,000h,0c0h,021h,000h,082h,001h,000h,00eh,0cdh,03ch,0cch,0cdh	; 846d  .u....!......<..
	defb 089h,0c2h,021h,0a0h,0b6h,0cdh,0aah,071h,0cdh,075h,0c2h,0cdh,0b0h,0c2h,021h,000h	; 847d  ..!....q.u....!.
	defb 0beh,011h,000h,080h,001h,0f0h,001h,0edh,0b0h,021h,000h,0c0h,011h,000h,082h,001h	; 848d  .........!......
	defb 000h,00eh,0cdh,01eh,0cch,0cdh,089h,0c2h,011h,000h,0c0h,021h,000h,070h,001h,000h	; 849d  ...........!.p..
	defb 010h,0cdh,03ch,0cch,021h,000h,0c8h,011h,000h,070h,001h,000h,010h,0cdh,01eh,0cch	; 84ad  ..<.!....p......
	defb 03ah,0aah,0dbh,0a7h,0c4h,0ebh,0cbh,021h,000h,000h,022h,036h,0b5h,0cdh,0e1h,071h	; 84bd  :......!.."6...q
	defb 03ah,0a9h,0dbh,0e5h,021h,0a9h,0dbh,036h,000h,021h,0b2h,0dbh,0cbh,046h,0e1h,0c2h	; 84cd  :...!..6.!...F..
	defb 05dh,0c8h,0e5h,021h,0b9h,0dbh,0cbh,046h,0e1h,0c8h,0c3h,05dh,0c8h,0cdh,0f8h,044h	; 84dd  ]..!...F...]...D
	defb 0cbh,045h,0c8h,0c6h,003h,0c9h,0cbh,07fh,0c8h,0cbh,0bfh,0e5h,0f5h,021h,001h,0b7h	; 84ed  .E...........!..
	defb 03ah,000h,0b7h,0beh,0c4h,008h,045h,0f1h,086h,0e1h,0c9h,0e5h,0cdh,001h,0c3h,0e1h	; 84fd  :.....E.........
	defb 077h,0c9h,0cdh,082h,045h,0cdh,0b0h,071h,0cdh,049h,057h,0cdh,043h,045h,0cdh,035h	; 850d  w...E..q.IW.CE.5
	defb 045h,021h,091h,010h,022h,0a1h,0dbh,0c3h,04ch,0cdh,03ah,0b7h,0dbh,0b7h,0c8h,03ah	; 851d  E!.."...L.:....:
	defb 081h,0b8h,0cbh,05fh,0c8h,0c3h,002h,094h,021h,000h,098h,011h,001h,098h,001h,0ffh	; 852d  ..._....!.......
	defb 007h,036h,000h,0edh,0b0h,0c9h,021h,000h,0b8h,001h,0ffh,001h,0c3h,0e4h,040h,0cdh	; 853d  .6....!.......@.
	defb 0c0h,066h,0cdh,00dh,044h,0cdh,092h,069h,0cdh,079h,045h,03ah,0b2h,0dbh,03dh,0f5h	; 854d  .f..D..i.yE:..=.
	defb 0c4h,04dh,05ah,0cdh,01ch,07eh,0cdh,0d7h,045h,0cdh,0b6h,072h,0f1h,028h,007h,03ah	; 855d  .MZ..~..E..r.(.:
	defb 0d4h,0b5h,0a7h,0cch,068h,057h,0cdh,027h,045h,0c3h,036h,06ch,021h,0beh,0dbh,0cbh	; 856d  ....hW.'E.6l!...
	defb 07eh,0c8h,0c3h,00ah,094h,021h,000h,0a7h,022h,002h,0b7h,0cdh,044h,048h,0cdh,0d3h	; 857d  ~....!.."...DH..
	defb 048h,0cdh,083h,047h,011h,000h,0ffh,0edh,053h,000h,0a2h,0edh,05bh,040h,0b5h,07ah	; 858d  H..G....S...[@.z
	defb 0b3h,0c0h,0cdh,0a6h,045h,022h,040h,0b5h,0c9h,0e5h,0cdh,001h,0c3h,032h,001h,0b7h	; 859d  ....E"@......2..
	defb 032h,000h,0b7h,0cdh,0e2h,0c5h,0cdh,043h,0c1h,0e1h,000h,000h,000h,000h,000h,000h	; 85ad  2......C........
	defb 0afh,0f5h,021h,000h,000h,011h,000h,0d3h,001h,040h,000h,03ah,001h,0b7h,0c6h,017h	; 85bd  ..!......@.:....
	defb 0cdh,06ah,0c3h,021h,000h,0d3h,0f1h,0c3h,04dh,041h,0cdh,097h,054h,03ah,081h,0dbh	; 85cd  .j.!....MA..T:..
	defb 0b7h,0c4h,06fh,046h,0cdh,085h,046h,0cdh,08fh,047h,0cdh,018h,046h,0cdh,045h,046h	; 85dd  ..oF..F..G..F.EF
	defb 0cdh,085h,046h,0cdh,0cdh,071h,0c0h,02ah,000h,0a7h,07ch,0b5h,0c0h,03ah,032h,0b5h	; 85ed  ..F..q.*..|..:2.
	defb 0b7h,0c0h,0cdh	; 85fd
