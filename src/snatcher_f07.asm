; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f07 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9131  (305 bytes)
; ======================================================================


tiro_cada_cuadro:		; motor 0x466F: el estado 0x93C4 (B se cuenta hacia atras con djnz)
	ld a,(093c4h)		;9000   ; estado 1: empieza
	ld b,a			;9003   ; B = el estado; cada djnz pasa al siguiente
	djnz tiro_estado2		;9004
	ld hl,0945fh		;9006   ; 0x93C6 = la lista de casillas de los blancos (0x945F)
	ld (093c6h),hl		;9009
	ld hl,00000h		;900c   ; aciertos y fallos a 0
	ld (093bch),hl		;900f
	ld (093beh),hl		;9012   ; 0x93BE
	ld (093cbh),hl		;9015   ; 0x93CB
	ld (093cdh),hl		;9018   ; 0x93CD
	ld de,01082h		;901b   ; 0x93CA = nivel (variable 0x1082 del guion)
	call 053a9h		;901e   ; -> f05 lee_variable
	ld (093cah),a		;9021
	jp tiro_siguiente		;9024   ; al estado 2
tiro_estado2:		; sonido 0x940D, cartel de 0x942F y la mano de dibujos (0x92D4); espera 0x20 cuadros
	djnz tiro_estado3		;9027   ; no: estado 3
	ld hl,0940dh		;9029   ; peticion de sonido
	call 0c88ch		;902c   ; -> f04 sonido
	ld de,0942fh		;902f   ; el cartel de 0x942F, en sus dos sitios (0x9281 y 0x9295)
	call cartel_281		;9032
	ld de,0942fh		;9035
	call cartel_295		;9038
	call tiro_mano		;903b   ; la mano (0x92D4)
	ld a,020h		;903e   ; espera 0x20 cuadros
	ld (093c8h),a		;9040
	jp tiro_siguiente		;9043   ; al estado 3
tiro_estado3:		; espera (0x925A)
	djnz tiro_estado4		;9046
	jp tiro_cuenta_atras		;9048   ; espera los cuadros de 0x93C8
tiro_estado4:		; 0x40 cuadros
	djnz tiro_estado5		;904b   ; no: estado 5
	ld a,040h		;904d   ; espera 0x40 cuadros
	ld (093c8h),a		;904f
	jp tiro_siguiente		;9052   ; al estado 5
tiro_estado5:		; sonido 0x94B5, cartel de 0x9435, disparos (0xB5A2) a 0
	djnz tiro_estado6		;9055   ; no: estado 6
	ld hl,094b5h		;9057   ; peticion de sonido
	call 0c88ch		;905a   ; -> f04 sonido
	ld de,09435h		;905d   ; el cartel de 0x9435
	call cartel_281		;9060
	ld de,09435h		;9063
	call cartel_295		;9066
	xor a			;9069   ; 0xB5A2: disparos hechos, a 0
	ld (0b5a2h),a		;906a
	ld a,008h		;906d   ; y 8 cuadros
	ld (093c8h),a		;906f
	jp tiro_siguiente		;9072
tiro_estado6:		; espera
	djnz tiro_blanco		;9075
	jp tiro_cuenta_atras		;9077   ; espera
tiro_blanco:		; estado 7: sale un blanco; a los 0x30 se acaba (0x924C)
	dec b			;907a   ; estado 7 (B llega a 1)
	jp nz,tiro_espera		;907b   ; no: estado 8 (la espera)
	ld a,(093cbh)		;907e   ; 0x93CB: blancos que han salido (BCD)
	cp 030h		;9081
	jp z,tiro_ultimo		;9083   ; 0x30 blancos: se acaba
	and a			;9086   ; cada 6 (0, 6, 0x12, 0x18, 0x24) se elige al azar (R) cual sera el distinto
	jr z,tiro_distinto		;9087   ; el 0
	cp 006h		;9089
	jr z,tiro_distinto		;908b   ; el 6
	cp 012h		;908d
	jr z,tiro_distinto		;908f   ; el 0x12
	cp 018h		;9091
	jr z,tiro_distinto		;9093   ; el 0x18
	cp 024h		;9095
	jr nz,tiro_tiempo		;9097   ; no es ninguno: sigue
tiro_distinto:		; 0x93CD = 0x93CB + 0-4 al azar
	ld (093cdh),a		;9099
	ld b,a			;909c
	ld a,r		;909d   ; R: al azar
	and 007h		;909f
	cp 005h		;90a1
	jr c,tiro_distinto2		;90a3   ; de 0 a 4
	sub 003h		;90a5   ; 5-7 -> 2-4
tiro_distinto2:		; + el azar, en BCD
	add a,b			;90a7   ; suma BCD
	daa			;90a8
	ld (093cdh),a		;90a9
tiro_tiempo:		; el tiempo del blanco: el del nivel (0x9441) + 0x10 menos un azar (0x9131), / 2
	ld de,09441h		;90ac   ; tiempo del nivel
	ld a,(093cah)		;90af
	call 04144h		;90b2   ; -> f05 tabla_de | E = el tiempo del nivel A (0x4144)
	ld hl,(093c6h)		;90b5   ; la casilla siguiente de la lista
	ld c,(hl)			;90b8   ; C = la casilla
	inc hl			;90b9
	ld (093c6h),hl		;90ba   ; el puntero a la siguiente
	ld a,e			;90bd
	add a,010h		;90be   ; + 0x10
	ld e,a			;90c0
	ld a,(093cah)		;90c1   ; la mascara de azar del nivel
	ld hl,09131h		;90c4
	call 04173h		;90c7   ; -> f05 suma_hl_a
	ld a,(hl)			;90ca   ; B = la mascara
	ld b,a			;90cb
	ld a,r		;90cc   ; R / 4, con la mascara
	rra			;90ce
	rra			;90cf
	and b			;90d0
	ld b,a			;90d1
	ld a,e			;90d2
	sub b			;90d3   ; tiempo - azar
	jr z,tiro_tiempo_min		;90d4   ; 0: el minimo
	jr nc,tiro_tiempo2		;90d6   ; (y si es negativo tambien sigue: el jr nc salta a la linea siguiente)
tiro_tiempo_min:		; si el azar se lo come todo, el tiempo entero
	ld a,e			;90d8   ; tiempo sin restar
