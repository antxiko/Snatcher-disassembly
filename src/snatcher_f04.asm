; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f04 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_C622:	equ 0x0c622
L_CC45:	equ 0x0cc45
L_CCFD:	equ 0x0ccfd
L_CD13:	equ 0x0cd13

; ======================================================================
; CODIGO 0xc000..0xc1f7  (503 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRADA: el sector 1 (f03) salta aqui. Inicio (0xD1F5) y a esperar: todo va por la interrupcion =====
; ----------------------------------------------------------------------
entrada:		; el sector 1 salta aqui
	di			;c000
	call inicio		;c001
	ei			;c004
L_C005:
	jr L_C005		;c005
interrupcion:		; H.TIMI (0xFD9A) = jp 0xC007 (lo pone 0xD304): cada cuadro
	di			;c007
	ld hl,00000h		;c008
	ld a,(0fcc1h)		;c00b
	call 04000h		;c00e
	call 0013eh		;c011   ; BIOS RDVDP - Reads VDP status register
	ld hl,0dbc3h		;c014
	set 0,(hl)		;c017
	ld hl,0dba4h		;c019
	inc (hl)			;c01c
	ld hl,0db1fh		;c01d
	ld a,(hl)			;c020
	and a			;c021
	ld (hl),001h		;c022
	jp nz,L_C0AA		;c024
	call registros_banco		;c027
	ld a,002h		;c02a
	ld (09000h),a		;c02c
	inc a			;c02f
	ld (0b000h),a		;c030
	ld a,(0dbc8h)		;c033
	or a			;c036
	jr nz,L_C03F		;c037
	ld a,(0dbc9h)		;c039
	ld (0dbc7h),a		;c03c
L_C03F:
	ld a,006h		;c03f
	ld (09000h),a		;c041
	inc a			;c044
	ld (0b000h),a		;c045
	call ram_escribible		;c048
	ld hl,0dba7h		;c04b
	inc (hl)			;c04e
	call L_C0BA		;c04f
	di			;c052
	call registros_banco		;c053
	ld a,(0db07h)		;c056
	ld (09000h),a		;c059
	ld a,(0db08h)		;c05c
	ld (0b000h),a		;c05f
	call ram_escribible		;c062
	ld hl,0db1fh		;c065
	ld (hl),000h		;c068
	ld a,(0db0fh)		;c06a
	bit 0,a		;c06d
	jr nz,L_C078		;c06f
	ld a,(0db73h)		;c071
	and a			;c074
	call nz,0819ah		;c075
L_C078:
	call L_C23F		;c078
	ld hl,0db12h		;c07b
	ld a,(hl)			;c07e
	and a			;c07f
	ld (hl),001h		;c080
	jr nz,L_C0AA		;c082
	ei			;c084
	call L_C0BD		;c085
	ld bc,(0dbc1h)		;c088
	inc bc			;c08c
	ld (0dbc1h),bc		;c08d
	ld a,(0dba4h)		;c091
	cp 002h		;c094
	jr c,L_C0A5		;c096
	ld (0dbbdh),a		;c098
	xor a			;c09b
	ld (0dba4h),a		;c09c
	call tecla		;c09f
	call 0407ah		;c0a2   ; el motor: su rutina de cada cuadro (0x407A)
L_C0A5:
	ld hl,0db12h		;c0a5
	ld (hl),000h		;c0a8
L_C0AA:
	call 0013eh		;c0aa   ; BIOS RDVDP - Reads VDP status register
	push af			;c0ad
	ld hl,00000h		;c0ae
	ld a,(0db0eh)		;c0b1
	call 04000h		;c0b4
	pop af			;c0b7
	ei			;c0b8
	ret			;c0b9
L_C0BA:
	jp 08585h		;c0ba
L_C0BD:
	ld a,007h		;c0bd
	call 00141h		;c0bf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	and 010h		;c0c2
	ret nz			;c0c4
L_C0C5:
	ld d,000h		;c0c5
L_C0C7:
	ret			;c0c7

; ----------------------------------------------------------------------
; ===== EL DEPURADOR (muerto): banco 8 del cartucho en 0x6000 y call 0x6000 =====
; ----------------------------------------------------------------------
depurador:		; MUERTO: 0xC12D llama 0xC0C7 (el ret de antes) en vez de aqui
	ld a,0c9h		;c0c8
	ld (0fd9ah),a		;c0ca
	call registros_banco		;c0cd
	ld a,(0db06h)		;c0d0
	ld bc,(0db07h)		;c0d3
	push af			;c0d7
	push bc			;c0d8
	ld a,008h		;c0d9
	ld (07000h),a		;c0db
	call ram_escribible		;c0de
	call 06000h		;c0e1
	di			;c0e4
	call registros_banco		;c0e5
	pop bc			;c0e8
	pop af			;c0e9
	ld (07000h),a		;c0ea
	ld (0db07h),bc		;c0ed
	ld a,b			;c0f1
	ld (0b000h),a		;c0f2
	ld a,c			;c0f5
	ld (09000h),a		;c0f6
	call ram_escribible		;c0f9
	ld a,0c3h		;c0fc
	ld (0fd9ah),a		;c0fe
	ret			;c101
depurador_nada:		; ret: las llamadas al depurador de 0xC351 y f0D apuntan aqui en la version vendida
	ret			;c102
depurador_parada:		; MUERTO: guarda todos los registros y entra al depurador
	call L_C108		;c103
	pop af			;c106
	ret			;c107
L_C108:
	push hl			;c108
	push bc			;c109
	push de			;c10a
	exx			;c10b
	ex af,af'			;c10c
	push af			;c10d
	push hl			;c10e
	push bc			;c10f
	push de			;c110
	push ix		;c111
	push iy		;c113
	exx			;c115
	push hl			;c116
	ld hl,0dbc3h		;c117
	res 7,(hl)		;c11a
	pop hl			;c11c
	ld a,i		;c11d
	ex af,af'			;c11f
	ld a,(0dbc3h)		;c120
	bit 7,a		;c123
	jr z,L_C12A		;c125
	add a,a			;c127
	jr L_C12B		;c128
L_C12A:
	ex af,af'			;c12a
L_C12B:
	push af			;c12b
	di			;c12c
	call L_C0C7		;c12d
	pop af			;c130
	ex af,af'			;c131
	exx			;c132
	pop iy		;c133
	pop ix		;c135
	pop de			;c137
	pop bc			;c138
	pop hl			;c139
	pop af			;c13a
	ex af,af'			;c13b
	exx			;c13c
	pop de			;c13d
	pop bc			;c13e
	pop hl			;c13f
	ret po			;c140
	ei			;c141
	ret			;c142

; ----------------------------------------------------------------------
; ===== TECLADO =====
; ----------------------------------------------------------------------
tecla:		; lee el teclado (0xC170, 0xC1C8) y la tecla pulsada de la matriz de 0xDB60
	call L_C170		;c143
	call L_C1C8		;c146
L_C149:
	ld hl,0db60h		;c149
	ld d,000h		;c14c
	ld b,009h		;c14e
L_C150:
	ld a,(hl)			;c150
	ld c,008h		;c151
L_C153:
	rla			;c153
	jr c,L_C15F		;c154
	dec c			;c156
	jr nz,L_C153		;c157
	inc hl			;c159
	inc hl			;c15a
	inc d			;c15b
	djnz L_C150		;c15c
	ret			;c15e
L_C15F:
	dec c			;c15f
	ld a,d			;c160
	add a,a			;c161
	add a,a			;c162
	add a,a			;c163
	add a,c			;c164
	ld hl,0c1f7h		;c165
	call 04173h		;c168
	ld a,(hl)			;c16b
	ld (0db16h),a		;c16c
	ret			;c16f
L_C170:
	xor a			;c170
	ld (0db15h),a		;c171
	ld (0db16h),a		;c174
	ld a,009h		;c177
	call 00141h		;c179   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c17c
	ld e,a			;c17d
	ld a,00ah		;c17e
	call 00141h		;c180   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c183
	rra			;c184
	rr e		;c185
	rra			;c187
	rr e		;c188
	rra			;c18a
	rr e		;c18b
	ld d,a			;c18d
	xor a			;c18e
	call 00141h		;c18f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c192
	or e			;c193
	ld hl,0db60h		;c194
	call L_C1EF		;c197
	ld a,001h		;c19a
	call 00141h		;c19c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c19f
	ld e,a			;c1a0
	ld a,d			;c1a1
	and 007h		;c1a2
	or e			;c1a4
	call L_C1EF		;c1a5
	ld a,002h		;c1a8
	call 00141h		;c1aa   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c1ad
	ld e,a			;c1ae
	ld a,d			;c1af
	rra			;c1b0
	and 00ch		;c1b1
	or e			;c1b3
	call L_C1EF		;c1b4
	ld a,003h		;c1b7
	ld b,006h		;c1b9
L_C1BB:
	push af			;c1bb
	call 00141h		;c1bc   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c1bf
	call L_C1EF		;c1c0
	pop af			;c1c3
	inc a			;c1c4
	djnz L_C1BB		;c1c5
	ret			;c1c7
L_C1C8:
	ld hl,0db61h		;c1c8
	ld d,000h		;c1cb
	ld b,009h		;c1cd
L_C1CF:
	ld a,(hl)			;c1cf
	ld c,008h		;c1d0
L_C1D2:
	rla			;c1d2
	jr c,L_C1DE		;c1d3
	dec c			;c1d5
	jr nz,L_C1D2		;c1d6
	inc hl			;c1d8
	inc hl			;c1d9
	inc d			;c1da
	djnz L_C1CF		;c1db
	ret			;c1dd
L_C1DE:
	dec c			;c1de
	ld a,d			;c1df
	add a,a			;c1e0
	add a,a			;c1e1
	add a,a			;c1e2
	add a,c			;c1e3
	ld hl,0c1f7h		;c1e4
	call 04173h		;c1e7
	ld a,(hl)			;c1ea
	ld (0db15h),a		;c1eb
	ret			;c1ee
L_C1EF:
	ld c,(hl)			;c1ef
	ld (hl),a			;c1f0
	xor c			;c1f1
	and (hl)			;c1f2
	inc hl			;c1f3
	ld (hl),a			;c1f4
	inc hl			;c1f5
	ret			;c1f6

; ----------------------------------------------------------------------
; DATOS teclado: caracteres por fila y columna de la matriz (ld hl,0xC1F7 en
;   0xC166 y 0xC1E5) (72 bytes)
;   0xc1f7..0xc23f  (72 bytes)
DATA_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; c1f7  01234567
	defb 038h,039h,02dh,05eh,03fh,040h,05bh,03bh	; c1ff  89-^?@[.
	defb 03ah,05dh,02ch,02eh,02fh,05fh,041h,042h	; c207  :],./_AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; c20f  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; c217  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; c21f  STUVWXYZ
	defb 006h,000h,03fh,03fh,000h,001h,002h,003h	; c227  ..??....
	defb 004h,005h,000h,000h,000h,008h,03fh,00dh	; c22f  ......?.
	defb 020h,02eh,03fh,008h,000h,000h,000h,000h	; c237   .?.....

; ======================================================================
; CODIGO 0xc23f..0xc6cc  (1165 bytes)
; ======================================================================


L_C23F:
	ld hl,0db20h		;c23f
	ld a,(hl)			;c242
	inc a			;c243
	ld (hl),a			;c244
	cp 006h		;c245
	ret c			;c247
	ld (hl),000h		;c248
	inc hl			;c24a
	ld c,00ah		;c24b
	call L_C25B		;c24d
	ret c			;c250
	ld c,03ch		;c251
	call L_C25B		;c253
	ret c			;c256
	call L_C25B		;c257
	ret c			;c25a
L_C25B:
	inc (hl)			;c25b
	inc hl			;c25c
	jr nz,L_C260		;c25d
	inc (hl)			;c25f
L_C260:
	inc hl			;c260
	ld a,(hl)			;c261
	inc a			;c262
	ld (hl),a			;c263
	cp c			;c264
	ret c			;c265
	ld (hl),000h		;c266
	inc hl			;c268
	ret			;c269
L_C26A:
	or a			;c26a
	ret			;c26b

; ----------------------------------------------------------------------
; ===== ERRORES: A = el numero (la tabla del depurador, f44 0x6EB1, les da nombre) =====
; ----------------------------------------------------------------------
error:		; A = numero de error: 0x05 CMD_BUF_OVER, 0x08 SCN_BUF_OVER, 0x21-0x29 del guion, 0x51-0x54 del disco (nombres del depurador)
	call bancos_normal		;c26c
	ld (0b54ah),a		;c26f
	jp L_C0C5		;c272

; ----------------------------------------------------------------------
; ===== BANCOS DEL CARTUCHO DE SONIDO (64 KB de RAM en bancos de 8 KB) =====
; ----------------------------------------------------------------------
bancos_45:		; bancos 4 y 5 en la pagina 2 (0x8000-0xBFFF): la cache de lecturas
	di			;c275
	push af			;c276
	call registros_banco		;c277
	ld a,004h		;c27a
	push hl			;c27c
	jr L_C294		;c27d
bancos_67:		; bancos 6 y 7 en la pagina 2: el controlador de sonido (f0D)
	di			;c27f
	push af			;c280
	call registros_banco		;c281
	ld a,006h		;c284
	push hl			;c286
	jr L_C294		;c287
bancos_normal:		; la disposicion normal: 0 y 1 en la pagina 1 (el motor), 2 y 3 en la pagina 2
	di			;c289
	push af			;c28a
	call registros_banco		;c28b
	push hl			;c28e
	call bancos_01_p1		;c28f
	ld a,002h		;c292
L_C294:
	call bancos_p2		;c294
	pop hl			;c297
	call ram_escribible		;c298
	pop af			;c29b
	ei			;c29c
	ret			;c29d
banco1_p2:		; SIN LLAMADA: banco 1 en 0x8000
	di			;c29e
	push af			;c29f
	call registros_banco		;c2a0
	push hl			;c2a3
	ld a,001h		;c2a4
	call banco_8000		;c2a6
	pop hl			;c2a9
	call ram_escribible		;c2aa
	pop af			;c2ad
	ei			;c2ae
	ret			;c2af
banco3_a000:		; banco 3 en 0xA000-0xBFFF
	di			;c2b0
	push af			;c2b1
	call registros_banco		;c2b2
	push hl			;c2b5
	ld a,003h		;c2b6
	call L_C2D5		;c2b8
	pop hl			;c2bb
	call ram_escribible		;c2bc
	pop af			;c2bf
	ei			;c2c0
	ret			;c2c1
bancos_01_p1:		; bancos 0 y 1 en la pagina 1 (escribe 0x5000 y 0x7000)
	xor a			;c2c2
	ld hl,0db05h		;c2c3
	ld (05000h),a		;c2c6
	ld (hl),a			;c2c9
	inc a			;c2ca
	inc hl			;c2cb
	ld (07000h),a		;c2cc
	ld (hl),a			;c2cf
	ret			;c2d0
bancos_p2:		; bancos A y A+1 en la pagina 2 (escribe 0x9000 y 0xB000)
	call banco_8000		;c2d1
	inc a			;c2d4
L_C2D5:
	ld hl,0db08h		;c2d5
	ld (0b000h),a		;c2d8
	ld (hl),a			;c2db
	ret			;c2dc
banco_8000:		; banco A en 0x8000-0x9FFF (escribe 0x9000)
	ld hl,0db07h		;c2dd
	ld (09000h),a		;c2e0
	ld (hl),a			;c2e3
	ret			;c2e4
L_C2E5:
	di			;c2e5
	push af			;c2e6
	call registros_banco		;c2e7
	pop af			;c2ea
	ei			;c2eb
	ret			;c2ec
registros_banco:		; 0xBFFE = 0x20: la RAM no se escribe y las escrituras a 0x5000/0x7000/0x9000/0xB000 cambian banco
	ld a,020h		;c2ed
	ld (0bffeh),a		;c2ef
	ret			;c2f2
L_C2F3:
	di			;c2f3
	push af			;c2f4
	call ram_escribible		;c2f5
	pop af			;c2f8
	ei			;c2f9
	ret			;c2fa
ram_escribible:		; 0xBFFE = 0x30: la RAM del cartucho se puede escribir
	ld a,030h		;c2fb
	ld (0bffeh),a		;c2fd
	ret			;c300

; ----------------------------------------------------------------------
; ===== DISCO: QUE DISCO HAY METIDO Y LECTURA DE FICHEROS =====
; ----------------------------------------------------------------------
disco_metido:		; lee el sector 0 del disco que haya y devuelve su numero (byte 0x1D del sector 0: 0, 1 o 2)
	di			;c301
	push de			;c302
	ld a,0ffh		;c303
	call L_C34D		;c305
	pop de			;c308
	push iy		;c309
	push ix		;c30b
	push hl			;c30d
	push de			;c30e
	push bc			;c30f
	call musica_fuera		;c310
	ld hl,0dbc4h		;c313
	set 0,(hl)		;c316
	call L_C38B		;c318
	ld ix,0dbaah		;c31b
	ld (ix+000h),001h		;c31f
	ld de,0d200h		;c323
	ld c,01ah		;c326
	call 0f37dh		;c328
	ld l,000h		;c32b
	ld h,001h		;c32d
	ld de,00000h		;c32f
	ld c,02fh		;c332
	call 0f37dh		;c334
	call L_C3BB		;c337
	di			;c33a
	ld a,(0dbb8h)		;c33b
	ld (0fd9ah),a		;c33e
	ei			;c341
	ld a,(0d21dh)		;c342
	pop bc			;c345
	pop de			;c346
	pop hl			;c347
	pop ix		;c348
	pop iy		;c34a
	ret			;c34c
L_C34D:
	push de			;c34d
	ld d,004h		;c34e
	ld e,a			;c350
	call depurador_nada		;c351
	pop de			;c354
	ret			;c355
lee_fichero:		; A = fichero (tabla de 0xC6CC), HL = desde (bytes), DE = destino, BC = cuantos
	push iy		;c356
	push ix		;c358
	ld ix,0dbaah		;c35a
	ld (ix+000h),001h		;c35e
	call lectura		;c362
	pop ix		;c365
	pop iy		;c367
	ret			;c369
lee_fichero_sin_timi:		; lo mismo con H.TIMI apagado durante la lectura
	di			;c36a
	call L_C34D		;c36b
	call L_C38B		;c36e
	jr L_C381		;c371
lee_fichero_sin_timi2:		; lo mismo (otra entrada)
	di			;c373
	push af			;c374
	ld a,(0fd9ah)		;c375
	ld (0dbb8h),a		;c378
	ld a,0c9h		;c37b
	ld (0fd9ah),a		;c37d
	pop af			;c380
L_C381:
	call lee_fichero		;c381
	ld a,(0dbb8h)		;c384
	ld (0fd9ah),a		;c387
	ret			;c38a
L_C38B:
	push af			;c38b
	ld a,(0fd9ah)		;c38c
	ld (0dbb8h),a		;c38f
	ld a,0c9h		;c392
	ld (0fd9ah),a		;c394
	pop af			;c397
	ret			;c398
lectura:		; rellena el registro de 0xDA00 y lee por la BDOS (0x1A pone el bufer, 0x2F lee sectores)
	di			;c399
	ld (0da00h),a		;c39a
	ld (0da01h),hl		;c39d
	ld (0da03h),de		;c3a0
	ld (0da05h),bc		;c3a4
	ld ix,0da00h		;c3a8
	call sector_del_fichero		;c3ac
	call L_C491		;c3af
	call L_C3E9		;c3b2
	call L_C3C5		;c3b5
	call L_C413		;c3b8
L_C3BB:
	ld b,000h		;c3bb
L_C3BD:
	push bc			;c3bd
	call 0db09h		;c3be
	pop bc			;c3c1
	djnz L_C3BD		;c3c2
	ret			;c3c4
L_C3C5:
	ld e,(ix+00ch)		;c3c5
	ld d,(ix+00dh)		;c3c8
	push ix		;c3cb
	ld c,01ah		;c3cd
	call 0f37dh		;c3cf
	pop ix		;c3d2
	ld l,000h		;c3d4
	ld h,(ix+00bh)		;c3d6
	ld e,(ix+007h)		;c3d9
	ld d,(ix+008h)		;c3dc
	push ix		;c3df
	ld c,02fh		;c3e1
	call 0f37dh		;c3e3
	pop ix		;c3e6
	ret			;c3e8
L_C3E9:
	ld c,(ix+009h)		;c3e9
	ld b,(ix+00ah)		;c3ec
	ld a,c			;c3ef
	or b			;c3f0
	jr z,L_C3FE		;c3f1
	ld l,(ix+00ch)		;c3f3
	ld h,(ix+00dh)		;c3f6
	ld de,0d600h		;c3f9
	ldir		;c3fc
L_C3FE:
	ld c,(ix+010h)		;c3fe
	ld b,(ix+011h)		;c401
	ld a,c			;c404
	or b			;c405
	ret z			;c406
	ld l,(ix+00eh)		;c407
	ld h,(ix+00fh)		;c40a
	ld de,0d800h		;c40d
	ldir		;c410
	ret			;c412
L_C413:
	ld c,(ix+009h)		;c413
	ld b,(ix+00ah)		;c416
	ld a,c			;c419
	or b			;c41a
	jr z,L_C428		;c41b
	ld e,(ix+00ch)		;c41d
	ld d,(ix+00dh)		;c420
	ld hl,0d600h		;c423
	ldir		;c426
L_C428:
	ld c,(ix+010h)		;c428
	ld b,(ix+011h)		;c42b
	ld a,c			;c42e
	or b			;c42f
	ret z			;c430
	ld e,(ix+00eh)		;c431
	ld d,(ix+00fh)		;c434
	ld hl,0d800h		;c437
	ldir		;c43a
	ret			;c43c
sector_del_fichero:		; la palabra del fichero en 0xC6CC: sector = (w >> 2) & 0x7FF, mas el desplazamiento / 512
	ld l,(ix+000h)		;c43d
	ld h,000h		;c440
	add hl,hl			;c442
	ld de,0c6cch		;c443
	add hl,de			;c446
	ld e,(hl)			;c447
	inc hl			;c448
	ld d,(hl)			;c449
	rr d		;c44a
	rr e		;c44c
	rr d		;c44e
	rr e		;c450
	ld a,d			;c452
	and 007h		;c453
	ld d,a			;c455
	ld l,(ix+001h)		;c456
	ld h,(ix+002h)		;c459
	ld bc,00200h		;c45c
L_C45F:
	and a			;c45f
	sbc hl,bc		;c460
	jr c,L_C467		;c462
	inc de			;c464
	jr L_C45F		;c465
L_C467:
	add hl,bc			;c467
	ld (ix+009h),l		;c468
	ld (ix+00ah),h		;c46b
	ld (ix+007h),e		;c46e
	ld (ix+008h),d		;c471
	ld e,(ix+005h)		;c474
	ld d,(ix+006h)		;c477
	add hl,de			;c47a
	ld (ix+012h),l		;c47b
	ld (ix+013h),h		;c47e
	xor a			;c481
	ld bc,00200h		;c482
L_C485:
	inc a			;c485
	and a			;c486
	sbc hl,bc		;c487
	jr z,L_C48D		;c489
	jr nc,L_C485		;c48b
L_C48D:
	ld (ix+00bh),a		;c48d
	ret			;c490
L_C491:
	ld l,(ix+003h)		;c491
	ld h,(ix+004h)		;c494
	ld e,(ix+009h)		;c497
	ld d,(ix+00ah)		;c49a
	and a			;c49d
	sbc hl,de		;c49e
	ld (ix+00ch),l		;c4a0
	ld (ix+00dh),h		;c4a3
	ld l,(ix+003h)		;c4a6
	ld h,(ix+004h)		;c4a9
	ld e,(ix+005h)		;c4ac
	ld d,(ix+006h)		;c4af
	add hl,de			;c4b2
	ld (ix+00eh),l		;c4b3
	ld (ix+00fh),h		;c4b6
	ld l,(ix+012h)		;c4b9
	ld a,(ix+013h)		;c4bc
	and 001h		;c4bf
	ld h,a			;c4c1
	or l			;c4c2
	ex de,hl			;c4c3
	ld hl,00000h		;c4c4
	jr z,L_C4CF		;c4c7
	ld hl,00200h		;c4c9
	and a			;c4cc
	sbc hl,de		;c4cd
L_C4CF:
	ld (ix+010h),l		;c4cf
	ld (ix+011h),h		;c4d2
	ret			;c4d5
L_C4D6:
	ret c			;c4d6
	call nz,0010eh		;c4d7   ; BIOS SCALXY - Scales X and Y coordinates
	ret			;c4da

; ----------------------------------------------------------------------
; ===== DESTINOS DE LA ORDEN 0x5C DEL GUION (tabla 0x7927 del motor) =====
; ----------------------------------------------------------------------
L_C4DB:
	call musica_fuera		;c4db
	call carga_f09		;c4de
	call 07000h		;c4e1
	call L_C52C		;c4e4
	jp musica_0xEF0B		;c4e7
L_C4EA:
	ld hl,0bd01h		;c4ea
	ld a,(hl)			;c4ed
	dec hl			;c4ee
	or (hl)			;c4ef
	call nz,L_CA7F		;c4f0
	ld hl,0bd41h		;c4f3
	ld a,(hl)			;c4f6
	dec hl			;c4f7
	or (hl)			;c4f8
	call nz,06e1bh		;c4f9
	call L_C7DF		;c4fc
	ld de,(0b528h)		;c4ff
	ld (0b540h),de		;c503
	call musica_fuera		;c507
	ld hl,0dbc4h		;c50a
	set 1,(hl)		;c50d
	push hl			;c50f
	ld hl,(0b550h)		;c510
	call L_C7D2		;c513
	pop hl			;c516
	res 1,(hl)		;c517
	ret			;c519
partida_2:		; f09 con A = 2 (grabar/cargar partida) y vuelve a dejar el motor de la VRAM
	ld a,002h		;c51a
	jr L_C523		;c51c
L_C51E:
	xor a			;c51e
	jr L_C523		;c51f
L_C521:
	ld a,001h		;c521
L_C523:
	call L_C842		;c523
	call carga_f09		;c526
	call 0701ch		;c529
L_C52C:
	ld hl,0c800h		;c52c
	ld de,07000h		;c52f
	ld bc,01000h		;c532
	jp vram_a_ram		;c535
carga_f09:		; fichero 09 al banco 1 (= 0x7000-0x71FF del motor)
	di			;c538
	push af			;c539
	ld a,001h		;c53a
	call L_C559		;c53c
	ld a,009h		;c53f
	ld de,09000h		;c541
	ld bc,00200h		;c544
	call L_C553		;c547
	di			;c54a
	ld a,002h		;c54b
	call L_C559		;c54d
	pop af			;c550
	ei			;c551
	ret			;c552
L_C553:
	ld hl,00000h		;c553
	jp lee_fichero_sin_timi		;c556
L_C559:
	push af			;c559
	call registros_banco		;c55a
	pop af			;c55d
	call banco_8000		;c55e
	jp ram_escribible		;c561
carga_f07:		; fichero 07 en 0x9000 (0xDB81 = 1)
	ld a,001h		;c564
	ld (0db81h),a		;c566
	ld a,007h		;c569
	ld de,09000h		;c56b
	ld bc,00800h		;c56e
	jr L_C553		;c571
L_C573:
	ld a,(ix+001h)		;c573
	ld c,(ix+002h)		;c576
	ld l,(ix+003h)		;c579
	ld h,(ix+004h)		;c57c
	ld e,(ix+005h)		;c57f
	ld d,(ix+006h)		;c582
	ld b,(ix+007h)		;c585
	exx			;c588
	ld l,(ix+018h)		;c589
	exx			;c58c
	call L_D13F		;c58d
	jr nc,L_C573		;c590
	ret			;c592
creditos:		; OTRO PROGRAMA: fichero 41 a los bancos 0-1, fichero 0A en 0x8000 y jp 0x8056
	di			;c593
	xor a			;c594
	call L_C559		;c595
	ld a,041h		;c598
	ld de,08200h		;c59a
	ld bc,01e00h		;c59d
	call L_C553		;c5a0
	ld a,001h		;c5a3
	call L_C559		;c5a5
	ld a,001h		;c5a8
	ld (0dbc8h),a		;c5aa
	ld a,041h		;c5ad
	ld de,08000h		;c5af
	ld bc,02000h		;c5b2
	ld hl,01e00h		;c5b5
	call lee_fichero_sin_timi		;c5b8
	call bancos_normal		;c5bb
	ld a,00ah		;c5be
	ld de,08000h		;c5c0
	ld bc,03e00h		;c5c3
	call L_C553		;c5c6
	jp 08056h		;c5c9
carga_f45:		; fichero 45 en 0x9400 (0xDBBE bits 0 y 7)
	ld hl,0dbbeh		;c5cc
	bit 0,(hl)		;c5cf
	ret nz			;c5d1
	di			;c5d2
	set 0,(hl)		;c5d3
	set 7,(hl)		;c5d5
	ld a,045h		;c5d7
	ld de,09400h		;c5d9
	ld bc,00400h		;c5dc
	jp L_C553		;c5df
L_C5E2:
	ld a,00eh		;c5e2
	ld hl,00000h		;c5e4
	call 044eah		;c5e7
	ld de,0d000h		;c5ea
	ld b,00ch		;c5ed
L_C5EF:
	push bc			;c5ef
	push af			;c5f0
	push hl			;c5f1
	push de			;c5f2
	ld de,0d200h		;c5f3
	ld bc,00800h		;c5f6
	call lee_fichero_sin_timi		;c5f9
	ld hl,0d200h		;c5fc
	pop de			;c5ff
	push de			;c600
	ld bc,00800h		;c601
	call ram_a_vram		;c604
	pop de			;c607
	ld hl,00400h		;c608
	add hl,de			;c60b
	ex de,hl			;c60c
	pop hl			;c60d
	ld bc,00800h		;c60e
	add hl,bc			;c611
	pop af			;c612
	pop bc			;c613
	djnz L_C5EF		;c614
	jp 04c79h		;c616
L_C619:
	push hl			;c619
	push bc			;c61a
	push de			;c61b
	push hl			;c61c
	ld hl,04000h		;c61d
	ld a,(0f342h)		;c620
	call 00024h		;c623   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,08000h		;c626
	ld a,(0f343h)		;c629
	call 00024h		;c62c   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;c62f
	ld a,h			;c630
	or l			;c631
	call nz,L_C666		;c632
	add hl,hl			;c635
	add hl,hl			;c636
	add hl,hl			;c637
	add hl,hl			;c638
	ld de,04e00h		;c639
	add hl,de			;c63c
	ld de,0d580h		;c63d
	ld bc,00010h		;c640
	ldir		;c643
	ld hl,04000h		;c645
	ld a,(0db02h)		;c648
	call 00024h		;c64b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,08000h		;c64e
	ld a,(0db03h)		;c651
	call 00024h		;c654   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;c657
	pop de			;c658
	pop bc			;c659
	push bc			;c65a
	push de			;c65b
	ld hl,0d580h		;c65c
	call L_CF53		;c65f
	pop de			;c662
	pop bc			;c663
	pop hl			;c664
	ret			;c665
L_C666:
	ld de,04000h		;c666
	ld bc,04c96h		;c669
	call L_C67A		;c66c
	ld bc,04000h		;c66f
	and a			;c672
	sbc hl,bc		;c673
	srl h		;c675
	rr l		;c677
	ret			;c679
L_C67A:
	push hl			;c67a
	exx			;c67b
	pop hl			;c67c
	exx			;c67d
L_C67E:
	push bc			;c67e
	push bc			;c67f
	pop hl			;c680
	or a			;c681
	sbc hl,de		;c682
	ld bc,00020h		;c684
	sbc hl,bc		;c687
	pop bc			;c689
	jr c,L_C6B1		;c68a
	push de			;c68c
	pop hl			;c68d
	add hl,bc			;c68e
	srl h		;c68f
	rr l		;c691
	res 0,l		;c693
	inc hl			;c695
	ld a,(hl)			;c696
	dec hl			;c697
	exx			;c698
	cp h			;c699
	exx			;c69a
	jr c,L_C6AE		;c69b
	jr z,L_C6A1		;c69d
	jr L_C6AA		;c69f
L_C6A1:
	ld a,(hl)			;c6a1
	exx			;c6a2
	cp l			;c6a3
	exx			;c6a4
	jr c,L_C6AE		;c6a5
	ret z			;c6a7
	jr L_C6AA		;c6a8
L_C6AA:
	push hl			;c6aa
	pop bc			;c6ab
	jr L_C67E		;c6ac
L_C6AE:
	ex de,hl			;c6ae
	jr L_C67E		;c6af
L_C6B1:
	ex de,hl			;c6b1
	exx			;c6b2
	push hl			;c6b3
	exx			;c6b4
	pop bc			;c6b5
	ld d,000h		;c6b6
	jr L_C6BC		;c6b8
L_C6BA:
	inc hl			;c6ba
	inc hl			;c6bb
L_C6BC:
	ld a,(hl)			;c6bc
	cp c			;c6bd
	jr nz,L_C6BA		;c6be
	inc hl			;c6c0
	ld a,(hl)			;c6c1
	cp b			;c6c2
	jr z,L_C6CA		;c6c3
	inc hl			;c6c5
	dec d			;c6c6
	jr nz,L_C6BC		;c6c7
	ret			;c6c9
L_C6CA:
	dec hl			;c6ca
	ret			;c6cb

; ----------------------------------------------------------------------
; DATOS ficheros: LA TABLA DE FICHEROS: 71 palabras, disco << 13 | sector << 2
;   (tools/disco.py la lee) (142 bytes)
;   0xc6cc..0xc75a  (142 bytes)
DATA_ficheros:
	defw 00000h,02000h,04000h,00004h,00008h,00034h,000b4h,02004h	; c6cc
	defw 000c0h,000e0h,02014h,000e4h,000e8h,000f0h,010c4h,02e2ch	; c6dc
	defw 04ecch,011a4h,02f94h,0504ch,013e0h,0335ch,053cch,0139ch	; c6ec
	defw 032f4h,0537ch,01308h,031c8h,0525ch,012d8h,03190h,0522ch	; c6fc
	defw 013ech,0336ch,053dch,0012ch,02084h,04004h,002d8h,0224ch	; c70c
	defw 04204h,004c8h,0243ch,04404h,00698h,02630h,045f8h,00868h	; c71c
	defw 02800h,047e4h,00a64h,029e0h,049d4h,00c2ch,02ba0h,04bb8h	; c72c
	defw 00df4h,02d28h,04d84h,00fcch,0109ch,010a8h,014c8h,03498h	; c73c
	defw 054c8h,035d8h,01608h,01610h,01630h,05608h,01654h	; c74c

; ======================================================================
; CODIGO 0xc75a..0xc91f  (453 bytes)
; ======================================================================


L_C75A:
	inc hl			;c75a
	ld a,(hl)			;c75b
	dec hl			;c75c
	cp 0eeh		;c75d
	jr z,L_C766		;c75f
L_C761:
	call 046fch		;c761
	jr L_C76E		;c764
L_C766:
	ld a,(hl)			;c766
	cp 0ffh		;c767
	jr z,L_C761		;c769
	call 04706h		;c76b
L_C76E:
	jp L_C983		;c76e
L_C771:
	ld a,(0dbb2h)		;c771
	or a			;c774
	jr nz,L_C77D		;c775
L_C777:
	ld a,(0b514h)		;c777
	cp 001h		;c77a
	ret z			;c77c
L_C77D:
	call 04725h		;c77d
	ret c			;c780
	call 0532dh		;c781
	call 05348h		;c784
	call L_C78C		;c787
	scf			;c78a
	ret			;c78b
L_C78C:
	push hl			;c78c
	ld hl,0a8fch		;c78d
	or a			;c790
	sbc hl,de		;c791
	pop hl			;c793
	ld a,021h		;c794
	jp c,error		;c796
	ld (0b702h),de		;c799
	ret			;c79d
L_C79E:
	call L_C777		;c79e
	jp c,05301h		;c7a1
L_C7A4:
	call musica_fuera		;c7a4
	di			;c7a7
	ld a,0c9h		;c7a8
	ld (0fd9ah),a		;c7aa
	ld a,(0b701h)		;c7ad
	call bancos_67		;c7b0
	ld a,001h		;c7b3
	ld (0a000h),a		;c7b5
	call 08000h		;c7b8
	dec hl			;c7bb
	dec hl			;c7bc
	call bancos_normal		;c7bd
	di			;c7c0
	ld a,0c3h		;c7c1
	ld (0fd9ah),a		;c7c3
	ei			;c7c6
	jp L_C851		;c7c7
L_C7CA:
	ld a,019h		;c7ca
	ld (0dbc0h),a		;c7cc
	jp L_C8B6		;c7cf
L_C7D2:
	push ix		;c7d2
	call sonido		;c7d4
	pop ix		;c7d7
	ret			;c7d9
L_C7DA:
	ld de,0bc00h		;c7da
	jr L_C7E7		;c7dd
L_C7DF:
	ld hl,0b790h		;c7df
	jr L_C7A4		;c7e2
L_C7E4:
	ld de,0b790h		;c7e4
L_C7E7:
	call bancos_67		;c7e7
	ld hl,0a040h		;c7ea
	ld b,010h		;c7ed
L_C7EF:
	push bc			;c7ef
	push hl			;c7f0
	bit 0,(hl)		;c7f1
	inc hl			;c7f3
	inc hl			;c7f4
	jr z,L_C807		;c7f5
	ld c,(hl)			;c7f7
	inc hl			;c7f8
	ld b,(hl)			;c7f9
	inc hl			;c7fa
	call bancos_normal		;c7fb
	ld a,c			;c7fe
	ld (de),a			;c7ff
	inc de			;c800
	ld a,b			;c801
	ld (de),a			;c802
	inc de			;c803
	call bancos_67		;c804
L_C807:
	pop hl			;c807
	ld bc,0000ah		;c808
	add hl,bc			;c80b
	pop bc			;c80c
	djnz L_C7EF		;c80d
	call bancos_normal		;c80f
	jp 05340h		;c812
musica_hl:		; HL = datos de una musica: bancos 6-7 y call 0x8315 del controlador (f0A la usa con 0x4200)
	call bancos_67		;c815
	call 08315h		;c818
	jp bancos_normal		;c81b

; ----------------------------------------------------------------------
; ===== SONIDO: PETICIONES AL CONTROLADOR DE LOS BANCOS 6-7 =====
; ----------------------------------------------------------------------
musica_fuera:		; apaga la musica: 0xEF0C, espera 0x40 cuadros y 0xEF0A
	ei			;c81e
	call L_C842		;c81f
	push hl			;c822
	ld hl,0ef0ch		;c823
	call sonido_sin_timi		;c826
	ei			;c829
	xor a			;c82a
	ld (0dba7h),a		;c82b
L_C82E:
	ld a,(0dba7h)		;c82e
	cp 040h		;c831
	jr nz,L_C82E		;c833
	ld hl,0ef0ah		;c835
	call sonido_sin_timi		;c838
	ld hl,0dbb2h		;c83b
	ld (hl),001h		;c83e
	pop hl			;c840
	ret			;c841
L_C842:
	push af			;c842
L_C843:
	ld a,(0dbc0h)		;c843
	or a			;c846
	jr nz,L_C843		;c847
	pop af			;c849
	ret			;c84a
L_C84B:
	ld a,080h		;c84b
	ld (0dbb2h),a		;c84d
	ret			;c850
L_C851:
	ld a,(hl)			;c851
	cp 025h		;c852
	jr z,L_C85A		;c854
	cp 026h		;c856
	jr nz,L_C85C		;c858
L_C85A:
	inc hl			;c85a
	inc hl			;c85b
L_C85C:
	ld a,(hl)			;c85c
L_C85D:
	cp 023h		;c85d
	ret z			;c85f
	cp 082h		;c860
	ret z			;c862
	cp 07fh		;c863
	ret z			;c865
	cp 065h		;c866
	ret z			;c868
	cp 088h		;c869
	jr z,L_C84B		;c86b
musica_0xEF0B:		; pide 0xEF0B al controlador
	push hl			;c86d
	ld hl,0ef0bh		;c86e
	call sonido_sin_timi		;c871
	ei			;c874
	ld hl,0dbb2h		;c875
	ld (hl),000h		;c878
	pop hl			;c87a
	ret			;c87b
sonido_sin_timi:		; 0xC88C con H.TIMI apagado
	di			;c87c
	ld a,0c9h		;c87d
	ld (0fd9ah),a		;c87f
	call sonido		;c882
	di			;c885
	ld a,0c3h		;c886
	ld (0fd9ah),a		;c888
	ret			;c88b
sonido:		; HL = peticion; bancos 6-7 y call 0x8252 del controlador
	di			;c88c
	ld bc,(0db07h)		;c88d
	push bc			;c891
	call bancos_67		;c892
	call 08252h		;c895
	jr L_C8C5		;c898
L_C89A:
	push hl			;c89a
	call L_CA01		;c89b
	call bancos_67		;c89e
	di			;c8a1
	ld a,0c9h		;c8a2
	ld (0fd9ah),a		;c8a4
	call 0844eh		;c8a7
	di			;c8aa
	ld a,0c3h		;c8ab
	ld (0fd9ah),a		;c8ad
	ei			;c8b0
	call bancos_normal		;c8b1
	pop hl			;c8b4
	ret			;c8b5
L_C8B6:
	ld hl,0a120h		;c8b6
sonido_826F:		; bancos 6-7 y call 0x826F del controlador
	di			;c8b9
	ld bc,(0db07h)		;c8ba
	push bc			;c8be
	call bancos_67		;c8bf
	call 0826fh		;c8c2
L_C8C5:
	di			;c8c5
	pop bc			;c8c6
	ld (0db07h),bc		;c8c7
	call registros_banco		;c8cb
	ld a,c			;c8ce
	ld (09000h),a		;c8cf
	ld a,b			;c8d2
	ld (0b000h),a		;c8d3
	call ram_escribible		;c8d6
	ei			;c8d9
	ret			;c8da
L_C8DB:
	push hl			;c8db
	ld hl,(0dba1h)		;c8dc
	ld a,h			;c8df
	rlca			;c8e0
	adc hl,hl		;c8e1
	ld (0dba1h),hl		;c8e3
	pop hl			;c8e6
	ret nc			;c8e7
	inc l			;c8e8
	ret			;c8e9
L_C8EA:
	ld hl,0000ch		;c8ea
	jr L_C914		;c8ed
L_C8EF:
	ld a,(0db80h)		;c8ef
	and a			;c8f2
	ret nz			;c8f3
	ld a,(0b880h)		;c8f4
	bit 1,a		;c8f7
	ret nz			;c8f9
	bit 0,a		;c8fa
	jr nz,L_C8EA		;c8fc
	ld e,(ix+019h)		;c8fe
	ld d,000h		;c901
	ld hl,0c94ch		;c903
	add hl,de			;c906
	ld a,(hl)			;c907
	cp 008h		;c908
	ld e,a			;c90a
	ret nc			;c90b
	call L_C93F		;c90c
	ex de,hl			;c90f
	add hl,hl			;c910
	call L_C8DB		;c911
L_C914:
	add hl,hl			;c914
	ld de,0c91fh		;c915
	add hl,de			;c918
	ld e,(hl)			;c919
	inc hl			;c91a
	ld d,(hl)			;c91b
	ex de,hl			;c91c
	jr sonido_826F		;c91d

; ----------------------------------------------------------------------
; DATOS leido_C91F: lo nombran f04@C915 (2 bytes)
;   0xc91f..0xc921  (2 bytes)
DATA_leido_C91F:
	defb 0b4h,0a3h	; c91f

; ----------------------------------------------------------------------
; DATOS leido_C921: lo nombran f05@68F8 (21 bytes)
;   0xc921..0xc936  (21 bytes)
DATA_leido_C921:
	defb 008h,0a4h,0b4h,0a3h,008h,0a4h,012h,0a2h,066h,0a2h,012h,0a2h,066h,0a2h,06ah,0a1h	; c921  ........f...f.j.
	defb 0beh,0a1h,0bah,0a2h,037h	; c931

; ----------------------------------------------------------------------
; DATOS leido_C936: lo nombran f44@626D (1 bytes)
;   0xc936..0xc937  (1 bytes)
DATA_leido_C936:
	defb 0a3h	; c936

; ----------------------------------------------------------------------
; DATOS leido_C937: lo nombran f05@52FE, f05@6A62, f0C@9613, f0D@821E (8
;   bytes)
;   0xc937..0xc93f  (8 bytes)
DATA_leido_C937:
	defb 05ch,0a4h,05ch,0a4h,0ebh,0a2h,068h,0a3h	; c937  \.\...h.

; ======================================================================
; CODIGO 0xc93f..0xc94c  (13 bytes)
; ======================================================================


L_C93F:
	ld a,(0b880h)		;c93f
	bit 7,a		;c942
	ret z			;c944
	ld a,e			;c945
	cp 005h		;c946
	ret nz			;c948
	ld e,007h		;c949
	ret			;c94b

; ----------------------------------------------------------------------
; DATOS leido_C94C: lo nombran f04@C903 (11 bytes)
;   0xc94c..0xc957  (11 bytes)
DATA_leido_C94C:
	defb 004h,004h,005h,005h,008h,008h,005h,000h,000h,003h,003h	; c94c  ...........

; ----------------------------------------------------------------------
; DATOS leido_C957: lo nombran f05@5729, f0C@948F (32 bytes)
;   0xc957..0xc977  (32 bytes)
DATA_leido_C957:
	defb 003h,004h,008h,000h,002h,001h,003h,000h,003h,001h,002h,000h,003h,002h,003h,003h	; c957  ................
	defb 003h,002h,002h,003h,003h,003h,002h,008h,008h,003h,008h,001h,003h,001h,002h,000h	; c967  ................

; ----------------------------------------------------------------------
; DATOS leido_C977: lo nombran f05@47F9 (12 bytes)
;   0xc977..0xc983  (12 bytes)
DATA_leido_C977:
	defb 002h,002h,008h,001h,008h,003h,002h,001h,000h,004h,005h,006h	; c977  ............

; ======================================================================
; CODIGO 0xc983..0xca74  (241 bytes)
; ======================================================================


L_C983:
	call 041e3h		;c983
	ld c,0ffh		;c986
	ld a,0eeh		;c988
	cp d			;c98a
	jr nz,L_C999		;c98b
	ld a,0ffh		;c98d
	cp e			;c98f
	jp z,L_CA0B		;c990
	ld c,e			;c993
	call 041e3h		;c994
	jr L_C99F		;c997
L_C999:
	ld a,d			;c999
	cp 0efh		;c99a
	jp z,L_CA1F		;c99c
L_C99F:
	ld a,c			;c99f
	inc a			;c9a0
	jr nz,L_C9A9		;c9a1
	inc c			;c9a3
	call L_CA16		;c9a4
	jr c,L_C9BD		;c9a7
L_C9A9:
	ld a,c			;c9a9
	res 7,a		;c9aa
	push hl			;c9ac
	ld hl,0b518h		;c9ad
	cp (hl)			;c9b0
	pop hl			;c9b1
	ret c			;c9b2
	bit 7,c		;c9b3
	jr nz,L_C9BD		;c9b5
	push hl			;c9b7
	ld hl,0b518h		;c9b8
	ld (hl),a			;c9bb
	pop hl			;c9bc
L_C9BD:
	ld a,d			;c9bd
	cp 0efh		;c9be
	jp z,L_CA1F		;c9c0
	ld a,d			;c9c3
	or e			;c9c4
	jp z,L_C89A		;c9c5
L_C9C8:
	call L_CA10		;c9c8
	jr c,L_C9E2		;c9cb
	call L_CA16		;c9cd
	jr c,L_C9F5		;c9d0
	ld bc,(0b550h)		;c9d2
	call 0417dh		;c9d6
	ret z			;c9d9
	ld (0b550h),de		;c9da
L_C9DE:
	ld (0b55eh),bc		;c9de
L_C9E2:
	push hl			;c9e2
	ex de,hl			;c9e3
	ld a,h			;c9e4
	or l			;c9e5
	call L_C9EC		;c9e6
	pop hl			;c9e9
	ei			;c9ea
	ret			;c9eb
L_C9EC:
	ld a,h			;c9ec
	cp 0a0h		;c9ed
	jp c,L_C9FE		;c9ef
	jp sonido_826F		;c9f2
L_C9F5:
	ld bc,(0b550h)		;c9f5
	call L_CA01		;c9f9
	jr L_C9DE		;c9fc
L_C9FE:
	jp sonido		;c9fe
L_CA01:
	push bc			;ca01
	ld bc,00000h		;ca02
	ld (0b550h),bc		;ca05
	pop bc			;ca09
	ret			;ca0a
L_CA0B:
	xor a			;ca0b
	ld (0b518h),a		;ca0c
	ret			;ca0f
L_CA10:
	push hl			;ca10
	ld hl,08080h		;ca11
	jr L_CA1A		;ca14
L_CA16:
	push hl			;ca16
	ld hl,05780h		;ca17
L_CA1A:
	or a			;ca1a
	sbc hl,de		;ca1b
	pop hl			;ca1d
	ret			;ca1e
L_CA1F:
	push hl			;ca1f
	call L_CA25		;ca20
	pop hl			;ca23
	ret			;ca24
L_CA25:
	ld a,e			;ca25
	cp 005h		;ca26
	jr c,L_CA60		;ca28
	sub 005h		;ca2a
	or a			;ca2c
	jr z,L_CA41		;ca2d
	dec a			;ca2f
	jr z,L_CA4A		;ca30
	dec a			;ca32
	jr z,L_CA50		;ca33
	dec a			;ca35
	jr z,L_CA57		;ca36
	dec a			;ca38
	ret nz			;ca39
	ld de,(0b564h)		;ca3a
	jp L_C9C8		;ca3e
L_CA41:
	call L_CA01		;ca41
	ld hl,09d3eh		;ca44
	jp sonido_826F		;ca47
L_CA4A:
	ld hl,09d4ch		;ca4a
	jp sonido_826F		;ca4d
L_CA50:
	ld de,(0b55eh)		;ca50
	jp L_C9C8		;ca54
L_CA57:
	ld de,(0b550h)		;ca57
	ld (0b564h),de		;ca5b
	ret			;ca5f
L_CA60:
	push de			;ca60
	ld hl,0ca74h		;ca61
	add a,l			;ca64
	ld l,a			;ca65
	jr nc,L_CA69		;ca66
	inc h			;ca68
L_CA69:
	ld a,(hl)			;ca69
	ld (0dbc0h),a		;ca6a
	call L_CA01		;ca6d
	pop hl			;ca70
	jp sonido		;ca71

; ----------------------------------------------------------------------
; DATOS leido_CA74: lo nombran f04@CA61 (4 bytes)
;   0xca74..0xca78  (4 bytes)
DATA_leido_CA74:
	defb 038h,038h,070h,0a0h	; ca74

; ----------------------------------------------------------------------
; DATOS leido_CA78: lo nombran f0D@9209 (1 bytes)
;   0xca78..0xca79  (1 bytes)
DATA_leido_CA78:
	defb 0d0h	; ca78

; ======================================================================
; CODIGO 0xca79..0xcade  (101 bytes)
; ======================================================================


L_CA79:
	call L_C777		;ca79
	jp c,05301h		;ca7c
L_CA7F:
	call 0551ch		;ca7f
	call musica_fuera		;ca82
	call bancos_45		;ca85
	push hl			;ca88
	ld hl,08000h		;ca89
	ld bc,000f7h		;ca8c
	call 040e4h		;ca8f
	ld hl,08200h		;ca92
	ld (081f1h),hl		;ca95
	pop hl			;ca98
	call L_CAAB		;ca99
	dec hl			;ca9c
	dec hl			;ca9d
	call bancos_normal		;ca9e
	push hl			;caa1
	ld hl,0dbc4h		;caa2
	res 0,(hl)		;caa5
	pop hl			;caa7
	jp L_C851		;caa8
L_CAAB:
	call banco3_a000		;caab
	call 041e3h		;caae
	call bancos_45		;cab1
	ld a,d			;cab4
	inc a			;cab5
	ret z			;cab6
	inc a			;cab7
	jr z,L_CAC9		;cab8
	push hl			;caba
	push de			;cabb
	call L_CBD5		;cabc
	pop de			;cabf
	jr nc,L_CACF		;cac0
	ex de,hl			;cac2
	call L_CAD6		;cac3
	pop hl			;cac6
	jr L_CAAB		;cac7
L_CAC9:
	ld a,e			;cac9
	ld (081f0h),a		;caca
	jr L_CAAB		;cacd
L_CACF:
	ld a,005h		;cacf
	ld (0db7ch),a		;cad1
	pop hl			;cad4
	ret			;cad5
L_CAD6:
	push hl			;cad6
	pop bc			;cad7
	ld a,(081f0h)		;cad8
	call 04158h		;cadb

; ----------------------------------------------------------------------
; DATOS saltos_CADE: tabla de saltos detras de la llamada de 0xCADB (4
;   palabras)
;   0xcade..0xcae6  (8 bytes)
DATA_saltos_CADE:
	defb 0e6h,0cah,015h,0cbh,043h,0cbh,071h,0cbh	; cade  ....C.q.

; ======================================================================
; CODIGO 0xcae6..0xcd60  (634 bytes)
; ======================================================================


L_CAE6:
	push bc			;cae6
	pop hl			;cae7
	ld (ix+000h),001h		;cae8
	ld (ix+002h),l		;caec
	ld (ix+003h),h		;caef
	call banco3_a000		;caf2
	ld a,017h		;caf5
	call 044f8h		;caf7
	call bancos_45		;cafa
	ld (ix+001h),a		;cafd
	ld de,(081f1h)		;cb00
	ld (ix+004h),e		;cb04
	ld (ix+005h),d		;cb07
	ld bc,00204h		;cb0a
	push de			;cb0d
	call lee_fichero_sin_timi		;cb0e
	pop hl			;cb11
	jp L_CBA8		;cb12
L_CB15:
	push bc			;cb15
	pop hl			;cb16
	ld (ix+000h),001h		;cb17
	ld (ix+002h),l		;cb1b
	ld (ix+003h),h		;cb1e
	call banco3_a000		;cb21
	ld a,01ah		;cb24
	call 044f8h		;cb26
	call bancos_45		;cb29
	ld (ix+001h),a		;cb2c
	ld de,(081f1h)		;cb2f
	ld (ix+004h),e		;cb33
	ld (ix+005h),d		;cb36
	ld bc,00504h		;cb39
	push de			;cb3c
	call lee_fichero_sin_timi		;cb3d
	pop hl			;cb40
	jr L_CBA8		;cb41
L_CB43:
	push bc			;cb43
	pop hl			;cb44
	ld (ix+000h),001h		;cb45
	ld (ix+002h),l		;cb49
	ld (ix+003h),h		;cb4c
	call banco3_a000		;cb4f
	ld a,01dh		;cb52
	call 044f8h		;cb54
	call bancos_45		;cb57
	ld (ix+001h),a		;cb5a
	ld de,(081f1h)		;cb5d
	ld (ix+004h),e		;cb61
	ld (ix+005h),d		;cb64
	ld bc,00a04h		;cb67
	push de			;cb6a
	call lee_fichero_sin_timi		;cb6b
	pop hl			;cb6e
	jr L_CBA8		;cb6f
L_CB71:
	push bc			;cb71
	pop hl			;cb72
	ld (ix+000h),001h		;cb73
	ld (ix+002h),l		;cb77
	ld (ix+003h),h		;cb7a
	call banco3_a000		;cb7d
	ld a,00eh		;cb80
	call 044eah		;cb82
	call bancos_45		;cb85
	ld (ix+001h),a		;cb88
	ld de,(081f1h)		;cb8b
	ld (ix+004h),e		;cb8f
	ld (ix+005h),d		;cb92
	ld hl,0be00h		;cb95
	and a			;cb98
	sbc hl,de		;cb99
	ld c,l			;cb9b
	ld b,h			;cb9c
	ld l,(ix+002h)		;cb9d
	ld h,(ix+003h)		;cba0
	push de			;cba3
	call lee_fichero_sin_timi		;cba4
	pop hl			;cba7
L_CBA8:
	ld bc,00000h		;cba8
L_CBAB:
	inc bc			;cbab
	inc bc			;cbac
	ld a,(hl)			;cbad
	inc hl			;cbae
	and (hl)			;cbaf
	inc hl			;cbb0
	inc a			;cbb1
	jr nz,L_CBAB		;cbb2
	ld (ix+006h),c		;cbb4
	ld (ix+007h),b		;cbb7
	ld hl,(081f1h)		;cbba
	add hl,bc			;cbbd
	ld (081f1h),hl		;cbbe
	ld bc,0be00h		;cbc1
	and a			;cbc4
	sbc hl,bc		;cbc5
	ret c			;cbc7
	ld (ix+000h),000h		;cbc8
	ld (ix+001h),000h		;cbcc
	ld a,005h		;cbd0
	jp error		;cbd2
L_CBD5:
	ld hl,08000h		;cbd5
	ld de,00008h		;cbd8
	ld b,01fh		;cbdb
L_CBDD:
	ld a,(hl)			;cbdd
	and a			;cbde
	jr z,L_CBE6		;cbdf
	add hl,de			;cbe1
	djnz L_CBDD		;cbe2
	and a			;cbe4
	ret			;cbe5
L_CBE6:
	push hl			;cbe6
	pop ix		;cbe7
	scf			;cbe9
	ret			;cbea
L_CBEB:
	call bancos_45		;cbeb
	ld b,01fh		;cbee
	ld ix,08000h		;cbf0
L_CBF4:
	push bc			;cbf4
	ld a,(ix+000h)		;cbf5
	and a			;cbf8
	jr z,L_CC13		;cbf9
	ld a,(ix+001h)		;cbfb
	ld l,(ix+002h)		;cbfe
	ld h,(ix+003h)		;cc01
	ld e,(ix+004h)		;cc04
	ld d,(ix+005h)		;cc07
	ld c,(ix+006h)		;cc0a
	ld b,(ix+007h)		;cc0d
	call lee_fichero_sin_timi		;cc10
L_CC13:
	ld de,00008h		;cc13
	add ix,de		;cc16
	pop bc			;cc18
	djnz L_CBF4		;cc19
	jp bancos_normal		;cc1b

; ----------------------------------------------------------------------
; ===== VDP =====
; ----------------------------------------------------------------------
vram_a_ram:		; HL = VRAM / 2, DE = RAM, BC = bytes
	call vdp_espera		;cc1e
	call L_CC95		;cc21
	call L_CC34		;cc24
L_CC27:
	ex af,af'			;cc27
	ld a,(00006h)		;cc28
	ld c,a			;cc2b
	ex af,af'			;cc2c
L_CC2D:
	inir		;cc2d
	dec a			;cc2f
	jr nz,L_CC2D		;cc30
	ex de,hl			;cc32
	ret			;cc33
L_CC34:
	ex de,hl			;cc34
	ld a,c			;cc35
	or a			;cc36
	ld a,b			;cc37
	ld b,c			;cc38
	ret z			;cc39
	inc a			;cc3a
	ret			;cc3b
ram_a_vram:		; HL = RAM, DE = VRAM / 2, BC = bytes (0xCC6E: la direccion se dobla)
	call vdp_espera		;cc3c
	ex de,hl			;cc3f
	call vram_escritura		;cc40
	call L_CC34		;cc43
	ex af,af'			;cc46
	ld a,(00007h)		;cc47
	ld c,a			;cc4a
	ex af,af'			;cc4b
L_CC4C:
	otir		;cc4c
	dec a			;cc4e
	jr nz,L_CC4C		;cc4f
	ret			;cc51
rellena_vram:		; A = byte, HL = VRAM / 2, BC = bytes
	push de			;cc52
	push af			;cc53
	call vdp_espera		;cc54
	call vram_escritura		;cc57
	ld d,c			;cc5a
	ld a,c			;cc5b
	or a			;cc5c
	jr z,L_CC60		;cc5d
	inc b			;cc5f
L_CC60:
	ld a,(00007h)		;cc60
	ld c,a			;cc63
	pop af			;cc64
L_CC65:
	out (c),a		;cc65
	dec d			;cc67
	jr nz,L_CC65		;cc68
	djnz L_CC65		;cc6a
	pop de			;cc6c
	ret			;cc6d
vram_escritura:		; direccion de escritura del VDP desde HL * 2
	call vdp_espera		;cc6e
	push bc			;cc71
	ld a,(00007h)		;cc72
	inc a			;cc75
	ld c,a			;cc76
	ld a,h			;cc77
	rlca			;cc78
	rlca			;cc79
	rlca			;cc7a
	and 007h		;cc7b
	di			;cc7d
	out (c),a		;cc7e
	ld a,08eh		;cc80
	out (c),a		;cc82
	ld a,l			;cc84
	sla a		;cc85
	out (c),a		;cc87
	ld a,h			;cc89
	rl a		;cc8a
	and 03fh		;cc8c
	or 040h		;cc8e
	out (c),a		;cc90
	pop bc			;cc92
	ei			;cc93
	ret			;cc94
L_CC95:
	call vdp_espera		;cc95
	push bc			;cc98
	ld a,(00007h)		;cc99
	inc a			;cc9c
	ld c,a			;cc9d
	ld a,h			;cc9e
	rlca			;cc9f
	rlca			;cca0
	rlca			;cca1
	and 007h		;cca2
	di			;cca4
	out (c),a		;cca5
	ld a,08eh		;cca7
	out (c),a		;cca9
	ld a,l			;ccab
	sla a		;ccac
	out (c),a		;ccae
	ld a,h			;ccb0
	rl a		;ccb1
	and 03fh		;ccb3
	out (c),a		;ccb5
	pop bc			;ccb7
	ei			;ccb8
	ret			;ccb9
L_CCBA:
	ld e,(ix+002h)		;ccba
	ld a,e			;ccbd
	add a,00ah		;ccbe
	ld l,a			;ccc0
	ld h,(ix+003h)		;ccc1
	ld d,h			;ccc4
	ld b,(ix+005h)		;ccc5
	ld c,(ix+004h)		;ccc8
	xor a			;cccb
	jp vdp_copia		;cccc
L_CCCF:
	call pantalla_no		;cccf
	ld a,088h		;ccd2
	ld hl,00000h		;ccd4
	ld bc,000ech		;ccd7
	ld d,000h		;ccda
	call vdp_rellena		;ccdc
	call vdp_espera		;ccdf
	ld b,000h		;cce2
	ld c,017h		;cce4
	call 00047h		;cce6   ; BIOS WRTVDP - Writes data in the VDP-register
pantalla_si:		; R1 bit 6 a 1 y sprites encendidos (R8)
	ld a,(0f3e0h)		;cce9
	or 040h		;ccec
	ld b,a			;ccee
	ld c,001h		;ccef
	call 00047h		;ccf1   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0ffe7h)		;ccf4
	and 0fdh		;ccf7
	ld b,a			;ccf9
	ld c,008h		;ccfa
	jp 00047h		;ccfc   ; BIOS WRTVDP - Writes data in the VDP-register
