; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f0C (se ejecuta en 0x9400)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09400


; ======================================================================
; CODIGO 0x9400..0x9404  (4 bytes)
; ======================================================================


f0C_entrada:		; jr 0x940B
	jr $+11		;9400   ; a 0x940B (detras de las variables de 0x9404-0x940A)
f0C_9402:		; jr 0x9412
	jr $+16		;9402   ; a 0x9412

; ----------------------------------------------------------------------
; DATOS leido_9404: lo nombran f0C@9444, f0C@944C, f0C@94C6, f0C@95D4 y 1 mas
;   (1 bytes)
;   0x9404..0x9405  (1 bytes)
DATA_leido_9404:
	defb 000h	; 9404

; ----------------------------------------------------------------------
; DATOS leido_9405: lo nombran f0C@945A, f0C@9462, f0C@94CE, f0C@95D9 y 1 mas
;   (2 bytes)
;   0x9405..0x9407  (2 bytes)
DATA_leido_9405:
	defb 000h,000h	; 9405

; ----------------------------------------------------------------------
; DATOS leido_9407: lo nombran f0C@9412 (1 bytes)
;   0x9407..0x9408  (1 bytes)
DATA_leido_9407:
	defb 000h	; 9407

; ----------------------------------------------------------------------
; DATOS leido_9408: lo nombran f0C@9440, f0C@9450 (1 bytes)
;   0x9408..0x9409  (1 bytes)
DATA_leido_9408:
	defb 000h	; 9408

; ----------------------------------------------------------------------
; DATOS leido_9409: lo nombran f0C@9456, f0C@9466 (1 bytes)
;   0x9409..0x940a  (1 bytes)
DATA_leido_9409:
	defb 000h	; 9409

; ----------------------------------------------------------------------
; DATOS leido_940A: lo nombran f0C@9478, f0C@947C (1 bytes)
;   0x940a..0x940b  (1 bytes)
DATA_leido_940A:
	defb 000h	; 940a

; ======================================================================
; CODIGO 0x940b..0x94b4  (169 bytes)
; ======================================================================


f0C_cada_cuadro:		; motor 0x699B: mueve el punto de mira (0x943D) y lo demas (0x9506)
	call mira_deriva		;940b   ; el punto de mira se mueve solo
	call f0C_cada_cuadro2		;940e   ; disparos, teclas y sprites
	ret			;9411
f0C_sonido:		; motor 0x4532: cada 16 cuadros, con 0xB881 bit 3, el sonido 4 (0x6D99)
	ld hl,09407h		;9412   ; 0x9407: contador de cuadros
	inc (hl)			;9415
	ld a,(hl)			;9416
	and 00fh		;9417   ; 1 de cada 16 cuadros
	ret nz			;9419   ; aun no
	ld a,(0b881h)		;941a
	bit 3,a		;941d   ; 0xB881 bit 3 a 0: nada
	ret z			;941f
	ld a,004h		;9420   ; A = 4: el sonido
	jp 06d99h		;9422   ; -> f05 dano
f0C_puerto8:		; SIN LLAMADA: lee el puerto 0x08 (bit 6) y como 0x9506 deja 0xB51E y 0xB5D9
	in a,(008h)		;9425   ; puerto 0x08 negado: bit 6
	cpl			;9427
	bit 6,a		;9428
	ld a,005h		;942a
	ret nz			;942c   ; 5: pulsada
	xor a			;942d   ; 0xB51E = 0
	ld (0b51eh),a		;942e
	ld a,(0b5d9h)		;9431
	bit 7,a		;9434
	ld a,000h		;9436
	ret nz			;9438
	ld (0b5d9h),a		;9439   ; 0xB5D9 = 0
	ret			;943c
mira_deriva:		; x entre 0x16 y 0x2C+0x16 con la velocidad 0x9408; y entre 0x0F y 0x1E+0x0F con 0x9409
	ld bc,02c16h		;943d   ; B = maximo, C = minimo de x
	ld a,(09408h)		;9440   ; D = la velocidad de la x (0x9408)
	ld d,a			;9443
	ld a,(09404h)		;9444   ; A = la x (0x9404)
	call mira_paso		;9447
	jr nc,mira_deriva_y		;944a   ; no cabe: ni x ni velocidad nuevas
	ld (09404h),a		;944c   ; cabe: se queda la x y la velocidad nuevas
	ld a,d			;944f
	ld (09408h),a		;9450