tiro_tiempo2:		; 0x93C8 = tiempo / 2
	rra			;90d9   ; / 2
	and 07fh		;90da
	ld (093c8h),a		;90dc
	ld a,027h		;90df   ; A = 0x27 (blanco normal) o 0x26 (el distinto)
	ld b,a			;90e1
	ld a,(093cbh)		;90e2   ; este blanco es el distinto?
	ld hl,093cdh		;90e5
	cp (hl)			;90e8
	jr z,tiro_es_distinto		;90e9   ; si: el dibujo 0x26
	ld hl,093ceh		;90eb
	inc (hl)			;90ee   ; 0x93CE + 1: la ronda
	call tiro_ronda		;90ef   ; y su dibujo
	jr tiro_cuenta		;90f2
tiro_es_distinto:		; este es el distinto: 0x26
	dec b			;90f4   ; B = 0x26
tiro_cuenta:		; un blanco mas (BCD)
	add a,001h		;90f5   ; 0x93CB + 1
	daa			;90f7
	ld (093cbh),a		;90f8
tiro_casilla:		; busca una casilla libre (0x9123, 0x9118) a partir de C
	push bc			;90fb
	call tiro_casilla_azar		;90fc   ; la casilla C (0x9123) y si esta libre (0x9118)
	call tiro_libre		;90ff
	ld h,c			;9102
	pop bc			;9103
	jr c,tiro_pon		;9104   ; libre: a ponerlo
	ld a,h			;9106   ; ocupada: la siguiente (de 9 a 1)
	cp 00ah		;9107   ; la siguiente casilla, hasta la 9
	jr c,tiro_casilla2		;9109
	ld a,001h		;910b   ; y vuelta a la 1
tiro_casilla2:		; C = la casilla siguiente
	ld c,a			;910d   ; sigue buscando
	jr tiro_casilla		;910e
tiro_pon:		; el blanco (A = 0x27 o 0x26) en la casilla (0x61A4)
	ex de,hl			;9110   ; HL = la casilla
	ld a,b			;9111   ; A = el dibujo del blanco
	call 061a4h		;9112   ; -> f05 objeto_busca | 0x61A4: pone el objeto
	jp tiro_siguiente		;9115   ; al estado 8
tiro_libre:		; CF segun este libre la casilla HL (0x61A4 con A = 0x25)
	push bc			;9118
	push de			;9119
	ex de,hl			;911a
	ld a,025h		;911b   ; 0x25: pregunta
	call 061a4h		;911d   ; -> f05 objeto_busca | CF = libre
	pop de			;9120
	pop bc			;9121
	ret			;9122
tiro_casilla_azar:		; C = C + 0 o 1 al azar; HL = la palabra C de 0x9449
	ld a,r		;9123   ; R: azar
	rra			;9125
	rra			;9126
	and 001h		;9127
	add a,c			;9129
	ld c,a			;912a   ; C = la casilla
	ld de,09449h		;912b   ; 0x9449: las casillas (0xFDC2-0xFDCA)
	jp 04144h		;912e   ; -> f05 tabla_de

; ----------------------------------------------------------------------
; DATOS leido_9131: lo nombran f07@90C4 (4 bytes)
;   0x9131..0x9135  (4 bytes)
DATA_leido_9131:
	defb 003h,007h,00bh,00fh	; 9131

; ======================================================================
; CODIGO 0x9135..0x93bc  (647 bytes)
; ======================================================================


tiro_espera:		; estado 8: cuenta 0x93C8; al acabar, otra vez el estado 7
	djnz tiro_estado9		;9135   ; no: estado 9
	ld hl,093c8h		;9137   ; tiempo del blanco
	dec (hl)			;913a
	ret nz			;913b   ; quedan cuadros
	ld hl,093c4h		;913c   ; al estado anterior: otro blanco
	dec (hl)			;913f
	ret			;9140   ; al 7: otro blanco
tiro_estado9:		; espera
	djnz tiro_fin_cartel		;9141
	jp tiro_cuenta_atras		;9143   ; espera
tiro_fin_cartel:		; cartel de 0x943B y 0x20 cuadros
	djnz tiro_estado_b		;9146   ; no: estado 0x0B
	ld de,0943bh		;9148   ; el cartel
	call cartel_281		;914b   ; en sus dos sitios
	ld de,0943bh		;914e
	call cartel_295		;9151
	ld a,020h		;9154   ; espera 0x20
	ld (093c8h),a		;9156
	jp tiro_siguiente		;9159   ; al estado siguiente
tiro_estado_b:		; espera
	djnz tiro_resultado1		;915c
	jp tiro_cuenta_atras		;915e   ; espera
tiro_resultado1:		; el texto de 0x93EF con 0xCF9D y 8 cuadros
	djnz tiro_estado_d		;9161   ; no: estado 0x0D
	ld hl,093efh		;9163   ; 6 letras de 0x93EF
	ld a,006h		;9166
	call 0cf9dh		;9168   ; -> f04 texto_pinta
	ld a,008h		;916b   ; espera 8
	ld (093c8h),a		;916d
	jp tiro_siguiente		;9170   ; al siguiente
tiro_estado_d:		; espera
	djnz tiro_resultado2		;9173
	jp tiro_cuenta_atras		;9175   ; espera
tiro_resultado2:		; sonido 0x9B4B y el texto de 0x93CF
	djnz tiro_estado_f		;9178   ; no: estado 0x0F
	ld hl,09b4bh		;917a   ; peticion de sonido
	call 0c88ch		;917d   ; -> f04 sonido
	ld hl,093cfh		;9180   ; 5 letras de 0x93CF
	ld a,005h		;9183
	call 0cf9dh		;9185   ; -> f04 texto_pinta
	ld a,008h		;9188   ; espera 8
	ld (093c8h),a		;918a
	jp tiro_siguiente		;918d
tiro_estado_f:		; espera
	djnz tiro_disparos		;9190
	jp tiro_cuenta_atras		;9192   ; espera
tiro_disparos:		; los disparos (0xB5A2) en cifras (0x9262, 0x928C) y su texto
	djnz tiro_estado_11		;9195   ; no: estado 0x11
	call cifras_disparos		;9197   ; 0xB5A2 en dos cifras en 0x93D9
	ld hl,093d9h		;919a   ; las cifras a Shift-JIS
	call cifra_sjis		;919d
	inc hl			;91a0   ; la segunda cifra
	inc hl			;91a1
	call cifra_sjis		;91a2
	ld hl,09b4bh		;91a5   ; sonido
	call 0c88ch		;91a8   ; -> f04 sonido
	ld hl,093d7h		;91ab   ; el texto de 0x93D7
	ld a,005h		;91ae
	call 0cf9dh		;91b0   ; -> f04 texto_pinta
	ld a,008h		;91b3   ; espera 8
	ld (093c8h),a		;91b5
	jp tiro_siguiente		;91b8