pantalla_no:		; R1 bit 6 a 0 y sprites apagados
	ld a,(0f3e0h)		;ccff
	and 0bfh		;cd02
	ld b,a			;cd04
	ld c,001h		;cd05
	call 00047h		;cd07   ; BIOS WRTVDP - Writes data in the VDP-register
L_CD0A:
	ld a,(0ffe7h)		;cd0a
	or 002h		;cd0d
	ld b,a			;cd0f
	ld c,008h		;cd10
	jp 00047h		;cd12   ; BIOS WRTVDP - Writes data in the VDP-register
L_CD15:
	push bc			;cd15
	push hl			;cd16
	call L_CD37		;cd17
	dec c			;cd1a
	ld hl,07b80h		;cd1b
	ld a,b			;cd1e
	add a,l			;cd1f
	ld l,a			;cd20
	call vram_escritura		;cd21
	dec c			;cd24
	out (c),d		;cd25
	nop			;cd27
	out (c),e		;cd28
	pop hl			;cd2a
	pop bc			;cd2b
	ei			;cd2c
	ret			;cd2d
L_CD2E:
	push bc			;cd2e
	push hl			;cd2f
	call L_CD37		;cd30
	pop hl			;cd33
	pop bc			;cd34
	ei			;cd35
	ret			;cd36
