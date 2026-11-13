; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f0D (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x878d  (1933 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CARGA DE MUSICAS: la lista de palabras de (HL), hasta 0x0000 o 0xFFFF =====
; ----------------------------------------------------------------------
carga_musicas:		; lee del fichero 3E (+disco) las musicas de la lista (0x8068 cabecera, 0x80A3 datos) a partir de 0xA520
	ld (0a004h),a		;8000
	push hl			;8003
	call L_80BE		;8004
	call L_80D6		;8007
	pop hl			;800a
L_800B:
	call 0c2b0h		;800b
	call 041e3h		;800e
	call 0c27fh		;8011
	ld a,d			;8014
	or e			;8015
	jr z,L_800B		;8016
	ld a,d			;8018
	inc a			;8019
	jr z,L_8023		;801a
	push hl			;801c
	call L_80E3		;801d
	pop hl			;8020
	jr L_800B		;8021
L_8023:
	push hl			;8023
	ld hl,0a520h		;8024
	ld (0a001h),hl		;8027
	call L_812D		;802a
	call L_8180		;802d
	ld iy,0a0e0h		;8030
L_8034:
	bit 0,(iy+000h)		;8034
	jr z,L_8050		;8038
	call L_81E7		;803a
	jp nc,L_80B9		;803d
	ld l,(iy+002h)		;8040
	ld h,(iy+003h)		;8043
	call L_8052		;8046
	ld de,00004h		;8049
	add iy,de		;804c
	jr L_8034		;804e
L_8050:
	pop hl			;8050
	ret			;8051
L_8052:
	push iy		;8052
	push ix		;8054
	ld a,03eh		;8056
	call 0c2b0h		;8058
	call 044f8h		;805b
	call 0c27fh		;805e
	ld de,0d200h		;8061
	ld bc,00002h		;8064
	push hl			;8067
	call 0c36ah		;8068
	ld bc,(0d200h)		;806b
	call L_80AB		;806f
	pop hl			;8072
	set 0,(ix+000h)		;8073
	res 1,(ix+000h)		;8077
	push hl			;807b
	ld hl,(0a001h)		;807c
	ld (ix+004h),l		;807f
	ld (ix+005h),h		;8082
	add hl,bc			;8085
	ld (0a001h),hl		;8086
	pop hl			;8089
	ld (ix+006h),c		;808a
	ld (ix+007h),b		;808d
	ld (ix+002h),l		;8090
	ld (ix+003h),h		;8093
	inc hl			;8096
	inc hl			;8097
	ld a,03eh		;8098
	call 0c2b0h		;809a
	call 044f8h		;809d
	call 0c27fh		;80a0
	call 0c36ah		;80a3
	pop ix		;80a6
	pop iy		;80a8
	ret			;80aa
L_80AB:
	ld de,(0a001h)		;80ab
	ld hl,0be00h		;80af
	and a			;80b2
	sbc hl,de		;80b3
	and a			;80b5
	sbc hl,bc		;80b6
	ret nc			;80b8
L_80B9:
	ld a,001h		;80b9
	jp 0c26ch		;80bb
L_80BE:
	call L_81F7		;80be
L_80C1:
	ld a,(hl)			;80c1
	and 004h		;80c2
	ld (hl),a			;80c4
	add hl,de			;80c5
	djnz L_80C1		;80c6
	ld hl,0a0e0h		;80c8
	ld de,00004h		;80cb
	ld b,010h		;80ce
L_80D0:
	ld (hl),000h		;80d0
	add hl,de			;80d2
	djnz L_80D0		;80d3
	ret			;80d5
L_80D6:
	call L_81F7		;80d6
L_80D9:
	bit 2,(hl)		;80d9
	jr z,L_80DF		;80db
	set 0,(hl)		;80dd
L_80DF:
	add hl,de			;80df
	djnz L_80D9		;80e0
	ret			;80e2
L_80E3:
	ex de,hl			;80e3
	ld ix,0a040h		;80e4
	call L_81FA		;80e8
L_80EB:
	ld a,(0a004h)		;80eb
	cp (ix+001h)		;80ee
	jr nz,L_80FF		;80f1
	ld a,(ix+002h)		;80f3
	cp l			;80f6
	jr nz,L_80FF		;80f7
	ld a,(ix+003h)		;80f9
	cp h			;80fc
	jr z,L_8128		;80fd
L_80FF:
	add ix,de		;80ff
	djnz L_80EB		;8101
	ld iy,0a0e0h		;8103
	ld de,00004h		;8107
	ld b,010h		;810a
L_810C:
	bit 0,(iy+000h)		;810c
	jr z,L_8117		;8110
	add iy,de		;8112
	djnz L_810C		;8114
	ret			;8116
L_8117:
	ld (iy+000h),001h		;8117
	ld a,(0a004h)		;811b
	ld (iy+001h),a		;811e
	ld (iy+002h),l		;8121
	ld (iy+003h),h		;8124
	ret			;8127
L_8128:
	ld (ix+000h),001h		;8128
	ret			;812c
L_812D:
	ld ix,0a040h		;812d
	ld b,010h		;8131
L_8133:
	push bc			;8133
	bit 0,(ix+000h)		;8134
	jr z,L_8177		;8138
	ld de,(0a001h)		;813a
	ld l,(ix+004h)		;813e
	ld h,(ix+005h)		;8141
	and a			;8144
	sbc hl,de		;8145
	jr z,L_816A		;8147
	ld (ix+008h),l		;8149
	ld (ix+009h),h		;814c
	ld c,(ix+006h)		;814f
	ld b,(ix+007h)		;8152
	ld l,(ix+004h)		;8155
	ld h,(ix+005h)		;8158
	ldir		;815b
	set 1,(ix+000h)		;815d
	ld hl,(0a001h)		;8161
	ld (ix+004h),l		;8164
	ld (ix+005h),h		;8167
L_816A:
	ld hl,(0a001h)		;816a
	ld c,(ix+006h)		;816d
	ld b,(ix+007h)		;8170
	add hl,bc			;8173
	ld (0a001h),hl		;8174
L_8177:
	ld de,0000ah		;8177
	add ix,de		;817a
	pop bc			;817c
	djnz L_8133		;817d
	ret			;817f
L_8180:
	call L_81F7		;8180
L_8183:
	bit 0,(hl)		;8183
	jr z,L_818B		;8185
	add hl,de			;8187
	djnz L_8183		;8188
	ret			;818a
L_818B:
	ld a,b			;818b
	ld c,e			;818c
	ld b,d			;818d
	ld e,l			;818e
	ld d,h			;818f
	add hl,bc			;8190
	ld b,a			;8191
	dec b			;8192
L_8193:
	bit 0,(hl)		;8193
	jr nz,L_81A1		;8195
	ld a,00ah		;8197
	add a,l			;8199
	ld l,a			;819a
	jr nc,L_819E		;819b
	inc h			;819d
L_819E:
	djnz L_8193		;819e
	ret			;81a0
L_81A1:
	call L_81AE		;81a1
	push hl			;81a4
	ld bc,0000ah		;81a5
	ldir		;81a8
	pop hl			;81aa
	ld (hl),b			;81ab
	jr L_8180		;81ac
L_81AE:
	push hl			;81ae
	push de			;81af
	ld bc,0a036h		;81b0
	or a			;81b3
	sbc hl,bc		;81b4
	ex de,hl			;81b6
	or a			;81b7
	sbc hl,bc		;81b8
	call L_81D9		;81ba
	push bc			;81bd
	ex de,hl			;81be
	call L_81D9		;81bf
	ld hl,0a00fh		;81c2
	ld c,b			;81c5
	ld b,000h		;81c6
	add hl,bc			;81c8
	ex (sp),hl			;81c9
	ld c,h			;81ca
	ld hl,0a00fh		;81cb
	add hl,bc			;81ce
	pop de			;81cf
	ex de,hl			;81d0
	ldi		;81d1
	dec hl			;81d3
	ld (hl),000h		;81d4
	pop de			;81d6
	pop hl			;81d7
	ret			;81d8
L_81D9:
	ld b,010h		;81d9
L_81DB:
	push bc			;81db
	or a			;81dc
	ld bc,0000ah		;81dd
	sbc hl,bc		;81e0
	pop bc			;81e2
	ret z			;81e3
	djnz L_81DB		;81e4
	ret			;81e6
L_81E7:
	call L_81F7		;81e7
L_81EA:
	bit 0,(hl)		;81ea
	jr z,L_81F2		;81ec
	add hl,de			;81ee
	djnz L_81EA		;81ef
	ret			;81f1
L_81F2:
	scf			;81f2
	push hl			;81f3
	pop ix		;81f4
	ret			;81f6
L_81F7:
	ld hl,0a040h		;81f7
L_81FA:
	ld de,0000ah		;81fa
	ld b,010h		;81fd
	ret			;81ff
L_8200:
	ld ix,0a040h		;8200
	ld b,010h		;8204
	ld de,0000ah		;8206
L_8209:
	ld a,(ix+000h)		;8209
	rra			;820c
	jr nc,L_821B		;820d
	ld a,(ix+002h)		;820f
	cp l			;8212
	jr nz,L_821B		;8213
	ld a,(ix+003h)		;8215
	cp h			;8218
	jr z,L_8221		;8219
L_821B:
	add ix,de		;821b
	djnz L_8209		;821d
	scf			;821f
	ret			;8220
L_8221:
	ld l,(ix+004h)		;8221
	ld h,(ix+005h)		;8224
	and a			;8227
	ret			;8228
sonido_inicio:		; lo llama el inicio del cargador (0xD31F): apaga los canales y el PSG (R7 = 0xBF)
	ld a,001h		;8229
	call L_82D8		;822b
	ld a,0ffh		;822e
	ld hl,09fe0h		;8230
	ld (hl),a			;8233
	inc hl			;8234
	ld (hl),a			;8235
	inc hl			;8236
	ld de,09fe3h		;8237
	ld (hl),001h		;823a
	ld bc,0000eh		;823c
	ldir		;823f
	call L_9514		;8241
	call L_8565		;8244
	ld a,0bfh		;8247
	ld (09fd8h),a		;8249
	ld e,a			;824c
	ld a,007h		;824d
	jp 00093h		;824f   ; BIOS WRTPSG - Writes data to PSG-register
sonido_peticion:		; HL = peticion (0xC88C)
	call L_828C		;8252
	ret c			;8255
	push de			;8256
	ld d,001h		;8257
	call 0c102h		;8259
	pop de			;825c
	di			;825d
	push hl			;825e
	push de			;825f
	push bc			;8260
	push ix		;8261
	push af			;8263
	call L_82D8		;8264
	pop af			;8267
	pop ix		;8268
	pop bc			;826a
	pop de			;826b
	pop hl			;826c
	ei			;826d
	ret			;826e
sonido_826F:		; 0xC8B9
	call L_828C		;826f
	ret c			;8272
	push de			;8273
	ld d,002h		;8274
	call 0c102h		;8276
	pop de			;8279
	di			;827a
	push hl			;827b
	push de			;827c
	push bc			;827d
	push ix		;827e
	push af			;8280
	call sonido_toca		;8281
	pop af			;8284
	pop ix		;8285
	pop bc			;8287
	pop de			;8288
	pop hl			;8289
	ei			;828a
	ret			;828b
L_828C:
	or a			;828c
	ld a,(0dbc4h)		;828d
	bit 0,a		;8290
	ret z			;8292
	ld bc,09d4ch		;8293
	call L_82D2		;8296
	ret z			;8299
	ld bc,09d3eh		;829a
	call L_82D2		;829d
	ret z			;82a0
	ld a,0efh		;82a1
	cp h			;82a3
	jr nz,L_82B5		;82a4
	ld a,l			;82a6
	sub 00ah		;82a7
	cp 005h		;82a9
	ret c			;82ab
	ld a,004h		;82ac
	cp l			;82ae
	jr c,L_82BC		;82af
	ld hl,00000h		;82b1
	ret			;82b4
L_82B5:
	or a			;82b5
	ld a,(0dbc4h)		;82b6
	bit 1,a		;82b9
	ret nz			;82bb
L_82BC:
	push hl			;82bc
	push af			;82bd
	push de			;82be
	push bc			;82bf
	push ix		;82c0
	ld hl,0dbc4h		;82c2
	res 0,(hl)		;82c5
	call 0c86dh		;82c7
	pop ix		;82ca
	pop bc			;82cc
	pop de			;82cd
	pop af			;82ce
	pop hl			;82cf
	or a			;82d0
	ret			;82d1
L_82D2:
	ld a,b			;82d2
	cp h			;82d3
	ret nz			;82d4
	ld a,c			;82d5
	cp l			;82d6
	ret			;82d7
L_82D8:
	ld a,h			;82d8
	cp 000h		;82d9
	jr nz,L_82E3		;82db
	ld a,l			;82dd
	cp 000h		;82de
	jp z,sonido_844E		;82e0
L_82E3:
	ld a,h			;82e3
	cp 0efh		;82e4
	jr nz,L_830F		;82e6
	ld a,l			;82e8
	cp 003h		;82e9
	jp c,L_847E		;82eb
	jp z,L_8483		;82ee
	cp 004h		;82f1
	jp z,L_8488		;82f3
	cp 00ah		;82f6
	jp z,L_8509		;82f8
	cp 00bh		;82fb
	jp z,L_849D		;82fd
	cp 00ch		;8300
	jp z,L_8465		;8302
	cp 00dh		;8305
	jp z,L_8475		;8307
	cp 00fh		;830a
	jp z,L_8454		;830c
L_830F:
	push hl			;830f
	call L_8200		;8310
	pop de			;8313
	ret c			;8314
sonido_toca:		; DE = datos de una musica (0xC815)
	ld (09ffbh),de		;8315
	ld a,h			;8319
	cp 0a4h		;831a
	jr nc,L_8322		;831c
	ld a,002h		;831e
	jr L_8324		;8320
L_8322:
	ld a,01fh		;8322
L_8324:
	ld (09fc1h),a		;8324
	ld (09ff9h),hl		;8327
	ld hl,09fc0h		;832a
	bit 0,(hl)		;832d
	call nz,L_8D1C		;832f
	ld hl,09fc0h		;8332
	res 0,(hl)		;8335
	res 4,(hl)		;8337
	ld hl,(09ff9h)		;8339
	ld de,09fc2h		;833c
	ld bc,00012h		;833f
	ldir		;8342
	ld ix,09fc4h		;8344
	ld hl,09fc2h		;8348
	ld a,(hl)			;834b
	ld de,(09ffbh)		;834c
	call L_8430		;8350
	jr z,L_8361		;8353
	inc hl			;8355
	ld a,(hl)			;8356
	ld hl,09dd9h		;8357
	call L_83D0		;835a
	inc ix		;835d
	inc ix		;835f
L_8361:
	call L_843B		;8361
	jr z,L_8372		;8364
	inc hl			;8366
	ld a,(hl)			;8367
	ld hl,09e16h		;8368
	call L_83D0		;836b
	inc ix		;836e
	inc ix		;8370
L_8372:
	call L_843B		;8372
	jr z,L_8383		;8375
	inc hl			;8377
	ld a,(hl)			;8378
	ld hl,09e53h		;8379
	call L_83D0		;837c
	inc ix		;837f
	inc ix		;8381
L_8383:
	call L_843B		;8383
	jr z,L_8394		;8386
	inc hl			;8388
	ld a,(hl)			;8389
	ld hl,09e90h		;838a
	call L_83D0		;838d
	inc ix		;8390
	inc ix		;8392
L_8394:
	call L_843B		;8394
	jr z,L_83A5		;8397
	inc hl			;8399
	ld a,(hl)			;839a
	ld hl,09ecdh		;839b
	call L_83D0		;839e
	inc ix		;83a1
	inc ix		;83a3
L_83A5:
	call L_843B		;83a5
	jr z,L_83B6		;83a8
	inc hl			;83aa
	ld a,(hl)			;83ab
	ld hl,09f0ah		;83ac
	call L_83D0		;83af
	inc ix		;83b2
	inc ix		;83b4
L_83B6:
	call L_843B		;83b6
	jr z,L_83C7		;83b9
	inc hl			;83bb
	ld a,(hl)			;83bc
	ld hl,09f47h		;83bd
	call L_83D0		;83c0
	inc ix		;83c3
	inc ix		;83c5
L_83C7:
	call L_843B		;83c7
	ret z			;83ca
	inc hl			;83cb
	ld a,(hl)			;83cc
	ld hl,09f84h		;83cd
L_83D0:
	ld b,(hl)			;83d0
	cp b			;83d1
	ret c			;83d2
	call L_8421		;83d3
	ex de,hl			;83d6
	ld (de),a			;83d7
	dec de			;83d8
	ld hl,09fc1h		;83d9
	ld a,(hl)			;83dc
	ld (de),a			;83dd
	inc de			;83de
	inc de			;83df
	ld hl,(09ff9h)		;83e0
	ld c,(ix+000h)		;83e3
	ld b,(ix+001h)		;83e6
	add hl,bc			;83e9
	ex de,hl			;83ea
	ld (hl),e			;83eb
	inc hl			;83ec
	ld (hl),d			;83ed
	inc hl			;83ee
	ld (hl),001h		;83ef
	inc hl			;83f1
	ex de,hl			;83f2
	ld bc,00028h		;83f3
	call L_8419		;83f6
	ex de,hl			;83f9
	ld de,(09ffbh)		;83fa
	ld (hl),e			;83fe
	inc hl			;83ff
	ld (hl),d			;8400
	inc hl			;8401
	ex de,hl			;8402
	call L_8416		;8403
	ld de,(09ffbh)		;8406
	call L_8E03		;840a
	ld a,(09ffdh)		;840d
	or (hl)			;8410
	ld (hl),a			;8411
	ex de,hl			;8412
	set 2,(hl)		;8413
	ret			;8415
L_8416:
	ld bc,0000ch		;8416
L_8419:
	ld h,d			;8419
	ld l,e			;841a
	inc de			;841b
	ld (hl),000h		;841c
	ldir		;841e
	ret			;8420
L_8421:
	push af			;8421
	push ix		;8422
	push hl			;8424
	pop ix		;8425
	dec ix		;8427
	call L_8DBF		;8429
	pop ix		;842c
	pop af			;842e
	ret			;842f
L_8430:
	ld a,001h		;8430
	ld (09fd9h),a		;8432
	rrca			;8435
	ld (09ffdh),a		;8436
	jr L_8449		;8439
L_843B:
	ld a,(09fd9h)		;843b
	rlca			;843e
	ld (09fd9h),a		;843f
	ld a,(09ffdh)		;8442
	rrca			;8445
	ld (09ffdh),a		;8446
L_8449:
	ld hl,09fc2h		;8449
	and (hl)			;844c
	ret			;844d
sonido_844E:		; 0xC8A7
	call L_8D1C		;844e
	jp L_8562		;8451
L_8454:
	ret			;8454
L_8455:
	ld hl,09fc0h		;8455
	set 4,(hl)		;8458
	res 0,(hl)		;845a
	res 7,(hl)		;845c
	ld hl,00400h		;845e
	ld (09fd6h),hl		;8461
	ret			;8464
L_8465:
	ld hl,09fc0h		;8465
	bit 7,(hl)		;8468
	ret nz			;846a
	set 7,(hl)		;846b
	bit 0,(hl)		;846d
	jr z,L_8479		;846f
	set 5,(hl)		;8471
	jr L_8479		;8473
L_8475:
	set 7,(hl)		;8475
	jr L_847E		;8477
L_8479:
	ld hl,00908h		;8479
	jr L_848B		;847c
L_847E:
	ld hl,0080eh		;847e
	jr L_848B		;8481
L_8483:
	ld hl,00814h		;8483
	jr L_848B		;8486
L_8488:
	ld hl,0081ah		;8488
L_848B:
	ld (09fd4h),hl		;848b
	ld hl,09fc0h		;848e
	set 0,(hl)		;8491
	res 4,(hl)		;8493
	ld hl,09fd6h		;8495
	xor a			;8498
	ld (hl),a			;8499
	inc hl			;849a
	ld (hl),a			;849b
	ret			;849c
L_849D:
	ld hl,09fc0h		;849d
	res 1,(hl)		;84a0
	bit 5,(hl)		;84a2
	jr z,L_84AA		;84a4
	res 5,(hl)		;84a6
	res 7,(hl)		;84a8
L_84AA:
	ld a,(09fc0h)		;84aa
	bit 7,a		;84ad
	jr nz,L_84B7		;84af
	call L_84BC		;84b1
	jp sonido_844E		;84b4
L_84B7:
	call L_84BC		;84b7
	jr L_8455		;84ba
L_84BC:
	ld a,(09de5h)		;84bc
	ld e,a			;84bf
	ld a,(09ff2h)		;84c0
	and 00fh		;84c3
	or e			;84c5
	ld (09de5h),a		;84c6
	ld a,(09e22h)		;84c9
	ld e,a			;84cc
	ld a,(09ff2h)		;84cd
	and 0f0h		;84d0
	rrca			;84d2
	rrca			;84d3
	rrca			;84d4
	rrca			;84d5
	or e			;84d6
	ld (09e22h),a		;84d7
	ld a,(09e5fh)		;84da
	ld e,a			;84dd
	ld a,(09ff3h)		;84de
	and 00fh		;84e1
	or e			;84e3
	ld (09e5fh),a		;84e4
	di			;84e7
	call 0c2edh		;84e8
	ld a,080h		;84eb
	ld (0b000h),a		;84ed
	ld a,(09ff1h)		;84f0
	ld (0b8afh),a		;84f3
	ld a,007h		;84f6
	ld (0b000h),a		;84f8
	call 0c2fbh		;84fb
	ld a,0ffh		;84fe
	ld hl,09fe0h		;8500
	ld (hl),a			;8503
	inc hl			;8504
	ld (hl),a			;8505
	jp L_9514		;8506
L_8509:
	ld hl,09fc0h		;8509
	set 1,(hl)		;850c
	bit 0,(hl)		;850e
	jr z,L_8514		;8510
	res 0,(hl)		;8512
L_8514:
	ld a,(09de5h)		;8514
	ld d,a			;8517
	and 00fh		;8518
	ld (09ff2h),a		;851a
	ld a,d			;851d
	and 0f0h		;851e
	ld (09de5h),a		;8520
	ld a,(09e22h)		;8523
	ld d,a			;8526
	and 00fh		;8527
	rlca			;8529
	rlca			;852a
	rlca			;852b
	rlca			;852c
	ld e,a			;852d
	ld a,(09ff2h)		;852e
	or e			;8531
	ld (09ff2h),a		;8532
	ld a,d			;8535
	and 0f0h		;8536
	ld (09e22h),a		;8538
	ld a,(09e5fh)		;853b
	ld d,a			;853e
	and 00fh		;853f
	ld (09ff3h),a		;8541
	ld a,d			;8544
	and 0f0h		;8545
	ld (09e5fh),a		;8547
	ld a,(09de4h)		;854a
	res 4,a		;854d
	ld (09de4h),a		;854f
	ld a,(09e21h)		;8552
	res 4,a		;8555
	ld (09e21h),a		;8557
	ld a,(09e5eh)		;855a
	res 4,a		;855d
	ld (09e5eh),a		;855f
L_8562:
	call L_9235		;8562
L_8565:
	di			;8565
	call 0c2edh		;8566
	ld a,080h		;8569
	ld (0b000h),a		;856b
	push hl			;856e
	ld hl,00000h		;856f
	ld (0b8aah),hl		;8572
	ld (0b8ach),hl		;8575
	ld (0b8aeh),hl		;8578
	pop hl			;857b
	ld a,007h		;857c
	ld (0b000h),a		;857e
	call 0c2fbh		;8581
	ret			;8584
sonido_cada_cuadro:		; desde la interrupcion del cargador (0xC0BA, con los bancos 6-7)
	ld a,(0dbc0h)		;8585
	or a			;8588
	jr z,L_858F		;8589
	dec a			;858b
	ld (0dbc0h),a		;858c
L_858F:
	ld a,(0a000h)		;858f
	or a			;8592
	jp z,L_862A		;8593
	xor a			;8596
	ld (0a000h),a		;8597
	ld ix,09dd8h		;859a
	call L_85D4		;859e
	ld ix,09e15h		;85a1
	call L_85D4		;85a5
	ld ix,09e52h		;85a8
	call L_85D4		;85ac
	ld ix,09e8fh		;85af
	call L_85D4		;85b3
	ld ix,09ecch		;85b6
	call L_85D4		;85ba
	ld ix,09f09h		;85bd
	call L_85D4		;85c1
	ld ix,09f46h		;85c4
	call L_85D4		;85c8
	ld ix,09f83h		;85cb
	call L_85D4		;85cf
	jr L_862A		;85d2
L_85D4:
	ld hl,0a042h		;85d4
	ld de,0000ah		;85d7
	ld b,010h		;85da
L_85DC:
	ld a,(hl)			;85dc
	cp (ix+02eh)		;85dd
	jr nz,L_85EA		;85e0
	inc hl			;85e2
	ld a,(hl)			;85e3
	dec hl			;85e4
	cp (ix+02fh)		;85e5
	jr z,L_85F0		;85e8
L_85EA:
	add hl,de			;85ea
	djnz L_85DC		;85eb
	jp L_8D73		;85ed
L_85F0:
	dec hl			;85f0
	dec hl			;85f1
	bit 1,(hl)		;85f2
	ret z			;85f4
	push hl			;85f5
	dec de			;85f6
	dec de			;85f7
	add hl,de			;85f8
	ld a,(ix+002h)		;85f9
	sub (hl)			;85fc
	ld (ix+002h),a		;85fd
	inc hl			;8600
	ld a,(ix+003h)		;8601
	sbc a,(hl)			;8604
	ld (ix+003h),a		;8605
	dec hl			;8608
	ld a,(ix+017h)		;8609
	sub (hl)			;860c
	ld (ix+017h),a		;860d
	inc hl			;8610
	ld a,(ix+018h)		;8611
	sbc a,(hl)			;8614
	ld (ix+018h),a		;8615
	dec hl			;8618
	ld a,(ix+007h)		;8619
	sub (hl)			;861c
	ld (ix+007h),a		;861d
	inc hl			;8620
	ld a,(ix+008h)		;8621
	sbc a,(hl)			;8624
	ld (ix+008h),a		;8625
	pop hl			;8628
	ret			;8629
L_862A:
	ld a,(09fd8h)		;862a
	call L_9322		;862d
	ld a,(09fc0h)		;8630
	bit 1,a		;8633
	ret nz			;8635
	ld a,(09fc0h)		;8636
	bit 0,a		;8639
	call nz,L_8CED		;863b
	ld a,(09fc0h)		;863e
	bit 4,a		;8641
	call nz,L_8D5B		;8643
	ld a,080h		;8646
	ld (09ffdh),a		;8648
	ld a,001h		;864b
	ld (09fd9h),a		;864d
	ld ix,09dd8h		;8650
	call L_86D1		;8654
	ld a,040h		;8657
	ld (09ffdh),a		;8659
	ld a,002h		;865c
	ld (09fd9h),a		;865e
	ld ix,09e15h		;8661
	call L_86D1		;8665
	ld a,020h		;8668
	ld (09ffdh),a		;866a
	ld a,004h		;866d
	ld (09fd9h),a		;866f
	ld ix,09e52h		;8672
	call L_86D1		;8676
	ld a,010h		;8679
	ld (09ffdh),a		;867b
	ld a,008h		;867e
	ld (09fd9h),a		;8680
	ld ix,09e8fh		;8683
	call L_86D1		;8687
	ld a,008h		;868a
	ld (09ffdh),a		;868c
	ld a,010h		;868f
	ld (09fd9h),a		;8691
	ld ix,09ecch		;8694
	call L_86D1		;8698
	ld a,004h		;869b
	ld (09ffdh),a		;869d
	ld a,020h		;86a0
	ld (09fd9h),a		;86a2
	ld ix,09f09h		;86a5
	call L_86D1		;86a9
	ld a,002h		;86ac
	ld (09ffdh),a		;86ae
	ld a,040h		;86b1
	ld (09fd9h),a		;86b3
	ld ix,09f46h		;86b6
	call L_86D1		;86ba
	ld a,001h		;86bd
	ld (09ffdh),a		;86bf
	ld a,080h		;86c2
	ld (09fd9h),a		;86c4
	ld ix,09f83h		;86c7
	call L_86D1		;86cb
	jp L_9235		;86ce
L_86D1:
	ld a,(ix+000h)		;86d1
	or a			;86d4
	call nz,L_86D9		;86d5
	ret			;86d8
L_86D9:
	dec (ix+004h)		;86d9
	ld a,(ix+004h)		;86dc
	cp 0ffh		;86df
	jr z,L_86EA		;86e1
	cp 000h		;86e3
	jr z,L_86F0		;86e5
	jp L_88EF		;86e7
L_86EA:
	dec (ix+02ch)		;86ea
	jp L_88EF		;86ed
L_86F0:
	ld a,(ix+02ch)		;86f0
	or a			;86f3
	jp nz,L_88EF		;86f4
	ld l,(ix+002h)		;86f7
	ld h,(ix+003h)		;86fa
L_86FD:
	ld a,(hl)			;86fd
	cp 0ffh		;86fe
	jp z,L_8D73		;8700
	cp 0d0h		;8703
	jr c,L_870E		;8705
	call L_8E1C		;8707
	inc hl			;870a
	jp L_86FD		;870b
L_870E:
	bit 0,(ix+009h)		;870e
	jp nz,L_8725		;8712
	bit 1,(ix+009h)		;8715
	jp nz,L_879A		;8719
	ld a,(ix+009h)		;871c
	and 01ch		;871f
	jp nz,L_8813		;8721
	ret			;8724
L_8725:
	ld a,(hl)			;8725
	and 00fh		;8726
	ld b,a			;8728
	ld a,(ix+014h)		;8729
	jr z,L_8737		;872c
	ld e,a			;872e
L_872F:
	add a,e			;872f
	jr nc,L_8735		;8730
	inc (ix+02ch)		;8732
L_8735:
	djnz L_872F		;8735
L_8737:
	ld (ix+004h),a		;8737
	ld a,(hl)			;873a
	and 0f0h		;873b
	rrca			;873d
	rrca			;873e
	rrca			;873f
	rrca			;8740
	call L_8857		;8741
	bit 7,(ix+009h)		;8744
	ret nz			;8748
	cp 00ch		;8749
	jr nc,L_8784		;874b
	ld hl,0878dh		;874d
	ld e,a			;8750
	ld d,000h		;8751
	add hl,de			;8753
	ld l,(hl)			;8754
	ld h,000h		;8755
	ld a,(ix+016h)		;8757
	or a			;875a
	jr z,L_8761		;875b
	ld b,a			;875d
L_875E:
	add hl,hl			;875e
	djnz L_875E		;875f
L_8761:
	ld (ix+010h),l		;8761
	ld (ix+011h),h		;8764
	ld e,(ix+015h)		;8767
	ld a,(09fc0h)		;876a
	and 011h		;876d
	call nz,L_8D3A		;876f
	ld (ix+012h),e		;8772
	ld a,(ix+00dh)		;8775
	and 0f0h		;8778
	ld (ix+00dh),a		;877a
	set 1,(ix+00dh)		;877d
	jp L_885F		;8781
L_8784:
	ld a,(ix+00dh)		;8784
	and 0f0h		;8787
	ld (ix+00dh),a		;8789
	ret			;878c

; ----------------------------------------------------------------------
; DATOS leido_878D: lo nombran f0D@874D (13 bytes)
;   0x878d..0x879a  (13 bytes)
DATA_leido_878D:
	defb 06ah,064h,05eh,059h,054h,04fh,04ah,046h,042h,03fh,03bh,038h,035h	; 878d  jd^YTOJFB?.85

; ======================================================================
; CODIGO 0x879a..0x8e37  (1693 bytes)
; ======================================================================


L_879A:
	ld a,(ix+00dh)		;879a
	and 003h		;879d
	jr z,L_8804		;879f
	cp 001h		;87a1
	jr z,L_87DB		;87a3
	ld a,(hl)			;87a5
	bit 6,(ix+00eh)		;87a6
	jr nz,L_87C7		;87aa
	bit 5,(ix+00eh)		;87ac
	jr nz,L_87CC		;87b0
	and 0f0h		;87b2
	ld b,a			;87b4
	xor (hl)			;87b5
	ld d,a			;87b6
	inc hl			;87b7
	ld a,(hl)			;87b8
	ld (ix+010h),a		;87b9
	ld (ix+011h),d		;87bc
	ld a,b			;87bf
	rrca			;87c0
	rrca			;87c1
	rrca			;87c2
	rrca			;87c3
	ld b,a			;87c4
	jr L_87DF		;87c5
L_87C7:
	ld (ix+010h),a		;87c7
	jr L_87F3		;87ca
L_87CC:
	and 0f0h		;87cc
	rrca			;87ce
	rrca			;87cf
	rrca			;87d0
	rrca			;87d1
	ld b,a			;87d2
	ld a,(hl)			;87d3
	and 00fh		;87d4
	ld (ix+011h),a		;87d6
	jr L_87DF		;87d9
L_87DB:
	ld a,(hl)			;87db
	and 00fh		;87dc
	ld b,a			;87de
L_87DF:
	ld a,(09fd9h)		;87df
	cp 008h		;87e2
	jr nc,L_87EE		;87e4
	bit 2,(ix+00dh)		;87e6
	jr z,L_87EE		;87ea
	ld b,010h		;87ec
L_87EE:
	inc b			;87ee
	inc b			;87ef
	ld (ix+012h),b		;87f0
L_87F3:
	ld e,(ix+012h)		;87f3
	ld a,(09fc0h)		;87f6
	and 011h		;87f9
	call nz,L_8D3A		;87fb
	ld (ix+012h),e		;87fe
	call L_885F		;8801
L_8804:
	bit 7,(ix+009h)		;8804
	ret nz			;8808
	call L_8857		;8809
	ld a,(ix+013h)		;880c
	ld (ix+004h),a		;880f
	ret			;8812
L_8813:
	set 7,(ix+009h)		;8813
	call L_8725		;8817
	ld b,a			;881a
	call L_884A		;881b
	ld a,b			;881e
	add a,a			;881f
	ld e,a			;8820
	ld d,000h		;8821
	add hl,de			;8823
	ld e,(hl)			;8824
	inc hl			;8825
	ld d,(hl)			;8826
	ex de,hl			;8827
	ld a,(hl)			;8828
L_8829:
	set 1,(ix+009h)		;8829
	call L_86FD		;882d
	res 1,(ix+009h)		;8830
	res 7,(ix+009h)		;8834
	ld a,(ix+013h)		;8838
	ld (ix+019h),a		;883b
	inc hl			;883e
	ld (ix+017h),l		;883f
	ld (ix+018h),h		;8842
	set 0,(ix+00eh)		;8845
	ret			;8849
L_884A:
	ld a,(ix+029h)		;884a
	cp 001h		;884d
	ld hl,09b5ah		;884f
	ret z			;8852
	ld hl,09c37h		;8853
	ret			;8856
L_8857:
	inc hl			;8857
	ld (ix+002h),l		;8858
	ld (ix+003h),h		;885b
	ret			;885e
L_885F:
	call L_8965		;885f
	res 4,(ix+00eh)		;8862
	bit 4,(ix+03ch)		;8866
	jr z,L_8870		;886a
	set 6,(ix+03ch)		;886c
L_8870:
	res 5,(ix+03ch)		;8870
	ld a,(ix+00fh)		;8874
	and 0d7h		;8877
	ld (ix+00fh),a		;8879
	xor a			;887c
	ld (ix+01dh),a		;887d
	ld (ix+01eh),a		;8880
	ld (ix+031h),a		;8883
	ld (ix+033h),a		;8886
	res 6,(ix+030h)		;8889
	res 7,(ix+030h)		;888d
	res 7,(ix+00dh)		;8891
	res 5,(ix+030h)		;8895
	res 3,(ix+030h)		;8899
	ld (ix+01fh),a		;889d
	ld (ix+020h),a		;88a0
	set 2,(ix+00fh)		;88a3
	ld a,(ix+012h)		;88a7
	bit 7,(ix+00eh)		;88aa
	jr z,L_88B7		;88ae
	ld e,(ix+015h)		;88b0
	sub e			;88b3
	call m,L_88ED		;88b4
L_88B7:
	ld (ix+00ch),a		;88b7
	set 1,(ix+030h)		;88ba
	ld a,(09fd9h)		;88be
	cp 008h		;88c1
	jr nc,L_88CA		;88c3
	bit 2,(ix+00dh)		;88c5
	ret nz			;88c9
L_88CA:
	bit 0,(ix+030h)		;88ca
	jr z,L_88DD		;88ce
	res 2,(ix+030h)		;88d0
	res 1,(ix+030h)		;88d4
	res 2,(ix+00fh)		;88d8
	ret			;88dc
L_88DD:
	bit 1,(ix+00fh)		;88dd
	ret z			;88e1
	ld a,(ix+025h)		;88e2
	ld (ix+00ch),a		;88e5
	res 2,(ix+00fh)		;88e8
	ret			;88ec
L_88ED:
	xor a			;88ed
	ret			;88ee
L_88EF:
	bit 0,(ix+00eh)		;88ef
	jp nz,L_893E		;88f3
	bit 4,(ix+03ch)		;88f6
	call nz,L_8AE3		;88fa
	bit 2,(ix+00eh)		;88fd
	call nz,L_8980		;8901
	bit 0,(ix+00fh)		;8904
	call nz,L_89CE		;8908
	bit 6,(ix+00fh)		;890b
	call nz,L_8B8F		;890f
	bit 6,(ix+00dh)		;8912
	call nz,L_8C9E		;8916
	ld a,(09fc0h)		;8919
	bit 0,a		;891c
	ret z			;891e
	ld a,(ix+009h)		;891f
	bit 1,a		;8922
	ret nz			;8924
	ld a,(09fd4h)		;8925
	ld b,a			;8928
	inc b			;8929
	inc (ix+02dh)		;892a
	ld a,(ix+02dh)		;892d
	cp b			;8930
	ret nz			;8931
	xor a			;8932
	ld (ix+02dh),a		;8933
	dec (ix+00ch)		;8936
	ret p			;8939
	ld (ix+00ch),a		;893a
	ret			;893d
L_893E:
	dec (ix+019h)		;893e
	ret nz			;8941
	ld l,(ix+017h)		;8942
	ld h,(ix+018h)		;8945
	ld a,(hl)			;8948
	cp 0ffh		;8949
	jr z,L_8954		;894b
	set 7,(ix+009h)		;894d
	jp L_8829		;8951
L_8954:
	res 0,(ix+00eh)		;8954
	xor a			;8958
	ld (ix+00ch),a		;8959
	ld a,(ix+00dh)		;895c
	and 0f0h		;895f
	ld (ix+00dh),a		;8961
	ret			;8964
L_8965:
	ld e,(ix+010h)		;8965
	ld d,(ix+011h)		;8968
	bit 1,(ix+00eh)		;896b
	jr z,L_8979		;896f
	ld a,(ix+026h)		;8971
	add a,e			;8974
	ld e,a			;8975
	jr nc,L_8979		;8976
	inc d			;8978
L_8979:
	ld (ix+00ah),e		;8979
	ld (ix+00bh),d		;897c
	ret			;897f
L_8980:
	inc (ix+01eh)		;8980
	ld a,(ix+01eh)		;8983
	ld b,(ix+00eh)		;8986
	bit 4,b		;8989
	jr nz,L_899F		;898b
	bit 3,b		;898d
	jr z,L_899F		;898f
	cp (ix+01ah)		;8991
	ret nz			;8994
	ld (ix+01eh),000h		;8995
	set 4,(ix+00eh)		;8999
	jr L_89A3		;899d
L_899F:
	cp (ix+01bh)		;899f
	ret nz			;89a2
L_89A3:
	ld e,(ix+00ah)		;89a3
	ld d,(ix+00bh)		;89a6
	ld b,(ix+01ch)		;89a9
	ld a,(ix+01dh)		;89ac
	cpl			;89af
	ld (ix+01dh),a		;89b0
	and a			;89b3
	ld a,e			;89b4
	jr nz,L_89BE		;89b5
	add a,b			;89b7
	ld e,a			;89b8
	jr nc,L_89C3		;89b9
	inc d			;89bb
	jr L_89C3		;89bc
L_89BE:
	sub b			;89be
	ld e,a			;89bf
	jr nc,L_89C3		;89c0
	dec d			;89c2
L_89C3:
	ld (ix+00ah),e		;89c3
	ld (ix+00bh),d		;89c6
	ld (ix+01eh),000h		;89c9
	ret			;89cd
L_89CE:
	ld a,(09fd9h)		;89ce
	cp 008h		;89d1
	jr nc,L_89DA		;89d3
	bit 2,(ix+00dh)		;89d5
	ret nz			;89d9
L_89DA:
	call L_89E1		;89da
	ld (ix+00ch),e		;89dd
	ret			;89e0
L_89E1:
	ld e,(ix+00ch)		;89e1
	inc (ix+01fh)		;89e4
	ld b,(ix+01fh)		;89e7
	ld a,(ix+02ch)		;89ea
	or a			;89ed
	jr nz,L_89F9		;89ee
	ld a,(ix+024h)		;89f0
	cp (ix+004h)		;89f3
	call nc,L_8ADE		;89f6
L_89F9:
	bit 5,(ix+00fh)		;89f9
	jp nz,L_8AC4		;89fd
	bit 3,(ix+00fh)		;8a00
	jr nz,L_8A7B		;8a04
	bit 2,(ix+00fh)		;8a06
	jr nz,L_8A5C		;8a0a
	bit 1,(ix+030h)		;8a0c
	jr nz,L_8A49		;8a10
	bit 2,(ix+030h)		;8a12
	jr nz,L_8A33		;8a16
	ld a,(ix+035h)		;8a18
	ld d,a			;8a1b
	ld a,e			;8a1c
	sub d			;8a1d
	jr c,L_8A25		;8a1e
	cp (ix+034h)		;8a20
	jr nc,L_8A28		;8a23
L_8A25:
	ld a,(ix+034h)		;8a25
L_8A28:
	ld e,a			;8a28
	ld a,b			;8a29
	cp (ix+025h)		;8a2a
	ret nz			;8a2d
	set 2,(ix+030h)		;8a2e
	ret			;8a32
L_8A33:
	ld a,(ix+012h)		;8a33
	sub (ix+036h)		;8a36
	ld c,a			;8a39
	ld a,e			;8a3a
	inc a			;8a3b
	ld e,a			;8a3c
	cp c			;8a3d
	ret c			;8a3e
	set 2,(ix+00fh)		;8a3f
	ld (ix+01fh),000h		;8a43
	ld e,c			;8a47
	ret			;8a48
L_8A49:
	ld a,e			;8a49
	inc a			;8a4a
	ld e,a			;8a4b
	cp (ix+012h)		;8a4c
	ret c			;8a4f
	set 2,(ix+00fh)		;8a50
	ld e,(ix+012h)		;8a54
	ld (ix+01fh),000h		;8a57
	ret			;8a5b
L_8A5C:
	ld a,e			;8a5c
	dec a			;8a5d
	jp m,L_8A69		;8a5e
	cp (ix+034h)		;8a61
	jr c,L_8A69		;8a64
	ld e,a			;8a66
	jr L_8A6D		;8a67
L_8A69:
	ld a,(ix+034h)		;8a69
	ld e,a			;8a6c
L_8A6D:
	ld a,b			;8a6d
	cp (ix+021h)		;8a6e
	ret c			;8a71
	ld (ix+01fh),000h		;8a72
	set 3,(ix+00fh)		;8a76
	ret			;8a7a
L_8A7B:
	bit 4,(ix+00fh)		;8a7b
	jr nz,L_8AA9		;8a7f
	ld a,b			;8a81
	cp (ix+022h)		;8a82
	ret nz			;8a85
	ld a,e			;8a86
	dec a			;8a87
	jp m,L_8AA4		;8a88
	cp (ix+034h)		;8a8b
	jr c,L_8AA4		;8a8e
	ld e,a			;8a90
	inc (ix+020h)		;8a91
	ld a,(ix+020h)		;8a94
	cp (ix+023h)		;8a97
	ld (ix+01fh),000h		;8a9a
	ret nz			;8a9e
	set 5,(ix+00fh)		;8a9f
	ret			;8aa3
L_8AA4:
	ld a,(ix+034h)		;8aa4
	ld e,a			;8aa7
	ret			;8aa8
L_8AA9:
	ld a,(ix+022h)		;8aa9
	ld d,a			;8aac
	ld a,e			;8aad
	sub d			;8aae
	jr c,L_8AB6		;8aaf
	cp (ix+034h)		;8ab1
	jr nc,L_8AB9		;8ab4
L_8AB6:
	ld a,(ix+034h)		;8ab6
L_8AB9:
	ld e,a			;8ab9
	ld a,b			;8aba
	cp (ix+023h)		;8abb
	ret nz			;8abe
	set 5,(ix+00fh)		;8abf
	ret			;8ac3
L_8AC4:
	ld a,(ix+024h)		;8ac4
	cp (ix+004h)		;8ac7
	jr nc,L_8ACD		;8aca
	ret			;8acc
L_8ACD:
	ld a,e			;8acd
	dec a			;8ace
	jp m,L_8AD9		;8acf
	cp (ix+034h)		;8ad2
	jr c,L_8AD9		;8ad5
	jr L_8ADC		;8ad7
L_8AD9:
	ld a,(ix+034h)		;8ad9
L_8ADC:
	ld e,a			;8adc
	ret			;8add
L_8ADE:
	set 5,(ix+00fh)		;8ade
	ret			;8ae2
L_8AE3:
	bit 6,(ix+03ch)		;8ae3
	ret z			;8ae7
	bit 7,(ix+03ch)		;8ae8
	jp nz,L_8B36		;8aec
	bit 5,(ix+03ch)		;8aef
	jr nz,L_8B0E		;8af3
	ld l,(ix+010h)		;8af5
	ld h,(ix+011h)		;8af8
	ld b,(ix+03ah)		;8afb
L_8AFE:
	ld d,000h		;8afe
	ld e,(ix+039h)		;8b00
	add hl,de			;8b03
	jp nc,L_8B09		;8b04
	sbc hl,de		;8b07
L_8B09:
	djnz L_8AFE		;8b09
	jp L_8B53		;8b0b
L_8B0E:
	ld a,(ix+00ah)		;8b0e
	ld d,(ix+00bh)		;8b11
	sbc a,(ix+039h)		;8b14
	ld e,a			;8b17
	jp nc,L_8B25		;8b18
	ld a,d			;8b1b
	or a			;8b1c
	jr nz,L_8B24		;8b1d
	ld de,00001h		;8b1f
	jr L_8B25		;8b22
L_8B24:
	dec d			;8b24
L_8B25:
	ld (ix+00ah),e		;8b25
	ld (ix+00bh),d		;8b28
	dec (ix+03ah)		;8b2b
	ld a,(ix+03ah)		;8b2e
	or a			;8b31
	ret nz			;8b32
	jp L_8B78		;8b33
L_8B36:
	bit 5,(ix+03ch)		;8b36
	jp nz,L_8B5E		;8b3a
	ld l,(ix+010h)		;8b3d
	ld h,(ix+011h)		;8b40
	ld b,(ix+03ah)		;8b43
L_8B46:
	ld d,000h		;8b46
	ld e,(ix+039h)		;8b48
	sbc hl,de		;8b4b
	jp nc,L_8B51		;8b4d
	add hl,de			;8b50
L_8B51:
	djnz L_8B46		;8b51
L_8B53:
	ld (ix+00ah),l		;8b53
	ld (ix+00bh),h		;8b56
	set 5,(ix+03ch)		;8b59
	ret			;8b5d
L_8B5E:
	ld l,(ix+00ah)		;8b5e
	ld h,(ix+00bh)		;8b61
	ld d,000h		;8b64
	ld e,(ix+039h)		;8b66
	add hl,de			;8b69
	ld (ix+00ah),l		;8b6a
	ld (ix+00bh),h		;8b6d
	dec (ix+03ah)		;8b70
	ld a,(ix+03ah)		;8b73
	or a			;8b76
	ret nz			;8b77
L_8B78:
	res 6,(ix+03ch)		;8b78
	ld e,(ix+010h)		;8b7c
	ld d,(ix+011h)		;8b7f
	ld (ix+00ah),e		;8b82
	ld (ix+00bh),d		;8b85
	ld a,(ix+03bh)		;8b88
	ld (ix+03ah),a		;8b8b
	ret			;8b8e
L_8B8F:
	ld a,(09fd9h)		;8b8f
	cp 008h		;8b92
	jr nc,L_8B9B		;8b94
	bit 2,(ix+00dh)		;8b96
	ret nz			;8b9a
L_8B9B:
	call L_8BA2		;8b9b
	ld (ix+00ch),e		;8b9e
	ret			;8ba1
L_8BA2:
	ld e,(ix+00ch)		;8ba2
	inc (ix+01fh)		;8ba5
	ld b,(ix+01fh)		;8ba8
	bit 3,(ix+00fh)		;8bab
	jr nz,L_8BBB		;8baf
	bit 2,(ix+00fh)		;8bb1
	jp nz,L_8A5C		;8bb5
	jp L_8A49		;8bb8
L_8BBB:
	bit 3,(ix+030h)		;8bbb
	ret nz			;8bbf
	bit 5,(ix+00fh)		;8bc0
	jp nz,L_8C3C		;8bc4
	ld a,(ix+023h)		;8bc7
	ld d,a			;8bca
	bit 5,(ix+030h)		;8bcb
	ld a,(ix+037h)		;8bcf
	jr nz,L_8BEE		;8bd2
	set 5,(ix+030h)		;8bd4
	ld a,e			;8bd8
	sub (ix+038h)		;8bd9
	jr c,L_8BE3		;8bdc
	cp (ix+034h)		;8bde
	jr nc,L_8BE6		;8be1
L_8BE3:
	ld a,(ix+034h)		;8be3
L_8BE6:
	ld (ix+020h),a		;8be6
	ld a,e			;8be9
	rlca			;8bea
	rlca			;8beb
	rlca			;8bec
	rlca			;8bed
L_8BEE:
	sub d			;8bee
	jp c,L_8C2C		;8bef
	ld (ix+037h),a		;8bf2
	rrca			;8bf5
	rrca			;8bf6
	rrca			;8bf7
	rrca			;8bf8
	and 00fh		;8bf9
	cp (ix+034h)		;8bfb
	jp c,L_8C2C		;8bfe
	ld a,(ix+037h)		;8c01
	bit 3,a		;8c04
	jr z,L_8C0A		;8c06
	add a,010h		;8c08
L_8C0A:
	rrca			;8c0a
	rrca			;8c0b
	rrca			;8c0c
	rrca			;8c0d
	and 00fh		;8c0e
	ld e,a			;8c10
	cp (ix+034h)		;8c11
	jr nz,L_8C1A		;8c14
L_8C16:
	set 4,(ix+030h)		;8c16
L_8C1A:
	ld a,b			;8c1a
	cp (ix+022h)		;8c1b
	ret nz			;8c1e
	set 5,(ix+00fh)		;8c1f
	res 5,(ix+030h)		;8c23
	ld (ix+01fh),000h		;8c27
	ret			;8c2b
L_8C2C:
	ld a,(ix+034h)		;8c2c
	rlca			;8c2f
	rlca			;8c30
	rlca			;8c31
	rlca			;8c32
	ld (ix+037h),a		;8c33
	ld a,(ix+034h)		;8c36
	ld e,a			;8c39
	jr L_8C16		;8c3a
L_8C3C:
	ld a,(ix+024h)		;8c3c
	ld d,a			;8c3f
	bit 5,(ix+030h)		;8c40
	ld a,(ix+037h)		;8c44
	jr nz,L_8C5D		;8c47
	set 5,(ix+030h)		;8c49
	ld a,e			;8c4d
	bit 4,(ix+030h)		;8c4e
	jr z,L_8C59		;8c52
	cp (ix+020h)		;8c54
	jr nc,L_8C98		;8c57
L_8C59:
	rlca			;8c59
	rlca			;8c5a
	rlca			;8c5b
	rlca			;8c5c
L_8C5D:
	add a,d			;8c5d
	ld (ix+037h),a		;8c5e
	jp c,L_8C90		;8c61
	bit 3,a		;8c64
	jr z,L_8C6C		;8c66
	add a,010h		;8c68
	jr c,L_8C90		;8c6a
L_8C6C:
	rrca			;8c6c
	rrca			;8c6d
	rrca			;8c6e
	rrca			;8c6f
	and 00fh		;8c70
L_8C72:
	ld e,a			;8c72
	bit 4,(ix+030h)		;8c73
	jr z,L_8C7E		;8c77
	cp (ix+020h)		;8c79
	jr nc,L_8C83		;8c7c
L_8C7E:
	ld a,b			;8c7e
	cp (ix+022h)		;8c7f
	ret nz			;8c82
L_8C83:
	res 5,(ix+00fh)		;8c83
	res 5,(ix+030h)		;8c87
	ld (ix+01fh),000h		;8c8b
	ret			;8c8f
L_8C90:
	ld (ix+037h),0f0h		;8c90
	ld a,00fh		;8c94
	jr L_8C72		;8c96
L_8C98:
	set 3,(ix+030h)		;8c98
	jr L_8C83		;8c9c
L_8C9E:
	bit 7,(ix+030h)		;8c9e
	ret nz			;8ca2
	bit 7,(ix+00dh)		;8ca3
	jr nz,L_8CB5		;8ca7
	ld (ix+033h),010h		;8ca9
	res 6,(ix+030h)		;8cad
	set 7,(ix+00dh)		;8cb1
L_8CB5:
	ld e,(ix+032h)		;8cb5
	ld a,(ix+033h)		;8cb8
	add a,e			;8cbb
	jr nc,L_8CC2		;8cbc
	set 6,(ix+030h)		;8cbe
L_8CC2:
	ld (ix+033h),a		;8cc2
	and 0f0h		;8cc5
	rrca			;8cc7
	rrca			;8cc8
	rrca			;8cc9
	rrca			;8cca
	bit 6,(ix+030h)		;8ccb
	jr z,L_8CE1		;8ccf
	bit 4,(ix+031h)		;8cd1
	jr z,L_8CDF		;8cd5
	res 6,(ix+030h)		;8cd7
	and 00fh		;8cdb
	jr L_8CE1		;8cdd
L_8CDF:
	add a,010h		;8cdf
L_8CE1:
	ld (ix+031h),a		;8ce1
	cp 020h		;8ce4
	ret c			;8ce6
	and 01fh		;8ce7
	ld (ix+031h),a		;8ce9
	ret			;8cec
L_8CED:
	ld de,09fd4h		;8ced
	ld a,(de)			;8cf0
	ld b,a			;8cf1
	inc de			;8cf2
	ld a,(de)			;8cf3
	ld c,a			;8cf4
	ld hl,09fd6h		;8cf5
	inc (hl)			;8cf8
	ld a,(hl)			;8cf9
	cp b			;8cfa
	ret nz			;8cfb
	ld (hl),000h		;8cfc
	inc hl			;8cfe
	inc (hl)			;8cff
	ld a,(hl)			;8d00
	cp c			;8d01
	ret nz			;8d02
	ld hl,09fc0h		;8d03
	res 0,(hl)		;8d06
	xor a			;8d08
	ld hl,09fd6h		;8d09
	ld (hl),a			;8d0c
	inc hl			;8d0d
	ld (hl),a			;8d0e
	ld a,(09fc0h)		;8d0f
	bit 5,a		;8d12
	call nz,L_8D1C		;8d14
	bit 7,a		;8d17
	jp nz,L_8509		;8d19
L_8D1C:
	ld de,0003dh		;8d1c
	ld ix,09dd8h		;8d1f
	ld b,008h		;8d23
	ld a,080h		;8d25
	jr L_8D2D		;8d27
L_8D29:
	ld a,(09ffdh)		;8d29
	rrca			;8d2c
L_8D2D:
	ld (09ffdh),a		;8d2d
	push bc			;8d30
	call L_8D73		;8d31
	pop bc			;8d34
	add ix,de		;8d35
	djnz L_8D29		;8d37
	ret			;8d39
L_8D3A:
	ld a,(09e52h)		;8d3a
	cp 002h		;8d3d
	jr nz,L_8D47		;8d3f
	ld a,(09fd9h)		;8d41
	and 0f3h		;8d44
	ret z			;8d46
L_8D47:
	bit 2,(ix+00dh)		;8d47
	jr nz,L_8D58		;8d4b
	ld a,(09fd7h)		;8d4d
	ld b,a			;8d50
	ld a,e			;8d51
	sub b			;8d52
	ld e,000h		;8d53
	ret m			;8d55
	ld e,a			;8d56
	ret			;8d57
L_8D58:
	ld e,000h		;8d58
	ret			;8d5a
L_8D5B:
	ld hl,09fd6h		;8d5b
	inc (hl)			;8d5e
	ld a,(hl)			;8d5f
	cp 010h		;8d60
	ret nz			;8d62
	ld (hl),000h		;8d63
	inc hl			;8d65
	dec (hl)			;8d66
	ret nz			;8d67
	ld hl,09fc0h		;8d68
	res 4,(hl)		;8d6b
	ld hl,09fd6h		;8d6d
	ld (hl),000h		;8d70
	ret			;8d72
L_8D73:
	call L_8DBF		;8d73
	xor a			;8d76
	ld (ix+000h),a		;8d77
	ld (ix+001h),a		;8d7a
	ld (ix+005h),a		;8d7d
	ld (ix+006h),a		;8d80
	ld (ix+00ah),a		;8d83
	ld (ix+00bh),a		;8d86
	ld (ix+00ch),a		;8d89
	ld (ix+00dh),a		;8d8c
	ld (ix+00eh),a		;8d8f
	ld (ix+00fh),a		;8d92
	ld (ix+02dh),a		;8d95
	ld (ix+02eh),a		;8d98
	ld (ix+02fh),a		;8d9b
	ld a,(09fd9h)		;8d9e
	cp 008h		;8da1
	ret nc			;8da3
	cp 004h		;8da4
	ld hl,09fdch		;8da6
	jr nz,L_8DBA		;8da9
	res 0,(hl)		;8dab
	res 1,(hl)		;8dad
	bit 3,(hl)		;8daf
	ret z			;8db1
	bit 2,(hl)		;8db2
	ret z			;8db4
	res 3,(hl)		;8db5
	set 2,(hl)		;8db7
	ret			;8db9
L_8DBA:
	res 2,(hl)		;8dba
	res 3,(hl)		;8dbc
	ret			;8dbe
L_8DBF:
	push hl			;8dbf
	push de			;8dc0
	push bc			;8dc1
	call L_8DC9		;8dc2
	pop bc			;8dc5
	pop de			;8dc6
	pop hl			;8dc7
	ret			;8dc8
L_8DC9:
	call L_8DD8		;8dc9
	ret c			;8dcc
	ld a,(09ffdh)		;8dcd
	cpl			;8dd0
	and (hl)			;8dd1
	ld (hl),a			;8dd2
	ret nz			;8dd3
	ex de,hl			;8dd4
	res 2,(hl)		;8dd5
	ret			;8dd7
L_8DD8:
	ld hl,0a042h		;8dd8
	ld de,0000ah		;8ddb
	ld b,010h		;8dde
L_8DE0:
	ld a,(hl)			;8de0
	cp (ix+02eh)		;8de1
	jr nz,L_8DEE		;8de4
	inc hl			;8de6
	ld a,(hl)			;8de7
	dec hl			;8de8
	cp (ix+02fh)		;8de9
	jr z,L_8DF8		;8dec
L_8DEE:
	add hl,de			;8dee
	djnz L_8DE0		;8def
L_8DF1:
	ld de,0a00fh		;8df1
	ld h,d			;8df4
	ld l,e			;8df5
	scf			;8df6
	ret			;8df7
L_8DF8:
	ld de,0a00fh		;8df8
	ld c,b			;8dfb
	ld b,000h		;8dfc
	ex de,hl			;8dfe
	add hl,bc			;8dff
	dec de			;8e00
	dec de			;8e01
	ret			;8e02
L_8E03:
	ld hl,0a042h		;8e03
	ld b,010h		;8e06
L_8E08:
	ld a,(hl)			;8e08
	cp e			;8e09
	jr nz,L_8E12		;8e0a
	inc hl			;8e0c
	ld a,(hl)			;8e0d
	dec hl			;8e0e
	cp d			;8e0f
	jr z,L_8DF8		;8e10
L_8E12:
	push bc			;8e12
	ld bc,0000ah		;8e13
	add hl,bc			;8e16
	pop bc			;8e17
	djnz L_8E08		;8e18
	jr L_8DF1		;8e1a
L_8E1C:
	cp 0e0h		;8e1c
	jp c,L_8E27		;8e1e
	and 01fh		;8e21
	add a,010h		;8e23
	jr L_8E29		;8e25
L_8E27:
	and 00fh		;8e27

; ----------------------------------------------------------------------
; ===== ORDENES DE LOS DATOS DE MUSICA: A (0-0x2E) -> tabla de 0x8E37 =====
; ----------------------------------------------------------------------
L_8E29:
	push hl			;8e29
	ld hl,08e37h		;8e2a
	add a,a			;8e2d
	ld e,a			;8e2e
	ld d,000h		;8e2f
	add hl,de			;8e31
	ld e,(hl)			;8e32
	inc hl			;8e33
	ld d,(hl)			;8e34
	ex de,hl			;8e35
	jp (hl)			;8e36

; ----------------------------------------------------------------------
; DATOS ordenes_musica: 47 saltos; con A = 0x2F leeria el codigo de 0x8E95
;   como direccion (0x7EE1) (94 bytes)
;   0x8e37..0x8e95  (94 bytes)
DATA_ordenes_musica:
	defw 08e95h,08e95h,08e95h,08e95h,08e95h,08e95h,08ea0h,08ebbh	; 8e37
	defw 08ed2h,09165h,09165h,08edch,08ee1h,08ee7h,09165h,09165h	; 8e47
	defw 08fcah,08fe0h,08fcah,08fe0h,08ffdh,09027h,0903bh,0904bh	; 8e57
	defw 0905dh,0906ch,09077h,09096h,090e9h,090f3h,09116h,09121h	; 8e67
	defw 09127h,09131h,0914ch,0915bh,09161h,09163h,09165h,09165h	; 8e77
	defw 09167h,091afh,091bfh,091c7h,091dch,091f9h,091ffh	; 8e87

; ======================================================================
; CODIGO 0x8e95..0x9332  (1181 bytes)
; ======================================================================


L_8E95:
	pop hl			;8e95
	ld a,(hl)			;8e96
	and 00fh		;8e97
	ld (ix+016h),a		;8e99
	ld (ix+029h),a		;8e9c
	ret			;8e9f
L_8EA0:
	pop hl			;8ea0
	ld a,(ix+03ch)		;8ea1
	or 050h		;8ea4
	ld (ix+03ch),a		;8ea6
	res 7,(ix+03ch)		;8ea9
	inc hl			;8ead
	ld a,(hl)			;8eae
	ld (ix+039h),a		;8eaf
	inc hl			;8eb2
	ld a,(hl)			;8eb3
	ld (ix+03ah),a		;8eb4
	ld (ix+03bh),a		;8eb7
	ret			;8eba
L_8EBB:
	pop hl			;8ebb
	ld a,(ix+03ch)		;8ebc
	or 0d0h		;8ebf
	ld (ix+03ch),a		;8ec1
	inc hl			;8ec4
	ld a,(hl)			;8ec5
	ld (ix+039h),a		;8ec6
	inc hl			;8ec9
	ld a,(hl)			;8eca
	ld (ix+03ah),a		;8ecb
	ld (ix+03bh),a		;8ece
	ret			;8ed1
L_8ED2:
	pop hl			;8ed2
	ld a,(ix+03ch)		;8ed3
	and 00fh		;8ed6
	ld (ix+03ch),a		;8ed8
	ret			;8edb
L_8EDC:
	pop hl			;8edc
	inc hl			;8edd
	ld a,(hl)			;8ede
	jr L_8EE3		;8edf
L_8EE1:
	pop hl			;8ee1
	xor a			;8ee2
L_8EE3:
	ld (ix+034h),a		;8ee3
	ret			;8ee6
L_8EE7:
	pop hl			;8ee7
	inc hl			;8ee8
	ld a,(ix+00fh)		;8ee9
	and 080h		;8eec
	ld (ix+00fh),a		;8eee
	ld a,(hl)			;8ef1
	and 0f0h		;8ef2
	rrca			;8ef4
	rrca			;8ef5
	rrca			;8ef6
	rrca			;8ef7
	cp 008h		;8ef8
	jp nc,L_8F01		;8efa
	set 2,(ix+00fh)		;8efd
L_8F01:
	res 3,a		;8f01
	inc a			;8f03
	bit 2,(ix+00fh)		;8f04
	jp nz,L_8F0F		;8f08
	set 1,(ix+00fh)		;8f0b
L_8F0F:
	ld (ix+021h),a		;8f0f
	ld a,(hl)			;8f12
	and 00fh		;8f13
	ld (ix+022h),a		;8f15
	inc hl			;8f18
	ld a,(hl)			;8f19
	and 0f0h		;8f1a
	rrca			;8f1c
	rrca			;8f1d
	rrca			;8f1e
	rrca			;8f1f
	ld (ix+023h),a		;8f20
	ld a,(hl)			;8f23
	and 00fh		;8f24
	ld (ix+024h),a		;8f26
	ld b,a			;8f29
	ld a,(ix+023h)		;8f2a
	sub b			;8f2d
	ld (ix+038h),a		;8f2e
	ld e,000h		;8f31
	ld d,000h		;8f33
	ld b,(ix+022h)		;8f35
	ld a,(ix+023h)		;8f38
L_8F3B:
	sub b			;8f3b
	jr c,L_8F47		;8f3c
	inc d			;8f3e
	ld (ix+023h),a		;8f3f
	or a			;8f42
	jr z,L_8F64		;8f43
	jr L_8F3B		;8f45
L_8F47:
	ld a,b			;8f47
	ld b,(ix+023h)		;8f48
	sub b			;8f4b
	rlca			;8f4c
	rlca			;8f4d
	rlca			;8f4e
	rlca			;8f4f
	and 0f0h		;8f50
	ld (ix+023h),a		;8f52
	ld b,(ix+022h)		;8f55
L_8F58:
	sub b			;8f58
	jr c,L_8F64		;8f59
	inc e			;8f5b
	ld (ix+023h),a		;8f5c
	or a			;8f5f
	jr z,L_8F64		;8f60
	jr L_8F58		;8f62
L_8F64:
	ld a,e			;8f64
	or a			;8f65
	jr z,L_8F6B		;8f66
	cpl			;8f68
	and 00fh		;8f69
L_8F6B:
	ld (ix+023h),a		;8f6b
	ld a,d			;8f6e
	rlca			;8f6f
	rlca			;8f70
	rlca			;8f71
	rlca			;8f72
	and 0f0h		;8f73
	or (ix+023h)		;8f75
	ld (ix+023h),a		;8f78
	ld e,000h		;8f7b
	ld d,000h		;8f7d
	ld b,(ix+022h)		;8f7f
	ld a,(ix+024h)		;8f82
L_8F85:
	sub b			;8f85
	jr c,L_8F91		;8f86
	inc d			;8f88
	ld (ix+024h),a		;8f89
	or a			;8f8c
	jr z,L_8FAE		;8f8d
	jr L_8F85		;8f8f
L_8F91:
	ld a,b			;8f91
	ld b,(ix+024h)		;8f92
	sub b			;8f95
	rlca			;8f96
	rlca			;8f97
	rlca			;8f98
	rlca			;8f99
	and 0f0h		;8f9a
	ld (ix+024h),a		;8f9c
	ld b,(ix+022h)		;8f9f
L_8FA2:
	sub b			;8fa2
	jr c,L_8FAE		;8fa3
	inc e			;8fa5
	ld (ix+024h),a		;8fa6
	or a			;8fa9
	jr z,L_8FAE		;8faa
	jr L_8FA2		;8fac
L_8FAE:
	ld a,e			;8fae
	or a			;8faf
	jr z,L_8FB5		;8fb0
	cpl			;8fb2
	and 00fh		;8fb3
L_8FB5:
	ld (ix+024h),a		;8fb5
	ld a,d			;8fb8
	rlca			;8fb9
	rlca			;8fba
	rlca			;8fbb
	rlca			;8fbc
	and 0f0h		;8fbd
	or (ix+024h)		;8fbf
	ld (ix+024h),a		;8fc2
	set 6,(ix+00fh)		;8fc5
	ret			;8fc9
L_8FCA:
	pop hl			;8fca
L_8FCB:
	res 7,(ix+00eh)		;8fcb
	ld a,(hl)			;8fcf
	and 003h		;8fd0
	ld (ix+00dh),a		;8fd2
	ld b,a			;8fd5
	inc hl			;8fd6
	ld a,(hl)			;8fd7
	ld (ix+013h),a		;8fd8
	ld a,b			;8fdb
	or a			;8fdc
	ret nz			;8fdd
	dec hl			;8fde
	ret			;8fdf
L_8FE0:
	pop hl			;8fe0
	ld a,(09fd9h)		;8fe1
	cp 004h		;8fe4
	ld a,(09fdch)		;8fe6
	jr nz,L_8FF4		;8fe9
	set 0,a		;8feb
	res 1,a		;8fed
	ld (09fdch),a		;8fef
	jr L_8FCB		;8ff2
L_8FF4:
	set 2,a		;8ff4
	res 3,a		;8ff6
	ld (09fdch),a		;8ff8
	jr L_8FCB		;8ffb
L_8FFD:
	pop hl			;8ffd
	inc hl			;8ffe
	ld a,(hl)			;8fff
	and 01fh		;9000
	ld b,a			;9002
	ld a,(09fd9h)		;9003
	cp 004h		;9006
	ld a,b			;9008
	jr nz,L_9019		;9009
	ld (09fdah),a		;900b
	ld a,(09fdch)		;900e
	set 0,a		;9011
	res 1,a		;9013
	ld (09fdch),a		;9015
	ret			;9018
L_9019:
	ld (09fdbh),a		;9019
	ld a,(09fdch)		;901c
	set 2,a		;901f
	res 3,a		;9021
	ld (09fdch),a		;9023
	ret			;9026
L_9027:
	pop hl			;9027
	inc hl			;9028
	res 3,(ix+00dh)		;9029
	ld a,(hl)			;902d
	ld (09fddh),a		;902e
	ld de,09fdch		;9031
	ld a,(de)			;9034
	set 5,a		;9035
	ld (de),a			;9037
	jp L_903C		;9038
L_903B:
	pop hl			;903b
L_903C:
	inc hl			;903c
	ld a,(hl)			;903d
	ld (09fdfh),a		;903e
	ld de,09fdch		;9041
	ld a,(de)			;9044
	set 6,a		;9045
	ld (de),a			;9047
	jp L_904C		;9048
L_904B:
	pop hl			;904b
L_904C:
	inc hl			;904c
	ld a,(hl)			;904d
	ld (09fdeh),a		;904e
	ld de,09fdch		;9051
	ld a,(de)			;9054
	set 7,a		;9055
	ld (de),a			;9057
	set 2,(ix+00dh)		;9058
	ret			;905c
L_905D:
	pop hl			;905d
	ld de,09fdch		;905e
	xor a			;9061
	ld (de),a			;9062
	ld a,(ix+00dh)		;9063
	and 0f3h		;9066
	ld (ix+00dh),a		;9068
	ret			;906b
L_906C:
	pop hl			;906c
	inc hl			;906d
	ld a,(hl)			;906e
	ld (ix+014h),a		;906f
	xor a			;9072
	ld (ix+02ch),a		;9073
	ret			;9076
L_9077:
	pop hl			;9077
	inc hl			;9078
	ld a,(hl)			;9079
	and 0f0h		;907a
	jr z,L_908B		;907c
	rrca			;907e
	rrca			;907f
	rrca			;9080
	rrca			;9081
	ld (ix+036h),a		;9082
	set 0,(ix+030h)		;9085
	jr L_908F		;9089
L_908B:
	res 0,(ix+030h)		;908b
L_908F:
	ld a,(hl)			;908f
	and 00fh		;9090
	ld (ix+015h),a		;9092
	ret			;9095
L_9096:
	pop hl			;9096
	inc hl			;9097
	ld a,(ix+00fh)		;9098
	and 080h		;909b
	ld (ix+00fh),a		;909d
	ld a,(hl)			;90a0
	and 0f0h		;90a1
	rrca			;90a3
	rrca			;90a4
	rrca			;90a5
	rrca			;90a6
	cp 008h		;90a7
	jp nc,L_90B0		;90a9
	set 2,(ix+00fh)		;90ac
L_90B0:
	res 3,a		;90b0
	inc a			;90b2
	bit 2,(ix+00fh)		;90b3
	jp nz,L_90BE		;90b7
	set 1,(ix+00fh)		;90ba
L_90BE:
	ld (ix+021h),a		;90be
	ld a,(hl)			;90c1
	and 00fh		;90c2
	cp 008h		;90c4
	jp c,L_90CD		;90c6
	set 4,(ix+00fh)		;90c9
L_90CD:
	res 3,a		;90cd
	inc a			;90cf
	ld (ix+022h),a		;90d0
	inc hl			;90d3
	ld a,(hl)			;90d4
	and 0f0h		;90d5
	rrca			;90d7
	rrca			;90d8
	rrca			;90d9
	rrca			;90da
	ld (ix+023h),a		;90db
	ld a,(hl)			;90de
	and 00fh		;90df
	ld (ix+024h),a		;90e1
	set 0,(ix+00fh)		;90e4
	ret			;90e8
L_90E9:
	pop hl			;90e9
	ld a,(ix+00fh)		;90ea
	and 080h		;90ed
	ld (ix+00fh),a		;90ef
	ret			;90f2
L_90F3:
	pop hl			;90f3
	inc hl			;90f4
	ld a,(hl)			;90f5
	and 0f0h		;90f6
	rrca			;90f8
	rrca			;90f9
	rrca			;90fa
	rrca			;90fb
	jp z,L_910D		;90fc
	ld (ix+035h),a		;90ff
	ld a,(hl)			;9102
	and 00fh		;9103
	ld (ix+025h),a		;9105
	set 0,(ix+030h)		;9108
	ret			;910c
L_910D:
	res 0,(ix+030h)		;910d
	ld a,(hl)			;9111
	ld (ix+025h),a		;9112
	ret			;9115
L_9116:
	pop hl			;9116
	inc hl			;9117
	ld a,(hl)			;9118
	ld (ix+026h),a		;9119
	set 1,(ix+00eh)		;911c
	ret			;9120
L_9121:
	pop hl			;9121
	res 1,(ix+00eh)		;9122
	ret			;9126
L_9127:
	pop hl			;9127
	ld a,(ix+00eh)		;9128
	and 0e2h		;912b
	ld (ix+00eh),a		;912d
	ret			;9130
L_9131:
	pop hl			;9131
	inc hl			;9132
	ld a,(ix+00eh)		;9133
	or 014h		;9136
	ld (ix+00eh),a		;9138
	ld a,(hl)			;913b
	and 00fh		;913c
	ld (ix+01ch),a		;913e
	ld a,(hl)			;9141
	and 0f0h		;9142
	rrca			;9144
	rrca			;9145
	rrca			;9146
	rrca			;9147
	ld (ix+01bh),a		;9148
	ret			;914b
L_914C:
	pop hl			;914c
	inc hl			;914d
	ld a,(hl)			;914e
	ld (ix+01ah),a		;914f
	ld a,(ix+00eh)		;9152
	or 00ch		;9155
	ld (ix+00eh),a		;9157
	ret			;915a
L_915B:
	pop hl			;915b
	res 3,(ix+00eh)		;915c
	ret			;9160
L_9161:
	pop hl			;9161
	ret			;9162
L_9163:
	pop hl			;9163
	ret			;9164
L_9165:
	pop hl			;9165
	ret			;9166
L_9167:
	pop hl			;9167
	inc hl			;9168
	ld a,(hl)			;9169
	bit 7,a		;916a
	jr nz,L_9191		;916c
	set 7,(ix+00fh)		;916e
	res 7,(ix+00dh)		;9172
	res 6,(ix+00dh)		;9176
	res 3,(ix+03ch)		;917a
L_917E:
	ld de,096feh		;917e
	add a,a			;9181
	add a,e			;9182
	ld e,a			;9183
	jr nc,L_9187		;9184
	inc d			;9186
L_9187:
	ld a,(de)			;9187
	ld (ix+027h),a		;9188
	inc de			;918b
	ld a,(de)			;918c
	ld (ix+028h),a		;918d
	ret			;9190
L_9191:
	set 7,(ix+00fh)		;9191
	set 6,(ix+00dh)		;9195
	set 7,(ix+00dh)		;9199
	res 3,(ix+03ch)		;919d
	ld a,(hl)			;91a1
	and 07fh		;91a2
	call L_917E		;91a4
	inc hl			;91a7
	ld a,(hl)			;91a8
	and 03fh		;91a9
	ld (ix+032h),a		;91ab
	ret			;91ae
L_91AF:
	pop hl			;91af
	inc hl			;91b0
	ld a,(hl)			;91b1
	ld e,a			;91b2
	inc hl			;91b3
	ld (ix+007h),l		;91b4
	ld (ix+008h),h		;91b7
	ld a,(hl)			;91ba
	ld d,a			;91bb
	sbc hl,de		;91bc
	ret			;91be
L_91BF:
	pop hl			;91bf
	ld l,(ix+007h)		;91c0
	ld h,(ix+008h)		;91c3
	ret			;91c6
L_91C7:
	pop hl			;91c7
	inc hl			;91c8
	ld a,(ix+005h)		;91c9
	inc a			;91cc
	cp (hl)			;91cd
	jr z,L_91D5		;91ce
	ld (ix+005h),a		;91d0
	jr L_91E8		;91d3
L_91D5:
	inc hl			;91d5
	inc hl			;91d6
	ld (ix+005h),000h		;91d7
	ret			;91db
L_91DC:
	pop hl			;91dc
	inc hl			;91dd
	ld a,(ix+006h)		;91de
	inc a			;91e1
	cp (hl)			;91e2
	jr z,L_91F2		;91e3
	ld (ix+006h),a		;91e5
L_91E8:
	inc hl			;91e8
	ld a,(hl)			;91e9
	ld e,a			;91ea
	inc hl			;91eb
	ld a,(hl)			;91ec
	ld d,a			;91ed
	sbc hl,de		;91ee
	inc hl			;91f0
	ret			;91f1
L_91F2:
	inc hl			;91f2
	inc hl			;91f3
	ld (ix+006h),000h		;91f4
	ret			;91f8
L_91F9:
	pop hl			;91f9
	call L_91E8		;91fa
	dec hl			;91fd
	ret			;91fe
L_91FF:
	pop hl			;91ff
	inc hl			;9200
	ld b,(ix+009h)		;9201
	ld a,(hl)			;9204
	ld (ix+009h),a		;9205
	cp 001h		;9208
	ld a,b			;920a
	jp z,L_9225		;920b
	cp 001h		;920e
	ret nz			;9210
	ld a,(ix+00eh)		;9211
	ld (ix+02ah),a		;9214
	ld a,(ix+00fh)		;9217
	ld (ix+02bh),a		;921a
	xor a			;921d
	ld (ix+00eh),a		;921e
	ld (ix+00fh),a		;9221
	ret			;9224
L_9225:
	cp 001h		;9225
	ret z			;9227
	ld a,(ix+02ah)		;9228
	ld (ix+00eh),a		;922b
	ld a,(ix+02bh)		;922e
	ld (ix+00fh),a		;9231
	ret			;9234
L_9235:
	call L_923B		;9235
	jp L_933E		;9238
L_923B:
	call L_924A		;923b
	call L_9260		;923e
	call L_92AB		;9241
	call L_92D2		;9244
	jp L_92FF		;9247
L_924A:
	ld hl,09de5h		;924a
	ld a,(hl)			;924d
	and 001h		;924e
	jr z,L_925F		;9250
	ld hl,09e5fh		;9252
	ld a,(hl)			;9255
	and 001h		;9256
	jr z,L_925F		;9258
	ld hl,09de5h		;925a
	res 0,(hl)		;925d
L_925F:
	ret			;925f
L_9260:
	ld b,000h		;9260
	ld c,008h		;9262
	ld hl,09de2h		;9264
	call L_9273		;9267
	ld hl,09e1fh		;926a
	call L_9273		;926d
	ld hl,09e5ch		;9270
L_9273:
	ld e,(hl)			;9273
	ld a,b			;9274
	call 00093h		;9275   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;9278
	inc b			;9279
	ld e,(hl)			;927a
	ld a,b			;927b
	call 00093h		;927c   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;927f
	ld e,(hl)			;9280
	ld a,(0dbc7h)		;9281
	or a			;9284
	jr z,L_929B		;9285
	push hl			;9287
	ld a,e			;9288
	ld de,00028h		;9289
	bit 4,a		;928c
	jr nz,L_9299		;928e
	sub 004h		;9290
	jr c,L_9298		;9292
	add hl,de			;9294
	cp (hl)			;9295
	jr nc,L_9299		;9296
L_9298:
	ld a,(hl)			;9298
L_9299:
	ld e,a			;9299
	pop hl			;929a
L_929B:
	ld a,c			;929b
	inc b			;929c
	inc c			;929d
	inc hl			;929e
	bit 3,(hl)		;929f
	ret nz			;92a1
	call 00093h		;92a2   ; BIOS WRTPSG - Writes data to PSG-register
	bit 2,(hl)		;92a5
	ret z			;92a7
	set 3,(hl)		;92a8
	ret			;92aa
L_92AB:
	ld hl,09fdch		;92ab
	bit 0,(hl)		;92ae
	jr z,L_92BF		;92b0
	res 0,(hl)		;92b2
	set 1,(hl)		;92b4
	ld a,(09fdah)		;92b6
	ld e,a			;92b9
	ld a,006h		;92ba
	jp 00093h		;92bc   ; BIOS WRTPSG - Writes data to PSG-register
L_92BF:
	bit 1,(hl)		;92bf
	ret nz			;92c1
	bit 2,(hl)		;92c2
	ret z			;92c4
	res 2,(hl)		;92c5
	set 3,(hl)		;92c7
	ld a,(09fdbh)		;92c9
	ld e,a			;92cc
	ld a,006h		;92cd
	jp 00093h		;92cf   ; BIOS WRTPSG - Writes data to PSG-register
L_92D2:
	ld hl,09fdch		;92d2
	bit 7,(hl)		;92d5
	ret z			;92d7
	res 7,(hl)		;92d8
	ld a,(09fdeh)		;92da
	ld e,a			;92dd
	ld a,00bh		;92de
	call 00093h		;92e0   ; BIOS WRTPSG - Writes data to PSG-register
	bit 6,(hl)		;92e3
	ret z			;92e5
	res 6,(hl)		;92e6
	ld a,(09fdfh)		;92e8
	ld e,a			;92eb
	ld a,00ch		;92ec
	call 00093h		;92ee   ; BIOS WRTPSG - Writes data to PSG-register
	bit 5,(hl)		;92f1
	ret z			;92f3
	res 5,(hl)		;92f4
	ld a,(09fddh)		;92f6
	ld e,a			;92f9
	ld a,00dh		;92fa
	jp 00093h		;92fc   ; BIOS WRTPSG - Writes data to PSG-register
L_92FF:
	ld hl,09de5h		;92ff
	ld a,(hl)			;9302
	ld hl,09332h		;9303
	call L_932B		;9306
	ld b,(hl)			;9309
	ld hl,09e22h		;930a
	ld a,(hl)			;930d
	ld hl,09336h		;930e
	call L_932B		;9311
	ld c,(hl)			;9314
	ld hl,09e5fh		;9315
	ld a,(hl)			;9318
	ld hl,0933ah		;9319
	call L_932B		;931c
	ld a,(hl)			;931f
	or b			;9320
	or c			;9321
L_9322:
	ld e,a			;9322
	ld (09fd8h),a		;9323
	ld a,007h		;9326
	jp 00093h		;9328   ; BIOS WRTPSG - Writes data to PSG-register
L_932B:
	and 003h		;932b
	ld e,a			;932d
	ld d,000h		;932e
	add hl,de			;9330
	ret			;9331

; ----------------------------------------------------------------------
; DATOS leido_9332: lo nombran f0D@9303 (4 bytes)
;   0x9332..0x9336  (4 bytes)
DATA_leido_9332:
	defb 089h,081h,088h,080h	; 9332

; ----------------------------------------------------------------------
; DATOS leido_9336: lo nombran f0D@930E (4 bytes)
;   0x9336..0x933a  (4 bytes)
DATA_leido_9336:
	defb 092h,082h,090h,080h	; 9336

; ----------------------------------------------------------------------
; DATOS leido_933A: lo nombran f0D@9319 (4 bytes)
;   0x933a..0x933e  (4 bytes)
DATA_leido_933A:
	defb 0a4h,084h,0a0h,080h	; 933a

; ======================================================================
; CODIGO 0x933e..0x96fe  (960 bytes)
; ======================================================================


L_933E:
	call L_934A		;933e
	call L_94C2		;9341
	call L_9514		;9344
	jp L_95DC		;9347
L_934A:
	ld ix,09fe0h		;934a
	ld bc,09fech		;934e
	ld de,09fe2h		;9351
	ld hl,09e99h		;9354
	ld a,(de)			;9357
	res 0,(ix+000h)		;9358
	cp (hl)			;935c
	jr z,L_9365		;935d
	set 0,(ix+000h)		;935f
	ld a,(hl)			;9363
	ld (de),a			;9364
L_9365:
	inc de			;9365
	inc hl			;9366
	ld a,(de)			;9367
	res 1,(ix+000h)		;9368
	cp (hl)			;936c
	jr z,L_9375		;936d
	set 1,(ix+000h)		;936f
	ld a,(hl)			;9373
	ld (de),a			;9374
L_9375:
	inc de			;9375
	inc hl			;9376
	res 2,(ix+001h)		;9377
	ld a,(bc)			;937b
	cp (hl)			;937c
	jr z,L_939C		;937d
	set 2,(ix+001h)		;937f
	ld a,(0dbc7h)		;9383
	or a			;9386
	jr z,L_939A		;9387
	push hl			;9389
	ld a,(hl)			;938a
	sub 004h		;938b
	ld hl,09e9ch		;938d
	jr c,L_9395		;9390
	cp (hl)			;9392
	jr nc,L_9396		;9393
L_9395:
	ld a,(hl)			;9395
L_9396:
	ld (bc),a			;9396
	pop hl			;9397
	jr L_939C		;9398
L_939A:
	ld a,(hl)			;939a
	ld (bc),a			;939b
L_939C:
	inc bc			;939c
	ld hl,09ed6h		;939d
	ld a,(de)			;93a0
	res 2,(ix+000h)		;93a1
	cp (hl)			;93a5
	jr z,L_93AE		;93a6
	set 2,(ix+000h)		;93a8
	ld a,(hl)			;93ac
	ld (de),a			;93ad
L_93AE:
	inc de			;93ae
	inc hl			;93af
	ld a,(de)			;93b0
	res 3,(ix+000h)		;93b1
	cp (hl)			;93b5
	jr z,L_93BE		;93b6
	set 3,(ix+000h)		;93b8
	ld a,(hl)			;93bc
	ld (de),a			;93bd
L_93BE:
	inc de			;93be
	inc hl			;93bf
	res 3,(ix+001h)		;93c0
	ld a,(bc)			;93c4
	cp (hl)			;93c5
	jr z,L_93E5		;93c6
	set 3,(ix+001h)		;93c8
	ld a,(0dbc7h)		;93cc
	or a			;93cf
	jr z,L_93E3		;93d0
	push hl			;93d2
	ld a,(hl)			;93d3
	sub 004h		;93d4
	ld hl,09ed9h		;93d6
	jr c,L_93DE		;93d9
	cp (hl)			;93db
	jr nc,L_93DF		;93dc
L_93DE:
	ld a,(hl)			;93de
L_93DF:
	ld (bc),a			;93df
	pop hl			;93e0
	jr L_93E5		;93e1
L_93E3:
	ld a,(hl)			;93e3
	ld (bc),a			;93e4
L_93E5:
	inc bc			;93e5
	ld hl,09f13h		;93e6
	ld a,(de)			;93e9
	res 4,(ix+000h)		;93ea
	cp (hl)			;93ee
	jr z,L_93F7		;93ef
	set 4,(ix+000h)		;93f1
	ld a,(hl)			;93f5
	ld (de),a			;93f6
L_93F7:
	inc de			;93f7
	inc hl			;93f8
	ld a,(de)			;93f9
	res 5,(ix+000h)		;93fa
	cp (hl)			;93fe
	jr z,L_9407		;93ff
	set 5,(ix+000h)		;9401
	ld a,(hl)			;9405
	ld (de),a			;9406
L_9407:
	inc de			;9407
	inc hl			;9408
	res 4,(ix+001h)		;9409
	ld a,(bc)			;940d
	cp (hl)			;940e
	jr z,L_942E		;940f
	set 4,(ix+001h)		;9411
	ld a,(0dbc7h)		;9415
	or a			;9418
	jr z,L_942C		;9419
	push hl			;941b
	ld a,(hl)			;941c
	sub 004h		;941d
	ld hl,09f16h		;941f
	jr c,L_9427		;9422
	cp (hl)			;9424
	jr nc,L_9428		;9425
L_9427:
	ld a,(hl)			;9427
L_9428:
	ld (bc),a			;9428
	pop hl			;9429
	jr L_942E		;942a
L_942C:
	ld a,(hl)			;942c
	ld (bc),a			;942d
L_942E:
	inc bc			;942e
	ld hl,09f50h		;942f
	ld a,(de)			;9432
	res 6,(ix+000h)		;9433
	cp (hl)			;9437
	jr z,L_9440		;9438
	set 6,(ix+000h)		;943a
	ld a,(hl)			;943e
	ld (de),a			;943f
L_9440:
	inc de			;9440
	inc hl			;9441
	ld a,(de)			;9442
	res 7,(ix+000h)		;9443
	cp (hl)			;9447
	jr z,L_9450		;9448
	set 7,(ix+000h)		;944a
	ld a,(hl)			;944e
	ld (de),a			;944f
L_9450:
	inc de			;9450
	inc hl			;9451
	res 5,(ix+001h)		;9452
	ld a,(bc)			;9456
	cp (hl)			;9457
	jr z,L_9477		;9458
	set 5,(ix+001h)		;945a
	ld a,(0dbc7h)		;945e
	or a			;9461
	jr z,L_9475		;9462
	push hl			;9464
	ld a,(hl)			;9465
	sub 004h		;9466
	ld hl,09f53h		;9468
	jr c,L_9470		;946b
	cp (hl)			;946d
	jr nc,L_9471		;946e
L_9470:
	ld a,(hl)			;9470
L_9471:
	ld (bc),a			;9471
	pop hl			;9472
	jr L_9477		;9473
L_9475:
	ld a,(hl)			;9475
	ld (bc),a			;9476
L_9477:
	inc bc			;9477
	ld hl,09f8dh		;9478
	ld a,(de)			;947b
	res 0,(ix+001h)		;947c
	cp (hl)			;9480
	jr z,L_9489		;9481
	set 0,(ix+001h)		;9483
	ld a,(hl)			;9487
	ld (de),a			;9488
L_9489:
	inc de			;9489
	inc hl			;948a
	ld a,(de)			;948b
	res 1,(ix+001h)		;948c
	cp (hl)			;9490
	jr z,L_9499		;9491
	set 1,(ix+001h)		;9493
	ld a,(hl)			;9497
	ld (de),a			;9498
L_9499:
	inc de			;9499
	inc hl			;949a
	res 6,(ix+001h)		;949b
	ld a,(bc)			;949f
	cp (hl)			;94a0
	jr z,L_94C0		;94a1
	set 6,(ix+001h)		;94a3
	ld a,(0dbc7h)		;94a7
	or a			;94aa
	jr z,L_94BE		;94ab
	push hl			;94ad
	ld a,(hl)			;94ae
	sub 004h		;94af
	ld hl,09f90h		;94b1
	jr c,L_94B9		;94b4
	cp (hl)			;94b6
	jr nc,L_94BA		;94b7
L_94B9:
	ld a,(hl)			;94b9
L_94BA:
	ld (bc),a			;94ba
	pop hl			;94bb
	jr L_94C0		;94bc
L_94BE:
	ld a,(hl)			;94be
	ld (bc),a			;94bf
L_94C0:
	inc bc			;94c0
	ret			;94c1
L_94C2:
	ld e,000h		;94c2
	ld hl,09e9ch		;94c4
	ld c,001h		;94c7
	ld a,(hl)			;94c9
	or a			;94ca
	jr z,L_94CE		;94cb
	ld a,c			;94cd
L_94CE:
	or e			;94ce
	ld e,a			;94cf
	ld hl,09ed9h		;94d0
	sla c		;94d3
	ld a,(hl)			;94d5
	or a			;94d6
	jr z,L_94DA		;94d7
	ld a,c			;94d9
L_94DA:
	or e			;94da
	ld e,a			;94db
	ld hl,09f16h		;94dc
	sla c		;94df
	ld a,(hl)			;94e1
	or a			;94e2
	jr z,L_94E6		;94e3
	ld a,c			;94e5
L_94E6:
	or e			;94e6
	ld e,a			;94e7
	ld hl,09f53h		;94e8
	sla c		;94eb
	ld a,(hl)			;94ed
	or a			;94ee
	jr z,L_94F2		;94ef
	ld a,c			;94f1
L_94F2:
	or e			;94f2
	ld e,a			;94f3
	ld hl,09f90h		;94f4
	sla c		;94f7
	ld a,(hl)			;94f9
	or a			;94fa
	jr z,L_94FE		;94fb
	ld a,c			;94fd
L_94FE:
	or e			;94fe
	ld e,a			;94ff
	ld hl,09ff1h		;9500
	ld a,(hl)			;9503
	cp e			;9504
	jr z,L_950E		;9505
	ld (hl),e			;9507
	ld hl,09fe1h		;9508
	set 7,(hl)		;950b
	ret			;950d
L_950E:
	ld hl,09fe1h		;950e
	res 7,(hl)		;9511
	ret			;9513
L_9514:
	ld ix,09fe0h		;9514
	ld hl,09fe2h		;9518
	ld de,0b8a0h		;951b
	bit 0,(ix+000h)		;951e
	jr z,L_9527		;9522
	call L_95C8		;9524
L_9527:
	inc hl			;9527
	inc de			;9528
	bit 1,(ix+000h)		;9529
	jr z,L_9532		;952d
	call L_95C8		;952f
L_9532:
	inc hl			;9532
	inc de			;9533
	bit 2,(ix+000h)		;9534
	jr z,L_953D		;9538
	call L_95C8		;953a
L_953D:
	inc hl			;953d
	inc de			;953e
	bit 3,(ix+000h)		;953f
	jr z,L_9548		;9543
	call L_95C8		;9545
L_9548:
	inc hl			;9548
	inc de			;9549
	bit 4,(ix+000h)		;954a
	jr z,L_9553		;954e
	call L_95C8		;9550
L_9553:
	inc hl			;9553
	inc de			;9554
	bit 5,(ix+000h)		;9555
	jr z,L_955E		;9559
	call L_95C8		;955b
L_955E:
	inc hl			;955e
	inc de			;955f
	bit 6,(ix+000h)		;9560
	jr z,L_9569		;9564
	call L_95C8		;9566
L_9569:
	inc hl			;9569
	inc de			;956a
	bit 7,(ix+000h)		;956b
	jr z,L_9574		;956f
	call L_95C8		;9571
L_9574:
	inc hl			;9574
	inc de			;9575
	bit 0,(ix+001h)		;9576
	jr z,L_957F		;957a
	call L_95C8		;957c
L_957F:
	inc hl			;957f
	inc de			;9580
	bit 1,(ix+001h)		;9581
	jr z,L_958A		;9585
	call L_95C8		;9587
L_958A:
	inc hl			;958a
	inc de			;958b
	bit 2,(ix+001h)		;958c
	jr z,L_9595		;9590
	call L_95C8		;9592
L_9595:
	inc hl			;9595
	inc de			;9596
	bit 3,(ix+001h)		;9597
	jr z,L_95A0		;959b
	call L_95C8		;959d
L_95A0:
	inc hl			;95a0
	inc de			;95a1
	bit 4,(ix+001h)		;95a2
	jr z,L_95AB		;95a6
	call L_95C8		;95a8
L_95AB:
	inc hl			;95ab
	inc de			;95ac
	bit 5,(ix+001h)		;95ad
	jr z,L_95B6		;95b1
	call L_95C8		;95b3
L_95B6:
	inc hl			;95b6
	inc de			;95b7
	bit 6,(ix+001h)		;95b8
	jr z,L_95C1		;95bc
	call L_95C8		;95be
L_95C1:
	inc hl			;95c1
	inc de			;95c2
	bit 7,(ix+001h)		;95c3
	ret z			;95c7
L_95C8:
	ld a,(hl)			;95c8
	ld c,a			;95c9
	call 0c2edh		;95ca
	ld a,080h		;95cd
	ld (0b000h),a		;95cf
	ld a,c			;95d2
	ld (de),a			;95d3
	ld a,007h		;95d4
	ld (0b000h),a		;95d6
	jp 0c2fbh		;95d9
L_95DC:
	ld ix,09e8fh		;95dc
	bit 7,(ix+00fh)		;95e0
	jr z,L_960A		;95e4
	res 7,(ix+00fh)		;95e6
	ld e,(ix+027h)		;95ea
	ld d,(ix+028h)		;95ed
	bit 6,(ix+00dh)		;95f0
	jr z,L_9603		;95f4
	set 7,(ix+00fh)		;95f6
	ex de,hl			;95fa
	ld de,0b800h		;95fb
	call L_96DF		;95fe
	jr L_960A		;9601
L_9603:
	ex de,hl			;9603
	ld de,0b800h		;9604
	call L_96BB		;9607
L_960A:
	ld ix,09ecch		;960a
	bit 7,(ix+00fh)		;960e
	jr z,L_9638		;9612
	res 7,(ix+00fh)		;9614
	ld e,(ix+027h)		;9618
	ld d,(ix+028h)		;961b
	bit 6,(ix+00dh)		;961e
	jr z,L_9631		;9622
	set 7,(ix+00fh)		;9624
	ex de,hl			;9628
	ld de,0b820h		;9629
	call L_96DF		;962c
	jr L_9638		;962f
L_9631:
	ex de,hl			;9631
	ld de,0b820h		;9632
	call L_96BB		;9635
L_9638:
	ld ix,09f09h		;9638
	bit 7,(ix+00fh)		;963c
	jr z,L_9666		;9640
	res 7,(ix+00fh)		;9642
	ld e,(ix+027h)		;9646
	ld d,(ix+028h)		;9649
	bit 6,(ix+00dh)		;964c
	jr z,L_965F		;9650
	set 7,(ix+00fh)		;9652
	ex de,hl			;9656
	ld de,0b840h		;9657
	call L_96DF		;965a
	jr L_9666		;965d
L_965F:
	ex de,hl			;965f
	ld de,0b840h		;9660
	call L_96BB		;9663
L_9666:
	ld ix,09f46h		;9666
	bit 7,(ix+00fh)		;966a
	jr z,L_9694		;966e
	res 7,(ix+00fh)		;9670
	ld e,(ix+027h)		;9674
	ld d,(ix+028h)		;9677
	bit 6,(ix+00dh)		;967a
	jr z,L_968D		;967e
	set 7,(ix+00fh)		;9680
	ex de,hl			;9684
	ld de,0b860h		;9685
	call L_96DF		;9688
	jr L_9694		;968b
L_968D:
	ex de,hl			;968d
	ld de,0b860h		;968e
	call L_96BB		;9691
L_9694:
	ld ix,09f83h		;9694
	bit 7,(ix+00fh)		;9698
	ret z			;969c
	res 7,(ix+00fh)		;969d
	ld e,(ix+027h)		;96a1
	ld d,(ix+028h)		;96a4
	bit 6,(ix+00dh)		;96a7
	jr z,L_96B7		;96ab
	set 7,(ix+00fh)		;96ad
	ex de,hl			;96b1
	ld de,0b880h		;96b2
	jr L_96DF		;96b5
L_96B7:
	ex de,hl			;96b7
	ld de,0b880h		;96b8
L_96BB:
	call 0c2edh		;96bb
	ld a,080h		;96be
	ld (0b000h),a		;96c0
	xor a			;96c3
	ld (0b8afh),a		;96c4
	ld b,020h		;96c7
L_96C9:
	ld a,(hl)			;96c9
	ld (de),a			;96ca
	inc hl			;96cb
	inc de			;96cc
	djnz L_96C9		;96cd
	ld hl,0b8afh		;96cf
	ld de,09ff1h		;96d2
	ld a,(de)			;96d5
	ld (hl),a			;96d6
	ld a,007h		;96d7
	ld (0b000h),a		;96d9
	jp 0c2fbh		;96dc
L_96DF:
	call 0c2edh		;96df
	ld a,080h		;96e2
	ld (0b000h),a		;96e4
	ld b,020h		;96e7
L_96E9:
	ld a,(hl)			;96e9
	ld (de),a			;96ea
	ld a,l			;96eb
	add a,(ix+031h)		;96ec
	ld l,a			;96ef
	jr nc,L_96F3		;96f0
	inc h			;96f2
L_96F3:
	inc de			;96f3
	djnz L_96E9		;96f4
	ld a,007h		;96f6
	ld (0b000h),a		;96f8
	jp 0c2fbh		;96fb

; ----------------------------------------------------------------------
; DATOS leido_96FE: lo nombran f0D@917E (1116 bytes)
;   0x96fe..0x9b5a  (1116 bytes)
DATA_leido_96FE:
	defb 0cah,097h,0cah,097h,0cah,097h,0eah,097h,00ah,098h,02ah,098h,06ah,098h,08ah,098h	; 96fe  ..........*.j...
	defb 05ah,098h,03ah,098h,09ah,098h,08ah,098h,0bah,098h,0dah,098h,0fah,098h,01ah,099h	; 970e  Z.:.............
	defb 01ah,099h,03ah,099h,03ah,099h,0cah,097h,05eh,097h,07eh,097h,05ah,099h,07ah,099h	; 971e  ..:.:...^.~.Z.z.
	defb 07ah,099h,07ah,099h,07ah,099h,09ah,099h,09ah,099h,09ah,099h,0cah,097h,0bah,099h	; 972e  z.z.z...........
	defb 0bah,099h,0bah,099h,0dah,099h,0dah,099h,0fah,099h,0fah,099h,01ah,09ah,03ah,09ah	; 973e  ..............:.
	defb 05ah,09ah,07ah,09ah,07ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah,09ah	; 974e  Z.z.z...........
	defb 000h,030h,050h,060h,070h,060h,050h,030h,000h,0d0h,0b0h,0a0h,090h,0a0h,0b0h,0d0h	; 975e  .0P`p`P0........
	defb 000h,040h,060h,070h,060h,040h,000h,0c0h,0a0h,090h,0a0h,0c0h,000h,070h,000h,090h	; 976e  .@`p`@.......p..
	defb 030h,050h,050h,030h,000h,000h,010h,040h,060h,070h,060h,030h,0f0h,0e0h,0e0h,000h	; 977e  0PP0...@`p`0....
	defb 020h,020h,010h,0c0h,0a0h,090h,0a0h,0c0h,000h,000h,0d0h,0b0h,0b0h,0d0h,000h,000h	; 978e    ..............
	defb 09ah,09ah,09ah,09ah,09ah,09ah,0bah,09ah,0bah,09ah,0dah,09ah,0dah,09ah,0fah,09ah	; 979e  ................
	defb 0fah,09ah,0fah,09ah,0fah,09ah,0fah,09ah,0fah,09ah,0fah,09ah,01ah,09bh,01ah,09bh	; 97ae  ................
	defb 01ah,09bh,01ah,09bh,03ah,09bh,03ah,09bh,03ah,09bh,03ah,09bh,000h,0f8h,0f0h,0e8h	; 97be  ....:.:.:.:.....
	defb 0e0h,0d8h,0d0h,0c8h,0c0h,0b8h,0b0h,0a8h,0a0h,098h,090h,088h,080h,078h,070h,068h	; 97ce  .............xph
	defb 060h,058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h,0f0h,0e0h,0d0h	; 97de  `XPH@80( .......
	defb 0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h,000h,0f0h,0e0h,0d0h	; 97ee  .....p`P@0 .....
	defb 0c0h,0b0h,0a0h,090h,080h,070h,060h,050h,040h,030h,020h,010h,000h,04eh,062h,06dh	; 97fe  .....p`P@0 ..Nbm
	defb 075h,07ah,07dh,07eh,07fh,07eh,07dh,07ah,075h,06dh,062h,04eh,000h,0b1h,09dh,092h	; 980e  uz}~.~}zumbN....
	defb 08ah,085h,082h,081h,080h,081h,082h,085h,08ah,092h,09dh,0b1h,000h,0e7h,0cfh,0b9h	; 981e  ................
	defb 0a6h,096h,08bh,083h,080h,083h,08bh,096h,0a6h,0b9h,0cfh,0e7h,000h,019h,031h,047h	; 982e  ..............1G
	defb 05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,000h,0e0h,0c0h,0a0h	; 983e  Zju}.}ujZG1.....
	defb 080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,07fh,060h,040h,020h,000h,019h,031h,047h	; 984e  ..... @`.`@ ..1G
	defb 05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,000h,0f0h,0e0h,0d0h	; 985e  Zju}.}ujZG1.....
	defb 0c0h,0b0h,0a0h,090h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h	; 986e  .............. 0
	defb 040h,050h,060h,070h,07fh,070h,060h,050h,040h,030h,020h,010h,080h,0a0h,0c0h,0e0h	; 987e  @P`p.p`P@0 .....
	defb 000h,020h,040h,060h,080h,0a0h,0c0h,0e0h,000h,020h,040h,060h,000h,019h,031h,047h	; 988e  . @`..... @`..1G
	defb 05ah,06ah,075h,07dh,07fh,07dh,075h,06ah,05ah,047h,031h,019h,080h,090h,0a0h,0b0h	; 989e  Zju}.}ujZG1.....
	defb 0c0h,0d0h,0e0h,0f0h,000h,010h,020h,030h,040h,050h,060h,070h,001h,02ah,040h,050h	; 98ae  ...... 0@P`p.*@P
	defb 05ch,068h,070h,078h,07fh,078h,070h,068h,05ch,050h,040h,02ah,0ffh,0d6h,0c0h,0b0h	; 98be  \hpx.xph\P@*....
	defb 0a4h,098h,090h,088h,081h,088h,090h,098h,0a4h,0b0h,0c0h,0d6h,000h,040h,07fh,040h	; 98ce  .............@.@
	defb 001h,0c0h,081h,0c0h,001h,040h,07fh,040h,001h,0c0h,001h,040h,001h,0e0h,001h,020h	; 98de  .....@.@...@...
	defb 001h,0f0h,001h,010h,001h,0ffh,0ffh,0ffh,0ffh,040h,040h,040h,078h,070h,068h,060h	; 98ee  .........@@@xph`
	defb 058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h,078h,070h,068h,060h	; 98fe  XPH@80( ....xph`
	defb 058h,050h,048h,040h,038h,030h,028h,020h,018h,010h,008h,000h,000h,040h,07fh,040h	; 990e  XPH@80( .....@.@
	defb 001h,010h,020h,02dh,037h,044h,04eh,059h,063h,06ch,073h,078h,07ch,07fh,07ch,078h	; 991e  .. -7DNYclsx|.|x
	defb 073h,06ch,059h,04eh,044h,037h,02dh,020h,010h,003h,002h,001h,000h,040h,07fh,040h	; 992e  slYND7- .....@.@
	defb 000h,0c0h,0ffh,0c0h,005h,0ebh,0d6h,0c3h,0b9h,0afh,0a4h,09ch,095h,08fh,089h,084h	; 993e  ................
	defb 081h,084h,089h,08fh,095h,09ch,0a4h,0afh,0b9h,0c3h,0d6h,0eah,0a0h,090h,090h,0a0h	; 994e  ................
	defb 0a0h,0b0h,0b0h,0b0h,0c0h,0c0h,0d0h,0d0h,0e0h,0e0h,0f0h,0f0h,000h,000h,010h,010h	; 995e  ................
	defb 020h,020h,030h,030h,040h,040h,050h,050h,060h,060h,060h,050h,000h,000h,000h,000h	; 996e    00@@PP```P....
	defb 000h,000h,000h,000h,07fh,080h,07fh,080h,07fh,080h,07fh,080h,000h,000h,000h,000h	; 997e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,050h,020h	; 998e  .............pP
	defb 050h,070h,030h,000h,050h,07fh,060h,010h,030h,040h,000h,0b0h,010h,060h,000h,0e0h	; 999e  Pp0.P.`.0@...`..
	defb 0f0h,000h,0b0h,090h,0c0h,010h,0e0h,0a0h,0c0h,0f0h,0c0h,0a0h,078h,078h,078h,078h	; 99ae  ............xxxx
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 99be  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,0b0h,0c0h,010h	; 99ce  ................
	defb 01ah,02ah,02ch,01ah,000h,0e0h,0d0h,0e0h,022h,053h,070h,075h,070h,031h,0eah,080h	; 99de  .*,....."Spup1..
	defb 088h,08ah,08ch,08eh,000h,07fh,075h,073h,062h,000h,0c0h,090h,000h,000h,000h,000h	; 99ee  ......usb.......
	defb 000h,070h,070h,000h,000h,080h,080h,080h,000h,000h,000h,000h,070h,070h,070h,000h	; 99fe  .pp.........ppp.
	defb 080h,080h,000h,000h,000h,000h,070h,070h,000h,000h,080h,080h,000h,000h,000h,080h	; 9a0e  ......pp........
	defb 000h,070h,070h,070h,000h,000h,000h,080h,000h,000h,000h,080h,080h,080h,080h,000h	; 9a1e  .ppp............
	defb 080h,000h,000h,000h,000h,080h,080h,080h,000h,080h,080h,080h,000h,030h,0f0h,030h	; 9a2e  .............0.0
	defb 040h,050h,060h,060h,070h,079h,070h,078h,040h,000h,000h,00eh,070h,083h,060h,050h	; 9a3e  @P``pypx@...p.`P
	defb 000h,000h,000h,026h,074h,082h,084h,065h,064h,0e4h,093h,084h,070h,070h,070h,070h	; 9a4e  ...&t..ed...pppp
	defb 070h,070h,070h,070h,080h,080h,080h,080h,080h,080h,080h,080h,070h,070h,070h,080h	; 9a5e  pppp........ppp.
	defb 080h,080h,070h,070h,070h,070h,080h,080h,080h,080h,080h,080h,070h,070h,060h,080h	; 9a6e  ..pppp......pp`.
	defb 090h,090h,080h,080h,040h,040h,030h,080h,090h,090h,080h,080h,020h,020h,010h,080h	; 9a7e  ....@@0.....  ..
	defb 090h,090h,080h,080h,000h,000h,0f0h,080h,090h,090h,080h,080h,080h,0d0h,020h,07fh	; 9a8e  .............. .
	defb 040h,000h,0c0h,080h,0d0h,020h,07fh,030h,0d0h,080h,0d0h,030h,07fh,030h,0d0h,080h	; 9a9e  @.... .0...0.0..
	defb 0b0h,0e0h,018h,0e0h,0b0h,080h,090h,0a0h,0b0h,0a0h,090h,080h,080h,0aah,0c8h,000h	; 9aae  ................
	defb 024h,040h,05ch,070h,07fh,06ah,04ah,026h,000h,0d0h,0a8h,08ch,080h,0aah,0c8h,000h	; 9abe  $@\p.jJ&........
	defb 024h,040h,05ch,070h,07fh,06ah,04ah,026h,000h,0d0h,0a8h,08ch,080h,07fh,080h,090h	; 9ace  $@\p.jJ&........
	defb 0a6h,0c8h,0e2h,000h,01ah,030h,042h,054h,062h,06ch,076h,07ch,07fh,07ch,076h,06ch	; 9ade  .....0BTblv|.|vl
	defb 062h,054h,042h,030h,01ah,000h,0e2h,0c8h,0a6h,090h,08ch,084h,090h,0d0h,020h,00ch	; 9aee  bTB0.......... .
	defb 0bch,0aah,0e6h,0dch,0bch,0e3h,040h,030h,0e0h,0d0h,010h,006h,0e4h,00ch,070h,050h	; 9afe  ......@0......pP
	defb 0e0h,0d0h,010h,000h,0d0h,0f0h,040h,020h,0c4h,0c0h,0f0h,090h,080h,0a0h,0c0h,0cch	; 9b0e  ......@ ........
	defb 0c0h,0bch,0c0h,0c4h,0e0h,024h,0f0h,058h,04ch,04ah,03ch,050h,07fh,060h,040h,030h	; 9b1e  .....$.XLJ<P.`@0
	defb 040h,046h,040h,046h,03ch,020h,0c6h,0f2h,0a4h,0b4h,0b6h,0a0h,080h,07fh,050h,0f0h	; 9b2e  @F@F< ........P.
	defb 0a2h,0a0h,0a6h,0d0h,0f4h,022h,020h,044h,044h,010h,024h,022h,0e0h,0e2h,0fch,0dch	; 9b3e  ....." DD.$"....
	defb 0e0h,00ch,014h,03ch,05ch,070h,060h,030h,0f0h,090h,0f0h,0a0h	; 9b4e  ...<\p`0....

; ----------------------------------------------------------------------
; DATOS leido_9B5A: lo nombran f0D@884F (221 bytes)
;   0x9b5a..0x9c37  (221 bytes)
DATA_leido_9B5A:
	defb 06eh,09bh,075h,09bh,082h,09bh,097h,09bh,0b0h,09bh,0c8h,09bh,0e1h,09bh,0fch,09bh	; 9b5a  n.u.............
	defb 019h,09ch,028h,09ch,0e1h,001h,0e4h,000h,007h,005h,0ffh,0e3h,001h,0e4h,000h,08ah	; 9b6a  ..(.............
	defb 000h,0e1h,004h,006h,005h,004h,003h,0ffh,0e1h,001h,0e4h,014h,007h,0e2h,001h,072h	; 9b7a  ...............r
	defb 000h,0e1h,002h,0e4h,010h,003h,002h,0e1h,001h,0e4h,006h,002h,0ffh,0e2h,001h,0e5h	; 9b8a  ................
	defb 00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h,003h	; 9b9a  ..B.............
	defb 002h,002h,001h,001h,000h,0ffh,0e2h,002h,0e5h,009h,000h,0d0h,0a2h,080h,0e1h,002h	; 9baa  ................
	defb 0e4h,007h,006h,0e1h,001h,0e4h,003h,005h,004h,003h,002h,001h,000h,0ffh,0e2h,001h	; 9bba  ................
	defb 0b1h,05ah,091h,080h,081h,08ah,071h,095h,061h,0a0h,051h,0aah,041h,0b5h,031h,0c0h	; 9bca  .Z....q.a.Q.A.1.
	defb 021h,0cah,011h,0d5h,001h,0e0h,0ffh,0e2h,001h,0b1h,095h,0a1h,0c0h,091h,0cah,0b1h	; 9bda  !...............
	defb 0d5h,071h,0e0h,061h,0eah,051h,0f5h,042h,000h,032h,00ah,022h,015h,012h,020h,002h	; 9bea  .q.a.Q.B.2.".. .
	defb 030h,0ffh,0e2h,001h,0c1h,0e0h,0b2h,010h,0a2h,01ah,092h,025h,082h,030h,072h,03ah	; 9bfa  0..........%.0r:
	defb 062h,045h,052h,050h,042h,05ah,032h,065h,022h,070h,012h,07ah,002h,085h,0ffh,0e2h	; 9c0a  bERPBZ2e"p.z....
	defb 001h,0e5h,009h,000h,00ah,094h,050h,096h,000h,097h,000h,098h,000h,0ffh,0e2h,001h	; 9c1a  ......P.........
	defb 0e5h,009h,001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh	; 9c2a  .....P.......

; ----------------------------------------------------------------------
; DATOS leido_9C37: lo nombran f0D@8853 (263 bytes)
;   0x9c37..0x9d3e  (263 bytes)
DATA_leido_9C37:
	defb 04fh,09ch,055h,09ch,05bh,09ch,06fh,09ch,08eh,09ch,0a1h,09ch,0b4h,09ch,0c9h,09ch	; 9c37  O.U.[.o.........
	defb 0deh,09ch,0fah,09ch,016h,09dh,025h,09dh,0e1h,001h,0e4h,001h,009h,0ffh,0e1h,001h	; 9c47  ......%.........
	defb 0e4h,001h,007h,0ffh,0e1h,001h,0e4h,005h,005h,0e4h,002h,007h,0e4h,000h,008h,0e1h	; 9c57  ................
	defb 004h,007h,006h,005h,004h,003h,002h,0ffh,0e3h,001h,0e4h,005h,070h,00dh,0e4h,002h	; 9c67  ............p...
	defb 080h,00bh,0e4h,000h,090h,009h,0e3h,004h,080h,00bh,070h,00bh,060h,00bh,050h,00bh	; 9c77  ..........p.`.P.
	defb 040h,00bh,030h,00bh,020h,00bh,0ffh,0e1h,001h,0e4h,014h,005h,0e2h,001h,052h,000h	; 9c87  @.0. .........R.
	defb 0e1h,001h,0e4h,010h,004h,003h,0e4h,006h,002h,0ffh,0e1h,001h,0e4h,014h,006h,0e2h	; 9c97  ................
	defb 001h,062h,000h,0e1h,001h,0e4h,010h,005h,004h,0e4h,006h,002h,0ffh,0e2h,001h,072h	; 9ca7  .b.............r
	defb 030h,0e1h,002h,0e4h,005h,007h,0e1h,002h,0e4h,006h,007h,0e4h,008h,005h,0e4h,004h	; 9cb7  0...............
	defb 004h,0ffh,0e2h,001h,082h,030h,0e1h,002h,0e4h,005h,008h,0e1h,002h,0e4h,006h,008h	; 9cc7  .....0..........
	defb 0e4h,008h,006h,0e4h,004h,005h,0ffh,0e2h,001h,092h,030h,0e1h,001h,0e4h,005h,00ah	; 9cd7  ..........0.....
	defb 0e4h,006h,008h,0e4h,008h,007h,0e4h,004h,006h,0e1h,005h,0e4h,00ah,005h,004h,003h	; 9ce7  ................
	defb 002h,001h,0ffh,0e2h,001h,0a2h,030h,0e1h,001h,0e4h,005h,00ah,0e4h,006h,009h,0e4h	; 9cf7  ......0.........
	defb 008h,008h,0e4h,004h,007h,0e1h,005h,0e4h,00ah,005h,004h,003h,002h,001h,0ffh,0e2h	; 9d07  ................
	defb 001h,0e5h,009h,001h,0a0h,094h,050h,096h,000h,097h,000h,098h,000h,0ffh,0e2h,001h	; 9d17  ......P.........
	defb 0e5h,00ah,000h,042h,0c1h,0b0h,0e8h,0e1h,001h,0e4h,008h,008h,007h,006h,005h,004h	; 9d27  ...B............
	defb 003h,002h,002h,001h,001h,000h,0ffh	; 9d37

; ----------------------------------------------------------------------
; DATOS leido_9D3E: lo nombran f0D@829A (14 bytes)
;   0x9d3e..0x9d4c  (14 bytes)
DATA_leido_9D3E:
	defb 0cfh,0f0h,014h,000h,014h,000h,014h,000h,014h,000h,014h,000h,014h,000h	; 9d3e  ..............

; ----------------------------------------------------------------------
; DATOS leido_9D4C: lo nombran f0D@8293 (140 bytes)
;   0x9d4c..0x9dd8  (140 bytes)
DATA_leido_9D4C:
	defb 030h,0f0h,006h,000h,006h,000h,0ffh,030h,040h,006h,000h,04bh,000h,0feh,002h,0e2h	; 9d4c  0......0@..K....
	defb 001h,081h,0a0h,082h,010h,0e3h,001h,0e4h,01fh,0c0h,030h,0e4h,009h,090h,040h,0e4h	; 9d5c  ..........0...@.
	defb 000h,095h,000h,0e3h,001h,0e4h,002h,0c0h,010h,0e4h,008h,0c0h,013h,0e4h,018h,0b0h	; 9d6c  ................
	defb 012h,0e4h,000h,0c0h,011h,0e4h,003h,0c0h,011h,0c0h,012h,0e4h,002h,040h,010h,0e4h	; 9d7c  .............@..
	defb 008h,040h,013h,0e4h,018h,030h,012h,0e4h,000h,050h,011h,0e4h,003h,050h,011h,050h	; 9d8c  .@...0...P...P.P
	defb 012h,0ffh,0feh,002h,0f8h,028h,0e2h,001h,0c2h,0a0h,0c2h,000h,0c6h,030h,0a3h,060h	; 9d9c  .....(.......0.`
	defb 054h,090h,015h,000h,0f8h,00bh,0a1h,000h,0a0h,0e8h,0a0h,0c8h,0e0h,004h,0f8h,01dh	; 9dac  T...............
	defb 0e2h,001h,002h,000h,001h,0d0h,001h,090h,0ffh,000h,0ceh,05eh,0e7h,05eh,0e0h,05eh	; 9dbc  ...........^.^.^
	defb 0cah,05eh,03dh,05eh,036h,05eh,0d5h,05eh,0d9h,05eh,0cah,05ch	; 9dcc  .^=^6^.^.^.\

; ----------------------------------------------------------------------
; DATOS leido_9DD8: lo nombran f0D@859A, f0D@859B, f0D@8650, f0D@8651 y 2 mas
;   (1 bytes)
;   0x9dd8..0x9dd9  (1 bytes)
DATA_leido_9DD8:
	defb 0edh	; 9dd8

; ----------------------------------------------------------------------
; DATOS leido_9DD9: lo nombran f0D@8357 (9 bytes)
;   0x9dd9..0x9de2  (9 bytes)
DATA_leido_9DD9:
	defb 05dh,0f4h,05dh,0adh,05eh,02dh,05eh,0e6h,05dh	; 9dd9  ].].^-^.]

; ----------------------------------------------------------------------
; DATOS leido_9DE2: lo nombran f0D@9264 (2 bytes)
;   0x9de2..0x9de4  (2 bytes)
DATA_leido_9DE2:
	defb 0a8h,05eh	; 9de2

; ----------------------------------------------------------------------
; DATOS leido_9DE4: lo nombran f0D@854A, f0D@854F (1 bytes)
;   0x9de4..0x9de5  (1 bytes)
DATA_leido_9DE4:
	defb 09fh	; 9de4

; ----------------------------------------------------------------------
; DATOS leido_9DE5: lo nombran f0D@84BC, f0D@84C6, f0D@8514, f0D@8520 y 3 mas
;   (27 bytes)
;   0x9de5..0x9e00  (27 bytes)
DATA_leido_9DE5:
	defb 05eh,0e5h,0cdh,0afh,094h,0c3h,086h,05fh,0afh,032h,0a9h,0b5h,03ch,018h,017h,0e5h	; 9de5  ^......_.2..<...
	defb 0afh,032h,000h,0bah,0cdh,0cbh,069h,0cdh,0b2h,07eh,03eh	; 9df5  .2....i..~>
