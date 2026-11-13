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

; ----------------------------------------------------------------------
; DATOS leido_8000: lo nombran f0A@80C3, f0A@8109, f0A@814C (81 bytes)
;   0x8000..0x8051  (81 bytes)
DATA_leido_8000:
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8000  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8010  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8020  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8030  XXXXXXXXXXXXXXXX
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h	; 8040  XXXXXXXXXXXXXXXX
	defb 000h	; 8050

; ----------------------------------------------------------------------
; DATOS leido_8051: lo nombran f0A@80B7, f0A@80F9, f0A@80FE (2 bytes)
;   0x8051..0x8053  (2 bytes)
DATA_leido_8051:
	defb 000h,000h	; 8051

; ----------------------------------------------------------------------
; DATOS leido_8053: lo nombran f0A@80F5, f0A@8102 (2 bytes)
;   0x8053..0x8055  (2 bytes)
DATA_leido_8053:
	defb 000h,000h	; 8053

; ----------------------------------------------------------------------
; DATOS leido_8055: lo nombran f0A@80AC, f0A@80B4 (1 bytes)
;   0x8055..0x8056  (1 bytes)
DATA_leido_8055:
	defb 000h	; 8055

; ======================================================================
; CODIGO 0x8056..0x8258  (514 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CREDITOS: musica de 0x4200, pantalla, y todo lo demas por la interrupcion =====
; ----------------------------------------------------------------------
creditos:		; arranque
	ld a,001h		;8056   ; 0xDBC8 = 1
	ld (0dbc8h),a		;8058
	ld hl,04200h		;805b   ; la musica de los creditos, en 0x4200 (fichero 41), al controlador
	call 0c815h		;805e   ; -> f04 musica_hl
	call 0cd0ah		;8061   ; -> f04 sprites_fuera | sprites apagados y la pantalla borrada con el VDP
	ld hl,00000h		;8064   ; X 0, Y 0, NX y NY 0 (el maximo), color 0, pagina 0: toda la pagina 0 en negro
	ld bc,00000h		;8067
	ld a,000h		;806a
	ld d,000h		;806c
	call 0cdb7h		;806e   ; -> f04 vdp_rellena
	di			;8071
	xor a			;8072   ; 0xDBA3 = 0: la cuenta de 6 cuadros
	ld (0dba3h),a		;8073
	ld (0c657h),a		;8076   ; 0 en el codigo del cargador (0xC657)
	inc a			;8079   ; 0xDB12 = 1
	ld (0db12h),a		;807a
	inc a			;807d   ; 0xDB73 = 2: la interrupcion llama 0x819A
	ld (0db73h),a		;807e
	ld a,0ffh		;8081   ; 0xDB72: la linea del desplazamiento vertical (R23), empieza en 0xFF
	ld (0db72h),a		;8083
	ei			;8086   ; y a esperar
creditos_espera:		; todo lo hace la interrupcion
	jr creditos_espera		;8087
creditos_linea:		; cada 8 lineas de desplazamiento saca otra fila de texto (0x80AC); cada linea pinta una fila de pixeles (0x8133)
	ld a,(0db72h)		;8089   ; fila de pixeles = 0xDB72 & 7
	and 007h		;808c
	jr nz,creditos_pinta		;808e
	call descomprime		;8090   ; la 0: una fila de texto nueva
	xor a			;8093
creditos_pinta:		; A = fila de pixeles de la linea de texto
	jp pinta_fila		;8094   ; la fila A de la linea de texto, a la VRAM
descomprime_byte:		; coge el byte siguiente del texto comprimido (DE'): 0 = se acabaron los creditos
	exx			;8097   ; DE': el texto comprimido
	ld a,(de)			;8098
	exx			;8099
	or a			;809a
	jr nz,descomprime_tramo		;809b   ; un byte de control: a descomprimir
	di			;809d   ; fin: H.TIMI otra vez, 0xDB0F = 1 y aqui se queda para siempre
	ld a,0c3h		;809e
	ld (0fd9ah),a		;80a0   ; H.TIMI = jp
	ld a,001h		;80a3
	ld (0db0fh),a		;80a5   ; 0xDB0F = 1
	ei			;80a8
colgado:		; los creditos se acabaron: aqui para siempre
	jp colgado		;80a9   ; para siempre
descomprime:		; coroutina con su propia pila (0xD400): saca 0x50 bytes del texto comprimido de 0x8530 en 0x8000
	ld a,(08055h)		;80ac   ; 0x8055 = 0: la primera vez
	or a			;80af
	jp nz,descomprime_sigue		;80b0   ; ya en marcha: vuelve a donde se quedo
	inc a			;80b3   ; la primera vez: pila propia en 0xD400 y el texto en 0x8530
	ld (08055h),a		;80b4
	ld (08051h),sp		;80b7   ; guarda la pila de quien llama
	ld sp,0d400h		;80bb
	exx			;80be
	ld de,08530h		;80bf
	exx			;80c2
	ld hl,08000h		;80c3   ; la fila de texto: 0x50 bytes en 0x8000
	ld c,050h		;80c6   ; C = 0x50 bytes por fila
descomprime_tramo:		; byte positivo = N literales; con el bit 7 = repetir el siguiente N veces
	exx			;80c8   ; A = el byte de control
	ld a,(de)			;80c9
	inc de			;80ca
	exx			;80cb
	or a			;80cc
	jr z,descomprime_byte		;80cd
	jp m,descomprime_rle		;80cf   ; bit 7: repeticion
	ld b,a			;80d2   ; literales: B = cuantos
	exx			;80d3
	ld a,(de)			;80d4   ; el byte
	inc de			;80d5
	exx			;80d6
descomprime_copia:		; N bytes copiados tal cual
	ld (hl),a			;80d7
	inc hl			;80d8
	dec c			;80d9   ; 0x50 bytes: fila llena, a devolver (0x80F2)
	call z,descomprime_entrega		;80da
	djnz descomprime_copia		;80dd   ; los N
	jr descomprime_tramo		;80df   ; el byte de control siguiente
descomprime_rle:		; bit 7 del byte de control: el byte que sigue, N veces
	res 7,a		;80e1   ; N = sin el bit 7
	ld b,a			;80e3
descomprime_repite:		; el mismo byte N veces
	exx			;80e4
	ld a,(de)			;80e5   ; el byte a repetir
	inc de			;80e6
	exx			;80e7
	ld (hl),a			;80e8   ; a la fila
	inc hl			;80e9
	dec c			;80ea   ; fila llena?
	call z,descomprime_entrega		;80eb
	djnz descomprime_repite		;80ee   ; las N veces
	jr descomprime_tramo		;80f0   ; el byte de control siguiente
descomprime_entrega:		; guarda los registros y su pila, y vuelve a quien pidio la fila
	call guarda_registros		;80f2
	ld (08053h),sp		;80f5   ; su pila, para seguir despues
	ld sp,(08051h)		;80f9   ; la pila de quien llamo
	ret			;80fd
descomprime_sigue:		; vuelve a su pila y a sus registros, y sigue donde lo dejo
	ld (08051h),sp		;80fe   ; guarda la pila de quien llama
	ld sp,(08053h)		;8102
	call saca_registros		;8106   ; sus registros
	ld hl,08000h		;8109   ; fila nueva desde 0x8000
	ld c,050h		;810c
	ret			;810e
guarda_registros:		; empuja todos los registros (la direccion de vuelta va con ex (sp),hl)
	ex (sp),hl			;810f   ; la vuelta, a HL; HL, a la pila
	push de			;8110   ; DE, BC, AF
	push bc			;8111
	push af			;8112
	exx			;8113   ; los registros alternativos
	ex af,af'			;8114
	push hl			;8115   ; HL', DE', BC', AF'
	push de			;8116
	push bc			;8117
	push af			;8118
	push ix		;8119   ; IX, IY
	push iy		;811b
	exx			;811d   ; y HL', y vuelve por HL
	push hl			;811e
	exx			;811f
	ret			;8120
saca_registros:		; saca todos los registros de 0x810F
	exx			;8121   ; HL'
	pop hl			;8122
	exx			;8123
	pop iy		;8124   ; IY, IX, AF, BC, DE, HL
	pop ix		;8126
	pop af			;8128
	pop bc			;8129
	pop de			;812a
	pop hl			;812b
	exx			;812c   ; los alternativos
	ex af,af'			;812d
	pop af			;812e   ; AF, BC, DE
	pop bc			;812f
	pop de			;8130
	ex (sp),hl			;8131   ; y HL, dejando la vuelta en la pila
	ret			;8132
pinta_fila:		; la fila de pixeles A de las 64 letras de 0x8008, en la VRAM (0xDB72 - 0x20) * 0x80
	push af			;8133
	ld a,(0db72h)		;8134   ; la linea de la VRAM: (0xDB72 - 0x20) * 0x80 bytes
	sub 020h		;8137
	ld h,a			;8139
	ld l,000h		;813a
	srl h		;813c   ; HL = (0xDB72 - 0x20) * 0x80
	rr l		;813e
L_8140:
	call vram_escritura_f0A		;8140   ; direccion de escritura del VDP
pinta_fila2:		; la fila C de las 64 letras de 0x8008 en la VRAM, con C' = el puerto de datos
	ld a,(00007h)		;8143   ; C = puerto de datos del VDP
	ld c,a			;8146
	exx			;8147
	pop af			;8148   ; C = la fila de pixeles (el A de la entrada)
	ld c,a			;8149
	ld b,040h		;814a   ; 64 letras
	ld hl,08000h		;814c   ; desde 0x8008 (los 8 primeros bytes no se pintan)
	ld de,00008h		;814f
	add hl,de			;8152
pinta_letra:		; la fila de una letra: su byte de la fuente (0x8188) y 4 bytes de pixeles (0x8165)
	ld a,(hl)			;8153   ; la letra
	inc hl			;8154
	push hl			;8155
	push bc			;8156
	push de			;8157
	call fuente_byte		;8158   ; el byte de la fuente
	pop de			;815b
	ld d,a			;815c   ; D = el byte de la fila de la letra
	call pinta_8		;815d   ; 8 pixeles = 4 bytes
	pop bc			;8160
	pop hl			;8161
	djnz pinta_letra		;8162   ; las 64
	ret			;8164
pinta_8:		; 4 parejas de pixeles de D al VDP
	call pinta_2		;8165   ; tres parejas...
	call pinta_2		;8168
	call pinta_2		;816b   ; ...y la cuarta
pinta_2:		; una pareja de pixeles (0x8176) al VDP
	call pareja		;816e
	exx			;8171   ; al puerto de datos
	out (c),a		;8172   ; el byte de dos pixeles
	exx			;8174
	ret			;8175
pareja:		; dos bits de D -> un byte de dos pixeles: bit encendido = color 7, apagado = 0
	xor a			;8176
	rl d		;8177   ; el bit de la izquierda...
	rla			;8179   ; bit en el nibble alto
	rla			;817a
	rla			;817b
	rla			;817c
	rl d		;817d   ; ...y el de la derecha
	rla			;817f   ; bit en el bit 0
	ld c,a			;8180   ; A = bit izquierdo en el bit 4, derecho en el bit 0
	rl c		;8181   ; A | A<<1 | A<<2: cada bit encendido da 7 en su nibble
	or c			;8183
	rl c		;8184
	or c			;8186   ; el color 7
	ret			;8187
fuente_byte:		; A = letra (0x20-): el byte de su fila C en la fuente de 8x8 de 0x8258
	sub 020h		;8188   ; (letra - 0x20) * 8
	ld h,000h		;818a
	ld l,a			;818c
	add hl,hl			;818d
	add hl,hl			;818e
	add hl,hl			;818f
	ld b,000h		;8190   ; + fila
	add hl,bc			;8192   ; + la fila (C)
	ld bc,08258h		;8193   ; + 0x8258
	add hl,bc			;8196
	ld a,d			;8197
	ld a,(hl)			;8198   ; el byte
	ret			;8199
creditos_cuadro:		; la llama la interrupcion del cargador (0xC075) mientras 0xDB73 no es 0
	ld a,001h		;819a   ; 0xDB0F = 1 mientras se trabaja
	ld (0db0fh),a		;819c
	ld hl,0dba3h		;819f   ; cada 6 cuadros (0xDBA3)...
	inc (hl)			;81a2
	ld a,(hl)			;81a3
	sub 006h		;81a4
	jr nz,creditos_fin_cuadro		;81a6   ; aun no
	ld (hl),a			;81a8   ; 0xDBA3 = 0 otra vez
	ld hl,0db72h		;81a9   ; ...una linea mas de desplazamiento
	inc (hl)			;81ac
	call vdp_espera_f0A		;81ad   ; espera al VDP
	ld a,(00007h)		;81b0   ; R23 (desplazamiento vertical) = 0xDB72
	inc a			;81b3
	ld c,a			;81b4
	ld a,017h		;81b5   ; R17 = 0x17: los registros indirectos empiezan en R23...
	out (c),a		;81b7
	ld a,091h		;81b9
	out (c),a		;81bb   ; ...escrito en R17 (0x80 | 17)
	inc c			;81bd
	inc c			;81be
	ld a,(0db72h)		;81bf
	out (c),a		;81c2   ; por el puerto 0x9B: R23 = 0xDB72
	call creditos_linea		;81c4   ; la fila que toca
creditos_fin_cuadro:		; 0xDB0F = 0: se acabo el trabajo de este cuadro
	di			;81c7
	xor a			;81c8
	ld (0db0fh),a		;81c9   ; 0xDB0F = 0
	nop			;81cc
	ret			;81cd
ascii_a_sjis:		; SIN LLAMADA: DE = el codigo Shift-JIS de la letra ASCII A (espacio y comillas 0x8140, coma 0x8143)
	cp 022h		;81ce   ; comillas y espacio: 0x8140; coma: 0x8143
	ld de,l8140h		;81d0
	ret z			;81d3   ; espacio: 0x8140 (el espacio de Shift-JIS)
	cp 020h		;81d4
	ld de,l8140h		;81d6
	ret z			;81d9
	cp 02ch		;81da
	ld de,pinta_fila2		;81dc
	ret z			;81df   ; coma: 0x8143
	push hl			;81e0
	sub 030h		;81e1   ; cifras: 0x824F (el 0 de Shift-JIS) + cifra
	jp c,ascii_no		;81e3
	cp 00ah		;81e6
	jr nc,L_81F0		;81e8   ; de 0 a 9
	ld e,a			;81ea
	ld hl,vram_escritura_f0A2		;81eb
	jr ascii_suma		;81ee   ; la cifra en el Shift-JIS de 0x824F + cifra
L_81F0:
	sub 011h		;81f0   ; letras: 0x8260 (la A de Shift-JIS) + letra
	cp 020h		;81f2   ; menos de 0x20: mayuscula (0 = la A)
	jr c,ascii_letra		;81f4
	sub 020h		;81f6   ; minuscula: 0x20 menos
ascii_letra:		; A = letra 0-25: 0x8260 + A (A mayuscula de Shift-JIS); otra cosa, fuera
	cp 01ah		;81f8   ; mas de la Z: no es letra
	ccf			;81fa
	jp c,ascii_no		;81fb
	ld e,a			;81fe
	ld hl,08260h		;81ff   ; la A de Shift-JIS
ascii_suma:		; DE = HL + E: el codigo Shift-JIS
	ld d,000h		;8202
	add hl,de			;8204
	ex de,hl			;8205   ; DE = el codigo
	pop hl			;8206
	ret			;8207
ascii_no:		; no es letra: quita la vuelta de la pila
	inc sp			;8208   ; sale dos niveles
	inc sp			;8209
	ret			;820a
vdp_espera_f0A:		; espera a que el VDP acabe su orden (registro de estado 2, bit 0)
	ld a,002h		;820b   ; registro de estado 2
	call vdp_estado_f0A		;820d
	rra			;8210
	jp c,vdp_espera_f0A		;8211   ; ocupado: otra vez
	ret			;8214
vdp_estado_f0A:		; lee el registro de estado A del VDP (R15 = A y otra vez a 0)
	push bc			;8215
	push hl			;8216
	ld hl,(00006h)		;8217   ; C = puerto de control (0x99), L = puerto de estado
	inc h			;821a
	inc l			;821b
	ld c,h			;821c
	di			;821d   ; R15 = A
	out (c),a		;821e
	ld a,08fh		;8220
	out (c),a		;8222   ; R15
	ld c,l			;8224
	in a,(c)		;8225   ; lee el estado
	push af			;8227
	xor a			;8228   ; R15 = 0
	ld c,h			;8229
	out (c),a		;822a
	ld a,08fh		;822c
	out (c),a		;822e   ; R15
	pop af			;8230
	pop hl			;8231
	pop bc			;8232
	ret			;8233
vram_escritura_f0A:		; direccion de escritura del VDP: HL * 2 (R14 = los 3 bits altos)
	push bc			;8234
	ld a,(00007h)		;8235   ; C = puerto de control
	inc a			;8238
	ld c,a			;8239
	ld a,h			;823a   ; R14 = bits 14-16
	rlca			;823b
	rlca			;823c
	rlca			;823d
	and 007h		;823e
	di			;8240
	out (c),a		;8241
	ld a,08eh		;8243   ; R14
	out (c),a		;8245
	ld a,l			;8247   ; los 14 bits bajos, con el bit de escribir
	sla a		;8248
	out (c),a		;824a
	ld a,h			;824c
	rl a		;824d
vram_escritura_f0A2:		; bits 8-13 de la direccion, con el bit de escribir
	and 03fh		;824f   ; (0x81EB pone 0x824F en HL: es el codigo Shift-JIS de la cifra 0, no una direccion)
	or 040h		;8251
	out (c),a		;8253   ; bits 8-13 con el bit de escribir (0x40)
	pop bc			;8255
	ei			;8256
	ret			;8257

; ----------------------------------------------------------------------
; DATOS fuente_8258: la fuente de 8x8 empieza en 0x8258 (0x8188: (A - 0x20) *
;   8) (8 bytes)
;   0x8258..0x8260  (8 bytes)
DATA_fuente_8258:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8258  ........

; ----------------------------------------------------------------------
; DATOS leido_8260: lo nombran f0A@81FF (720 bytes)
;   0x8260..0x8530  (720 bytes)
DATA_leido_8260:
	defb 008h,008h,008h,008h,000h,000h,008h,000h,024h,024h,024h,000h,000h,000h,000h,000h	; 8260  ........$$$.....
	defb 0ffh,024h,07eh,024h,07eh,024h,024h,000h,008h,01eh,028h,01ch,00ah,03ch,008h,000h	; 8270  .$~$~$$...(..<..
	defb 000h,062h,064h,008h,010h,026h,046h,000h,030h,048h,048h,030h,04ah,044h,03ah,000h	; 8280  .bd..&F.0HH0JD:.
	defb 004h,008h,010h,000h,000h,000h,000h,000h,004h,008h,010h,010h,010h,008h,004h,000h	; 8290  ................
	defb 020h,010h,008h,008h,008h,010h,020h,000h,008h,02ah,01ch,03eh,01ch,02ah,008h,000h	; 82a0   ..... ..*.>.*..
	defb 000h,008h,008h,03eh,008h,008h,000h,000h,000h,000h,000h,000h,000h,008h,008h,010h	; 82b0  ...>............
	defb 000h,000h,000h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,000h	; 82c0  ...~............
	defb 000h,002h,004h,008h,010h,020h,040h,000h,03ch,042h,046h,05ah,062h,042h,03ch,000h	; 82d0  ..... @.<BFZbB<.
	defb 008h,018h,028h,008h,008h,008h,03eh,000h,03ch,042h,002h,00ch,030h,040h,07eh,000h	; 82e0  ..(...>.<B..0@~.
	defb 0ffh,042h,002h,01ch,002h,042h,03ch,000h,004h,00ch,014h,024h,07eh,004h,004h,000h	; 82f0  .B...B<....$~...
	defb 07eh,040h,078h,004h,002h,044h,038h,000h,01ch,020h,040h,07ch,042h,042h,03ch,000h	; 8300  ~@x..D8.. @|BB<.
	defb 07eh,042h,004h,008h,010h,010h,010h,000h,03ch,042h,042h,03ch,042h,042h,03ch,000h	; 8310  ~B......<BB<BB<.
	defb 03ch,042h,042h,03eh,002h,004h,038h,000h,000h,000h,008h,000h,000h,008h,000h,000h	; 8320  <BB>..8.........
	defb 000h,000h,008h,000h,000h,008h,008h,010h,00eh,018h,030h,060h,030h,018h,00eh,000h	; 8330  ..........0`0...
	defb 000h,000h,07eh,000h,07eh,000h,000h,000h,070h,018h,00ch,006h,00ch,018h,070h,000h	; 8340  ..~.~...p.....p.
	defb 03ch,042h,002h,00ch,010h,000h,010h,000h,01ch,022h,04ah,056h,04ch,020h,01eh,000h	; 8350  <B......."JVL ..
	defb 018h,024h,042h,07eh,042h,042h,042h,000h,07ch,022h,022h,03ch,022h,022h,07ch,000h	; 8360  .$B~BBB.|""<""|.
	defb 01ch,022h,040h,040h,040h,022h,01ch,000h,078h,024h,022h,022h,022h,024h,078h,000h	; 8370  ."@@@"..x$"""$x.
	defb 07eh,040h,040h,078h,040h,040h,07eh,000h,07eh,040h,040h,078h,040h,040h,040h,000h	; 8380  ~@@x@@~.~@@x@@@.
	defb 01ch,022h,040h,04eh,042h,022h,01ch,000h,042h,042h,042h,07eh,042h,042h,042h,000h	; 8390  ."@NB"..BBB~BBB.
	defb 01ch,008h,008h,008h,008h,008h,01ch,000h,00eh,004h,004h,004h,004h,044h,038h,000h	; 83a0  .............D8.
	defb 042h,044h,048h,070h,048h,044h,042h,000h,040h,040h,040h,040h,040h,040h,07eh,000h	; 83b0  BDHpHDB.@@@@@@~.
	defb 042h,066h,05ah,05ah,042h,042h,042h,000h,042h,062h,052h,04ah,046h,042h,042h,000h	; 83c0  BfZZBBB.BbRJFBB.
	defb 018h,024h,042h,042h,042h,024h,018h,000h,07ch,042h,042h,07ch,040h,040h,040h,000h	; 83d0  .$BBB$..|BB|@@@.
	defb 018h,024h,042h,042h,04ah,024h,01ah,000h,07ch,042h,042h,07ch,048h,044h,042h,000h	; 83e0  .$BBJ$..|BB|HDB.
	defb 03ch,042h,040h,03ch,002h,042h,03ch,000h,03eh,008h,008h,008h,008h,008h,008h,000h	; 83f0  <B@<.B<.>.......
	defb 042h,042h,042h,042h,042h,042h,03ch,000h,042h,042h,042h,024h,024h,018h,018h,000h	; 8400  BBBBBB<.BBB$$...
	defb 042h,042h,042h,05ah,05ah,066h,042h,000h,042h,042h,024h,018h,024h,042h,042h,000h	; 8410  BBBZZfB.BB$.$BB.
	defb 022h,022h,022h,01ch,008h,008h,008h,000h,07eh,002h,004h,018h,020h,040h,07eh,000h	; 8420  """.....~... @~.
	defb 03ch,020h,020h,020h,020h,020h,03ch,000h,022h,022h,014h,03eh,008h,03eh,008h,000h	; 8430  <     <."".>.>..
	defb 03ch,004h,004h,004h,004h,004h,03ch,000h,008h,014h,022h,000h,000h,000h,000h,000h	; 8440  <.....<...".....
	defb 000h,000h,000h,000h,000h,000h,07eh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8450  ......~.........
	defb 000h,000h,03ch,004h,03ch,044h,03ah,000h,040h,040h,05ch,062h,042h,062h,05ch,000h	; 8460  ..<.<D:.@@\bBb\.
	defb 000h,000h,03ch,042h,040h,042h,03ch,000h,002h,002h,03ah,046h,042h,046h,03ah,000h	; 8470  ..<B@B<...:FBF:.
	defb 000h,000h,03ch,042h,07eh,040h,03ch,000h,00ch,012h,010h,07ch,010h,010h,010h,000h	; 8480  ..<B~@<....|....
	defb 000h,000h,03ah,046h,046h,03ah,002h,03ch,040h,040h,05ch,062h,042h,042h,042h,000h	; 8490  ..:FF:.<@@\bBBB.
	defb 008h,000h,018h,008h,008h,008h,01ch,000h,004h,000h,00ch,004h,004h,004h,044h,038h	; 84a0  ..............D8
	defb 040h,040h,044h,048h,050h,068h,044h,000h,018h,008h,008h,008h,008h,008h,01ch,000h	; 84b0  @@DHPhD.........
	defb 000h,000h,076h,049h,049h,049h,049h,000h,000h,000h,05ch,062h,042h,042h,042h,000h	; 84c0  ..vIIII...\bBBB.
	defb 000h,000h,03ch,042h,042h,042h,03ch,000h,000h,000h,05ch,062h,062h,05ch,040h,040h	; 84d0  ..<BBB<...\bb\@@
	defb 000h,000h,03ah,046h,046h,03ah,002h,002h,000h,000h,05ch,062h,040h,040h,040h,000h	; 84e0  ..:FF:....\b@@@.
	defb 000h,000h,03eh,040h,03ch,002h,07ch,000h,010h,010h,07ch,010h,010h,012h,00ch,000h	; 84f0  ..>@<.|...|.....
	defb 000h,000h,042h,042h,042h,046h,03ah,000h,000h,000h,042h,042h,042h,024h,018h,000h	; 8500  ..BBBF:...BBB$..
	defb 000h,000h,041h,049h,049h,049h,036h,000h,000h,000h,042h,024h,018h,024h,042h,000h	; 8510  ..AIII6...B$.$B.
	defb 000h,000h,042h,042h,046h,03ah,002h,03ch,000h,000h,07eh,004h,018h,020h,07eh,000h	; 8520  ..BBF:.<..~.. ~.

; ----------------------------------------------------------------------
; DATOS leido_8530: lo nombran f0A@80BF (5378 bytes)
;   0x8530..0x9a32  (5378 bytes)
DATA_leido_8530:
	defb 01eh,020h,08ah,022h,043h,048h,041h,052h,041h,043h,054h,045h,052h,003h,020h,085h	; 8530  . ."CHARACTER. .
	defb 055h,04eh,049h,054h,022h,07fh,020h,07fh,020h,02ch,020h,08ch,043h,068h,069h,065h	; 8540  UNIT". . , .Chie
	defb 066h,020h,045h,064h,069h,074h,06fh,072h,003h,020h,088h,04eh,02eh,04dh,041h,054h	; 8550  f Editor. .N.MAT
	defb 053h,055h,049h,048h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h	; 8560  SUIH .H.KOJIMA.
	defb 07fh,020h,033h,020h,08ah,02dh,020h,044h,045h,053h,049h,047h,04eh,020h,02dh,07fh	; 8570  . 3 .- DESIGN -.
	defb 020h,00bh,020h,090h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h,044h,065h	; 8580   . .Character De
	defb 073h,069h,067h,06eh,003h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h	; 8590  sign. .T.KINOSHI
	defb 054h,041h,07bh,020h,097h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h,045h	; 85a0  TA{ .Character E
	defb 073h,074h,061h,062h,06ch,069h,073h,068h,06dh,065h,06eh,074h,003h,020h,088h,048h	; 85b0  stablishment. .H
	defb 02eh,04bh,04fh,04ah,049h,04dh,041h,048h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh	; 85c0  .KOJIMAH .T.KINO
	defb 053h,048h,049h,054h,041h,079h,020h,099h,042h,061h,063h,06bh,020h,047h,072h,06fh	; 85d0  SHITAy .Back Gro
	defb 075h,06eh,064h,020h,045h,073h,074h,061h,062h,06ch,069h,073h,068h,06dh,065h,06eh	; 85e0  und Establishmen
	defb 074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,048h,020h,08bh,054h	; 85f0  t. .H.KOJIMAH .T
	defb 02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,002h,020h,091h,042h	; 8600  .KINOSHITA. . .B
	defb 061h,063h,06bh,067h,072h,06fh,075h,06eh,064h,020h,044h,065h,073h,069h,067h,06eh	; 8610  ackground Design
	defb 003h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07ah,020h	; 8620  . .T.KINOSHITAz
	defb 098h,04dh,065h,063h,068h,061h,06eh,069h,063h,061h,06ch,020h,045h,073h,074h,061h	; 8630  .Mechanical Esta
	defb 062h,06ch,069h,073h,068h,06dh,065h,06eh,074h,003h,020h,086h,059h,02eh,04fh,048h	; 8640  blishment. .Y.OH
	defb 054h,041h,04ah,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,005h	; 8650  TAJ .H.KOJIMA. .
	defb 020h,091h,04dh,065h,063h,068h,061h,06eh,069h,063h,061h,06ch,020h,044h,065h,073h	; 8660   .Mechanical Des
	defb 069h,067h,06eh,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,07fh,020h,07fh,020h	; 8670  ign. .Y.OHTA. .
	defb 033h,020h,08eh,02dh,020h,043h,04fh,04eh,054h,049h,04eh,055h,049h,054h,059h,020h	; 8680  3 .- CONTINUITY
	defb 02dh,07fh,020h,006h,020h,093h,050h,06ch,061h,06eh,06eh,069h,06eh,067h,020h,043h	; 8690  -. . .Planning C
	defb 06fh,06eh,074h,069h,06eh,075h,069h,074h,079h,003h,020h,088h,048h,02eh,04bh,04fh	; 86a0  ontinuity. .H.KO
	defb 04ah,049h,04dh,041h,07fh,020h,004h,020h,092h,050h,069h,063h,074h,075h,072h,065h	; 86b0  JIMA. . .Picture
	defb 020h,043h,06fh,06eh,074h,069h,06eh,075h,069h,074h,079h,003h,020h,08bh,054h,02eh	; 86c0   Continuity. .T.
	defb 04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,003h,020h,090h,04fh,072h	; 86d0  KINOSHITA. . .Or
	defb 069h,067h,069h,06eh,061h,06ch,020h,050h,069h,063h,074h,075h,072h,065h,003h,020h	; 86e0  iginal Picture.
	defb 08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,00dh,020h	; 86f0  .T.KINOSHITA. .
	defb 086h,04ch,061h,079h,06fh,075h,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h	; 8700  .Layout. .H.KOJI
	defb 04dh,041h,048h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h	; 8710  MAH .T.KINOSHITA
	defb 07fh,020h,00ah,020h,089h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,003h,020h	; 8720  . . .Animation.
	defb 086h,059h,02eh,04fh,048h,054h,041h,04ah,020h,088h,04eh,02eh,04dh,041h,054h,053h	; 8730  .Y.OHTAJ .N.MATS
	defb 055h,049h,048h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h	; 8740  UIH .T.KINOSHITA
	defb 07fh,020h,07fh,020h,02bh,020h,096h,02dh,020h,044h,049h,047h,049h,054h,049h,05ah	; 8750  . . + .- DIGITIZ
	defb 045h,044h,020h,053h,055h,050h,050h,04fh,052h,054h,020h,020h,02dh,07dh,020h,096h	; 8760  ED SUPPORT  -} .
	defb 04fh,072h,069h,067h,069h,06eh,061h,06ch,020h,050h,069h,063h,074h,075h,072h,065h	; 8770  Original Picture
	defb 020h,049h,06eh,070h,075h,074h,003h,020h,088h,059h,02eh,04dh,049h,04eh,041h,04dh	; 8780   Input. .Y.MINAM
	defb 049h,048h,020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh	; 8790  IH .N.MATSUI/Y.O
	defb 048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,035h	; 87a0  HTA/T.KINOSHITA5
	defb 020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,00bh,020h,08ch,053h,063h	; 87b0   .M.OZAWA. . .Sc
	defb 065h,06eh,065h,020h,04bh,065h,065h,070h,065h,072h,003h,020h,089h,053h,02eh,049h	; 87c0  ene Keeper. .S.I
	defb 057h,041h,04dh,04fh,054h,04fh,07fh,020h,008h,020h,08dh,042h,061h,073h,069h,063h	; 87d0  WAMOTO. . .Basic
	defb 020h,044h,072h,061h,077h,069h,06eh,067h,003h,020h,088h,059h,02eh,04dh,049h,04eh	; 87e0   Drawing. .Y.MIN
	defb 041h,04dh,049h,048h,020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h	; 87f0  AMIH .N.MATSUI/Y
	defb 02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h	; 8800  .OHTA/T.KINOSHIT
	defb 041h,06bh,020h,097h,049h,06eh,074h,065h,072h,02dh,043h,06fh,06dh,070h,075h,074h	; 8810  Ak .Inter-Comput
	defb 065h,072h,020h,054h,072h,061h,06eh,073h,066h,065h,072h,003h,020h,088h,059h,02eh	; 8820  er Transfer. .Y.
	defb 04dh,049h,04eh,041h,04dh,049h,048h,020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h	; 8830  MINAMIH .N.MATSU
	defb 049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h	; 8840  I/Y.OHTA/T.KINOS
	defb 048h,049h,054h,041h,035h,020h,09bh,048h,02eh,046h,055h,04bh,055h,049h,028h,066h	; 8850  HITA5 .H.FUKUI(f
	defb 06fh,072h,020h,04dh,053h,058h,029h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h	; 8860  or MSX)/K.TOYOHA
	defb 052h,041h,072h,020h,090h,04ch,061h,062h,065h,06ch,020h,04dh,061h,06eh,061h,067h	; 8870  RAr .Label Manag
	defb 065h,06dh,065h,06eh,074h,003h,020h,089h,053h,02eh,049h,057h,041h,04dh,04fh,054h	; 8880  ement. .S.IWAMOT
	defb 04fh,07fh,020h,07fh,020h,029h,020h,09dh,02dh,020h,043h,048h,041h,052h,041h,043h	; 8890  O. . ) .- CHARAC
	defb 054h,045h,052h,020h,054h,04fh,04fh,04ch,020h,050h,052h,04fh,047h,052h,041h,04dh	; 88a0  TER TOOL PROGRAM
	defb 049h,04eh,047h,020h,02dh,07fh,020h,00fh,020h,082h,058h,034h,003h,020h,097h,053h	; 88b0  ING -. . .X4. .S
	defb 02eh,059h,04fh,053h,048h,049h,04bh,041h,057h,041h,020h,028h,050h,052h,04fh,04ah	; 88c0  .YOSHIKAWA (PROJ
	defb 045h,043h,054h,020h,035h,029h,02fh,020h,087h,058h,035h,020h,02fh,020h,058h,036h	; 88d0  ECT 5)/ .X5 / X6
	defb 003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,042h,020h,084h,043h,058h,05fh	; 88e0  . .H.FUKUIB .CX_
	defb 031h,003h,020h,08eh,050h,052h,04fh,04ah,045h,043h,054h,020h,031h,020h,074h,065h	; 88f0  1. .PROJECT 1 te
	defb 061h,06dh,07fh,020h,07fh,020h,028h,020h,094h,02dh,020h,044h,049h,047h,049h,054h	; 8900  am. . ( .- DIGIT
	defb 049h,05ah,045h,044h,020h,045h,046h,046h,045h,043h,054h,020h,02dh,07fh,020h,005h	; 8910  IZED EFFECT -. .
	defb 020h,091h,042h,061h,063h,06bh,067h,072h,06fh,075h,06eh,064h,020h,044h,065h,073h	; 8920   .Background Des
	defb 069h,067h,06eh,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,04ah,020h,094h,04eh	; 8930  ign. .Y.OHTAJ .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h	; 8940  .MATSUI/T.KINOSH
	defb 049h,054h,041h,079h,020h,090h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h	; 8950  ITAy .Character
	defb 044h,065h,073h,069h,067h,06eh,003h,020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h	; 8960  Design. .T.KINOS
	defb 048h,049h,054h,041h,045h,020h,08fh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh	; 8970  HITAE .N.MATSUI/
	defb 059h,02eh,04fh,048h,054h,041h,07eh,020h,090h,041h,06eh,069h,06dh,061h,074h,069h	; 8980  Y.OHTA~ .Animati
	defb 06fh,06eh,020h,044h,065h,073h,069h,067h,06eh,003h,020h,086h,059h,02eh,04fh,048h	; 8990  on Design. .Y.OH
	defb 054h,041h,04ah,020h,094h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,054h,02eh	; 89a0  TAJ .N.MATSUI/T.
	defb 04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,06eh,020h,09bh,053h,046h,058h,020h	; 89b0  KINOSHITAn .SFX
	defb 028h,073h,070h,065h,063h,069h,061h,06ch,020h,065h,066h,066h,065h,063h,074h,029h	; 89c0  (special effect)
	defb 020h,044h,065h,073h,069h,067h,06eh,003h,020h,09bh,04eh,02eh,04dh,041h,054h,053h	; 89d0   Design. .N.MATS
	defb 055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh	; 89e0  UI/Y.OHTA/T.KINO
	defb 053h,048h,049h,054h,041h,064h,020h,09eh,041h,073h,073h,069h,073h,074h,061h,06eh	; 89f0  SHITAd .Assistan
	defb 074h,020h,066h,06fh,072h,020h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h	; 8a00  t for Character
	defb 044h,065h,073h,069h,067h,06eh,003h,020h,09ah,059h,02eh,04dh,049h,04eh,041h,04dh	; 8a10  Design. .Y.MINAM
	defb 049h,02fh,04dh,02eh,053h,041h,04bh,055h,052h,041h,049h,02fh,04dh,02eh,053h,048h	; 8a20  I/M.SAKURAI/M.SH
	defb 049h,04bh,055h,036h,020h,09bh,054h,02eh,04eh,049h,053h,048h,049h,04fh,02fh,043h	; 8a30  IKU6 .T.NISHIO/C
	defb 02eh,04dh,041h,054h,053h,055h,044h,041h,02fh,04bh,02eh,054h,045h,052h,041h,044h	; 8a40  .MATSUDA/K.TERAD
	defb 041h,065h,020h,09dh,043h,06fh,06ch,06fh,075h,072h,020h,043h,06fh,02dh,06fh,072h	; 8a50  Ae .Colour Co-or
	defb 064h,069h,06eh,061h,074h,069h,06fh,06eh,020h,044h,065h,073h,069h,067h,06eh,065h	; 8a60  dination Designe
	defb 072h,003h,020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh	; 8a70  r. .N.MATSUI/Y.O
	defb 048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,06dh	; 8a80  HTA/T.KINOSHITAm
	defb 020h,095h,043h,06fh,06ch,06fh,075h,072h,020h,043h,068h,061h,072h,074h,020h,044h	; 8a90   .Colour Chart D
	defb 065h,073h,069h,067h,06eh,065h,072h,003h,020h,089h,053h,02eh,049h,057h,041h,04dh	; 8aa0  esigner. .S.IWAM
	defb 04fh,054h,04fh,07fh,020h,007h,020h,08eh,053h,070h,065h,063h,069h,061h,06ch,020h	; 8ab0  OTO. . .Special
	defb 054h,068h,061h,06eh,06bh,073h,003h,020h,086h,043h,04fh,04fh,04eh,049h,045h,07fh	; 8ac0  Thanks. .COONIE.
	defb 020h,07fh,020h,036h,020h,088h,02dh,020h,04ch,04fh,047h,04fh,020h,02dh,07fh,020h	; 8ad0   . 6 .- LOGO -.
	defb 010h,020h,08ch,054h,069h,074h,06ch,065h,020h,044h,065h,073h,069h,067h,06eh,003h	; 8ae0  . .Title Design.
	defb 020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,00ah,020h,08dh,054h,069h	; 8af0   .N.SATOU. . .Ti
	defb 074h,06ch,065h,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,091h,04eh,02eh	; 8b00  tle Concept. .N.
	defb 04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,066h	; 8b10  MATSUI/H.KOJIMAf
	defb 020h,000h,015h,020h,091h,054h,069h,074h,06ch,065h,020h,044h,069h,067h,069h,074h	; 8b20   .. .Title Digit
	defb 061h,069h,07ah,069h,06eh,067h,003h,020h,086h,059h,02eh,04fh,048h,054h,041h,07dh	; 8b30  aizing. .Y.OHTA}
	defb 020h,09ah,054h,065h,061h,06dh,02dh,04ch,06fh,067h,06fh,020h,044h,065h,073h,069h	; 8b40   .Team-Logo Desi
	defb 067h,06eh,020h,02fh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,088h,04eh	; 8b50  gn / Concept. .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,048h,020h,089h,04dh,02eh,053h,041h,04bh,055h	; 8b60  .MATSUIH .M.SAKU
	defb 052h,041h,049h,07fh,020h,003h,020h,092h,04ah,075h,06eh,06bh,065h,072h,020h,06dh	; 8b70  RAI. . .Junker m
	defb 061h,072h,06bh,020h,044h,065h,073h,069h,067h,06eh,003h,020h,086h,059h,02eh,04fh	; 8b80  ark Design. .Y.O
	defb 048h,054h,041h,07fh,020h,005h,020h,093h,04ah,075h,06eh,06bh,065h,072h,020h,06dh	; 8b90  HTA. . .Junker m
	defb 061h,072h,06bh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,088h,048h,02eh	; 8ba0  ark Concept. .H.
	defb 04bh,04fh,04ah,049h,04dh,041h,07fh,020h,00bh,020h,08bh,04bh,06fh,06eh,061h,06dh	; 8bb0  KOJIMA. . .Konam
	defb 069h,020h,04ch,06fh,067h,06fh,003h,020h,092h,04eh,02eh,04dh,041h,054h,053h,055h	; 8bc0  i Logo. .N.MATSU
	defb 049h,02fh,04dh,02eh,053h,041h,04bh,055h,052h,041h,049h,07fh,020h,002h,020h,08ah	; 8bd0  I/M.SAKURAI. . .
	defb 054h,065h,06ch,06fh,070h,020h,04ch,06fh,067h,06fh,003h,020h,092h,04eh,02eh,04dh	; 8be0  Telop Logo. .N.M
	defb 041h,054h,053h,055h,049h,02fh,04dh,02eh,053h,041h,04bh,055h,052h,041h,049h,07fh	; 8bf0  ATSUI/M.SAKURAI.
	defb 020h,07fh,020h,023h,020h,097h,02dh,020h,053h,04eh,041h,054h,043h,048h,045h,052h	; 8c00   . # .- SNATCHER
	defb 020h,04eh,045h,057h,053h,020h,050h,041h,050h,045h,052h,020h,02dh,07fh,020h,00dh	; 8c10   NEWS PAPER -. .
	defb 020h,087h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,088h,048h,02eh,04bh,04fh	; 8c20   .Concept. .H.KO
	defb 04ah,049h,04dh,041h,07fh,020h,096h,020h,053h,06eh,061h,074h,063h,068h,065h,072h	; 8c30  JIMA. . Snatcher
	defb 020h,04dh,06fh,064h,065h,06ch,02dh,04dh,061h,06bh,069h,06eh,067h,003h,020h,086h	; 8c40   Model-Making. .
	defb 059h,02eh,04fh,048h,054h,041h,07fh,020h,015h,020h,083h,050h,069h,078h,003h,020h	; 8c50  Y.OHTA. . .Pix.
	defb 091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h	; 8c60  .N.MATSUI/H.KOJI
	defb 04dh,041h,07fh,020h,003h,020h,08ah,044h,069h,067h,069h,074h,069h,07ah,069h,06eh	; 8c70  MA. . .Digitizin
	defb 067h,003h,020h,098h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh	; 8c80  g. .N.MATSUI/H.K
	defb 04fh,04ah,049h,04dh,041h,02fh,059h,02eh,04fh,048h,054h,041h,07fh,020h,07fh,020h	; 8c90  OJIMA/Y.OHTA. .
	defb 01fh,020h,092h,02dh,020h,04dh,053h,058h,020h,043h,04fh,04eh,056h,045h,052h,053h	; 8ca0  . .- MSX CONVERS
	defb 049h,04fh,04eh,020h,02dh,07bh,020h,09bh,043h,068h,065h,069h,065h,066h,020h,045h	; 8cb0  ION -{ .Cheief E
	defb 064h,069h,074h,06fh,072h,020h,046h,06fh,072h,020h,043h,068h,061h,072h,061h,063h	; 8cc0  ditor For Charac
	defb 074h,065h,072h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,07fh,020h	; 8cd0  ter. .N.MATSUI.
	defb 006h,020h,090h,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,020h,053h,068h	; 8ce0  . .Conversion Sh
	defb 065h,065h,074h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,07fh,020h	; 8cf0  eet. .N.MATSUI.
	defb 005h,020h,091h,043h,06fh,06ch,06fh,075h,072h,020h,053h,065h,070h,061h,072h,061h	; 8d00  . .Colour Separa
	defb 074h,069h,06fh,06eh,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,07dh	; 8d10  tion. .N.MATSUI}
	defb 020h,098h,054h,072h,061h,06eh,073h,066h,065h,072h,020h,026h,020h,050h,06fh,073h	; 8d20   .Transfer & Pos
	defb 074h,02dh,048h,061h,06eh,064h,06ch,069h,06eh,067h,003h,020h,091h,04eh,02eh,04dh	; 8d30  t-Handling. .N.M
	defb 041h,054h,053h,055h,049h,02fh,059h,02eh,04dh,049h,04eh,041h,04dh,049h,07eh,020h	; 8d40  ATSUI/Y.MINAMI~
	defb 08eh,053h,070h,065h,063h,069h,061h,06ch,020h,055h,073h,065h,020h,06fh,066h,003h	; 8d50  .Special Use of.
	defb 020h,08dh,069h,06dh,061h,067h,065h,020h,073h,063h,061h,06eh,06eh,065h,072h,07fh	; 8d60   .image scanner.
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 8d70   . . . . . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,006h,020h,088h,022h,043h,04fh,04dh	; 8d80   . . . . . ."COM
	defb 04dh,041h,04eh,044h,003h,020h,085h,055h,04eh,049h,054h,022h,07fh,020h,07fh,020h	; 8d90  MAND. .UNIT". .
	defb 01bh,020h,09eh,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,020h	; 8da0  . .Chief Editor
	defb 066h,06fh,072h,020h,047h,061h,06dh,065h,020h,053h,063h,065h,06eh,061h,072h,069h	; 8db0  for Game Scenari
	defb 06fh,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,07fh,020h	; 8dc0  o. .H.KOJIMA. .
	defb 02ch,020h,08bh,047h,061h,06dh,065h,020h,044h,065h,073h,069h,067h,06eh,003h,020h	; 8dd0  , .Game Design.
	defb 088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,00eh,020h,088h,053h,063h	; 8de0  .H.KOJIMA. . .Sc
	defb 065h,06eh,061h,072h,069h,06fh,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh	; 8df0  enario. .H.KOJIM
	defb 041h,07fh,020h,096h,020h,041h,064h,076h,065h,06eh,074h,075h,072h,065h,02dh,046h	; 8e00  A. . Adventure-F
	defb 06ch,06fh,077h,020h,044h,065h,073h,069h,067h,06eh,003h,020h,088h,048h,02eh,04bh	; 8e10  low Design. .H.K
	defb 04fh,04ah,049h,04dh,041h,07eh,020h,097h,043h,06fh,06eh,076h,065h,072h,073h,061h	; 8e20  OJIMA~ .Conversa
	defb 074h,069h,06fh,06eh,02dh,044h,061h,074h,061h,020h,069h,06eh,070h,075h,074h,003h	; 8e30  tion-Data input.
	defb 020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,048h,020h,089h,053h,02eh,049h	; 8e40   .H.KOJIMAH .S.I
	defb 057h,041h,04dh,04fh,054h,04fh,047h,020h,09bh,04eh,02eh,04dh,041h,054h,053h,055h	; 8e50  WAMOTOG .N.MATSU
	defb 049h,02fh,059h,02eh,04fh,048h,054h,041h,02fh,054h,02eh,04bh,049h,04eh,04fh,053h	; 8e60  I/Y.OHTA/T.KINOS
	defb 048h,049h,054h,041h,035h,020h,096h,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h	; 8e70  HITA5 .K.TOYOHAR
	defb 041h,02fh,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,069h,020h,09eh	; 8e80  A/Y.NAKANISHIi .
	defb 041h,064h,076h,065h,06eh,074h,075h,072h,065h,020h,04ch,061h,06eh,067h,075h,061h	; 8e90  Adventure Langua
	defb 067h,065h,028h,041h,056h,047h,031h,029h,044h,065h,073h,069h,067h,06eh,003h,020h	; 8ea0  ge(AVG1)Design.
	defb 088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,009h,020h,08dh,053h,074h	; 8eb0  .T.ADACHI. . .St
	defb 06fh,072h,079h,020h,043h,06fh,06dh,06dh,061h,06eh,064h,003h,020h,088h,048h,02eh	; 8ec0  ory Command. .H.
	defb 04bh,04fh,04ah,049h,04dh,041h,07fh,020h,009h,020h,08dh,043h,06fh,06dh,06dh,061h	; 8ed0  KOJIMA. . .Comma
	defb 06eh,064h,020h,049h,06eh,070h,075h,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah	; 8ee0  nd Input. .H.KOJ
	defb 049h,04dh,041h,077h,020h,09eh,043h,068h,061h,072h,061h,063h,074h,065h,072h,02fh	; 8ef0  IMAw .Character/
	defb 041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,02fh,053h,06fh,075h,06eh,064h,020h	; 8f00  Animation/Sound
	defb 043h,061h,06ch,06ch,003h,020h,093h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,02fh	; 8f10  Call. .H.KOJIMA/
	defb 04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,07fh,020h,07fh,020h,027h,020h	; 8f20  K.TOYOHARA. . '
	defb 08ch,02dh,020h,054h,052h,053h,04eh,053h,046h,045h,052h,020h,02dh,07fh,020h,00ah	; 8f30  .- TRSNSFER -. .
	defb 020h,090h,054h,072h,061h,06eh,073h,066h,065h,072h,02dh,050h,072h,06fh,067h,072h	; 8f40   .Transfer-Progr
	defb 061h,06dh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,006h	; 8f50  am. .T.ADACHI. .
	defb 020h,090h,052h,065h,06eh,075h,06dh,062h,065h,072h,02dh,050h,072h,06fh,067h,072h	; 8f60   .Renumber-Progr
	defb 061h,06dh,003h,020h,094h,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h	; 8f70  am. .Y.NAKANISHI
	defb 02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07eh,020h,08bh,052h,065h,06eh,075h	; 8f80  /T.ADACHI~ .Renu
	defb 06dh,062h,065h,072h,069h,06eh,067h,003h,020h,096h,059h,02eh,04eh,041h,04bh,041h	; 8f90  mbering. .Y.NAKA
	defb 04eh,049h,053h,048h,049h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h	; 8fa0  NISHI/K.TOYOHARA
	defb 077h,020h,090h,043h,06fh,06dh,06dh,061h,06eh,064h,02dh,054h,072h,061h,06eh,073h	; 8fb0  w .Command-Trans
	defb 066h,065h,072h,003h,020h,08bh,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h	; 8fc0  fer. .Y.NAKANISH
	defb 049h,045h,020h,098h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,02fh,04eh,02eh,04dh	; 8fd0  IE .H.KOJIMA/N.M
	defb 041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,048h,054h,041h,038h,020h,093h,04bh	; 8fe0  ATSUI/Y.OHTA8 .K
	defb 02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,059h,02eh,04dh,049h,04eh,041h	; 8ff0  .TOYOHARA/Y.MINA
	defb 04dh,049h,074h,020h,096h,043h,06fh,06dh,070h,075h,074h,065h,072h,020h,043h,06fh	; 9000  MIt .Computer Co
	defb 064h,065h,020h,054h,072h,061h,06eh,073h,066h,065h,072h,003h,020h,088h,054h,02eh	; 9010  de Transfer. .T.
	defb 041h,044h,041h,043h,048h,049h,01fh,020h,000h,069h,020h,08dh,050h,06fh,073h,074h	; 9020  ADACHI. .i .Post
	defb 02dh,048h,061h,06eh,064h,06ch,069h,06eh,067h,003h,020h,08bh,059h,02eh,04eh,041h	; 9030  -Handling. .Y.NA
	defb 04bh,041h,04eh,049h,053h,048h,049h,045h,020h,098h,048h,02eh,04bh,04fh,04ah,049h	; 9040  KANISHIE .H.KOJI
	defb 04dh,041h,02fh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh,054h	; 9050  MA/N.MATSUI/Y.OT
	defb 048h,041h,038h,020h,09fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h	; 9060  HA8 .T.KINOSHITA
	defb 02fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,059h,02eh,04dh,049h	; 9070  /K.TOYOHARA/Y.MI
	defb 04eh,041h,04dh,049h,068h,020h,096h,044h,069h,073h,063h,02dh,057h,072h,069h,074h	; 9080  NAMIh .Disc-Writ
	defb 065h,072h,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,088h	; 9090  er Production. .
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,033h,020h,089h,02dh	; 90a0  T.ADACHI. . 3 .-
	defb 020h,044h,045h,042h,055h,047h,020h,02dh,07fh,020h,011h,020h,08bh,053h,074h,06fh	; 90b0   DEBUG -. . .Sto
	defb 072h,079h,020h,043h,068h,065h,063h,06bh,003h,020h,088h,048h,02eh,04bh,04fh,04ah	; 90c0  ry Check. .H.KOJ
	defb 049h,04dh,041h,078h,020h,09dh,044h,065h,062h,075h,067h,020h,050h,072h,06fh,067h	; 90d0  IMAx .Debug Prog
	defb 072h,061h,06dh,028h,044h,045h,042h,055h,047h,045h,052h,029h,020h,044h,065h,073h	; 90e0  ram(DEBUGER) Des
	defb 069h,067h,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h	; 90f0  ign. .T.ADACHI.
	defb 011h,020h,085h,044h,065h,062h,075h,067h,003h,020h,098h,048h,02eh,04bh,04fh,04ah	; 9100  . .Debug. .H.KOJ
	defb 049h,04dh,041h,02fh,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,059h,02eh,04fh	; 9110  IMA/N.MATSUI/Y.O
	defb 048h,054h,041h,038h,020h,09fh,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h	; 9120  HTA8 .K.TOYOHARA
	defb 02fh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,02fh,059h,02eh,04dh	; 9130  /T.KINOSHITA/Y.M
	defb 049h,04eh,041h,04dh,049h,07fh,020h,04ch,020h,088h,02dh,020h,046h,04ch,041h,047h	; 9140  INAMI. L .- FLAG
	defb 020h,02dh,07fh,020h,00dh,020h,08fh,046h,06ch,061h,067h,020h,04dh,061h,06eh,061h	; 9150   -. . .Flag Mana
	defb 067h,065h,06dh,065h,06eh,074h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh	; 9160  gement. .H.KOJIM
	defb 041h,048h,020h,09ah,04bh,02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,02fh,059h	; 9170  AH .K.TOYOHARA/Y
	defb 02eh,04fh,048h,054h,041h,02fh,04eh,02eh,04dh,041h,054h,053h,055h,049h,037h,020h	; 9180  .OHTA/N.MATSUI7
	defb 08bh,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,07fh,020h,002h,020h	; 9190  .Y.NAKANISHI. .
	defb 091h,046h,06ch,061h,067h,020h,04dh,061h,06eh,061h,067h,065h,02dh,054h,061h,062h	; 91a0  .Flag Manage-Tab
	defb 06ch,065h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,05fh	; 91b0  le. .H.KOJIMA. _
	defb 020h,08fh,02dh,020h,04dh,053h,058h,020h,056h,045h,052h,053h,049h,04fh,04eh,020h	; 91c0   .- MSX VERSION
	defb 02dh,07fh,020h,007h,020h,092h,043h,06fh,06dh,06dh,061h,06eh,064h,020h,043h,06fh	; 91d0  -. . .Command Co
	defb 06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,093h,059h,02eh,04eh,041h,04bh	; 91e0  nversion. .Y.NAK
	defb 041h,04eh,049h,053h,048h,049h,02fh,048h,02eh,046h,055h,04bh,055h,049h,07dh,020h	; 91f0  ANISHI/H.FUKUI}
	defb 08dh,050h,06fh,073h,074h,02dh,048h,061h,06eh,064h,06ch,069h,06eh,067h,003h,020h	; 9200  .Post-Handling.
	defb 08bh,059h,02eh,04eh,041h,04bh,041h,04eh,049h,053h,048h,049h,07ch,020h,096h,044h	; 9210  .Y.NAKANISHI| .D
	defb 069h,073h,063h,02dh,057h,072h,069h,074h,065h,072h,020h,050h,072h,06fh,064h,075h	; 9220  isc-Writer Produ
	defb 063h,074h,069h,06fh,06eh,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh	; 9230  ction. .H.FUKUI.
	defb 020h,00bh,020h,08ch,044h,069h,073h,063h,02dh,057h,072h,069h,074h,069h,06eh,067h	; 9240   . .Disc-Writing
	defb 003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,05fh,020h,092h,02dh	; 9250  . .H.FUKUI. _ .-
	defb 020h,053h,050h,045h,043h,049h,041h,04ch,020h,054h,048h,041h,04eh,04bh,053h,020h	; 9260   SPECIAL THANKS
	defb 02dh,07fh,020h,01ah,020h,087h,057h,041h,056h,059h,02dh,037h,037h,049h,020h,085h	; 9270  -. . .WAVY-77I .
	defb 050h,043h,05fh,039h,038h,04bh,020h,089h,049h,063h,068h,069h,074h,061h,072h,06fh	; 9280  PC_98K .Ichitaro
	defb 075h,047h,020h,087h,052h,053h,05fh,032h,033h,032h,043h,049h,020h,08ch,061h,06eh	; 9290  uG .RS_232CI .an
	defb 064h,020h,049h,02eh,04dh,049h,04eh,04fh,057h,041h,07fh,020h,07fh,020h,07fh,020h	; 92a0  d I.MINOWA. . .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; 92b0  . . . . . . . .
	defb 015h,020h,091h,022h,050h,052h,04fh,047h,052h,041h,04dh,049h,04eh,047h,020h,055h	; 92c0  . ."PROGRAMING U
	defb 04eh,049h,054h,022h,07fh,020h,07fh,020h,01dh,020h,09bh,043h,068h,069h,065h,066h	; 92d0  NIT". . . .Chief
	defb 020h,045h,064h,069h,074h,06fh,072h,020h,066h,06fh,072h,020h,050h,072h,06fh,067h	; 92e0   Editor for Prog
	defb 072h,061h,06dh,069h,06eh,067h,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h	; 92f0  raming. .T.ADACH
	defb 049h,07fh,020h,05fh,020h,092h,02dh,020h,044h,049h,053h,050h,04ch,041h,059h,020h	; 9300  I. _ .- DISPLAY
	defb 053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,096h,020h,044h,069h,073h,070h	; 9310  SYSTEM -. . Disp
	defb 06ch,061h,079h,020h,053h,074h,073h,074h,065h,06dh,020h,044h,065h,073h,069h,067h	; 9320  lay Ststem Desig
	defb 06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,008h,020h	; 9330  n. .T.ADACHI. .
	defb 08eh,044h,069h,073h,070h,06ch,061h,079h,020h,04dh,06fh,064h,075h,06ch,065h,04ah	; 9340  .Display ModuleJ
	defb 020h,086h,044h,065h,073h,069h,067h,06eh,003h,020h,093h,04bh,02eh,054h,04fh,059h	; 9350   .Design. .K.TOY
	defb 04fh,048h,041h,052h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,030h,020h	; 9360  OHARA/T.ADACHI0
	defb 08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,08ah,04bh,02eh	; 9370  .Programing. .K.
	defb 054h,04fh,059h,04fh,048h,041h,052h,041h,07dh,020h,096h,044h,069h,073h,070h,06ch	; 9380  TOYOHARA} .Displ
	defb 061h,079h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h,065h	; 9390  ay Control Syste
	defb 06dh,04ah,020h,086h,044h,065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh,041h	; 93a0  mJ .Design. .T.A
	defb 044h,041h,043h,048h,049h,03bh,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h	; 93b0  DACHI. .Programi
	defb 06eh,067h,003h,020h,090h,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h	; 93c0  ng. .M.OZAWA/T.A
	defb 044h,041h,043h,048h,049h,070h,020h,09dh,044h,069h,073h,070h,06ch,061h,079h,020h	; 93d0  DACHIp .Display
	defb 042h,075h,066h,066h,065h,072h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h	; 93e0  Buffer Control S
	defb 079h,073h,074h,065h,06dh,04ah,020h,086h,044h,065h,073h,069h,067h,06eh,003h,020h	; 93f0  ystemJ .Design.
	defb 088h,054h,02eh,041h,044h,041h,043h,048h,049h,03bh,020h,08ah,050h,072h,06fh,067h	; 9400  .T.ADACHI. .Prog
	defb 072h,061h,06dh,069h,06eh,067h,003h,020h,09bh,059h,02eh,054h,04fh,059h,04fh,048h	; 9410  raming. .Y.TOYOH
	defb 041h,052h,041h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h	; 9420  ARA/M.OZAWA/T.AD
	defb 041h,043h,048h,049h,06ah,020h,098h,043h,068h,061h,072h,061h,063h,074h,065h,072h	; 9430  ACHIj .Character
	defb 020h,04ch,06fh,061h,064h,069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h,04ah	; 9440   Loading ModuleJ
	defb 020h,086h,044h,065h,073h,069h,067h,06eh,003h,020h,090h,054h,02eh,041h,044h,041h	; 9450   .Design. .T.ADA
	defb 043h,048h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,033h,020h,08ah,050h,072h	; 9460  CHI/M.OZAWA3 .Pr
	defb 06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,090h,04dh,02eh,04fh,05ah,041h	; 9470  ograming. .M.OZA
	defb 057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07bh,020h,092h,043h,06fh	; 9480  WA/T.ADACHI{ .Co
	defb 06dh,070h,072h,065h,073h,073h,069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h	; 9490  mpressing Module
	defb 003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,032h	; 94a0  . .T.ADACHI. . 2
	defb 020h,08dh,02dh,020h,041h,04eh,049h,04dh,041h,054h,049h,04fh,04eh,020h,02dh,07fh	; 94b0   .- ANIMATION -.
	defb 020h,008h,020h,091h,041h,06eh,069h,06dh,061h,074h,069h,06fh,06eh,020h,043h,06fh	; 94c0   . .Animation Co
	defb 06eh,074h,072h,06fh,06ch,003h,020h,090h,04dh,02eh,04fh,05ah,041h,057h,041h,02fh	; 94d0  ntrol. .M.OZAWA/
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,038h,020h,000h,074h,020h,087h	; 94e0  T.ADACHI. 8 .t .
	defb 02dh,020h,053h,046h,058h,020h,02dh,07fh,020h,00eh,020h,08eh,046h,072h,061h,06dh	; 94f0  - SFX -. . .Fram
	defb 069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh	; 9500  ing Module. .M.O
	defb 05ah,041h,057h,041h,07fh,020h,003h,020h,094h,050h,061h,06ch,06ch,065h,074h,020h	; 9510  ZAWA. . .Pallet
	defb 043h,068h,061h,06eh,067h,065h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h	; 9520  Change Module. .
	defb 04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,00ah,020h,08dh,053h,063h,072h,06fh	; 9530  M.OZAWA. . .Scro
	defb 06ch,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah	; 9540  ll Module. .M.OZ
	defb 041h,057h,041h,07fh,020h,005h,020h,092h,053h,065h,061h,072h,063h,068h,06ch,069h	; 9550  AWA. . .Searchli
	defb 067h,068h,074h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh	; 9560  ght Module. .M.O
	defb 05ah,041h,057h,041h,07fh,020h,005h,020h,092h,041h,06eh,069h,06dh,061h,074h,069h	; 9570  ZAWA. . .Animati
	defb 06fh,06eh,020h,04fh,070h,065h,072h,061h,074h,06fh,072h,003h,020h,087h,04dh,02eh	; 9580  on Operator. .M.
	defb 04fh,05ah,041h,057h,041h,07fh,020h,07fh,020h,034h,020h,08bh,02dh,020h,043h,04fh	; 9590  OZAWA. . 4 .- CO
	defb 04dh,04dh,041h,04eh,044h,020h,02dh,07fh,020h,007h,020h,093h,043h,06fh,06dh,06dh	; 95a0  MMAND -. . .Comm
	defb 061h,06eh,064h,020h,049h,06eh,074h,065h,072h,070h,072h,065h,074h,065h,072h,003h	; 95b0  and Interpreter.
	defb 020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,096h,043h,06fh,06dh	; 95c0   .T.ADACHI. .Com
	defb 06dh,061h,06eh,064h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h	; 95d0  mand Control Sys
	defb 074h,065h,06dh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h	; 95e0  tem. .T.ADACHI.
	defb 096h,020h,054h,069h,06dh,069h,06eh,067h,020h,043h,06fh,06eh,074h,072h,06fh,06ch	; 95f0  . Timing Control
	defb 020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,088h,054h,02eh,041h,044h,041h,043h	; 9600   Module. .T.ADAC
	defb 048h,049h,07fh,020h,07fh,020h,034h,020h,08ah,02dh,020h,053h,059h,053h,054h,045h	; 9610  HI. . 4 .- SYSTE
	defb 04dh,020h,02dh,07fh,020h,00dh,020h,08dh,053h,079h,073h,074h,065h,06dh,020h,044h	; 9620  M -. . .System D
	defb 065h,073h,069h,067h,06eh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h	; 9630  esign. .T.ADACHI
	defb 07fh,020h,005h,020h,091h,049h,06eh,074h,065h,072h,072h,075h,070h,074h,020h,043h	; 9640  . . .Interrupt C
	defb 06fh,06eh,074h,072h,06fh,06ch,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h	; 9650  ontrol. .T.ADACH
	defb 049h,07fh,020h,004h,020h,092h,04dh,075h,06ch,074h,069h,02dh,054h,061h,073h,06bh	; 9660  I. . .Multi-Task
	defb 020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,088h,054h,02eh,041h,044h,041h	; 9670   Control. .T.ADA
	defb 043h,048h,049h,07fh,020h,096h,020h,044h,069h,073h,063h,020h,04fh,070h,065h,072h	; 9680  CHI. . Disc Oper
	defb 061h,074h,069h,06eh,067h,020h,053h,079h,073h,074h,065h,06dh,003h,020h,088h,054h	; 9690  ating System. .T
	defb 02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,02dh,020h,094h,02dh,020h	; 96a0  .ADACHI. . - .-
	defb 052h,045h,041h,04ch,020h,054h,049h,04dh,045h,020h,053h,059h,053h,054h,045h,04dh	; 96b0  REAL TIME SYSTEM
	defb 020h,02dh,07fh,020h,004h,020h,093h,053h,068h,06fh,074h,020h,043h,06fh,06eh,074h	; 96c0   -. . .Shot Cont
	defb 072h,06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh	; 96d0  rol Module. .M.O
	defb 05ah,041h,057h,041h,07fh,020h,003h,020h,094h,048h,069h,074h,020h,044h,069h,072h	; 96e0  ZAWA. . .Hit Dir
	defb 065h,063h,074h,069h,06fh,06eh,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h	; 96f0  ection Module. .
	defb 048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,006h,020h,091h,052h,065h,061h,06ch	; 9700  H.FUKUI. . .Real
	defb 020h,054h,069h,06dh,065h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,088h	; 9710   Time Control. .
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,00ah,020h,08ch,04ah,055h,04eh	; 9720  T.ADACHI. . .JUN
	defb 04bh,045h,052h,027h,053h,020h,045h,059h,045h,046h,020h,08ah,050h,072h,06fh,067h	; 9730  KER'S EYEF .Prog
	defb 072h,061h,06dh,069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h	; 9740  raming. .H.FUKUI
	defb 03ah,020h,08ch,043h,06fh,06dh,06dh,061h,06eh,064h,02dh,073h,069h,064h,065h,003h	; 9750  : .Command-side.
	defb 020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,07fh,020h,07fh,020h,031h,020h	; 9760   .N.MATSUI. . 1
	defb 08fh,02dh,020h,04dh,053h,058h,020h,056h,045h,052h,053h,049h,04fh,04eh,020h,02dh	; 9770  .- MSX VERSION -
	defb 07ch,020h,09bh,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,020h	; 9780  | .Chief Editor
	defb 066h,06fh,072h,020h,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h	; 9790  for Programing.
	defb 087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh,020h,031h,020h,092h,02dh	; 97a0  .H.FUKUI. . 1 .-
	defb 020h,044h,049h,053h,050h,04ch,041h,059h,020h,053h,059h,053h,054h,045h,04dh,020h	; 97b0   DISPLAY SYSTEM
	defb 02dh,07fh,020h,008h,020h,08eh,044h,069h,073h,070h,06ch,061h,079h,020h,04dh,06fh	; 97c0  -. . .Display Mo
	defb 064h,075h,06ch,065h,049h,020h,087h,043h,06fh,06eh,076h,065h,072h,074h,003h,020h	; 97d0  duleI .Convert.
	defb 092h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04bh,02eh,054h,04fh,059h,04fh,048h	; 97e0  .H.FUKUI/K.TOYOH
	defb 041h,052h,041h,031h,020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h	; 97f0  ARA1 .Programing
	defb 003h,020h,092h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04bh,02eh,054h,04fh,059h	; 9800  . .H.FUKUI/K.TOY
	defb 04fh,048h,041h,052h,041h,075h,020h,096h,044h,069h,073h,070h,06ch,061h,079h,020h	; 9810  OHARAu .Display
	defb 043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,049h,020h	; 9820  Control SystemI
	defb 087h,043h,06fh,06eh,076h,065h,072h,074h,003h,020h,090h,054h,02eh,041h,044h,041h	; 9830  .Convert. .T.ADA
	defb 043h,048h,049h,02fh,048h,02eh,046h,055h,04bh,055h,049h,033h,020h,08ah,050h,072h	; 9840  CHI/H.FUKUI3 .Pr
	defb 06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,08fh,04dh,02eh,04fh,05ah,041h	; 9850  ograming. .M.OZA
	defb 057h,041h,02fh,048h,02eh,046h,055h,04bh,055h,049h,071h,020h,09dh,044h,069h,073h	; 9860  WA/H.FUKUIq .Dis
	defb 070h,06ch,061h,079h,020h,042h,075h,066h,066h,065h,072h,020h,043h,06fh,06eh,074h	; 9870  play Buffer Cont
	defb 072h,06fh,06ch,020h,053h,079h,073h,074h,065h,06dh,049h,020h,087h,043h,06fh,06eh	; 9880  rol SystemI .Con
	defb 076h,065h,072h,074h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,03ch,020h	; 9890  vert. .H.FUKUI<
	defb 08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,087h,048h,02eh	; 98a0  .Programing. .H.
	defb 046h,055h,04bh,055h,049h,049h,020h,09bh,059h,02eh,054h,04fh,059h,04fh,048h,041h	; 98b0  FUKUII .Y.TOYOHA
	defb 052h,041h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h	; 98c0  RA/M.OZAWA/T.ADA
	defb 043h,048h,049h,06ah,020h,098h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h	; 98d0  CHIj .Character
	defb 04ch,06fh,061h,064h,069h,06eh,067h,020h,04dh,06fh,064h,075h,06ch,065h,049h,020h	; 98e0  Loading ModuleI
	defb 087h,043h,06fh,06eh,076h,065h,072h,074h,003h,020h,08fh,04dh,02eh,04fh,05ah,041h	; 98f0  .Convert. .M.OZA
	defb 057h,041h,02fh,048h,02eh,046h,055h,04bh,055h,049h,034h,020h,08ah,050h,072h,06fh	; 9900  WA/H.FUKUI4 .Pro
	defb 067h,072h,061h,06dh,069h,06eh,067h,003h,020h,098h,04dh,02eh,04fh,05ah,041h,057h	; 9910  graming. .M.OZAW
	defb 041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,02fh,048h,02eh,046h,055h,04bh	; 9920  A/T.ADACHI/H.FUK
	defb 055h,049h,073h,020h,092h,043h,06fh,06dh,070h,072h,065h,073h,073h,069h,06eh,067h	; 9930  UIs .Compressing
	defb 020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h	; 9940   Module. .H.FUKU
	defb 049h,07fh,020h,07fh,020h,033h,020h,08dh,02dh,020h,041h,04eh,049h,04dh,041h,054h	; 9950  I. . 3 .- ANIMAT
	defb 049h,04fh,04eh,020h,02dh,07fh,020h,007h,020h,091h,041h,06eh,069h,06dh,061h,074h	; 9960  ION -. . .Animat
	defb 069h,06fh,06eh,020h,043h,06fh,06eh,074h,072h,06fh,06ch,04bh,020h,086h,044h,065h	; 9970  ion ControlK .De
	defb 073h,069h,067h,06eh,003h,020h,098h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh	; 9980  sign. .H.FUKUI/M
	defb 02eh,04fh,05ah,041h,057h,041h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,02bh	; 9990  .OZAWA/T.ADACHI+
	defb 020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,06eh,069h,067h,003h,020h,098h,048h	; 99a0   .Programnig. .H
	defb 02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,02fh,054h	; 99b0  .FUKUI/M.OZAWA/T
	defb 02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h,025h,020h,087h,02dh,020h	; 99c0  .ADACHI. . % .-
	defb 053h,046h,058h,020h,02dh,07fh,020h,00eh,020h,08eh,046h,072h,061h,06dh,069h,06eh	; 99d0  SFX -. . .Framin
	defb 067h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h	; 99e0  g Module. .M.OZA
	defb 057h,041h,07fh,020h,00bh,020h,08ch,053h,06fh,075h,06eh,064h,020h,04dh,06fh,064h	; 99f0  WA. . .Sound Mod
	defb 075h,06ch,065h,003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,00bh	; 9a00  ule. .M.OZAWA. .
	defb 020h,08ch,04eh,06fh,069h,073h,065h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h	; 9a10   .Noise Module.
	defb 08fh,048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h	; 9a20  .H.FUKUI/M.OZAWA
	defb 068h,020h	; 9a30

; ----------------------------------------------------------------------
; DATOS leido_9A32: lo nombran f0A@809F (5569 bytes)
;   0x9a32..0xaff3  (5569 bytes)
DATA_leido_9A32:
	defb 000h,012h,020h,094h,050h,061h,06ch,06ch,065h,074h,020h,043h,068h,061h,06eh,067h	; 9a32  .. .Pallet Chang
	defb 065h,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh,04dh,02eh,04fh,05ah,041h	; 9a42  e Module. .M.OZA
	defb 057h,041h,02fh,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,002h,020h,08dh,053h	; 9a52  WA/H.FUKUI. . .S
	defb 063h,072h,06fh,06ch,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh,048h	; 9a62  croll Module. .H
	defb 02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,07ch,020h	; 9a72  .FUKUI/M.OZAWA|
	defb 092h,053h,065h,061h,072h,063h,068h,06ch,069h,067h,068h,074h,020h,04dh,06fh,064h	; 9a82  .Searchlight Mod
	defb 075h,06ch,065h,003h,020h,08fh,048h,02eh,046h,055h,04bh,055h,049h,02fh,04dh,02eh	; 9a92  ule. .H.FUKUI/M.
	defb 04fh,05ah,041h,057h,041h,07ch,020h,092h,041h,06eh,069h,06dh,061h,074h,069h,06fh	; 9aa2  OZAWA| .Animatio
	defb 06eh,020h,04fh,070h,065h,072h,061h,074h,06fh,072h,003h,020h,08fh,048h,02eh,046h	; 9ab2  n Operator. .H.F
	defb 055h,04bh,055h,049h,02fh,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,07fh,020h	; 9ac2  UKUI/M.OZAWA. .
	defb 02ch,020h,08bh,02dh,020h,043h,04fh,04dh,04dh,041h,04eh,044h,020h,02dh,07fh,020h	; 9ad2  , .- COMMAND -.
	defb 007h,020h,093h,043h,06fh,06dh,06dh,061h,06eh,064h,020h,049h,06eh,074h,065h,072h	; 9ae2  . .Command Inter
	defb 070h,072h,065h,074h,065h,072h,003h,020h,090h,048h,02eh,046h,055h,04bh,055h,049h	; 9af2  preter. .H.FUKUI
	defb 02fh,054h,02eh,041h,044h,041h,043h,048h,049h,077h,020h,096h,043h,06fh,06dh,06dh	; 9b02  /T.ADACHIw .Comm
	defb 061h,06eh,064h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,053h,079h,073h,074h	; 9b12  and Control Syst
	defb 065h,06dh,003h,020h,090h,054h,02eh,041h,044h,041h,043h,048h,049h,02fh,048h,02eh	; 9b22  em. .T.ADACHI/H.
	defb 046h,055h,04bh,055h,049h,075h,020h,098h,043h,068h,061h,072h,061h,063h,074h,065h	; 9b32  FUKUIu .Characte
	defb 072h,020h,044h,069h,073h,070h,06ch,061h,079h,020h,04dh,06fh,064h,075h,06ch,065h	; 9b42  r Display Module
	defb 003h,020h,090h,048h,02eh,046h,055h,04bh,055h,049h,02fh,054h,02eh,041h,044h,041h	; 9b52  . .H.FUKUI/T.ADA
	defb 043h,048h,049h,078h,020h,095h,054h,069h,06dh,069h,06eh,067h,020h,043h,06fh,06eh	; 9b62  CHIx .Timing Con
	defb 074h,072h,06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,090h,048h,02eh	; 9b72  trol Module. .H.
	defb 046h,055h,04bh,055h,049h,02fh,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h	; 9b82  FUKUI/T.ADACHI.
	defb 07fh,020h,02ch,020h,08ah,02dh,020h,053h,059h,053h,054h,045h,04dh,020h,02dh,07fh	; 9b92  . , .- SYSTEM -.
	defb 020h,00dh,020h,08dh,053h,079h,073h,074h,065h,06dh,020h,064h,065h,073h,069h,067h	; 9ba2   . .System desig
	defb 06eh,003h,020h,090h,048h,02eh,046h,055h,04bh,055h,049h,02fh,054h,02eh,041h,044h	; 9bb2  n. .H.FUKUI/T.AD
	defb 041h,043h,048h,049h,07ch,020h,091h,049h,06eh,074h,065h,072h,072h,075h,070h,074h	; 9bc2  ACHI| .Interrupt
	defb 020h,063h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,087h,048h,02eh,046h,055h,04bh	; 9bd2   control. .H.FUK
	defb 055h,049h,07fh,020h,002h,020h,095h,044h,069h,073h,063h,020h,04fh,070h,065h,072h	; 9be2  UI. . .Disc Oper
	defb 061h,074h,069h,06eh,067h,020h,053h,079h,073h,074h,065h,06dh,003h,020h,087h,048h	; 9bf2  ating System. .H
	defb 02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh,020h,02eh,020h,094h,02dh,020h,052h	; 9c02  .FUKUI. . . .- R
	defb 045h,041h,04ch,020h,054h,049h,04dh,045h,020h,053h,059h,053h,054h,045h,04dh,020h	; 9c12  EAL TIME SYSTEM
	defb 02dh,07fh,020h,004h,020h,093h,053h,068h,06fh,074h,020h,043h,06fh,06eh,074h,072h	; 9c22  -. . .Shot Contr
	defb 06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h,020h,08fh,04dh,02eh,04fh,05ah	; 9c32  ol Module. .M.OZ
	defb 041h,057h,041h,02fh,048h,02eh,046h,055h,04bh,055h,049h,07ah,020h,094h,048h,069h	; 9c42  AWA/H.FUKUIz .Hi
	defb 074h,020h,044h,065h,072h,065h,063h,074h,069h,06fh,06eh,020h,04dh,06fh,064h,075h	; 9c52  t Derection Modu
	defb 06ch,065h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,006h,020h	; 9c62  le. .H.FUKUI. .
	defb 091h,052h,065h,061h,06ch,020h,054h,069h,06dh,065h,020h,043h,06fh,06eh,074h,072h	; 9c72  .Real Time Contr
	defb 06fh,06ch,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh,020h	; 9c82  ol. .H.FUKUI. .
	defb 02ah,020h,08eh,053h,070h,065h,063h,069h,061h,06ch,020h,054h,068h,061h,06eh,06bh	; 9c92  * .Special Thank
	defb 073h,003h,020h,083h,059h,048h,050h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 9ca2  s. .YHP. . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; 9cb2   . . . . . . . .
	defb 020h,014h,020h,08ch,022h,053h,04fh,055h,04eh,044h,020h,055h,04eh,049h,054h,022h	; 9cc2   . ."SOUND UNIT"
	defb 07fh,020h,05ch,020h,08ch,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh	; 9cd2  . \ .Chief Edito
	defb 072h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h	; 9ce2  r. .I.MIZUTANI.
	defb 006h,020h,08eh,053h,06fh,075h,06eh,064h,020h,050h,06ch,061h,06eh,06eh,069h,06eh	; 9cf2  . .Sound Plannin
	defb 067h,003h,020h,09fh,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04dh	; 9d02  g. .I.MIZUTANI/M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04eh,02eh,047h,055h,053h,048h,049h	; 9d12  .IKARIKO/N.GUSHI
	defb 04bh,045h,04eh,06bh,020h,093h,04dh,075h,073h,069h,063h,061h,06ch,020h,043h,06fh	; 9d22  KENk .Musical Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh	; 9d32  mposition. .M.IK
	defb 041h,052h,049h,04bh,04fh,047h,020h,09ch,053h,02eh,046h,055h,04bh,041h,04dh,049h	; 9d42  ARIKOG .S.FUKAMI
	defb 02fh,053h,02eh,04dh,041h,053h,055h,044h,041h,02fh,04dh,02eh,053h,049h,052h,041h	; 9d52  /S.MASUDA/M.SIRA
	defb 04bh,041h,057h,041h,06eh,020h,093h,04dh,075h,073h,069h,063h,061h,06ch,020h,041h	; 9d62  KAWAn .Musical A
	defb 072h,072h,061h,06eh,067h,065h,06dh,065h,06eh,074h,003h,020h,092h,04dh,02eh,049h	; 9d72  rrangement. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh	; 9d82  KARIKO/K.UEHARA.
	defb 020h,08ch,053h,06fh,075h,06eh,064h,020h,045h,066h,066h,065h,063h,074h,003h,020h	; 9d92   .Sound Effect.
	defb 08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07eh,020h,095h,053h,06fh	; 9da2  .I.MIZUTANI~ .So
	defb 075h,06eh,064h,020h,053h,079h,073h,074h,065h,06dh,020h,050h,06ch,061h,06eh,06eh	; 9db2  und System Plann
	defb 069h,06eh,067h,003h,020h,09fh,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h	; 9dc2  ing. .I.MIZUTANI
	defb 02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,02fh,04dh,02eh,049h,04bh	; 9dd2  /N.GUSHIKEN/M.IK
	defb 041h,052h,049h,04bh,04fh,067h,020h,097h,053h,06fh,075h,06eh,064h,020h,053h,079h	; 9de2  ARIKOg .Sound Sy
	defb 073h,074h,065h,06dh,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h	; 9df2  stem Production.
	defb 020h,095h,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04eh,02eh,047h	; 9e02   .I.MIZUTANI/N.G
	defb 055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,07fh,020h,01ah,020h,09fh,02dh,020h	; 9e12  USHIKEN. . . .-
	defb 044h,049h,047h,049h,054h,049h,05ah,045h,020h,026h,020h,044h,049h,047h,049h,054h	; 9e22  DIGITIZE & DIGIT
	defb 049h,05ah,045h,020h,053h,055h,050h,050h,04fh,052h,054h,020h,02dh,07fh,020h,00ch	; 9e32  IZE SUPPORT -. .
	defb 020h,090h,03ch,046h,04fh,052h,020h,050h,043h,020h,056h,045h,052h,053h,049h,04fh	; 9e42   .<FOR PC VERSIO
	defb 04eh,03eh,07fh,020h,00dh,020h,08ah,04fh,050h,04eh,020h,045h,064h,069h,074h,06fh	; 9e52  N>. . .OPN Edito
	defb 072h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h	; 9e62  r. .I.MIZUTANI.
	defb 00bh,020h,089h,04fh,050h,04eh,020h,076h,06fh,069h,063h,065h,003h,020h,09dh,049h	; 9e72  . .OPN voice. .I
	defb 02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04dh,02eh,049h,04bh,041h,052h	; 9e82  .MIZUTANI/M.IKAR
	defb 049h,04bh,04fh,02fh,053h,02eh,046h,055h,04bh,041h,04dh,049h,072h,020h,08eh,050h	; 9e92  IKO/S.FUKAMIr .P
	defb 072h,06fh,067h,072h,061h,06dh,020h,045h,066h,066h,065h,063h,074h,003h,020h,093h	; 9ea2  rogram Effect. .
	defb 049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,054h,02eh,041h,044h,041h	; 9eb2  I.MIZUTANI/T.ADA
	defb 043h,048h,049h,07dh,020h,08dh,053h,079h,073h,074h,065h,06dh,020h,045h,066h,066h	; 9ec2  CHI} .System Eff
	defb 065h,063h,074h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h	; 9ed2  ect. .I.MIZUTANI
	defb 07fh,020h,094h,020h,054h,072h,061h,06eh,073h,066h,065h,072h,020h,050h,072h,06fh	; 9ee2  . . Transfer Pro
	defb 067h,072h,061h,06dh,069h,06eh,067h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h	; 9ef2  graming. .I.MIZU
	defb 054h,041h,04eh,049h,07fh,020h,009h,020h,08bh,052h,065h,06eh,075h,06dh,062h,065h	; 9f02  TANI. . .Renumbe
	defb 072h,069h,06eh,067h,003h,020h,08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh	; 9f12  ring. .I.MIZUTAN
	defb 049h,07dh,020h,096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h,065h,06ch,020h	; 9f22  I} .Sound-Label
	defb 050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,094h,049h,02eh,04dh	; 9f32  Production. .I.M
	defb 049h,05ah,055h,054h,041h,04eh,049h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; 9f42  IZUTANI/M.IKARIK
	defb 04fh,013h,020h,000h,060h,020h,096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h	; 9f52  O. .` .Sound-Lab
	defb 065h,06ch,020h,04dh,061h,06eh,061h,067h,065h,06dh,065h,06eh,074h,003h,020h,08ah	; 9f62  el Management. .
	defb 049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,07fh,020h,094h,053h,06fh,075h	; 9f72  I.MIZUTANI. .Sou
	defb 06eh,064h,020h,053h,070h,065h,063h,069h,066h,069h,063h,061h,074h,069h,06fh,06eh	; 9f82  nd Specification
	defb 073h,003h,020h,094h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,049h,02eh	; 9f92  s. .M.IKARIKO/I.
	defb 04dh,049h,05ah,055h,054h,041h,04eh,049h,07dh,020h,08ch,056h,06fh,069h,063h,065h	; 9fa2  MIZUTANI} .Voice
	defb 020h,045h,064h,069h,074h,06fh,072h,003h,020h,09dh,053h,02eh,054h,041h,053h,041h	; 9fb2   Editor. .S.TASA
	defb 04bh,041h,02fh,048h,02eh,053h,048h,049h,04bh,041h,04dh,041h,02fh,049h,02eh,04dh	; 9fc2  KA/H.SHIKAMA/I.M
	defb 049h,05ah,055h,054h,041h,04eh,049h,07fh,020h,07fh,020h,01ah,020h,091h,03ch,046h	; 9fd2  IZUTANI. . . .<F
	defb 04fh,052h,020h,04dh,053h,058h,020h,056h,045h,052h,053h,049h,04fh,04eh,03eh,07fh	; 9fe2  OR MSX VERSION>.
	defb 020h,007h,020h,091h,053h,043h,043h,020h,056h,065h,072h,031h,02eh,031h,020h,045h	; 9ff2   . .SCC Ver1.1 E
	defb 064h,069h,074h,06fh,072h,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh	; a002  ditor. .N.GUSHIK
	defb 045h,04eh,07fh,020h,00ch,020h,088h,053h,043h,043h,020h,057h,061h,076h,065h,003h	; a012  EN. . .SCC Wave.
	defb 020h,09dh,059h,02eh,053h,041h,053h,041h,04bh,049h,02fh,04dh,02eh,049h,04bh,041h	; a022   .Y.SASAKI/M.IKA
	defb 052h,049h,04bh,04fh,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,033h	; a032  RIKO/N.GUSHIKEN3
	defb 020h,093h,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04bh,02eh,055h	; a042   .I.MIZUTANI/K.U
	defb 045h,048h,041h,052h,041h,07ch,020h,08eh,050h,072h,06fh,067h,072h,061h,06dh,020h	; a052  EHARA| .Program
	defb 045h,066h,066h,065h,063h,074h,003h,020h,09dh,04eh,02eh,047h,055h,053h,048h,049h	; a062  Effect. .N.GUSHI
	defb 04bh,045h,04eh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,02fh,04dh,02eh,049h	; a072  KEN/K.UEHARA/M.I
	defb 04bh,041h,052h,049h,04bh,04fh,033h,020h,088h,04bh,02eh,04dh,055h,052h,041h,054h	; a082  KARIKO3 .K.MURAT
	defb 041h,07fh,020h,009h,020h,08dh,053h,079h,073h,074h,065h,06dh,020h,045h,066h,066h	; a092  A. . .System Eff
	defb 065h,063h,074h,003h,020h,09dh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh	; a0a2  ect. .N.GUSHIKEN
	defb 02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h	; a0b2  /M.IKARIKO/K.UEH
	defb 041h,052h,041h,075h,020h,08bh,052h,065h,06eh,075h,06dh,062h,065h,072h,069h,06eh	; a0c2  ARAu .Renumberin
	defb 067h,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07dh,020h	; a0d2  g. .N.GUSHIKEN}
	defb 096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h,065h,06ch,020h,050h,072h,06fh	; a0e2  .Sound-Label Pro
	defb 064h,075h,063h,074h,069h,06fh,06eh,003h,020h,08ah,04eh,02eh,047h,055h,053h,048h	; a0f2  duction. .N.GUSH
	defb 049h,04bh,045h,04eh,07dh,020h,096h,053h,06fh,075h,06eh,064h,02dh,04ch,061h,062h	; a102  IKEN} .Sound-Lab
	defb 065h,06ch,020h,04dh,061h,06eh,061h,067h,065h,06dh,065h,06eh,074h,003h,020h,094h	; a112  el Management. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,049h,02eh,04dh,049h,05ah,055h	; a122  M.IKARIKO/I.MIZU
	defb 054h,041h,04eh,049h,075h,020h,094h,053h,06fh,075h,06eh,064h,020h,053h,070h,065h	; a132  TANIu .Sound Spe
	defb 063h,069h,066h,069h,063h,061h,074h,069h,06fh,06eh,073h,003h,020h,094h,04dh,02eh	; a142  cifications. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh	; a152  IKARIKO/N.GUSHIK
	defb 045h,04eh,07fh,020h,07fh,020h,025h,020h,08fh,02dh,020h,04dh,053h,058h,020h,056h	; a162  EN. . % .- MSX V
	defb 045h,052h,053h,049h,04fh,04eh,020h,02dh,07fh,020h,00ch,020h,08ch,043h,068h,069h	; a172  ERSION -. . .Chi
	defb 065h,066h,020h,045h,064h,069h,074h,06fh,072h,003h,020h,08ah,04eh,02eh,047h,055h	; a182  ef Editor. .N.GU
	defb 053h,048h,049h,04bh,045h,04eh,07fh,020h,094h,020h,042h,047h,04dh,020h,043h,06fh	; a192  SHIKEN. . BGM Co
	defb 06eh,076h,065h,072h,073h,069h,06fh,06eh,020h,044h,061h,074h,061h,046h,020h,08ah	; a1a2  nversion DataF .
	defb 050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; a1b2  Production. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,030h	; a1c2  KARIKO/K.UEHARA0
	defb 020h,08bh,041h,072h,072h,061h,06eh,067h,065h,06eh,065h,06eh,074h,003h,020h,092h	; a1d2   .Arrangenent. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; a1e2  M.IKARIKO/K.UEHA
	defb 052h,041h,06fh,020h,09ch,053h,06fh,075h,06eh,064h,020h,045h,066h,066h,065h,063h	; a1f2  RAo .Sound Effec
	defb 074h,020h,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,020h,044h,061h,074h	; a202  t Conversion Dat
	defb 061h,046h,020h,08ah,050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h	; a212  aF .Production.
	defb 08ah,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,046h,020h,09dh,04bh,02eh	; a222  .I.MIZUTANIF .K.
	defb 055h,045h,048h,041h,052h,041h,02fh,04bh,02eh,059h,041h,04dh,041h,053h,048h,049h	; a232  UEHARA/K.YAMASHI
	defb 054h,041h,02fh,053h,02eh,054h,041h,053h,041h,04bh,041h,025h,020h,08bh,041h,072h	; a242  TA/S.TASAKA% .Ar
	defb 072h,061h,06eh,067h,065h,06dh,065h,06eh,074h,003h,020h,08ah,049h,02eh,04dh,049h	; a252  rangement. .I.MI
	defb 05ah,055h,054h,041h,04eh,049h,046h,020h,088h,04bh,02eh,055h,045h,048h,041h,052h	; a262  ZUTANIF .K.UEHAR
	defb 041h,07fh,020h,00eh,020h,088h,054h,072h,061h,06eh,073h,066h,065h,072h,003h,020h	; a272  A. . .Transfer.
	defb 08ah,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,007h,020h,08dh	; a282  .N.GUSHIKEN. . .
	defb 050h,06fh,073h,074h,02dh,048h,061h,06eh,064h,06ch,069h,06eh,067h,003h,020h,08ah	; a292  Post-Handling. .
	defb 04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,008h,020h,08ch,053h	; a2a2  N.GUSHIKEN. . .S
	defb 079h,073h,074h,065h,06dh,020h,064h,065h,062h,075h,067h,003h,020h,08ah,04eh,02eh	; a2b2  ystem debug. .N.
	defb 047h,055h,053h,048h,049h,04bh,045h,04eh,07fh,020h,094h,053h,06fh,075h,06eh,064h	; a2c2  GUSHIKEN. .Sound
	defb 020h,056h,061h,06ch,075h,061h,074h,069h,06fh,06eh,020h,054h,065h,061h,06dh,003h	; a2d2   Valuation Team.
	defb 020h,09eh,059h,02eh,053h,041h,053h,041h,04bh,049h,02fh,049h,02eh,04dh,049h,05ah	; a2e2   .Y.SASAKI/I.MIZ
	defb 055h,054h,041h,04eh,049h,02fh,04eh,02eh,047h,055h,053h,048h,049h,04bh,045h,04eh	; a2f2  UTANI/N.GUSHIKEN
	defb 032h,020h,09eh,04bh,02eh,055h,045h,048h,041h,052h,041h,02fh,04bh,02eh,059h,041h	; a302  2 .K.UEHARA/K.YA
	defb 04dh,041h,053h,048h,049h,054h,041h,02fh,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; a312  MASHITA/M.IKARIK
	defb 04fh,032h,020h,09bh,059h,02eh,04dh,041h,04eh,04eh,04fh,02fh,04dh,02eh,046h,055h	; a322  O2 .Y.MANNO/M.FU
	defb 052h,055h,04bh,041h,057h,041h,02fh,053h,02eh,046h,055h,04bh,041h,04dh,049h,035h	; a332  RUKAWA/S.FUKAMI5
	defb 020h,096h,053h,02eh,053h,041h,04bh,041h,04dh,04fh,054h,04fh,02fh,054h,02eh,04eh	; a342   .S.SAKAMOTO/T.N
	defb 049h,053h,048h,049h,04bh,041h,057h,041h,07fh,020h,00bh,020h,091h,04eh,02eh,04dh	; a352  ISHIKAWA. . .N.M
	defb 041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h	; a362  ATSUI/H.KOJIMA.
	defb 07fh,020h,020h,020h,08eh,053h,070h,065h,063h,069h,061h,06ch,020h,054h,068h,061h	; a372  .   .Special Tha
	defb 06eh,06bh,073h,003h,020h,08bh,059h,048h,050h,020h,02fh,020h,050h,043h,05fh,038h	; a382  nks. .YHP / PC_8
	defb 038h,045h,020h,08dh,04dh,053h,058h,020h,02fh,020h,052h,053h,020h,032h,033h,032h	; a392  8E .MSX / RS 232
	defb 043h,043h,020h,08fh,061h,06eh,064h,020h,059h,02eh,04bh,055h,052h,041h,048h,041h	; a3a2  CC .and Y.KURAHA
	defb 053h,048h,049h,045h,020h,088h,054h,02eh,053h,045h,04bh,049h,054h,04fh,048h,020h	; a3b2  SHIE .T.SEKITOH
	defb 08ah,053h,02eh,053h,041h,04bh,041h,04dh,04fh,054h,04fh,046h,020h,094h,054h,02eh	; a3c2  .S.SAKAMOTOF .T.
	defb 04eh,049h,053h,048h,049h,04bh,041h,057h,041h,028h,059h,041h,04eh,020h,073h,061h	; a3d2  NISHIKAWA(YAN sa
	defb 06eh,029h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; a3e2  n). . . . . . .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,02bh,020h,08eh,022h,050h,041h	; a3f2  . . . . . + ."PA
	defb 043h,04bh,041h,047h,045h,020h,055h,04eh,049h,054h,022h,07fh,020h,00dh,020h,08ch	; a402  CKAGE UNIT". . .
	defb 043h,068h,069h,065h,066h,020h,045h,064h,069h,074h,06fh,072h,003h,020h,091h,04eh	; a412  Chief Editor. .N
	defb 02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h	; a422  .MATSUI/H.KOJIMA
	defb 07dh,020h,08fh,050h,061h,063h,06bh,061h,067h,065h,020h,043h,06fh,06eh,063h,065h	; a432  } .Package Conce
	defb 070h,074h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh	; a442  pt. .N.MATSUI/H.
	defb 04bh,04fh,04ah,049h,04dh,041h,07eh,020h,08eh,050h,061h,063h,06bh,061h,067h,065h	; a452  KOJIMA~ .Package
	defb 020h,044h,065h,073h,069h,067h,06eh,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh	; a462   Design. .N.SATO
	defb 055h,07fh,020h,061h,020h,090h,02dh,020h,049h,04ch,04ch,055h,053h,054h,052h,041h	; a472  U. a .- ILLUSTRA
	defb 054h,049h,04fh,04eh,020h,02dh,07fh,020h,003h,020h,094h,049h,06ch,06ch,075h,073h	; a482  TION -. . .Illus
	defb 074h,072h,061h,074h,069h,06fh,06eh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h	; a492  tration Concept.
	defb 020h,091h,04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah	; a4a2   .N.MATSUI/H.KOJ
	defb 049h,04dh,041h,07fh,020h,08dh,020h,049h,06ch,06ch,075h,073h,074h,072h,061h,074h	; a4b2  IMA. . Illustrat
	defb 069h,06fh,06eh,003h,020h,091h,04dh,072h,02eh,04bh,041h,049h,044h,041h,020h,028h	; a4c2  ion. .Mr.KAIDA (
	defb 020h,066h,072h,065h,065h,020h,029h,07fh,020h,07fh,020h,020h,020h,09ch,02dh,020h	; a4d2   free ). .   .-
	defb 050h,041h,043h,04bh,041h,047h,045h,020h,046h,052h,04fh,04eh,054h,020h,028h,053h	; a4e2  PACKAGE FRONT (S
	defb 04eh,041h,054h,043h,048h,045h,052h,029h,020h,02dh,07fh,020h,003h,020h,090h,044h	; a4f2  NATCHER) -. . .D
	defb 065h,073h,069h,067h,06eh,020h,02fh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h	; a502  esign / Concept.
	defb 020h,086h,059h,02eh,04fh,048h,054h,041h,021h,020h,000h,066h,020h,090h,04dh,06fh	; a512   .Y.OHTA! .f .Mo
	defb 064h,065h,06ch,020h,050h,072h,06fh,064h,075h,063h,074h,069h,06fh,06eh,003h,020h	; a522  del Production.
	defb 086h,059h,02eh,04fh,048h,054h,041h,07fh,020h,011h,020h,087h,053h,075h,070h,070h	; a532  .Y.OHTA. . .Supp
	defb 06fh,072h,074h,003h,020h,090h,04fh,048h,054h,041h,020h,046h,045h,020h,049h,06eh	; a542  ort. .OHTA FE In
	defb 064h,075h,073h,074h,072h,079h,040h,020h,08eh,054h,045h,054h,053h,055h,048h,049h	; a552  dustry@ .TETSUHI
	defb 04bh,04fh,020h,04fh,048h,054h,041h,07fh,020h,00dh,020h,083h,050h,069h,078h,003h	; a562  KO OHTA. . .Pix.
	defb 020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh,020h,02ch,020h,09bh	; a572   .N.SATOU. . , .
	defb 02dh,020h,052h,045h,056h,045h,052h,053h,045h,020h,053h,049h,044h,045h,020h,04fh	; a582  - REVERSE SIDE O
	defb 046h,020h,050h,041h,043h,04bh,041h,047h,045h,020h,02dh,07fh,020h,00bh,020h,087h	; a592  F PACKAGE -. . .
	defb 043h,06fh,06eh,063h,065h,070h,074h,003h,020h,091h,04eh,02eh,04dh,041h,054h,053h	; a5a2  Concept. .N.MATS
	defb 055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,075h,020h,097h,046h,069h	; a5b2  UI/H.KOJIMAu .Fi
	defb 06ch,06dh,069h,06eh,067h,020h,054h,068h,065h,020h,053h,063h,072h,065h,065h,06eh	; a5c2  lming The Screen
	defb 020h,053h,068h,06fh,074h,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh	; a5d2   Shot. .N.SATOU.
	defb 020h,008h,020h,08fh,044h,065h,073h,069h,067h,06eh,020h,02fh,020h,04ch,061h,079h	; a5e2   . .Design / Lay
	defb 06fh,075h,074h,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh	; a5f2  out. .N.SATOU. .
	defb 020h,07fh,020h,093h,020h,02dh,020h,050h,041h,043h,04bh,041h,047h,045h,020h,044h	; a602   . . - PACKAGE D
	defb 045h,053h,049h,047h,04eh,020h,02dh,07fh,020h,010h,020h,087h,043h,06fh,06eh,063h	; a612  ESIGN -. . .Conc
	defb 065h,070h,074h,003h,020h,087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh	; a622  ept. .N.SATOU. .
	defb 020h,02fh,020h,094h,02dh,020h,050h,041h,043h,04bh,041h,047h,049h,04eh,047h,020h	; a632   / .- PACKAGING
	defb 026h,020h,053h,045h,041h,04ch,020h,02dh,07fh,020h,006h,020h,090h,044h,065h,073h	; a642  & SEAL -. . .Des
	defb 069h,067h,06eh,020h,02fh,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,087h	; a652  ign / Concept. .
	defb 04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; a662  N.SATOU. . . . .
	defb 020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh	; a672   . . . . . . . .
	defb 020h,00dh,020h,08dh,022h,04dh,041h,04eh,055h,041h,04ch,020h,055h,04eh,049h,054h	; a682   . ."MANUAL UNIT
	defb 022h,07fh,020h,00eh,020h,08ch,043h,068h,069h,065h,066h,020h,045h,064h,069h,074h	; a692  ". . .Chief Edit
	defb 06fh,072h,003h,020h,088h,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,00ch	; a6a2  or. .H.KOJIMA. .
	defb 020h,08ah,057h,072h,069h,074h,074h,065h,06eh,020h,062h,079h,003h,020h,088h,048h	; a6b2   .Written by. .H
	defb 02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h,00ah,020h,08ch,049h,06ch,06ch,075h	; a6c2  .KOJIMA. . .Illu
	defb 073h,074h,072h,061h,074h,069h,06fh,06eh,003h,020h,092h,054h,02eh,04bh,049h,04eh	; a6d2  stration. .T.KIN
	defb 04fh,053h,048h,049h,054h,041h,02fh,059h,02eh,04fh,048h,054h,041h,07ch,020h,08fh	; a6e2  OSHITA/Y.OHTA| .
	defb 043h,06fh,06dh,069h,063h,028h,073h,06eh,061h,074h,063h,068h,065h,072h,029h,003h	; a6f2  Comic(snatcher).
	defb 020h,08bh,054h,02eh,04bh,049h,04eh,04fh,053h,048h,049h,054h,041h,07fh,020h,008h	; a702   .T.KINOSHITA. .
	defb 020h,08bh,053h,063h,072h,065h,065h,06eh,020h,053h,068h,06fh,074h,003h,020h,087h	; a712   .Screen Shot. .
	defb 04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,009h,020h,08eh,04dh,061h,06eh,075h	; a722  N.SATOU. . .Manu
	defb 061h,06ch,020h,043h,06fh,06eh,063h,065h,070h,074h,003h,020h,091h,04eh,02eh,04dh	; a732  al Concept. .N.M
	defb 041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh,041h,07fh,020h	; a742  ATSUI/H.KOJIMA.
	defb 08dh,04dh,061h,06eh,075h,061h,06ch,020h,044h,065h,073h,069h,067h,06eh,003h,020h	; a752  .Manual Design.
	defb 087h,04eh,02eh,053h,041h,054h,04fh,055h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; a762  .N.SATOU. . . .
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; a772  . . . . . . . .
	defb 07fh,020h,00ch,020h,091h,022h,042h,047h,04dh,020h,04fh,046h,020h,053h,04eh,041h	; a782  . . ."BGM OF SNA
	defb 054h,043h,048h,045h,052h,022h,07fh,020h,07fh,020h,034h,020h,08bh,022h,054h,045h	; a792  TCHER". . 4 ."TE
	defb 041h,04dh,020h,04ch,04fh,047h,04fh,022h,043h,020h,090h,028h,053h,06ch,061h,076h	; a7a2  AM LOGO"C .(Slav
	defb 065h,020h,074h,06fh,020h,04dh,045h,054h,041h,04ch,029h,03bh,020h,08bh,043h,06fh	; a7b2  e to METAL). .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08ah,04dh,02eh,053h,049h	; a7c2  mposition. .M.SI
	defb 052h,041h,04bh,041h,057h,041h,039h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h	; a7d2  RAKAWA9 .Convers
	defb 069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh	; a7e2  ion. .M.IKARIKO/
	defb 04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08fh,022h,050h,052h	; a7f2  K.UEHARA. W ."PR
	defb 04fh,04ch,04fh,047h,055h,045h,020h,044h,045h,04dh,04fh,022h,03eh,020h,095h,028h	; a802  OLOGUE DEMO"> .(
	defb 042h,069h,06fh,020h,048h,061h,07ah,061h,072h,064h,05fh,053h,06eh,061h,074h,063h	; a812  Bio Hazard_Snatc
	defb 068h,065h,072h,029h,038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h	; a822  her)8 .Compositi
	defb 06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h	; a832  on. .M.IKARIKO:
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; a842  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; a852  IKARIKO/K.UEHARA
	defb 065h,020h,000h,06fh,020h,092h,022h,054h,048h,045h,04dh,045h,020h,04fh,046h,020h	; a862  e .o ."THEME OF
	defb 04fh,050h,045h,04eh,049h,04eh,047h,022h,039h,020h,09bh,028h,054h,077h,069h,06ch	; a872  OPENING"9 .(Twil
	defb 069h,067h,068h,074h,020h,06fh,066h,020h,04eh,065h,06fh,020h,04bh,06fh,062h,065h	; a882  ight of Neo Kobe
	defb 020h,043h,069h,074h,079h,029h,036h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h	; a892   City)6 .Composi
	defb 074h,069h,06fh,06eh,003h,020h,088h,053h,02eh,046h,055h,04bh,041h,04dh,049h,03bh	; a8a2  tion. .S.FUKAMI.
	defb 020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh	; a8b2   .Conversion. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h	; a8c2  .IKARIKO/K.UEHAR
	defb 041h,07fh,020h,057h,020h,08dh,022h,054h,049h,054h,04ch,045h,020h,054h,045h,04ch	; a8d2  A. W ."TITLE TEL
	defb 04fh,050h,022h,043h,020h,08dh,028h,045h,076h,069h,06ch,020h,052h,069h,070h,070h	; a8e2  OP"C .(Evil Ripp
	defb 06ch,065h,029h,03dh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; a8f2  le)= .Compositio
	defb 06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah	; a902  n. .M.IKARIKO: .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; a912  Conversion. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh	; a922  KARIKO/K.UEHARA.
	defb 020h,056h,020h,090h,022h,053h,04eh,041h,054h,043h,048h,045h,052h,020h,054h,049h	; a932   V ."SNATCHER TI
	defb 054h,04ch,045h,022h,043h,020h,08ah,028h,053h,071h,075h,065h,061h,06bh,021h,021h	; a942  TLE"C .(Squeak!!
	defb 029h,03eh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h	; a952  )> .Composition.
	defb 020h,094h,049h,02eh,04dh,049h,05ah,055h,054h,041h,04eh,049h,02fh,04dh,02eh,049h	; a962   .I.MIZUTANI/M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h	; a972  KARIKO/ .Convers
	defb 069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh	; a982  ion. .M.IKARIKO/
	defb 04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,053h,020h,095h,022h,054h,048h	; a992  K.UEHARA. S ."TH
	defb 045h,04dh,045h,020h,04fh,046h,020h,04dh,045h,054h,041h,04ch,020h,047h,045h,041h	; a9a2  EME OF METAL GEA
	defb 052h,022h,03eh,020h,08fh,028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,054h	; a9b2  R"> .(Theme of T
	defb 041h,052h,041h,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h	; a9c2  ARA)< .Compositi
	defb 06fh,06eh,003h,020h,088h,04dh,02eh,041h,044h,041h,043h,048h,049h,03bh,020h,08ah	; a9d2  on. .M.ADACHI. .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,093h,049h,02eh,04dh	; a9e2  Conversion. .I.M
	defb 049h,05ah,055h,054h,041h,04eh,049h,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; a9f2  IZUTANI/K.UEHARA
	defb 02ah,020h,0a7h,02dh,020h,072h,065h,06dh,069h,078h,020h,066h,072h,06fh,06dh,020h	; aa02  * .- remix from
	defb 022h,04dh,045h,054h,041h,04ch,020h,047h,045h,041h,052h,022h,020h,052h,043h,05fh	; aa12  "METAL GEAR" RC_
	defb 037h,035h,030h,020h,031h,039h,038h,037h,020h,02dh,07fh,020h,004h,020h,08fh,022h	; aa22  750 1987 -. . ."
	defb 050h,055h,052h,053h,055h,045h,052h,020h,050h,041h,052h,054h,031h,022h,03fh,020h	; aa32  PURSUER PART1"?
	defb 092h,028h,043h,072h,065h,065h,070h,069h,06eh,067h,020h,053h,069h,06ch,065h,06eh	; aa42  .(Creeping Silen
	defb 063h,065h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; aa52  ce). .Compositio
	defb 06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah	; aa62  n. .M.IKARIKO: .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; aa72  Conversion. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh	; aa82  KARIKO/K.UEHARA.
	defb 020h,056h,020h,08fh,022h,050h,055h,052h,053h,055h,045h,052h,020h,050h,041h,052h	; aa92   V ."PURSUER PAR
	defb 054h,032h,022h,041h,020h,08fh,028h,043h,072h,069h,06dh,069h,06eh,061h,06ch,020h	; aaa2  T2"A .(Criminal
	defb 04fh,06dh,065h,06eh,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; aab2  Omen)< .Composit
	defb 069h,06fh,06eh,003h,020h,088h,053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h	; aac2  ion. .S.MASUDA.
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; aad2  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; aae2  IKARIKO/K.UEHARA
	defb 07fh,020h,056h,020h,08fh,022h,050h,055h,052h,053h,055h,045h,052h,020h,050h,041h	; aaf2  . V ."PURSUER PA
	defb 052h,054h,033h,022h,03eh,020h,095h,028h,050h,06ch,065h,061h,073h,075h,072h,065h	; ab02  RT3"> .(Pleasure
	defb 020h,06fh,066h,020h,054h,065h,06eh,073h,069h,06fh,06eh,029h,039h,020h,08bh,043h	; ab12   of Tension)9 .C
	defb 06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h	; ab22  omposition. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h	; ab32  KARIKO: .Convers
	defb 069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh	; ab42  ion. .M.IKARIKO/
	defb 04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h,050h,055h	; ab52  K.UEHARA. V ."PU
	defb 052h,053h,055h,045h,052h,020h,050h,041h,052h,054h,034h,022h,041h,020h,090h,028h	; ab62  RSUER PART4"A .(
	defb 045h,06eh,064h,06ch,065h,073h,073h,020h,050h,075h,072h,073h,075h,065h,029h,03bh	; ab72  Endless Pursue).
	defb 020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h	; ab82   .Composition. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h	; ab92  M.IKARIKO: .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; aba2  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh	; abb2  KO/K.UEHARA. V .
	defb 022h,050h,055h,052h,053h,055h,045h,052h,020h,050h,041h,052h,054h,035h,022h,03fh	; abc2  "PURSUER PART5"?
	defb 020h,095h,028h,046h,06fh,06ch,06ch,06fh,077h,020h,075h,070h,020h,054h,068h,065h	; abd2   .(Follow up The
	defb 020h,053h,063h,065h,06eh,074h,029h,038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h	; abe2   Scent)8 .Compos
	defb 069h,074h,069h,06fh,06eh,003h,020h,088h,053h,02eh,04dh,041h,053h,055h,044h,041h	; abf2  ition. .S.MASUDA
	defb 03bh,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; ac02  . .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; ac12  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,056h,020h,08fh,022h,04bh,041h,054h,052h,049h,04eh,045h,020h	; ac22  RA. V ."KATRINE
	defb 050h,041h,052h,054h,031h,022h,041h,020h,08fh,028h,049h,06eh,06eh,06fh,063h,065h	; ac32  PART1"A .(Innoce
	defb 06eh,074h,020h,047h,069h,072h,06ch,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh	; ac42  nt Girl)< .Compo
	defb 073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h	; ac52  sition. .M.IKARI
	defb 04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h	; ac62  KO: .Conversion.
	defb 020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h	; ac72   .M.IKARIKO/K.UE
	defb 048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h,04bh,041h,054h,052h,049h,04eh	; ac82  HARA. V ."KATRIN
	defb 045h,020h,050h,041h,052h,054h,032h,022h,03fh,020h,092h,028h,054h,068h,065h,06dh	; ac92  E PART2"? .(Them
	defb 065h,020h,06fh,066h,020h,06bh,061h,074h,072h,069h,06eh,065h,029h,03bh,020h,08bh	; aca2  e of katrine). .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh,02eh	; acb2  Composition. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h,072h	; acc2  IKARIKO: .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; acd2  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,058h,020h,08eh,022h,057h	; ace2  /K.UEHARA. X ."W
	defb 052h,04fh,04eh,047h,020h,041h,04eh,053h,057h,045h,052h,022h,045h,020h,086h,028h	; acf2  RONG ANSWER"E .(
	defb 041h,078h,069h,061h,029h,040h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; ad02  Axia)@ .Composit
	defb 069h,06fh,06eh,003h,020h,088h,053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h	; ad12  ion. .S.MASUDA.
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; ad22  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; ad32  IKARIKO/K.UEHARA
	defb 07fh,020h,058h,020h,08bh,022h,042h,041h,054h,048h,020h,052h,04fh,04fh,04dh,022h	; ad42  . X ."BATH ROOM"
	defb 043h,020h,090h,028h,056h,069h,072h,075h,06ch,065h,06eh,074h,020h,053h,06dh,069h	; ad52  C .(Virulent Smi
	defb 06ch,065h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; ad62  le). .Compositio
	defb 06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah	; ad72  n. .M.IKARIKO: .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; ad82  Conversion. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh	; ad92  KARIKO/K.UEHARA.
	defb 020h,057h,020h,08eh,022h,04ah,04fh,059h,020h,044h,049h,056h,049h,053h,049h,04fh	; ada2   W ."JOY DIVISIO
	defb 04eh,022h,041h,020h,090h,028h,044h,065h,063h,061h,064h,061h,06eh,063h,065h,020h	; adb2  N"A .(Decadance
	defb 042h,065h,061h,074h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; adc2  Beat). .Composit
	defb 069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah	; add2  ion. .M.IKARIKO:
	defb 020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh	; ade2   .Conversion. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h	; adf2  .IKARIKO/K.UEHAR
	defb 041h,07fh,020h,05ah,020h,087h,022h,04ah,041h,049h,04dh,045h,022h,045h,020h,090h	; ae02  A. Z ."JAIME"E .
	defb 028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,04ah,041h,049h,04dh,045h,029h	; ae12  (Theme of JAIME)
	defb 03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; ae22  . .Composition.
	defb 08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h	; ae32  .M.SHIRAKAWA8 .C
	defb 06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh	; ae42  onversion. .M.IK
	defb 041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h	; ae52  ARIKO/K.UEHARA.
	defb 057h,020h,08dh,022h,04ah,049h,04eh,047h,04ch,045h,020h,042h,045h,04ch,04ch,022h	; ae62  W ."JINGLE BELL"
	defb 040h,020h,092h,028h,04ah,069h,06eh,067h,06ch,065h,020h,062h,065h,06ch,06ch,020h	; ae72  @ .(Jingle bell
	defb 032h,030h,034h,032h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; ae82  2042). .Composit
	defb 069h,06fh,06eh,003h,020h,08ah,050h,045h,041h,052h,020h,050h,04fh,049h,04eh,054h	; ae92  ion. .PEAR POINT
	defb 039h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,09eh	; aea2  9 .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; aeb2  M.IKARIKO/K.UEHA
	defb 052h,041h,02fh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,07fh,020h	; aec2  RA/M.SHIRAKAWA.
	defb 04ah,020h,08fh,022h,04fh,055h,054h,045h,052h,020h,048h,045h,041h,056h,045h,04eh	; aed2  J ."OUTER HEAVEN
	defb 031h,022h,03eh,020h,096h,028h,054h,068h,065h,020h,045h,06eh,074h,072h,061h,06eh	; aee2  1"> .(The Entran
	defb 063h,065h,020h,074h,06fh,020h,048h,065h,06ch,06ch,029h,038h,020h,08bh,043h,06fh	; aef2  ce to Hell)8 .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h,053h,02eh,046h,055h	; af02  mposition. .S.FU
	defb 04bh,041h,04dh,049h,01fh,020h,000h,01ch,020h,08ah,043h,06fh,06eh,076h,065h,072h	; af12  KAMI. .. .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; af22  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h,08fh,022h,04fh	; af32  /K.UEHARA. V ."O
	defb 055h,054h,045h,052h,020h,048h,045h,041h,056h,045h,04eh,032h,022h,040h,020h,091h	; af42  UTER HEAVEN2"@ .
	defb 028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,049h,05ah,041h,042h,045h,04ch	; af52  (Theme of IZABEL
	defb 029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h	; af62  ). .Composition.
	defb 020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah	; af72   .M.SHIRAKAWA8 .
	defb 043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h	; af82  Conversion. .M.I
	defb 04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh	; af92  KARIKO/K.UEHARA.
	defb 020h,057h,020h,08dh,022h,054h,049h,054h,04ch,045h,020h,050h,041h,052h,054h,031h	; afa2   W ."TITLE PART1
	defb 022h,041h,020h,091h,028h,054h,068h,065h,06dh,065h,020h,06fh,066h,020h,04ah,055h	; afb2  "A .(Theme of JU
	defb 04eh,04bh,045h,052h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; afc2  NKER). .Composit
	defb 069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h	; afd2  ion. .M.SHIRAKAW
	defb 041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h	; afe2  A8 .Conversion.
	defb 092h	; aff2

