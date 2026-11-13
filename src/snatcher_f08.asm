; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f08 (se ejecuta en 0x7000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07000


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l71b1h:	equ 0x071b1

; ======================================================================
; CODIGO 0x7000..0x71c6  (454 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== GRAFICOS DE LAS ESCENAS: lee 0x2E00 del fichero y posicion que dicen los registros (0x20-0x22) =====
; ----------------------------------------------------------------------
L_7000:
	ld de,09800h		;7000
	ld (0b582h),de		;7003
L_7007:
	xor a			;7007
	ld (087ebh),a		;7008
	inc a			;700b
	ld (0b5d5h),a		;700c
	ret			;700f
L_7010:
	xor a			;7010
	ld (0b5d4h),a		;7011
	push hl			;7014
	ld bc,00002h		;7015
	ld de,0d200h		;7018
	ld a,020h		;701b
	call 044f8h		;701d
	call L_74DC		;7020
	pop hl			;7023
	ld bc,(0d200h)		;7024
	ld de,(0b582h)		;7028
	push de			;702c
	push hl			;702d
	call L_74DC		;702e
	pop de			;7031
	call 06216h		;7032
	pop hl			;7035
	push hl			;7036
	pop iy		;7037
	ld (ix+000h),080h		;7039
	ld (ix+00ah),h		;703d
	ld (ix+009h),l		;7040
	push hl			;7043
	ld c,(hl)			;7044
	inc hl			;7045
	ld b,(hl)			;7046
	dec hl			;7047
	add hl,bc			;7048
	ld a,(0b5d3h)		;7049
	and a			;704c
	jr nz,L_7052		;704d
	ld (0b582h),hl		;704f
L_7052:
	ld a,(0b5d5h)		;7052
	ld (ix+008h),a		;7055
	call L_79C2		;7058
	pop hl			;705b
	ld de,00015h		;705c
	add hl,de			;705f
	call L_7AFC		;7060
	ld a,(iy+008h)		;7063
	call 044f3h		;7066
	ld l,(iy+009h)		;7069
	ld h,(iy+00ah)		;706c
	call 0c275h		;706f
	push hl			;7072
	call L_719E		;7073
	ld hl,0dbabh		;7076
	ld (hl),000h		;7079
	pop hl			;707b
	ld de,09000h		;707c
	ld bc,02e00h		;707f
	call 06b4ch		;7082
	call 0c289h		;7085
	ld c,(ix+008h)		;7088
	call 0c275h		;708b
	push ix		;708e
	call L_7566		;7090
	ld a,(0dbabh)		;7093
	and a			;7096
	call nz,06be3h		;7097
	pop ix		;709a
	call 0c289h		;709c
	ld a,(0da09h)		;709f
	ld b,a			;70a2
	ld a,(0b5d5h)		;70a3
	add a,b			;70a6
	ld (0b5d5h),a		;70a7
	dec (ix+008h)		;70aa
	ld a,(0da09h)		;70ad
	ld (ix+01eh),a		;70b0
	ld h,(ix+00ah)		;70b3
	ld l,(ix+009h)		;70b6
	ld de,00004h		;70b9
	add hl,de			;70bc
	ld a,(hl)			;70bd
	ld (ix+01fh),a		;70be
	ret			;70c1
L_70C2:
	xor a			;70c2
	ld (0b542h),a		;70c3
	ld (0b5d9h),a		;70c6
	call L_7F41		;70c9
	ld (0b51eh),a		;70cc
	ld (0db81h),a		;70cf
	ld (0dbbeh),a		;70d2
	push hl			;70d5
	ld a,(0b5d4h)		;70d6
	and a			;70d9
	call L_7517		;70da
	pop hl			;70dd
	exx			;70de
	ld hl,0b770h		;70df
	ld bc,0000fh		;70e2
	call 040e4h		;70e5
	exx			;70e8
	ld bc,00800h		;70e9
	ld de,09800h		;70ec
	call L_74DC		;70ef
	ld a,(09804h)		;70f2
	and a			;70f5
	call z,L_718C		;70f6
	ld a,(09808h)		;70f9
	call 044f3h		;70fc
	ld hl,0dbabh		;70ff
	ld (hl),000h		;7102
	ld hl,(09809h)		;7104
	call 0c275h		;7107
	ld de,09000h		;710a
	ld bc,02e00h		;710d
	call 06b4ch		;7110
	call 0c289h		;7113
	ld a,(0b5d4h)		;7116
	dec a			;7119
	jr z,L_7133		;711a
	ld hl,(09826h)		;711c
	ld bc,(09828h)		;711f
	ld (0b588h),bc		;7123
	ld (0b586h),hl		;7127
	call L_74FE		;712a
	ld hl,(09802h)		;712d
	call L_7533		;7130
L_7133:
	ld a,(09825h)		;7133
	ld (0b596h),a		;7136
	ld bc,(09809h)		;7139
	ld hl,00000h		;713d
	ld de,(09828h)		;7140
	call L_717F		;7144
	ld a,(09804h)		;7147
	call 0c275h		;714a
	and a			;714d
	jr z,L_7155		;714e
	call L_77C9		;7150
	jr L_7158		;7153
L_7155:
	call L_7717		;7155
L_7158:
	ld a,(0dbabh)		;7158
	and a			;715b
	call nz,06be3h		;715c
	jp 0c289h		;715f
L_7162:
	ld a,(0b5d4h)		;7162
	dec a			;7165
	dec a			;7166
	call nz,L_7429		;7167
	call L_748A		;716a
	call L_7A9C		;716d
L_7170:
	call L_7000		;7170
	ld bc,(09800h)		;7173
	ld hl,09800h		;7177
	add hl,bc			;717a
	ld (0b582h),hl		;717b
	ret			;717e
L_717F:
	ld a,h			;717f
	add a,a			;7180
	add a,a			;7181
	ld h,l			;7182
	ld l,a			;7183
	ld a,h			;7184
	add a,a			;7185
	add a,a			;7186
	add a,a			;7187
	add a,080h		;7188
	ld h,a			;718a
	ret			;718b
L_718C:
	call L_79C2		;718c
	ld hl,09815h		;718f
	call L_7AFC		;7192
	call 0c275h		;7195
	call L_719E		;7198
	jp 0c289h		;719b
L_719E:
	ld hl,0d200h		;719e
	ld de,08000h		;71a1
	ld bc,00800h		;71a4
	ldir		;71a7
	ret			;71a9
f08_entrada:		; el motor la llama con HL = 0xB6A0 (0x60 bytes del fichero 14 + disco)
	xor a			;71aa
	ld (0b5d6h),a		;71ab
	ld (0b5aah),a		;71ae
L_71B1:
	xor a			;71b1
	ld (0b59ch),a		;71b2
	ld a,(hl)			;71b5
	and a			;71b6
	inc hl			;71b7
	jp z,L_7447		;71b8
	dec a			;71bb
	cp 027h		;71bc
	ret nc			;71be
	ld bc,l71b1h		;71bf
	push bc			;71c2
	call 04164h		;71c3

; ----------------------------------------------------------------------
; DATOS saltos_71C6: tabla de saltos detras de la llamada de 0x71C3 (11
;   palabras) y un byte
;   0x71c6..0x71dd  (23 bytes)
DATA_saltos_71C6:
	defb 067h,072h,0abh,072h,0d1h,072h,0e1h,072h,01fh,072h,030h,072h,01bh,073h,063h,072h	; 71c6  gr.r.r.r.r0r.scr
	defb 0e4h,072h,06ch,072h,001h,073h,052h	; 71d6

; ----------------------------------------------------------------------
; DATOS saltos_71DD: tabla de saltos detras de la llamada de 0x71C3 (26
;   palabras) y un byte
;   0x71dd..0x7212  (53 bytes)
DATA_saltos_71DD:
	defb 072h,0e1h,072h,017h,073h,079h,073h,0a8h,072h,02ch,072h,040h,073h,05bh,073h,0feh	; 71dd  r.r.sys.r,r@s[s.
	defb 072h,068h,073h,09ch,072h,089h,073h,09ah,073h,0a9h,073h,0b4h,073h,05ch,072h,09fh	; 71ed  rhs.r.s.s.s.s\r.
	defb 072h,00dh,073h,0c7h,073h,0f3h,073h,001h,074h,017h,073h,0aeh,072h,0f7h,072h,012h	; 71fd  r.s.s.s.t.s.r.r.
	defb 072h,013h,072h,061h,073h	; 720d

; ======================================================================
; CODIGO 0x7212..0x740a  (504 bytes)
; ======================================================================


L_7212:
	ret			;7212
L_7213:
	push hl			;7213
	call 05a4dh		;7214
	ld a,(0b5d4h)		;7217
	and a			;721a
	call z,05768h		;721b
	pop hl			;721e
L_721F:
	push hl			;721f
	ld hl,07c00h		;7220
	ld bc,00400h		;7223
	xor a			;7226
	call 0cc52h		;7227
	pop hl			;722a
	ret			;722b
L_722C:
	ld a,002h		;722c
	jr L_7232		;722e
L_7230:
	ld a,001h		;7230
L_7232:
	call 041e3h		;7232
	push hl			;7235
	ex de,hl			;7236
	ld (0b5d4h),a		;7237
	ld a,001h		;723a
	ld (0db1eh),a		;723c
	call L_70C2		;723f
	ld a,(0b5d4h)		;7242
	cp 002h		;7245
	jr nz,L_724D		;7247
	dec a			;7249
	ld (0b5d4h),a		;724a
L_724D:
	call L_7170		;724d
	jr L_7276		;7250
L_7252:
	ld a,001h		;7252
	ld (0b5d6h),a		;7254
	call L_728E		;7257
	jr L_7273		;725a
L_725C:
	ld a,001h		;725c
	ld (0b59ch),a		;725e
	jr L_726C		;7261
L_7263:
	ld a,002h		;7263
	jr L_7269		;7265
L_7267:
	ld a,001h		;7267
L_7269:
	ld (0b5d6h),a		;7269
L_726C:
	call 041e3h		;726c
	push hl			;726f
	call L_728E		;7270
L_7273:
	call 0574fh		;7273
L_7276:
	call 05a44h		;7276
	call 06216h		;7279
	ld (ix+000h),080h		;727c
	ld de,09800h		;7280
	ld (ix+00ah),d		;7283
	ld (ix+009h),e		;7286
	call 05a76h		;7289
	pop hl			;728c
	ret			;728d
L_728E:
	ex de,hl			;728e
	xor a			;728f
	ld (0b5d4h),a		;7290
	call L_70C2		;7293
	call L_7162		;7296
	jp 05abdh		;7299
L_729C:
	call L_74A7		;729c
L_729F:
	call L_72B4		;729f
	push hl			;72a2
	call 0597dh		;72a3
	pop hl			;72a6
	ret			;72a7
L_72A8:
	call L_74A7		;72a8
L_72AB:
	call L_72B4		;72ab
L_72AE:
	push hl			;72ae
	call L_750E		;72af
	pop hl			;72b2
	ret			;72b3
L_72B4:
	call 041d6h		;72b4
	push hl			;72b7
	push bc			;72b8
	ex de,hl			;72b9
	xor a			;72ba
L_72BB:
	ld (0b5d3h),a		;72bb
	xor a			;72be
	ld (0b5d4h),a		;72bf
	call L_7010		;72c2
	pop bc			;72c5
	ld (ix+001h),b		;72c6
	ld (ix+002h),c		;72c9
	call 05a76h		;72cc
	pop hl			;72cf
	ret			;72d0
L_72D1:
	call L_72D6		;72d1
	jr L_72AE		;72d4
L_72D6:
	call 041d6h		;72d6
	push hl			;72d9
	push bc			;72da
	ex de,hl			;72db
	ld a,001h		;72dc
	jp L_72BB		;72de
L_72E1:
	jp L_7B88		;72e1
L_72E4:
	push hl			;72e4
	call 06264h		;72e5
	call 05768h		;72e8
	call 05753h		;72eb
	call L_7007		;72ee
	ld (ix+000h),000h		;72f1
	pop hl			;72f5
	ret			;72f6
L_72F7:
	xor a			;72f7
	ld (0b5dah),a		;72f8
	ld (0b5d9h),a		;72fb
L_72FE:
	call L_74A7		;72fe
L_7301:
	call L_72B4		;7301
	push hl			;7304
	call 05977h		;7305
	call L_7511		;7308
	pop hl			;730b
	ret			;730c
L_730D:
	call L_72B4		;730d
	call L_7511		;7310
	call 05977h		;7313
	ret			;7316
L_7317:
	ld c,088h		;7317
	jr L_731D		;7319
L_731B:
	ld c,0ffh		;731b
L_731D:
	xor a			;731d
	ld (0b5d6h),a		;731e
	push hl			;7321
	push bc			;7322
	call L_7530		;7323
	call 05a44h		;7326
	call 0ccffh		;7329
	pop bc			;732c
	ld a,c			;732d
	ld bc,000e0h		;732e
	ld d,000h		;7331
	ld h,d			;7333
	ld l,d			;7334
	call 0cdb7h		;7335
	call 0cd8eh		;7338
	call L_721F		;733b
	pop hl			;733e
	ret			;733f
L_7340:
	ld a,(hl)			;7340
	bit 7,a		;7341
	jr nz,L_7347		;7343
	add a,008h		;7345
L_7347:
	ld c,a			;7347
	inc hl			;7348
	ld a,(hl)			;7349
	inc hl			;734a
	push hl			;734b
	add a,a			;734c
	ld hl,0cd70h		;734d
	call 04173h		;7350
	ld d,(hl)			;7353
	inc hl			;7354
	ld e,(hl)			;7355
	pop hl			;7356
	ld a,c			;7357
	jp 0cd2eh		;7358
L_735B:
	push hl			;735b
	call 0cce9h		;735c
	pop hl			;735f
	ret			;7360
L_7361:
	xor a			;7361
	ld (09802h),a		;7362
	ld (09803h),a		;7365
L_7368:
	call 041d6h		;7368
	ld (0b588h),bc		;736b
	ld (0b586h),de		;736f
	push hl			;7373
	call L_74FE		;7374
	jr L_7384		;7377
L_7379:
	push hl			;7379
	call L_7AD0		;737a
	xor a			;737d
	ld (0b5d4h),a		;737e
	ld (0db1eh),a		;7381
L_7384:
	call 0574fh		;7384
	pop hl			;7387
	ret			;7388
L_7389:
	call L_7301		;7389
	push hl			;738c
	ld a,001h		;738d
	ld (0b5aah),a		;738f
	call L_7007		;7392
	call 05982h		;7395
	pop hl			;7398
	ret			;7399
L_739A:
	ld a,001h		;739a
	ld (0b5d6h),a		;739c
	push hl			;739f
	call L_7429		;73a0
	pop hl			;73a3
	xor a			;73a4
	ld (0b5d6h),a		;73a5
	ret			;73a8
L_73A9:
	ld a,001h		;73a9
	ld (0b5d6h),a		;73ab
	push hl			;73ae
	call L_7447		;73af
	pop hl			;73b2
	ret			;73b3
L_73B4:
	call 041d6h		;73b4
	ld a,(hl)			;73b7
	inc hl			;73b8
	push hl			;73b9
	push af			;73ba
	ld a,(hl)			;73bb
	inc hl			;73bc
	ld h,(hl)			;73bd
	ld l,a			;73be
	pop af			;73bf
	call L_7A91		;73c0
	pop hl			;73c3
	inc hl			;73c4
	inc hl			;73c5
	ret			;73c6
L_73C7:
	push hl			;73c7
	call L_7530		;73c8
	call 0574fh		;73cb
	call 05a44h		;73ce
	ld bc,(0b588h)		;73d1
	ld a,b			;73d5
	add a,a			;73d6
	add a,a			;73d7
	ld b,a			;73d8
	ld a,c			;73d9
	add a,a			;73da
	add a,a			;73db
	add a,a			;73dc
	ld c,a			;73dd
	ld hl,(0b586h)		;73de
	ld a,h			;73e1
	add a,a			;73e2
	add a,a			;73e3
	ld h,a			;73e4
	ld a,l			;73e5
	add a,a			;73e6
	add a,a			;73e7
	add a,a			;73e8
	ld l,a			;73e9
	ld a,088h		;73ea
	ld d,000h		;73ec
	call 0cdb7h		;73ee
	pop hl			;73f1
	ret			;73f2
L_73F3:
	push hl			;73f3
	ld bc,0a068h		;73f4
	ld hl,00808h		;73f7
	xor a			;73fa
	ld d,a			;73fb
	call 0cdb7h		;73fc
	pop hl			;73ff
	ret			;7400
L_7401:
	push hl			;7401
	ld hl,0740ah		;7402
	call 0cd80h		;7405
	pop hl			;7408
	ret			;7409

; ----------------------------------------------------------------------
; DATOS leido_740A: lo nombran f08@7402 (31 bytes)
;   0x740a..0x7429  (31 bytes)
DATA_leido_740A:
	defb 001h,067h,007h,002h,007h,005h,003h,005h,000h,004h,000h,000h,005h,000h,000h,006h	; 740a  .g..............
	defb 000h,000h,007h,000h,000h,008h,000h,000h,009h,007h,002h,00dh,007h,006h,0ffh	; 741a  ...............

; ======================================================================
; CODIGO 0x7429..0x7ade  (1717 bytes)
; ======================================================================


L_7429:
	ld a,(0b5d6h)		;7429
	and a			;742c
	ret z			;742d
	ld bc,(0b586h)		;742e
	ld de,(0b588h)		;7432
	ld a,e			;7436
	add a,c			;7437
	add a,a			;7438
	ld c,a			;7439
	dec a			;743a
	ld e,a			;743b
	ld a,d			;743c
	add a,b			;743d
	add a,a			;743e
	dec a			;743f
	ld d,a			;7440
	sla b		;7441
	xor a			;7443
	jp 06732h		;7444
L_7447:
	push hl			;7447
	call L_7548		;7448
	pop hl			;744b
	ld a,(0b5d6h)		;744c
	bit 0,a		;744f
	ret z			;7451
	push hl			;7452
	call 05a4dh		;7453
	ld a,(0b5d4h)		;7456
	and a			;7459
	call z,05768h		;745a
	ld hl,00300h		;745d
	ld bc,(0b586h)		;7460
	ld de,(0b588h)		;7464
	ld a,e			;7468
	add a,c			;7469
	add a,a			;746a
	add a,a			;746b
	dec a			;746c
	ld e,a			;746d
	ld a,d			;746e
	add a,b			;746f
	add a,a			;7470
	dec a			;7471
	ld d,a			;7472
	sla b		;7473
	sla c		;7475
	sla c		;7477
	call 067a7h		;7479
L_747C:
	call 067edh		;747c
	ld a,(0b585h)		;747f
	and a			;7482
	jr nz,L_747C		;7483
	ld (0b5d6h),a		;7485
	pop hl			;7488
	ret			;7489
L_748A:
	ld b,008h		;748a
	ld c,008h		;748c
	ld hl,0980dh		;748e
L_7491:
	push hl			;7491
	ld a,(hl)			;7492
	add a,a			;7493
	ld hl,0cd70h		;7494
	call 04173h		;7497
	ld d,(hl)			;749a
	inc hl			;749b
	ld e,(hl)			;749c
	ld a,c			;749d
	call 0cd2eh		;749e
	inc c			;74a1
	pop hl			;74a2
	inc hl			;74a3
	djnz L_7491		;74a4
	ret			;74a6
L_74A7:
	push hl			;74a7
	call L_7170		;74a8
	ld hl,08e20h		;74ab
	ld b,00eh		;74ae
	call L_74C6		;74b0
	ld hl,08100h		;74b3
	ld bc,00200h		;74b6
	push bc			;74b9
	call 040e4h		;74ba
	ld hl,08900h		;74bd
	pop bc			;74c0
	call 040e4h		;74c1
	pop hl			;74c4
	ret			;74c5
L_74C6:
	push hl			;74c6
	push bc			;74c7
	ld a,(hl)			;74c8
	cp 040h		;74c9
	jr z,L_74D3		;74cb
	ld bc,0001fh		;74cd
	call 040e4h		;74d0
L_74D3:
	pop bc			;74d3
	pop hl			;74d4
	ld de,00020h		;74d5
	add hl,de			;74d8
	djnz L_74C6		;74d9
	ret			;74db
L_74DC:
	call 0c275h		;74dc
	call 0c2b0h		;74df
	push hl			;74e2
	push de			;74e3
	push bc			;74e4
	ld hl,0be00h		;74e5
	ld de,08000h		;74e8
	ld bc,000f8h		;74eb
	ldir		;74ee
	pop bc			;74f0
	pop de			;74f1
	pop hl			;74f2
	call 0c289h		;74f3
	ld a,020h		;74f6
	call 044f8h		;74f8
	jp 06b4ch		;74fb
L_74FE:
	ld a,(0b589h)		;74fe
	srl a		;7501
	ld d,a			;7503
	ld a,(09803h)		;7504
	neg		;7507
	add a,d			;7509
	ld d,a			;750a
	jp 05969h		;750b
L_750E:
	xor a			;750e
	jr L_7513		;750f
L_7511:
	ld a,001h		;7511
L_7513:
	ld (0b5a7h),a		;7513
	ret			;7516
L_7517:
	push ix		;7517
	ld ix,0ba1eh		;7519
	ld b,003h		;751d
	ld de,00018h		;751f
L_7522:
	xor a			;7522
	ld (ix+000h),a		;7523
	ld (ix+016h),a		;7526
	add ix,de		;7529
	djnz L_7522		;752b
	pop ix		;752d
	ret			;752f
L_7530:
	ld hl,00000h		;7530
L_7533:
	ld a,h			;7533
	ld (0b5ach),a		;7534
	ld a,l			;7537
	ld (0b5adh),a		;7538
	add a,a			;753b
	add a,a			;753c
	add a,a			;753d
	ld l,a			;753e
	ld a,h			;753f
	add a,a			;7540
	add a,a			;7541
	add a,a			;7542
	ld h,a			;7543
	ld (0db7eh),hl		;7544
	ret			;7547
L_7548:
	ld hl,(0b586h)		;7548
	sla l		;754b
	sla l		;754d
	sla h		;754f
	ld (0ba01h),hl		;7551
	ld (0ba08h),hl		;7554
	ld de,(0b588h)		;7557
	sla e		;755b
	sla e		;755d
	sla d		;755f
	ld (0ba03h),de		;7561
	ret			;7565
L_7566:
	ld ix,0da00h		;7566
	xor a			;756a
	ld (0da05h),a		;756b
	ld (0da09h),a		;756e
	ld a,c			;7571
	and 0e0h		;7572
	rrca			;7574
	rrca			;7575
	rrca			;7576
	ld h,a			;7577
	ld l,000h		;7578
	ld de,08000h		;757a
	add hl,de			;757d
	ex de,hl			;757e
	ld a,c			;757f
	and 01fh		;7580
	add a,a			;7582
	add a,a			;7583
	ld l,a			;7584
	ld h,000h		;7585
	ex de,hl			;7587
	add hl,de			;7588
	ld (0da00h),hl		;7589
	ex de,hl			;758c
	add hl,hl			;758d
	ld de,08800h		;758e
	add hl,de			;7591
	ld (0da02h),hl		;7592
	ld a,c			;7595
	ld hl,08d00h		;7596
	call 04173h		;7599
	ld (0da06h),hl		;759c
	ld a,c			;759f
	and 01fh		;75a0
	ld d,020h		;75a2
	jr z,L_75AB		;75a4
	ld b,a			;75a6
	ld a,020h		;75a7
	sub b			;75a9
	ld d,a			;75aa
L_75AB:
	ld a,d			;75ab
	ld (0da04h),a		;75ac
	ld l,a			;75af
	ld h,000h		;75b0
	add hl,hl			;75b2
	add hl,hl			;75b3
	add hl,hl			;75b4
	add hl,hl			;75b5
	add hl,hl			;75b6
	add hl,hl			;75b7
	ld de,0d200h		;75b8
	add hl,de			;75bb
	ld (0da0ah),hl		;75bc
	ld hl,(0da00h)		;75bf
	ld e,008h		;75c2
	exx			;75c4
	ld hl,0d200h		;75c5
	ld de,09000h		;75c8
	ld c,0f0h		;75cb
	ld b,c			;75cd
	exx			;75ce
L_75CF:
	call L_7799		;75cf
	or a			;75d2
	jr z,L_75F3		;75d3
	bit 3,a		;75d5
	jr z,L_75E6		;75d7
	and 0f7h		;75d9
L_75DB:
	ld b,a			;75db
L_75DC:
	call L_7799		;75dc
	call L_762D		;75df
	djnz L_75DC		;75e2
	jr L_75CF		;75e4
L_75E6:
	ld b,a			;75e6
	call L_7799		;75e7
	ld c,a			;75ea
L_75EB:
	ld a,c			;75eb
	call L_762D		;75ec
	djnz L_75EB		;75ef
	jr L_75CF		;75f1
L_75F3:
	call L_7799		;75f3
	rrca			;75f6
	rrca			;75f7
	rrca			;75f8
	rrca			;75f9
	ld c,a			;75fa
	call L_7799		;75fb
	or c			;75fe
	or a			;75ff
	jr z,L_760A		;7600
	bit 7,a		;7602
	jr z,L_75E6		;7604
	and 07fh		;7606
	jr L_75DB		;7608
L_760A:
	ld a,(0da05h)		;760a
	and a			;760d
	ret z			;760e
	ld (0da04h),a		;760f
L_7612:
	call L_768B		;7612
	ld a,(0da05h)		;7615
	ld b,a			;7618
	ld a,(0da09h)		;7619
	add a,b			;761c
	ld (0da09h),a		;761d
	push bc			;7620
	call L_79DF		;7621
	pop bc			;7624
	push bc			;7625
	call L_76B3		;7626
	pop bc			;7629
	jp L_79E4		;762a
L_762D:
	exx			;762d
	bit 0,b		;762e
	jr nz,L_7639		;7630
	rrca			;7632
	rrca			;7633
	rrca			;7634
	rrca			;7635
	and b			;7636
	jr L_763B		;7637
L_7639:
	and b			;7639
	or (hl)			;763a
L_763B:
	ld (hl),a			;763b
	rrc b		;763c
	rrc b		;763e
	rrc b		;7640
	rrc b		;7642
	bit 7,b		;7644
	exx			;7646
	ret z			;7647
	exx			;7648
	inc hl			;7649
	ld a,l			;764a
	and 03fh		;764b
	jr nz,L_7652		;764d
	inc (ix+005h)		;764f
L_7652:
	push de			;7652
	ex de,hl			;7653
	ld hl,(0da0ah)		;7654
	and a			;7657
	sbc hl,de		;7658
	ex de,hl			;765a
	call z,L_7661		;765b
	pop de			;765e
	exx			;765f
	ret			;7660
L_7661:
	exx			;7661
	push de			;7662
	push bc			;7663
	call L_7612		;7664
	ld l,000h		;7667
	ld a,h			;7669
	and 0fch		;766a
	ld h,a			;766c
	ld (0da00h),hl		;766d
	pop bc			;7670
	pop de			;7671
	exx			;7672
	xor a			;7673
	ld (0da05h),a		;7674
	ld (ix+004h),020h		;7677
	ld hl,0da00h		;767b
	ld (0da0ah),hl		;767e
	ld hl,08800h		;7681
	ld (0da02h),hl		;7684
	ld hl,0d200h		;7687
	ret			;768a
L_768B:
	ld hl,(0da02h)		;768b
	ld de,0d200h		;768e
	ld a,(0da04h)		;7691
	ld b,a			;7694
L_7695:
	push bc			;7695
	push hl			;7696
	ld c,008h		;7697
L_7699:
	push hl			;7699
	ld b,008h		;769a
L_769C:
	ld a,(de)			;769c
	ld (hl),a			;769d
	inc de			;769e
	inc hl			;769f
	djnz L_769C		;76a0
	pop hl			;76a2
	inc h			;76a3
	dec c			;76a4
	jr nz,L_7699		;76a5
	pop hl			;76a7
	ld a,008h		;76a8
	add a,l			;76aa
	ld l,a			;76ab
	jr nc,L_76AF		;76ac
	inc h			;76ae
L_76AF:
	pop bc			;76af
	djnz L_7695		;76b0
	ret			;76b2
L_76B3:
	xor a			;76b3
	ld (0da08h),a		;76b4
	ld hl,(0da02h)		;76b7
	ld (0da0ch),hl		;76ba
	ld a,(0da04h)		;76bd
	ld c,a			;76c0
L_76C1:
	ld hl,(0da0ch)		;76c1
	ld b,008h		;76c4
L_76C6:
	push bc			;76c6
	ld b,008h		;76c7
L_76C9:
	push bc			;76c9
	ld a,(hl)			;76ca
	and 00fh		;76cb
	jr z,L_76D4		;76cd
	ld a,(hl)			;76cf
	and 0f0h		;76d0
	jr nz,L_76D7		;76d2
L_76D4:
	inc (ix+008h)		;76d4
L_76D7:
	inc hl			;76d7
	pop bc			;76d8
	djnz L_76C9		;76d9
	ld de,000f8h		;76db
	add hl,de			;76de
	pop bc			;76df
	djnz L_76C6		;76e0
	ld hl,(0da0ch)		;76e2
	ld de,00008h		;76e5
	add hl,de			;76e8
	ld (0da0ch),hl		;76e9
	call 0c289h		;76ec
	ld a,(0da08h)		;76ef
	and a			;76f2
	ld a,000h		;76f3
	jr nz,L_76F9		;76f5
	ld a,080h		;76f7
L_76F9:
	ld de,(0da06h)		;76f9
	ld (de),a			;76fd
	inc de			;76fe
	ld (0da06h),de		;76ff
	call 0c275h		;7703
	xor a			;7706
	ld (0da08h),a		;7707
	dec c			;770a
	jr nz,L_76C1		;770b
	ret			;770d
L_770E:
	sub 080h		;770e
	jr nc,L_7713		;7710
	xor a			;7712
L_7713:
	ld (087ebh),a		;7713
	ret			;7716
L_7717:
	push hl			;7717
	ld l,d			;7718
	ld h,000h		;7719
	add hl,hl			;771b
	add hl,hl			;771c
	add hl,hl			;771d
	add hl,hl			;771e
	add hl,hl			;771f
	ld bc,08800h		;7720
	add hl,bc			;7723
	ld (0da00h),hl		;7724
	pop hl			;7727
	exx			;7728
	ld hl,08800h		;7729
	ld de,09000h		;772c
	ld c,0f0h		;772f
	ld b,c			;7731
	exx			;7732
L_7733:
	call L_7799		;7733
	or a			;7736
	jr z,L_7757		;7737
	bit 3,a		;7739
	jr z,L_774A		;773b
	res 3,a		;773d
L_773F:
	ld b,a			;773f
L_7740:
	call L_7799		;7740
	call L_776D		;7743
	djnz L_7740		;7746
	jr L_7733		;7748
L_774A:
	ld b,a			;774a
	call L_7799		;774b
	ld c,a			;774e
L_774F:
	ld a,c			;774f
	call L_776D		;7750
	djnz L_774F		;7753
	jr L_7733		;7755
L_7757:
	call L_7799		;7757
	rrca			;775a
	rrca			;775b
	rrca			;775c
	rrca			;775d
	ld c,a			;775e
	call L_7799		;775f
	or c			;7762
	or a			;7763
	ret z			;7764
	bit 7,a		;7765
	jr z,L_774A		;7767
	res 7,a		;7769
	jr L_773F		;776b
L_776D:
	exx			;776d
	bit 0,b		;776e
	jr nz,L_7779		;7770
	rrca			;7772
	rrca			;7773
	rrca			;7774
	rrca			;7775
	and b			;7776
	jr L_777B		;7777
L_7779:
	and b			;7779
	or (hl)			;777a
L_777B:
	ld (hl),a			;777b
	rrc b		;777c
	rrc b		;777e
	rrc b		;7780
	rrc b		;7782
	bit 7,b		;7784
	exx			;7786
	ret z			;7787
	exx			;7788
	inc hl			;7789
	push de			;778a
	ex de,hl			;778b
	ld hl,(0da00h)		;778c
	and a			;778f
	sbc hl,de		;7790
	ex de,hl			;7792
	call z,L_77BB		;7793
	pop de			;7796
	exx			;7797
	ret			;7798
L_7799:
	exx			;7799
	bit 0,c		;779a
	jr nz,L_77AE		;779c
	ld a,(de)			;779e
	and c			;779f
	rrc c		;77a0
	rrc c		;77a2
	rrc c		;77a4
	rrc c		;77a6
	rrca			;77a8
	rrca			;77a9
	rrca			;77aa
	rrca			;77ab
	exx			;77ac
	ret			;77ad
L_77AE:
	ld a,(de)			;77ae
	and c			;77af
	rrc c		;77b0
	rrc c		;77b2
	rrc c		;77b4
	rrc c		;77b6
	inc de			;77b8
	exx			;77b9
	ret			;77ba
L_77BB:
	exx			;77bb
	push de			;77bc
	push bc			;77bd
	ld b,d			;77be
	call L_7A31		;77bf
	pop bc			;77c2
	pop de			;77c3
	exx			;77c4
	ld hl,08800h		;77c5
	ret			;77c8
L_77C9:
	push hl			;77c9
	ld l,d			;77ca
	ld h,000h		;77cb
	add hl,hl			;77cd
	add hl,hl			;77ce
	add hl,hl			;77cf
	add hl,hl			;77d0
	add hl,hl			;77d1
	ld bc,08800h		;77d2
	add hl,bc			;77d5
	ld (0da00h),hl		;77d6
	push de			;77d9
	ld hl,0d200h		;77da
	ld de,0d201h		;77dd
	ld (hl),000h		;77e0
	ld bc,00007h		;77e2
	ldir		;77e5
	ld hl,09000h		;77e7
	ld de,0d208h		;77ea
	ld bc,00010h		;77ed
	ldir		;77f0
	ld de,09000h		;77f2
	ld hl,(0d210h)		;77f5
	add hl,de			;77f8
	ld (0d210h),hl		;77f9
	ld a,(hl)			;77fc
	sub 080h		;77fd
	ld (0d225h),a		;77ff
	ld hl,(0d212h)		;7802
	add hl,de			;7805
	ld (0d212h),hl		;7806
	ld hl,(0d214h)		;7809
	add hl,de			;780c
	ld (0d214h),hl		;780d
	ld hl,(0d216h)		;7810
	add hl,de			;7813
	ld (0d216h),hl		;7814
	ld hl,0d208h		;7817
	ld b,008h		;781a
L_781C:
	set 3,(hl)		;781c
	inc hl			;781e
	djnz L_781C		;781f
	ld hl,08800h		;7821
	ld de,08801h		;7824
	ld (hl),000h		;7827
	ld bc,007ffh		;7829
	ldir		;782c
	pop de			;782e
	pop hl			;782f
	exx			;7830
	ld c,008h		;7831
	ld de,(0d210h)		;7833
	ld hl,0d218h		;7837
	ld (0da02h),hl		;783a
	ld a,(0d225h)		;783d
	and a			;7840
	jr nz,L_7848		;7841
	call L_7948		;7843
	jr L_784B		;7846
L_7848:
	call L_78DB		;7848
L_784B:
	ld c,004h		;784b
	ld de,(0d212h)		;784d
	ld hl,0d220h		;7851
	ld (0da02h),hl		;7854
	call L_78DB		;7857
	ld c,002h		;785a
	ld de,(0d214h)		;785c
	ld hl,0d228h		;7860
	ld (0da02h),hl		;7863
	call L_78DB		;7866
	ld c,001h		;7869
	ld de,(0d216h)		;786b
	ld hl,0d230h		;786f
	ld (0da02h),hl		;7872
	call L_78DB		;7875
	call L_795F		;7878
	call L_798A		;787b
L_787E:
	ld c,008h		;787e
	ld hl,0d218h		;7880
	ld (0da02h),hl		;7883
	ld a,(0d225h)		;7886
	and a			;7889
	jr nz,L_7891		;788a
	call L_7948		;788c
	jr L_7894		;788f
L_7891:
	call L_78C3		;7891
L_7894:
	exx			;7894
	ret z			;7895
	exx			;7896
	ld c,004h		;7897
	ld hl,0d220h		;7899
	ld (0da02h),hl		;789c
	call L_78C3		;789f
	exx			;78a2
	ret z			;78a3
	exx			;78a4
	ld c,002h		;78a5
	ld hl,0d228h		;78a7
	ld (0da02h),hl		;78aa
	call L_78C3		;78ad
	ld c,001h		;78b0
	ld hl,0d230h		;78b2
	ld (0da02h),hl		;78b5
	call L_78C3		;78b8
	call L_795F		;78bb
	call L_798A		;78be
	jr L_787E		;78c1
L_78C3:
	ld hl,(0da02h)		;78c3
	ld a,(hl)			;78c6
	inc hl			;78c7
	ld e,(hl)			;78c8
	inc hl			;78c9
	ld d,(hl)			;78ca
	ld hl,08800h		;78cb
	ld b,a			;78ce
	and 07fh		;78cf
	jr z,L_78DB		;78d1
	bit 7,b		;78d3
	jr z,L_78FF		;78d5
	res 7,b		;78d7
	jr L_78E9		;78d9
L_78DB:
	ld hl,08800h		;78db
L_78DE:
	ld a,(de)			;78de
	and a			;78df
	ret z			;78e0
	inc de			;78e1
	ld b,a			;78e2
	and 07fh		;78e3
	cp b			;78e5
	jr z,L_78FF		;78e6
	ld b,a			;78e8
L_78E9:
	ld a,(de)			;78e9
	inc de			;78ea
	push de			;78eb
	call L_792C		;78ec
	push hl			;78ef
	ld de,(0da00h)		;78f0
	and a			;78f4
	sbc hl,de		;78f5
	pop hl			;78f7
	pop de			;78f8
	jr z,L_7917		;78f9
	djnz L_78E9		;78fb
	jr L_78DE		;78fd
L_78FF:
	ld a,(de)			;78ff
	inc de			;7900
L_7901:
	push de			;7901
	push af			;7902
	call L_792C		;7903
	pop af			;7906
	push hl			;7907
	ld de,(0da00h)		;7908
	and a			;790c
	sbc hl,de		;790d
	pop hl			;790f
	pop de			;7910
	jr z,L_791A		;7911
	djnz L_7901		;7913
	jr L_78DE		;7915
L_7917:
	inc de			;7917
	set 7,b		;7918
L_791A:
	dec de			;791a
	dec b			;791b
	ld a,b			;791c
	and a			;791d
	jr nz,L_7921		;791e
	inc de			;7920
L_7921:
	ld hl,(0da02h)		;7921
	ld (hl),b			;7924
	inc hl			;7925
	ld (hl),e			;7926
	inc hl			;7927
	ld (hl),d			;7928
	xor a			;7929
	inc a			;792a
	ret			;792b
L_792C:
	push bc			;792c
	ld d,a			;792d
	ld a,c			;792e
	add a,a			;792f
	add a,a			;7930
	add a,a			;7931
	add a,a			;7932
	ld e,a			;7933
	ld b,004h		;7934
L_7936:
	xor a			;7936
	rl d		;7937
	jr nc,L_793C		;7939
	add a,e			;793b
L_793C:
	rl d		;793c
	jr nc,L_7941		;793e
	add a,c			;7940
L_7941:
	add a,(hl)			;7941
	ld (hl),a			;7942
	inc hl			;7943
	djnz L_7936		;7944
	pop bc			;7946
	ret			;7947
L_7948:
	ld hl,08800h		;7948
	ld a,0ffh		;794b
L_794D:
	push af			;794d
	call L_792C		;794e
	pop af			;7951
	push hl			;7952
	ld de,(0da00h)		;7953
	and a			;7957
	sbc hl,de		;7958
	pop hl			;795a
	jr nz,L_794D		;795b
	and a			;795d
	ret			;795e
L_795F:
	push bc			;795f
	ld de,08800h		;7960
	ld bc,00800h		;7963
L_7966:
	push bc			;7966
	ld a,(de)			;7967
	ld b,a			;7968
	rra			;7969
	rra			;796a
	rra			;796b
	rra			;796c
	and 00fh		;796d
	ld h,0d2h		;796f
	ld l,a			;7971
	ld a,(hl)			;7972
	add a,a			;7973
	add a,a			;7974
	add a,a			;7975
	add a,a			;7976
	ld c,a			;7977
	ld a,b			;7978
	and 00fh		;7979
	ld h,0d2h		;797b
	ld l,a			;797d
	ld a,(hl)			;797e
	or c			;797f
	ld (de),a			;7980
	inc de			;7981
	pop bc			;7982
	dec bc			;7983
	ld a,b			;7984
	or c			;7985
	jr nz,L_7966		;7986
	pop bc			;7988
	ret			;7989
L_798A:
	exx			;798a
	push de			;798b
	ld b,d			;798c
	call L_7A38		;798d
	pop de			;7990
	exx			;7991
	ld hl,08800h		;7992
	ld de,08801h		;7995
	ld (hl),000h		;7998
	ld bc,007ffh		;799a
	ldir		;799d
	ret			;799f
L_79A0:
	add a,a			;79a0
	add a,a			;79a1
	add a,a			;79a2
	ld c,a			;79a3
	ld h,0d2h		;79a4
	ld b,008h		;79a6
L_79A8:
	push bc			;79a8
	ld l,c			;79a9
	ld b,004h		;79aa
L_79AC:
	ld a,(de)			;79ac
	and 0f0h		;79ad
	rrca			;79af
	rrca			;79b0
	rrca			;79b1
	rrca			;79b2
	ld (hl),a			;79b3
	inc l			;79b4
	ld a,(de)			;79b5
	and 00fh		;79b6
	ld (hl),a			;79b8
	inc de			;79b9
	inc l			;79ba
	djnz L_79AC		;79bb
	pop bc			;79bd
	inc h			;79be
	djnz L_79A8		;79bf
	ret			;79c1
L_79C2:
	ld b,008h		;79c2
	ld hl,0d200h		;79c4
	xor a			;79c7
L_79C8:
	push bc			;79c8
	ld b,010h		;79c9
L_79CB:
	push bc			;79cb
	ld bc,00008h		;79cc
	call 040e5h		;79cf
	pop bc			;79d2
	inc a			;79d3
	and 00fh		;79d4
	djnz L_79CB		;79d6
	pop bc			;79d8
	inc h			;79d9
	ld l,000h		;79da
	djnz L_79C8		;79dc
	ret			;79de
L_79DF:
	ld b,000h		;79df
	jp L_7A55		;79e1
L_79E4:
	ld de,(0da00h)		;79e4
	ld hl,(0da02h)		;79e8
	di			;79eb
	ld a,020h		;79ec
	ld (0bffeh),a		;79ee
	ld a,003h		;79f1
	ld (0b000h),a		;79f3
	ld a,(0b880h)		;79f6
	bit 6,a		;79f9
	ld a,005h		;79fb
	ld (0b000h),a		;79fd
	ld a,030h		;7a00
	ld (0bffeh),a		;7a02
	ei			;7a05
	jr z,L_7A13		;7a06
	push bc			;7a08
	push de			;7a09
	push hl			;7a0a
	call 0cd0ah		;7a0b
	pop hl			;7a0e
	pop de			;7a0f
	pop bc			;7a10
	res 7,d		;7a11
L_7A13:
	ld c,008h		;7a13
L_7A15:
	push bc			;7a15
	push hl			;7a16
	ld a,b			;7a17
	add a,a			;7a18
	add a,a			;7a19
	add a,a			;7a1a
	ld c,a			;7a1b
	ld b,000h		;7a1c
	jr nz,L_7A21		;7a1e
	inc b			;7a20
L_7A21:
	call 0cc3ch		;7a21
	ld hl,00080h		;7a24
	add hl,de			;7a27
	ex de,hl			;7a28
	pop hl			;7a29
	inc h			;7a2a
	pop bc			;7a2b
	dec c			;7a2c
	jr nz,L_7A15		;7a2d
	ex de,hl			;7a2f
	ret			;7a30
L_7A31:
	push hl			;7a31
	push bc			;7a32
	call L_7A55		;7a33
	pop bc			;7a36
	pop hl			;7a37
L_7A38:
	ld de,08800h		;7a38
	ld c,008h		;7a3b
L_7A3D:
	push bc			;7a3d
	ld a,b			;7a3e
	add a,a			;7a3f
	add a,a			;7a40
	ld c,a			;7a41
	ld b,000h		;7a42
	jr nz,L_7A47		;7a44
	inc b			;7a46
L_7A47:
	ex de,hl			;7a47
	call 0cc3ch		;7a48
	ex de,hl			;7a4b
	ld bc,00080h		;7a4c
	add hl,bc			;7a4f
	pop bc			;7a50
	dec c			;7a51
	jr nz,L_7A3D		;7a52
	ret			;7a54
L_7A55:
	ld hl,08800h		;7a55
	ld a,b			;7a58
	add a,a			;7a59
	add a,a			;7a5a
	ld b,a			;7a5b
	ld de,00000h		;7a5c
	ld c,008h		;7a5f
L_7A61:
	push bc			;7a61
L_7A62:
	push bc			;7a62
	ld a,(hl)			;7a63
	and 0f0h		;7a64
	rrca			;7a66
	or d			;7a67
	ld c,a			;7a68
	ld a,e			;7a69
	add a,080h		;7a6a
	ld b,a			;7a6c
	ld a,(bc)			;7a6d
	add a,a			;7a6e
	add a,a			;7a6f
	add a,a			;7a70
	add a,a			;7a71
	push af			;7a72
	inc d			;7a73
	ld a,(hl)			;7a74
	and 00fh		;7a75
	add a,a			;7a77
	add a,a			;7a78
	add a,a			;7a79
	or d			;7a7a
	ld c,a			;7a7b
	ld a,(bc)			;7a7c
	and 00fh		;7a7d
	pop bc			;7a7f
	or b			;7a80
	ld (hl),a			;7a81
	inc hl			;7a82
	inc d			;7a83
	res 3,d		;7a84
	pop bc			;7a86
	djnz L_7A62		;7a87
	pop bc			;7a89
	inc e			;7a8a
	res 3,e		;7a8b
	dec c			;7a8d
	jr nz,L_7A61		;7a8e
	ret			;7a90
L_7A91:
	ld a,h			;7a91
	add a,a			;7a92
	add a,a			;7a93
	ld h,a			;7a94
	ld a,l			;7a95
	add a,a			;7a96
	add a,a			;7a97
	add a,a			;7a98
	ld l,a			;7a99
	jr L_7AA7		;7a9a
L_7A9C:
	ld hl,00000h		;7a9c
	ld de,(09826h)		;7a9f
	ld bc,(09828h)		;7aa3
L_7AA7:
	ld (07aabh),hl		;7aa7
	ld hl,00000h		;7aaa
	ld a,e			;7aad
	add a,a			;7aae
	add a,a			;7aaf
	add a,a			;7ab0
	ld e,a			;7ab1
	ld a,d			;7ab2
	add a,a			;7ab3
	add a,a			;7ab4
	ld d,a			;7ab5
	ld a,c			;7ab6
	add a,a			;7ab7
	add a,a			;7ab8
	add a,a			;7ab9
	ld c,a			;7aba
	ld a,b			;7abb
	add a,a			;7abc
	add a,a			;7abd
	ld b,a			;7abe
	ld a,(0b59ch)		;7abf
	and a			;7ac2
	jp nz,L_7ACB		;7ac3
	ld a,001h		;7ac6
	jp 0cdf6h		;7ac8
L_7ACB:
	ld a,028h		;7acb
	jp 0cea0h		;7acd
L_7AD0:
	ld hl,07adeh		;7ad0
	ld de,0db82h		;7ad3
	ld bc,0001eh		;7ad6
	ldir		;7ad9
	jp L_7D97		;7adb

; ----------------------------------------------------------------------
; DATOS leido_7ADE: lo nombran f08@7AD0 (30 bytes)
;   0x7ade..0x7afc  (30 bytes)
DATA_leido_7ADE:
	defb 0d8h,06ah,0cah,078h,0beh,084h,0b4h,08eh,0ach,096h,0a6h,09ch,0a2h,0a0h,0a0h,0a2h	; 7ade  .j.x............
	defb 0a2h,0a0h,0a6h,09ch,0ach,096h,0b4h,08eh,0beh,084h,0cah,078h,0d8h,06ah	; 7aee  ...........x.j

; ======================================================================
; CODIGO 0x7afc..0x7f48  (1100 bytes)
; ======================================================================


L_7AFC:
	ld de,0da00h		;7afc
	ld bc,00010h		;7aff
	ldir		;7b02
	ld hl,0da00h		;7b04
	ld bc,00701h		;7b07
L_7B0A:
	push bc			;7b0a
	call L_7B14		;7b0b
	pop bc			;7b0e
	inc c			;7b0f
	djnz L_7B0A		;7b10
	ld c,000h		;7b12
L_7B14:
	ld e,(hl)			;7b14
	inc hl			;7b15
	ld d,(hl)			;7b16
	inc hl			;7b17
	ld a,e			;7b18
	and d			;7b19
	inc a			;7b1a
	ret z			;7b1b
	push hl			;7b1c
	ex de,hl			;7b1d
	call L_7B23		;7b1e
	pop hl			;7b21
	ret			;7b22
L_7B23:
	push hl			;7b23
	push bc			;7b24
	ld a,(0f343h)		;7b25
	ld hl,08000h		;7b28
	call 00024h		;7b2b   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop bc			;7b2e
	pop hl			;7b2f
	ld a,c			;7b30
	add hl,hl			;7b31
	add hl,hl			;7b32
	ld de,0ba00h		;7b33
	add hl,de			;7b36
	ld bc,00004h		;7b37
	ld de,0da10h		;7b3a
	ldir		;7b3d
	push af			;7b3f
	ld a,(0db03h)		;7b40
	ld hl,08000h		;7b43
	call 00024h		;7b46   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;7b49
	ei			;7b4a
	ld de,(0da10h)		;7b4b
	ld bc,(0da12h)		;7b4f
	ld hl,0da12h		;7b53
	ld (hl),e			;7b56
	inc hl			;7b57
	ld (hl),d			;7b58
	inc hl			;7b59
	ld (hl),c			;7b5a
	inc hl			;7b5b
	ld (hl),b			;7b5c
	inc hl			;7b5d
	ld (hl),c			;7b5e
	inc hl			;7b5f
	ld (hl),b			;7b60
	ld hl,0da10h		;7b61
	ld de,0da18h		;7b64
	ld bc,00008h		;7b67
	ldir		;7b6a
	ld hl,0da18h		;7b6c
	ld de,0da20h		;7b6f
	ld bc,00008h		;7b72
	ldir		;7b75
	ld hl,0da20h		;7b77
	ld de,0da28h		;7b7a
	ld bc,00008h		;7b7d
	ldir		;7b80
	ld de,0da10h		;7b82
	jp L_79A0		;7b85
L_7B88:
	push ix		;7b88
	push hl			;7b8a
	call L_7BAD		;7b8b
	call 056edh		;7b8e
	pop hl			;7b91
	call L_7B9D		;7b92
	pop ix		;7b95
	push hl			;7b97
	call 05768h		;7b98
	pop hl			;7b9b
	ret			;7b9c
L_7B9D:
	call 041e3h		;7b9d
	ld a,d			;7ba0
	or e			;7ba1
	ret z			;7ba2
	ld c,(hl)			;7ba3
	inc hl			;7ba4
	push hl			;7ba5
	ex de,hl			;7ba6
	call L_7BE5		;7ba7
	pop hl			;7baa
	jr L_7B9D		;7bab
L_7BAD:
	call 041e3h		;7bad
	ld a,d			;7bb0
	or e			;7bb1
	ret z			;7bb2
	inc hl			;7bb3
	push hl			;7bb4
	ex de,hl			;7bb5
	call L_7BBC		;7bb6
	pop hl			;7bb9
	jr L_7BAD		;7bba
L_7BBC:
	push hl			;7bbc
	call 05a68h		;7bbd
	pop hl			;7bc0
	ld ix,08e00h		;7bc1
	ld b,00fh		;7bc5
L_7BC7:
	ld a,(ix+000h)		;7bc7
	and 07fh		;7bca
	push bc			;7bcc
	call nz,L_7BD9		;7bcd
	pop bc			;7bd0
	ld de,00020h		;7bd1
	add ix,de		;7bd4
	djnz L_7BC7		;7bd6
	ret			;7bd8
L_7BD9:
	ld a,l			;7bd9
	inc a			;7bda
	cp (ix+013h)		;7bdb
	ret nz			;7bde
	push hl			;7bdf
	call 06264h		;7be0
	pop hl			;7be3
	ret			;7be4
L_7BE5:
	push hl			;7be5
	push bc			;7be6
	call L_7BEF		;7be7
	pop bc			;7bea
	pop hl			;7beb
	ret nz			;7bec
	jr L_7BE5		;7bed
L_7BEF:
	ld a,c			;7bef
	ld (0d200h),a		;7bf0
	call 06241h		;7bf3
	ret nz			;7bf6
	ld a,(ix+008h)		;7bf7
	ld (0d201h),a		;7bfa
	inc a			;7bfd
	ld b,a			;7bfe
	ld a,c			;7bff
	and a			;7c00
	ld a,b			;7c01
	jr z,L_7C07		;7c02
	add a,(ix+01fh)		;7c04
L_7C07:
	ld (0d202h),a		;7c07
	ld d,a			;7c0a
	and 0e0h		;7c0b
	srl a		;7c0d
	srl a		;7c0f
	ld e,a			;7c11
	ld a,d			;7c12
	and 01fh		;7c13
	add a,a			;7c15
	add a,a			;7c16
	add a,a			;7c17
	ld d,a			;7c18
	ld a,b			;7c19
	add a,(ix+01eh)		;7c1a
	ld b,a			;7c1d
	ld h,a			;7c1e
	and 0e0h		;7c1f
	srl a		;7c21
	srl a		;7c23
	ld l,a			;7c25
	ld a,h			;7c26
	and 01fh		;7c27
	add a,a			;7c29
	add a,a			;7c2a
	add a,a			;7c2b
	ld h,a			;7c2c
	push bc			;7c2d
	ld a,(0b5d5h)		;7c2e
	sub b			;7c31
	jr z,L_7C52		;7c32
	jp c,L_7D79		;7c34
	ld b,a			;7c37
	ld c,000h		;7c38
	push bc			;7c3a
	call L_7D7F		;7c3b
	pop bc			;7c3e
	ld a,(0d202h)		;7c3f
	ld de,08d00h		;7c42
	call 04178h		;7c45
	ld h,d			;7c48
	ld l,e			;7c49
	ld a,b			;7c4a
	ld b,c			;7c4b
	ld c,a			;7c4c
	call 04173h		;7c4d
	ldir		;7c50
L_7C52:
	ld a,(0d200h)		;7c52
	and a			;7c55
	ld a,(ix+01eh)		;7c56
	jr z,L_7C5E		;7c59
	sub (ix+01fh)		;7c5b
L_7C5E:
	ld (0d203h),a		;7c5e
	ld b,a			;7c61
	ld a,(0b5d5h)		;7c62
	sub b			;7c65
	jr nz,L_7C69		;7c66
	inc a			;7c68
L_7C69:
	ld (0b5d5h),a		;7c69
	call L_770E		;7c6c
	pop bc			;7c6f
	dec c			;7c70
	ld l,(ix+009h)		;7c71
	ld h,(ix+00ah)		;7c74
	jp z,L_7CAE		;7c77
	push hl			;7c7a
	ld (0d204h),hl		;7c7b
	call 041dah		;7c7e
	pop hl			;7c81
	push hl			;7c82
	add hl,bc			;7c83
	pop de			;7c84
	ld (0d206h),bc		;7c85
	push hl			;7c89
	ld c,l			;7c8a
	ld b,h			;7c8b
	ld hl,(0b582h)		;7c8c
	or a			;7c8f
	sbc hl,bc		;7c90
	ld c,l			;7c92
	ld b,h			;7c93
	ld a,l			;7c94
	or h			;7c95
	pop hl			;7c96
	jr z,L_7C9B		;7c97
	ldir		;7c99
L_7C9B:
	ld de,(0d206h)		;7c9b
	ld hl,(0b582h)		;7c9f
	or a			;7ca2
	sbc hl,de		;7ca3
	ld (0b582h),hl		;7ca5
	ld (ix+000h),000h		;7ca8
	jr L_7CCF		;7cac
L_7CAE:
	push hl			;7cae
	call 041d6h		;7caf
	pop hl			;7cb2
	push hl			;7cb3
	add hl,bc			;7cb4
	ld c,(hl)			;7cb5
	inc hl			;7cb6
	ld b,(hl)			;7cb7
	pop hl			;7cb8
	add hl,bc			;7cb9
	ex de,hl			;7cba
	or a			;7cbb
	sbc hl,bc		;7cbc
	ld c,l			;7cbe
	ld b,h			;7cbf
	ld hl,0d202h		;7cc0
L_7CC3:
	ld a,(de)			;7cc3
	cp (hl)			;7cc4
	jr c,L_7CC9		;7cc5
	xor a			;7cc7
	ld (de),a			;7cc8
L_7CC9:
	inc de			;7cc9
	dec bc			;7cca
	ld a,b			;7ccb
	or c			;7ccc
	jr nz,L_7CC3		;7ccd
L_7CCF:
	ld ix,08e00h		;7ccf
	ld b,00fh		;7cd3
	ld hl,0d201h		;7cd5
L_7CD8:
	ld a,(ix+000h)		;7cd8
	and a			;7cdb
	push bc			;7cdc
	call nz,L_7CE9		;7cdd
	pop bc			;7ce0
	ld de,00020h		;7ce1
	add ix,de		;7ce4
	djnz L_7CD8		;7ce6
	ret			;7ce8
L_7CE9:
	ld a,(ix+008h)		;7ce9
	cp (hl)			;7cec
	call nc,L_7D6C		;7ced
	ld a,(0d200h)		;7cf0
	and a			;7cf3
	ret nz			;7cf4
	push hl			;7cf5
	ld hl,(0d204h)		;7cf6
	ld e,(ix+009h)		;7cf9
	ld d,(ix+00ah)		;7cfc
	or a			;7cff
	sbc hl,de		;7d00
	pop hl			;7d02
	ret nc			;7d03
	ex de,hl			;7d04
	ld bc,(0d206h)		;7d05
	or a			;7d09
	sbc hl,bc		;7d0a
	ld (ix+009h),l		;7d0c
	ld (ix+00ah),h		;7d0f
	ld l,(ix+005h)		;7d12
	ld h,(ix+006h)		;7d15
	or a			;7d18
	sbc hl,bc		;7d19
	ld (ix+005h),l		;7d1b
	ld (ix+006h),h		;7d1e
	ld a,(ix+015h)		;7d21
	dec a			;7d24
	jr z,L_7D39		;7d25
	dec a			;7d27
	jr nz,L_7D48		;7d28
	ld l,(ix+010h)		;7d2a
	ld h,(ix+011h)		;7d2d
	or a			;7d30
	sbc hl,bc		;7d31
	ld (ix+010h),l		;7d33
	ld (ix+011h),h		;7d36
L_7D39:
	ld l,(ix+00eh)		;7d39
	ld h,(ix+00fh)		;7d3c
	or a			;7d3f
	sbc hl,bc		;7d40
	ld (ix+00eh),l		;7d42
	ld (ix+00fh),h		;7d45
L_7D48:
	ld l,(ix+00bh)		;7d48
	ld h,(ix+00ch)		;7d4b
	or a			;7d4e
	sbc hl,bc		;7d4f
	ld (ix+00bh),l		;7d51
	ld (ix+00ch),h		;7d54
	ld l,(ix+01bh)		;7d57
	ld h,(ix+01ch)		;7d5a
	ld a,h			;7d5d
	or l			;7d5e
	jr z,L_7D6A		;7d5f
	or a			;7d61
	sbc hl,bc		;7d62
	ld (ix+01bh),l		;7d64
	ld (ix+01ch),h		;7d67
L_7D6A:
	ex de,hl			;7d6a
	ret			;7d6b
L_7D6C:
	ret z			;7d6c
	ld a,(0d203h)		;7d6d
	ld b,a			;7d70
	ld a,(ix+008h)		;7d71
	sub b			;7d74
	ld (ix+008h),a		;7d75
	ret			;7d78
L_7D79:
	xor a			;7d79
	ld (ix+000h),a		;7d7a
	pop bc			;7d7d
	ret			;7d7e
L_7D7F:
	push bc			;7d7f
	ld bc,00808h		;7d80
	ld a,003h		;7d83
	push de			;7d85
	push hl			;7d86
	call 0cdf6h		;7d87
	pop de			;7d8a
	call 0d00ah		;7d8b
	ex de,hl			;7d8e
	pop de			;7d8f
	call 0d00ah		;7d90
	pop bc			;7d93
	djnz L_7D7F		;7d94
	ret			;7d96
L_7D97:
	ld h,090h		;7d97
	ld l,098h		;7d99
	ld bc,03010h		;7d9b
	ld a,000h		;7d9e
	ld d,000h		;7da0
	call 0cdb7h		;7da2
L_7DA5:
	call L_7E1D		;7da5
	call L_7EAF		;7da8
	call L_7E26		;7dab
	call L_7EB8		;7dae
	call L_7E2F		;7db1
	call L_7EC1		;7db4
	call L_7E38		;7db7
	call L_7ECA		;7dba
	call L_7E41		;7dbd
	call L_7ED3		;7dc0
	call L_7E4A		;7dc3
	call L_7EDC		;7dc6
	call L_7E53		;7dc9
	call L_7EE5		;7dcc
	call L_7E5C		;7dcf
	call L_7EEE		;7dd2
	call L_7E70		;7dd5
	call L_7F02		;7dd8
	call L_7E79		;7ddb
	call L_7F0B		;7dde
	call L_7E82		;7de1
	call L_7F14		;7de4
	call L_7E8B		;7de7
	call L_7F1D		;7dea
	call L_7E94		;7ded
	call L_7F26		;7df0
	call L_7E9D		;7df3
	call L_7F2F		;7df6
	call L_7EA6		;7df9
	call L_7F38		;7dfc
	ld hl,0db82h		;7dff
	ld b,00fh		;7e02
L_7E04:
	dec (hl)			;7e04
	dec (hl)			;7e05
	inc hl			;7e06
	inc hl			;7e07
	djnz L_7E04		;7e08
	ld hl,0db83h		;7e0a
	ld b,00fh		;7e0d
L_7E0F:
	inc (hl)			;7e0f
	inc (hl)			;7e10
	inc hl			;7e11
	inc hl			;7e12
	djnz L_7E0F		;7e13
	ld a,(0db82h)		;7e15
	cp 0feh		;7e18
	ret z			;7e1a
	jr L_7DA5		;7e1b
L_7E1D:
	ld a,(0db82h)		;7e1d
	ld l,000h		;7e20
	ld e,020h		;7e22
	jr L_7E63		;7e24
L_7E26:
	ld a,(0db84h)		;7e26
	ld l,008h		;7e29
	ld e,028h		;7e2b
	jr L_7E63		;7e2d
L_7E2F:
	ld a,(0db86h)		;7e2f
	ld l,010h		;7e32
	ld e,030h		;7e34
	jr L_7E63		;7e36
L_7E38:
	ld a,(0db88h)		;7e38
	ld l,018h		;7e3b
	ld e,038h		;7e3d
	jr L_7E63		;7e3f
L_7E41:
	ld a,(0db8ah)		;7e41
	ld l,020h		;7e44
	ld e,040h		;7e46
	jr L_7E63		;7e48
L_7E4A:
	ld a,(0db8ch)		;7e4a
	ld l,028h		;7e4d
	ld e,048h		;7e4f
	jr L_7E63		;7e51
L_7E53:
	ld a,(0db8eh)		;7e53
	ld l,030h		;7e56
	ld e,050h		;7e58
	jr L_7E63		;7e5a
L_7E5C:
	ld a,(0db90h)		;7e5c
	ld l,038h		;7e5f
	ld e,058h		;7e61
L_7E63:
	cp 0a1h		;7e63
	ret nc			;7e65
	ld h,a			;7e66
	ld d,a			;7e67
	ld bc,00208h		;7e68
	ld a,001h		;7e6b
	jp 0cdf6h		;7e6d
L_7E70:
	ld a,(0db92h)		;7e70
	ld l,040h		;7e73
	ld e,060h		;7e75
	jr L_7E63		;7e77
L_7E79:
	ld a,(0db94h)		;7e79
	ld l,048h		;7e7c
	ld e,068h		;7e7e
	jr L_7E63		;7e80
L_7E82:
	ld a,(0db96h)		;7e82
	ld l,050h		;7e85
	ld e,070h		;7e87
	jr L_7E63		;7e89
L_7E8B:
	ld a,(0db98h)		;7e8b
	ld l,058h		;7e8e
	ld e,078h		;7e90
	jr L_7E63		;7e92
L_7E94:
	ld a,(0db9ah)		;7e94
	ld l,060h		;7e97
	ld e,080h		;7e99
	jr L_7E63		;7e9b
L_7E9D:
	ld a,(0db9ch)		;7e9d
	ld l,068h		;7ea0
	ld e,088h		;7ea2
	jr L_7E63		;7ea4
L_7EA6:
	ld a,(0db9eh)		;7ea6
	ld l,070h		;7ea9
	ld e,090h		;7eab
	jr L_7E63		;7ead
L_7EAF:
	ld a,(0db83h)		;7eaf
	ld l,000h		;7eb2
	ld e,020h		;7eb4
	jr L_7EF5		;7eb6
L_7EB8:
	ld a,(0db85h)		;7eb8
	ld l,008h		;7ebb
	ld e,028h		;7ebd
	jr L_7EF5		;7ebf
L_7EC1:
	ld a,(0db87h)		;7ec1
	ld l,010h		;7ec4
	ld e,030h		;7ec6
	jr L_7EF5		;7ec8
L_7ECA:
	ld a,(0db89h)		;7eca
	ld l,018h		;7ecd
	ld e,038h		;7ecf
	jr L_7EF5		;7ed1
L_7ED3:
	ld a,(0db8bh)		;7ed3
	ld l,020h		;7ed6
	ld e,040h		;7ed8
	jr L_7EF5		;7eda
L_7EDC:
	ld a,(0db8dh)		;7edc
	ld l,028h		;7edf
	ld e,048h		;7ee1
	jr L_7EF5		;7ee3
L_7EE5:
	ld a,(0db8fh)		;7ee5
	ld l,030h		;7ee8
	ld e,050h		;7eea
	jr L_7EF5		;7eec
L_7EEE:
	ld a,(0db91h)		;7eee
	ld l,038h		;7ef1
	ld e,058h		;7ef3
L_7EF5:
	cp 0a2h		;7ef5
	ret c			;7ef7
	ld h,a			;7ef8
	ld d,a			;7ef9
	ld bc,00208h		;7efa
	ld a,001h		;7efd
	jp 0cdf6h		;7eff
L_7F02:
	ld a,(0db93h)		;7f02
	ld l,040h		;7f05
	ld e,060h		;7f07
	jr L_7EF5		;7f09
L_7F0B:
	ld a,(0db95h)		;7f0b
	ld l,048h		;7f0e
	ld e,068h		;7f10
	jr L_7EF5		;7f12
L_7F14:
	ld a,(0db97h)		;7f14
	ld l,050h		;7f17
	ld e,070h		;7f19
	jr L_7EF5		;7f1b
L_7F1D:
	ld a,(0db99h)		;7f1d
	ld l,058h		;7f20
	ld e,078h		;7f22
	jr L_7EF5		;7f24
L_7F26:
	ld a,(0db9bh)		;7f26
	ld l,060h		;7f29
	ld e,080h		;7f2b
	jr L_7EF5		;7f2d
L_7F2F:
	ld a,(0db9dh)		;7f2f
	ld l,068h		;7f32
	ld e,088h		;7f34
	jr L_7EF5		;7f36
L_7F38:
	ld a,(0db9fh)		;7f38
	ld l,070h		;7f3b
	ld e,090h		;7f3d
	jr L_7EF5		;7f3f
L_7F41:
	ld (0dbb7h),a		;7f41
	ld (0b5dah),a		;7f44
	ret			;7f47

; ----------------------------------------------------------------------
; DATOS resto_7F48: nadie lo lee; 181 de 184 bytes son copia de f3B+3149 (lo
;   que habia en la memoria)
;   0x7f48..0x8000  (184 bytes)
DATA_resto_7F48:
	defb 000h,0c6h,07fh,0fdh,002h,0a0h,03ch,09eh,03ch,082h,024h,0fch,03ch,081h,024h,07eh	; 7f48  ......<.<.$.<.$~
	defb 03ch,0feh,024h,082h,024h,0feh,04ch,0feh,07fh,0ffh,003h,010h,006h,0fch,03fh,002h	; 7f58  <.$.$.L.......?.
	defb 000h,080h,03fh,0feh,000h,080h,07fh,0ffh,010h,0feh,07ch,082h,004h,0feh,008h,0feh	; 7f68  ..?.......|.....
	defb 018h,082h,074h,0feh,010h,089h,017h,00fh,038h,016h,07dh,0ffh,000h,010h,03bh,0e8h	; 7f78  ..t.....8.}.....
	defb 038h,088h,000h,08ch,07ch,0f5h,07fh,083h,078h,0ffh,005h,0bah,079h,0c7h,00fh,0f8h	; 7f88  8...|...x...y...
	defb 00fh,0f8h,00fh,0f8h,00fh,0f8h,03ch,01eh,008h,080h,008h,0fch,07fh,0ffh,028h,08ah	; 7f98  ......<.......(.
	defb 024h,092h,02fh,0fah,02ch,09ah,03fh,0feh,000h,080h,07fh,0ffh,00fh,0f8h,00fh,0f8h	; 7fa8  $./.,.?.........
	defb 01fh,0fch,07fh,0ffh,01fh,0fch,003h,080h,009h,004h,019h,044h,031h,064h,051h,024h	; 7fb8  ...........D1dQ$
	defb 011h,004h,011h,06eh,017h,09ah,010h,0e1h,013h,0fch,012h,004h,013h,0fch,012h,004h	; 7fc8  ...n............
	defb 013h,0fch,012h,040h,006h,041h,078h,07fh,000h,080h,07fh,0ffh,04fh,0f9h,000h,030h	; 7fd8  ...@.Ax.....O..0
	defb 000h,0c0h,07fh,0ffh,000h,080h,003h,080h,000h,080h,01fh,0fch,000h,080h,07fh,0ffh	; 7fe8  ................
	defb 07fh,0ffh,010h,010h,008h,010h,0e4h,0edh	; 7ff8  ........