L_CD37:
	ld b,a			;cd37
	ld a,(00007h)		;cd38
	inc a			;cd3b
	ld c,a			;cd3c
	di			;cd3d
	out (c),b		;cd3e
	ld a,090h		;cd40
	out (c),a		;cd42
	inc c			;cd44
	out (c),d		;cd45
	push af			;cd47
	pop af			;cd48
	out (c),e		;cd49
	ret			;cd4b
paleta:		; los 16 colores de 0xCD60 (0xCD15 escribe cada uno)
	ld hl,0cd60h		;cd4c
	ld b,010h		;cd4f
	ld a,000h		;cd51
L_CD53:
	ld d,(hl)			;cd53
	inc hl			;cd54
	ld e,(hl)			;cd55
	inc hl			;cd56
	push af			;cd57
	call L_CD15		;cd58
	pop af			;cd5b
	inc a			;cd5c
	djnz L_CD53		;cd5d
	ret			;cd5f

; ----------------------------------------------------------------------
; DATOS colores: la paleta: 16 parejas de bytes (ld hl,0xCD60 en 0xCD4C) (32
;   bytes)
;   0xcd60..0xcd80  (32 bytes)
DATA_colores:
	defb 000h,000h	; cd60
	defb 007h,000h	; cd62
	defb 072h,002h	; cd64
	defb 077h,002h	; cd66
	defb 011h,007h	; cd68
	defb 027h,007h	; cd6a
	defb 072h,007h	; cd6c
	defb 077h,007h	; cd6e
	defb 000h,000h	; cd70
	defb 005h,000h	; cd72
	defb 060h,000h	; cd74
	defb 055h,000h	; cd76
	defb 000h,006h	; cd78
	defb 006h,006h	; cd7a
	defb 060h,006h	; cd7c
	defb 066h,006h	; cd7e