; ----------------------------------------------------------------------
; DATOS leido_AFF3: lo nombran f0A@8070 (2061 bytes)
;   0xaff3..0xb800  (2061 bytes)
DATA_leido_AFF3:
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; aff3  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,057h,020h,08dh,022h,054h,049h,054h,04ch,045h,020h,050h,041h	; b003  RA. W ."TITLE PA
	defb 052h,054h,032h,022h,041h,020h,091h,028h,054h,068h,065h,06dh,065h,020h,06fh,066h	; b013  RT2"A .(Theme of
	defb 020h,052h,041h,04eh,044h,041h,04dh,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh	; b023   RANDAM). .Compo
	defb 073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h	; b033  sition. .M.SHIRA
	defb 04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh	; b043  KAWA8 .Conversio
	defb 06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh	; b053  n. .M.IKARIKO/K.
	defb 055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08dh,022h,054h,049h,054h,04ch	; b063  UEHARA. W ."TITL
	defb 045h,020h,050h,041h,052h,054h,033h,022h,041h,020h,090h,028h,046h,061h,064h,065h	; b073  E PART3"A .(Fade
	defb 064h,020h,04dh,065h,06dh,06fh,072h,069h,065h,073h,029h,03ch,020h,08bh,043h,06fh	; b083  d Memories)< .Co
	defb 06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh,053h,048h	; b093  mposition. .M.SH
	defb 049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h,065h,072h	; b0a3  IRAKAWA8 .Conver
	defb 073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh	; b0b3  sion. .M.IKARIKO
	defb 02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08dh,022h,054h	; b0c3  /K.UEHARA. W ."T
	defb 049h,054h,04ch,045h,020h,050h,041h,052h,054h,035h,022h,042h,020h,08fh,028h,050h	; b0d3  ITLE PART5"B .(P
	defb 065h,061h,063h,065h,020h,06fh,066h,020h,04dh,069h,06eh,064h,029h,03ch,020h,08bh	; b0e3  eace of Mind)< .
	defb 043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,08bh,04dh,02eh	; b0f3  Composition. .M.
	defb 053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h,08ah,043h,06fh,06eh,076h	; b103  SHIRAKAWA8 .Conv
	defb 065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h	; b113  ersion. .M.IKARI
	defb 04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,055h,020h,092h	; b123  KO/K.UEHARA. U .
	defb 022h,042h,04ch,04fh,057h,020h,055h,050h,020h,054h,052h,049h,043h,059h,043h,04ch	; b133  "BLOW UP TRICYCL
	defb 045h,022h,07fh,020h,00bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h	; b143  E". . .Compositi
	defb 06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h	; b153  on. .M.IKARIKO:
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; b163  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; b173  IKARIKO/K.UEHARA
	defb 07fh,020h,056h,020h,090h,022h,04dh,04fh,052h,054h,055h,041h,052h,059h,020h,050h	; b183  . V ."MORTUARY P
	defb 041h,052h,054h,031h,022h,045h,020h,086h,028h,04dh,06fh,072h,067h,029h,040h,020h	; b193  ART1"E .(Morg)@
	defb 08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,089h,04dh	; b1a3  .Composition. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh,076h,065h	; b1b3  .IKARIKO: .Conve
	defb 072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh	; b1c3  rsion. .M.IKARIK
	defb 04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,07fh,020h,029h,020h	; b1d3  O/K.UEHARA. . )
	defb 08dh,022h,052h,045h,053h,054h,04fh,052h,041h,054h,049h,04fh,04eh,022h,07fh,020h	; b1e3  ."RESTORATION".
	defb 00dh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; b1f3  . .Composition.
	defb 089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh	; b203  .M.IKARIKO: .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; b213  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h	; b223  IKO/K.UEHARA. V
	defb 090h,022h,047h,04fh,04fh,044h,042h,059h,045h,020h,052h,041h,04eh,044h,041h,04dh	; b233  ."GOODBYE RANDAM
	defb 022h,040h,020h,091h,028h,045h,074h,065h,072h,06eh,061h,06ch,020h,050h,072h,06fh	; b243  "@ .(Eternal Pro
	defb 06dh,069h,073h,065h,029h,03ah,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; b253  mise): .Composit
	defb 069h,06fh,06eh,003h,020h,088h,053h,02eh,046h,055h,04bh,041h,04dh,049h,03bh,020h	; b263  ion. .S.FUKAMI.
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; b273  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; b283  IKARIKO/K.UEHARA
	defb 07fh,020h,059h,020h,089h,022h,052h,045h,051h,055h,049h,045h,04dh,022h,046h,020h	; b293  . Y ."REQUIEM"F
	defb 08bh,028h,046h,06fh,072h,020h,048h,061h,072h,072h,079h,029h,03eh,020h,08bh,043h	; b2a3  .(For Harry)> .C
	defb 06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,088h,053h,02eh,046h	; b2b3  omposition. .S.F
	defb 055h,04bh,041h,04dh,049h,03bh,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h	; b2c3  UKAMI. .Conversi
	defb 06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh	; b2d3  on. .M.IKARIKO/K
	defb 02eh,055h,045h,048h,041h,052h,041h,07fh,020h,057h,020h,08eh,022h,053h,045h,041h	; b2e3  .UEHARA. W ."SEA
	defb 052h,043h,048h,020h,04ch,049h,047h,048h,054h,022h,03fh,020h,093h,028h,053h,070h	; b2f3  RCH LIGHT"? .(Sp
	defb 072h,065h,061h,064h,069h,06eh,067h,020h,044h,069h,065h,068h,061h,072h,064h,029h	; b303  reading Diehard)
	defb 03ah,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; b313  : .Composition.
	defb 089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh	; b323  .M.IKARIKO: .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; b333  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,056h,020h	; b343  IKO/K.UEHARA. V
	defb 090h,022h,054h,052h,041h,04eh,053h,046h,04fh,052h,04dh,020h,052h,049h,053h,041h	; b353  ."TRANSFORM RISA
	defb 022h,040h,020h,08fh,028h,056h,069h,072h,074h,075h,061h,06ch,020h,049h,06dh,061h	; b363  "@ .(Virtual Ima
	defb 067h,065h,029h,03ch,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh	; b373  ge)< .Compositio
	defb 06eh,003h,020h,088h,053h,02eh,04dh,041h,053h,055h,044h,041h,03bh,020h,08ah,043h	; b383  n. .S.MASUDA. .C
	defb 06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh	; b393  onversion. .M.IK
	defb 041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h	; b3a3  ARIKO/K.UEHARA.
	defb 059h,020h,088h,022h,041h,043h,054h,049h,04fh,04eh,022h,03ch,020h,08dh,028h,044h	; b3b3  Y ."ACTION"< .(D
	defb 061h,06eh,067h,065h,072h,020h,044h,061h,06eh,063h,065h,003h,02eh,094h,061h,06eh	; b3c3  anger Dance...an
	defb 064h,020h,04ah,075h,073h,074h,069h,063h,065h,020h,066h,06fh,072h,020h,061h,06ch	; b3d3  d Justice for al
	defb 06ch,029h,030h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh	; b3e3  l)0 .Composition
	defb 003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h	; b3f3  . .M.SHIRAKAWA8
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; b403  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; b413  IKARIKO/K.UEHARA
	defb 07fh,020h,059h,020h,08ah,022h,045h,050h,049h,052h,04fh,047h,055h,045h,022h,043h	; b423  . Y ."EPIROGUE"C
	defb 020h,090h,028h,042h,065h,079h,06fh,06eh,064h,020h,053h,06fh,072h,072h,06fh,077h	; b433   .(Beyond Sorrow
	defb 073h,029h,03bh,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh	; b443  s). .Composition
	defb 003h,020h,08bh,04dh,02eh,053h,048h,049h,052h,041h,04bh,041h,057h,041h,038h,020h	; b453  . .M.SHIRAKAWA8
	defb 08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh	; b463  .Conversion. .M.
	defb 049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h	; b473  IKARIKO/K.UEHARA
	defb 07fh,020h,059h,020h,089h,022h,043h,052h,045h,044h,049h,054h,053h,022h,07fh,020h	; b483  . Y ."CREDITS".
	defb 010h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h	; b493  . .Composition.
	defb 089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah,020h,08ah,043h,06fh,06eh	; b4a3  .M.IKARIKO: .Con
	defb 076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh,02eh,049h,04bh,041h,052h	; b4b3  version. .M.IKAR
	defb 049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h,041h,07fh,020h,058h,020h	; b4c3  IKO/K.UEHARA. X
	defb 08bh,022h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,022h,040h,020h,096h,028h	; b4d3  ."GAME OVER"@ .(
	defb 04ch,061h,06dh,065h,06eh,074h,020h,066h,06fh,072h,020h,054h,068h,065h,020h,044h	; b4e3  Lament for The D
	defb 065h,061h,074h,068h,029h,038h,020h,08bh,043h,06fh,06dh,070h,06fh,073h,069h,074h	; b4f3  eath)8 .Composit
	defb 069h,06fh,06eh,003h,020h,089h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,03ah	; b503  ion. .M.IKARIKO:
	defb 020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h,04dh	; b513   .Conversion. .M
	defb 02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h,052h	; b523  .IKARIKO/K.UEHAR
	defb 041h,07fh,020h,07fh,020h,029h,020h,08ah,022h,045h,04eh,044h,049h,04eh,047h,020h	; b533  A. . ) ."ENDING
	defb 031h,022h,03ah,020h,0a5h,028h,04dh,061h,073h,074h,065h,072h,020h,06fh,066h,020h	; b543  1": .(Master of
	defb 050h,075h,070h,070h,065h,074h,073h,020h,041h,06dh,06fh,06eh,067h,020h,054h,068h	; b553  Puppets Among Th
	defb 065h,020h,044h,069h,073h,065h,061h,073h,065h,029h,030h,020h,08bh,043h,06fh,06dh	; b563  e Disease)0 .Com
	defb 070h,06fh,073h,069h,074h,069h,06fh,06eh,003h,020h,087h,04dh,02eh,049h,05ah,055h	; b573  position. .M.IZU
	defb 04dh,049h,03ch,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h	; b583  MI< .Conversion.
	defb 020h,092h,04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h	; b593   .M.IKARIKO/K.UE
	defb 048h,041h,052h,041h,015h,020h,000h,07fh,020h,07fh,020h,011h,020h,091h,022h,054h	; b5a3  HARA. .. . . ."T
	defb 048h,045h,04dh,045h,020h,04fh,046h,020h,045h,04eh,044h,049h,04eh,047h,022h,02fh	; b5b3  HEME OF ENDING"/
	defb 020h,0b6h,028h,057h,065h,020h,048h,061h,076h,065h,020h,074h,06fh,020h,053h,074h	; b5c3   .(We Have to St
	defb 072h,075h,067h,067h,06ch,065h,020h,066h,06fh,072h,020h,04fh,075h,072h,020h,046h	; b5d3  ruggle for Our F
	defb 075h,074h,075h,072h,065h,020h,041h,067h,061h,069h,06eh,073h,074h,020h,04fh,075h	; b5e3  uture Against Ou
	defb 072h,020h,044h,06fh,075h,062h,074h,029h,026h,020h,08bh,043h,06fh,06dh,070h,06fh	; b5f3  r Doubt)& .Compo
	defb 073h,069h,074h,069h,06fh,06eh,003h,020h,087h,04dh,02eh,049h,05ah,055h,04dh,049h	; b603  sition. .M.IZUMI
	defb 03ch,020h,08ah,043h,06fh,06eh,076h,065h,072h,073h,069h,06fh,06eh,003h,020h,092h	; b613  < .Conversion. .
	defb 04dh,02eh,049h,04bh,041h,052h,049h,04bh,04fh,02fh,04bh,02eh,055h,045h,048h,041h	; b623  M.IKARIKO/K.UEHA
	defb 052h,041h,07fh,020h,056h,020h,086h,04eh,061h,06dh,069h,06eh,067h,003h,020h,091h	; b633  RA. V .Naming. .
	defb 04eh,02eh,04dh,041h,054h,053h,055h,049h,02fh,048h,02eh,04bh,04fh,04ah,049h,04dh	; b643  N.MATSUI/H.KOJIM
	defb 041h,07fh,020h,04eh,020h,0a5h,061h,06ch,06ch,020h,073h,06fh,06eh,067h,073h,020h	; b653  A. N .all songs
	defb 070h,075h,062h,06ch,069h,073h,068h,065h,064h,020h,062h,079h,020h,022h,054h,048h	; b663  published by "TH
	defb 045h,020h,053h,04eh,041h,054h,043h,048h,045h,052h,022h,02eh,020h,09fh,065h,078h	; b673  E SNATCHER". .ex
	defb 063h,070h,074h,022h,04dh,045h,054h,041h,04ch,020h,047h,045h,041h,052h,022h,02ch	; b683  cpt"METAL GEAR",
	defb 022h,04ah,049h,04eh,047h,04ch,045h,020h,042h,045h,04ch,04ch,022h,034h,020h,098h	; b693  "JINGLE BELL"4 .
	defb 073h,074h,075h,064h,069h,06fh,020h,022h,053h,04fh,055h,04eh,044h,020h,04ch,041h	; b6a3  studio "SOUND LA
	defb 042h,04fh,022h,020h,031h,039h,038h,038h,07fh,020h,07fh,020h,07fh,020h,04ch,020h	; b6b3  BO" 1988. . . L
	defb 092h,02dh,020h,073h,070h,065h,063h,069h,061h,06ch,020h,074h,068h,061h,06eh,06bh	; b6c3  .- special thank
	defb 073h,020h,02dh,07fh,020h,019h,020h,085h,041h,053h,043h,049h,049h,04bh,020h,083h	; b6d3  s -. . .ASCIIK .
	defb 04eh,045h,043h,04dh,020h,089h,050h,041h,04eh,041h,053h,04fh,04eh,049h,043h,047h	; b6e3  NECM .PANASONICG
	defb 020h,085h,053h,041h,04eh,059h,04fh,04bh,020h,086h,053h,045h,049h,044h,045h,04eh	; b6f3   .SANYOK .SEIDEN
	defb 04ah,020h,084h,053h,04fh,04eh,059h,07fh,020h,07fh,020h,07fh,020h,09eh,020h,064h	; b703  J .SONY. . . . d
	defb 069h,06eh,061h,06dh,069h,063h,020h,073h,074h,065h,072h,065h,06fh,020h,073h,06fh	; b713  inamic stereo so
	defb 072h,072h,06fh,075h,06eh,064h,020h,073h,06fh,075h,06eh,064h,039h,020h,090h,063h	; b723  rround sound9 .c
	defb 06fh,06ch,06fh,072h,020h,062h,079h,020h,020h,06bh,06fh,06eh,061h,06dh,069h,039h	; b733  olor by  konami9
	defb 020h,09eh,076h,069h,064h,065h,06fh,020h,065h,071h,075h,069h,070h,06dh,065h,06eh	; b743   .video equipmen
	defb 074h,020h,06bh,06fh,06eh,061h,06dh,069h,020h,04ah,050h,04eh,020h,06ch,074h,064h	; b753  t konami JPN ltd
	defb 07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,03fh,020h,08dh,043h,020h,031h	; b763  . . . . . ? .C 1
	defb 039h,038h,038h,020h,04bh,04fh,04eh,041h,04dh,049h,040h,020h,092h,061h,06ch,06ch	; b773  988 KONAMI@ .all
	defb 020h,072h,069h,067h,068h,074h,020h,072h,065h,073h,065h,072h,076h,065h,064h,07fh	; b783   right reserved.
	defb 020h,00eh,020h,095h,04bh,04fh,04eh,041h,04dh,049h,020h,052h,020h,067h,061h,06dh	; b793   . .KONAMI R gam
	defb 065h,020h,072h,065h,06ch,065h,061h,073h,065h,036h,020h,09fh,050h,072h,065h,073h	; b7a3  e release6 .Pres
	defb 065h,06eh,074h,065h,064h,020h,062h,079h,020h,054h,065h,061h,06dh,020h,022h,04dh	; b7b3  ented by Team "M
	defb 045h,054h,041h,04ch,020h,053h,04ch,041h,056h,045h,022h,07fh,020h,059h,020h,092h	; b7c3  ETAL SLAVE". Y .
	defb 02dh,020h,020h,053h,065h,065h,020h,059h,06fh,075h,020h,04eh,065h,078h,074h,020h	; b7d3  -  See You Next
	defb 020h,02dh,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h,07fh,020h	; b7e3   -. . . . . . .
	defb 016h,020h,000h,050h,020h,050h,020h,000h,000h,000h,0ffh,0ffh,000h	; b7f3  . .P P ......
