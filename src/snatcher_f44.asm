; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f44 (se ejecuta en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ======================================================================
; CODIGO 0x6000..0x6088  (136 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENTRADA. D = 0: el depurador con su menu; D = 1-4: apunta una linea en el historial (0x6C32) =====
; ----------------------------------------------------------------------
depurador:		; el cargador la llamaba en 0xC0E1 (banco 8 en 0x6000)
	di			;6000   ; sin interrupciones mientras dure
	ld a,d			;6001   ; D distinto de 0: solo el historial
	or a			;6002
	jp nz,historial		;6003
	call 0cd13h		;6006   ; -> f04 L_CD13 | guarda la VRAM entera (7 x 8 KB) en los bancos 9-15 del cartucho (el de desarrollo tenia 128 KB)
	ld b,007h		;6009   ; 7 bancos de 8 KB...
	ld c,009h		;600b   ; ...desde el banco 9
	ld hl,00000h		;600d   ; desde la VRAM 0
guarda_vram:		; un banco: 0x2000 bytes de la VRAM
	push bc			;6010
	push hl			;6011
	call 0c2edh		;6012   ; -> f04 registros_banco
	ld a,c			;6015   ; banco C en 0x8000
	ld (09000h),a		;6016   ; el banco C en 0x8000
	call 0c2fbh		;6019   ; -> f04 ram_escribible
	ld bc,02000h		;601c   ; 0x2000 bytes de la VRAM HL*2 (0xCC27)
	ld de,08000h		;601f
	call 0cc27h		;6022   ; -> f04 vram_lee
	pop hl			;6025   ; VRAM + 0x2000 (HL va en mitades)
	ld de,01000h		;6026
	add hl,de			;6029   ; + 0x1000 (0x2000 bytes de VRAM)
	pop bc			;602a
	inc c			;602b   ; el banco siguiente
	djnz guarda_vram		;602c   ; los 7
	ld hl,00000h		;602e   ; borra la pantalla (0xCDC0)
	ld bc,000d0h		;6031   ; B = 0: el ancho entero; C = 0xD0 lineas
	ld a,000h		;6034   ; color 0
	call 0cdc0h		;6036   ; -> f04 vdp_rellena2
	call 0c2edh		;6039   ; -> f04 registros_banco | bancos 2-3 otra vez en la pagina 2
	ld a,002h		;603c
	ld (09000h),a		;603e
	inc a			;6041
	ld (0b000h),a		;6042   ; y el 3 en 0xA000
	call 0c2fbh		;6045   ; -> f04 ram_escribible
	di			;6048
	call depurador_menu		;6049   ; el depurador (0x6089)
	ld b,007h		;604c   ; y la VRAM de vuelta desde los bancos 9-15 (0xCC45)
	ld c,009h		;604e   ; desde el banco 9
	ld de,00000h		;6050   ; a la VRAM 0
repon_vram:		; un banco de vuelta a la VRAM
	push bc			;6053
	push de			;6054
	call 0c2edh		;6055   ; -> f04 registros_banco
	ld a,c			;6058
	ld (09000h),a		;6059   ; el banco C en 0x8000
	call 0c2fbh		;605c   ; -> f04 ram_escribible
	ld hl,08000h		;605f   ; 0x2000 bytes de 0x8000
	ld bc,02000h		;6062
	call 0cc45h		;6065   ; -> f04 L_CC45 | 0xCC45: de la RAM a la VRAM
	pop de			;6068   ; VRAM + 0x2000
	ld hl,01000h		;6069
	add hl,de			;606c
	ex de,hl			;606d
	pop bc			;606e
	inc c			;606f   ; el banco siguiente
	djnz repon_vram		;6070   ; los 7
	call 0ccfdh		;6072   ; -> f04 L_CCFD | pantalla encendida y los bancos como estaban (0xDB07/0xDB08)
	call 0c2edh		;6075   ; -> f04 registros_banco
	ld a,(0db07h)		;6078
	ld (09000h),a		;607b   ; el banco de 0x8000 que habia
	ld a,(0db08h)		;607e
	ld (0b000h),a		;6081   ; y el de 0xA000
	call 0c2fbh		;6084   ; -> f04 ram_escribible
	ret			;6087

; ----------------------------------------------------------------------
; DATOS leido_6088: lo nombran f44@60E9, f44@6136 (1 bytes)
;   0x6088..0x6089  (1 bytes)
DATA_leido_6088:
	defb 000h	; 6088

; ======================================================================
; CODIGO 0x6089..0x60cb  (66 bytes)
; ======================================================================


depurador_menu:		; si hay error pendiente (0xB54A o 0xDB7C) lo enseÃ±a con su numero y nombre; despues, el menu
	ld a,(0b54ah)		;6089   ; 0xB54A: el error que dejo 0xC26C
	or a			;608c
	jr nz,ensena_error		;608d   ; hay error
	ld a,(0db7ch)		;608f
	or a			;6092
	jr nz,ensena_error		;6093   ; hay error
	jp menu_inicio		;6095   ; sin error: el menu
ensena_error:		; "ERROR_Breake ERROR CODE (nn)" y el nombre del error A (tabla de 0x6EB1)
	push af			;6098   ; la linea de estado (0x65B3) y el numero de error en hexadecimal
	push af			;6099
	call linea_estado		;609a
	pop af			;609d
	call byte_hex		;609e   ; BC = las dos cifras hexadecimales de A
	ld hl,060e5h		;60a1
	ld (hl),b			;60a4   ; dentro del letrero, en 0x60E5
	inc hl			;60a5
	ld (hl),c			;60a6
	ld hl,060cbh		;60a7   ; "ERROR_Breake  ERROR CODE (" en la fila 0x10
	ld de,00510h		;60aa
	call pinta_texto		;60ad   ; lo pinta
	ld (0b54ah),a		;60b0   ; el error ya ensenado: 0xB54A = 0xDB7C = A
	ld (0db7ch),a		;60b3
	pop af			;60b6   ; el nombre del error: la palabra A de la tabla de 0x6EB1
	ld de,06eb1h		;60b7
	ld l,a			;60ba
	ld h,000h		;60bb
	add hl,hl			;60bd   ; HL = 0x6EB1 + A * 2
	add hl,de			;60be
	ld e,(hl)			;60bf
	inc hl			;60c0
	ld d,(hl)			;60c1
	ex de,hl			;60c2   ; HL = el nombre
	ld de,00630h		;60c3   ; en la fila 0x30
	call pinta_texto		;60c6
	jr $+94		;60c9   ; al menu (0x6127)

; ----------------------------------------------------------------------
; DATOS leido_60CB: lo nombran f44@60A7 (26 bytes)
;   0x60cb..0x60e5  (26 bytes)
DATA_leido_60CB:
	defb 045h,052h,052h,04fh,052h,05fh,042h,072h,065h,061h,06bh,065h,020h,020h,045h,052h	; 60cb  ERROR_Breake  ER
	defb 052h,04fh,052h,020h,043h,04fh,044h,045h,020h,028h	; 60db  ROR CODE (

; ----------------------------------------------------------------------
; DATOS leido_60E5: lo nombran f44@60A1 (4 bytes)
;   0x60e5..0x60e9  (4 bytes)
DATA_leido_60E5:
	defb 000h,000h,029h,000h	; 60e5

; ======================================================================
; CODIGO 0x60e9..0x60ef  (6 bytes)
; ======================================================================


menu_orden:		; la orden elegida (0x6088) por la tabla de saltos de 0x60EF
	ld a,(06088h)		;60e9   ; 0x6088: la orden (0x62DF)
	call 04158h		;60ec   ; -> f05 salta_tabla

; ----------------------------------------------------------------------
; DATOS saltos_60EF: tabla de saltos detras de la llamada de 0x60EC (22
;   palabras)
;   0x60ef..0x611b  (44 bytes)
DATA_saltos_60EF:
	defb 02dh,061h,01dh,061h,03bh,061h,01dh,061h,06eh,061h,01dh,061h,08eh,061h,0d3h,061h	; 60ef  -a.a.a.ana.a.a.a
	defb 0f4h,061h,01dh,061h,01dh,061h,019h,062h,01dh,061h,01dh,061h,03ah,062h,0b1h,062h	; 60ff  .a.a.a.b.a.a:b.b
	defb 01dh,061h,0d5h,062h,01dh,061h,01dh,061h,01dh,061h,05ah,061h	; 610f  .a.b.a.a.aZa

; ----------------------------------------------------------------------
; DATOS leido_611B: lo nombran f44@6120, f44@66AA (2 bytes)
;   0x611b..0x611d  (2 bytes)
DATA_leido_611B:
	defb 000h,000h	; 611b

; ======================================================================
; CODIGO 0x611d..0x614b  (46 bytes)
; ======================================================================


menu_nada:		; letras sin orden: vuelta al menu
	jp menu		;611d   ; al menu
menu_inicio:		; guarda la pila (para 0x66AA) y la linea de estado
	ld (0611bh),sp		;6120   ; 0x611B: la pila del menu
	call linea_estado		;6124
menu:		; "SELECT COMMAND:" y espera una tecla con orden
	ld hl,06334h		;6127   ; el letrero
	call letrero		;612a
menu_tecla:		; una tecla (0x659D); si tiene orden (0x62DF), a ella
	call tecla_dep		;612d   ; espera tecla
	call letra_orden		;6130
	jr nz,menu_tecla		;6133   ; sin orden: otra tecla
	ld a,c			;6135   ; 0x6088 = numero de orden
	ld (06088h),a		;6136
	jr $-80		;6139   ; a la orden (0x60EB)
orden_S:		; "STP SET MODE": pide 4 cifras hexadecimales y las pone en 0xB540 (por donde va el guion)
	ld hl,0614bh		;613b   ; el letrero
	call letrero		;613e
	call pide_4cifras		;6141   ; 4 cifras
	ld (0b540h),bc		;6144
	jp menu		;6148

; ----------------------------------------------------------------------
; DATOS leido_614B: lo nombran f44@613B (15 bytes)
;   0x614b..0x615a  (15 bytes)
DATA_leido_614B:
	defb 053h,054h,050h,020h,053h,045h,054h,020h,04dh,04fh,044h,045h,020h,020h,000h	; 614b  STP SET MODE  .

; ======================================================================
; CODIGO 0x615a..0x6166  (12 bytes)
; ======================================================================


orden_H:		; "HISTORY": el historial de 0x7000-0x7FFF (0x6DF8)
	ld hl,06166h		;615a   ; el letrero
	call letrero		;615d
	call ve_historial		;6160   ; lo ensena
	jp menu		;6163

; ----------------------------------------------------------------------
; DATOS leido_6166: lo nombran f44@615A (8 bytes)
;   0x6166..0x616e  (8 bytes)
DATA_leido_6166:
	defb 048h,049h,053h,054h,04fh,052h,059h,000h	; 6166  HISTORY.

; ======================================================================
; CODIGO 0x616e..0x617f  (17 bytes)
; ======================================================================


orden_K:		; "KEY DISP MODE": pide una variable del guion y enseÃ±a 8 x 8 desde ella (0x63A9)
	ld hl,0617fh		;616e   ; el letrero
	call letrero		;6171
	call pide_4cifras		;6174   ; la variable, en BC
	ld d,b			;6177
	ld e,c			;6178
	call vuelca_variables		;6179   ; 8 x 8 variables desde DE
	jp menu		;617c

; ----------------------------------------------------------------------
; DATOS leido_617F: lo nombran f44@616E (15 bytes)
;   0x617f..0x618e  (15 bytes)
DATA_leido_617F:
	defb 04bh,045h,059h,020h,044h,049h,053h,050h,020h,04dh,04fh,044h,045h,020h,000h	; 617f  KEY DISP MODE .

; ======================================================================
; CODIGO 0x618e..0x61a5  (23 bytes)
; ======================================================================


orden_W:		; "WORK DISPLAY (PAGE2)[ADDRESS]": pide banco y direccion y vuelca 16 x 8 bytes (0x6344)
	ld hl,061a5h		;618e   ; el letrero
	call letrero		;6191
	call pide_2cifras		;6194   ; dos cifras: el banco (0x61C3 lo pone en la pagina 2)
	call banco_p2_dep		;6197
	call pide_4cifras		;619a   ; la direccion, en BC
	ld d,b			;619d
	ld e,c			;619e
	call vuelca_memoria		;619f   ; 16 x 8 bytes desde DE
	jp menu		;61a2

; ----------------------------------------------------------------------
; DATOS leido_61A5: lo nombran f44@618E (30 bytes)
;   0x61a5..0x61c3  (30 bytes)
DATA_leido_61A5:
	defb 057h,04fh,052h,04bh,020h,044h,049h,053h,050h,04ch,041h,059h,020h,028h,050h,041h	; 61a5  WORK DISPLAY (PA
	defb 047h,045h,032h,029h,05bh,041h,044h,044h,052h,045h,053h,053h,05dh,000h	; 61b5  GE2)[ADDRESS].

; ======================================================================
; CODIGO 0x61c3..0x61e4  (33 bytes)
; ======================================================================


banco_p2_dep:		; bancos A y A+1 en la pagina 2
	push af			;61c3
	call 0c2edh		;61c4   ; -> f04 registros_banco | escrituras a los registros de banco
	pop af			;61c7
	ld (09000h),a		;61c8   ; banco A en 0x8000
	inc a			;61cb
	ld (0b000h),a		;61cc   ; y A + 1 en 0xA000
	call 0c2fbh		;61cf   ; -> f04 ram_escribible
	ret			;61d2
orden_E:		; "CLOSE MODE (Y?)": con Y se sale del depurador
	ld hl,061e4h		;61d3   ; el letrero
	call letrero		;61d6
	call tecla_dep		;61d9   ; espera la tecla
	cp 059h		;61dc   ; 'Y'?
	jp nz,menu		;61de   ; otra: al menu
	jp sale_dep		;61e1   ; Y: fuera del depurador

; ----------------------------------------------------------------------
; DATOS leido_61E4: lo nombran f44@61D3 (16 bytes)
;   0x61e4..0x61f4  (16 bytes)
DATA_leido_61E4:
	defb 043h,04ch,04fh,053h,045h,020h,04dh,04fh,044h,045h,020h,028h,059h,03fh,029h,000h	; 61e4  CLOSE MODE (Y?).

; ======================================================================
; CODIGO 0x61f4..0x620a  (22 bytes)
; ======================================================================


orden_M:		; "KEY SET MODE": pide una variable y un valor (dos cifras) y lo pone (0x5446)
	ld hl,0620ah		;61f4   ; el letrero
	call letrero		;61f7
	call pide_4cifras		;61fa   ; la variable
	push bc			;61fd
	inc de			;61fe   ; el valor
	inc de			;61ff
	call lee_2cifras		;6200   ; el valor, en A
	pop de			;6203
	call pon_variable		;6204   ; variable DE = A
	jp menu		;6207

; ----------------------------------------------------------------------
; DATOS leido_620A: lo nombran f44@61F4 (15 bytes)
;   0x620a..0x6219  (15 bytes)
DATA_leido_620A:
	defb 04bh,045h,059h,020h,053h,045h,054h,020h,04dh,04fh,044h,045h,020h,020h,000h	; 620a  KEY SET MODE  .

; ======================================================================
; CODIGO 0x6219..0x622a  (17 bytes)
; ======================================================================


orden_L:		; "COMMAND LISTING": pide una direccion y lista 17 ordenes del guion desde ella (0x66D5)
	ld hl,0622ah		;6219   ; el letrero
	call letrero		;621c
	call pide_4cifras		;621f
	ld h,b			;6222   ; HL = la direccion
	ld l,c			;6223
	call lista_ordenes		;6224   ; 17 ordenes desde HL
	jp menu		;6227

; ----------------------------------------------------------------------
; DATOS leido_622A: lo nombran f44@6219 (16 bytes)
;   0x622a..0x623a  (16 bytes)
DATA_leido_622A:
	defb 043h,04fh,04dh,04dh,041h,04eh,044h,020h,04ch,049h,053h,054h,049h,04eh,047h,000h	; 622a  COMMAND LISTING.

; ======================================================================
; CODIGO 0x623a..0x6277  (61 bytes)
; ======================================================================


orden_N:		; "KILL (C:CHR_LD/S:SOUND/D:DEBUGER/L:LIFE_CNTL (R:CHR_REC))": apaga partes del juego poniendo ret
	ld hl,06127h		;623a   ; la vuelta: al menu (0x6127)
	push hl			;623d
	ld hl,06277h		;623e   ; el letrero
	call letrero		;6241
	call tecla_dep		;6244   ; espera la tecla
	cp 043h		;6247   ; C, R o S: sin sonido (0x625C)
	jr z,mata_sonido		;6249   ; 'C'
	cp 052h		;624b
	jr z,mata_sonido		;624d   ; 'R'
	cp 053h		;624f
	jr z,mata_sonido		;6251   ; 'S'
	cp 04ch		;6253   ; L: 0xB566 bit 0; D: sin el aviso de errores (0x626B)
	jr z,mata_vida		;6255   ; 'L'
	cp 044h		;6257
	jr z,mata_errores		;6259   ; 'D'
	ret			;625b   ; otra: nada
mata_sonido:		; ret en 0xC0BA (sonido de cada cuadro), 0xC895, 0xC8A3 y 0xC8F8 (peticiones)
	ld a,0c9h		;625c   ; ret en el codigo del cargador
	ld (0c0bah),a		;625e
	ld (0c895h),a		;6261   ; la peticion de sonido
	ld (0c8a3h),a		;6264   ; otra
	ld (0c8f8h),a		;6267   ; y otra
	ret			;626a
mata_errores:		; ret en 0xC26F: los errores ya no paran el juego
	ld hl,0c26fh		;626b   ; 0xC26F
	ld (hl),0c9h		;626e
	ret			;6270   ; ret
mata_vida:		; 0xB566 bit 0
	ld hl,0b566h		;6271   ; bit 0 de 0xB566
	set 0,(hl)		;6274   ; bit 0 = 1: invencible (el motor 0x6D99 lo mira)
	ret			;6276

; ----------------------------------------------------------------------
; DATOS leido_6277: lo nombran f44@623E (58 bytes)
;   0x6277..0x62b1  (58 bytes)
DATA_leido_6277:
	defb 04bh,049h,04ch,04ch,020h,028h,043h,03ah,043h,048h,052h,05fh,04ch,044h,02fh,053h	; 6277  KILL (C:CHR_LD/S
	defb 03ah,053h,04fh,055h,04eh,044h,02fh,044h,03ah,044h,045h,042h,055h,047h,045h,052h	; 6287  :SOUND/D:DEBUGER
	defb 02fh,04ch,03ah,04ch,049h,046h,045h,05fh,043h,04eh,054h,04ch,020h,028h,052h,03ah	; 6297  /L:LIFE_CNTL (R:
	defb 043h,048h,052h,05fh,052h,045h,043h,029h,029h,000h	; 62a7  CHR_REC)).

; ======================================================================
; CODIGO 0x62b1..0x62c2  (17 bytes)
; ======================================================================


orden_A:		; "KEY ALL CLEAR? (Y)": con Y borra las variables (0x4C22)
	ld hl,062c2h		;62b1   ; el letrero
	call letrero		;62b4
	call tecla_dep		;62b7   ; espera la tecla
	cp 059h		;62ba   ; 'Y'?
	call z,04c22h		;62bc   ; -> f05 orden_74
	jp menu		;62bf

; ----------------------------------------------------------------------
; DATOS leido_62C2: lo nombran f44@62B1 (19 bytes)
;   0x62c2..0x62d5  (19 bytes)
DATA_leido_62C2:
	defb 04bh,045h,059h,020h,041h,04ch,04ch,020h,043h,04ch,045h,041h,052h,03fh,020h,028h	; 62c2  KEY ALL CLEAR? (
	defb 059h,029h,000h	; 62d2

; ======================================================================
; CODIGO 0x62d5..0x6334  (95 bytes)
; ======================================================================


orden_I:		; quita el error pendiente (0xB54A = 0)
	xor a			;62d5   ; sin error
	ld (0b54ah),a		;62d6
	call linea_estado		;62d9   ; la linea de estado otra vez
	jp menu		;62dc
letra_orden:		; C = numero de orden de la letra A (C S V K T W E M R O L D P N A U I B X J H = 1-21); Z si la tiene
	ld c,001h		;62df   ; C = 1
	cp 043h		;62e1   ; C = 1
	ret z			;62e3
	inc c			;62e4
	cp 053h		;62e5   ; S = 2
	ret z			;62e7
	inc c			;62e8
	cp 056h		;62e9   ; V = 3
	ret z			;62eb
	inc c			;62ec
	cp 04bh		;62ed   ; K = 4
	ret z			;62ef
	inc c			;62f0
	cp 054h		;62f1   ; T = 5
	ret z			;62f3
	inc c			;62f4
	cp 057h		;62f5   ; W = 6
	ret z			;62f7
	inc c			;62f8
	cp 045h		;62f9   ; E = 7
	ret z			;62fb
	inc c			;62fc
	cp 04dh		;62fd   ; M = 8
	ret z			;62ff
	inc c			;6300
	cp 052h		;6301   ; R = 9
	ret z			;6303
	inc c			;6304
	cp 04fh		;6305   ; O = 0x0A
	ret z			;6307
	inc c			;6308
	cp 04ch		;6309   ; L = 0x0B
	ret z			;630b
	inc c			;630c
	cp 044h		;630d   ; D = 0x0C
	ret z			;630f
	inc c			;6310
	cp 050h		;6311   ; P = 0x0D
	ret z			;6313
	inc c			;6314
	cp 04eh		;6315   ; N = 0x0E
	ret z			;6317
	inc c			;6318
	cp 041h		;6319   ; A = 0x0F
	ret z			;631b
	inc c			;631c
	cp 055h		;631d   ; U = 0x10
	ret z			;631f
	inc c			;6320
	cp 049h		;6321   ; I = 0x11
	ret z			;6323
	inc c			;6324
	cp 042h		;6325   ; B = 0x12
	ret z			;6327
	inc c			;6328
	cp 058h		;6329   ; X = 0x13
	ret z			;632b
	inc c			;632c
	cp 04ah		;632d   ; J = 0x14
	ret z			;632f
	inc c			;6330
	cp 048h		;6331   ; la ultima, H
	ret			;6333   ; Z si es la H (0x15); si no, NZ: sin orden

; ----------------------------------------------------------------------
; DATOS leido_6334: lo nombran f44@6127 (16 bytes)
;   0x6334..0x6344  (16 bytes)
DATA_leido_6334:
	defb 053h,045h,04ch,045h,043h,054h,020h,043h,04fh,04dh,04dh,041h,04eh,044h,03ah,000h	; 6334  SELECT COMMAND:.

; ======================================================================
; CODIGO 0x6344..0x641b  (215 bytes)
; ======================================================================


vuelca_memoria:		; "XXXX: +0 +1 ... +7" y 16 filas de 8 bytes desde DE
	push de			;6344   ; la cabecera
	ld de,00500h		;6345   ; en la fila 5
	ld hl,06445h		;6348
	call pinta_texto		;634b
	ld hl,00030h		;634e   ; borra el recuadro
	ld bc,000a0h		;6351   ; 0xA0 lineas
	ld a,000h		;6354   ; color 0
	call 0cdc0h		;6356   ; -> f04 vdp_rellena2
	call 0cd97h		;6359   ; -> f04 vdp_estado | espera al VDP
	ld hl,00700h		;635c   ; la primera fila en 0x0700
	ld c,010h		;635f   ; 16 filas
	pop de			;6361
vuelca_fila:		; la direccion y 8 bytes
	push hl			;6362
	ld b,008h		;6363   ; 8 bytes por fila
	ld a,d			;6365
	call hex_pinta0		;6366   ; la direccion en hexadecimal
	ld a,010h		;6369   ; 16 a la derecha
	call 04173h		;636b   ; -> f05 suma_hl_a
	ld a,e			;636e
	call hex_pinta0		;636f   ; la segunda mitad de la direccion
	ld a,010h		;6372
	call 04173h		;6374   ; -> f05 suma_hl_a
	ld a,03ah		;6377   ; ':' detras
	ld (06443h),a		;6379   ; en 0x6443, detras de las dos letras
	push de			;637c
	push hl			;637d
	ex de,hl			;637e
	ld hl,06443h		;637f   ; pinta "XX:" desde 0x6442
	push bc			;6382
	call pinta_texto		;6383
	pop bc			;6386
	pop hl			;6387
	ld de,00010h		;6388   ; 16 columnas mas alla, los bytes
	add hl,de			;638b   ; HL 16 mas alla
	pop de			;638c
vuelca_byte:		; un byte en hexadecimal
	push bc			;638d
	push de			;638e
	exx			;638f
	pop de			;6390   ; DE' = la direccion
	ld a,(de)			;6391   ; el byte
	exx			;6392
	inc de			;6393   ; la columna siguiente
	call hex_pinta		;6394
	ld bc,00018h		;6397   ; 0x18 a la derecha
	add hl,bc			;639a
	pop bc			;639b
	djnz vuelca_byte		;639c   ; los 8
	pop hl			;639e
	push bc			;639f   ; la fila siguiente, 0x100 mas abajo
	ld bc,00100h		;63a0
	add hl,bc			;63a3   ; HL + 0x100: una fila mas abajo
	pop bc			;63a4
	dec c			;63a5
	jr nz,vuelca_fila		;63a6   ; las 16 filas
	ret			;63a8
vuelca_variables:		; 8 filas de 8 variables del guion desde DE (0x66B1)
	push de			;63a9   ; la cabecera
	ld de,00500h		;63aa   ; en la fila 5
	ld hl,06445h		;63ad
	call pinta_texto		;63b0
	ld hl,00028h		;63b3   ; borra el recuadro
	ld bc,000a0h		;63b6   ; 0xA0 lineas
	ld a,000h		;63b9   ; color 0
	call 0cdc0h		;63bb   ; -> f04 vdp_rellena2
	call 0cd97h		;63be   ; -> f04 vdp_estado | espera al VDP
	ld hl,00700h		;63c1   ; la primera fila en 0x0700
	ld c,008h		;63c4   ; 8 filas
	pop de			;63c6
variables_fila:		; el numero de la variable y 8 valores
	push hl			;63c7
	ld b,008h		;63c8   ; 8 variables por fila
	ld a,d			;63ca
	call hex_pinta0		;63cb   ; el numero en hexadecimal
	ld a,010h		;63ce
	call 04173h		;63d0   ; -> f05 suma_hl_a
	ld a,e			;63d3
	call hex_pinta0		;63d4   ; la segunda mitad
	ld a,010h		;63d7
	call 04173h		;63d9   ; -> f05 suma_hl_a
	ld a,03ah		;63dc   ; ':' detras
	ld (06443h),a		;63de   ; en 0x6443
	push de			;63e1
	push hl			;63e2
	ex de,hl			;63e3
	ld hl,06443h		;63e4   ; pinta "XX:"
	push bc			;63e7
	call pinta_texto		;63e8
	pop bc			;63eb
	pop hl			;63ec
	ld de,00010h		;63ed   ; los valores, 16 mas alla
	add hl,de			;63f0
	pop de			;63f1
variables_valor:		; un valor (0x66B1) en hexadecimal
	push bc			;63f2
	push de			;63f3
	exx			;63f4
	pop de			;63f5   ; DE' = la variable
	call lee_variable		;63f6   ; el valor de la variable
	exx			;63f9
	inc de			;63fa   ; la variable siguiente
	call hex_pinta		;63fb
	ld bc,00018h		;63fe   ; 0x18 a la derecha
	add hl,bc			;6401
	pop bc			;6402
	djnz variables_valor		;6403   ; las 8
	pop hl			;6405
	push bc			;6406   ; la fila siguiente
	ld bc,00100h		;6407
	add hl,bc			;640a   ; una fila mas abajo
	pop bc			;640b
	dec c			;640c
	jr nz,variables_fila		;640d   ; las 8 filas
	ret			;640f
hex_a_texto:		; A en dos letras hexadecimales en (HL)
	or a			;6410
	push bc			;6411
	call byte_hex		;6412   ; 0x665D
	ld (hl),b			;6415   ; la letra alta...
	inc hl			;6416
	ld (hl),c			;6417   ; ...y la baja
	inc hl			;6418
	pop bc			;6419
	ret			;641a

; ----------------------------------------------------------------------
; DATOS suelto_641B: nadie lo lee ni lo apunta (16 bytes)
;   0x641b..0x642b  (16 bytes)
DATA_suelto_641B:
	defb 032h,043h,064h,0d5h,0e5h,0ebh,021h,043h,064h,0c5h,0cdh,066h,064h,0c1h,0e1h,0c9h	; 641b  2Cd...!Cd..fd...

; ======================================================================
; CODIGO 0x642b..0x6442  (23 bytes)
; ======================================================================


hex_pinta0:		; igual que 0x642C con el OR A de delante
	or a			;642b
hex_pinta:		; A en hexadecimal en la posicion DE de la pantalla
	push bc			;642c
	call byte_hex		;642d   ; las dos letras
	push de			;6430
	ex de,hl			;6431
	ld hl,06442h		;6432   ; las dos letras en 0x6442
	ld (hl),b			;6435
	inc hl			;6436
	ld (hl),c			;6437
	dec hl			;6438   ; HL = 0x6442
	push de			;6439
	call pinta_texto		;643a   ; pintadas
	pop de			;643d
	ex de,hl			;643e
	pop de			;643f
	pop bc			;6440
	ret			;6441   ; vuelve con HL = la posicion de la pantalla

; ----------------------------------------------------------------------
; DATOS leido_6442: lo nombran f44@6432 (1 bytes)
;   0x6442..0x6443  (1 bytes)
DATA_leido_6442:
	defb 000h	; 6442

; ----------------------------------------------------------------------
; DATOS leido_6443: lo nombran f44@6379, f44@637F, f44@63DE, f44@63E4 (2
;   bytes)
;   0x6443..0x6445  (2 bytes)
DATA_leido_6443:
	defb 000h,000h	; 6443

; ----------------------------------------------------------------------
; DATOS leido_6445: lo nombran f44@6348, f44@63AD (30 bytes)
;   0x6445..0x6463  (30 bytes)
DATA_leido_6445:
	defb 058h,058h,058h,058h,03ah,020h,02bh,030h,020h,02bh,031h,020h,02bh,032h,020h,02bh	; 6445  XXXX: +0 +1 +2 +
	defb 033h,020h,02bh,034h,020h,02bh,035h,020h,02bh,036h,020h,02bh,037h,000h	; 6455  3 +4 +5 +6 +7.

; ======================================================================
; CODIGO 0x6463..0x658b  (296 bytes)
; ======================================================================


letrero:		; el texto HL en la fila 3
	ld de,00300h		;6463   ; fila 3
pinta_texto:		; el texto ASCII de (HL) hasta 0 en la posicion DE (fila D, columna E), con la fuente kanji (0xC622)
	call 0cd97h		;6466   ; -> f04 vdp_estado | espera al VDP
	call posicion_pantalla		;6469
	ld a,00fh		;646c   ; color 0x0F
	ld (0db7bh),a		;646e
	ld c,0ffh		;6471
texto_letras:		; pinta letras ASCII de (HL) hasta un 0 (0xC622 con el color de 0xDB7B), avanzando DE
	ld a,(hl)			;6473
	inc hl			;6474
	and a			;6475   ; 0: fin
	ret z			;6476
	push hl			;6477
	call ascii_sjis_dep		;6478   ; la letra ASCII a Shift-JIS (0x64A8)
	push bc			;647b
	ld a,(0db7bh)		;647c   ; el color de 0xDB7B
	ld c,a			;647f
	call 0c622h		;6480   ; -> f04 L_C622 | pinta la letra
	pop bc			;6483
	pop hl			;6484
	ld a,d			;6485   ; 8 pixeles a la derecha; al dar la vuelta, 8 abajo
	add a,008h		;6486
	ld d,a			;6488
	jr nz,texto_letras		;6489   ; sin dar la vuelta: siguiente letra
	ld a,e			;648b
	add a,008h		;648c
	ld e,a			;648e   ; 8 lineas mas abajo
	jr texto_letras		;648f
posicion_pantalla:		; DE (VRAM) -> fila y columna para 0xC622
	push hl			;6491
	ex de,hl			;6492
	ld de,00100h		;6493   ; fila = DE / 0x100
	ld b,000h		;6496
posicion_divide:		; B = DE / 0x100, L = el resto
	inc b			;6498   ; cuantas veces cabe 0x100
	and a			;6499
	sbc hl,de		;649a
	jr nc,posicion_divide		;649c   ; cabe otra vez
	add hl,de			;649e   ; HL = el resto
	dec b			;649f
	ld a,b			;64a0   ; la columna en pixeles: B * 8
	add a,a			;64a1
	add a,a			;64a2
	add a,a			;64a3
	ld e,a			;64a4
	ld d,l			;64a5   ; D = el resto
	pop hl			;64a6
	ret			;64a7
ascii_sjis_dep:		; HL = el codigo Shift-JIS de la letra A (signos sueltos, cifras y letras)
	cp 020h		;64a8   ; espacio, corchetes, dos puntos, interrogacion, asterisco, subrayado, mas, parentesis
	ld hl,08140h		;64aa   ; espacio: 0x8140
	ret z			;64ad
	cp 05bh		;64ae   ; '[' y ']'
	ld hl,0816dh		;64b0   ; '[' = 0x816D
	ret z			;64b3
	cp 05dh		;64b4
	ld hl,0816eh		;64b6   ; ']' = 0x816E
	ret z			;64b9
	cp 03ah		;64ba   ; ':' y '?'
	ld hl,08146h		;64bc   ; ':' = 0x8146
	ret z			;64bf
	cp 03fh		;64c0
	ld hl,08148h		;64c2   ; '?' = 0x8148
	ret z			;64c5
	cp 02ah		;64c6   ; '*' y '_'
	ld hl,08196h		;64c8   ; '*' = 0x8196
	ret z			;64cb
	cp 05fh		;64cc
	ld hl,08151h		;64ce   ; '_' = 0x8151
	ret z			;64d1
	cp 02bh		;64d2   ; '+'
	ld hl,0817bh		;64d4   ; '+' = 0x817B
	ret z			;64d7
	cp 028h		;64d8   ; '(' y ')'
	ld hl,08169h		;64da   ; '(' = 0x8169
	ret z			;64dd
	cp 029h		;64de
	ld hl,0816ah		;64e0   ; ')' = 0x816A
	ret z			;64e3
	cp 061h		;64e4   ; cifras y letras: 0x824F + (A - 0x30), saltando 0x60
	jr c,ascii_sjis_resta		;64e6
	inc a			;64e8   ; minusculas: una mas
ascii_sjis_resta:		; HL = 0x824F + A - 0x30
	sub 030h		;64e9   ; la cifra o la letra
	ld c,a			;64eb
	ld b,000h		;64ec   ; BC = A - 0x30
	ld hl,0824fh		;64ee   ; + el 0 de Shift-JIS
	add hl,bc			;64f1   ; HL = el codigo
	ret			;64f2
sale_dep:		; "CLOSE MODE" con Y: vuelve (ret)
	ret			;64f3   ; fin del depurador
pide_2cifras:		; "INPUT" y dos cifras hexadecimales: A
	ld de,00100h		;64f4   ; el letrero
	ld hl,0658bh		;64f7
	call pinta_texto		;64fa   ; "INPUT" en la fila 1
	ld de,06595h		;64fd   ; las cifras en 0x6595
lee_2cifras:		; dos teclas en (DE) y su valor (0x6680)
	call tecla_dep		;6500   ; primera cifra
	ld (de),a			;6503   ; a 0x6595
	inc de			;6504
	call tecla_dep		;6505   ; segunda
	ld (de),a			;6508   ; a 0x6596
	dec de			;6509
	ex de,hl			;650a
	ld b,(hl)			;650b   ; B = primera, C = segunda
	inc hl			;650c
	ld c,(hl)			;650d
	inc hl			;650e
	ex de,hl			;650f
	call hex_valor		;6510   ; A = su valor
	ret			;6513
pide_4cifras:		; "INPUT" y cuatro cifras: BC
	ld de,00400h		;6514   ; el letrero
	ld hl,0658bh		;6517
	call pinta_texto		;651a   ; "INPUT" en la fila 4
	ld de,00478h		;651d   ; cada cifra se pinta al pulsarla
	call tecla_dep		;6520
	ld hl,06595h		;6523   ; en el letrero (0x6595)
	ld (hl),a			;6526
	push de			;6527
	call pinta_texto		;6528   ; la primera
	pop de			;652b
	ld hl,00008h		;652c
	add hl,de			;652f
	ex de,hl			;6530   ; DE + 8: la columna siguiente
	call tecla_dep		;6531
	ld hl,06597h		;6534   ; 0x6597
	ld (hl),a			;6537
	push de			;6538
	call pinta_texto		;6539   ; la segunda
	pop de			;653c
	ld hl,00008h		;653d
	add hl,de			;6540
	ex de,hl			;6541   ; la columna siguiente
	call tecla_dep		;6542
	ld hl,06599h		;6545   ; 0x6599
	ld (hl),a			;6548
	push de			;6549
	call pinta_texto		;654a   ; la tercera
	pop de			;654d
	ld hl,00008h		;654e
	add hl,de			;6551
	ex de,hl			;6552   ; la columna siguiente
	call tecla_dep		;6553
	ld hl,0659bh		;6556   ; 0x659B
	ld (hl),a			;6559
	push de			;655a
	call pinta_texto		;655b   ; la cuarta
	pop de			;655e
	ld hl,06591h		;655f   ; las 4 juntas en 0x6591
	ld a,(06595h)		;6562   ; la primera
	ld (hl),a			;6565
	inc hl			;6566
	ld a,(06597h)		;6567   ; la segunda
	ld (hl),a			;656a
	inc hl			;656b
	ld a,(06599h)		;656c   ; la tercera
	ld (hl),a			;656f
	inc hl			;6570
	ld a,(0659bh)		;6571   ; la cuarta
	ld (hl),a			;6574
	dec hl			;6575
	dec hl			;6576
	dec hl			;6577
	ld b,(hl)			;6578   ; B y C desde las cifras
	inc hl			;6579
	ld c,(hl)			;657a
	inc hl			;657b
	call hex_valor		;657c   ; A = el byte alto
	push af			;657f
	ld b,(hl)			;6580   ; las dos de abajo
	inc hl			;6581
	ld c,(hl)			;6582
	inc hl			;6583
	ex de,hl			;6584
	call hex_valor		;6585   ; A = el byte bajo
	pop bc			;6588   ; B = el alto
	ld c,a			;6589   ; BC = el valor
	ret			;658a

; ----------------------------------------------------------------------
; DATOS leido_658B: lo nombran f44@64F7, f44@6517 (6 bytes)
;   0x658b..0x6591  (6 bytes)
DATA_leido_658B:
	defb 049h,04eh,050h,055h,054h,000h	; 658b

; ----------------------------------------------------------------------
; DATOS leido_6591: lo nombran f44@655F (4 bytes)
;   0x6591..0x6595  (4 bytes)
DATA_leido_6591:
	defb 000h,000h,000h,000h	; 6591

; ----------------------------------------------------------------------
; DATOS leido_6595: lo nombran f44@64FD, f44@6523, f44@6562 (2 bytes)
;   0x6595..0x6597  (2 bytes)
DATA_leido_6595:
	defb 000h,000h	; 6595

; ----------------------------------------------------------------------
; DATOS leido_6597: lo nombran f44@6534, f44@6567 (2 bytes)
;   0x6597..0x6599  (2 bytes)
DATA_leido_6597:
	defb 000h,000h	; 6597

; ----------------------------------------------------------------------
; DATOS leido_6599: lo nombran f44@6545, f44@656C (2 bytes)
;   0x6599..0x659b  (2 bytes)
DATA_leido_6599:
	defb 000h,000h	; 6599

; ----------------------------------------------------------------------
; DATOS leido_659B: lo nombran f44@6556, f44@6571 (2 bytes)
;   0x659b..0x659d  (2 bytes)
DATA_leido_659B:
	defb 000h,000h	; 659b

; ======================================================================
; CODIGO 0x659d..0x65bf  (34 bytes)
; ======================================================================


tecla_dep:		; espera a que se pulse una tecla y a que se suelte (0x669E)
	push hl			;659d   ; guarda HL, DE, BC
	push de			;659e
	push bc			;659f
	di			;65a0   ; sin interrupciones
tecla_espera:		; hasta que haya tecla
	call tecla_o_fuera		;65a1   ; hasta que haya tecla
	or a			;65a4
	jr z,tecla_espera		;65a5   ; ninguna: otra vez
	push af			;65a7   ; guarda la tecla
tecla_suelta:		; hasta que no haya ninguna
	call tecla_o_fuera		;65a8   ; hasta que se suelte
	or a			;65ab
	jr nz,tecla_suelta		;65ac   ; sigue pulsada
	pop af			;65ae   ; A = la tecla
	pop bc			;65af
	pop de			;65b0
	pop hl			;65b1
	ret			;65b2
linea_estado:		; STP, CMP, SNP y ECM0-3 en hexadecimal en la fila 0
	call estado_valores		;65b3   ; los valores
	ld hl,065bfh		;65b6
	ld de,00000h		;65b9   ; en la fila 0
	jp pinta_texto		;65bc

; ----------------------------------------------------------------------
; DATOS leido_65BF: lo nombran f44@65B6 (6 bytes)
;   0x65bf..0x65c5  (6 bytes)
DATA_leido_65BF:
	defb 020h,020h,053h,054h,050h,05bh	; 65bf

; ----------------------------------------------------------------------
; DATOS leido_65C5: lo nombran f44@6619 (10 bytes)
;   0x65c5..0x65cf  (10 bytes)
DATA_leido_65C5:
	defb 05fh,05fh,05fh,05fh,05dh,020h,043h,04dh,050h,05bh	; 65c5  ____] CMP[

; ----------------------------------------------------------------------
; DATOS leido_65CF: lo nombran f44@6623 (10 bytes)
;   0x65cf..0x65d9  (10 bytes)
DATA_leido_65CF:
	defb 05fh,05fh,05fh,05fh,05dh,020h,053h,04eh,050h,05bh	; 65cf  ____] SNP[

; ----------------------------------------------------------------------
; DATOS leido_65D9: lo nombran f44@660F (11 bytes)
;   0x65d9..0x65e4  (11 bytes)
DATA_leido_65D9:
	defb 05fh,05fh,05fh,05fh,05dh,020h,045h,043h,04dh,030h,05bh	; 65d9  ____] ECM0[

; ----------------------------------------------------------------------
; DATOS leido_65E4: lo nombran f44@662D (11 bytes)
;   0x65e4..0x65ef  (11 bytes)
DATA_leido_65E4:
	defb 05fh,05fh,05fh,05fh,05dh,020h,045h,043h,04dh,031h,05bh	; 65e4  ____] ECM1[

; ----------------------------------------------------------------------
; DATOS leido_65EF: lo nombran f44@6637 (11 bytes)
;   0x65ef..0x65fa  (11 bytes)
DATA_leido_65EF:
	defb 05fh,05fh,05fh,05fh,05dh,020h,045h,043h,04dh,032h,05bh	; 65ef  ____] ECM2[

; ----------------------------------------------------------------------
; DATOS leido_65FA: lo nombran f44@6641 (11 bytes)
;   0x65fa..0x6605  (11 bytes)
DATA_leido_65FA:
	defb 05fh,05fh,05fh,05fh,05dh,020h,045h,043h,04dh,033h,05bh	; 65fa  ____] ECM3[

; ----------------------------------------------------------------------
; DATOS leido_6605: lo nombran f44@664B (6 bytes)
;   0x6605..0x660b  (6 bytes)
DATA_leido_6605:
	defb 05fh,05fh,05fh,05fh,05dh,000h	; 6605

; ======================================================================
; CODIGO 0x660b..0x670b  (256 bytes)
; ======================================================================


estado_valores:		; 0xB538, 0xB528, 0xB516, 0xB552, 0xB555, 0xB558 y 0xB55B en su sitio del texto
	ld bc,(0b538h)		;660b   ; STP = 0xB538
	ld hl,065d9h		;660f
	call palabra_hex		;6612
	ld bc,(0b528h)		;6615   ; CMP = 0xB528
	ld hl,065c5h		;6619
	call palabra_hex		;661c
	ld bc,(0b516h)		;661f   ; 0xB516, en 0x65CF
	ld hl,065cfh		;6623
	call palabra_hex		;6626
	ld bc,(0b552h)		;6629   ; SNP = 0xB552
	ld hl,065e4h		;662d
	call palabra_hex		;6630
	ld bc,(0b555h)		;6633   ; ECM0-3 = 0xB555, 0xB558, 0xB55B
	ld hl,065efh		;6637
	call palabra_hex		;663a
	ld bc,(0b558h)		;663d   ; ECM1
	ld hl,065fah		;6641   ; en 0x65FA
	call palabra_hex		;6644
	ld bc,(0b55bh)		;6647   ; ECM2
	ld hl,06605h		;664b   ; en 0x6605
	call palabra_hex		;664e
	ret			;6651
palabra_hex:		; BC en cuatro letras hexadecimales en (HL)
	or a			;6652
	ld a,b			;6653   ; B
	call hex_a_texto		;6654
	ld a,c			;6657   ; C
	or a			;6658
	call hex_a_texto		;6659
	ret			;665c
byte_hex:		; BC = las dos letras hexadecimales de A (con CF: "**")
	ld bc,02a2ah		;665d   ; "**"
	ret c			;6660   ; CF: "**"
	ld c,a			;6661
	and 0f0h		;6662   ; la cifra alta
	rrca			;6664
	rrca			;6665
	rrca			;6666
	rrca			;6667
	call cifra_hex		;6668
	ld b,a			;666b   ; B = la letra alta
	ld a,c			;666c
	and 00fh		;666d
	call cifra_hex		;666f
	ld c,a			;6672   ; C = la baja
	ret			;6673
cifra_hex:		; A (0-15) -> '0'-'9' o 'A'-'F'
	cp 00ah		;6674   ; 0-9
	jr nc,cifra_hex_letra		;6676
	add a,030h		;6678
	ret			;667a   ; '0'-'9'
cifra_hex_letra:		; 10-15 -> 'A'-'F'
	sub 00ah		;667b   ; 'A' + A - 10
	add a,041h		;667d
	ret			;667f
hex_valor:		; B y C (letras) -> A; CF si no son hexadecimales
	ld a,b			;6680
	call letra_valor		;6681   ; la alta
	ret c			;6684
	add a,a			;6685   ; por 16
	add a,a			;6686
	add a,a			;6687
	add a,a			;6688
	ld b,a			;6689   ; en el nibble alto
	ld a,c			;668a
	call letra_valor		;668b   ; la baja
	ret c			;668e
	or b			;668f   ; A = alta * 16 + baja
	ret			;6690
letra_valor:		; una letra hexadecimal -> 0-15; CF si no lo es
	cp 03ah		;6691   ; '0'-'9'
	jr nc,letra_valor2		;6693
	sub 030h		;6695   ; '0'-'9'
	ret			;6697
letra_valor2:		; 'A'-'F' -> 10-15; CF si no
	sub 037h		;6698   ; 'A' = 0x41 - 0x37 = 10
	cp 010h		;669a   ; CF = 1 si es mayor que 15
	ccf			;669c
	ret			;669d
tecla_o_fuera:		; el puerto 0x09 bit 7 = 0 (una tecla del equipo de desarrollo?) vuelve al menu; si no, el teclado (0xC170, 0xC149)
	in a,(009h)		;669e   ; puerto 0x09
	bit 7,a		;66a0
	jr z,vuelta_menu		;66a2
	call 0c170h		;66a4   ; -> f04 teclado_lee | lee el teclado
	jp 0c149h		;66a7   ; -> f04 tecla_pulsada
vuelta_menu:		; la pila de 0x611B y al menu
	ld sp,(0611bh)		;66aa   ; la pila del menu
	jp menu		;66ae
lee_variable:		; A = la variable DE del guion (0x53A9); CF si no existe (D entre 0x11 y 0xFC)
	push hl			;66b1
	push de			;66b2
	push bc			;66b3
	ld a,d			;66b4   ; las 0xFDxx valen
	cp 0fdh		;66b5
	jr z,lee_variable_si		;66b7   ; 0xFDxx: valen
	cp 011h		;66b9
	jr nc,no_variable		;66bb   ; 0x11-0xFC: no existen
lee_variable_si:		; A = el valor (CF = 0)
	call 053a9h		;66bd   ; -> f05 lee_variable
	or a			;66c0   ; CF = 0
sale_variable:		; BC, DE y HL como estaban
	pop bc			;66c1   ; saca BC, DE, HL
	pop de			;66c2
	pop hl			;66c3
	ret			;66c4
no_variable:		; CF = 1: no existe
	scf			;66c5   ; CF = 1
	jr sale_variable		;66c6
pon_variable:		; la variable DE = A (0x5446)
	push hl			;66c8
	push de			;66c9
	push bc			;66ca
	call 05446h		;66cb   ; -> f05 pon_variable | 0x5446
	or a			;66ce   ; CF = 0
	jr sale_variable		;66cf
lista_8:		; 8 ordenes mas
	ld b,008h		;66d1   ; 8
	jr lista_una		;66d3
lista_ordenes:		; 17 ordenes del guion desde HL (0x670C), y despues con las flechas
	ld b,011h		;66d5   ; 17
lista_una:		; una orden y borra el resto de la ventana
	push bc			;66d7
	call lista_orden		;66d8   ; la orden
	push hl			;66db
	call borra_ventana		;66dc
	pop hl			;66df
	pop bc			;66e0
	djnz lista_una		;66e1   ; las B
lista_teclas:		; arriba sale; derecha 8 mas; abajo una mas
	ld a,008h		;66e3   ; fila 8 del teclado
	call 00141h		;66e5   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;66e8   ; bit 5 de la fila 8 = arriba (a 0 si esta pulsada): fuera
	ret z			;66ea
	bit 7,a		;66eb   ; bit 7 = derecha: 8 mas
	jr z,lista_8		;66ed
	bit 6,a		;66ef   ; bit 6 = abajo: si no esta pulsada, otra vuelta
	jr nz,lista_teclas		;66f1
	call lista_orden		;66f3   ; una orden mas
	push hl			;66f6
	call borra_ventana		;66f7
	pop hl			;66fa
	jr lista_teclas		;66fb
borra_ventana:		; el recuadro de 0x30,0x38 de 0xA0
	ld hl,00038h		;66fd   ; 0xCDFF
	ld de,00030h		;6700   ; de (0x30, 0x38)...
	ld bc,000a0h		;6703   ; ...0xA0 lineas
	ld a,000h		;6706
	jp 0cdffh		;6708   ; -> f04 vdp_copia_c

; ----------------------------------------------------------------------
; DATOS leido_670B: lo nombran f44@670D, f44@6716, f44@67B2 (1 bytes)
;   0x670b..0x670c  (1 bytes)
DATA_leido_670B:
	defb 000h	; 670b

; ======================================================================
; CODIGO 0x670c..0x67c5  (185 bytes)
; ======================================================================


lista_orden:		; pinta la orden de (HL) (0x671E); si no era orden, salta palabras hasta la siguiente (0x67BC)
	xor a			;670c   ; 0x670B = 0: era orden
	ld (0670bh),a		;670d
	ld de,01900h		;6710   ; en la fila 0x19
	call pinta_orden		;6713
	ld a,(0670bh)		;6716   ; 0x670B = 1: no era orden
	or a			;6719
	ret z			;671a
	jp salta_texto		;671b
pinta_orden:		; direccion, 0xB50D y el nombre de la orden (tabla de 0x6803) con sus parametros
	push hl			;671e   ; la direccion
	ld b,h			;671f
	ld c,l			;6720
	ld hl,067d7h		;6721   ; en el texto de 0x67D7
	call palabra_hex		;6724
	ld hl,067d5h		;6727   ; 0xB50D
	ld a,(0b50dh)		;672a
	call hex_a_texto		;672d   ; en 0x67D5
	ld hl,067d7h		;6730
	call pinta_texto		;6733   ; pintado
	pop hl			;6736
	ld a,(hl)			;6737   ; la palabra: 0xFFxx es orden
	ex af,af'			;6738   ; A' = el byte bajo
	inc hl			;6739
	ld a,(hl)			;673a
	inc a			;673b   ; alto = 0xFF?
	inc hl			;673c
	push hl			;673d
	jp nz,no_es_orden		;673e   ; no: texto
	ex af,af'			;6741   ; su nombre (0x84 o mas: el ultimo)
	ld hl,06803h		;6742
	cp 084h		;6745
	jr c,L_674B		;6747
	ld a,084h		;6749   ; 0x84 o mas: el nombre de la 0x84
L_674B:
	call 0414dh		;674b   ; -> f05 tabla_palabra
	ld a,(hl)			;674e   ; cuantas palabras lleva
	and 007h		;674f
	ld b,a			;6751   ; B = palabras de la orden + 1
	inc hl			;6752   ; HL = el nombre
pinta_nombre:		; el nombre en la columna de 0xB50E
	push bc			;6753
	ld de,01930h		;6754   ; sangrado segun 0xB50E
	push hl			;6757
	ld a,(0b50eh)		;6758
	add a,a			;675b
	add a,a			;675c
	ld h,000h		;675d
	ld l,a			;675f
	add hl,de			;6760   ; la columna
	ex de,hl			;6761
	pop hl			;6762
	push de			;6763
	call pinta_texto		;6764   ; el nombre
	pop de			;6767
	pop bc			;6768
	dec b			;6769   ; sin parametros: fin
	pop hl			;676a
	ret z			;676b
	push hl			;676c
	ld hl,00058h		;676d   ; 0x58 mas a la derecha, los parametros
	add hl,de			;6770
	ex de,hl			;6771
	pop hl			;6772
pinta_parametro:		; una palabra en hexadecimal; 0xFFxx acaba
	push bc			;6773
	push de			;6774
	ld c,(hl)			;6775   ; la palabra
	inc hl			;6776
	ld b,(hl)			;6777   ; B = byte alto
	dec hl			;6778
	ld a,b			;6779   ; 0xFFxx: fin
	inc a			;677a
	jp z,041c9h		;677b   ; -> f05 sale_dos
	inc hl			;677e   ; la palabra siguiente
	inc hl			;677f
	push hl			;6780
	ld hl,067d7h		;6781   ; en hexadecimal
	call palabra_hex		;6784
	pop hl			;6787
	pop de			;6788
	push hl			;6789
	push de			;678a
	ld hl,067d7h		;678b   ; pintada
	call pinta_texto		;678e
	pop de			;6791
	ld hl,00028h		;6792   ; 0x28 mas alla
	add hl,de			;6795   ; DE + 0x28: la columna siguiente
	ex de,hl			;6796
	pop hl			;6797
	pop bc			;6798
	push hl			;6799
	push bc			;679a
	ld a,e			;679b   ; fin de la ventana: se borra y vuelve arriba
	and a			;679c
	jr nz,pinta_parametro2		;679d   ; cabe: sigue
	push de			;679f
	call borra_ventana		;67a0
	pop de			;67a3
	ld e,088h		;67a4   ; arriba: E = 0x88, D - 1
	dec d			;67a6
pinta_parametro2:		; el siguiente
	pop bc			;67a7   ; B parametros
	pop hl			;67a8
	djnz pinta_parametro		;67a9
	ret			;67ab
no_es_orden:		; "*STRING": el texto de 11 palabras
	pop hl			;67ac
	dec hl			;67ad   ; HL = la palabra
	dec hl			;67ae
	push hl			;67af
	ld a,001h		;67b0   ; 0x670B = 1
	ld (0670bh),a		;67b2
	ld b,00bh		;67b5   ; B = 11 palabras
	ld hl,067c5h		;67b7   ; el nombre "*STRING"
	jr pinta_nombre		;67ba
salta_texto:		; hasta la palabra 0xFFxx
	inc hl			;67bc
	ld a,(hl)			;67bd   ; byte alto 0xFF?
	inc hl			;67be
	inc a			;67bf
	jr nz,salta_texto		;67c0   ; no: la siguiente
	dec hl			;67c2
	dec hl			;67c3   ; HL = esa palabra
	ret			;67c4

; ----------------------------------------------------------------------
; DATOS leido_67C5: lo nombran f44@67B7 (16 bytes)
;   0x67c5..0x67d5  (16 bytes)
DATA_leido_67C5:
	defb 02ah,053h,054h,052h,049h,04eh,047h,000h,02ah,02ah,02ah,02ah,02ah,02ah,02ah,000h	; 67c5  *STRING.*******.

; ----------------------------------------------------------------------
; DATOS leido_67D5: lo nombran f44@6727 (2 bytes)
;   0x67d5..0x67d7  (2 bytes)
DATA_leido_67D5:
	defb 000h,000h	; 67d5

; ----------------------------------------------------------------------
; DATOS leido_67D7: lo nombran f44@6721, f44@6730, f44@6781, f44@678B (44
;   bytes)
;   0x67d7..0x6803  (44 bytes)
DATA_leido_67D7:
	defb 000h,000h,000h,000h,03ah,000h,011h,006h,084h,0ebh,0e5h,0c5h,0cdh,0ech,067h,0c1h	; 67d7  ....:.........g.
	defb 0e1h,0c8h,010h,0f6h,0c9h,0e5h,011h,003h,068h,068h,026h,000h,029h,019h,05eh,023h	; 67e7  ........hh&.).^#
	defb 056h,0e1h,013h,01ah,0beh,0c0h,0b7h,0c8h,023h,013h,018h,0f7h	; 67f7  V.......#...

; ----------------------------------------------------------------------
; DATOS leido_6803: lo nombran f44@6742 (264 bytes)
;   0x6803..0x690b  (264 bytes)
DATA_leido_6803:
	defb 00eh,069h,013h,069h,00bh,069h,00bh,069h,00bh,069h,01dh,069h,027h,069h,030h,069h	; 6803  .i.i.i.i.i.i'i0i
	defb 03eh,069h,048h,069h,04ch,069h,056h,069h,00bh,069h,00bh,069h,00bh,069h,05fh,069h	; 6813  >iHiLiVi.i.i.i_i
	defb 069h,069h,072h,069h,080h,069h,08ah,069h,091h,069h,00bh,069h,00bh,069h,00bh,069h	; 6823  iiri.i.i.i.i.i.i
	defb 00bh,069h,00bh,069h,00bh,069h,00bh,069h,00bh,069h,09bh,069h,0a2h,069h,0aah,069h	; 6833  .i.i.i.i.i.i.i.i
	defb 0b0h,069h,0b6h,069h,0bch,069h,0c2h,069h,00bh,069h,0cah,069h,0d2h,069h,00bh,069h	; 6843  .i.i.i.i.i.i.i.i
	defb 00bh,069h,00bh,069h,00bh,069h,0d9h,069h,0e2h,069h,0ebh,069h,0f1h,069h,0fah,069h	; 6853  .i.i.i.i.i.i.i.i
	defb 003h,06ah,00ch,06ah,015h,06ah,01fh,06ah,026h,06ah,02ch,06ah,036h,06ah,03bh,06ah	; 6863  .j.j.j.j&j,j6j.j
	defb 043h,06ah,04ch,06ah,053h,06ah,05ah,06ah,064h,06ah,00bh,069h,00bh,069h,00bh,069h	; 6873  CjLjSjZjdj.i.i.i
	defb 00bh,069h,00bh,069h,00bh,069h,00bh,069h,069h,06ah,072h,06ah,07bh,06ah,084h,06ah	; 6883  .i.i.i.iijrj{j.j
	defb 00bh,069h,00bh,069h,00bh,069h,00bh,069h,00bh,069h,00bh,069h,08dh,06ah,093h,06ah	; 6893  .i.i.i.i.i.i.j.j
	defb 099h,06ah,0a1h,06ah,0a6h,06ah,00bh,069h,00bh,069h,00bh,069h,00bh,069h,0adh,06ah	; 68a3  .j.j.j.i.i.i.i.j
	defb 0b3h,06ah,0bch,06ah,0c4h,06ah,0cdh,06ah,0d7h,06ah,0ddh,06ah,0e2h,06ah,0e9h,06ah	; 68b3  .j.j.j.j.j.j.j.j
	defb 0f2h,06ah,0fbh,06ah,001h,06bh,009h,06bh,00fh,06bh,019h,06bh,024h,06bh,028h,06bh	; 68c3  .j.j.k.k.k.k$k(k
	defb 02eh,06bh,033h,06bh,038h,06bh,040h,06bh,04ah,06bh,054h,06bh,05eh,06bh,068h,06bh	; 68d3  .k3k8k@kJkTk^khk
	defb 072h,06bh,07eh,06bh,08ah,06bh,096h,06bh,0a1h,06bh,0aeh,06bh,0b5h,06bh,0c6h,06bh	; 68e3  rk~k.k.k.k.k.k.k
	defb 0d5h,06bh,0dbh,06bh,0e6h,06bh,0edh,06bh,0f7h,06bh,0fdh,06bh,00ah,06ch,012h,06ch	; 68f3  .k.k.k.k.k.k.l.l
	defb 01ch,06ch,00bh,069h,026h,06ch,00bh,069h	; 6903  .l.i&l.i

; ----------------------------------------------------------------------
; DATOS nombres_ordenes: 95 nombres de las ordenes del guion: un byte (cuantas
;   palabras) y el nombre acabado en 0 (805 bytes)
;   0x690b..0x6c30  (805 bytes)
DATA_nombres_ordenes:
	defb 001h,02ah,000h,001h,065h,06eh,064h,000h,001h,074h,065h,072h,06dh,05fh,065h,06eh	; 690b  .*..end..term_en
	defb 064h,000h,001h,073h,065h,074h,05fh,073h,062h,06ch,06bh,000h,001h,073h,065h,074h	; 691b  d..set_sblk..set
	defb 05fh,072h,06eh,064h,000h,002h,073h,065h,074h,05fh,072h,06eh,064h,05fh,074h,069h	; 692b  _rnd..set_rnd_ti
	defb 06dh,073h,000h,002h,073h,065h,074h,05fh,074h,069h,06dh,073h,000h,001h,069h,066h	; 693b  ms..set_tims..if
	defb 000h,003h,073h,065h,074h,05fh,070h,072h,06dh,073h,000h,002h,069h,066h,06bh,065h	; 694b  ..set_prms..ifke
	defb 079h,063h,073h,000h,001h,073h,062h,06ch,06bh,05fh,065h,06eh,064h,000h,001h,072h	; 695b  ycs..sblk_end..r
	defb 06eh,064h,05fh,065h,06eh,064h,000h,001h,072h,06eh,064h,05fh,074h,069h,06dh,073h	; 696b  nd_end..rnd_tims
	defb 05fh,065h,06eh,064h,000h,001h,074h,069h,06dh,073h,05fh,065h,06eh,064h,000h,001h	; 697b  _end..tims_end..
	defb 069h,066h,065h,06eh,064h,000h,001h,070h,072h,06dh,073h,05fh,065h,06eh,064h,000h	; 698b  ifend..prms_end.
	defb 001h,063h,06ch,06fh,073h,065h,000h,001h,06dh,061h,072h,06bh,065h,072h,000h,001h	; 699b  .close..marker..
	defb 074h,065h,072h,06dh,000h,001h,074h,069h,06dh,073h,000h,001h,074h,068h,065h,06eh	; 69ab  term..tims..then
	defb 000h,001h,065h,06ch,073h,065h,000h,008h,073h,064h,05fh,072h,065h,067h,000h,001h	; 69bb  ..else..sd_reg..
	defb 074h,065h,072h,06dh,06eh,06ch,000h,001h,063h,06fh,06ch,06fh,06eh,000h,001h,063h	; 69cb  termnl..colon..c
	defb 06eh,073h,05fh,065h,06eh,064h,000h,001h,06eh,065h,077h,05fh,070h,06fh,073h,000h	; 69db  ns_end..new_pos.
	defb 001h,063h,067h,072h,032h,000h,001h,073h,065h,074h,05fh,063h,06fh,06ch,000h,001h	; 69eb  .cgr2..set_col..
	defb 062h,061h,06bh,05fh,063h,06fh,06ch,000h,001h,073h,065h,074h,05fh,073h,070h,064h	; 69fb  bak_col..set_spd
	defb 000h,001h,062h,061h,06bh,05fh,073h,070h,064h,000h,001h,077h,061h,069h,074h,05fh	; 6a0b  ..bak_spd..wait_
	defb 072h,065h,074h,000h,002h,073h,06fh,075h,06eh,064h,000h,001h,06ch,065h,066h,074h	; 6a1b  ret..sound..left
	defb 000h,001h,065h,06eh,074h,05fh,06dh,06fh,064h,065h,000h,001h,065h,06eh,074h,000h	; 6a2b  ..ent_mode..ent.
	defb 003h,061h,063h,074h,069h,06fh,06eh,000h,003h,077h,061h,063h,074h,069h,06fh,06eh	; 6a3b  .action..waction
	defb 000h,001h,063h,06eh,074h,05fh,073h,000h,001h,063h,06eh,074h,05fh,065h,000h,003h	; 6a4b  ..cnt_s..cnt_e..
	defb 064h,061h,074h,061h,05fh,073h,065h,074h,000h,001h,063h,06ch,073h,000h,001h,073h	; 6a5b  data_set..cls..s
	defb 065h,074h,05fh,063h,06dh,064h,000h,001h,073h,065h,074h,05fh,065h,06eh,064h,000h	; 6a6b  et_cmd..set_end.
	defb 001h,043h,04dh,044h,05fh,073h,065h,074h,000h,001h,043h,04dh,044h,05fh,061h,070h	; 6a7b  .CMD_set..CMD_ap
	defb 064h,000h,001h,069h,06eh,069h,074h,000h,001h,066h,069h,06eh,064h,000h,008h,06bh	; 6a8b  d..init..find..k
	defb 065h,079h,05fh,063h,06bh,000h,003h,063h,06dh,070h,000h,003h,06dh,061h,074h,063h	; 6a9b  ey_ck..cmp..matc
	defb 068h,000h,002h,074h,061h,06ch,06bh,000h,002h,06bh,065h,079h,05fh,073h,065h,074h	; 6aab  h..talk..key_set
	defb 000h,002h,06bh,065h,079h,05fh,075h,070h,000h,008h,06bh,065h,079h,05fh,072h,065h	; 6abb  ..key_up..key_re
	defb 073h,000h,002h,043h,04dh,044h,05fh,063h,061h,06ch,06ch,000h,002h,065h,078h,065h	; 6acb  s..CMD_call..exe
	defb 063h,000h,001h,06eh,06fh,070h,000h,001h,064h,075h,06dh,06dh,079h,000h,002h,073h	; 6adb  c..nop..dummy..s
	defb 065h,074h,05fh,063h,06dh,070h,000h,002h,073h,065h,074h,05fh,073h,074h,070h,000h	; 6aeb  et_cmp..set_stp.
	defb 001h,077h,061h,069h,074h,000h,008h,061h,063h,074h,069h,076h,065h,000h,008h,06bh	; 6afb  .wait..active..k
	defb 065h,065h,070h,000h,001h,077h,061h,069h,074h,05fh,073h,070h,063h,000h,002h,073h	; 6b0b  eep..wait_spc..s
	defb 063h,065h,06eh,065h,05fh,073h,065h,074h,000h,001h,06fh,072h,000h,001h,070h,061h	; 6b1b  cene_set..or..pa
	defb 072h,06dh,000h,003h,074h,069h,06dh,000h,001h,06eh,06fh,074h,000h,008h,065h,06eh	; 6b2b  rm..tim..not..en
	defb 074h,05fh,063h,06bh,000h,001h,077h,061h,069h,074h,05fh,065h,06eh,074h,000h,002h	; 6b3b  t_ck..wait_ent..
	defb 077h,061h,069h,074h,05fh,073h,065h,063h,000h,002h,063h,061h,06ch,06ch,05fh,073h	; 6b4b  wait_sec..call_s
	defb 074h,070h,000h,002h,063h,061h,06ch,06ch,05fh,063h,06dh,070h,000h,002h,063h,061h	; 6b5b  tp..call_cmp..ca
	defb 06ch,06ch,05fh,065h,063h,063h,000h,001h,073h,074h,070h,05fh,072h,065h,074h,075h	; 6b6b  ll_ecc..stp_retu
	defb 072h,06eh,000h,001h,063h,06dh,070h,05fh,072h,065h,074h,075h,072h,06eh,000h,001h	; 6b7b  rn..cmp_return..
	defb 065h,063h,063h,05fh,072h,065h,074h,075h,072h,06eh,000h,003h,073h,063h,065h,06eh	; 6b8b  ecc_return..scen
	defb 065h,05fh,073h,075h,062h,000h,001h,06bh,065h,079h,05fh,061h,06ch,06ch,05fh,063h	; 6b9b  e_sub..key_all_c
	defb 06ch,072h,000h,002h,077h,074h,061h,06ch,06bh,000h,003h,077h,061h,069h,074h,05fh	; 6bab  lr..wtalk..wait_
	defb 061h,063h,074h,069h,06fh,06eh,05fh,065h,06eh,064h,000h,002h,077h,061h,069h,074h	; 6bbb  action_end..wait
	defb 05fh,074h,061h,06ch,06bh,05fh,065h,06eh,064h,000h,002h,064h,069h,073h,063h,000h	; 6bcb  _talk_end..disc.
	defb 001h,065h,06eh,074h,05fh,063h,06bh,05fh,06eh,06fh,000h,002h,065h,06eh,074h,072h	; 6bdb  .ent_ck_no..entr
	defb 079h,000h,003h,062h,064h,065h,072h,05fh,073h,065h,074h,000h,002h,070h,075h,073h	; 6beb  y..bder_set..pus
	defb 068h,000h,001h,077h,061h,069h,074h,05fh,073h,070h,063h,065h,078h,065h,000h,002h	; 6bfb  h..wait_spcexe..
	defb 065h,063h,06dh,05fh,06eh,06fh,000h,008h,063h,06dh,064h,05fh,06ch,06fh,061h,064h	; 6c0b  ecm_no..cmd_load
	defb 000h,002h,063h,06dh,064h,05fh,06ch,06fh,061h,064h,000h,008h,073h,063h,06eh,05fh	; 6c1b  ..cmd_load..scn_
	defb 06ch,06fh,061h,064h,000h	; 6c2b

; ----------------------------------------------------------------------
; DATOS leido_6C30: lo nombran f44@6D4D, f44@6D53, f44@6D6F, f44@6DF8 (2
;   bytes)
;   0x6c30..0x6c32  (2 bytes)
DATA_leido_6C30:
	defb 000h,070h	; 6c30

; ======================================================================
; CODIGO 0x6c32..0x6c48  (22 bytes)
; ======================================================================


historial:		; D = 1-4: apunta en 0x7000-0x7FFF lo que pasa (0x6C90), con la hora (0xDBC1)
	call guarda_todo		;6c32   ; guarda los registros
	call hist_puntero		;6c35   ; el puntero del historial
	call hist_hora		;6c38   ; la hora
	call saca_todo		;6c3b
	call historial_linea		;6c3e   ; la linea
	call hist_cero		;6c41
	call hist_guarda		;6c44
	ret			;6c47

; ----------------------------------------------------------------------
; DATOS suelto_6C48: nadie lo lee ni lo apunta (72 bytes)
;   0x6c48..0x6c90  (72 bytes)
DATA_suelto_6C48:
	defb 07ah,03dh,0feh,002h,03fh,0d0h,0b7h,0cdh,0e0h,06dh,0cdh,05dh,06ch,0d2h,0eah,06dh	; 6c48  z=..?....m.]l..m
	defb 0cdh,0eah,06dh,037h,0c9h,006h,009h,021h,071h,06ch,07eh,0bbh,020h,005h,023h,07eh	; 6c58  ..m7...!ql~. .#~
	defb 02bh,0bah,0c8h,023h,023h,010h,0f3h,037h,0c9h,06ah,0a1h,012h,0a2h,066h,0a2h,0beh	; 6c68  +..##..7.j...f..
	defb 0a1h,037h,0a3h,05ch,0a4h,0b4h,0a3h,008h,0a4h,0bah,0a2h,021h,000h,070h,001h,0ffh	; 6c78  .7.\.......!.p..
	defb 00fh,0cdh,0e4h,040h,0cdh,06bh,06dh,0c9h	; 6c88  ...@.km.

; ======================================================================
; CODIGO 0x6c90..0x6c99  (9 bytes)
; ======================================================================


historial_linea:		; D = 1 "SD_SETM:", 2 "SD_SETM_ED:" (HL), 3 "sound_reg:" (palabras hasta 0xFFFF), 4 "disc_read:" (fichero E y HL)
	ld c,a			;6c90   ; D = 1-4
	ld a,d			;6c91
	dec a			;6c92
	cp 004h		;6c93
	ret nc			;6c95   ; otro D: nada
	call 04164h		;6c96   ; -> f05 salta_tabla_guarda

; ----------------------------------------------------------------------
; DATOS saltos_6C99: tabla de saltos detras de la llamada de 0x6C96 (4
;   palabras)
;   0x6c99..0x6ca1  (8 bytes)
DATA_saltos_6C99:
	defb 0a1h,06ch,0afh,06ch,0bdh,06ch,0cbh,06ch	; 6c99  .l.l.l.l

; ======================================================================
; CODIGO 0x6ca1..0x6d0a  (105 bytes)
; ======================================================================


hist_setm:		; "SD_SETM:" y HL
	call guarda_todo		;6ca1   ; guarda los registros
	ld de,06d0ah		;6ca4   ; "SD_SETM:"
	call hist_texto		;6ca7
	call saca_todo		;6caa   ; los registros otra vez
	jr hist_palabra		;6cad   ; y HL en hexadecimal
hist_setm_ed:		; "SD_SETM_ED:" y HL
	call guarda_todo		;6caf   ; guarda los registros
	ld de,06d13h		;6cb2   ; "SD_SETM_ED:"
	call hist_texto		;6cb5
	call saca_todo		;6cb8   ; los registros otra vez
	jr hist_palabra		;6cbb   ; y HL en hexadecimal
hist_sound_reg:		; "sound_reg:" y la lista de (HL)
	call guarda_todo		;6cbd   ; guarda los registros
	ld de,06d1fh		;6cc0   ; "sound_reg:"
	call hist_texto		;6cc3
	call saca_todo		;6cc6   ; los registros otra vez
	jr hist_lista		;6cc9   ; y la lista
hist_disc_read:		; "disc_read:", el fichero (E) y el desplazamiento (HL)
	call guarda_todo		;6ccb   ; guarda los registros
	ld de,06d2ah		;6cce   ; "disc_read:"
	call hist_texto		;6cd1
	call saca_todo		;6cd4   ; los registros otra vez
	jr hist_fichero		;6cd7   ; el fichero y HL
hist_fichero:		; el fichero en hexadecimal
	push hl			;6cd9
	ld a,e			;6cda   ; E
	call hist_hex		;6cdb
	pop hl			;6cde   ; HL en hexadecimal
hist_palabra:		; HL en hexadecimal y ':'
	push hl			;6cdf   ; BC = HL
	pop bc			;6ce0
hist_bc:		; BC en hexadecimal y ':' al historial
	call hist_hex16		;6ce1   ; cuatro letras
	ld a,03ah		;6ce4   ; y ':'
	call hist_letra		;6ce6
	ret			;6ce9
hist_lista:		; palabras hasta 0xFFFF, separadas por ':'
	ld c,(hl)			;6cea   ; una palabra
	inc hl			;6ceb
	ld b,(hl)			;6cec
	inc hl			;6ced
	ld a,b			;6cee   ; 0xFFFF: fin
	inc a			;6cef
	ret z			;6cf0
	call hist_bc		;6cf1   ; en hexadecimal
	call guarda_todo		;6cf4   ; guarda los registros
	ld a,03ah		;6cf7   ; ':'
	call hist_letra		;6cf9
	call saca_todo		;6cfc   ; los registros otra vez
	jr hist_lista		;6cff
hist_texto:		; el texto de (DE) al historial
	ld a,(de)			;6d01   ; hasta 0
	inc de			;6d02
	or a			;6d03
	ret z			;6d04   ; 0: fin del texto
	call hist_letra		;6d05   ; una letra
	jr hist_texto		;6d08

; ----------------------------------------------------------------------
; DATOS leido_6D0A: lo nombran f44@6CA4 (9 bytes)
;   0x6d0a..0x6d13  (9 bytes)
DATA_leido_6D0A:
	defb 053h,044h,05fh,053h,045h,054h,04dh,03ah,000h	; 6d0a  SD_SETM:.

; ----------------------------------------------------------------------
; DATOS leido_6D13: lo nombran f44@6CB2 (12 bytes)
;   0x6d13..0x6d1f  (12 bytes)
DATA_leido_6D13:
	defb 053h,044h,05fh,053h,045h,054h,04dh,05fh,045h,044h,03ah,000h	; 6d13  SD_SETM_ED:.

; ----------------------------------------------------------------------
; DATOS leido_6D1F: lo nombran f44@6CC0 (11 bytes)
;   0x6d1f..0x6d2a  (11 bytes)
DATA_leido_6D1F:
	defb 073h,06fh,075h,06eh,064h,05fh,072h,065h,067h,03ah,000h	; 6d1f  sound_reg:.

; ----------------------------------------------------------------------
; DATOS leido_6D2A: lo nombran f44@6CCE (11 bytes)
;   0x6d2a..0x6d35  (11 bytes)
DATA_leido_6D2A:
	defb 064h,069h,073h,063h,05fh,072h,065h,061h,064h,03ah,000h	; 6d2a  disc_read:.

; ======================================================================
; CODIGO 0x6d35..0x6e28  (243 bytes)
; ======================================================================


hist_hora:		; espacio, la hora (0xDBC1) y dos espacios
	ld a,001h		;6d35
	call hist_espacios		;6d37   ; un espacio
	ld bc,(0dbc1h)		;6d3a   ; 0xDBC1: cuadros
	call hist_hex16		;6d3e   ; en hexadecimal
	ld a,001h		;6d41
	call hist_espacios		;6d43   ; dos espacios
	ld a,001h		;6d46
	call hist_espacios		;6d48
	ret			;6d4b
hist_puntero:		; HL' = el puntero del historial (0x6C30)
	exx			;6d4c
	ld hl,(06c30h)		;6d4d   ; 0x6C30
	exx			;6d50
	ret			;6d51
hist_guarda:		; 0x6C30 = HL'
	exx			;6d52
	ld (06c30h),hl		;6d53   ; 0x6C30
	exx			;6d56
	ret			;6d57
hist_atras:		; si HL baja de 0x7000, vuelve a 0x7FFF
	push de			;6d58
	push hl			;6d59
	ld de,07000h		;6d5a   ; 0x7000
	or a			;6d5d
	sbc hl,de		;6d5e
	pop hl			;6d60
	pop de			;6d61
	ret nc			;6d62   ; 0x7000 o mas: se queda
	ld hl,07fffh		;6d63   ; menos: 0x7FFF
	ret			;6d66
hist_vuelta:		; si HL' pasa de 0x7FFF, vuelve a 0x7000
	call hist_fin		;6d67   ; 0x6D74
	ret c			;6d6a   ; aun no ha llegado a 0x8000
	exx			;6d6b
	ld hl,07000h		;6d6c   ; vuelta a 0x7000
	ld (06c30h),hl		;6d6f
	exx			;6d72
	ret			;6d73
hist_fin:		; CF si HL' es menor que 0x8000
	exx			;6d74
	push hl			;6d75
	push de			;6d76
	ld de,08000h		;6d77   ; 0x8000
	or a			;6d7a
	sbc hl,de		;6d7b   ; HL' - 0x8000
	pop de			;6d7d
	pop hl			;6d7e
	exx			;6d7f   ; CF = HL' < 0x8000
	ld hl,07000h		;6d80
	ret			;6d83
hist_espacios:		; B espacios
	ld b,a			;6d84
hist_espacio:		; un espacio, B veces
	ld a,020h		;6d85   ; ' '
	call hist_letra		;6d87
	djnz hist_espacio		;6d8a   ; los B
	ret			;6d8c
hist_cero:		; un 0 (fin de linea)
	ld a,000h		;6d8d   ; 0
hist_letra:		; A al historial y HL' + 1 (con la vuelta)
	exx			;6d8f
	ld (hl),a			;6d90   ; (HL') = A
	inc hl			;6d91
	exx			;6d92
	call hist_vuelta		;6d93   ; si pasa de 0x7FFF, a 0x7000
	ret			;6d96
hist_hex:		; A en hexadecimal al historial
	exx			;6d97
	call hist_hex2		;6d98   ; en la memoria del historial (HL')
	exx			;6d9b
	ret			;6d9c
hist_hex16:		; BC en hexadecimal
	push bc			;6d9d
	ld a,b			;6d9e   ; B
	call hist_hex		;6d9f
	pop bc			;6da2
	ld a,c			;6da3
	call hist_hex		;6da4   ; C
	ret			;6da7
hist_hex2:		; las dos letras
	or a			;6da8   ; CF = 0: sin "**"
	push bc			;6da9   ; las dos letras
	call byte_hex2		;6daa   ; 0x6DBD
	ld (hl),b			;6dad   ; la alta al historial
	inc hl			;6dae
	exx			;6daf
	call hist_vuelta		;6db0
	exx			;6db3
	ld (hl),c			;6db4   ; la baja
	inc hl			;6db5
	exx			;6db6
	call hist_vuelta		;6db7
	exx			;6dba
	pop bc			;6dbb
	ret			;6dbc
byte_hex2:		; como 0x665D
	ld bc,02a2ah		;6dbd   ; "**"
	ret c			;6dc0   ; CF: "**"
	ld c,a			;6dc1
	and 0f0h		;6dc2   ; la cifra alta
	rrca			;6dc4
	rrca			;6dc5
	rrca			;6dc6
	rrca			;6dc7
	call cifra_hex2		;6dc8
	ld b,a			;6dcb   ; B = la letra alta
	ld a,c			;6dcc   ; la baja
	and 00fh		;6dcd
	call cifra_hex2		;6dcf
	ld c,a			;6dd2   ; C = la baja
	ret			;6dd3
cifra_hex2:		; como 0x6674
	cp 00ah		;6dd4   ; 0-9
	jr nc,cifra_hex2_letra		;6dd6
	add a,030h		;6dd8   ; '0'-'9'
	ret			;6dda
cifra_hex2_letra:		; 10-15 -> 'A'-'F'
	sub 00ah		;6ddb   ; 'A' + A - 10
	add a,041h		;6ddd
	ret			;6ddf
guarda_todo:		; empuja HL, DE, BC, AF, IX, IY (la vuelta con ex (sp),hl)
	ex (sp),hl			;6de0   ; la vuelta a HL
	push de			;6de1   ; HL a la pila; la vuelta en HL
	push bc			;6de2
	push af			;6de3
	push ix		;6de4
	push iy		;6de6
	push hl			;6de8   ; la vuelta encima
	ret			;6de9   ; y a ella
saca_todo:		; los saca
	pop hl			;6dea   ; la vuelta
	pop iy		;6deb
	pop ix		;6ded
	pop af			;6def
	pop bc			;6df0
	pop de			;6df1
	ex (sp),hl			;6df2   ; HL otra vez; la vuelta encima
	ret			;6df3
historial_8:		; 8 lineas mas
	ld b,008h		;6df4   ; 8
	jr ve_linea		;6df6
ve_historial:		; las 5 ultimas lineas y despues con las flechas (arriba sale, derecha 8, abajo 1)
	ld hl,(06c30h)		;6df8   ; desde la ultima
	dec hl			;6dfb   ; HL = la ultima letra escrita
	ld b,005h		;6dfc   ; 5 lineas
ve_linea:		; una linea
	push bc			;6dfe
	call pinta_linea_hist		;6dff   ; 0x6E33
	pop bc			;6e02
	djnz ve_linea		;6e03   ; las 5
ve_teclas:		; fila 8 del teclado
	ld a,008h		;6e05   ; las flechas
	call 00141h		;6e07   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 5,a		;6e0a   ; arriba (bit 5 a 0): fuera
	ret z			;6e0c
	bit 7,a		;6e0d   ; derecha: 8 lineas
	jr z,historial_8		;6e0f
	bit 6,a		;6e11   ; abajo: una linea mas; nada: otra vuelta
	jr nz,ve_teclas		;6e13
	call pinta_linea_hist		;6e15   ; una mas
	jr ve_teclas		;6e18
borra_ventana2:		; como 0x66FD
	ld hl,00038h		;6e1a   ; el recuadro
	ld de,00030h		;6e1d   ; de (0x30, 0x38)
	ld bc,000a0h		;6e20   ; 0xA0 lineas
	ld a,000h		;6e23
	jp 0cdffh		;6e25   ; -> f04 vdp_copia_c

; ----------------------------------------------------------------------
; DATOS relleno_6E28: 0x00 repetido; nadie lo lee (1 bytes)
;   0x6e28..0x6e29  (1 bytes)
DATA_relleno_6E28:
	defb 000h	; 6e28

; ======================================================================
; CODIGO 0x6e29..0x6e89  (96 bytes)
; ======================================================================


linea_atras:		; HL al 0 de antes (principio de la linea anterior)
	xor a			;6e29
	dec hl			;6e2a   ; una letra atras
	call hist_atras		;6e2b   ; con la vuelta
linea_atras2:		; busca el 0
	cp (hl)			;6e2e   ; 0?
	ret z			;6e2f   ; el 0: aqui empieza
	dec hl			;6e30   ; otra atras
	jr linea_atras2		;6e31
pinta_linea_hist:		; la linea de antes de HL, partida en trozos de 30 letras (0x6E40)
	call linea_atras		;6e33   ; al principio
	ld de,01900h		;6e36   ; en la fila 0x19
	push hl			;6e39
	inc hl			;6e3a   ; desde la letra de despues del 0
	call hist_trozos		;6e3b   ; los trozos
	pop hl			;6e3e
	ret			;6e3f
hist_trozos:		; hasta 3 trozos de 30
	ld b,003h		;6e40   ; 3
hist_trozo:		; copia 30 letras a 0x6E89 y las pinta
	push bc			;6e42
	call hist_copia		;6e43   ; 30 letras a 0x6E89
	push hl			;6e46
	ld hl,06e89h		;6e47
	ld de,01900h		;6e4a
	call pinta_texto		;6e4d   ; pintadas
	call borra_ventana2		;6e50   ; y la ventana subida
	call hist_cero2		;6e53   ; Z si se acabo la linea
	pop hl			;6e56
	pop bc			;6e57
	ret z			;6e58   ; se acabo la linea
	djnz hist_trozo		;6e59   ; el trozo siguiente
	ret			;6e5b
hist_copia:		; 0x1E bytes de (HL) a 0x6E89 con la vuelta del historial
	push hl			;6e5c
	ld hl,06e89h		;6e5d   ; borra 0x6E89
	ld de,06e8ah		;6e60
	ld bc,0001dh		;6e63   ; 30 bytes a 0
	ld (hl),000h		;6e66
	ldir		;6e68
	pop hl			;6e6a
	ld de,06e89h		;6e6b   ; copia
	ld bc,0001eh		;6e6e   ; 30 bytes
hist_copia2:		; un byte
	ldi		;6e71   ; ldi
	exx			;6e73
	call hist_fin		;6e74   ; con la vuelta del historial
	exx			;6e77
	ld a,b			;6e78
	or c			;6e79
	jr nz,hist_copia2		;6e7a   ; los 30
	ret			;6e7c
hist_cero2:		; Z si hay un 0 en los 30
	ld hl,06e89h		;6e7d   ; 0x6E89
	xor a			;6e80
	ld b,01eh		;6e81   ; 30
hist_cero3:		; busca el 0
	cp (hl)			;6e83   ; 0?
	ret z			;6e84
	inc hl			;6e85
	djnz hist_cero3		;6e86   ; los 30
	ret			;6e88   ; NZ: sin 0

; ----------------------------------------------------------------------
; DATOS leido_6E89: lo nombran f44@6E47, f44@6E5D, f44@6E6B, f44@6E7D (1
;   bytes)
;   0x6e89..0x6e8a  (1 bytes)
DATA_leido_6E89:
	defb 000h	; 6e89

; ----------------------------------------------------------------------
; DATOS leido_6E8A: lo nombran f44@6E60 (39 bytes)
;   0x6e8a..0x6eb1  (39 bytes)
DATA_leido_6E8A:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6e9a  ................
	defb 000h,000h,000h,000h,03ah,000h,011h	; 6eaa

; ----------------------------------------------------------------------
; DATOS errores: 85 punteros a los nombres de los errores (0x6F5B...): el
;   numero de error es el indice (170 bytes)
;   0x6eb1..0x6f5b  (170 bytes)
DATA_errores:
	defw 06f5bh,06f5fh,06f6bh,06f7bh,06f8eh,06f9fh,06fach,06fc1h	; 6eb1
	defw 06fd2h,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6ec1
	defw 06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6ed1
	defw 06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6ee1
	defw 06f5bh,06fdfh,06feeh,06ffdh,07013h,07029h,0703ch,0704dh	; 6ef1
	defw 0705ch,0706fh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6f01
	defw 06f5bh,07081h,0708fh,0709ch,06f5bh,06f5bh,06f5bh,06f5bh	; 6f11
	defw 06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6f21
	defw 06f5bh,070a7h,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6f31
	defw 06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh,06f5bh	; 6f41
	defw 06f5bh,070b6h,070c2h,070ceh,070dbh	; 6f51

; ----------------------------------------------------------------------
; DATOS resto_6F5B: nadie lo lee; 112 de 112 bytes son copia de f45+11F3 (lo
;   que habia en la memoria)
;   0x6f5b..0x6fcb  (112 bytes)
DATA_resto_6F5B:
	defb 03fh,03fh,03fh,000h,053h,044h,05fh,042h,055h,046h,05fh,04fh,056h,045h,052h,000h	; 6f5b  ???.SD_BUF_OVER.
	defb 054h,05fh,04fh,042h,04ah,05fh,053h,041h,056h,045h,05fh,04fh,056h,045h,052h,000h	; 6f6b  T_OBJ_SAVE_OVER.
	defb 04eh,04fh,04eh,05fh,04dh,041h,053h,04bh,05fh,054h,059h,050h,045h,05fh,04dh,041h	; 6f7b  NON_MASK_TYPE_MA
	defb 053h,04bh,000h,046h,04eh,054h,05fh,050h,052h,053h,05fh,04fh,050h,04eh,05fh,04fh	; 6f8b  SK.FNT_PRS_OPN_O
	defb 056h,045h,052h,000h,043h,04dh,044h,05fh,042h,055h,046h,05fh,04fh,056h,045h,052h	; 6f9b  VER.CMD_BUF_OVER
	defb 000h,050h,04fh,053h,045h,05fh,054h,041h,042h,04ch,045h,05fh,057h,04fh,052h,04bh	; 6fab  .POSE_TABLE_WORK
	defb 05fh,04fh,056h,045h,052h,000h,053h,041h,056h,045h,05fh,041h,052h,045h,041h,05fh	; 6fbb  _OVER.SAVE_AREA_

; ----------------------------------------------------------------------
; DATOS leido_6FCB: lo nombran f44@66E7, f44@6E09 (53 bytes)
;   0x6fcb..0x7000  (53 bytes)
DATA_leido_6FCB:
	defb 042h,052h,04fh,04bh,045h,04eh,000h,053h,043h,04eh,05fh,042h,055h,046h,05fh,04fh	; 6fcb  BROKEN.SCN_BUF_O
	defb 056h,045h,052h,000h,045h,043h,04dh,05fh,04eh,04fh,05fh,044h,049h,046h,05fh,045h	; 6fdb  VER.ECM_NO_DIF_E
	defb 052h,052h,000h,044h,049h,052h,05fh,043h,04dh,044h,05fh,057h,05fh,04fh,056h,045h	; 6feb  RR.DIR_CMD_W_OVE
	defb 052h,000h,043h,04dh,044h	; 6ffb

; ----------------------------------------------------------------------
; DATOS leido_7000: lo nombran f44@6D5A, f44@6D6C, f44@6D80 (512 bytes)
;   0x7000..0x7200  (512 bytes)
DATA_leido_7000:
	defb 05fh,049h,04eh,05fh,043h,04eh,054h,04ch,05fh,043h,04dh,044h,05fh,046h,049h,04eh	; 7000  _IN_CNTL_CMD_FIN
	defb 044h,053h,000h,049h,04ch,04ch,049h,047h,041h,04ch,05fh,043h,04fh,04dh,04dh,041h	; 7010  DS.ILLIGAL_COMMA
	defb 04eh,044h,05fh,046h,049h,04eh,044h,053h,000h,049h,04ch,04ch,045h,047h,041h,04ch	; 7020  ND_FINDS.ILLEGAL
	defb 05fh,04bh,045h,059h,05fh,04eh,055h,04dh,042h,045h,052h,000h,044h,049h,052h,05fh	; 7030  _KEY_NUMBER.DIR_
	defb 043h,04dh,044h,05fh,04fh,056h,045h,052h,05fh,052h,055h,04eh,000h,045h,043h,04dh	; 7040  CMD_OVER_RUN.ECM
	defb 05fh,049h,04ch,045h,041h,047h,041h,04ch,05fh,049h,044h,000h,043h,04fh,04dh,04dh	; 7050  _ILEAGAL_ID.COMM
	defb 041h,04eh,044h,05fh,052h,045h,04eh,047h,045h,05fh,04fh,056h,045h,052h,000h,043h	; 7060  AND_RENGE_OVER.C
	defb 04dh,044h,05fh,049h,046h,05fh,04bh,045h,059h,043h,053h,05fh,046h,049h,04eh,044h	; 7070  MD_IF_KEYCS_FIND
	defb 000h,053h,044h,05fh,04dh,04fh,044h,049h,046h,059h,05fh,045h,052h,052h,000h,053h	; 7080  .SD_MODIFY_ERR.S
	defb 044h,05fh,045h,049h,05fh,048h,041h,050h,050h,045h,04eh,000h,053h,044h,05fh,056h	; 7090  D_EI_HAPPEN.SD_V
	defb 045h,052h,05fh,045h,052h,052h,000h,045h,052h,052h,05fh,053h,054h,041h,043h,04bh	; 70a0  ER_ERR.ERR_STACK
	defb 05fh,04fh,056h,045h,052h,000h,044h,049h,053h,043h,05fh,049h,04fh,05fh,045h,052h	; 70b0  _OVER.DISC_IO_ER
	defb 052h,000h,044h,049h,053h,043h,05fh,049h,044h,05fh,045h,052h,052h,000h,044h,049h	; 70c0  R.DISC_ID_ERR.DI
	defb 053h,043h,05fh,043h,052h,043h,05fh,045h,052h,052h,000h,044h,049h,053h,043h,05fh	; 70d0  SC_CRC_ERR.DISC_
	defb 056h,045h,052h,05fh,045h,052h,052h,000h,000h,020h,001h,0d9h,01ah,013h,0d9h,012h	; 70e0  VER_ERR.. ......
	defb 013h,0f1h,028h,001h,0d9h,010h,0efh,018h,0cfh,082h,000h,0b7h,03ah,0bch,014h,0edh	; 70f0  ..(.........:...
	defb 06fh,082h,028h,0b5h,030h,0bch,0a0h,090h,0b7h,000h,0bch,081h,018h,0b5h,032h,0bch	; 7100  o.(.0.........2.
	defb 081h,0c9h,0dbh,03ch,0bch,082h,050h,0b5h,034h,0bch,082h,05eh,0b5h,036h,0bch,082h	; 7110  ...<..P.4..^.6..
	defb 064h,0b5h,038h,0bch,000h,021h,000h,0b9h,011h,000h,0d4h,001h,000h,001h,0edh,0b0h	; 7120  d.8..!..........
	defb 0c9h,011h,000h,0b8h,0cdh,03ah,071h,0c3h,06ah,0c3h,021h,000h,001h,03ah,001h,0d2h	; 7130  .....:q.j.!..:..
	defb 084h,067h,001h,000h,001h,03eh,043h,0c9h,021h,000h,000h,03ah,001h,0d2h,084h,067h	; 7140  .g...>C.!..:...g
	defb 001h,000h,003h,011h,000h,0d3h,03eh,043h,0c9h,021h,000h,0bdh,011h,000h,0d5h,001h	; 7150  ......>C.!......
	defb 080h,000h,0edh,0b0h,0c9h,021h,000h,002h,03ah,001h,0d2h,084h,067h,001h,000h,001h	; 7160  .....!..:...g...
	defb 03eh,043h,011h,000h,0bdh,0cdh,06ah,0c3h,021h,000h,0bdh,011h,080h,0bdh,001h,000h	; 7170  >C....j.!.......
	defb 001h,0edh,0b0h,0c9h,0f3h,0ddh,0e5h,0e5h,021h,09ah,0fdh,036h,0c9h,000h,000h,000h	; 7180  ........!..6....
	defb 000h,000h,000h,000h,0e1h,0cdh,0aah,071h,0f3h,0ddh,021h,09ah,0fdh,0ddh,036h,000h	; 7190  .......q..!...6.
	defb 0c3h,000h,000h,000h,000h,000h,000h,0ddh,0e1h,0c9h,0f3h,032h,000h,0dah,022h,001h	; 71a0  ...........2..".
	defb 0dah,0edh,053h,003h,0dah,0edh,043h,005h,0dah,0ddh,021h,000h,0dah,0cdh,03dh,0c4h	; 71b0  ..S...C...!...=.
	defb 0cdh,091h,0c4h,0cdh,0c9h,071h,0c3h,0bbh,0c3h,0ddh,05eh,003h,0ddh,056h,004h,0ddh	; 71c0  .....q....^..V..
	defb 0e5h,00eh,01ah,0cdh,07dh,0f3h,0ddh,0e1h,02eh,000h,0ddh,066h,00bh,0ddh,05eh,007h	; 71d0  ....}......f..^.
	defb 0ddh,056h,008h,0ddh,0e5h,00eh,030h,0cdh,07dh,0f3h,0ddh,0e1h,0c9h,0efh,071h,00eh	; 71e0  .V....0.}.....q.
	defb 001h,0c9h,000h,073h,09ah,073h,0a9h,073h,0b4h,073h,05ch,072h,09fh,072h,00dh,073h	; 71f0  ...s.s.s.s\r.r.s