mira_deriva_y:		; la y (0x9405) con su velocidad (0x9409), entre 0x0F y 0x0F + 0x1E
	ld bc,01e0fh		;9453   ; lo mismo en y
	ld a,(09409h)		;9456
	ld d,a			;9459
	ld a,(09405h)		;945a   ; A = la y
	call mira_paso		;945d
	jr nc,mira_deriva_fin		;9460   ; no cabe: se queda
	ld (09405h),a		;9462   ; la y nueva...
	ld a,d			;9465   ; ...y su velocidad
	ld (09409h),a		;9466
mira_deriva_fin:		; vuelve
	ret			;9469
mira_paso:		; A = posicion, D = velocidad (0x9478 la cambia a veces): CF = 1 si la posicion nueva cabe entre C y B
	push af			;946a
	push bc			;946b
	call velocidad_azar		;946c   ; la velocidad, quiza nueva
	ld e,a			;946f
	pop bc			;9470   ; C = minimo, B = maximo
	pop af			;9471
	add a,e			;9472   ; posicion + velocidad
	ld e,a			;9473
	add a,c			;9474   ; CF = 1 si posicion + minimo < maximo
	cp b			;9475
	ld a,e			;9476   ; A = la posicion nueva
	ret			;9477
velocidad_azar:		; cada 16 cuadros (0x940A), una velocidad al azar de -3 a +3 (0x4110); 0 pasa a -4
	ld a,(0940ah)		;9478   ; 0x940A: cuadros
	inc a			;947b
	ld (0940ah),a		;947c
	and 00eh		;947f   ; cada 16 cuadros (bits 1-3 a 0)
	ld a,d			;9481   ; si no toca: la misma velocidad
	ret nz			;9482
	push de			;9483
	call 04110h		;9484   ; -> f05 azar | 0x4110: numero al azar
	pop de			;9487
	and 007h		;9488
	sub 003h		;948a   ; de -3 a +4
	ld d,a			;948c   ; D = la velocidad
	ret nz			;948d   ; distinta de 0: vale
	ld a,0fch		;948e   ; 0 no: -4
	ld d,a			;9490
	ret			;9491
f0C_9492:		; SIN LLAMADA: con las cifras 1-9 (0xDB15) pone un objeto IX en la casilla de 0x94B4 (0x94C6, 0x94D6)
	ld a,(ix+000h)		;9492
	or a			;9495
	ret nz			;9496   ; ya hay objeto
	ld a,(0db15h)		;9497   ; 0xDB15: la tecla; '1'-'9' -> 0-8
	sub 031h		;949a
	cp 009h		;949c
	ret nc			;949e   ; otra tecla: nada
	add a,a			;949f   ; la pareja (x, y) de la casilla en 0x94B4
	ld l,a			;94a0
	ld h,000h		;94a1
	ld de,094b4h		;94a3
	add hl,de			;94a6
	ld d,(hl)			;94a7   ; D = x de la casilla
	inc hl			;94a8
	ld e,(hl)			;94a9   ; E = y
	call f0C_casilla		;94aa
	ret nc			;94ad   ; no cabe
	call f0C_objeto		;94ae   ; cabe: el objeto, y 0x7E01
	jp 07e01h		;94b1   ; -> f05 sonido_disparo

; ----------------------------------------------------------------------
; DATOS casillas_f0C: 9 parejas (x, y) de una rejilla de 3 x 3, de abajo
;   arriba (18 bytes)
;   0x94b4..0x94c6  (18 bytes)
DATA_casillas_f0C:
	defb 00dh,02ah	; 94b4
	defb 027h,02ah	; 94b6
	defb 041h,02ah	; 94b8
	defb 00dh,019h	; 94ba
	defb 027h,019h	; 94bc
	defb 041h,019h	; 94be
	defb 00dh,008h	; 94c0
	defb 027h,008h	; 94c2
	defb 041h,008h	; 94c4