; ======================================================================
; CODIGO 0xcd80..0xd0b4  (820 bytes)
; ======================================================================


L_CD80:
	ld a,(hl)			;cd80
	inc hl			;cd81
	inc a			;cd82
	ret z			;cd83
	dec a			;cd84
	ld d,(hl)			;cd85
	inc hl			;cd86
	ld e,(hl)			;cd87
	inc hl			;cd88
	call L_CD15		;cd89
	jr L_CD80		;cd8c
vdp_espera:		; espera a que acabe la orden del VDP (registro de estado 2, bit 0)
	ld a,002h		;cd8e
	call vdp_estado		;cd90
	rra			;cd93
	jr c,vdp_espera		;cd94
	ret			;cd96
vdp_estado:		; lee el registro de estado A del VDP
	push bc			;cd97
	push hl			;cd98
	ld hl,(00006h)		;cd99
	inc h			;cd9c
	inc l			;cd9d
	ld c,h			;cd9e
	di			;cd9f
	out (c),a		;cda0
	ld a,08fh		;cda2
	out (c),a		;cda4
	ld c,l			;cda6
	in a,(c)		;cda7
	push af			;cda9
	xor a			;cdaa
	ld c,h			;cdab
	out (c),a		;cdac
	ld a,08fh		;cdae
	out (c),a		;cdb0
	pop af			;cdb2
	pop hl			;cdb3
	pop bc			;cdb4
	ei			;cdb5
	ret			;cdb6
