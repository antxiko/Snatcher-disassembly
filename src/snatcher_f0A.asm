; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f0A (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8140h:	equ 0x08140
l8143h:	equ 0x08143
l824fh:	equ 0x0824f

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8000..0x8056  (86 bytes)
DATA_8000:
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8000  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8010  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8020  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8030  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8040  XXXXXXXXXXXXXXXX
	defb 000h,000h,000h,000h,000h,000h	; 8050

; ======================================================================
; CODIGO 0x8056..0x8258  (514 bytes)
; ======================================================================


L_8056:
	ld a,001h		;8056
	ld (0dbc8h),a		;8058
	ld hl,04200h		;805b
	call 0c815h		;805e
	call 0cd0ah		;8061
	ld hl,00000h		;8064
	ld bc,00000h		;8067
	ld a,000h		;806a
	ld d,000h		;806c
	call 0cdb7h		;806e
	di			;8071
	xor a			;8072
	ld (0dba3h),a		;8073
	ld (0c657h),a		;8076
	inc a			;8079
	ld (0db12h),a		;807a
	inc a			;807d
	ld (0db73h),a		;807e
	ld a,0ffh		;8081
	ld (0db72h),a		;8083
	ei			;8086
L_8087:
	jr L_8087		;8087
L_8089:
	ld a,(0db72h)		;8089
	and 007h		;808c
	jr nz,L_8094		;808e
	call L_80AC		;8090
	xor a			;8093
L_8094:
	jp L_8133		;8094
L_8097:
	exx			;8097
	ld a,(de)			;8098
	exx			;8099
	or a			;809a
	jr nz,L_80C8		;809b
	di			;809d
	ld a,0c3h		;809e
	ld (0fd9ah),a		;80a0
	ld a,001h		;80a3
	ld (0db0fh),a		;80a5
	ei			;80a8
L_80A9:
	jp L_80A9		;80a9
L_80AC:
	ld a,(08055h)		;80ac
	or a			;80af
	jp nz,L_80FE		;80b0
	inc a			;80b3
	ld (08055h),a		;80b4
	ld (08051h),sp		;80b7
	ld sp,0d400h		;80bb
	exx			;80be
	ld de,08530h		;80bf
	exx			;80c2
	ld hl,08000h		;80c3
	ld c,050h		;80c6
L_80C8:
	exx			;80c8
	ld a,(de)			;80c9
	inc de			;80ca
	exx			;80cb
	or a			;80cc
	jr z,L_8097		;80cd
	jp m,L_80E1		;80cf
	ld b,a			;80d2
	exx			;80d3
	ld a,(de)			;80d4
	inc de			;80d5
	exx			;80d6
L_80D7:
	ld (hl),a			;80d7
	inc hl			;80d8
	dec c			;80d9
	call z,L_80F2		;80da
	djnz L_80D7		;80dd
	jr L_80C8		;80df
L_80E1:
	res 7,a		;80e1
	ld b,a			;80e3
L_80E4:
	exx			;80e4
	ld a,(de)			;80e5
	inc de			;80e6
	exx			;80e7
	ld (hl),a			;80e8
	inc hl			;80e9
	dec c			;80ea
	call z,L_80F2		;80eb
	djnz L_80E4		;80ee
	jr L_80C8		;80f0
L_80F2:
	call L_810F		;80f2
	ld (08053h),sp		;80f5
	ld sp,(08051h)		;80f9
	ret			;80fd
L_80FE:
	ld (08051h),sp		;80fe
	ld sp,(08053h)		;8102
	call L_8121		;8106
	ld hl,08000h		;8109
	ld c,050h		;810c
	ret			;810e
L_810F:
	ex (sp),hl			;810f
	push de			;8110
	push bc			;8111
	push af			;8112
	exx			;8113
	ex af,af'			;8114
	push hl			;8115
	push de			;8116
	push bc			;8117
	push af			;8118
	push ix		;8119
	push iy		;811b
	exx			;811d
	push hl			;811e
	exx			;811f
	ret			;8120
L_8121:
	exx			;8121
	pop hl			;8122
	exx			;8123
	pop iy		;8124
	pop ix		;8126
	pop af			;8128
	pop bc			;8129
	pop de			;812a
	pop hl			;812b
	exx			;812c
	ex af,af'			;812d
	pop af			;812e
	pop bc			;812f
	pop de			;8130
	ex (sp),hl			;8131
	ret			;8132
L_8133:
	push af			;8133
	ld a,(0db72h)		;8134
	sub 020h		;8137
	ld h,a			;8139
	ld l,000h		;813a
	srl h		;813c
	rr l		;813e
L_8140:
	call L_8234		;8140
L_8143:
	ld a,(00007h)		;8143
	ld c,a			;8146
	exx			;8147
	pop af			;8148
	ld c,a			;8149
	ld b,040h		;814a
	ld hl,08000h		;814c
	ld de,00008h		;814f
	add hl,de			;8152
L_8153:
	ld a,(hl)			;8153
	inc hl			;8154
	push hl			;8155
	push bc			;8156
	push de			;8157
	call L_8188		;8158
	pop de			;815b
	ld d,a			;815c
	call L_8165		;815d
	pop bc			;8160
	pop hl			;8161
	djnz L_8153		;8162
	ret			;8164
L_8165:
	call L_816E		;8165
	call L_816E		;8168
	call L_816E		;816b
L_816E:
	call L_8176		;816e
	exx			;8171
	out (c),a		;8172
	exx			;8174
	ret			;8175
L_8176:
	xor a			;8176
	rl d		;8177
	rla			;8179
	rla			;817a
	rla			;817b
	rla			;817c
	rl d		;817d
	rla			;817f
	ld c,a			;8180
	rl c		;8181
	or c			;8183
	rl c		;8184
	or c			;8186
	ret			;8187
L_8188:
	sub 020h		;8188
	ld h,000h		;818a
	ld l,a			;818c
	add hl,hl			;818d
	add hl,hl			;818e
	add hl,hl			;818f
	ld b,000h		;8190
	add hl,bc			;8192
	ld bc,08258h		;8193
	add hl,bc			;8196
	ld a,d			;8197
	ld a,(hl)			;8198
	ret			;8199
L_819A:
	ld a,001h		;819a
	ld (0db0fh),a		;819c
	ld hl,0dba3h		;819f
	inc (hl)			;81a2
	ld a,(hl)			;81a3
	sub 006h		;81a4
	jr nz,L_81C7		;81a6
	ld (hl),a			;81a8
	ld hl,0db72h		;81a9
	inc (hl)			;81ac
	call L_820B		;81ad
	ld a,(00007h)		;81b0
	inc a			;81b3
	ld c,a			;81b4
	ld a,017h		;81b5
	out (c),a		;81b7
	ld a,091h		;81b9
	out (c),a		;81bb
	inc c			;81bd
	inc c			;81be
	ld a,(0db72h)		;81bf
	out (c),a		;81c2
	call L_8089		;81c4
L_81C7:
	di			;81c7
	xor a			;81c8
	ld (0db0fh),a		;81c9
	nop			;81cc
	ret			;81cd
L_81CE:
	cp 022h		;81ce
	ld de,l8140h		;81d0
	ret z			;81d3
	cp 020h		;81d4
	ld de,l8140h		;81d6
	ret z			;81d9
	cp 02ch		;81da
	ld de,l8143h		;81dc
	ret z			;81df
	push hl			;81e0
	sub 030h		;81e1
	jp c,L_8208		;81e3
	cp 00ah		;81e6
	jr nc,L_81F0		;81e8
	ld e,a			;81ea
	ld hl,l824fh		;81eb
	jr L_8202		;81ee
L_81F0:
	sub 011h		;81f0
	cp 020h		;81f2
	jr c,L_81F8		;81f4
	sub 020h		;81f6
L_81F8:
	cp 01ah		;81f8
	ccf			;81fa
	jp c,L_8208		;81fb
	ld e,a			;81fe
	ld hl,08260h		;81ff
L_8202:
	ld d,000h		;8202
	add hl,de			;8204
	ex de,hl			;8205
	pop hl			;8206
	ret			;8207
L_8208:
	inc sp			;8208
	inc sp			;8209
	ret			;820a
L_820B:
	ld a,002h		;820b
	call L_8215		;820d
	rra			;8210
	jp c,L_820B		;8211
	ret			;8214
L_8215:
	push bc			;8215
	push hl			;8216
	ld hl,(00006h)		;8217
	inc h			;821a
	inc l			;821b
	ld c,h			;821c
	di			;821d
	out (c),a		;821e
	ld a,08fh		;8220
	out (c),a		;8222
	ld c,l			;8224
	in a,(c)		;8225
	push af			;8227
	xor a			;8228
	ld c,h			;8229
	out (c),a		;822a
	ld a,08fh		;822c
	out (c),a		;822e
	pop af			;8230
	pop hl			;8231
	pop bc			;8232
	ret			;8233
L_8234:
	push bc			;8234
	ld a,(00007h)		;8235
	inc a			;8238
	ld c,a			;8239
	ld a,h			;823a
	rlca			;823b
	rlca			;823c
	rlca			;823d
	and 007h		;823e
	di			;8240
	out (c),a		;8241
	ld a,08eh		;8243
	out (c),a		;8245
	ld a,l			;8247
	sla a		;8248
	out (c),a		;824a
	ld a,h			;824c
	rl a		;824d
L_824F:
	and 03fh		;824f
	or 040h		;8251
	out (c),a		;8253
	pop bc			;8255
	ei			;8256
	ret			;8257

; ----------------------------------------------------------------------
; DATOS sin identificar  0x8258..0xb800  (13736 bytes)
DATA_8258:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,008h,008h,000h,000h,008h,000h	; 8258  ................
	defb 024h,024h,024h,000h,000h,000h,000h,000h,0ffh,024h,07eh,024h,07eh,024h,024h,000h	; 8268  $$$......$~$~$$.
	defb 008h,01eh,028h,01ch,00ah,03ch,008h,000h,000h,062h,064h,008h,010h,026h,046h,000h	; 8278  ..(..<...bd..&F.
	defb 030h,048h,048h,030h,04ah,044h,03ah,000h,004h,008h,010h,000h,000h,000h,000h,000h	; 8288  0HH0JD:.........
	defb 004h,008h,010h,010h,010h,008h,004h,000h,020h,010h,008h,008h,008h,010h,020h,000h	; 8298  ........ ..... .
	defb 008h,02ah,01ch,03eh,01ch,02ah,008h,000h,000h,008h,008h,03eh,008h,008h,000h,000h	; 82a8  .*.>.*.....>....
	defb 000h,000h,000h,000h,000h,008h,008h,010h,000h,000h,000h,07eh,000h,000h,000h,000h	; 82b8  ...........~....
	defb 000h,000h,000h,000h,000h,018h,018h,000h,000h,002h,004h,008h,010h,020h,040h,000h	; 82c8  ............. @.
	defb 03ch,042h,046h,05ah,062h,042h,03ch,000h,008h,018h,028h,008h,008h,008h,03eh,000h	; 82d8  <BFZbB<...(...>.
	defb 03ch,042h,002h,00ch,030h,040h,07eh,000h,0ffh,042h,002h,01ch,002h,042h,03ch,000h	; 82e8  <B..0@~..B...B<.
	defb 004h,00ch,014h,024h,07eh,004h,004h,000h,07eh,040h,078h,004h,002h,044h,038h,000h	; 82f8  ...$~...~@x..D8.
	defb 01ch,020h,040h,07ch,042h,042h,03ch,000h,07eh,042h,004h,008h,010h,010h,010h,000h	; 8308  . @|BB<.~B......
	defb 03ch,042h,042h,03ch,042h,042h,03ch,000h,03ch,042h,042h,03eh,002h,004h,038h,000h	; 8318  <BB<BB<.<BB>..8.
	defb 000h,000h,008h,000h,000h,008h,000h,000h,000h,000h,008h,000h,000h,008h,008h,010h	; 8328  ................
	defb 00eh,018h,030h,060h,030h,018h,00eh,000h,000h,000h,07eh,000h,07eh,000h,000h,000h	; 8338  ..0`0.....~.~...
	defb 070h,018h,00ch,006h,00ch,018h,070h,000h,03ch,042h,002h,00ch,010h,000h,010h,000h	; 8348  p.....p.<B......
	defb 01ch,022h,04ah,056h,04ch,020h,01eh,000h,018h,024h,042h,07eh,042h,042h,042h,000h	; 8358  ."JVL ...$B~BBB.
	defb 07ch,022h,022h,03ch,022h,022h,07ch,000h,01ch,022h,040h,040h,040h,022h,01ch,000h	; 8368  |""<""|.."@@@"..
	defb 078h,024h,022h,022h,022h,024h,078h,000h,07eh,040h,040h,078h,040h,040h,07eh,000h	; 8378  x$"""$x.~@@x@@~.
	defb 07eh,040h,040h,078h,040h,040h,040h,000h,01ch,022h,040h,04eh,042h,022h,01ch,000h	; 8388  ~@@x@@@.."@NB"..
	defb 042h,042h,042h,07eh,042h,042h,042h,000h,01ch,008h,008h,008h,008h,008h,01ch,000h	; 8398  BBB~BBB.........
	defb 00eh,004h,004h,004h,004h,044h,038h,000h,042h,044h,048h,070h,048h,044h,042h,000h	; 83a8  .....D8.BDHpHDB.
	defb 040h,040h,040h,040h,040h,040h,07eh,000h,042h,066h,05ah,05ah,042h,042h,042h,000h	; 83b8  @@@@@@~.BfZZBBB.
	defb 042h,062h,052h,04ah,046h,042h,042h,000h,018h,024h,042h,042h,042h,024h,018h,000h	; 83c8  BbRJFBB..$BBB$..
	defb 07ch,042h,042h,07ch,040h,040h,040h,000h,018h,024h,042h,042h,04ah,024h,01ah,000h	; 83d8  |BB|@@@..$BBJ$..
	defb 07ch,042h,042h,07ch,048h,044h,042h,000h,03ch,042h,040h,03ch,002h,042h,03ch,000h	; 83e8  |BB|HDB.<B@<.B<.
	defb 03eh,008h,008h,008h,008h,008h,008h,000h,042h,042h,042h,042h,042h,042h,03ch,000h	; 83f8  >.......BBBBBB<.
	defb 042h,042h,042h,024h,024h,018h,018h,000h,042h,042h,042h,05ah,05ah,066h,042h,000h	; 8408  BBB$$...BBBZZfB.
	defb 042h,042h,024h,018h,024h,042h,042h,000h,022h,022h,022h,01ch,008h,008h,008h,000h	; 8418  BB$.$BB.""".....
	defb 07eh,002h,004h,018h,020h,040h,07eh,000h,03ch,020h,020h,020h,020h,020h,03ch,000h	; 8428  ~... @~.<     <.
	defb 022h,022h,014h,03eh,008h,03eh,008h,000h,03ch,004h,004h,004h,004h,004h,03ch,000h	; 8438  "".>.>..<.....<.
	defb 008h,014h,022h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh,000h	; 8448  .."...........~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,004h,03ch,044h,03ah,000h	; 8458  ..........<.<D:.
	defb 040h,040h,05ch,062h,042h,062h,05ch,000h,000h,000h,03ch,042h,040h,042h,03ch,000h	; 8468  @@\bBb\...<B@B<.
	defb 002h,002h,03ah,046h,042h,046h,03ah,000h,000h,000h,03ch,042h,07eh,040h,03ch,000h	; 8478  ..:FBF:...<B~@<.
	defb 00ch,012h,010h,07ch,010h,010h,010h,000h,000h,000h,03ah,046h,046h,03ah,002h,03ch	; 8488  ...|......:FF:.<
	defb 040h,040h,05ch,062h,042h,042h,042h,000h,008h,000h,018h,008h,008h,008h,01ch,000h	; 8498  @@\bBBB.........
	defb 004h,000h,00ch,004h,004h,004h,044h,038h,040h,040h,044h,048h,050h,068h,044h,000h	; 84a8  ......D8@@DHPhD.
	defb 018h,008h,008h,008h,008h,008h,01ch,000h,000h,000h,076h,049h,049h,049h,049h,000h	; 84b8  ..........vIIII.
	defb 000h,000h,05ch,062h,042h,042h,042h,000h,000h,000h,03ch,042h,042h,042h,03ch,000h	; 84c8  ..\bBBB...<BBB<.
	defb 000h,000h,05ch,062h,062h,05ch,040h,040h,000h,000h,03ah,046h,046h,03ah,002h,002h	; 84d8  ..\bb\@@..:FF:..
	defb 000h,000h,05ch,062h,040h,040h,040h,000h,000h,000h,03eh,040h,03ch,002h,07ch,000h	; 84e8  ..\b@@@...>@<.|.
	defb 010h,010h,07ch,010h,010h,012h,00ch,000h,000h,000h,042h,042h,042h,046h,03ah,000h	; 84f8  ..|.......BBBF:.
	defb 000h,000h,042h,042h,042h,024h,018h,000h,000h,000h,041h,049h,049h,049h,036h,000h	; 8508  ..BBB$....AIII6.
	defb 000h,000h,042h,024h,018h,024h,042h,000h,000h,000h,042h,042h,046h,03ah,002h,03ch	; 8518  ..B$.$B...BBF:.<
	defb 000h,000h,07eh,004h,018h,020h,07eh,000h,01eh,020h,08ah,022h,043h,048h,041h,052h	; 8528  ..~.. ~.. ."CHAR
	defb 041h,043h,054h,045h,052h,003h,020h,085h,055h,04eh,049h,054h,022h,07fh,020h,07fh	; 8538  ACTER. .UNIT". .
	defb 020h,02ch,020h,08ch,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h	; 8548   , .Chief Editor
	defb 003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,048h,020h,088h,048h,02eh	; 8558  . .N.MATSUIH .H.
	defb 04bh,04fh,04ah,049h,04dh,041h,07fh,020h,07fh,020h,033h,020h,08ah,02dh,020h,044h	; 8568  KOJIMA. . 3 .- D
	defb 045h,053h,049h,047h,04eh,020h,02dh,07fh,020h,00bh,020h,090h,043h,068h,061h,072h	; 8578  ESIGN -. . .Char
	defb 061h,063h,074h,065h,072h,020h,044h,065h,073h,069h,067h,06eh,003h,020h,08bh,054h	; 8588  acter Design. .T
	defb 02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07bh,020h,097h,043h,068h,061h	; 8598  .KINOSHITA{ .Cha
	defb 072h,061h,063h,074h,065h,072h,020h,045h,073h,074h,061h,062h,06ch,069h,073h,068h	; 85a8  racter Establish
	defb 06dh,065h,06eh,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,048h	; 85b8  ment. .H.KOJIMAH
	defb 020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,079h,020h,099h	; 85c8   .T.KINOSHITAy .
	defb 042h,061h,063h,06bh,020h,047h,072h,06fh,075h,06eh,064h,020h,045h,073h,074h,061h	; 85d8  Back Ground Esta
	defb 062h,06ch,069h,073h,068h,06dh,065h,06eh,074h,003h,020h,088h,048h,02eh,04bh,04fh	; 85e8  blishment. .H.KO
	defb 04ah,049h,04dh,041h,048h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h	; 85f8  JIMAH .T.KINOSHI
	defb 054h,041h,07fh,020h,002h,020h,091h,042h,061h,063h,06bh,067h,072h,06fh,075h,06eh	; 8608  TA. . .Backgroun
	defb 064h,020h,044h,065h,073h,069h,067h,06eh,003h,020h,08bh,054h,02eh,04bh,049h,04eh	; 8618  d Design. .T.KIN
	defb 04fh,053h,048h,049h,054h,041h,07ah,020h,098h,04dh,065h,063h,068h,061h,06eh,069h	; 8628  OSHITAz .Mechani
	defb 063h,061h,06ch,020h,045h,073h,074h,061h,062h,06ch,069h,073h,068h,06dh,065h,06eh	; 8638  cal Establishmen
	defb 074h,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,04ah,020h,088h,048h,02eh,04bh	; 8648  t. .Y.OHTAJ .H.K
	defb 04fh,04ah,049h,04dh,041h,07fh,020h,005h,020h,091h,04dh,065h,063h,068h,061h,06eh	; 8658  OJIMA. . .Mechan
	defb 069h,063h,061h,06ch,020h,044h,065h,073h,069h,067h,06eh,003h,020h,086h,059h,02eh	; 8668  ical Design. .Y.
	defb 04fh,048h,054h,041h,07fh,020h,07fh,020h,033h,020h,08eh,02dh,020h,043h,04fh,04eh	; 8678  OHTA. . 3 .- CON
	defb 054h,049h,04eh,055h,049h,054h,059h,020h,02dh,07fh,020h,006h,020h,093h,050h,06ch	; 8688  TINUITY -. . .Pl
	defb 061h,06eh,06eh,069h,06eh,067h,020h,043h,06fh,06eh,074h,069h,06eh,075h,069h,074h	; 8698  anning Continuit
	defb 079h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,004h,020h	; 86a8  y. .H.KOJIMA. .
	defb 092h,050h,069h,063h,074h,075h,072h,065h,020h,043h,06fh,06eh,074h,069h,06eh,075h	; 86b8  .Picture Continu
	defb 069h,074h,079h,003h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h	; 86c8  ity. .T.KINOSHIT
	defb 041h,07fh,020h,003h,020h,090h,04fh,072h,069h,067h,069h,06eh,061h,06ch,020h,050h	; 86d8  A. . .Original P
	defb 069h,063h,074h,075h,072h,065h,003h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h	; 86e8  icture. .T.KINOS
	defb 048h,049h,054h,041h,07fh,020h,00dh,020h,086h,04ch,061h,079h,06fh,075h,074h,003h	; 86f8  HITA. . .Layout.
	defb 020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,048h,020h,08bh,054h,02eh,04bh	; 8708   .H.KOJIMAH .T.K
	defb 049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,00ah,020h,089h,041h,06eh,069h	; 8718  INOSHITA. . .Ani
	defb 06dh,061h,074h,069h,06fh,06eh,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,04ah	; 8728  mation. .Y.OHTAJ
	defb 020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,048h,020h,08bh,054h,02eh,04bh	; 8738   .N.MATSUIH .T.K
	defb 049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,07fh,020h,02bh,020h,096h,02dh	; 8748  INOSHITA. . + .-
	defb 020h,044h,049h,047h,049h,054h,049h,05ah,045h,044h,020h,053h,055h,050h,050h,04fh	; 8758   DIGITIZED SUPPO
	defb 052h,054h,020h,020h,02dh,07dh,020h,096h,04fh,072h,069h,067h,069h,06eh,061h,06ch	; 8768  RT  -} .Original
	defb 020h,050h,069h,063h,074h,075h,072h,065h,020h,049h,06eh,070h,075h,074h,003h,020h	; 8778   Picture Input.
	defb 088h,059h,02eh,04dh,049h,04eh,041h,04dh,049h,048h,020h,09bh,04eh,02eh,04dh,041h	; 8788  .Y.MINAMIH .N.MA
	defb 054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h	; 8798  TSUI/Y.OHTA/T.KI
	defb 04eh,04fh,053h,048h,049h,054h,041h,035h,020h,087h,04dh,02eh,04fh,05ah,041h,057h	; 87a8  NOSHITA5 .M.OZAW
	defb 041h,07fh,020h,00bh,020h,08ch,053h,063h,065h,06eh,065h,020h,04bh,065h,065h,070h	; 87b8  A. . .Scene Keep
	defb 065h,072h,003h,020h,089h,053h,02eh,049h,057h,041h,04dh,04fh,054h,04fh,07fh,020h	; 87c8  er. .S.IWAMOTO.
	defb 008h,020h,08dh,042h,061h,073h,069h,063h,020h,044h,072h,061h,077h,069h,06eh,067h	; 87d8  . .Basic Drawing
	defb 003h,020h,088h,059h,02eh,04dh,049h,04eh,041h,04dh,049h,048h,020h,09bh,04eh,02eh	; 87e8  . .Y.MINAMIH .N.
	defb 04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh	; 87f8  MATSUI/Y.OHTA/T.
	defb 04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,06bh,020h,097h,049h,06eh,074h,065h	; 8808  KINOSHITAk .Inte
	defb 072h,02dh,043h,06fh,06dh,070h,075h,074h,065h,072h,020h,054h,072h,061h,06eh,073h	; 8818  r-Computer Trans
	defb 066h,065h,072h,003h,020h,088h,059h,02eh,04dh,049h,04eh,041h,04dh,049h,048h,020h	; 8828  fer. .Y.MINAMIH
	defb 09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h	; 8838  .N.MATSUI/Y.OHTA
	defb 02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,035h,020h,09bh,048h	; 8848  /T.KINOSHITA5 .H
	defb 02eh,046h,055h,04bh,055h,049h,028h,066h,06fh,072h,020h,04dh,053h,058h,029h,02fh	; 8858  .FUKUI(for MSX)/
	defb 04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,072h,020h,090h,04ch,061h,062h	; 8868  K.TOYOHARAr .Lab
	defb 065h,06ch,020h,04dh,061h,06eh,061h,067h,065h,06dh,065h,06eh,074h,003h,020h,089h	; 8878  el Management. .
	defb 053h,02eh,049h,057h,041h,04dh,04fh,054h,04fh,07fh,020h,07fh,020h,029h,020h,09dh	; 8888  S.IWAMOTO. . ) .
	defb 02dh,020h,043h,048h,041h,052h,041h,043h,054h,045h,052h,020h,054h,04fh,04fh,04ch	; 8898  - CHARACTER TOOL
	defb 020h,050h,052h,04fh,047h,052h,041h,04dh,049h,04eh,047h,020h,02dh,07fh,020h,00fh	; 88a8   PROGRAMING -. .
	defb 020h,082h,058h,034h,003h,020h,097h,053h,02eh,059h,04fh,053h,048h,049h,04bh,041h	; 88b8   .X4. .S.YOSHIKA
	defb 057h,041h,020h,028h,050h,052h,04fh,04ah,045h,043h,054h,020h,035h,029h,02fh,020h	; 88c8  WA (PROJECT 5)/
	defb 087h,058h,035h,020h,02fh,020h,058h,036h,003h,020h,087h,048h,02eh,046h,055h,04bh	; 88d8  .X5 / X6. .H.FUK
	defb 055h,049h,042h,020h,084h,043h,058h,05fh,031h,003h,020h,08eh,050h,052h,04fh,04ah	; 88e8  UIB .CX_1. .PROJ
	defb 045h,043h,054h,020h,031h,020h,074h,065h,061h,06dh,07fh,020h,07fh,020h,028h,020h	; 88f8  ECT 1 team. . (
	defb 094h,02dh,020h,044h,049h,047h,049h,054h,049h,05ah,045h,044h,020h,045h,046h,046h	; 8908  .- DIGITIZED EFF
	defb 045h,043h,054h,020h,02dh,07fh,020h,005h,020h,091h,042h,061h,063h,06bh,067h,072h	; 8918  ECT -. . .Backgr
	defb 06fh,075h,06eh,064h,020h,044h,065h,073h,069h,067h,06eh,003h,020h,086h,059h,02eh	; 8928  ound Design. .Y.
	defb 04fh,048h,054h,041h,04ah,020h,094h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh	; 8938  OHTAJ .N.MATSUI/
	defb 054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,079h,020h,090h,043h,068h	; 8948  T.KINOSHITAy .Ch
	defb 061h,072h,061h,063h,074h,065h,072h,020h,044h,065h,073h,069h,067h,06eh,003h,020h	; 8958  aracter Design.
	defb 08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,045h,020h,08fh,04eh	; 8968  .T.KINOSHITAE .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,07eh,020h	; 8978  .MATSUI/Y.OHTA~
	defb 090h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,020h,044h,065h,073h,069h,067h	; 8988  .Animation Desig
	defb 06eh,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,04ah,020h,094h,04eh,02eh,04dh	; 8998  n. .Y.OHTAJ .N.M
	defb 041h,054h,053h,055h,049h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h	; 89a8  ATSUI/T.KINOSHIT
	defb 041h,06eh,020h,09bh,053h,046h,058h,020h,028h,073h,070h,065h,063h,069h,061h,06ch	; 89b8  An .SFX (special
	defb 020h,065h,066h,066h,065h,063h,074h,029h,020h,044h,065h,073h,069h,067h,06eh,003h	; 89c8   effect) Design.
	defb 020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h	; 89d8   .N.MATSUI/Y.OHT
	defb 041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,064h,020h,09eh	; 89e8  A/T.KINOSHITAd .
	defb 041h,073h,073h,069h,073h,074h,061h,06eh,074h,020h,066h,06fh,072h,020h,043h,068h	; 89f8  Assistant for Ch
	defb 061h,072h,061h,063h,074h,065h,072h,020h,044h,065h,073h,069h,067h,06eh,003h,020h	; 8a08  aracter Design.
	defb 09ah,059h,02eh,04dh,049h,04eh,041h,04dh,049h,02fh,04dh,02eh,053h,041h,04bh,055h	; 8a18  .Y.MINAMI/M.SAKU
	defb 052h,041h,049h,02fh,04dh,02eh,053h,048h,049h,04bh,055h,036h,020h,09bh,054h,02eh	; 8a28  RAI/M.SHIKU6 .T.
	defb 04eh,049h,053h,048h,049h,04fh,02fh,043h,02eh,04dh,041h,054h,053h,055h,044h,041h	; 8a38  NISHIO/C.MATSUDA
	defb 02fh,04bh,02eh,054h,045h,052h,041h,044h,041h,065h,020h,09dh,043h,06fh,06ch,06fh	; 8a48  /K.TERADAe .Colo
	defb 075h,072h,020h,043h,06fh,02dh,06fh,072h,064h,069h,06eh,061h,074h,069h,06fh,06eh	; 8a58  ur Co-ordination
	defb 020h,044h,065h,073h,069h,067h,06eh,065h,072h,003h,020h,09bh,04eh,02eh,04dh,041h	; 8a68   Designer. .N.MA
	defb 054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h	; 8a78  TSUI/Y.OHTA/T.KI
	defb 04eh,04fh,053h,048h,049h,054h,041h,06dh,020h,095h,043h,06fh,06ch,06fh,075h,072h	; 8a88  NOSHITAm .Colour
	defb 020h,043h,068h,061h,072h,074h,020h,044h,065h,073h,069h,067h,06eh,065h,072h,003h	; 8a98   Chart Designer.
	defb 020h,089h,053h,02eh,049h,057h,041h,04dh,04fh,054h,04fh,07fh,020h,007h,020h,08eh	; 8aa8   .S.IWAMOTO. . .
	defb 053h,070h,065h,063h,069h,061h,06ch,020h,054h,068h,061h,06eh,06bh,073h,003h,020h	; 8ab8  Special Thanks.
	defb 086h,043h,04fh,04fh,04eh,049h,045h,07fh,020h,07fh,020h,036h,020h,088h,02dh,020h	; 8ac8  .COONIE. . 6 .-
	defb 04ch,04fh,047h,04fh,020h,02dh,07fh,020h,010h,020h,08ch,054h,069h,074h,06ch,065h	; 8ad8  LOGO -. . .Title
	defb 020h,044h,065h,073h,069h,067h,06eh,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh	; 8ae8   Design. .N.SATO
	defb 055h,07fh,020h,00ah,020h,08dh,054h,069h,074h,06ch,065h,020h,043h,06fh,06eh,063h	; 8af8  U. . .Title Conc
	defb 065h,070h,074h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h	; 8b08  ept. .N.MATSUI/H
	defb 02eh,04bh,04fh,04ah,049h,04dh,041h,066h,020h,000h,015h,020h,091h,054h,069h,074h	; 8b18  .KOJIMAf .. .Tit
	defb 06ch,065h,020h,044h,069h,067h,069h,074h,061h,069h,07ah,069h,06eh,067h,003h,020h	; 8b28  le Digitaizing.
	defb 086h,059h,02eh,04fh,048h,054h,041h,07dh,020h,09ah,054h,065h,061h,06dh,02dh,04ch	; 8b38  .Y.OHTA} .Team-L
	defb 06fh,067h,06fh,020h,044h,065h,073h,069h,067h,06eh,020h,02fh,020h,043h,06fh,06eh	; 8b48  ogo Design / Con
	defb 063h,065h,070h,074h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,048h	; 8b58  cept. .N.MATSUIH
	defb 020h,089h,04dh,02eh,053h,041h,04bh,055h,052h,041h,049h,07fh,020h,003h,020h,092h	; 8b68   .M.SAKURAI. . .
	defb 04ah,075h,06eh,06bh,065h,072h,020h,06dh,061h,072h,06bh,020h,044h,065h,073h,069h	; 8b78  Junker mark Desi
	defb 067h,06eh,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,07fh,020h,005h,020h,093h	; 8b88  gn. .Y.OHTA. . .
	defb 04ah,075h,06eh,06bh,065h,072h,020h,06dh,061h,072h,06bh,020h,043h,06fh,06eh,063h	; 8b98  Junker mark Conc
	defb 065h,070h,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h	; 8ba8  ept. .H.KOJIMA.
	defb 00bh,020h,08bh,04bh,06fh,06eh,061h,06dh,069h,020h,04ch,06fh,067h,06fh,003h,020h	; 8bb8  . .Konami Logo.
	defb 092h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,04dh,02eh,053h,041h,04bh,055h	; 8bc8  .N.MATSUI/M.SAKU
	defb 052h,041h,049h,07fh,020h,002h,020h,08ah,054h,065h,06ch,06fh,070h,020h,04ch,06fh	; 8bd8  RAI. . .Telop Lo
	defb 067h,06fh,003h,020h,092h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,04dh,02eh	; 8be8  go. .N.MATSUI/M.
	defb 053h,041h,04bh,055h,052h,041h,049h,07fh,020h,07fh,020h,023h,020h,097h,02dh,020h	; 8bf8  SAKURAI. . # .-
	defb 053h,04eh,041h,054h,043h,048h,045h,052h,020h,04eh,045h,057h,053h,020h,050h,041h	; 8c08  SNATCHER NEWS PA
	defb 050h,045h,052h,020h,02dh,07fh,020h,00dh,020h,087h,043h,06fh,06eh,063h,065h,070h	; 8c18  PER -. . .Concep
	defb 074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,096h,020h	; 8c28  t. .H.KOJIMA. .
	defb 053h,06eh,061h,074h,063h,068h,065h,072h,020h,04dh,06fh,064h,065h,06ch,02dh,04dh	; 8c38  Snatcher Model-M
	defb 061h,06bh,069h,06eh,067h,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,07fh,020h	; 8c48  aking. .Y.OHTA.
	defb 015h,020h,083h,050h,069h,078h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h	; 8c58  . .Pix. .N.MATSU
	defb 049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,003h,020h,08ah,044h	; 8c68  I/H.KOJIMA. . .D
	defb 069h,067h,069h,074h,069h,07ah,069h,06eh,067h,003h,020h,098h,04eh,02eh,04dh,041h	; 8c78  igitizing. .N.MA
	defb 054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,02fh,059h,02eh	; 8c88  TSUI/H.KOJIMA/Y.
	defb 04fh,048h,054h,041h,07fh,020h,07fh,020h,01fh,020h,092h,02dh,020h,04dh,053h,058h	; 8c98  OHTA. . . .- MSX
	defb 020h,043h,04fh,04eh,056h,045h,052h,053h,049h,04fh,04eh,020h,02dh,07bh,020h,09bh	; 8ca8   CONVERSION -{ .
	defb 043h,068h,065h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,020h,046h,06fh	; 8cb8  Cheief Editor Fo
	defb 072h,020h,043h,068h,061h,072h,061h,063h,074h,065h,072h,003h,020h,088h,04eh,02eh	; 8cc8  r Character. .N.
	defb 04dh,041h,054h,053h,055h,049h,07fh,020h,006h,020h,090h,043h,06fh,06eh,076h,065h	; 8cd8  MATSUI. . .Conve
	defb 072h,073h,069h,06fh,06eh,020h,053h,068h,065h,065h,074h,003h,020h,088h,04eh,02eh	; 8ce8  rsion Sheet. .N.
	defb 04dh,041h,054h,053h,055h,049h,07fh,020h,005h,020h,091h,043h,06fh,06ch,06fh,075h	; 8cf8  MATSUI. . .Colou
	defb 072h,020h,053h,065h,070h,061h,072h,061h,074h,069h,06fh,06eh,003h,020h,088h,04eh	; 8d08  r Separation. .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,07dh,020h,098h,054h,072h,061h,06eh,073h,066h	; 8d18  .MATSUI} .Transf
	defb 065h,072h,020h,026h,020h,050h,06fh,073h,074h,02dh,048h,061h,06eh,064h,06ch,069h	; 8d28  er & Post-Handli
	defb 06eh,067h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh	; 8d38  ng. .N.MATSUI/Y.
	defb 04dh,049h,04eh,041h,04dh,049h,07eh,020h,08eh,053h,070h,065h,063h,069h,061h,06ch	; 8d48  MINAMI~ .Special
	defb 020h,055h,073h,065h,020h,06fh,066h,003h,020h,08dh,069h,06dh,061h,067h,065h,020h	; 8d58   Use of. .image
	defb 073h,063h,061h,06eh,06eh,065h,072h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 8d68  scanner. . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 8d78   . . . . . . . .
	defb 020h,006h,020h,088h,022h,043h,04fh,04dh,04dh,041h,04eh,044h,003h,020h,085h,055h	; 8d88   . ."COMMAND. .U
	defb 04eh,049h,054h,022h,07fh,020h,07fh,020h,01bh,020h,09eh,043h,068h,069h,065h,066h	; 8d98  NIT". . . .Chief
	defb 020h,045h,064h,069h,074h,06fh,072h,020h,066h,06fh,072h,020h,047h,061h,06dh,065h	; 8da8   Editor for Game
	defb 020h,053h,063h,065h,06eh,061h,072h,069h,06fh,003h,020h,088h,048h,02eh,04bh,04fh	; 8db8   Scenario. .H.KO
	defb 04ah,049h,04dh,041h,07fh,020h,07fh,020h,02ch,020h,08bh,047h,061h,06dh,065h,020h	; 8dc8  JIMA. . , .Game
	defb 044h,065h,073h,069h,067h,06eh,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh	; 8dd8  Design. .H.KOJIM
	defb 041h,07fh,020h,00eh,020h,088h,053h,063h,065h,06eh,061h,072h,069h,06fh,003h,020h	; 8de8  A. . .Scenario.
	defb 088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,096h,020h,041h,064h,076h	; 8df8  .H.KOJIMA. . Adv
	defb 065h,06eh,074h,075h,072h,065h,02dh,046h,06ch,06fh,077h,020h,044h,065h,073h,069h	; 8e08  enture-Flow Desi
	defb 067h,06eh,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07eh,020h,097h	; 8e18  gn. .H.KOJIMA~ .
	defb 043h,06fh,06eh,076h,065h,072h,073h,061h,074h,069h,06fh,06eh,02dh,044h,061h,074h	; 8e28  Conversation-Dat
	defb 061h,020h,069h,06eh,070h,075h,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h	; 8e38  a input. .H.KOJI
	defb 04dh,041h,048h,020h,089h,053h,02eh,049h,057h,041h,04dh,04fh,054h,04fh,047h,020h	; 8e48  MAH .S.IWAMOTOG
	defb 09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h	; 8e58  .N.MATSUI/Y.OHTA
	defb 02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,035h,020h,096h,04bh	; 8e68  /T.KINOSHITA5 .K
	defb 02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,059h,02eh,04eh,041h,04bh,041h	; 8e78  .TOYOHARA/Y.NAKA
	defb 04eh,049h,053h,048h,049h,069h,020h,09eh,041h,064h,076h,065h,06eh,074h,075h,072h	; 8e88  NISHIi .Adventur
	defb 065h,020h,04ch,061h,06eh,067h,075h,061h,067h,065h,028h,041h,056h,047h,031h,029h	; 8e98  e Language(AVG1)
	defb 044h,065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h	; 8ea8  Design. .T.ADACH
	defb 049h,07fh,020h,009h,020h,08dh,053h,074h,06fh,072h,079h,020h,043h,06fh,06dh,06dh	; 8eb8  I. . .Story Comm
	defb 061h,06eh,064h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h	; 8ec8  and. .H.KOJIMA.
	defb 009h,020h,08dh,043h,06fh,06dh,06dh,061h,06eh,064h,020h,049h,06eh,070h,075h,074h	; 8ed8  . .Command Input
	defb 003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,077h,020h,09eh,043h,068h	; 8ee8  . .H.KOJIMAw .Ch
	defb 061h,072h,061h,063h,074h,065h,072h,02fh,041h,06eh,069h,06dh,061h,074h,069h,06fh	; 8ef8  aracter/Animatio
	defb 06eh,02fh,053h,06fh,075h,06eh,064h,020h,043h,061h,06ch,06ch,003h,020h,093h,048h	; 8f08  n/Sound Call. .H
	defb 02eh,04bh,04fh,04ah,049h,04dh,041h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h	; 8f18  .KOJIMA/K.TOYOHA
	defb 052h,041h,07fh,020h,07fh,020h,027h,020h,08ch,02dh,020h,054h,052h,053h,04eh,053h	; 8f28  RA. . ' .- TRSNS
	defb 046h,045h,052h,020h,02dh,07fh,020h,00ah,020h,090h,054h,072h,061h,06eh,073h,066h	; 8f38  FER -. . .Transf
	defb 065h,072h,02dh,050h,072h,06fh,067h,072h,061h,06dh,003h,020h,088h,054h,02eh,041h	; 8f48  er-Program. .T.A
	defb 044h,041h,043h,048h,049h,07fh,020h,006h,020h,090h,052h,065h,06eh,075h,06dh,062h	; 8f58  DACHI. . .Renumb
	defb 065h,072h,02dh,050h,072h,06fh,067h,072h,061h,06dh,003h,020h,094h,059h,02eh,04eh	; 8f68  er-Program. .Y.N
	defb 041h,04bh,041h,04eh,049h,053h,048h,049h,02fh,054h,02eh,041h,044h,041h,043h,048h	; 8f78  AKANISHI/T.ADACH
	defb 049h,07eh,020h,08bh,052h,065h,06eh,075h,06dh,062h,065h,072h,069h,06eh,067h,003h	; 8f88  I~ .Renumbering.
	defb 020h,096h,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,02fh,04bh,02eh	; 8f98   .Y.NAKANISHI/K.
	defb 054h,04fh,059h,04fh,048h,041h,052h,041h,077h,020h,090h,043h,06fh,06dh,06dh,061h	; 8fa8  TOYOHARAw .Comma
	defb 06eh,064h,02dh,054h,072h,061h,06eh,073h,066h,065h,072h,003h,020h,08bh,059h,02eh	; 8fb8  nd-Transfer. .Y.
	defb 04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,045h,020h,098h,048h,02eh,04bh,04fh	; 8fc8  NAKANISHIE .H.KO
	defb 04ah,049h,04dh,041h,02fh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh	; 8fd8  JIMA/N.MATSUI/Y.
	defb 04fh,048h,054h,041h,038h,020h,093h,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h	; 8fe8  OHTA8 .K.TOYOHAR
	defb 041h,02fh,059h,02eh,04dh,049h,04eh,041h,04dh,049h,074h,020h,096h,043h,06fh,06dh	; 8ff8  A/Y.MINAMIt .Com
	defb 070h,075h,074h,065h,072h,020h,043h,06fh,064h,065h,020h,054h,072h,061h,06eh,073h	; 9008  puter Code Trans
	defb 066h,065h,072h,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,01fh,020h	; 9018  fer. .T.ADACHI.
	defb 000h,069h,020h,08dh,050h,06fh,073h,074h,02dh,048h,061h,06eh,064h,06ch,069h,06eh	; 9028  .i .Post-Handlin
	defb 067h,003h,020h,08bh,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,045h	; 9038  g. .Y.NAKANISHIE
	defb 020h,098h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,02fh,04eh,02eh,04dh,041h,054h	; 9048   .H.KOJIMA/N.MAT
	defb 053h,055h,049h,02fh,059h,02eh,04fh,054h,048h,041h,038h,020h,09fh,054h,02eh,04bh	; 9058  SUI/Y.OTHA8 .T.K
	defb 049h,04eh,04fh,053h,048h,049h,054h,041h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h	; 9068  INOSHITA/K.TOYOH
	defb 041h,052h,041h,02fh,059h,02eh,04dh,049h,04eh,041h,04dh,049h,068h,020h,096h,044h	; 9078  ARA/Y.MINAMIh .D
	defb 069h,073h,063h,02dh,057h,072h,069h,074h,065h,072h,020h,050h,072h,06fh,064h,075h	; 9088  isc-Writer Produ
	defb 063h,074h,069h,06fh,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h	; 9098  ction. .T.ADACHI
	defb 07fh,020h,07fh,020h,033h,020h,089h,02dh,020h,044h,045h,042h,055h,047h,020h,02dh	; 90a8  . . 3 .- DEBUG -
	defb 07fh,020h,011h,020h,08bh,053h,074h,06fh,072h,079h,020h,043h,068h,065h,063h,06bh	; 90b8  . . .Story Check
	defb 003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,078h,020h,09dh,044h,065h	; 90c8  . .H.KOJIMAx .De
	defb 062h,075h,067h,020h,050h,072h,06fh,067h,072h,061h,06dh,028h,044h,045h,042h,055h	; 90d8  bug Program(DEBU
	defb 047h,045h,052h,029h,020h,044h,065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh	; 90e8  GER) Design. .T.
	defb 041h,044h,041h,043h,048h,049h,07fh,020h,011h,020h,085h,044h,065h,062h,075h,067h	; 90f8  ADACHI. . .Debug
	defb 003h,020h,098h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,02fh,04eh,02eh,04dh,041h	; 9108  . .H.KOJIMA/N.MA
	defb 054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,038h,020h,09fh,04bh,02eh	; 9118  TSUI/Y.OHTA8 .K.
	defb 054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h	; 9128  TOYOHARA/T.KINOS
	defb 048h,049h,054h,041h,02fh,059h,02eh,04dh,049h,04eh,041h,04dh,049h,07fh,020h,04ch	; 9138  HITA/Y.MINAMI. L
	defb 020h,088h,02dh,020h,046h,04ch,041h,047h,020h,02dh,07fh,020h,00dh,020h,08fh,046h	; 9148   .- FLAG -. . .F
	defb 06ch,061h,067h,020h,04dh,061h,06eh,061h,067h,065h,06dh,065h,06eh,074h,003h,020h	; 9158  lag Management.
	defb 088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,048h,020h,09ah,04bh,02eh,054h,04fh	; 9168  .H.KOJIMAH .K.TO
	defb 059h,04fh,048h,041h,052h,041h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,04eh,02eh	; 9178  YOHARA/Y.OHTA/N.
	defb 04dh,041h,054h,053h,055h,049h,037h,020h,08bh,059h,02eh,04eh,041h,04bh,041h,04eh	; 9188  MATSUI7 .Y.NAKAN
	defb 049h,053h,048h,049h,07fh,020h,002h,020h,091h,046h,06ch,061h,067h,020h,04dh,061h	; 9198  ISHI. . .Flag Ma
	defb 06eh,061h,067h,065h,02dh,054h,061h,062h,06ch,065h,003h,020h,088h,048h,02eh,04bh	; 91a8  nage-Table. .H.K
	defb 04fh,04ah,049h,04dh,041h,07fh,020h,05fh,020h,08fh,02dh,020h,04dh,053h,058h,020h	; 91b8  OJIMA. _ .- MSX
	defb 056h,045h,052h,053h,049h,04fh,04eh,020h,02dh,07fh,020h,007h,020h,092h,043h,06fh	; 91c8  VERSION -. . .Co
	defb 06dh,06dh,061h,06eh,064h,020h,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh	; 91d8  mmand Conversion
	defb 003h,020h,093h,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,02fh,048h	; 91e8  . .Y.NAKANISHI/H
	defb 02eh,046h,055h,04bh,055h,049h,07dh,020h,08dh,050h,06fh,073h,074h,02dh,048h,061h	; 91f8  .FUKUI} .Post-Ha
	defb 06eh,064h,06ch,069h,06eh,067h,003h,020h,08bh,059h,02eh,04eh,041h,04bh,041h,04eh	; 9208  ndling. .Y.NAKAN
	defb 049h,053h,048h,049h,07ch,020h,096h,044h,069h,073h,063h,02dh,057h,072h,069h,074h	; 9218  ISHI| .Disc-Writ
	defb 065h,072h,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,087h	; 9228  er Production. .
	defb 048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,00bh,020h,08ch,044h,069h,073h,063h	; 9238  H.FUKUI. . .Disc
	defb 02dh,057h,072h,069h,074h,069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh	; 9248  -Writing. .H.FUK
	defb 055h,049h,07fh,020h,05fh,020h,092h,02dh,020h,053h,050h,045h,043h,049h,041h,04ch	; 9258  UI. _ .- SPECIAL
	defb 020h,054h,048h,041h,04eh,04bh,053h,020h,02dh,07fh,020h,01ah,020h,087h,057h,041h	; 9268   THANKS -. . .WA
	defb 056h,059h,02dh,037h,037h,049h,020h,085h,050h,043h,05fh,039h,038h,04bh,020h,089h	; 9278  VY-77I .PC_98K .
	defb 049h,063h,068h,069h,074h,061h,072h,06fh,075h,047h,020h,087h,052h,053h,05fh,032h	; 9288  IchitarouG .RS_2
	defb 033h,032h,043h,049h,020h,08ch,061h,06eh,064h,020h,049h,02eh,04dh,049h,04eh,04fh	; 9298  32CI .and I.MINO
	defb 057h,041h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; 92a8  WA. . . . . . .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,015h,020h,091h,022h,050h,052h,04fh,047h	; 92b8  . . . . . ."PROG
	defb 052h,041h,04dh,049h,04eh,047h,020h,055h,04eh,049h,054h,022h,07fh,020h,07fh,020h	; 92c8  RAMING UNIT". .
	defb 01dh,020h,09bh,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,020h	; 92d8  . .Chief Editor
	defb 066h,06fh,072h,020h,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h	; 92e8  for Programing.
	defb 088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,05fh,020h,092h,02dh,020h	; 92f8  .T.ADACHI. _ .-
	defb 044h,049h,053h,050h,04ch,041h,059h,020h,053h,059h,053h,054h,045h,04dh,020h,02dh	; 9308  DISPLAY SYSTEM -
	defb 07fh,020h,096h,020h,044h,069h,073h,070h,06ch,061h,079h,020h,053h,074h,073h,074h	; 9318  . . Display Stst
	defb 065h,06dh,020h,044h,065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh,041h,044h	; 9328  em Design. .T.AD
	defb 041h,043h,048h,049h,07fh,020h,008h,020h,08eh,044h,069h,073h,070h,06ch,061h,079h	; 9338  ACHI. . .Display
	defb 020h,04dh,06fh,064h,075h,06ch,065h,04ah,020h,086h,044h,065h,073h,069h,067h,06eh	; 9348   ModuleJ .Design
	defb 003h,020h,093h,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,054h,02eh	; 9358  . .K.TOYOHARA/T.
	defb 041h,044h,041h,043h,048h,049h,030h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh	; 9368  ADACHI0 .Program
	defb 069h,06eh,067h,003h,020h,08ah,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h	; 9378  ing. .K.TOYOHARA
	defb 07dh,020h,096h,044h,069h,073h,070h,06ch,061h,079h,020h,043h,06fh,06eh,074h,072h	; 9388  } .Display Contr
	defb 06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,04ah,020h,086h,044h,065h,073h,069h	; 9398  ol SystemJ .Desi
	defb 067h,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,03bh,020h,08ah	; 93a8  gn. .T.ADACHI. .
	defb 050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,090h,04dh,02eh,04fh	; 93b8  Programing. .M.O
	defb 05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,070h,020h,09dh	; 93c8  ZAWA/T.ADACHIp .
	defb 044h,069h,073h,070h,06ch,061h,079h,020h,042h,075h,066h,066h,065h,072h,020h,043h	; 93d8  Display Buffer C
	defb 06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,04ah,020h,086h	; 93e8  ontrol SystemJ .
	defb 044h,065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h	; 93f8  Design. .T.ADACH
	defb 049h,03bh,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h	; 9408  I. .Programing.
	defb 09bh,059h,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,04dh,02eh,04fh,05ah	; 9418  .Y.TOYOHARA/M.OZ
	defb 041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,06ah,020h,098h,043h	; 9428  AWA/T.ADACHIj .C
	defb 068h,061h,072h,061h,063h,074h,065h,072h,020h,04ch,06fh,061h,064h,069h,06eh,067h	; 9438  haracter Loading
	defb 020h,04dh,06fh,064h,075h,06ch,065h,04ah,020h,086h,044h,065h,073h,069h,067h,06eh	; 9448   ModuleJ .Design
	defb 003h,020h,090h,054h,02eh,041h,044h,041h,043h,048h,049h,02fh,04dh,02eh,04fh,05ah	; 9458  . .T.ADACHI/M.OZ
	defb 041h,057h,041h,033h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h	; 9468  AWA3 .Programing
	defb 003h,020h,090h,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h	; 9478  . .M.OZAWA/T.ADA
	defb 043h,048h,049h,07bh,020h,092h,043h,06fh,06dh,070h,072h,065h,073h,073h,069h,06eh	; 9488  CHI{ .Compressin
	defb 067h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,088h,054h,02eh,041h,044h,041h	; 9498  g Module. .T.ADA
	defb 043h,048h,049h,07fh,020h,07fh,020h,032h,020h,08dh,02dh,020h,041h,04eh,049h,04dh	; 94a8  CHI. . 2 .- ANIM
	defb 041h,054h,049h,04fh,04eh,020h,02dh,07fh,020h,008h,020h,091h,041h,06eh,069h,06dh	; 94b8  ATION -. . .Anim
	defb 061h,074h,069h,06fh,06eh,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,090h	; 94c8  ation Control. .
	defb 04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h	; 94d8  M.OZAWA/T.ADACHI
	defb 07fh,020h,038h,020h,000h,074h,020h,087h,02dh,020h,053h,046h,058h,020h,02dh,07fh	; 94e8  . 8 .t .- SFX -.
	defb 020h,00eh,020h,08eh,046h,072h,061h,06dh,069h,06eh,067h,020h,04dh,06fh,064h,075h	; 94f8   . .Framing Modu
	defb 06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,003h,020h	; 9508  le. .M.OZAWA. .
	defb 094h,050h,061h,06ch,06ch,065h,074h,020h,043h,068h,061h,06eh,067h,065h,020h,04dh	; 9518  .Pallet Change M
	defb 06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh	; 9528  odule. .M.OZAWA.
	defb 020h,00ah,020h,08dh,053h,063h,072h,06fh,06ch,06ch,020h,04dh,06fh,064h,075h,06ch	; 9538   . .Scroll Modul
	defb 065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,005h,020h,092h	; 9548  e. .M.OZAWA. . .
	defb 053h,065h,061h,072h,063h,068h,06ch,069h,067h,068h,074h,020h,04dh,06fh,064h,075h	; 9558  Searchlight Modu
	defb 06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,005h,020h	; 9568  le. .M.OZAWA. .
	defb 092h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,020h,04fh,070h,065h,072h,061h	; 9578  .Animation Opera
	defb 074h,06fh,072h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,07fh	; 9588  tor. .M.OZAWA. .
	defb 020h,034h,020h,08bh,02dh,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,02dh,07fh	; 9598   4 .- COMMAND -.
	defb 020h,007h,020h,093h,043h,06fh,06dh,06dh,061h,06eh,064h,020h,049h,06eh,074h,065h	; 95a8   . .Command Inte
	defb 072h,070h,072h,065h,074h,065h,072h,003h,020h,088h,054h,02eh,041h,044h,041h,043h	; 95b8  rpreter. .T.ADAC
	defb 048h,049h,07fh,020h,096h,043h,06fh,06dh,06dh,061h,06eh,064h,020h,043h,06fh,06eh	; 95c8  HI. .Command Con
	defb 074h,072h,06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,003h,020h,088h,054h,02eh	; 95d8  trol System. .T.
	defb 041h,044h,041h,043h,048h,049h,07fh,020h,096h,020h,054h,069h,06dh,069h,06eh,067h	; 95e8  ADACHI. . Timing
	defb 020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h	; 95f8   Control Module.
	defb 020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,034h,020h	; 9608   .T.ADACHI. . 4
	defb 08ah,02dh,020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,00dh,020h,08dh	; 9618  .- SYSTEM -. . .
	defb 053h,079h,073h,074h,065h,06dh,020h,044h,065h,073h,069h,067h,06eh,003h,020h,088h	; 9628  System Design. .
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,005h,020h,091h,049h,06eh,074h	; 9638  T.ADACHI. . .Int
	defb 065h,072h,072h,075h,070h,074h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h	; 9648  errupt Control.
	defb 088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,004h,020h,092h,04dh,075h	; 9658  .T.ADACHI. . .Mu
	defb 06ch,074h,069h,02dh,054h,061h,073h,06bh,020h,043h,06fh,06eh,074h,072h,06fh,06ch	; 9668  lti-Task Control
	defb 003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,096h,020h,044h	; 9678  . .T.ADACHI. . D
	defb 069h,073h,063h,020h,04fh,070h,065h,072h,061h,074h,069h,06eh,067h,020h,053h,079h	; 9688  isc Operating Sy
	defb 073h,074h,065h,06dh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh	; 9698  stem. .T.ADACHI.
	defb 020h,07fh,020h,02dh,020h,094h,02dh,020h,052h,045h,041h,04ch,020h,054h,049h,04dh	; 96a8   . - .- REAL TIM
	defb 045h,020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,004h,020h,093h,053h	; 96b8  E SYSTEM -. . .S
	defb 068h,06fh,074h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh,06fh,064h,075h	; 96c8  hot Control Modu
	defb 06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,003h,020h	; 96d8  le. .M.OZAWA. .
	defb 094h,048h,069h,074h,020h,044h,069h,072h,065h,063h,074h,069h,06fh,06eh,020h,04dh	; 96e8  .Hit Direction M
	defb 06fh,064h,075h,06ch,065h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh	; 96f8  odule. .H.FUKUI.
	defb 020h,006h,020h,091h,052h,065h,061h,06ch,020h,054h,069h,06dh,065h,020h,043h,06fh	; 9708   . .Real Time Co
	defb 06eh,074h,072h,06fh,06ch,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h	; 9718  ntrol. .T.ADACHI
	defb 07fh,020h,00ah,020h,08ch,04ah,055h,04eh,04bh,045h,052h,027h,053h,020h,045h,059h	; 9728  . . .JUNKER'S EY
	defb 045h,046h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h	; 9738  EF .Programing.
	defb 087h,048h,02eh,046h,055h,04bh,055h,049h,03ah,020h,08ch,043h,06fh,06dh,06dh,061h	; 9748  .H.FUKUI: .Comma
	defb 06eh,064h,02dh,073h,069h,064h,065h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h	; 9758  nd-side. .N.MATS
	defb 055h,049h,07fh,020h,07fh,020h,031h,020h,08fh,02dh,020h,04dh,053h,058h,020h,056h	; 9768  UI. . 1 .- MSX V
	defb 045h,052h,053h,049h,04fh,04eh,020h,02dh,07ch,020h,09bh,043h,068h,069h,065h,066h	; 9778  ERSION -| .Chief
	defb 020h,045h,064h,069h,074h,06fh,072h,020h,066h,06fh,072h,020h,050h,072h,06fh,067h	; 9788   Editor for Prog
	defb 072h,061h,06dh,069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h	; 9798  raming. .H.FUKUI
	defb 07fh,020h,07fh,020h,031h,020h,092h,02dh,020h,044h,049h,053h,050h,04ch,041h,059h	; 97a8  . . 1 .- DISPLAY
	defb 020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,008h,020h,08eh,044h,069h	; 97b8   SYSTEM -. . .Di
	defb 073h,070h,06ch,061h,079h,020h,04dh,06fh,064h,075h,06ch,065h,049h,020h,087h,043h	; 97c8  splay ModuleI .C
	defb 06fh,06eh,076h,065h,072h,074h,003h,020h,092h,048h,02eh,046h,055h,04bh,055h,049h	; 97d8  onvert. .H.FUKUI
	defb 02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,031h,020h,08ah,050h,072h	; 97e8  /K.TOYOHARA1 .Pr
	defb 06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,092h,048h,02eh,046h,055h,04bh	; 97f8  ograming. .H.FUK
	defb 055h,049h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,075h,020h,096h	; 9808  UI/K.TOYOHARAu .
	defb 044h,069h,073h,070h,06ch,061h,079h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h	; 9818  Display Control
	defb 053h,079h,073h,074h,065h,06dh,049h,020h,087h,043h,06fh,06eh,076h,065h,072h,074h	; 9828  SystemI .Convert
	defb 003h,020h,090h,054h,02eh,041h,044h,041h,043h,048h,049h,02fh,048h,02eh,046h,055h	; 9838  . .T.ADACHI/H.FU
	defb 04bh,055h,049h,033h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h	; 9848  KUI3 .Programing
	defb 003h,020h,08fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,048h,02eh,046h,055h,04bh	; 9858  . .M.OZAWA/H.FUK
	defb 055h,049h,071h,020h,09dh,044h,069h,073h,070h,06ch,061h,079h,020h,042h,075h,066h	; 9868  UIq .Display Buf
	defb 066h,065h,072h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h	; 9878  fer Control Syst
	defb 065h,06dh,049h,020h,087h,043h,06fh,06eh,076h,065h,072h,074h,003h,020h,087h,048h	; 9888  emI .Convert. .H
	defb 02eh,046h,055h,04bh,055h,049h,03ch,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh	; 9898  .FUKUI< .Program
	defb 069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,049h,020h,09bh	; 98a8  ing. .H.FUKUII .
	defb 059h,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,04dh,02eh,04fh,05ah,041h	; 98b8  Y.TOYOHARA/M.OZA
	defb 057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,06ah,020h,098h,043h,068h	; 98c8  WA/T.ADACHIj .Ch
	defb 061h,072h,061h,063h,074h,065h,072h,020h,04ch,06fh,061h,064h,069h,06eh,067h,020h	; 98d8  aracter Loading
	defb 04dh,06fh,064h,075h,06ch,065h,049h,020h,087h,043h,06fh,06eh,076h,065h,072h,074h	; 98e8  ModuleI .Convert
	defb 003h,020h,08fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,048h,02eh,046h,055h,04bh	; 98f8  . .M.OZAWA/H.FUK
	defb 055h,049h,034h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h	; 9908  UI4 .Programing.
	defb 020h,098h,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h	; 9918   .M.OZAWA/T.ADAC
	defb 048h,049h,02fh,048h,02eh,046h,055h,04bh,055h,049h,073h,020h,092h,043h,06fh,06dh	; 9928  HI/H.FUKUIs .Com
	defb 070h,072h,065h,073h,073h,069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h,003h	; 9938  pressing Module.
	defb 020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh,020h,033h,020h,08dh	; 9948   .H.FUKUI. . 3 .
	defb 02dh,020h,041h,04eh,049h,04dh,041h,054h,049h,04fh,04eh,020h,02dh,07fh,020h,007h	; 9958  - ANIMATION -. .
	defb 020h,091h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,020h,043h,06fh,06eh,074h	; 9968   .Animation Cont
	defb 072h,06fh,06ch,04bh,020h,086h,044h,065h,073h,069h,067h,06eh,003h,020h,098h,048h	; 9978  rolK .Design. .H
	defb 02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h	; 9988  .FUKUI/M.OZAWA/T
	defb 02eh,041h,044h,041h,043h,048h,049h,02bh,020h,08ah,050h,072h,06fh,067h,072h,061h	; 9998  .ADACHI+ .Progra
	defb 06dh,06eh,069h,067h,003h,020h,098h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh	; 99a8  mnig. .H.FUKUI/M
	defb 02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07fh	; 99b8  .OZAWA/T.ADACHI.
	defb 020h,07fh,020h,025h,020h,087h,02dh,020h,053h,046h,058h,020h,02dh,07fh,020h,00eh	; 99c8   . % .- SFX -. .
	defb 020h,08eh,046h,072h,061h,06dh,069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h	; 99d8   .Framing Module
	defb 003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,00bh,020h,08ch,053h	; 99e8  . .M.OZAWA. . .S
	defb 06fh,075h,06eh,064h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh	; 99f8  ound Module. .M.
	defb 04fh,05ah,041h,057h,041h,07fh,020h,00bh,020h,08ch,04eh,06fh,069h,073h,065h,020h	; 9a08  OZAWA. . .Noise
	defb 04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh,048h,02eh,046h,055h,04bh,055h,049h	; 9a18  Module. .H.FUKUI
	defb 02fh,04dh,02eh,04fh,05ah,041h,057h,041h,068h,020h,000h,012h,020h,094h,050h,061h	; 9a28  /M.OZAWAh .. .Pa
	defb 06ch,06ch,065h,074h,020h,043h,068h,061h,06eh,067h,065h,020h,04dh,06fh,064h,075h	; 9a38  llet Change Modu
	defb 06ch,065h,003h,020h,08fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,048h,02eh,046h	; 9a48  le. .M.OZAWA/H.F
	defb 055h,04bh,055h,049h,07fh,020h,002h,020h,08dh,053h,063h,072h,06fh,06ch,06ch,020h	; 9a58  UKUI. . .Scroll
	defb 04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh,048h,02eh,046h,055h,04bh,055h,049h	; 9a68  Module. .H.FUKUI
	defb 02fh,04dh,02eh,04fh,05ah,041h,057h,041h,07ch,020h,092h,053h,065h,061h,072h,063h	; 9a78  /M.OZAWA| .Searc
	defb 068h,06ch,069h,067h,068h,074h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh	; 9a88  hlight Module. .
	defb 048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,07ch	; 9a98  H.FUKUI/M.OZAWA|
	defb 020h,092h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,020h,04fh,070h,065h,072h	; 9aa8   .Animation Oper
	defb 061h,074h,06fh,072h,003h,020h,08fh,048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh	; 9ab8  ator. .H.FUKUI/M
	defb 02eh,04fh,05ah,041h,057h,041h,07fh,020h,07fh,020h,02ch,020h,08bh,02dh,020h,043h	; 9ac8  .OZAWA. . , .- C
	defb 04fh,04dh,04dh,041h,04eh,044h,020h,02dh,07fh,020h,007h,020h,093h,043h,06fh,06dh	; 9ad8  OMMAND -. . .Com
	defb 06dh,061h,06eh,064h,020h,049h,06eh,074h,065h,072h,070h,072h,065h,074h,065h,072h	; 9ae8  mand Interpreter
	defb 003h,020h,090h,048h,02eh,046h,055h,04bh,055h,049h,02fh,054h,02eh,041h,044h,041h	; 9af8  . .H.FUKUI/T.ADA
	defb 043h,048h,049h,077h,020h,096h,043h,06fh,06dh,06dh,061h,06eh,064h,020h,043h,06fh	; 9b08  CHIw .Command Co
	defb 06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,003h,020h,090h,054h	; 9b18  ntrol System. .T
	defb 02eh,041h,044h,041h,043h,048h,049h,02fh,048h,02eh,046h,055h,04bh,055h,049h,075h	; 9b28  .ADACHI/H.FUKUIu
	defb 020h,098h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h,044h,069h,073h,070h	; 9b38   .Character Disp
	defb 06ch,061h,079h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,090h,048h,02eh,046h	; 9b48  lay Module. .H.F
	defb 055h,04bh,055h,049h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,078h,020h,095h	; 9b58  UKUI/T.ADACHIx .
	defb 054h,069h,06dh,069h,06eh,067h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh	; 9b68  Timing Control M
	defb 06fh,064h,075h,06ch,065h,003h,020h,090h,048h,02eh,046h,055h,04bh,055h,049h,02fh	; 9b78  odule. .H.FUKUI/
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,02ch,020h,08ah,02dh	; 9b88  T.ADACHI. . , .-
	defb 020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,00dh,020h,08dh,053h,079h	; 9b98   SYSTEM -. . .Sy
	defb 073h,074h,065h,06dh,020h,064h,065h,073h,069h,067h,06eh,003h,020h,090h,048h,02eh	; 9ba8  stem design. .H.
	defb 046h,055h,04bh,055h,049h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07ch,020h	; 9bb8  FUKUI/T.ADACHI|
	defb 091h,049h,06eh,074h,065h,072h,072h,075h,070h,074h,020h,063h,06fh,06eh,074h,072h	; 9bc8  .Interrupt contr
	defb 06fh,06ch,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,002h,020h	; 9bd8  ol. .H.FUKUI. .
	defb 095h,044h,069h,073h,063h,020h,04fh,070h,065h,072h,061h,074h,069h,06eh,067h,020h	; 9be8  .Disc Operating
	defb 053h,079h,073h,074h,065h,06dh,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h	; 9bf8  System. .H.FUKUI
	defb 07fh,020h,07fh,020h,02eh,020h,094h,02dh,020h,052h,045h,041h,04ch,020h,054h,049h	; 9c08  . . . .- REAL TI
	defb 04dh,045h,020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,004h,020h,093h	; 9c18  ME SYSTEM -. . .
	defb 053h,068h,06fh,074h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh,06fh,064h	; 9c28  Shot Control Mod
	defb 075h,06ch,065h,003h,020h,08fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,048h,02eh	; 9c38  ule. .M.OZAWA/H.
	defb 046h,055h,04bh,055h,049h,07ah,020h,094h,048h,069h,074h,020h,044h,065h,072h,065h	; 9c48  FUKUIz .Hit Dere
	defb 063h,074h,069h,06fh,06eh,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,048h	; 9c58  ction Module. .H
	defb 02eh,046h,055h,04bh,055h,049h,07fh,020h,006h,020h,091h,052h,065h,061h,06ch,020h	; 9c68  .FUKUI. . .Real
	defb 054h,069h,06dh,065h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,087h,048h	; 9c78  Time Control. .H
	defb 02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh,020h,02ah,020h,08eh,053h,070h,065h	; 9c88  .FUKUI. . * .Spe
	defb 063h,069h,061h,06ch,020h,054h,068h,061h,06eh,06bh,073h,003h,020h,083h,059h,048h	; 9c98  cial Thanks. .YH
	defb 050h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 9ca8  P. . . . . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,014h,020h,08ch,022h,053h	; 9cb8   . . . . . . ."S
	defb 04fh,055h,04eh,044h,020h,055h,04eh,049h,054h,022h,07fh,020h,05ch,020h,08ch,043h	; 9cc8  OUND UNIT". \ .C
	defb 068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,003h,020h,08ah,049h,02eh	; 9cd8  hief Editor. .I.
	defb 04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h,006h,020h,08eh,053h,06fh,075h	; 9ce8  MIZUTANI. . .Sou
	defb 06eh,064h,020h,050h,06ch,061h,06eh,06eh,069h,06eh,067h,003h,020h,09fh,049h,02eh	; 9cf8  nd Planning. .I.
	defb 04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h	; 9d08  MIZUTANI/M.IKARI
	defb 04bh,04fh,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,06bh,020h,093h	; 9d18  KO/N.GUSHIKENk .
	defb 04dh,075h,073h,069h,063h,061h,06ch,020h,043h,06fh,06dh,070h,06fh,073h,069h,074h	; 9d28  Musical Composit
	defb 069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,047h	; 9d38  ion. .M.IKARIKOG
	defb 020h,09ch,053h,02eh,046h,055h,04bh,041h,04dh,049h,02fh,053h,02eh,04dh,041h,053h	; 9d48   .S.FUKAMI/S.MAS
	defb 055h,044h,041h,02fh,04dh,02eh,053h,049h,052h,041h,04bh,041h,057h,041h,06eh,020h	; 9d58  UDA/M.SIRAKAWAn
	defb 093h,04dh,075h,073h,069h,063h,061h,06ch,020h,041h,072h,072h,061h,06eh,067h,065h	; 9d68  .Musical Arrange
	defb 06dh,065h,06eh,074h,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; 9d78  ment. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,08ch,053h,06fh,075h,06eh	; 9d88  /K.UEHARA. .Soun
	defb 064h,020h,045h,066h,066h,065h,063h,074h,003h,020h,08ah,049h,02eh,04dh,049h,05ah	; 9d98  d Effect. .I.MIZ
	defb 055h,054h,041h,04eh,049h,07eh,020h,095h,053h,06fh,075h,06eh,064h,020h,053h,079h	; 9da8  UTANI~ .Sound Sy
	defb 073h,074h,065h,06dh,020h,050h,06ch,061h,06eh,06eh,069h,06eh,067h,003h,020h,09fh	; 9db8  stem Planning. .
	defb 049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04eh,02eh,047h,055h,053h	; 9dc8  I.MIZUTANI/N.GUS
	defb 048h,049h,04bh,045h,04eh,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,067h	; 9dd8  HIKEN/M.IKARIKOg
	defb 020h,097h,053h,06fh,075h,06eh,064h,020h,053h,079h,073h,074h,065h,06dh,020h,050h	; 9de8   .Sound System P
	defb 072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,095h,049h,02eh,04dh,049h	; 9df8  roduction. .I.MI
	defb 05ah,055h,054h,041h,04eh,049h,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h	; 9e08  ZUTANI/N.GUSHIKE
	defb 04eh,07fh,020h,07fh,020h,01ah,020h,09fh,02dh,020h,044h,049h,047h,049h,054h,049h	; 9e18  N. . . .- DIGITI
	defb 05ah,045h,020h,026h,020h,044h,049h,047h,049h,054h,049h,05ah,045h,020h,053h,055h	; 9e28  ZE & DIGITIZE SU
	defb 050h,050h,04fh,052h,054h,020h,02dh,07fh,020h,00ch,020h,090h,03ch,046h,04fh,052h	; 9e38  PPORT -. . .<FOR
	defb 020h,050h,043h,020h,056h,045h,052h,053h,049h,04fh,04eh,03eh,07fh,020h,00dh,020h	; 9e48   PC VERSION>. .
	defb 08ah,04fh,050h,04eh,020h,045h,064h,069h,074h,06fh,072h,003h,020h,08ah,049h,02eh	; 9e58  .OPN Editor. .I.
	defb 04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h,00bh,020h,089h,04fh,050h,04eh	; 9e68  MIZUTANI. . .OPN
	defb 020h,076h,06fh,069h,063h,065h,003h,020h,09dh,049h,02eh,04dh,049h,05ah,055h,054h	; 9e78   voice. .I.MIZUT
	defb 041h,04eh,049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,053h,02eh	; 9e88  ANI/M.IKARIKO/S.
	defb 046h,055h,04bh,041h,04dh,049h,072h,020h,08eh,050h,072h,06fh,067h,072h,061h,06dh	; 9e98  FUKAMIr .Program
	defb 020h,045h,066h,066h,065h,063h,074h,003h,020h,093h,049h,02eh,04dh,049h,05ah,055h	; 9ea8   Effect. .I.MIZU
	defb 054h,041h,04eh,049h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07dh,020h,08dh	; 9eb8  TANI/T.ADACHI} .
	defb 053h,079h,073h,074h,065h,06dh,020h,045h,066h,066h,065h,063h,074h,003h,020h,08ah	; 9ec8  System Effect. .
	defb 049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h,094h,020h,054h,072h	; 9ed8  I.MIZUTANI. . Tr
	defb 061h,06eh,073h,066h,065h,072h,020h,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh	; 9ee8  ansfer Programin
	defb 067h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h	; 9ef8  g. .I.MIZUTANI.
	defb 009h,020h,08bh,052h,065h,06eh,075h,06dh,062h,065h,072h,069h,06eh,067h,003h,020h	; 9f08  . .Renumbering.
	defb 08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07dh,020h,096h,053h,06fh	; 9f18  .I.MIZUTANI} .So
	defb 075h,06eh,064h,02dh,04ch,061h,062h,065h,06ch,020h,050h,072h,06fh,064h,075h,063h	; 9f28  und-Label Produc
	defb 074h,069h,06fh,06eh,003h,020h,094h,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh	; 9f38  tion. .I.MIZUTAN
	defb 049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,013h,020h,000h,060h,020h	; 9f48  I/M.IKARIKO. .`
	defb 096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h,065h,06ch,020h,04dh,061h,06eh	; 9f58  .Sound-Label Man
	defb 061h,067h,065h,06dh,065h,06eh,074h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h	; 9f68  agement. .I.MIZU
	defb 054h,041h,04eh,049h,07fh,020h,094h,053h,06fh,075h,06eh,064h,020h,053h,070h,065h	; 9f78  TANI. .Sound Spe
	defb 063h,069h,066h,069h,063h,061h,074h,069h,06fh,06eh,073h,003h,020h,094h,04dh,02eh	; 9f88  cifications. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,049h,02eh,04dh,049h,05ah,055h,054h,041h	; 9f98  IKARIKO/I.MIZUTA
	defb 04eh,049h,07dh,020h,08ch,056h,06fh,069h,063h,065h,020h,045h,064h,069h,074h,06fh	; 9fa8  NI} .Voice Edito
	defb 072h,003h,020h,09dh,053h,02eh,054h,041h,053h,041h,04bh,041h,02fh,048h,02eh,053h	; 9fb8  r. .S.TASAKA/H.S
	defb 048h,049h,04bh,041h,04dh,041h,02fh,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh	; 9fc8  HIKAMA/I.MIZUTAN
	defb 049h,07fh,020h,07fh,020h,01ah,020h,091h,03ch,046h,04fh,052h,020h,04dh,053h,058h	; 9fd8  I. . . .<FOR MSX
	defb 020h,056h,045h,052h,053h,049h,04fh,04eh,03eh,07fh,020h,007h,020h,091h,053h,043h	; 9fe8   VERSION>. . .SC
	defb 043h,020h,056h,065h,072h,031h,02eh,031h,020h,045h,064h,069h,074h,06fh,072h,003h	; 9ff8  C Ver1.1 Editor.
	defb 020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,00ch,020h	; a008   .N.GUSHIKEN. .
	defb 088h,053h,043h,043h,020h,057h,061h,076h,065h,003h,020h,09dh,059h,02eh,053h,041h	; a018  .SCC Wave. .Y.SA
	defb 053h,041h,04bh,049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04eh	; a028  SAKI/M.IKARIKO/N
	defb 02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,033h,020h,093h,049h,02eh,04dh,049h	; a038  .GUSHIKEN3 .I.MI
	defb 05ah,055h,054h,041h,04eh,049h,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07ch	; a048  ZUTANI/K.UEHARA|
	defb 020h,08eh,050h,072h,06fh,067h,072h,061h,06dh,020h,045h,066h,066h,065h,063h,074h	; a058   .Program Effect
	defb 003h,020h,09dh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,02fh,04bh,02eh	; a068  . .N.GUSHIKEN/K.
	defb 055h,045h,048h,041h,052h,041h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; a078  UEHARA/M.IKARIKO
	defb 033h,020h,088h,04bh,02eh,04dh,055h,052h,041h,054h,041h,07fh,020h,009h,020h,08dh	; a088  3 .K.MURATA. . .
	defb 053h,079h,073h,074h,065h,06dh,020h,045h,066h,066h,065h,063h,074h,003h,020h,09dh	; a098  System Effect. .
	defb 04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,02fh,04dh,02eh,049h,04bh,041h	; a0a8  N.GUSHIKEN/M.IKA
	defb 052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,075h,020h,08bh	; a0b8  RIKO/K.UEHARAu .
	defb 052h,065h,06eh,075h,06dh,062h,065h,072h,069h,06eh,067h,003h,020h,08ah,04eh,02eh	; a0c8  Renumbering. .N.
	defb 047h,055h,053h,048h,049h,04bh,045h,04eh,07dh,020h,096h,053h,06fh,075h,06eh,064h	; a0d8  GUSHIKEN} .Sound
	defb 02dh,04ch,061h,062h,065h,06ch,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh	; a0e8  -Label Productio
	defb 06eh,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07dh,020h	; a0f8  n. .N.GUSHIKEN}
	defb 096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h,065h,06ch,020h,04dh,061h,06eh	; a108  .Sound-Label Man
	defb 061h,067h,065h,06dh,065h,06eh,074h,003h,020h,094h,04dh,02eh,049h,04bh,041h,052h	; a118  agement. .M.IKAR
	defb 049h,04bh,04fh,02fh,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,075h,020h	; a128  IKO/I.MIZUTANIu
	defb 094h,053h,06fh,075h,06eh,064h,020h,053h,070h,065h,063h,069h,066h,069h,063h,061h	; a138  .Sound Specifica
	defb 074h,069h,06fh,06eh,073h,003h,020h,094h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; a148  tions. .M.IKARIK
	defb 04fh,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,07fh,020h	; a158  O/N.GUSHIKEN. .
	defb 025h,020h,08fh,02dh,020h,04dh,053h,058h,020h,056h,045h,052h,053h,049h,04fh,04eh	; a168  % .- MSX VERSION
	defb 020h,02dh,07fh,020h,00ch,020h,08ch,043h,068h,069h,065h,066h,020h,045h,064h,069h	; a178   -. . .Chief Edi
	defb 074h,06fh,072h,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh	; a188  tor. .N.GUSHIKEN
	defb 07fh,020h,094h,020h,042h,047h,04dh,020h,043h,06fh,06eh,076h,065h,072h,073h,069h	; a198  . . BGM Conversi
	defb 06fh,06eh,020h,044h,061h,074h,061h,046h,020h,08ah,050h,072h,06fh,064h,075h,063h	; a1a8  on DataF .Produc
	defb 074h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; a1b8  tion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,030h,020h,08bh,041h,072h,072h,061h	; a1c8  /K.UEHARA0 .Arra
	defb 06eh,067h,065h,06eh,065h,06eh,074h,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; a1d8  ngenent. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,06fh,020h,09ch,053h	; a1e8  IKO/K.UEHARAo .S
	defb 06fh,075h,06eh,064h,020h,045h,066h,066h,065h,063h,074h,020h,043h,06fh,06eh,076h	; a1f8  ound Effect Conv
	defb 065h,072h,073h,069h,06fh,06eh,020h,044h,061h,074h,061h,046h,020h,08ah,050h,072h	; a208  ersion DataF .Pr
	defb 06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,08ah,049h,02eh,04dh,049h,05ah	; a218  oduction. .I.MIZ
	defb 055h,054h,041h,04eh,049h,046h,020h,09dh,04bh,02eh,055h,045h,048h,041h,052h,041h	; a228  UTANIF .K.UEHARA
	defb 02fh,04bh,02eh,059h,041h,04dh,041h,053h,048h,049h,054h,041h,02fh,053h,02eh,054h	; a238  /K.YAMASHITA/S.T
	defb 041h,053h,041h,04bh,041h,025h,020h,08bh,041h,072h,072h,061h,06eh,067h,065h,06dh	; a248  ASAKA% .Arrangem
	defb 065h,06eh,074h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h	; a258  ent. .I.MIZUTANI
	defb 046h,020h,088h,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,00eh,020h,088h	; a268  F .K.UEHARA. . .
	defb 054h,072h,061h,06eh,073h,066h,065h,072h,003h,020h,08ah,04eh,02eh,047h,055h,053h	; a278  Transfer. .N.GUS
	defb 048h,049h,04bh,045h,04eh,07fh,020h,007h,020h,08dh,050h,06fh,073h,074h,02dh,048h	; a288  HIKEN. . .Post-H
	defb 061h,06eh,064h,06ch,069h,06eh,067h,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h	; a298  andling. .N.GUSH
	defb 049h,04bh,045h,04eh,07fh,020h,008h,020h,08ch,053h,079h,073h,074h,065h,06dh,020h	; a2a8  IKEN. . .System
	defb 064h,065h,062h,075h,067h,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh	; a2b8  debug. .N.GUSHIK
	defb 045h,04eh,07fh,020h,094h,053h,06fh,075h,06eh,064h,020h,056h,061h,06ch,075h,061h	; a2c8  EN. .Sound Valua
	defb 074h,069h,06fh,06eh,020h,054h,065h,061h,06dh,003h,020h,09eh,059h,02eh,053h,041h	; a2d8  tion Team. .Y.SA
	defb 053h,041h,04bh,049h,02fh,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh	; a2e8  SAKI/I.MIZUTANI/
	defb 04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,032h,020h,09eh,04bh,02eh,055h	; a2f8  N.GUSHIKEN2 .K.U
	defb 045h,048h,041h,052h,041h,02fh,04bh,02eh,059h,041h,04dh,041h,053h,048h,049h,054h	; a308  EHARA/K.YAMASHIT
	defb 041h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,032h,020h,09bh,059h,02eh	; a318  A/M.IKARIKO2 .Y.
	defb 04dh,041h,04eh,04eh,04fh,02fh,04dh,02eh,046h,055h,052h,055h,04bh,041h,057h,041h	; a328  MANNO/M.FURUKAWA
	defb 02fh,053h,02eh,046h,055h,04bh,041h,04dh,049h,035h,020h,096h,053h,02eh,053h,041h	; a338  /S.FUKAMI5 .S.SA
	defb 04bh,041h,04dh,04fh,054h,04fh,02fh,054h,02eh,04eh,049h,053h,048h,049h,04bh,041h	; a348  KAMOTO/T.NISHIKA
	defb 057h,041h,07fh,020h,00bh,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh	; a358  WA. . .N.MATSUI/
	defb 048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,07fh,020h,020h,020h,08eh,053h	; a368  H.KOJIMA. .   .S
	defb 070h,065h,063h,069h,061h,06ch,020h,054h,068h,061h,06eh,06bh,073h,003h,020h,08bh	; a378  pecial Thanks. .
	defb 059h,048h,050h,020h,02fh,020h,050h,043h,05fh,038h,038h,045h,020h,08dh,04dh,053h	; a388  YHP / PC_88E .MS
	defb 058h,020h,02fh,020h,052h,053h,020h,032h,033h,032h,043h,043h,020h,08fh,061h,06eh	; a398  X / RS 232CC .an
	defb 064h,020h,059h,02eh,04bh,055h,052h,041h,048h,041h,053h,048h,049h,045h,020h,088h	; a3a8  d Y.KURAHASHIE .
	defb 054h,02eh,053h,045h,04bh,049h,054h,04fh,048h,020h,08ah,053h,02eh,053h,041h,04bh	; a3b8  T.SEKITOH .S.SAK
	defb 041h,04dh,04fh,054h,04fh,046h,020h,094h,054h,02eh,04eh,049h,053h,048h,049h,04bh	; a3c8  AMOTOF .T.NISHIK
	defb 041h,057h,041h,028h,059h,041h,04eh,020h,073h,061h,06eh,029h,07fh,020h,07fh,020h	; a3d8  AWA(YAN san). .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; a3e8  . . . . . . . .
	defb 07fh,020h,07fh,020h,02bh,020h,08eh,022h,050h,041h,043h,04bh,041h,047h,045h,020h	; a3f8  . . + ."PACKAGE
	defb 055h,04eh,049h,054h,022h,07fh,020h,00dh,020h,08ch,043h,068h,069h,065h,066h,020h	; a408  UNIT". . .Chief
	defb 045h,064h,069h,074h,06fh,072h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h	; a418  Editor. .N.MATSU
	defb 049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07dh,020h,08fh,050h,061h,063h	; a428  I/H.KOJIMA} .Pac
	defb 06bh,061h,067h,065h,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,091h,04eh	; a438  kage Concept. .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h	; a448  .MATSUI/H.KOJIMA
	defb 07eh,020h,08eh,050h,061h,063h,06bh,061h,067h,065h,020h,044h,065h,073h,069h,067h	; a458  ~ .Package Desig
	defb 06eh,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,061h,020h,090h	; a468  n. .N.SATOU. a .
	defb 02dh,020h,049h,04ch,04ch,055h,053h,054h,052h,041h,054h,049h,04fh,04eh,020h,02dh	; a478  - ILLUSTRATION -
	defb 07fh,020h,003h,020h,094h,049h,06ch,06ch,075h,073h,074h,072h,061h,074h,069h,06fh	; a488  . . .Illustratio
	defb 06eh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,091h,04eh,02eh,04dh,041h	; a498  n Concept. .N.MA
	defb 054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,08dh	; a4a8  TSUI/H.KOJIMA. .
	defb 020h,049h,06ch,06ch,075h,073h,074h,072h,061h,074h,069h,06fh,06eh,003h,020h,091h	; a4b8   Illustration. .
	defb 04dh,072h,02eh,04bh,041h,049h,044h,041h,020h,028h,020h,066h,072h,065h,065h,020h	; a4c8  Mr.KAIDA ( free
	defb 029h,07fh,020h,07fh,020h,020h,020h,09ch,02dh,020h,050h,041h,043h,04bh,041h,047h	; a4d8  ). .   .- PACKAG
	defb 045h,020h,046h,052h,04fh,04eh,054h,020h,028h,053h,04eh,041h,054h,043h,048h,045h	; a4e8  E FRONT (SNATCHE
	defb 052h,029h,020h,02dh,07fh,020h,003h,020h,090h,044h,065h,073h,069h,067h,06eh,020h	; a4f8  R) -. . .Design
	defb 02fh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,086h,059h,02eh,04fh,048h	; a508  / Concept. .Y.OH
	defb 054h,041h,021h,020h,000h,066h,020h,090h,04dh,06fh,064h,065h,06ch,020h,050h,072h	; a518  TA! .f .Model Pr
	defb 06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,086h,059h,02eh,04fh,048h,054h	; a528  oduction. .Y.OHT
	defb 041h,07fh,020h,011h,020h,087h,053h,075h,070h,070h,06fh,072h,074h,003h,020h,090h	; a538  A. . .Support. .
	defb 04fh,048h,054h,041h,020h,046h,045h,020h,049h,06eh,064h,075h,073h,074h,072h,079h	; a548  OHTA FE Industry
	defb 040h,020h,08eh,054h,045h,054h,053h,055h,048h,049h,04bh,04fh,020h,04fh,048h,054h	; a558  @ .TETSUHIKO OHT
	defb 041h,07fh,020h,00dh,020h,083h,050h,069h,078h,003h,020h,087h,04eh,02eh,053h,041h	; a568  A. . .Pix. .N.SA
	defb 054h,04fh,055h,07fh,020h,07fh,020h,02ch,020h,09bh,02dh,020h,052h,045h,056h,045h	; a578  TOU. . , .- REVE
	defb 052h,053h,045h,020h,053h,049h,044h,045h,020h,04fh,046h,020h,050h,041h,043h,04bh	; a588  RSE SIDE OF PACK
	defb 041h,047h,045h,020h,02dh,07fh,020h,00bh,020h,087h,043h,06fh,06eh,063h,065h,070h	; a598  AGE -. . .Concep
	defb 074h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh	; a5a8  t. .N.MATSUI/H.K
	defb 04fh,04ah,049h,04dh,041h,075h,020h,097h,046h,069h,06ch,06dh,069h,06eh,067h,020h	; a5b8  OJIMAu .Filming
	defb 054h,068h,065h,020h,053h,063h,072h,065h,065h,06eh,020h,053h,068h,06fh,074h,003h	; a5c8  The Screen Shot.
	defb 020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,008h,020h,08fh,044h,065h	; a5d8   .N.SATOU. . .De
	defb 073h,069h,067h,06eh,020h,02fh,020h,04ch,061h,079h,06fh,075h,074h,003h,020h,087h	; a5e8  sign / Layout. .
	defb 04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh,020h,07fh,020h,093h,020h,02dh	; a5f8  N.SATOU. . . . -
	defb 020h,050h,041h,043h,04bh,041h,047h,045h,020h,044h,045h,053h,049h,047h,04eh,020h	; a608   PACKAGE DESIGN
	defb 02dh,07fh,020h,010h,020h,087h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,087h	; a618  -. . .Concept. .
	defb 04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh,020h,02fh,020h,094h,02dh,020h	; a628  N.SATOU. . / .-
	defb 050h,041h,043h,04bh,041h,047h,049h,04eh,047h,020h,026h,020h,053h,045h,041h,04ch	; a638  PACKAGING & SEAL
	defb 020h,02dh,07fh,020h,006h,020h,090h,044h,065h,073h,069h,067h,06eh,020h,02fh,020h	; a648   -. . .Design /
	defb 043h,06fh,06eh,063h,065h,070h,074h,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh	; a658  Concept. .N.SATO
	defb 055h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; a668  U. . . . . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,00dh,020h,08dh,022h,04dh	; a678   . . . . . . ."M
	defb 041h,04eh,055h,041h,04ch,020h,055h,04eh,049h,054h,022h,07fh,020h,00eh,020h,08ch	; a688  ANUAL UNIT". . .
	defb 043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,003h,020h,088h,048h	; a698  Chief Editor. .H
	defb 02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,00ch,020h,08ah,057h,072h,069h,074h	; a6a8  .KOJIMA. . .Writ
	defb 074h,065h,06eh,020h,062h,079h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh	; a6b8  ten by. .H.KOJIM
	defb 041h,07fh,020h,00ah,020h,08ch,049h,06ch,06ch,075h,073h,074h,072h,061h,074h,069h	; a6c8  A. . .Illustrati
	defb 06fh,06eh,003h,020h,092h,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h	; a6d8  on. .T.KINOSHITA
	defb 02fh,059h,02eh,04fh,048h,054h,041h,07ch,020h,08fh,043h,06fh,06dh,069h,063h,028h	; a6e8  /Y.OHTA| .Comic(
	defb 073h,06eh,061h,074h,063h,068h,065h,072h,029h,003h,020h,08bh,054h,02eh,04bh,049h	; a6f8  snatcher). .T.KI
	defb 04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,008h,020h,08bh,053h,063h,072h,065h	; a708  NOSHITA. . .Scre
	defb 065h,06eh,020h,053h,068h,06fh,074h,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh	; a718  en Shot. .N.SATO
	defb 055h,07fh,020h,009h,020h,08eh,04dh,061h,06eh,075h,061h,06ch,020h,043h,06fh,06eh	; a728  U. . .Manual Con
	defb 063h,065h,070h,074h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh	; a738  cept. .N.MATSUI/
	defb 048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,08dh,04dh,061h,06eh,075h,061h	; a748  H.KOJIMA. .Manua
	defb 06ch,020h,044h,065h,073h,069h,067h,06eh,003h,020h,087h,04eh,02eh,053h,041h,054h	; a758  l Design. .N.SAT
	defb 04fh,055h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; a768  OU. . . . . . .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,00ch,020h,091h,022h	; a778  . . . . . . . ."
	defb 042h,047h,04dh,020h,04fh,046h,020h,053h,04eh,041h,054h,043h,048h,045h,052h,022h	; a788  BGM OF SNATCHER"
	defb 07fh,020h,07fh,020h,034h,020h,08bh,022h,054h,045h,041h,04dh,020h,04ch,04fh,047h	; a798  . . 4 ."TEAM LOG
	defb 04fh,022h,043h,020h,090h,028h,053h,06ch,061h,076h,065h,020h,074h,06fh,020h,04dh	; a7a8  O"C .(Slave to M
	defb 045h,054h,041h,04ch,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; a7b8  ETAL). .Composit
	defb 069h,06fh,06eh,003h,020h,08ah,04dh,02eh,053h,049h,052h,041h,04bh,041h,057h,041h	; a7c8  ion. .M.SIRAKAWA
	defb 039h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; a7d8  9 .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; a7e8  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,057h,020h,08fh,022h,050h,052h,04fh,04ch,04fh,047h,055h,045h	; a7f8  RA. W ."PROLOGUE
	defb 020h,044h,045h,04dh,04fh,022h,03eh,020h,095h,028h,042h,069h,06fh,020h,048h,061h	; a808   DEMO"> .(Bio Ha
	defb 07ah,061h,072h,064h,05fh,053h,06eh,061h,074h,063h,068h,065h,072h,029h,038h,020h	; a818  zard_Snatcher)8
	defb 08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh	; a828  .Composition. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h	; a838  .IKARIKO: .Conve
	defb 072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; a848  rsion. .M.IKARIK
	defb 04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,065h,020h,000h,06fh,020h,092h	; a858  O/K.UEHARAe .o .
	defb 022h,054h,048h,045h,04dh,045h,020h,04fh,046h,020h,04fh,050h,045h,04eh,049h,04eh	; a868  "THEME OF OPENIN
	defb 047h,022h,039h,020h,09bh,028h,054h,077h,069h,06ch,069h,067h,068h,074h,020h,06fh	; a878  G"9 .(Twilight o
	defb 066h,020h,04eh,065h,06fh,020h,04bh,06fh,062h,065h,020h,043h,069h,074h,079h,029h	; a888  f Neo Kobe City)
	defb 036h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; a898  6 .Composition.
	defb 088h,053h,02eh,046h,055h,04bh,041h,04dh,049h,03bh,020h,08ah,043h,06fh,06eh,076h	; a8a8  .S.FUKAMI. .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; a8b8  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08dh	; a8c8  KO/K.UEHARA. W .
	defb 022h,054h,049h,054h,04ch,045h,020h,054h,045h,04ch,04fh,050h,022h,043h,020h,08dh	; a8d8  "TITLE TELOP"C .
	defb 028h,045h,076h,069h,06ch,020h,052h,069h,070h,070h,06ch,065h,029h,03dh,020h,08bh	; a8e8  (Evil Ripple)= .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh	; a8f8  Composition. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h	; a908  IKARIKO: .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; a918  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,090h,022h,053h	; a928  /K.UEHARA. V ."S
	defb 04eh,041h,054h,043h,048h,045h,052h,020h,054h,049h,054h,04ch,045h,022h,043h,020h	; a938  NATCHER TITLE"C
	defb 08ah,028h,053h,071h,075h,065h,061h,06bh,021h,021h,029h,03eh,020h,08bh,043h,06fh	; a948  .(Squeak!!)> .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,094h,049h,02eh,04dh,049h	; a958  mposition. .I.MI
	defb 05ah,055h,054h,041h,04eh,049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; a968  ZUTANI/M.IKARIKO
	defb 02fh,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; a978  / .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; a988  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,053h,020h,095h,022h,054h,048h,045h,04dh,045h,020h,04fh,046h	; a998  RA. S ."THEME OF
	defb 020h,04dh,045h,054h,041h,04ch,020h,047h,045h,041h,052h,022h,03eh,020h,08fh,028h	; a9a8   METAL GEAR"> .(
	defb 054h,068h,065h,06dh,065h,020h,06fh,066h,020h,054h,041h,052h,041h,029h,03ch,020h	; a9b8  Theme of TARA)<
	defb 08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h,04dh	; a9c8  .Composition. .M
	defb 02eh,041h,044h,041h,043h,048h,049h,03bh,020h,08ah,043h,06fh,06eh,076h,065h,072h	; a9d8  .ADACHI. .Conver
	defb 073h,069h,06fh,06eh,003h,020h,093h,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh	; a9e8  sion. .I.MIZUTAN
	defb 049h,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,02ah,020h,0a7h,02dh,020h,072h	; a9f8  I/K.UEHARA* .- r
	defb 065h,06dh,069h,078h,020h,066h,072h,06fh,06dh,020h,022h,04dh,045h,054h,041h,04ch	; aa08  emix from "METAL
	defb 020h,047h,045h,041h,052h,022h,020h,052h,043h,05fh,037h,035h,030h,020h,031h,039h	; aa18   GEAR" RC_750 19
	defb 038h,037h,020h,02dh,07fh,020h,004h,020h,08fh,022h,050h,055h,052h,053h,055h,045h	; aa28  87 -. . ."PURSUE
	defb 052h,020h,050h,041h,052h,054h,031h,022h,03fh,020h,092h,028h,043h,072h,065h,065h	; aa38  R PART1"? .(Cree
	defb 070h,069h,06eh,067h,020h,053h,069h,06ch,065h,06eh,063h,065h,029h,03bh,020h,08bh	; aa48  ping Silence). .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh	; aa58  Composition. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h	; aa68  IKARIKO: .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; aa78  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h,050h	; aa88  /K.UEHARA. V ."P
	defb 055h,052h,053h,055h,045h,052h,020h,050h,041h,052h,054h,032h,022h,041h,020h,08fh	; aa98  URSUER PART2"A .
	defb 028h,043h,072h,069h,06dh,069h,06eh,061h,06ch,020h,04fh,06dh,065h,06eh,029h,03ch	; aaa8  (Criminal Omen)<
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h	; aab8   .Composition. .
	defb 053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h,08ah,043h,06fh,06eh,076h,065h	; aac8  S.MASUDA. .Conve
	defb 072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; aad8  rsion. .M.IKARIK
	defb 04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h	; aae8  O/K.UEHARA. V ."
	defb 050h,055h,052h,053h,055h,045h,052h,020h,050h,041h,052h,054h,033h,022h,03eh,020h	; aaf8  PURSUER PART3">
	defb 095h,028h,050h,06ch,065h,061h,073h,075h,072h,065h,020h,06fh,066h,020h,054h,065h	; ab08  .(Pleasure of Te
	defb 06eh,073h,069h,06fh,06eh,029h,039h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h	; ab18  nsion)9 .Composi
	defb 074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; ab28  tion. .M.IKARIKO
	defb 03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; ab38  : .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; ab48  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,056h,020h,08fh,022h,050h,055h,052h,053h,055h,045h,052h,020h	; ab58  RA. V ."PURSUER
	defb 050h,041h,052h,054h,034h,022h,041h,020h,090h,028h,045h,06eh,064h,06ch,065h,073h	; ab68  PART4"A .(Endles
	defb 073h,020h,050h,075h,072h,073h,075h,065h,029h,03bh,020h,08bh,043h,06fh,06dh,070h	; ab78  s Pursue). .Comp
	defb 06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h	; ab88  osition. .M.IKAR
	defb 049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh	; ab98  IKO: .Conversion
	defb 003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h	; aba8  . .M.IKARIKO/K.U
	defb 045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h,050h,055h,052h,053h,055h	; abb8  EHARA. V ."PURSU
	defb 045h,052h,020h,050h,041h,052h,054h,035h,022h,03fh,020h,095h,028h,046h,06fh,06ch	; abc8  ER PART5"? .(Fol
	defb 06ch,06fh,077h,020h,075h,070h,020h,054h,068h,065h,020h,053h,063h,065h,06eh,074h	; abd8  low up The Scent
	defb 029h,038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h	; abe8  )8 .Composition.
	defb 020h,088h,053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h,08ah,043h,06fh,06eh	; abf8   .S.MASUDA. .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; ac08  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h	; ac18  IKO/K.UEHARA. V
	defb 08fh,022h,04bh,041h,054h,052h,049h,04eh,045h,020h,050h,041h,052h,054h,031h,022h	; ac28  ."KATRINE PART1"
	defb 041h,020h,08fh,028h,049h,06eh,06eh,06fh,063h,065h,06eh,074h,020h,047h,069h,072h	; ac38  A .(Innocent Gir
	defb 06ch,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh	; ac48  l)< .Composition
	defb 003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h	; ac58  . .M.IKARIKO: .C
	defb 06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh	; ac68  onversion. .M.IK
	defb 041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h	; ac78  ARIKO/K.UEHARA.
	defb 056h,020h,08fh,022h,04bh,041h,054h,052h,049h,04eh,045h,020h,050h,041h,052h,054h	; ac88  V ."KATRINE PART
	defb 032h,022h,03fh,020h,092h,028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,06bh	; ac98  2"? .(Theme of k
	defb 061h,074h,072h,069h,06eh,065h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h	; aca8  atrine). .Compos
	defb 069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; acb8  ition. .M.IKARIK
	defb 04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h	; acc8  O: .Conversion.
	defb 092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h	; acd8  .M.IKARIKO/K.UEH
	defb 041h,052h,041h,07fh,020h,058h,020h,08eh,022h,057h,052h,04fh,04eh,047h,020h,041h	; ace8  ARA. X ."WRONG A
	defb 04eh,053h,057h,045h,052h,022h,045h,020h,086h,028h,041h,078h,069h,061h,029h,040h	; acf8  NSWER"E .(Axia)@
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h	; ad08   .Composition. .
	defb 053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h,08ah,043h,06fh,06eh,076h,065h	; ad18  S.MASUDA. .Conve
	defb 072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; ad28  rsion. .M.IKARIK
	defb 04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,058h,020h,08bh,022h	; ad38  O/K.UEHARA. X ."
	defb 042h,041h,054h,048h,020h,052h,04fh,04fh,04dh,022h,043h,020h,090h,028h,056h,069h	; ad48  BATH ROOM"C .(Vi
	defb 072h,075h,06ch,065h,06eh,074h,020h,053h,06dh,069h,06ch,065h,029h,03bh,020h,08bh	; ad58  rulent Smile). .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh	; ad68  Composition. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h	; ad78  IKARIKO: .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; ad88  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08eh,022h,04ah	; ad98  /K.UEHARA. W ."J
	defb 04fh,059h,020h,044h,049h,056h,049h,053h,049h,04fh,04eh,022h,041h,020h,090h,028h	; ada8  OY DIVISION"A .(
	defb 044h,065h,063h,061h,064h,061h,06eh,063h,065h,020h,042h,065h,061h,074h,029h,03bh	; adb8  Decadance Beat).
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h	; adc8   .Composition. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h	; add8  M.IKARIKO: .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; ade8  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,05ah,020h,087h	; adf8  KO/K.UEHARA. Z .
	defb 022h,04ah,041h,049h,04dh,045h,022h,045h,020h,090h,028h,054h,068h,065h,06dh,065h	; ae08  "JAIME"E .(Theme
	defb 020h,06fh,066h,020h,04ah,041h,049h,04dh,045h,029h,03bh,020h,08bh,043h,06fh,06dh	; ae18   of JAIME). .Com
	defb 070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h	; ae28  position. .M.SHI
	defb 052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h	; ae38  RAKAWA8 .Convers
	defb 069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh	; ae48  ion. .M.IKARIKO/
	defb 04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08dh,022h,04ah,049h	; ae58  K.UEHARA. W ."JI
	defb 04eh,047h,04ch,045h,020h,042h,045h,04ch,04ch,022h,040h,020h,092h,028h,04ah,069h	; ae68  NGLE BELL"@ .(Ji
	defb 06eh,067h,06ch,065h,020h,062h,065h,06ch,06ch,020h,032h,030h,034h,032h,029h,03bh	; ae78  ngle bell 2042).
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08ah	; ae88   .Composition. .
	defb 050h,045h,041h,052h,020h,050h,04fh,049h,04eh,054h,039h,020h,08ah,043h,06fh,06eh	; ae98  PEAR POINT9 .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,09eh,04dh,02eh,049h,04bh,041h,052h	; aea8  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,02fh,04dh,02eh,053h	; aeb8  IKO/K.UEHARA/M.S
	defb 048h,049h,052h,041h,04bh,041h,057h,041h,07fh,020h,04ah,020h,08fh,022h,04fh,055h	; aec8  HIRAKAWA. J ."OU
	defb 054h,045h,052h,020h,048h,045h,041h,056h,045h,04eh,031h,022h,03eh,020h,096h,028h	; aed8  TER HEAVEN1"> .(
	defb 054h,068h,065h,020h,045h,06eh,074h,072h,061h,06eh,063h,065h,020h,074h,06fh,020h	; aee8  The Entrance to
	defb 048h,065h,06ch,06ch,029h,038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; aef8  Hell)8 .Composit
	defb 069h,06fh,06eh,003h,020h,088h,053h,02eh,046h,055h,04bh,041h,04dh,049h,01fh,020h	; af08  ion. .S.FUKAMI.
	defb 000h,01ch,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h	; af18  .. .Conversion.
	defb 092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h	; af28  .M.IKARIKO/K.UEH
	defb 041h,052h,041h,07fh,020h,056h,020h,08fh,022h,04fh,055h,054h,045h,052h,020h,048h	; af38  ARA. V ."OUTER H
	defb 045h,041h,056h,045h,04eh,032h,022h,040h,020h,091h,028h,054h,068h,065h,06dh,065h	; af48  EAVEN2"@ .(Theme
	defb 020h,06fh,066h,020h,049h,05ah,041h,042h,045h,04ch,029h,03bh,020h,08bh,043h,06fh	; af58   of IZABEL). .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h	; af68  mposition. .M.SH
	defb 049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h	; af78  IRAKAWA8 .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; af88  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08dh,022h,054h	; af98  /K.UEHARA. W ."T
	defb 049h,054h,04ch,045h,020h,050h,041h,052h,054h,031h,022h,041h,020h,091h,028h,054h	; afa8  ITLE PART1"A .(T
	defb 068h,065h,06dh,065h,020h,06fh,066h,020h,04ah,055h,04eh,04bh,045h,052h,029h,03bh	; afb8  heme of JUNKER).
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh	; afc8   .Composition. .
	defb 04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh	; afd8  M.SHIRAKAWA8 .Co
	defb 06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h	; afe8  nversion. .M.IKA
	defb 052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h	; aff8  RIKO/K.UEHARA. W
	defb 020h,08dh,022h,054h,049h,054h,04ch,045h,020h,050h,041h,052h,054h,032h,022h,041h	; b008   ."TITLE PART2"A
	defb 020h,091h,028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,052h,041h,04eh,044h	; b018   .(Theme of RAND
	defb 041h,04dh,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; b028  AM). .Compositio
	defb 06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h	; b038  n. .M.SHIRAKAWA8
	defb 020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh	; b048   .Conversion. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h	; b058  .IKARIKO/K.UEHAR
	defb 041h,07fh,020h,057h,020h,08dh,022h,054h,049h,054h,04ch,045h,020h,050h,041h,052h	; b068  A. W ."TITLE PAR
	defb 054h,033h,022h,041h,020h,090h,028h,046h,061h,064h,065h,064h,020h,04dh,065h,06dh	; b078  T3"A .(Faded Mem
	defb 06fh,072h,069h,065h,073h,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h	; b088  ories)< .Composi
	defb 074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h	; b098  tion. .M.SHIRAKA
	defb 057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h	; b0a8  WA8 .Conversion.
	defb 020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h	; b0b8   .M.IKARIKO/K.UE
	defb 048h,041h,052h,041h,07fh,020h,057h,020h,08dh,022h,054h,049h,054h,04ch,045h,020h	; b0c8  HARA. W ."TITLE
	defb 050h,041h,052h,054h,035h,022h,042h,020h,08fh,028h,050h,065h,061h,063h,065h,020h	; b0d8  PART5"B .(Peace
	defb 06fh,066h,020h,04dh,069h,06eh,064h,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh	; b0e8  of Mind)< .Compo
	defb 073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h	; b0f8  sition. .M.SHIRA
	defb 04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh	; b108  KAWA8 .Conversio
	defb 06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh	; b118  n. .M.IKARIKO/K.
	defb 055h,045h,048h,041h,052h,041h,07fh,020h,055h,020h,092h,022h,042h,04ch,04fh,057h	; b128  UEHARA. U ."BLOW
	defb 020h,055h,050h,020h,054h,052h,049h,043h,059h,043h,04ch,045h,022h,07fh,020h,00bh	; b138   UP TRICYCLE". .
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h	; b148   .Composition. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h	; b158  M.IKARIKO: .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; b168  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,090h	; b178  KO/K.UEHARA. V .
	defb 022h,04dh,04fh,052h,054h,055h,041h,052h,059h,020h,050h,041h,052h,054h,031h,022h	; b188  "MORTUARY PART1"
	defb 045h,020h,086h,028h,04dh,06fh,072h,067h,029h,040h,020h,08bh,043h,06fh,06dh,070h	; b198  E .(Morg)@ .Comp
	defb 06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h	; b1a8  osition. .M.IKAR
	defb 049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh	; b1b8  IKO: .Conversion
	defb 003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h	; b1c8  . .M.IKARIKO/K.U
	defb 045h,048h,041h,052h,041h,07fh,020h,07fh,020h,029h,020h,08dh,022h,052h,045h,053h	; b1d8  EHARA. . ) ."RES
	defb 054h,04fh,052h,041h,054h,049h,04fh,04eh,022h,07fh,020h,00dh,020h,08bh,043h,06fh	; b1e8  TORATION". . .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh	; b1f8  mposition. .M.IK
	defb 041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h	; b208  ARIKO: .Conversi
	defb 06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh	; b218  on. .M.IKARIKO/K
	defb 02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,090h,022h,047h,04fh,04fh	; b228  .UEHARA. V ."GOO
	defb 044h,042h,059h,045h,020h,052h,041h,04eh,044h,041h,04dh,022h,040h,020h,091h,028h	; b238  DBYE RANDAM"@ .(
	defb 045h,074h,065h,072h,06eh,061h,06ch,020h,050h,072h,06fh,06dh,069h,073h,065h,029h	; b248  Eternal Promise)
	defb 03ah,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; b258  : .Composition.
	defb 088h,053h,02eh,046h,055h,04bh,041h,04dh,049h,03bh,020h,08ah,043h,06fh,06eh,076h	; b268  .S.FUKAMI. .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; b278  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,059h,020h,089h	; b288  KO/K.UEHARA. Y .
	defb 022h,052h,045h,051h,055h,049h,045h,04dh,022h,046h,020h,08bh,028h,046h,06fh,072h	; b298  "REQUIEM"F .(For
	defb 020h,048h,061h,072h,072h,079h,029h,03eh,020h,08bh,043h,06fh,06dh,070h,06fh,073h	; b2a8   Harry)> .Compos
	defb 069h,074h,069h,06fh,06eh,003h,020h,088h,053h,02eh,046h,055h,04bh,041h,04dh,049h	; b2b8  ition. .S.FUKAMI
	defb 03bh,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; b2c8  . .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; b2d8  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,057h,020h,08eh,022h,053h,045h,041h,052h,043h,048h,020h,04ch	; b2e8  RA. W ."SEARCH L
	defb 049h,047h,048h,054h,022h,03fh,020h,093h,028h,053h,070h,072h,065h,061h,064h,069h	; b2f8  IGHT"? .(Spreadi
	defb 06eh,067h,020h,044h,069h,065h,068h,061h,072h,064h,029h,03ah,020h,08bh,043h,06fh	; b308  ng Diehard): .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh	; b318  mposition. .M.IK
	defb 041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h	; b328  ARIKO: .Conversi
	defb 06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh	; b338  on. .M.IKARIKO/K
	defb 02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,090h,022h,054h,052h,041h	; b348  .UEHARA. V ."TRA
	defb 04eh,053h,046h,04fh,052h,04dh,020h,052h,049h,053h,041h,022h,040h,020h,08fh,028h	; b358  NSFORM RISA"@ .(
	defb 056h,069h,072h,074h,075h,061h,06ch,020h,049h,06dh,061h,067h,065h,029h,03ch,020h	; b368  Virtual Image)<
	defb 08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h,053h	; b378  .Composition. .S
	defb 02eh,04dh,041h,053h,055h,044h,041h,03bh,020h,08ah,043h,06fh,06eh,076h,065h,072h	; b388  .MASUDA. .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; b398  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,059h,020h,088h,022h,041h	; b3a8  /K.UEHARA. Y ."A
	defb 043h,054h,049h,04fh,04eh,022h,03ch,020h,08dh,028h,044h,061h,06eh,067h,065h,072h	; b3b8  CTION"< .(Danger
	defb 020h,044h,061h,06eh,063h,065h,003h,02eh,094h,061h,06eh,064h,020h,04ah,075h,073h	; b3c8   Dance...and Jus
	defb 074h,069h,063h,065h,020h,066h,06fh,072h,020h,061h,06ch,06ch,029h,030h,020h,08bh	; b3d8  tice for all)0 .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh	; b3e8  Composition. .M.
	defb 053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h	; b3f8  SHIRAKAWA8 .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; b408  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,059h,020h,08ah	; b418  KO/K.UEHARA. Y .
	defb 022h,045h,050h,049h,052h,04fh,047h,055h,045h,022h,043h,020h,090h,028h,042h,065h	; b428  "EPIROGUE"C .(Be
	defb 079h,06fh,06eh,064h,020h,053h,06fh,072h,072h,06fh,077h,073h,029h,03bh,020h,08bh	; b438  yond Sorrows). .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh	; b448  Composition. .M.
	defb 053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h	; b458  SHIRAKAWA8 .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; b468  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,059h,020h,089h	; b478  KO/K.UEHARA. Y .
	defb 022h,043h,052h,045h,044h,049h,054h,053h,022h,07fh,020h,010h,020h,08bh,043h,06fh	; b488  "CREDITS". . .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh	; b498  mposition. .M.IK
	defb 041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h	; b4a8  ARIKO: .Conversi
	defb 06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh	; b4b8  on. .M.IKARIKO/K
	defb 02eh,055h,045h,048h,041h,052h,041h,07fh,020h,058h,020h,08bh,022h,047h,041h,04dh	; b4c8  .UEHARA. X ."GAM
	defb 045h,020h,04fh,056h,045h,052h,022h,040h,020h,096h,028h,04ch,061h,06dh,065h,06eh	; b4d8  E OVER"@ .(Lamen
	defb 074h,020h,066h,06fh,072h,020h,054h,068h,065h,020h,044h,065h,061h,074h,068h,029h	; b4e8  t for The Death)
	defb 038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; b4f8  8 .Composition.
	defb 089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh	; b508  .M.IKARIKO: .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; b518  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,07fh,020h	; b528  IKO/K.UEHARA. .
	defb 029h,020h,08ah,022h,045h,04eh,044h,049h,04eh,047h,020h,031h,022h,03ah,020h,0a5h	; b538  ) ."ENDING 1": .
	defb 028h,04dh,061h,073h,074h,065h,072h,020h,06fh,066h,020h,050h,075h,070h,070h,065h	; b548  (Master of Puppe
	defb 074h,073h,020h,041h,06dh,06fh,06eh,067h,020h,054h,068h,065h,020h,044h,069h,073h	; b558  ts Among The Dis
	defb 065h,061h,073h,065h,029h,030h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; b568  ease)0 .Composit
	defb 069h,06fh,06eh,003h,020h,087h,04dh,02eh,049h,05ah,055h,04dh,049h,03ch,020h,08ah	; b578  ion. .M.IZUMI< .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; b588  Conversion. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,015h	; b598  KARIKO/K.UEHARA.
	defb 020h,000h,07fh,020h,07fh,020h,011h,020h,091h,022h,054h,048h,045h,04dh,045h,020h	; b5a8   .. . . ."THEME
	defb 04fh,046h,020h,045h,04eh,044h,049h,04eh,047h,022h,02fh,020h,0b6h,028h,057h,065h	; b5b8  OF ENDING"/ .(We
	defb 020h,048h,061h,076h,065h,020h,074h,06fh,020h,053h,074h,072h,075h,067h,067h,06ch	; b5c8   Have to Struggl
	defb 065h,020h,066h,06fh,072h,020h,04fh,075h,072h,020h,046h,075h,074h,075h,072h,065h	; b5d8  e for Our Future
	defb 020h,041h,067h,061h,069h,06eh,073h,074h,020h,04fh,075h,072h,020h,044h,06fh,075h	; b5e8   Against Our Dou
	defb 062h,074h,029h,026h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; b5f8  bt)& .Compositio
	defb 06eh,003h,020h,087h,04dh,02eh,049h,05ah,055h,04dh,049h,03ch,020h,08ah,043h,06fh	; b608  n. .M.IZUMI< .Co
	defb 06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h	; b618  nversion. .M.IKA
	defb 052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h	; b628  RIKO/K.UEHARA. V
	defb 020h,086h,04eh,061h,06dh,069h,06eh,067h,003h,020h,091h,04eh,02eh,04dh,041h,054h	; b638   .Naming. .N.MAT
	defb 053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,04eh,020h	; b648  SUI/H.KOJIMA. N
	defb 0a5h,061h,06ch,06ch,020h,073h,06fh,06eh,067h,073h,020h,070h,075h,062h,06ch,069h	; b658  .all songs publi
	defb 073h,068h,065h,064h,020h,062h,079h,020h,022h,054h,048h,045h,020h,053h,04eh,041h	; b668  shed by "THE SNA
	defb 054h,043h,048h,045h,052h,022h,02eh,020h,09fh,065h,078h,063h,070h,074h,022h,04dh	; b678  TCHER". .excpt"M
	defb 045h,054h,041h,04ch,020h,047h,045h,041h,052h,022h,02ch,022h,04ah,049h,04eh,047h	; b688  ETAL GEAR","JING
	defb 04ch,045h,020h,042h,045h,04ch,04ch,022h,034h,020h,098h,073h,074h,075h,064h,069h	; b698  LE BELL"4 .studi
	defb 06fh,020h,022h,053h,04fh,055h,04eh,044h,020h,04ch,041h,042h,04fh,022h,020h,031h	; b6a8  o "SOUND LABO" 1
	defb 039h,038h,038h,07fh,020h,07fh,020h,07fh,020h,04ch,020h,092h,02dh,020h,073h,070h	; b6b8  988. . . L .- sp
	defb 065h,063h,069h,061h,06ch,020h,074h,068h,061h,06eh,06bh,073h,020h,02dh,07fh,020h	; b6c8  ecial thanks -.
	defb 019h,020h,085h,041h,053h,043h,049h,049h,04bh,020h,083h,04eh,045h,043h,04dh,020h	; b6d8  . .ASCIIK .NECM
	defb 089h,050h,041h,04eh,041h,053h,04fh,04eh,049h,043h,047h,020h,085h,053h,041h,04eh	; b6e8  .PANASONICG .SAN
	defb 059h,04fh,04bh,020h,086h,053h,045h,049h,044h,045h,04eh,04ah,020h,084h,053h,04fh	; b6f8  YOK .SEIDENJ .SO
	defb 04eh,059h,07fh,020h,07fh,020h,07fh,020h,09eh,020h,064h,069h,06eh,061h,06dh,069h	; b708  NY. . . . dinami
	defb 063h,020h,073h,074h,065h,072h,065h,06fh,020h,073h,06fh,072h,072h,06fh,075h,06eh	; b718  c stereo sorroun
	defb 064h,020h,073h,06fh,075h,06eh,064h,039h,020h,090h,063h,06fh,06ch,06fh,072h,020h	; b728  d sound9 .color
	defb 062h,079h,020h,020h,06bh,06fh,06eh,061h,06dh,069h,039h,020h,09eh,076h,069h,064h	; b738  by  konami9 .vid
	defb 065h,06fh,020h,065h,071h,075h,069h,070h,06dh,065h,06eh,074h,020h,06bh,06fh,06eh	; b748  eo equipment kon
	defb 061h,06dh,069h,020h,04ah,050h,04eh,020h,06ch,074h,064h,07fh,020h,07fh,020h,07fh	; b758  ami JPN ltd. . .
	defb 020h,07fh,020h,07fh,020h,03fh,020h,08dh,043h,020h,031h,039h,038h,038h,020h,04bh	; b768   . . ? .C 1988 K
	defb 04fh,04eh,041h,04dh,049h,040h,020h,092h,061h,06ch,06ch,020h,072h,069h,067h,068h	; b778  ONAMI@ .all righ
	defb 074h,020h,072h,065h,073h,065h,072h,076h,065h,064h,07fh,020h,00eh,020h,095h,04bh	; b788  t reserved. . .K
	defb 04fh,04eh,041h,04dh,049h,020h,052h,020h,067h,061h,06dh,065h,020h,072h,065h,06ch	; b798  ONAMI R game rel
	defb 065h,061h,073h,065h,036h,020h,09fh,050h,072h,065h,073h,065h,06eh,074h,065h,064h	; b7a8  ease6 .Presented
	defb 020h,062h,079h,020h,054h,065h,061h,06dh,020h,022h,04dh,045h,054h,041h,04ch,020h	; b7b8   by Team "METAL
	defb 053h,04ch,041h,056h,045h,022h,07fh,020h,059h,020h,092h,02dh,020h,020h,053h,065h	; b7c8  SLAVE". Y .-  Se
	defb 065h,020h,059h,06fh,075h,020h,04eh,065h,078h,074h,020h,020h,02dh,07fh,020h,07fh	; b7d8  e You Next  -. .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,016h,020h,000h,050h,020h	; b7e8   . . . . . . .P
	defb 050h,020h,000h,000h,000h,0ffh,0ffh,000h	; b7f8  P ......