; ======================================================================
; CODIGO 0x94c6..0x9501  (59 bytes)
; ======================================================================


f0C_casilla:		; D, E = la casilla + el punto de mira; CF = 1 si cabe (x < 0x50, y < 0x34)
	ld a,(09404h)		;94c6   ; x
	add a,d			;94c9
	ld d,a			;94ca
	cp 050h		;94cb   ; fuera por la derecha: CF = 0
	ret nc			;94cd
	ld a,(09405h)		;94ce   ; y
	add a,e			;94d1
	ld e,a			;94d2
	cp 034h		;94d3   ; CF = 1 si y < 0x34
	ret			;94d5
f0C_objeto:		; el objeto IX en (D, E) y el 0xBA1E con 0x16 x 0x0D
	ld (ix+000h),001h		;94d6   ; objeto activo
	ld (ix+016h),000h		;94da   ; +0x16 = 0
	ld (ix+007h),e		;94de   ; +7 = y
	ld (ix+009h),d		;94e1   ; +9 = x
	ld a,d			;94e4   ; la caja: x - 0x0B, y - 6
	sub 00bh		;94e5
	ld (ix+013h),a		;94e7
	ld a,e			;94ea
	sub 006h		;94eb
	ld (ix+012h),a		;94ed   ; +0x12 = y - 6
	ld ix,0ba1eh		;94f0   ; el objeto de 0xBA1E: tamano 0x16 x 0x0D, 8 cuadros
	ld (ix+014h),016h		;94f4   ; +0x14 = 0x16: lo que mide en Y (f07 0x953C lo suma a la Y)
	ld (ix+015h),00dh		;94f8   ; +0x15 = 0x0D: lo que mide en X
	ld (ix+002h),008h		;94fc   ; +2 = 8 cuadros
	ret			;9500

; ----------------------------------------------------------------------
; DATOS suelto_9501: nadie lo lee ni lo apunta (5 bytes)
;   0x9501..0x9506  (5 bytes)
DATA_suelto_9501:
	defb 0ddh,036h,000h,000h,0c9h	; 9501

; ======================================================================
; CODIGO 0x9506..0x959c  (150 bytes)
; ======================================================================


f0C_cada_cuadro2:		; los disparos (0x9637); si no hay ninguno, la tecla 0xDB6C decide si se ve la mira (0xBA00) y se pinta o se borra
	call disparos		;9506   ; hay disparos en el aire: no se toca nada
	jp c,mira_disparo		;9509
	ld a,(0db6ch)		;950c   ; 0xDB6C bit 0: tecla pulsada -> 5
	bit 0,a		;950f
	ld a,005h		;9511
	jr nz,mira_estado		;9513   ; al estado
	ld a,000h		;9515   ; suelta: 0xB51E = 0
	ld (0b51eh),a		;9517
	ld a,(0b5d9h)		;951a   ; 0xB5D9 bit 7: lo deja; si no, a 0
	bit 7,a		;951d
	ld a,000h		;951f   ; 0 si no
	jr nz,mira_estado		;9521
	ld (0b5d9h),a		;9523
mira_estado:		; A = estado nuevo de la mira; si cambia, la pinta o la borra
	ld hl,0ba00h		;9526   ; 0xBA00: el estado de ahora
	cp (hl)			;9529   ; cambia?
	ld e,a			;952a   ; E = el estado nuevo
	push af			;952b
	push de			;952c
	push hl			;952d
	call mira_pinta_sprites		;952e   ; pinta la mira en su sitio
	pop hl			;9531
	pop de			;9532
	pop af			;9533
	jr nz,mira_cambia		;9534   ; cambio: a pintarla o borrarla
	call f0C_pendiente		;9536   ; 0xBA05/0xBA06: si hay algo pendiente
	jp z,mira_disparo		;9539
	jr mira_pendiente		;953c   ; hay algo: a 0