vdp_rellena:		; orden del VDP desde R36 (rectangulo de un color)
	ex af,af'			;cdb7
	call vdp_espera		;cdb8
	push bc			;cdbb
	ld a,(00007h)		;cdbc
	inc a			;cdbf
L_CDC0:
	ld c,a			;cdc0
	ld a,024h		;cdc1
	di			;cdc3
	out (c),a		;cdc4
	ld a,091h		;cdc6
	out (c),a		;cdc8
	inc c			;cdca
	inc c			;cdcb
	xor a			;cdcc
	sla h		;cdcd
	rla			;cdcf
	out (c),h		;cdd0
	out (c),a		;cdd2
	out (c),l		;cdd4
	out (c),d		;cdd6
	pop hl			;cdd8
	xor a			;cdd9
	sla h		;cdda
	rla			;cddc
	out (c),h		;cddd
	out (c),a		;cddf
	xor a			;cde1
	out (c),l		;cde2
	cp l			;cde4
	jr nz,L_CDE8		;cde5
	inc a			;cde7
L_CDE8:
	out (c),a		;cde8
	ex af,af'			;cdea
	out (c),a		;cdeb
	xor a			;cded
	out (c),a		;cdee
	ld a,0c0h		;cdf0
	out (c),a		;cdf2
	ei			;cdf4
	ret			;cdf5