tiro_estado_11:		; espera
	djnz tiro_aciertos		;91bb
	jp tiro_cuenta_atras		;91bd   ; espera
tiro_aciertos:		; los aciertos (0x93BC) en cifras y su texto
	djnz tiro_estado_13		;91c0   ; no: estado 0x13
	call cifras_aciertos		;91c2   ; 0x93BC en dos cifras en 0x93E1
	ld hl,093e1h		;91c5
	call cifra_sjis		;91c8
	inc hl			;91cb   ; la segunda cifra
	inc hl			;91cc
	call cifra_sjis		;91cd
	ld hl,09b4bh		;91d0   ; sonido
	call 0c88ch		;91d3   ; -> f04 sonido
	ld hl,093dfh		;91d6   ; el texto de 0x93DF
	ld a,005h		;91d9
	call 0cf9dh		;91db   ; -> f04 texto_pinta
	ld a,008h		;91de
	ld (093c8h),a		;91e0   ; espera 8
	jp tiro_siguiente		;91e3
tiro_estado_13:		; espera
	djnz tiro_otros		;91e6
	jp tiro_cuenta_atras		;91e8   ; espera
tiro_otros:		; 0x93BD en cifras y su texto
	djnz tiro_estado_15		;91eb   ; no: estado 0x15
	call cifras_otros		;91ed   ; 0x93BD en dos cifras en 0x93E9
	ld hl,093e9h		;91f0
	call cifra_sjis		;91f3
	inc hl			;91f6   ; la segunda
	inc hl			;91f7
	call cifra_sjis		;91f8
	ld hl,09b4bh		;91fb   ; sonido
	call 0c88ch		;91fe   ; -> f04 sonido
	ld hl,093e7h		;9201   ; el texto de 0x93E7
	ld a,005h		;9204
	call 0cf9dh		;9206   ; -> f04 texto_pinta
	ld a,020h		;9209   ; espera 0x20
	ld (093c8h),a		;920b
	jp tiro_siguiente		;920e
tiro_estado_15:		; espera
	djnz tiro_notas		;9211
	jp tiro_cuenta_atras		;9213   ; espera
tiro_notas:		; los resultados a las variables del guion y vuelve al motor (0x69E5)
	djnz tiro_estado_otro		;9216   ; no: el ultimo estado
	call nota_nivel		;9218   ; nivel, fallos, nota de los fallos, disparos sobrantes, nota final, 0x93C2, perfecto
	call nota_fallos		;921b   ; fallos
	call nota_fallos2		;921e
	call nota_sobran		;9221   ; disparos sobrantes
	call nota_final		;9224   ; la nota
	call nota_93C2		;9227
	call perfecto		;922a   ; el perfecto
	xor a			;922d   ; estado 0 y la mira fuera
	ld (093c4h),a		;922e
	ld (0ba00h),a		;9231
	inc a			;9234   ; 0xDB1D = 1
	ld (0db1dh),a		;9235
	jp 069e5h		;9238   ; -> f05 mira_sprites_motor | y el motor recoge la mira
tiro_estado_otro:		; 0xDB1D = 0 y la ventana de texto (0x7869, 0x6973)
	xor a			;923b   ; 0xDB1D = 0
	ld (0db1dh),a		;923c
	ld ix,0b600h		;923f   ; la ventana de 0xB600
	call 07869h		;9243   ; -> f05 ventana_borra
	call 06973h		;9246   ; -> f05 mira_f0c_pon
	jp tiro_siguiente		;9249   ; al estado siguiente
tiro_ultimo:		; los 0x30 blancos: 0x93C8 = 0x80 y dos estados mas
	ld hl,093c8h		;924c   ; espera 0x80
	ld (hl),080h		;924f
	ld hl,093c4h		;9251
	inc (hl)			;9254   ; + 1, y + 1 en 0x9255: dos estados
tiro_siguiente:		; 0x93C4 + 1: el estado siguiente
	ld hl,093c4h		;9255   ; al estado siguiente
	inc (hl)			;9258
	ret			;9259
tiro_cuenta_atras:		; 0x93C8 - 1; a 0, el estado siguiente
	ld hl,093c8h		;925a   ; cuadros que faltan
	dec (hl)			;925d
	ret nz			;925e
	jp tiro_siguiente		;925f   ; a 0: al siguiente
cifras_disparos:		; HL = 0x93D9, A = 0xB5A2
	ld hl,093d9h		;9262   ; disparos
	ld a,(0b5a2h)		;9265
	jr bcd_a_cifras		;9268   ; a dos cifras
cifras_aciertos:		; HL = 0x93E1, A = 0x93BC
	ld hl,093e1h		;926a   ; aciertos
	ld a,(093bch)		;926d
	jr bcd_a_cifras		;9270   ; a dos cifras
cifras_otros:		; HL = 0x93E9, A = 0x93BD
	ld hl,093e9h		;9272   ; 0x93BD
	ld a,(093bdh)		;9275
bcd_a_cifras:		; A (BCD) a dos palabras en (HL): decenas y unidades
	ld c,a			;9278   ; decenas
	and 0f0h		;9279
	rra			;927b
	rra			;927c
	rra			;927d
	rra			;927e
	ld (hl),a			;927f   ; (HL) = decenas
	inc hl			;9280
	ld (hl),000h		;9281   ; byte alto 0
	inc hl			;9283
	ld a,c			;9284   ; unidades
	and 00fh		;9285
	ld (hl),a			;9287   ; (HL+2) = unidades
	inc hl			;9288
	ld (hl),000h		;9289
	ret			;928b
cifra_sjis:		; la palabra (HL) = 0x824F (el 0 de Shift-JIS) + cifra; la cifra 0x0A da 0x8040
	ld a,(hl)			;928c   ; la cifra
	inc hl			;928d
	ld b,(hl)			;928e   ; BC = la palabra
	ld c,a			;928f
	cp 00ah		;9290   ; 0x0A: 0xFDF1, que suma 0x8040
	jr nz,cifra_sjis2		;9292   ; una cifra: 0x824F + cifra
	ld bc,0fdf1h		;9294
cifra_sjis2:		; 0x824F + cifra, guardado al reves en (HL)
	ex de,hl			;9297
	ld hl,0824fh		;9298   ; 0x824F es el codigo Shift-JIS del 0
	add hl,bc			;929b   ; HL = el codigo
	ex de,hl			;929c
	ld (hl),d			;929d   ; primero el byte alto
	dec hl			;929e
	ld (hl),e			;929f
	ret			;92a0