mira_cambia:		; el estado cambio
	call f0C_pendiente		;953e   ; nada pendiente: se apunta el estado
	jr z,mira_apunta		;9541
mira_pendiente:		; 0xBA05/0xBA06 a 0
	xor a			;9543   ; pendiente = 0
	ld (0ba05h),a		;9544
	ld (0ba06h),a		;9547
mira_apunta:		; el estado nuevo y los sprites que tocan
	ld (hl),e			;954a   ; 0xBA00 = estado
	call mira_sprites		;954b
mira_disparo:		; 0x9554 y las teclas de disparo (0x96B0)
	call f0C_9554		;954e   ; 0x9554: f07 en el estado 7
	jp dispara		;9551
f0C_9554:		; con la mira a la vista y f07 (0x93C4) en el estado 7, 0x93C2 = 1
	ld a,(0ba00h)		;9554   ; mira a la vista?
	and a			;9557
	ret z			;9558   ; no se ve: nada
	ld a,(093c4h)		;9559   ; 0x93C4: el estado de f07
	cp 007h		;955c
	ret nz			;955e   ; no es el estado 7: nada
	ld a,001h		;955f
	ld (093c2h),a		;9561   ; 0x93C2 = 1
	ret			;9564
mira_sprites:		; con 0xBA00 la pinta (0x956B); sin el, la borra (0x9585)
	ld a,(0ba00h)		;9565   ; 0xBA00 = 0: a borrarla
	and a			;9568
	jr z,mira_borra_sprites		;9569
mira_pinta_sprites:		; color 0x0D en los 4 sprites de la mira y sus atributos (0x959C) en la VRAM 0xF610
	ld hl,07a20h		;956b   ; colores: 0x40 bytes de 0x0D en 0xF440
	ld a,00dh		;956e
	ld bc,00040h		;9570
	call 0cc52h		;9573   ; -> f04 rellena_vram
	call mira_posiciones		;9576   ; las posiciones nuevas en 0x959C
	ld hl,0959ch		;9579   ; los 4 atributos (y, x, dibujo, 0) de 0x959C...
	ld de,07b08h		;957c   ; ...a la VRAM 0xF610 (0x7B08 * 2)
	ld bc,00010h		;957f   ; 16 bytes
	jp 0cc3ch		;9582   ; -> f04 ram_a_vram
mira_borra_sprites:		; color 8 en 8 sprites y los atributos de 0x95B4 (fuera de la vista)
	ld hl,07a00h		;9585   ; colores: 0x80 bytes de 8 en 0xF400
	ld a,008h		;9588
	ld bc,00080h		;958a
	call 0cc52h		;958d   ; -> f04 rellena_vram
	ld hl,095b4h		;9590   ; 8 atributos a la VRAM 0xF600
	ld de,07b00h		;9593
	ld bc,00020h		;9596   ; 32 bytes
	jp 0cc3ch		;9599   ; -> f04 ram_a_vram

; ----------------------------------------------------------------------
; DATOS mira_atributos: 4 atributos de sprite (y, x, dibujo, color) de la
;   mira; los rellena 0x95D4 (16 bytes)
;   0x959c..0x95ac  (16 bytes)
DATA_mira_atributos:
	defb 016h,030h,080h,000h	; 959c
	defb 016h,060h,080h,000h	; 95a0
	defb 03fh,030h,080h,000h	; 95a4
	defb 03fh,060h,080h,000h	; 95a8

; ----------------------------------------------------------------------
; DATOS mira_esquinas: (dy, dx) de los 4 sprites de la mira respecto del punto
;   (8 bytes)
;   0x95ac..0x95b4  (8 bytes)
DATA_mira_esquinas:
	defb 016h,030h	; 95ac
	defb 016h,060h	; 95ae
	defb 03fh,030h	; 95b0
	defb 03fh,060h	; 95b2