vdp_copia:		; orden del VDP desde R32 (copia de un rectangulo)
	ex af,af'			;cdf6
	call vdp_espera		;cdf7
	push bc			;cdfa
	ld a,(00007h)		;cdfb
	inc a			;cdfe
L_CDFF:
	ld c,a			;cdff
	ld a,020h		;ce00
	di			;ce02
	out (c),a		;ce03
	ld a,091h		;ce05
	out (c),a		;ce07
	inc c			;ce09
	inc c			;ce0a
	xor a			;ce0b
	sla h		;ce0c
	rla			;ce0e
	out (c),h		;ce0f
	out (c),a		;ce11
	out (c),l		;ce13
	ex af,af'			;ce15
	ld b,a			;ce16
	and 001h		;ce17
	out (c),a		;ce19
	xor a			;ce1b
	sla d		;ce1c
	rla			;ce1e
	out (c),d		;ce1f
	out (c),a		;ce21
	out (c),e		;ce23
	ld a,b			;ce25
	rra			;ce26
	and 001h		;ce27
	out (c),a		;ce29
	pop hl			;ce2b
	xor a			;ce2c
	sla h		;ce2d
	rla			;ce2f
	out (c),h		;ce30
	out (c),a		;ce32
	out (c),l		;ce34
	xor a			;ce36
	out (c),a		;ce37
	out (c),a		;ce39
	ld a,b			;ce3b
	and 03ch		;ce3c
	out (c),a		;ce3e
	ld a,0d0h		;ce40
	out (c),a		;ce42
	ei			;ce44
	ret			;ce45
vdp_cpu:		; orden del VDP desde R36 con los bytes de (HL) (de la CPU a la VRAM)
	ex af,af'			;ce46
	call vdp_espera		;ce47
	push bc			;ce4a
	ld a,(00007h)		;ce4b
	inc a			;ce4e
	ld c,a			;ce4f
	ld a,024h		;ce50
	di			;ce52
	out (c),a		;ce53
	ld a,091h		;ce55
	out (c),a		;ce57
	inc c			;ce59
	inc c			;ce5a
	xor a			;ce5b
	sla d		;ce5c
	rla			;ce5e
	out (c),d		;ce5f
	out (c),a		;ce61
	out (c),e		;ce63
	ex af,af'			;ce65
	out (c),a		;ce66
	pop de			;ce68
	xor a			;ce69
	sla d		;ce6a
	rla			;ce6c
	out (c),d		;ce6d
	out (c),a		;ce6f
	out (c),e		;ce71
	out (c),a		;ce73
	ld a,(hl)			;ce75
	inc hl			;ce76
	out (c),a		;ce77
	xor a			;ce79
	out (c),a		;ce7a
	ld a,0f0h		;ce7c
	out (c),a		;ce7e
	dec c			;ce80
	dec c			;ce81
	ld a,0ach		;ce82
	out (c),a		;ce84
	ld a,091h		;ce86
	out (c),a		;ce88
	inc c			;ce8a
	inc c			;ce8b
L_CE8C:
	ld a,002h		;ce8c
	call vdp_estado		;ce8e
	rra			;ce91
	jr nc,L_CE9E		;ce92
	add a,a			;ce94
	add a,a			;ce95
	jr nc,L_CE8C		;ce96
	ld a,(hl)			;ce98
	inc hl			;ce99
	out (c),a		;ce9a
	jr L_CE8C		;ce9c
L_CE9E:
	ei			;ce9e
	ret			;ce9f
vdp_copia2:		; orden del VDP desde R32 (otra variante)
	ex af,af'			;cea0
	call vdp_espera		;cea1
	push bc			;cea4
	ld a,(00007h)		;cea5
	inc a			;cea8
	ld c,a			;cea9
	ld a,020h		;ceaa
	di			;ceac
	out (c),a		;cead
	ld a,091h		;ceaf
	out (c),a		;ceb1
	inc c			;ceb3
	inc c			;ceb4
	ex af,af'			;ceb5
	ld b,a			;ceb6
	rla			;ceb7
	rla			;ceb8
	rl h		;ceb9
	ld a,000h		;cebb
	rla			;cebd
	out (c),h		;cebe
	out (c),a		;cec0
	out (c),l		;cec2
	ld a,b			;cec4
	rra			;cec5
	rra			;cec6
	rra			;cec7
	rra			;cec8
	rra			;cec9
	and 001h		;ceca
	out (c),a		;cecc
	ld a,b			;cece
	rla			;cecf
	rla			;ced0
	rl d		;ced1
	ld a,000h		;ced3
	rla			;ced5
	out (c),d		;ced6
	out (c),a		;ced8
	out (c),e		;ceda
	ld a,b			;cedc
	rra			;cedd
	rra			;cede
	rra			;cedf
	rra			;cee0
	and 001h		;cee1
	out (c),a		;cee3
	pop hl			;cee5
	xor a			;cee6
	sla h		;cee7
	rla			;cee9
	out (c),h		;ceea
	out (c),a		;ceec
	xor a			;ceee
	out (c),l		;ceef
	cp l			;cef1
	jr nz,L_CEF5		;cef2
	inc a			;cef4
L_CEF5:
	out (c),a		;cef5
	out (c),a		;cef7
	out (c),a		;cef9
	ld a,b			;cefb
	and 00fh		;cefc
	or 090h		;cefe
	out (c),a		;cf00
	ei			;cf02
	ret			;cf03
L_CF04:
	call L_CF56		;cf04
	call L_D00A		;cf07
	djnz L_CF04		;cf0a
	ret			;cf0c
L_CF0D:
	push bc			;cf0d
	push de			;cf0e
	push hl			;cf0f
	push de			;cf10
	call L_CF2B		;cf11
	pop de			;cf14
	ld hl,0d500h		;cf15
	ld bc,01008h		;cf18
	ld a,001h		;cf1b
	call vdp_cpu		;cf1d
	call vdp_espera		;cf20
	pop hl			;cf23
	ld bc,00010h		;cf24
	add hl,bc			;cf27
	pop de			;cf28
	pop bc			;cf29
	ret			;cf2a
L_CF2B:
	ld b,010h		;cf2b
	ld de,0d500h		;cf2d
L_CF30:
	push bc			;cf30
	push hl			;cf31
	ex de,hl			;cf32
	ld a,(de)			;cf33
	ld d,a			;cf34
	ld b,004h		;cf35
L_CF37:
	ld a,c			;cf37
	rl d		;cf38
	jr c,L_CF3E		;cf3a
	ld a,008h		;cf3c
L_CF3E:
	rld		;cf3e
	ld a,c			;cf40
	rl d		;cf41
	jr c,L_CF47		;cf43
	ld a,008h		;cf45
L_CF47:
	rld		;cf47
	inc hl			;cf49
	djnz L_CF37		;cf4a
	ex de,hl			;cf4c
	pop hl			;cf4d
	inc hl			;cf4e
	pop bc			;cf4f
	djnz L_CF30		;cf50
	ret			;cf52
L_CF53:
	xor a			;cf53
	jr L_CF58		;cf54
L_CF56:
	ld a,001h		;cf56
L_CF58:
	ld (0faf6h),a		;cf58
	push bc			;cf5b
	push de			;cf5c
	push hl			;cf5d
	push de			;cf5e
	call L_CF2B		;cf5f
	pop de			;cf62
	ld b,d			;cf63
	ld d,e			;cf64
	ld e,b			;cf65
	srl d		;cf66
	rr e		;cf68
	ld a,(0faf6h)		;cf6a
	and a			;cf6d
	jr z,L_CF72		;cf6e
	ld a,080h		;cf70
L_CF72:
	add a,d			;cf72
	ld d,a			;cf73
	ld hl,0d500h		;cf74
	ld b,008h		;cf77
L_CF79:
	push bc			;cf79
	ld bc,00008h		;cf7a
	call ram_a_vram		;cf7d
	ex de,hl			;cf80
	ld bc,00080h		;cf81
	add hl,bc			;cf84
	ex de,hl			;cf85
	pop bc			;cf86
	djnz L_CF79		;cf87
	pop hl			;cf89
	ld bc,00010h		;cf8a
	add hl,bc			;cf8d
	pop de			;cf8e
	pop bc			;cf8f
	ret			;cf90
L_CF91:
	push de			;cf91
	call L_D006		;cf92
	ex de,hl			;cf95
	pop hl			;cf96
	ld c,(ix+012h)		;cf97
	jp L_C619		;cf9a
L_CF9D:
	ld (0db7bh),a		;cf9d
	ld c,0ffh		;cfa0
L_CFA2:
	ld d,(hl)			;cfa2
	inc hl			;cfa3
	ld e,(hl)			;cfa4
	inc hl			;cfa5
L_CFA6:
	ld a,(hl)			;cfa6
	inc hl			;cfa7
	ld b,a			;cfa8
	inc b			;cfa9
	jr z,L_CFC7		;cfaa
	inc b			;cfac
	jr z,L_CFCC		;cfad