cartel_281:		; el cartel DE en la casilla 0x0281
	ld hl,00281h		;92a1   ; casilla 0x0281
	jr cartel		;92a4
cartel_295:		; el cartel DE en la casilla 0x0295
	ld hl,00295h		;92a6   ; casilla 0x0295
cartel:		; dos filas de dos casillas (0x92C3), la segunda 0x20 mas abajo
	push de			;92a9   ; primera fila
	push hl			;92aa
	call cartel_fila		;92ab   ; la primera
	pop hl			;92ae
	ld de,00020h		;92af   ; segunda fila
	add hl,de			;92b2
	pop de			;92b3
	inc de			;92b4   ; los dibujos siguientes
	inc de			;92b5
	push de			;92b6
	push hl			;92b7
	call cartel_fila		;92b8   ; la segunda
	pop hl			;92bb
	ld de,00020h		;92bc
	add hl,de			;92bf
	pop de			;92c0
	inc de			;92c1
	inc de			;92c2
cartel_fila:		; 2 casillas con los dibujos de (DE) (0x4255)
	ld b,002h		;92c3   ; 2 casillas
cartel_casilla:		; una casilla (0x4255)
	push bc			;92c5
	push de			;92c6
	push hl			;92c7
	ld a,(de)			;92c8
	call 04255h		;92c9   ; -> f05 casilla_lmmm2 | 0x4255: el dibujo A en la casilla HL
	pop hl			;92cc   ; la casilla siguiente
	inc hl			;92cd
	pop de			;92ce
	inc de			;92cf   ; el dibujo siguiente
	pop bc			;92d0
	djnz cartel_casilla		;92d1   ; las B
	ret			;92d3
tiro_mano:		; 13 pasos de 0x947E y 0x94B6 (0x95A0)
	ld b,00dh		;92d4   ; 13
tiro_mano2:		; el paso B de las dos tablas
	push bc			;92d6
	ld a,b			;92d7
	ld hl,0947eh		;92d8   ; 0x947E
	call dibujo_tabla		;92db   ; la tabla de 0x947E
	pop bc			;92de
	push bc			;92df
	ld a,b			;92e0
	ld hl,094b6h		;92e1   ; 0x94B6
	call dibujo_tabla		;92e4   ; y la tabla de 0x94B6
	pop bc			;92e7
	djnz tiro_mano2		;92e8   ; B pasos
	ret			;92ea
tiro_ronda:		; el dibujo de la ronda 0x93CE (tabla 0x9627, 0x95A0)
	push af			;92eb
	push de			;92ec
	push bc			;92ed
	ld a,(093ceh)		;92ee   ; 0x93CE
	ld hl,09627h		;92f1
	call dibujo_tabla		;92f4   ; la entrada de la ronda
	pop bc			;92f7
	pop de			;92f8
	pop af			;92f9
	ret			;92fa
nota_nivel:		; variable 0x1004 = el nivel
	ld a,(093cah)		;92fb   ; 0x93CA
	ld de,01004h		;92fe
	jp 05446h		;9301   ; -> f05 pon_variable | 0x1004 = el nivel
nota_fallos:		; 0x93C3 = 0x19 - 0x93BE; 0x1011 = eso; y 0x01CB = 1 si no hay ningun fallo
	ld a,(093beh)		;9304   ; 0x19 - 0x93BE
	ld c,a			;9307
	ld a,019h		;9308
	sub c			;930a
	ld c,a			;930b
	and a			;930c
	ld (093c3h),a		;930d   ; 0x93C3 = 0x19 - 0x93BE
	push af			;9310
	ld a,001h		;9311   ; 0x01CB = 1 si es 0
	ld de,001cbh		;9313
	call z,05446h		;9316   ; -> f05 pon_variable | 0x01CB = 1
	pop af			;9319
	ld de,01011h		;931a
	jp 05446h		;931d   ; -> f05 pon_variable | 0x1011 = 0x93C3
nota_fallos2:		; variable 0x1012 = 0-5 segun 0x93C3 (0, <3, <8, <0x15, <0x19, 0x19)
	ld a,(093c3h)		;9320   ; escalones
	ld c,000h		;9323
	and a			;9325
	jr z,nota_fallos3		;9326   ; 0: nota 0
	inc c			;9328
	cp 003h		;9329   ; menos de 3
	jr c,nota_fallos3		;932b
	inc c			;932d
	cp 008h		;932e   ; menos de 8
	jr c,nota_fallos3		;9330
	inc c			;9332
	cp 015h		;9333   ; menos de 0x15
	jr c,nota_fallos3		;9335
	inc c			;9337
	cp 019h		;9338   ; menos de 0x19
	jr c,nota_fallos3		;933a
	inc c			;933c   ; 0x19 o mas: 5
nota_fallos3:		; 0x1012
	ld a,c			;933d   ; a la variable
	ld de,01012h		;933e
	jp 05446h		;9341   ; -> f05 pon_variable | 0x1012 = la nota
nota_sobran:		; 0x93C1 = disparos - aciertos (BCD); 0x1003 = 0-3 segun eso; 0x0201 = 1 si 0
	ld a,(093bch)		;9344   ; disparos - aciertos
	ld c,a			;9347
	ld a,(0b5a2h)		;9348
	sub c			;934b
	daa			;934c   ; BCD
	ld (093c1h),a		;934d   ; 0x93C1
	and a			;9350
	ld c,000h		;9351   ; escalones: 0, <6, <0x11, el resto
	jr z,nota_sobran2		;9353   ; 0: nota 0
	inc c			;9355
	cp 006h		;9356
	jr c,nota_sobran2		;9358
	inc c			;935a
	cp 011h		;935b
	jr c,nota_sobran2		;935d
	inc c			;935f   ; 0x11 o mas: 3
nota_sobran2:		; 0x1003 y, si 0, 0x0201 = 1
	ld a,c			;9360
	push af			;9361   ; 0x1003
	ld de,01003h		;9362
	call 05446h		;9365   ; -> f05 pon_variable | 0x1003 = la nota
	pop af			;9368
	and a			;9369
	ret nz			;936a   ; no es 0: nada mas
	inc a			;936b
	ld de,00201h		;936c
	jp 05446h		;936f   ; -> f05 pon_variable | 0x0201 = 1