; ----------------------------------------------------------------------
; DATOS sprites_fuera: 8 atributos de sprite con y = 0xC0 y 0xE0 (fuera de la
;   pantalla) (32 bytes)
;   0x95b4..0x95d4  (32 bytes)
DATA_sprites_fuera:
	defb 000h,0c0h,018h,000h	; 95b4
	defb 000h,0e0h,01ch,000h	; 95b8
	defb 020h,0c0h,038h,000h	; 95bc
	defb 020h,0e0h,03ch,000h	; 95c0
	defb 040h,0c0h,058h,000h	; 95c4
	defb 040h,0e0h,05ch,000h	; 95c8
	defb 060h,0c0h,078h,000h	; 95cc
	defb 060h,0e0h,07ch,000h	; 95d0

; ======================================================================
; CODIGO 0x95d4..0x96ab  (215 bytes)
; ======================================================================


mira_posiciones:		; los 4 atributos de 0x959C = punto de mira * 2 + las esquinas de 0x95AC
	ld a,(09404h)		;95d4   ; x * 2
	add a,a			;95d7
	ld d,a			;95d8
	ld a,(09405h)		;95d9   ; y * 2
	add a,a			;95dc
	ld e,a			;95dd
	ld hl,095ach		;95de   ; las esquinas: 4 parejas (y, x)
	ld bc,0959ch		;95e1   ; los atributos
	ld a,004h		;95e4   ; 4 sprites
mira_esquina:		; un sprite: y y x de la esquina mas el punto
	ex af,af'			;95e6
	ld a,(hl)			;95e7   ; y
	add a,e			;95e8
	ld (bc),a			;95e9   ; Y del sprite = esquina + y * 2
	inc hl			;95ea
	inc bc			;95eb
	ld a,(hl)			;95ec   ; x
	add a,d			;95ed
	ld (bc),a			;95ee   ; X del sprite = esquina + x * 2
	inc hl			;95ef
	inc bc			;95f0
	inc bc			;95f1   ; al siguiente atributo
	inc bc			;95f2
	ex af,af'			;95f3
	dec a			;95f4   ; los 4
	jr nz,mira_esquina		;95f5
	ret			;95f7
f0C_pendiente:		; Z si 0xBA05/0xBA06 son 0
	ld bc,(0ba05h)		;95f8   ; BC = 0xBA05
	ld a,b			;95fc
	or c			;95fd   ; Z si los dos son 0
	ret			;95fe
disparo_libre:		; busca en 0xBA1E (0x18 bytes por disparo) el de numero C o uno libre; CF = 1 si no hay
	ld hl,0ba1eh		;95ff   ; un solo hueco (B = 1)
	ld b,001h		;9602
	ld e,000h		;9604   ; E = el numero de hueco
disparo_mira:		; mira un disparo: el mismo numero -> CF; libre -> vuelve con E
	ld a,(hl)			;9606   ; ya hay un disparo con ese numero
	cp c			;9607
	jr z,disparo_ocupado		;9608
	and a			;960a   ; libre
	ret z			;960b
	inc e			;960c   ; el siguiente hueco
	ld a,018h		;960d   ; 0x18 bytes por disparo
	call 04173h		;960f   ; -> f05 suma_hl_a
	djnz disparo_mira		;9612
disparo_ocupado:		; CF = 1
	scf			;9614   ; CF = 1: no se dispara
	ret			;9615
f0C_9616:		; SIN LLAMADA: una vez (0x6A6C), el sonido de la entrada 0 de 0xD139 (0xC8B9)
	nop			;9616
	ld a,(06a6ch)		;9617   ; 0x6A6C: ya se hizo
	and a			;961a
	ret nz			;961b
	inc a			;961c
	ld (06a6ch),a		;961d
	ld a,000h		;9620   ; la entrada 0
	push ix		;9622
	push hl			;9624
	add a,a			;9625
	ld hl,0d139h		;9626   ; la peticion de sonido 0 de la tabla de 0xD139
	call 04173h		;9629   ; -> f05 suma_hl_a
	ld a,(hl)			;962c   ; HL = la palabra de la tabla
	inc hl			;962d
	ld h,(hl)			;962e
	ld l,a			;962f
	call 0c8b9h		;9630   ; -> f04 sonido_826F | al controlador de sonido
	pop hl			;9633
	pop ix		;9634
	ret			;9636