L_CFAF:
	push hl			;cfaf
	and c			;cfb0
	ld b,a			;cfb1
	ld a,(hl)			;cfb2
	and c			;cfb3
	ld h,a			;cfb4
	ld l,b			;cfb5
	push bc			;cfb6
	ld a,(0db7bh)		;cfb7
	ld c,a			;cfba
	call L_C619		;cfbb
	pop bc			;cfbe
	pop hl			;cfbf
	inc hl			;cfc0
	ld a,d			;cfc1
	add a,008h		;cfc2
	ld d,a			;cfc4
	jr L_CFA6		;cfc5
L_CFC7:
	ld b,(hl)			;cfc7
	inc b			;cfc8
	ret z			;cfc9
	jr L_CFAF		;cfca
L_CFCC:
	ld b,(hl)			;cfcc
	inc hl			;cfcd
	inc b			;cfce
	jr z,L_CFA2		;cfcf
	dec hl			;cfd1
	jr L_CFAF		;cfd2
L_CFD4:
	push bc			;cfd4
	push hl			;cfd5
	push de			;cfd6
	call L_CFF8		;cfd7
	ld bc,00808h		;cfda
	ld a,001h		;cfdd
	call vdp_copia		;cfdf
	pop de			;cfe2
	pop hl			;cfe3
	pop bc			;cfe4
	ret			;cfe5
L_CFE6:
	push bc			;cfe6
	push hl			;cfe7
	push de			;cfe8
	call L_CFF8		;cfe9
	ld bc,00808h		;cfec
	ld a,003h		;cfef
	call vdp_copia		;cff1
	pop de			;cff4
	pop hl			;cff5
	pop bc			;cff6
	ret			;cff7
L_CFF8:
	ld b,a			;cff8
	and 01fh		;cff9
	add a,a			;cffb
	add a,a			;cffc
	add a,a			;cffd
	ld h,a			;cffe
	ld a,b			;cfff
	and 0e0h		;d000
	rrca			;d002
	rrca			;d003
	ld l,a			;d004
	ret			;d005
L_D006:
	ld a,l			;d006
	ld l,h			;d007
	ld h,a			;d008
	ret			;d009
L_D00A:
	ld a,d			;d00a
	add a,008h		;d00b
	ld d,a			;d00d
	ret nz			;d00e
	ld a,e			;d00f
	add a,008h		;d010
	ld e,a			;d012
	ret			;d013
L_D014:
	ld (0d03fh),a		;d014
	ld a,b			;d017
	ld (0d01fh),a		;d018
	call 065c1h		;d01b
	ld a,000h		;d01e
	ld c,a			;d020
	add a,a			;d021
	ld b,a			;d022
	add a,a			;d023
	add a,b			;d024
	add a,c			;d025
	ld hl,0d0b4h		;d026
	call 04173h		;d029
	call 041d6h		;d02c
	ld a,(hl)			;d02f
	inc hl			;d030
	ld (0d04fh),a		;d031
	ld a,(hl)			;d034
	ld (0d063h),a		;d035
	inc hl			;d038
	ld a,(hl)			;d039
	ld (0d095h),a		;d03a
	ex de,hl			;d03d
	ld a,000h		;d03e
	and a			;d040
	jr z,L_D073		;d041
	xor a			;d043
	ld (0d0dah),a		;d044
	dec b			;d047
	dec b			;d048
L_D049:
	push bc			;d049
	push hl			;d04a
	call L_D0A5		;d04b
	and 000h		;d04e
	ld (hl),a			;d050
	ld de,00010h		;d051
	add hl,de			;d054
L_D055:
	call L_D0A5		;d055
	ld (hl),a			;d058
	ld de,00010h		;d059
	add hl,de			;d05c
	djnz L_D055		;d05d
	call L_D0A5		;d05f
	and 000h		;d062
	ld (hl),a			;d064
	pop hl			;d065
	call L_D093		;d066
	pop bc			;d069
	dec c			;d06a
	jr nz,L_D049		;d06b
	call L_D0CA		;d06d
	jp 065a5h		;d070
L_D073:
	xor a			;d073
	ld (0d0cbh),a		;d074
L_D077:
	push bc			;d077
	push hl			;d078
	xor a			;d079
L_D07A:
	ld (hl),a			;d07a
	ld de,00010h		;d07b
	add hl,de			;d07e
	djnz L_D07A		;d07f
	pop hl			;d081
	call L_D093		;d082
	pop bc			;d085
	dec c			;d086
	jr nz,L_D077		;d087
	call L_D0D9		;d089
	ld (ix+000h),030h		;d08c
	jp 065a5h		;d090
L_D093:
	inc hl			;d093
	ld a,000h		;d094
	dec a			;d096
	ld (0d095h),a		;d097
	ret nz			;d09a
	ld de,000f0h		;d09b
	add hl,de			;d09e
	ld a,010h		;d09f
	ld (0d095h),a		;d0a1
	ret			;d0a4
L_D0A5:
	push hl			;d0a5
	call 04110h		;d0a6
	and 007h		;d0a9
	ld hl,0d0c2h		;d0ab
	call 04173h		;d0ae
	ld a,(hl)			;d0b1
	pop hl			;d0b2
	ret			;d0b3