nota_final:		; variable 0x1002 = 0-5 segun 0x93BF (y 0x93C1)
	ld a,(093bfh)		;9372   ; 0x93BF: 4 o mas -> 5
	cp 004h		;9375
	ld c,005h		;9377
	jr nc,nota_final2		;9379
	dec c			;937b
	cp 003h		;937c
	jr z,nota_final2		;937e   ; 3: 4
	dec c			;9380
	cp 002h		;9381
	jr z,nota_final2		;9383   ; 2: 3
	dec c			;9385
	cp 001h		;9386
	jr z,nota_final2		;9388   ; 1: 2
	dec c			;938a
	ld a,(093c1h)		;938b   ; 0: segun sobren disparos
	and a			;938e
	jr nz,nota_final2		;938f   ; 0 y sobran disparos: 1
	dec c			;9391   ; 0 y ninguno sobra: 0
nota_final2:		; 0x1002
	ld a,c			;9392   ; a la variable
	ld de,01002h		;9393
	jp 05446h		;9396   ; -> f05 pon_variable | 0x1002 = la nota
nota_93C2:		; variable 0x01CC = 0x93C2 (lo pone f0C 0x9554)
	ld a,(093c2h)		;9399   ; 0x93C2
	ld de,001cch		;939c
	jp 05446h		;939f   ; -> f05 pon_variable | 0x01CC = 0x93C2
perfecto:		; 0x020C = 1 si 0x93C3 = 0x19, 0x93BF = 5 y 0x93C1 = 5
	ld a,(093c3h)		;93a2   ; todos los blancos
	cp 019h		;93a5
	ret nz			;93a7
	ld a,(093bfh)		;93a8   ; 0x93BF = 5
	cp 005h		;93ab
	ret nz			;93ad
	ld a,(093c1h)		;93ae   ; 0x93C1 = 5
	cp 005h		;93b1
	ret nz			;93b3
	ld a,001h		;93b4   ; todo: 0x020C = 1
	ld de,0020ch		;93b6
	jp 05446h		;93b9   ; -> f05 pon_variable

; ----------------------------------------------------------------------
; DATOS leido_93BC: lo nombran f07@900F, f07@926D, f07@9344, f07@955F (1
;   bytes)
;   0x93bc..0x93bd  (1 bytes)
DATA_leido_93BC:
	defb 000h	; 93bc

; ----------------------------------------------------------------------
; DATOS leido_93BD: lo nombran f07@9275 (1 bytes)
;   0x93bd..0x93be  (1 bytes)
DATA_leido_93BD:
	defb 000h	; 93bd

; ----------------------------------------------------------------------
; DATOS leido_93BE: lo nombran f07@9012, f07@9304, f07@9562, f07@959D (1
;   bytes)
;   0x93be..0x93bf  (1 bytes)
DATA_leido_93BE:
	defb 000h	; 93be

; ----------------------------------------------------------------------
; DATOS leido_93BF: lo nombran f07@9372, f07@93A8 (2 bytes)
;   0x93bf..0x93c1  (2 bytes)
DATA_leido_93BF:
	defb 000h,000h	; 93bf

; ----------------------------------------------------------------------
; DATOS leido_93C1: lo nombran f07@934D, f07@938B, f07@93AE (1 bytes)
;   0x93c1..0x93c2  (1 bytes)
DATA_leido_93C1:
	defb 000h	; 93c1

; ----------------------------------------------------------------------
; DATOS leido_93C2: lo nombran f07@9399 (1 bytes)
;   0x93c2..0x93c3  (1 bytes)
DATA_leido_93C2:
	defb 000h	; 93c2

; ----------------------------------------------------------------------
; DATOS leido_93C3: lo nombran f07@930D, f07@9320, f07@93A2 (1 bytes)
;   0x93c3..0x93c4  (1 bytes)
DATA_leido_93C3:
	defb 000h	; 93c3

; ----------------------------------------------------------------------
; DATOS leido_93C4: lo nombran f07@9000, f07@913C, f07@922E, f07@9251 y 1 mas
;   (2 bytes)
;   0x93c4..0x93c6  (2 bytes)
DATA_leido_93C4:
	defb 000h,000h	; 93c4

; ----------------------------------------------------------------------
; DATOS leido_93C6: lo nombran f07@9009, f07@90B5, f07@90BA (2 bytes)
;   0x93c6..0x93c8  (2 bytes)
DATA_leido_93C6:
	defb 000h,000h	; 93c6

; ----------------------------------------------------------------------
; DATOS leido_93C8: lo nombran f07@9040, f07@904F, f07@906F, f07@90DC y 9 mas
;   (2 bytes)
;   0x93c8..0x93ca  (2 bytes)
DATA_leido_93C8:
	defb 000h,000h	; 93c8

; ----------------------------------------------------------------------
; DATOS leido_93CA: lo nombran f07@9021, f07@90AF, f07@90C1, f07@92FB (1
;   bytes)
;   0x93ca..0x93cb  (1 bytes)
DATA_leido_93CA:
	defb 000h	; 93ca

; ----------------------------------------------------------------------
; DATOS leido_93CB: lo nombran f07@9015, f07@907E, f07@90E2, f07@90F8 (2
;   bytes)
;   0x93cb..0x93cd  (2 bytes)
DATA_leido_93CB:
	defb 000h,000h	; 93cb

; ----------------------------------------------------------------------
; DATOS leido_93CD: lo nombran f07@9018, f07@9099, f07@90A9, f07@90E5 (1
;   bytes)
;   0x93cd..0x93ce  (1 bytes)
DATA_leido_93CD:
	defb 000h	; 93cd

; ----------------------------------------------------------------------
; DATOS leido_93CE: lo nombran f07@90EB, f07@92EE (1 bytes)
;   0x93ce..0x93cf  (1 bytes)
DATA_leido_93CE:
	defb 000h	; 93ce

; ----------------------------------------------------------------------
; DATOS leido_93CF: lo nombran f07@9180 (8 bytes)
;   0x93cf..0x93d7  (8 bytes)
DATA_leido_93CF:
	defb 0f0h,018h,051h,082h,054h,082h,0ffh,0ffh	; 93cf  ..Q.T...

; ----------------------------------------------------------------------
; DATOS leido_93D7: lo nombran f07@91AB (2 bytes)
;   0x93d7..0x93d9  (2 bytes)
DATA_leido_93D7:
	defb 0f0h,030h	; 93d7

; ----------------------------------------------------------------------
; DATOS leido_93D9: lo nombran f07@919A, f07@9262 (6 bytes)
;   0x93d9..0x93df  (6 bytes)
DATA_leido_93D9:
	defb 040h,081h,040h,081h,0ffh,0ffh	; 93d9