disparos:		; mueve los 3 disparos de 0xBA1E; CF = 1 si alguno sigue en el aire
	xor a			;9637   ; 0xD200 = 0: ninguno vivo
	ld (0d200h),a		;9638
	ld ix,0ba1eh		;963b
	ld b,003h		;963f   ; 3 disparos
disparos_bucle:		; los 3 disparos, de 0x18 en 0x18 bytes
	push bc			;9641
	call disparo		;9642   ; uno
	pop bc			;9645
	ld de,00018h		;9646   ; al siguiente
	add ix,de		;9649
	djnz disparos_bucle		;964b   ; los 3
	ld a,(0d200h)		;964d   ; alguno vivo: CF = 1
	and a			;9650
	ret z			;9651   ; ninguno: CF = 0
	scf			;9652   ; CF = 1
	ret			;9653
disparo:		; un disparo: cuenta sus cuadros (+2) y su vida (+5); al acabar borra su sprite
	ld a,(ix+000h)		;9654   ; +0: activo
	and a			;9657
	ret z			;9658   ; libre: nada
	ld a,001h		;9659
	ld (0d200h),a		;965b   ; 0xD200 = 1: hay uno vivo
	dec (ix+002h)		;965e   ; +2: cuadros que faltan para el siguiente paso
	ret nz			;9661
	dec (ix+005h)		;9662   ; +5: pasos que le quedan
	jr z,disparo_fin		;9665   ; se acabo
	ld a,(ix+005h)		;9667
	cp 001h		;966a
	jr nz,disparo_dibujo		;966c   ; no es el ultimo
	ld (ix+016h),001h		;966e   ; en el ultimo paso, +0x16 = 1
disparo_dibujo:		; el dibujo del paso (+5) de la tabla 0x96AB, al atributo del sprite (+1)
	ld a,(ix+005h)		;9672   ; dibujo segun el paso
	ld de,096abh		;9675
	call 04178h		;9678   ; -> f05 suma_de_a | DE = 0x96AB + paso
	ld a,(ix+001h)		;967b   ; el byte de dibujo del atributo del sprite +1
	add a,a			;967e
	ld hl,07b01h		;967f   ; HL = 0x7B01 + sprite * 2: el byte del dibujo en los atributos de la VRAM 0xF600
	call 04173h		;9682   ; -> f05 suma_hl_a
	ld a,(de)			;9685   ; el dibujo
	ld bc,00001h		;9686   ; 1 byte
	call 0cc52h		;9689   ; -> f04 rellena_vram
	ld (ix+002h),001h		;968c   ; el siguiente paso, en 1 cuadro
	ret			;9690
disparo_fin:		; el sprite fuera (y = 0xE0) y el disparo libre
	ld a,(ix+001h)		;9691   ; y = 0xE0: sprite oculto
	add a,a			;9694
	ld hl,07b00h		;9695   ; HL = 0x7B00 + sprite * 2: su Y
	call 04173h		;9698   ; -> f05 suma_hl_a
	ld a,0e0h		;969b
	ld bc,00001h		;969d   ; 1 byte
	call 0cc52h		;96a0   ; -> f04 rellena_vram
	xor a			;96a3   ; libre
	ld (ix+000h),a		;96a4
	ld (ix+016h),a		;96a7
	ret			;96aa

; ----------------------------------------------------------------------
; DATOS disparo_dibujos: los dibujos de cada paso del disparo (5 bytes)
;   0x96ab..0x96b0  (5 bytes)
DATA_disparo_dibujos:
	defb 000h,090h,08ch,088h,084h	; 96ab

; ======================================================================
; CODIGO 0x96b0..0x9781  (209 bytes)
; ======================================================================