; ----------------------------------------------------------------------
; DATOS leido_D0B4: lo nombran f04@D026 (14 bytes)
;   0xd0b4..0xd0c2  (14 bytes)
DATA_leido_D0B4:
	defb 028h,0d2h,028h,007h,0ffh,0ffh,008h,004h,0d2h,034h,00bh,00fh,0f0h,00ch	; d0b4  (.(......4....

; ----------------------------------------------------------------------
; DATOS leido_D0C2: lo nombran f04@D0AB (8 bytes)
;   0xd0c2..0xd0ca  (8 bytes)
DATA_leido_D0C2:
	defb 0aah,055h,092h,041h,024h,048h,052h,042h	; d0c2  .U.A$HRB

; ======================================================================
; CODIGO 0xd0ca..0xd0fd  (51 bytes)
; ======================================================================


L_D0CA:
	ld a,000h		;d0ca
	and a			;d0cc
	ret nz			;d0cd
	ld a,00fh		;d0ce
	call 066b7h		;d0d0
	ld a,001h		;d0d3
	ld (0d0cbh),a		;d0d5
	ret			;d0d8
L_D0D9:
	ld a,000h		;d0d9
	and a			;d0db
	ret nz			;d0dc
	ld a,008h		;d0dd
	call 066b7h		;d0df
	ld a,001h		;d0e2
	ld (0d0dah),a		;d0e4
	ret			;d0e7
L_D0E8:
	call pantalla_no		;d0e8
	call paleta		;d0eb
	ld hl,00000h		;d0ee
	ld bc,000ech		;d0f1
	xor a			;d0f4
	ld d,000h		;d0f5
	call vdp_rellena		;d0f7
	jp pantalla_si		;d0fa

; ----------------------------------------------------------------------
; DATOS leido_D0FD: lo nombran f05@5C1E (28 bytes)
;   0xd0fd..0xd119  (28 bytes)
DATA_leido_D0FD:
	defb 04dh,063h,05dh,074h,039h,0d1h,01fh,08ch,0d6h,08dh,0ffh,08dh,028h,08eh,0dbh,097h	; d0fd  Mc]t9.......(...
	defb 0c6h,08bh,0afh,093h,00dh,071h,0d4h,059h,0afh,093h,075h,086h	; d10d  .....q.Y..u.

; ----------------------------------------------------------------------
; DATOS leido_D119: lo nombran f05@6656 (32 bytes)
;   0xd119..0xd139  (32 bytes)
DATA_leido_D119:
	defb 0f6h,08ah,080h,097h,082h,080h,098h,090h,0b3h,099h,0e2h,074h,0d3h,090h,08ch,0a4h	; d119  ...........t....
	defb 0a1h,090h,073h,083h,03ch,09ch,08ah,095h,0adh,09ah,081h,07dh,0dah,06dh,0eah,081h	; d129  ..s.<......}.m..

; ----------------------------------------------------------------------
; DATOS leido_D139: lo nombran f05@6A79, f05@7E09, f0C@9626 (6 bytes)
;   0xd139..0xd13f  (6 bytes)
DATA_leido_D139:
	defb 053h,09dh,039h,0d1h,0ebh,08eh	; d139

; ======================================================================
; CODIGO 0xd13f..0xd1f4  (181 bytes)
; ======================================================================


L_D13F:
	push bc			;d13f
	ld b,a			;d140
	ld a,e			;d141
	add a,a			;d142
	add a,a			;d143
	add a,a			;d144
	ld e,a			;d145
	ld a,d			;d146
	add a,a			;d147
	add a,a			;d148
	ld d,a			;d149
	ld a,l			;d14a
	add a,a			;d14b
	add a,a			;d14c
	add a,a			;d14d
	ld l,a			;d14e
	ld a,h			;d14f
	add a,a			;d150
	add a,a			;d151
	ld h,a			;d152
	bit 1,b		;d153
	jr z,L_D15B		;d155
	ld a,c			;d157
	add a,a			;d158
	add a,a			;d159
	ld c,a			;d15a
L_D15B:
	ld a,(0b584h)		;d15b
	and a			;d15e
	call z,L_D192		;d15f
	pop bc			;d162
	ld l,b			;d163
	push hl			;d164
	call L_D1D6		;d165
	call L_D1BB		;d168
	pop hl			;d16b
	call L_D1C8		;d16c
	call L_D1E4		;d16f
	ld a,(0b58bh)		;d172
	ld hl,0b58ah		;d175
	bit 0,a		;d178
	jr z,L_D182		;d17a
	inc (hl)			;d17c
	inc (hl)			;d17d
	inc (hl)			;d17e
	inc (hl)			;d17f
	jr L_D186		;d180
L_D182:
	dec (hl)			;d182
	dec (hl)			;d183
	dec (hl)			;d184
	dec (hl)			;d185
L_D186:
	or a			;d186
	ld hl,0b592h		;d187
	dec (hl)			;d18a
	ret nz			;d18b
	xor a			;d18c
	ld (0b584h),a		;d18d
	scf			;d190
	ret			;d191
L_D192:
	ld a,b			;d192
	ld (0b58bh),a		;d193
	bit 0,a		;d196
	jr z,L_D19D		;d198
	xor a			;d19a
	jr L_D1A2		;d19b
L_D19D:
	ld a,c			;d19d
	dec a			;d19e
	dec a			;d19f
	dec a			;d1a0
	dec a			;d1a1
L_D1A2:
	ld (0b58ah),a		;d1a2
	exx			;d1a5
	ld a,l			;d1a6
	exx			;d1a7
	ld (0b593h),a		;d1a8
	ld (0b592h),a		;d1ab
	ld (0b58ch),de		;d1ae
	ld (0b58eh),hl		;d1b2
	ld a,001h		;d1b5
	ld (0b584h),a		;d1b7
	ret			;d1ba
L_D1BB:
	ld hl,(0b58eh)		;d1bb
	ld a,(0b58bh)		;d1be
	ld bc,(0b58ch)		;d1c1
	jp 042fah		;d1c5
L_D1C8:
	ld a,(0b58bh)		;d1c8
	ld de,(0b58eh)		;d1cb
	ld bc,(0b58ch)		;d1cf
	jp 04341h		;d1d3
L_D1D6:
	ld a,(0b58bh)		;d1d6
	ld de,(0b58eh)		;d1d9
	ld bc,(0b58ch)		;d1dd
	jp 043a3h		;d1e1
L_D1E4:
	ld hl,(0d200h)		;d1e4
	ld de,(0d202h)		;d1e7
	ld bc,(0d204h)		;d1eb
	ld a,003h		;d1ef
	jp vdp_copia		;d1f1

; ----------------------------------------------------------------------
; DATOS relleno_D1F4: 0xC9 repetido; nadie lo lee (1 bytes)
;   0xd1f4..0xd1f5  (1 bytes)
DATA_relleno_D1F4:
	defb 0c9h	; d1f4

; ======================================================================
; CODIGO 0xd1f5..0xd363  (366 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== INICIO (una vez; luego esta zona es bufer) =====
; ----------------------------------------------------------------------
inicio:		; borra 0xDA00, guarda H.TIMI, DISKVE = 0xC4D6, busca el cartucho, lee el motor, el sonido y f46
	ld hl,0da00h		;d1f5
	ld de,0da01h		;d1f8
	ld bc,001ffh		;d1fb
	ld (hl),000h		;d1fe
	ldir		;d200
	ld hl,0fd9fh		;d202
	ld de,0db09h		;d205
	ld bc,00005h		;d208
	ldir		;d20b
	ld a,0c9h		;d20d
	ld (0fd9fh),a		;d20f
	ld (0fd9ah),a		;d212
	ld hl,0c4d6h		;d215
	ld (0f323h),hl		;d218
	ld hl,00000h		;d21b
	ld (0f87fh),hl		;d21e
	ld a,(0fcc1h)		;d221
	ld (0db0eh),a		;d224
	call busca_cartucho		;d227
	ld a,(0db02h)		;d22a
	ld hl,04000h		;d22d
	call 00024h		;d230   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0db03h)		;d233
	ld hl,08000h		;d236
	call 00024h		;d239   ; BIOS ENASLT - Switches to specified slot and page definitively
	call registros_banco		;d23c
	xor a			;d23f
	call bancos_p2		;d240
	call ram_escribible		;d243
	ld a,005h		;d246
	ld bc,02000h		;d248
	ld hl,00000h		;d24b
	ld de,08000h		;d24e
	call lee_fichero		;d251
	call registros_banco		;d254
	ld a,001h		;d257
	call bancos_p2		;d259
	call ram_escribible		;d25c
	ld a,005h		;d25f
	ld bc,02000h		;d261
	ld hl,02000h		;d264
	ld de,08000h		;d267
	call lee_fichero		;d26a
	call registros_banco		;d26d
	call bancos_01_p1		;d270
	ld a,006h		;d273
	call bancos_p2		;d275
	call ram_escribible		;d278
	ld a,00dh		;d27b
	ld bc,01e00h		;d27d
	ld hl,00000h		;d280
	ld de,08000h		;d283
	call lee_fichero		;d286
	ld a,042h		;d289
	ld bc,00400h		;d28b
	ld hl,00000h		;d28e
	ld de,0a120h		;d291
	call lee_fichero		;d294
	ld hl,09dd8h		;d297
	ld de,09dd9h		;d29a
	ld bc,00347h		;d29d
	ld (hl),000h		;d2a0
	ldir		;d2a2
	call registros_banco		;d2a4
	call bancos_01_p1		;d2a7
	ld a,004h		;d2aa
	call bancos_p2		;d2ac
	call ram_escribible		;d2af
	ld hl,08000h		;d2b2
	ld de,08001h		;d2b5
	ld bc,001efh		;d2b8
	ld (hl),000h		;d2bb
	ldir		;d2bd
	call registros_banco		;d2bf
	call bancos_01_p1		;d2c2
	ld a,002h		;d2c5
	call bancos_p2		;d2c7
	call ram_escribible		;d2ca
	ld a,046h		;d2cd
	ld bc,00400h		;d2cf
	ld hl,00000h		;d2d2
	ld de,08000h		;d2d5
	call lee_fichero		;d2d8
	call L_D314		;d2db
	call 08000h		;d2de
	call 08164h		;d2e1
	call 080b8h		;d2e4
	xor a			;d2e7
	ld hl,08000h		;d2e8
	ld de,08001h		;d2eb
	ld bc,00fffh		;d2ee
	ld (hl),a			;d2f1
	ldir		;d2f2
	ld hl,0a000h		;d2f4
	ld de,0a001h		;d2f7
	ld bc,01ffdh		;d2fa
	ld (hl),a			;d2fd
	ldir		;d2fe
	call L_D36F		;d300
	di			;d303
	ld a,0c3h		;d304
	ld (0fd9ah),a		;d306
	ld hl,0c007h		;d309
	ld (0fd9bh),hl		;d30c
	xor a			;d30f
	ld (0f3dbh),a		;d310
	ret			;d313
L_D314:
	call registros_banco		;d314
	ld a,006h		;d317
	call bancos_p2		;d319
	call ram_escribible		;d31c
	call 08229h		;d31f
	call registros_banco		;d322
	ld a,002h		;d325
	call bancos_p2		;d327
	call ram_escribible		;d32a
	xor a			;d32d
	ld h,a			;d32e
	ld l,a			;d32f
	ld b,a			;d330
	ld c,a			;d331
	ld d,a			;d332
	push hl			;d333
	push bc			;d334
	call vdp_rellena		;d335
	pop bc			;d338
	pop hl			;d339
	ld d,001h		;d33a
	call vdp_rellena		;d33c
	ld a,007h		;d33f
	call 0005fh		;d341   ; BIOS CHGMOD - Switches to given screen mode
	xor a			;d344
	ld (0f3ebh),a		;d345
	call 00062h		;d348   ; BIOS CHGCLR - Changes the screen colors
	ld b,006h		;d34b
	ld hl,0d363h		;d34d
L_D350:
	push bc			;d350
	ld c,(hl)			;d351
	inc hl			;d352
	ld b,(hl)			;d353
	inc hl			;d354
	push hl			;d355
	call 00047h		;d356   ; BIOS WRTVDP - Writes data in the VDP-register
	pop hl			;d359
	pop bc			;d35a
	djnz L_D350		;d35b
	call paleta		;d35d
	jp L_CD0A		;d360

; ----------------------------------------------------------------------
; DATOS leido_D363: lo nombran f04@D34D (12 bytes)
;   0xd363..0xd36f  (12 bytes)
DATA_leido_D363:
	defb 001h,063h,005h,0efh,006h,01fh,008h,008h,009h,080h,00bh,001h	; d363  .c..........

; ======================================================================
; CODIGO 0xd36f..0xd4c2  (339 bytes)
; ======================================================================


L_D36F:
	di			;d36f
	ld hl,00000h		;d370
	ld a,(0f341h)		;d373
	call 04000h		;d376
	ld hl,L_D38E		;d379
	ld de,00038h		;d37c
	ld bc,00041h		;d37f
	ldir		;d382
	ld a,(0fcc1h)		;d384
	ld hl,00000h		;d387
	call 04000h		;d38a
	ret			;d38d

; ----------------------------------------------------------------------
; ===== SE COPIA A 0x0038 (0xD379) Y SE EJECUTA ALLI, CON RAM EN LA PAGINA 0 =====
; ----------------------------------------------------------------------
L_D38E:
	jp 0004bh		;d38e
L_D391:
	out (0a8h),a		;d391
	ld a,(0ffffh)		;d393
	cpl			;d396
	ld l,a			;d397
	and h			;d398
	or d			;d399
	ld (0ffffh),a		;d39a
	ld a,b			;d39d
	out (0a8h),a		;d39e
	ret			;d3a0
L_D3A1:
	di			;d3a1
	push hl			;d3a2
	push de			;d3a3
	push bc			;d3a4
	push af			;d3a5
	exx			;d3a6
	ex af,af'			;d3a7
	push hl			;d3a8
	push de			;d3a9
	push bc			;d3aa
	push af			;d3ab
	push iy		;d3ac
	push ix		;d3ae
	ld a,(0f341h)		;d3b0
	ld (0db0eh),a		;d3b3
	call interrupcion		;d3b6
	ld a,(0fcc1h)		;d3b9
	ld (0db0eh),a		;d3bc
	pop ix		;d3bf
	pop iy		;d3c1
	pop af			;d3c3
	pop bc			;d3c4
	pop de			;d3c5
	pop hl			;d3c6
	ex af,af'			;d3c7
	exx			;d3c8
	pop af			;d3c9
	pop bc			;d3ca
	pop de			;d3cb
	pop hl			;d3cc
	ei			;d3cd
	ret			;d3ce
busca_cartucho:		; busca los slots del cartucho de sonido (0xDB02 pagina 1, 0xDB03 pagina 2)
	ld hl,08000h		;d3cf
	call L_D3FE		;d3d2
	ld a,l			;d3d5
	ld (0db03h),a		;d3d6
	ld a,h			;d3d9
	ld (0db01h),a		;d3da
	ld hl,08000h		;d3dd
	ld a,(0db03h)		;d3e0
	call 00024h		;d3e3   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04000h		;d3e6
	call L_D3FE		;d3e9
	ld a,l			;d3ec
	ld (0db02h),a		;d3ed
	ld a,h			;d3f0
	ld (0db00h),a		;d3f1
	ld (0f342h),a		;d3f4
	ld a,(0db01h)		;d3f7
	ld (0f343h),a		;d3fa
	ret			;d3fd
L_D3FE:
	ld (0da06h),hl		;d3fe
	call L_D441		;d401
	ld hl,(0da06h)		;d404
	ld a,(0da00h)		;d407
	call 00024h		;d40a   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,(0da06h)		;d40d
	ld c,l			;d410
	ld b,h			;d411
	ld de,01000h		;d412
	add hl,de			;d415
	ex de,hl			;d416
	ld hl,0bffeh		;d417
	xor a			;d41a
	ld (hl),020h		;d41b
	ld (de),a			;d41d
	inc a			;d41e
	ld (hl),030h		;d41f
	dec a			;d421
	ld (bc),a			;d422
	ld (hl),020h		;d423
	inc a			;d425
	ld (de),a			;d426
	ld (hl),030h		;d427
	ld (bc),a			;d429
	dec a			;d42a
	ld (hl),020h		;d42b
	ld (de),a			;d42d
	ld hl,(0da00h)		;d42e
	ld a,(bc)			;d431
	or a			;d432
	jr z,L_D438		;d433
	ld a,h			;d435
	ld h,l			;d436
	ld l,a			;d437
L_D438:
	push hl			;d438
	ld hl,(0da06h)		;d439
	call 00024h		;d43c   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;d43f
	ret			;d440
L_D441:
	exx			;d441
	ld hl,0da00h		;d442
	exx			;d445
	ld hl,(0da06h)		;d446
	ld (0da02h),hl		;d449
	ld bc,00400h		;d44c
	ld hl,0fcc1h		;d44f
L_D452:
	push bc			;d452
	push hl			;d453
	ld a,(hl)			;d454
	bit 7,a		;d455
	jr nz,L_D464		;d457
	ld a,c			;d459
	call L_D478		;d45a
L_D45D:
	pop hl			;d45d
	pop bc			;d45e
	inc hl			;d45f
	inc c			;d460
	djnz L_D452		;d461
	ret			;d463
L_D464:
	and 080h		;d464
	or c			;d466
	call L_D46C		;d467
	jr L_D45D		;d46a
L_D46C:
	ld b,004h		;d46c
L_D46E:
	push bc			;d46e
	call L_D478		;d46f
	pop bc			;d472
	add a,004h		;d473
	djnz L_D46E		;d475
	ret			;d477
L_D478:
	ld (0da04h),a		;d478
	ld hl,(0da02h)		;d47b
	ld b,000h		;d47e
L_D480:
	push bc			;d480
	ld a,(0da04h)		;d481
	ld hl,(0da06h)		;d484
	call 00024h		;d487   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,030h		;d48a
	ld (0bffeh),a		;d48c
	ld hl,(0da02h)		;d48f
	ld a,(hl)			;d492
	cpl			;d493
	push af			;d494
	ld hl,(0da02h)		;d495
	ld (hl),a			;d498
	ld hl,(0da02h)		;d499
	ld a,(hl)			;d49c
	ld e,a			;d49d
	pop af			;d49e
	cp e			;d49f
	push af			;d4a0
	cpl			;d4a1
	ld hl,(0da02h)		;d4a2
	ld (hl),a			;d4a5
	pop af			;d4a6
	pop bc			;d4a7
	jr nz,L_D4BD		;d4a8
	inc hl			;d4aa
	ld hl,(0da02h)		;d4ab
	inc hl			;d4ae
	ld (0da02h),hl		;d4af
	djnz L_D480		;d4b2
	exx			;d4b4
	ld a,(0da04h)		;d4b5
	ld (hl),a			;d4b8
	inc hl			;d4b9
	exx			;d4ba
	scf			;d4bb
	ret			;d4bc
L_D4BD:
	ld a,(0da04h)		;d4bd
	and a			;d4c0
	ret			;d4c1

; ----------------------------------------------------------------------
; DATOS suelto_D4C2: nadie lo lee ni lo apunta (11 bytes)
;   0xd4c2..0xd4cd  (11 bytes)
DATA_suelto_D4C2:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4c2  ...........

; ----------------------------------------------------------------------
; DATOS leido_D4CD: lo nombran f0C@9575 (51 bytes)
;   0xd4cd..0xd500  (51 bytes)
DATA_leido_D4CD:
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4cd  ................
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d4dd  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d4ed  ................
	defb 000h,000h,000h	; d4fd

; ----------------------------------------------------------------------
; DATOS leido_D500: lo nombran f04@CF15, f04@CF2D, f04@CF74, f09@715C y 1 mas
;   (1 bytes)
;   0xd500..0xd501  (1 bytes)
DATA_leido_D500:
	defb 09bh	; d500

; ----------------------------------------------------------------------
; DATOS leido_D501: lo nombran f45@94E6 (127 bytes)
;   0xd501..0xd580  (127 bytes)
DATA_leido_D501:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; d501  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; d511  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; d521  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d531  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; d541  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; d551  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; d561  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d571  ...............

; ----------------------------------------------------------------------
; DATOS leido_D580: lo nombran f04@C63D, f04@C65C (69 bytes)
;   0xd580..0xd5c5  (69 bytes)
DATA_leido_D580:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d590  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d5a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5b0  ................
	defb 000h,000h,000h,000h,000h	; d5c0

; ----------------------------------------------------------------------
; DATOS leido_D5C5: lo nombran f04@CF5A (12 bytes)
;   0xd5c5..0xd5d1  (12 bytes)
DATA_leido_D5C5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; d5c5  ............

; ----------------------------------------------------------------------
; DATOS leido_D5D1: lo nombran f04@C5FE (20 bytes)
;   0xd5d1..0xd5e5  (20 bytes)
DATA_leido_D5D1:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; d5d1  ................
	defb 000h,000h,000h,000h	; d5e1

; ----------------------------------------------------------------------
; DATOS leido_D5E5: lo nombran f08@74E1, f0D@81AD (27 bytes)
;   0xd5e5..0xd600  (27 bytes)
DATA_leido_D5E5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; d5e5  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d5f5  ...........