; ----------------------------------------------------------------------
; DATOS leido_93DF: lo nombran f07@91D6 (2 bytes)
;   0x93df..0x93e1  (2 bytes)
DATA_leido_93DF:
	defb 0f0h,048h	; 93df

; ----------------------------------------------------------------------
; DATOS leido_93E1: lo nombran f07@91C5, f07@926A (6 bytes)
;   0x93e1..0x93e7  (6 bytes)
DATA_leido_93E1:
	defb 051h,082h,054h,082h,0ffh,0ffh	; 93e1

; ----------------------------------------------------------------------
; DATOS leido_93E7: lo nombran f07@9201 (2 bytes)
;   0x93e7..0x93e9  (2 bytes)
DATA_leido_93E7:
	defb 0f0h,060h	; 93e7

; ----------------------------------------------------------------------
; DATOS leido_93E9: lo nombran f07@91F0, f07@9272 (6 bytes)
;   0x93e9..0x93ef  (6 bytes)
DATA_leido_93E9:
	defb 040h,081h,040h,081h,0ffh,0ffh	; 93e9

; ----------------------------------------------------------------------
; DATOS leido_93EF: lo nombran f07@9163 (30 bytes)
;   0x93ef..0x940d  (30 bytes)
DATA_leido_93EF:
	defb 0c0h,000h,071h,082h,085h,082h,093h,082h,095h,082h,08ch,082h,094h,082h,093h,082h	; 93ef  ..q.............
	defb 0feh,0ffh,0b8h,018h,05eh,083h,05bh,081h,051h,083h,062h,083h,067h,083h	; 93ff  ....^.[.Q.b.g.

; ----------------------------------------------------------------------
; DATOS leido_940D: lo nombran f07@9029 (34 bytes)
;   0x940d..0x942f  (34 bytes)
DATA_leido_940D:
	defb 094h,090h,0feh,0ffh,0b8h,030h,0adh,094h,0cbh,08eh,094h,090h,0feh,0ffh,0b8h,048h	; 940d  .....0.........H
	defb 0bdh,096h,086h,092h,094h,090h,0feh,0ffh,0b8h,060h,0ebh,08ch,0cbh,08eh,094h,090h	; 941d  .........`......
	defb 0ffh,0ffh	; 942d

; ----------------------------------------------------------------------
; DATOS leido_942F: lo nombran f07@902F, f07@9035 (6 bytes)
;   0x942f..0x9435  (6 bytes)
DATA_leido_942F:
	defb 0c1h,0c1h,0c4h,0c5h,0cah,0cbh	; 942f

; ----------------------------------------------------------------------
; DATOS leido_9435: lo nombran f07@905D, f07@9063 (6 bytes)
;   0x9435..0x943b  (6 bytes)
DATA_leido_9435:
	defb 0c2h,0c2h,0c6h,0c7h,0cch,0cdh	; 9435

; ----------------------------------------------------------------------
; DATOS leido_943B: lo nombran f07@9148, f07@914E (6 bytes)
;   0x943b..0x9441  (6 bytes)
DATA_leido_943B:
	defb 0c3h,0c3h,0c8h,0c9h,0ceh,0cfh	; 943b

; ----------------------------------------------------------------------
; DATOS leido_9441: lo nombran f07@90AC (8 bytes)
;   0x9441..0x9449  (8 bytes)
DATA_leido_9441:
	defb 030h,000h,014h,002h,00ch,004h,008h,006h	; 9441  0.......

; ----------------------------------------------------------------------
; DATOS leido_9449: lo nombran f07@912B (22 bytes)
;   0x9449..0x945f  (22 bytes)
DATA_leido_9449:
	defb 049h,094h,0c2h,0fdh,0c3h,0fdh,0c4h,0fdh,0c5h,0fdh,0c6h,0fdh,0c7h,0fdh,0c8h,0fdh	; 9449  I...............
	defb 0c9h,0fdh,0cah,0fdh,0c6h,0fdh	; 9459

; ----------------------------------------------------------------------
; DATOS leido_945F: lo nombran f07@9006 (31 bytes)
;   0x945f..0x947e  (31 bytes)
DATA_leido_945F:
	defb 004h,002h,007h,004h,007h,006h,001h,008h,009h,003h,005h,008h,002h,004h,003h,009h	; 945f  ................
	defb 004h,005h,008h,002h,006h,004h,005h,001h,003h,009h,007h,004h,002h,006h,008h	; 946f  ...............

; ----------------------------------------------------------------------
; DATOS leido_947E: lo nombran f07@92D8 (55 bytes)
;   0x947e..0x94b5  (55 bytes)
DATA_leido_947E:
	defb 000h,000h,000h,000h,081h,002h,097h,096h,061h,002h,08fh,096h,041h,002h,08fh,096h	; 947e  ........a...A...
	defb 021h,002h,08fh,096h,001h,002h,08fh,096h,0e1h,001h,08fh,096h,0c1h,001h,08fh,096h	; 948e  !...............
	defb 0a1h,001h,08fh,096h,081h,001h,08fh,096h,061h,001h,08fh,096h,041h,001h,08fh,096h	; 949e  ........a...A...
	defb 021h,001h,08fh,096h,001h,001h,08fh	; 94ae

; ----------------------------------------------------------------------
; DATOS leido_94B5: lo nombran f07@9057 (1 bytes)
;   0x94b5..0x94b6  (1 bytes)
DATA_leido_94B5:
	defb 096h	; 94b5

; ----------------------------------------------------------------------
; DATOS leido_94B6: lo nombran f07@92E1 (56 bytes)
;   0x94b6..0x94ee  (56 bytes)
DATA_leido_94B6:
	defb 000h,000h,000h,000h,095h,002h,097h,096h,075h,002h,08fh,096h,055h,002h,08fh,096h	; 94b6  ........u...U...
	defb 035h,002h,08fh,096h,015h,002h,08fh,096h,0f5h,001h,08fh,096h,0d5h,001h,08fh,096h	; 94c6  5...............
	defb 0b5h,001h,08fh,096h,095h,001h,08fh,096h,075h,001h,08fh,096h,055h,001h,08fh,096h	; 94d6  ........u...U...
	defb 035h,001h,08fh,096h,015h,001h,08fh,096h	; 94e6  5.......

; ======================================================================
; CODIGO 0x94ee..0x95bf  (209 bytes)
; ======================================================================


tiro_impactos:		; motor 0x6C59: cada disparo en su ultimo paso (+0x16) contra los blancos de 0x8E00 (0x9503)
	ld ix,0ba1eh		;94ee   ; 3 disparos de f0C
	ld b,003h		;94f2
tiro_impactos2:		; un disparo
	ld a,(ix+016h)		;94f4   ; +0x16: el ultimo paso
	and a			;94f7
	call nz,tiro_blancos		;94f8   ; si: el blanco que haya tocado
	ld de,00018h		;94fb   ; el siguiente
	add ix,de		;94fe
	djnz tiro_impactos2		;9500   ; los B
	ret			;9502
tiro_blancos:		; los 15 objetos de 0x8E00 con el bit 4 de +0x1D (blanco)
	ld iy,08e00h		;9503   ; 15 objetos
	ld c,00fh		;9507
tiro_blancos2:		; un objeto
	push bc			;9509
	bit 4,(iy+01dh)		;950a   ; blanco?
	call nz,tiro_toca		;950e   ; si: le toca?
	ld de,00020h		;9511
	add iy,de		;9514   ; el siguiente objeto
	pop bc			;9516
	dec c			;9517
	jr nz,tiro_blancos2		;9518   ; los C
	ret			;951a
tiro_toca:		; si el disparo IX cae en la caja del blanco IY (aun sin tocar, bit 3): lo marca, sonido y cuenta
	bit 3,(iy+01dh)		;951b   ; ya tocado
	ret nz			;951f
	ld a,(iy+002h)		;9520   ; la caja del blanco en pixeles: Y = (+2 + 1) * 4
	inc a			;9523
	add a,a			;9524
	add a,a			;9525
	ld l,a			;9526
	ld a,(iy+001h)		;9527   ; X = +1 * 4
	add a,a			;952a
	add a,a			;952b
	ld h,a			;952c
	ld a,(iy+004h)		;952d   ; alto = (+4 - 2) * 4
	dec a			;9530
	dec a			;9531
	add a,a			;9532
	add a,a			;9533
	ld e,a			;9534
	ld a,(iy+003h)		;9535   ; ancho = +3 * 4
	add a,a			;9538
	add a,a			;9539
	ld d,a			;953a
	ld a,e			;953b   ; VERTICAL: alto del blanco + lo que mide el disparo en Y (+0x14)...
	add a,(ix+014h)		;953c
	ld c,a			;953f
	ld a,e			;9540   ; ...contra el borde de abajo del blanco menos la Y del disparo (+0x12)
	add a,l			;9541
	sub (ix+012h)		;9542
	ld b,a			;9545
	ld a,c			;9546
	sub b			;9547
	ret c			;9548   ; fuera: no toca
	ld a,d			;9549   ; HORIZONTAL: igual con el ancho, +0x15 y la X (+0x13)
	add a,(ix+015h)		;954a
	ld c,a			;954d
	ld a,d			;954e
	add a,h			;954f
	sub (ix+013h)		;9550
	ld b,a			;9553
	ld a,c			;9554
	sub b			;9555
	ret c			;9556   ; fuera: no toca
	set 3,(iy+01dh)		;9557   ; tocado
	ld (iy+00dh),001h		;955b   ; +0x0D = 1
	ld hl,093bch		;955f   ; dos contadores: 0x93BC (BCD) y 0x93BE (binario); sonido de 0x9939
	ld de,093beh		;9562
	exx			;9565
	ld hl,09939h		;9566
	exx			;9569
	ld c,000h		;956a   ; C = 0: normal
	ld a,(iy+007h)		;956c   ; +7 = 5: blanco normal; otro: el distinto (0x93BD, 0x93BF, sonido 0x9BFA)
	cp 005h		;956f
	jr z,tiro_cuenta_toque		;9571   ; +7 = 5: los contadores 0x93BC y 0x93BE
	inc hl			;9573   ; otro: 0x93BD y 0x93BF, y el sonido de 0x9BFA
	inc de			;9574
	inc c			;9575
	exx			;9576
	ld hl,09bfah		;9577
	exx			;957a
tiro_cuenta_toque:		; sonido y +1 (BCD) al contador; el distinto pinta su ronda
	push hl			;957b
	push de			;957c
	push bc			;957d
	push ix		;957e
	push iy		;9580
	exx			;9582
	push hl			;9583
	exx			;9584
	pop hl			;9585   ; HL = el sonido
	call 0c88ch		;9586   ; -> f04 sonido | peticion de sonido
	pop iy		;9589
	pop ix		;958b
	pop bc			;958d
	pop de			;958e
	pop hl			;958f
	ld a,001h		;9590   ; contador + 1 en BCD
	add a,(hl)			;9592
	daa			;9593
	ld (hl),a			;9594
	ex de,hl			;9595
	inc (hl)			;9596   ; el segundo contador + 1 (binario)
	ex de,hl			;9597
	dec c			;9598
	ret z			;9599   ; normal: nada mas
	ld hl,095bfh		;959a   ; el distinto: dibujo de la ronda (0x95BF)
	ld a,(093beh)		;959d   ; A = 0x93BE: la entrada
dibujo_tabla:		; A = indice de la tabla HL (4 bytes: casilla, dibujos): 2 casillas
	add a,a			;95a0   ; A * 4
	add a,a			;95a1
	call 04173h		;95a2   ; -> f05 suma_hl_a
	ld c,(hl)			;95a5   ; BC = casilla, DE = dibujos
	inc hl			;95a6
	ld b,(hl)			;95a7
	inc hl			;95a8
	ld e,(hl)			;95a9   ; DE = los dibujos
	inc hl			;95aa
	ld d,(hl)			;95ab
	push bc			;95ac
	pop hl			;95ad
	ld b,002h		;95ae   ; 2 casillas
dibujo_casilla:		; una casilla con 0x4255
	push bc			;95b0
	push de			;95b1
	push hl			;95b2
	ld a,(de)			;95b3
	call 04255h		;95b4   ; -> f05 casilla_lmmm2 | 0x4255
	pop hl			;95b7   ; la casilla siguiente
	inc hl			;95b8
	pop de			;95b9
	inc de			;95ba   ; el dibujo siguiente
	pop bc			;95bb
	djnz dibujo_casilla		;95bc   ; las 2
	ret			;95be

; ----------------------------------------------------------------------
; DATOS leido_95BF: lo nombran f07@959A (104 bytes)
;   0x95bf..0x9627  (104 bytes)
DATA_leido_95BF:
	defb 095h,002h,097h,096h,095h,002h,095h,096h,075h,002h,091h,096h,075h,002h,093h,096h	; 95bf  ........u...u...
	defb 055h,002h,091h,096h,055h,002h,093h,096h,035h,002h,091h,096h,035h,002h,093h,096h	; 95cf  U...U...5...5...
	defb 015h,002h,091h,096h,015h,002h,093h,096h,0f5h,001h,091h,096h,0f5h,001h,093h,096h	; 95df  ................
	defb 0d5h,001h,091h,096h,0d5h,001h,093h,096h,0b5h,001h,091h,096h,0b5h,001h,093h,096h	; 95ef  ................
	defb 095h,001h,091h,096h,095h,001h,093h,096h,075h,001h,091h,096h,075h,001h,093h,096h	; 95ff  ........u...u...
	defb 055h,001h,091h,096h,055h,001h,093h,096h,035h,001h,091h,096h,035h,001h,093h,096h	; 960f  U...U...5...5...
	defb 015h,001h,091h,096h,015h,001h,093h,096h	; 961f  ........

; ----------------------------------------------------------------------
; DATOS leido_9627: lo nombran f07@92F1 (473 bytes)
;   0x9627..0x9800  (473 bytes)
DATA_leido_9627:
	defb 081h,002h,097h,096h,081h,002h,09dh,096h,061h,002h,099h,096h,061h,002h,09bh,096h	; 9627  ........a...a...
	defb 041h,002h,099h,096h,041h,002h,09bh,096h,021h,002h,099h,096h,021h,002h,09bh,096h	; 9637  A...A...!...!...
	defb 001h,002h,099h,096h,001h,002h,09bh,096h,0e1h,001h,099h,096h,0e1h,001h,09bh,096h	; 9647  ................
	defb 0c1h,001h,099h,096h,0c1h,001h,09bh,096h,0a1h,001h,099h,096h,0a1h,001h,09bh,096h	; 9657  ................
	defb 081h,001h,099h,096h,081h,001h,09bh,096h,061h,001h,099h,096h,061h,001h,09bh,096h	; 9667  ........a...a...
	defb 041h,001h,099h,096h,041h,001h,09bh,096h,021h,001h,099h,096h,021h,001h,09bh,096h	; 9677  A...A...!...!...
	defb 001h,001h,099h,096h,001h,001h,09bh,096h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh	; 9687  ................
	defb 0bfh,0c0h,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h,000h,013h,0ffh,00fh,0ffh,09dh,08eh,0a8h	; 9697  ................
	defb 095h,025h,0ffh,045h,0ffh,09dh,08eh,0a8h,095h,005h,0ffh,0a9h,08ch,0b9h,082h,0e9h	; 96a7  .%.E............
	defb 082h,005h,0ffh,069h,082h,074h,082h,06dh,082h,06ah,082h,064h,082h,071h,082h,0d8h	; 96b7  ...i.t.m.j.d.q..
	defb 08fh,065h,0ffh,087h,000h,006h,0ffh,075h,0ffh,0c8h,03eh,020h,0ffh,075h,0ffh,018h	; 96c7  .e.....u..> .u..
	defb 03fh,010h,0ffh,037h,0ffh,096h,0fdh,01bh,000h,025h,0ffh,09dh,08eh,0bfh,082h,0e0h	; 96d7  ?..7.....%......
	defb 08bh,006h,0ffh,075h,0ffh,050h,03fh,020h,0ffh,075h,0ffh,08eh,03fh,010h,0ffh,025h	; 96e7  ...u.P? .u..?..%
	defb 0ffh,009h,0ffh,050h,0ffh,035h,001h,021h,0ffh,066h,089h,09ch,091h,081h,083h,082h	; 96f7  ...P.5.!.f......
	defb 083h,08ah,083h,07ch,081h,005h,0ffh,009h,0ffh,050h,0ffh,035h,001h,021h,0ffh,09bh	; 9707  ...|.....P.5.!..
	defb 08eh,040h,089h,065h,0ffh,0f3h,000h,008h,0ffh,075h,0ffh,0f2h,04fh,020h,0ffh,075h	; 9717  .@.e.....u..O .u
	defb 0ffh,020h,050h,012h,0ffh,037h,0ffh,08fh,0fdh,01bh,000h,013h,0ffh,009h,0ffh,050h	; 9727  . P..7.........P
	defb 0ffh,026h,001h,021h,0ffh,0d4h,090h,0cch,082h,04ch,08dh,0eah,08fh,065h,0ffh,0e7h	; 9737  .&.!.....L...e..
	defb 000h,075h,0ffh,0f2h,04fh,037h,0ffh,08fh,0fdh,01bh,000h,013h,0ffh,00fh,0ffh,013h	; 9747  .u..O7..........
	defb 0ffh,009h,0ffh,050h,0ffh,036h,001h,069h,0ffh,050h,0ffh,033h,001h,021h,0ffh,081h	; 9757  ...P.6.i.P.3.!..
	defb 083h,082h,083h,069h,081h,086h,08eh,0d8h,090h,0eah,082h,06ah,081h,065h,0ffh,09fh	; 9767  ...i.......j.e..
	defb 000h,008h,0ffh,000h,000h,075h,0ffh,064h,053h,030h,0ffh,075h,0ffh,0feh,053h,058h	; 9777  .....u.dS0.u..SX
	defb 0ffh,06ah,001h,009h,0ffh,050h,0ffh,022h,002h,022h,0ffh,057h,0ffh,05ch,054h,058h	; 9787  .j...P.".".W.\TX
	defb 0ffh,022h,002h,013h,0ffh,012h,0ffh,037h,0ffh,0a2h,0fdh,01bh,000h,013h,0ffh,009h	; 9797  .".....7........
	defb 0ffh,050h,0ffh,0e2h,001h,021h,0ffh,07dh,083h,062h,083h,060h,083h,065h,0ffh,06fh	; 97a7  .P...!.}.b.`.e.o
	defb 000h,008h,0ffh,075h,0ffh,08ch,04fh,020h,0ffh,075h,0ffh,0beh,04fh,012h,0ffh,037h	; 97b7  ...u..O .u..O..7
	defb 0ffh,0a0h,0fdh,01bh,000h,013h,0ffh,009h,0ffh,050h,0ffh,000h,004h,021h,0ffh,057h	; 97c7  .........P...!.W
	defb 083h,046h,083h,07eh,083h,07ch,081h,0cch,082h,0cah,08eh,05eh,090h,065h,0ffh,0c9h	; 97d7  .F.~.|.....^.e..
	defb 000h,075h,0ffh,0e4h,024h,037h,0ffh,09dh,0fdh,01bh,000h,013h,0ffh,00fh,0ffh,00fh	; 97e7  .u..$7..........
	defb 0ffh,000h,0ffh,0ffh,0ffh,044h,0ffh,0c5h,08dh	; 97f7  .....D...