dispara:		; con la mira a la vista: '1'-'9' o U I O J K L disparan a esa casilla
	ld a,(0ba00h)		;96b0   ; 0xBA00 = 0: la mira no se ve, no se dispara
	and a			;96b3
	ret z			;96b4
	ld a,(0db15h)		;96b5   ; cifras 1-9 -> 0-8
	sub 031h		;96b8
	cp 009h		;96ba
	ld c,a			;96bc
	jr c,dispara_casilla		;96bd   ; de 1 a 9
	ld a,(0db15h)		;96bf   ; U I O / J K L: las casillas 6-1
	cp 04fh		;96c2
	ld c,005h		;96c4   ; 'O' = 6, 'I' = 5, 'U' = 4, 'L' = 3, 'K' = 2, 'J' = 1 (menos 1)
	jr z,dispara_casilla		;96c6
	dec c			;96c8
	cp 049h		;96c9
	jr z,dispara_casilla		;96cb
	dec c			;96cd
	cp 055h		;96ce
	jr z,dispara_casilla		;96d0
	dec c			;96d2
	cp 04ch		;96d3
	jr z,dispara_casilla		;96d5
	dec c			;96d7
	cp 04bh		;96d8
	jr z,dispara_casilla		;96da
	dec c			;96dc
	cp 04ah		;96dd   ; otra tecla: nada
	ret nz			;96df
dispara_casilla:		; C = casilla + 1: un disparo libre, 0x9785 lo cuenta, el sonido 0x7E01, y el sprite en su sitio
	inc c			;96e0   ; C = 1-9
	call disparo_libre		;96e1
	ret c			;96e4   ; ninguno libre: no se dispara
	call cuenta_disparos		;96e5   ; cuenta el disparo
	call 07e01h		;96e8   ; -> f05 sonido_disparo
	ld b,e			;96eb   ; los 6 bytes de la casilla en 0x9792
	ld a,c			;96ec
	add a,a			;96ed
	ld d,a			;96ee
	add a,a			;96ef
	add a,d			;96f0
	ld de,09792h		;96f1   ; DE = 0x9792 + casilla * 6 (la 1 empieza en 0x9798)
	call 04178h		;96f4   ; -> f05 suma_de_a
	push hl			;96f7
	pop ix		;96f8   ; IX = el disparo
	exx			;96fa
	ld a,(09404h)		;96fb   ; punto de mira (x, y) y por 2 en los alternos
	ld d,a			;96fe
	add a,a			;96ff
	ld b,a			;9700   ; B' = x * 2
	ld a,(09405h)		;9701
	ld e,a			;9704
	add a,a			;9705
	ld c,a			;9706   ; C' = y * 2
	exx			;9707
	ld (hl),c			;9708   ; el disparo: numero, 0, 1
	inc hl			;9709
	ld (hl),000h		;970a
	inc hl			;970c
	ld (hl),001h		;970d   ; +2 = 1
	inc hl			;970f
	ld a,(de)			;9710   ; +0x12/+0x13: la caja respecto de la mira
	exx			;9711
	add a,e			;9712
	exx			;9713
	ld (ix+012h),a		;9714   ; +0x12 = y de la caja
	inc de			;9717
	ld a,(de)			;9718
	exx			;9719
	add a,d			;971a
	exx			;971b
	ld (ix+013h),a		;971c   ; +0x13 = x de la caja
	inc de			;971f
	ld a,(de)			;9720
	ld (ix+014h),a		;9721   ; +0x14: lo que mide en Y
	inc de			;9724
	ld a,(de)			;9725
	ld (ix+015h),a		;9726   ; +0x15: lo que mide en X
	inc de			;9729
	ld a,(de)			;972a   ; +7: y en pixeles; fuera de 0x80, no hay disparo
	exx			;972b
	add a,c			;972c   ; Y del sprite = byte + y * 2
	exx			;972d
	ld (ix+007h),a		;972e
	ld (09781h),a		;9731   ; tambien a 0x9781 (el atributo)
	add a,020h		;9734
	cp 080h		;9736   ; Y + 0x20 >= 0x80: fuera
	jr nc,disparo_no		;9738
	inc de			;973a
	ld a,(de)			;973b   ; +9: x en pixeles; fuera de 0x90, no hay disparo
	exx			;973c
	add a,b			;973d   ; X del sprite = byte + x * 2
	exx			;973e
	ld (ix+009h),a		;973f
	ld (09782h),a		;9742   ; a 0x9782
	add a,000h		;9745
	cp 090h		;9747
	jr nc,disparo_no		;9749   ; X >= 0x90: fuera
	ld (ix+005h),004h		;974b   ; vida 4 pasos de 1 cuadro
	ld (ix+002h),001h		;974f
	ld (ix+001h),b		;9753   ; +1 = el numero de sprite
	ld a,b			;9756   ; su atributo de sprite (0x9781: y, x, dibujo, color) a la VRAM 0xF600
	add a,a			;9757
	ld de,07b00h		;9758
	call 04178h		;975b   ; -> f05 suma_de_a | DE = 0x7B00 + sprite * 2 (la VRAM 0xF600 + sprite * 4)
	ld hl,09781h		;975e
	ld bc,00004h		;9761   ; 4 bytes
	call 0cc3ch		;9764   ; -> f04 ram_a_vram
	ld a,(ix+001h)		;9767   ; y sus colores
	add a,a			;976a
	add a,a			;976b
	add a,a			;976c
	ld hl,07a00h		;976d   ; HL = 0x7A00 + sprite * 8 (16 bytes de colores, en la VRAM 0xF400)
	call 04173h		;9770   ; -> f05 suma_hl_a
	ld a,(09784h)		;9773   ; el color de 0x9784
	ld bc,00010h		;9776
	jp 0cc52h		;9779   ; -> f04 rellena_vram
disparo_no:		; fuera de la pantalla: no hay disparo
	ld (ix+000h),000h		;977c   ; libre otra vez
	ret			;9780

; ----------------------------------------------------------------------
; DATOS disparo_atributo: el atributo de sprite del disparo que se esta
;   poniendo (4 bytes)
;   0x9781..0x9785  (4 bytes)
DATA_disparo_atributo:
	defb 000h,000h,084h,00ah	; 9781

; ======================================================================
; CODIGO 0x9785..0x9798  (19 bytes)
; ======================================================================


cuenta_disparos:		; con f07 en los estados 7-9 (0x93C4), 0xB5A2 += 1 en BCD (sin pasar de 99)
	ld a,(093c4h)		;9785
	sub 007h		;9788
	cp 003h		;978a   ; no esta en los estados 7-9: no cuenta
	ret nc			;978c
	ld a,(0b5a2h)		;978d   ; 0xB5A2: disparos, en BCD
	add a,001h		;9790
	daa			;9792
	ret z			;9793   ; al pasar de 99 se queda
	ld (0b5a2h),a		;9794
	ret			;9797

; ----------------------------------------------------------------------
; DATOS resto_9798: nadie lo lee; 103 de 104 bytes son copia de f05+3EE8,
;   f3B+49CF (lo que habia en la memoria)
;   0x9798..0x9800  (104 bytes)
DATA_resto_9798:
	defb 02ah,000h,012h,01eh,054h,018h,02ah,022h,012h,014h,054h,048h,02ah,03ah,012h,01eh	; 9798  *...T.*"..TH*:..
	defb 054h,078h,016h,000h,010h,01eh,02ch,018h,016h,022h,010h,014h,02ch,048h,016h,03ah	; 97a8  Tx....,.."..,H.:
	defb 010h,01eh,02ch,078h,000h,000h,012h,01eh,004h,018h,000h,022h,012h,014h,004h,048h	; 97b8  ..,x......."...H
	defb 000h,03ah,012h,01eh,004h,078h,000h,0ffh,033h,0feh,009h,0fch,067h,0ffh,011h,0fch	; 97c8  .:...x..3...g...
	defb 009h,0fch,019h,0fch,031h,0fch,063h,08eh,011h,0efh,065h,06bh,039h,0ceh,066h,011h	; 97d8  ....1.c...ek9.f.
	defb 07dh,0efh,054h,06bh,055h,0ceh,013h,05bh,031h,0fch,009h,0fch,067h,0ffh,011h,0fch	; 97e8  }.TkU..[1...g...
	defb 009h,0fch,019h,0fch,031h,0fch,063h,08eh	; 97f8  ....1.c.
