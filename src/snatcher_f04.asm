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
	call inicio		;c001   ; una vez: el motor, el sonido, la VRAM...
	ei			;c004   ; y a esperar
espera:		; todo lo demas va por la interrupcion
	jr espera		;c005   ; para siempre
interrupcion:		; H.TIMI (0xFD9A) = jp 0xC007 (lo pone 0xD304): cada cuadro
	di			;c007   ; RAM principal en la pagina 0 mientras dura
	ld hl,00000h		;c008
	ld a,(0fcc1h)		;c00b   ; 0xFCC1 = EXPTBL: el slot de la BIOS
	call 04000h		;c00e   ; -> f05 enaslt
	call 0013eh		;c011   ; BIOS RDVDP - Reads VDP status register | lee el estado del VDP (la interrupcion queda atendida)
	ld hl,0dbc3h		;c014   ; 0xDBC3 bit 0: ha habido interrupcion
	set 0,(hl)		;c017
	ld hl,0dba4h		;c019   ; 0xDBA4: cuadros sin atender
	inc (hl)			;c01c
	ld hl,0db1fh		;c01d   ; 0xDB1F = 1 mientras se trabaja; si ya lo estaba (la RAM principal en las paginas 1-2), se sale
	ld a,(hl)			;c020
	and a			;c021
	ld (hl),001h		;c022   ; marcado
	jp nz,interrupcion_sale		;c024   ; ya estaba: fuera
	call registros_banco		;c027   ; bancos 2-3 en la pagina 2
	ld a,002h		;c02a
	ld (09000h),a		;c02c   ; banco 2 en 0x8000
	inc a			;c02f
	ld (0b000h),a		;c030   ; banco 3 en 0xA000
	ld a,(0dbc8h)		;c033   ; 0xDBC8 = 0: 0xDBC7 = 0xDBC9
	or a			;c036
	jr nz,interrupcion_sonido		;c037   ; distinto de 0: deja 0xDBC7
	ld a,(0dbc9h)		;c039
	ld (0dbc7h),a		;c03c   ; 0xDBC7 = 0xDBC9
interrupcion_sonido:		; bancos 6-7 y el controlador de sonido de cada cuadro (0x8585)
	ld a,006h		;c03f   ; bancos 6-7: el controlador de sonido
	ld (09000h),a		;c041   ; banco 6 en 0x8000
	inc a			;c044
	ld (0b000h),a		;c045   ; banco 7 en 0xA000
	call ram_escribible		;c048   ; RAM escribible
	ld hl,0dba7h		;c04b   ; 0xDBA7: cuadros (para 0xC81E)
	inc (hl)			;c04e
	call sonido_cuadro		;c04f   ; el sonido (0x8585)
	di			;c052   ; DI
	call registros_banco		;c053   ; los bancos que habia (0xDB07, 0xDB08)
	ld a,(0db07h)		;c056
	ld (09000h),a		;c059   ; en 0x8000
	ld a,(0db08h)		;c05c
	ld (0b000h),a		;c05f   ; en 0xA000
	call ram_escribible		;c062
	ld hl,0db1fh		;c065
	ld (hl),000h		;c068   ; 0xDB1F = 0
	ld a,(0db0fh)		;c06a   ; 0xDB0F bit 0: no llamar a 0x819A
	bit 0,a		;c06d
	jr nz,interrupcion_motor		;c06f   ; bit 0: no
	ld a,(0db73h)		;c071   ; 0xDB73 (f0A): su rutina de cada cuadro
	and a			;c074
	call nz,0819ah		;c075   ; -> f0A creditos_cuadro
interrupcion_motor:		; el reloj; y si no se esta ya dentro (0xDB12), el motor cada 2 cuadros
	call reloj		;c078   ; el reloj de la partida
	ld hl,0db12h		;c07b   ; 0xDB12: el motor ya esta trabajando
	ld a,(hl)			;c07e   ; A = como estaba
	and a			;c07f
	ld (hl),001h		;c080   ; marcado
	jr nz,interrupcion_sale		;c082   ; ya estaba: fuera
	ei			;c084
	call tecla_ctrl		;c085   ; CTRL (fila 7 bit 4) pulsada: D = 0 (el depurador, quitado)
	ld bc,(0dbc1h)		;c088   ; 0xDBC1: cuadros desde el principio
	inc bc			;c08c
	ld (0dbc1h),bc		;c08d   ; + 1
	ld a,(0dba4h)		;c091   ; cada 2 cuadros: la tecla y el motor
	cp 002h		;c094
	jr c,interrupcion_fin		;c096   ; menos de 2: nada mas
	ld (0dbbdh),a		;c098   ; 0xDBBD = los cuadros pasados
	xor a			;c09b
	ld (0dba4h),a		;c09c   ; 0xDBA4 = 0
	call tecla		;c09f   ; el teclado
	call 0407ah		;c0a2   ; -> f05 cada_cuadro | el motor: su rutina de cada cuadro (0x407A)
interrupcion_fin:		; 0xDB12 = 0: el motor ya no esta trabajando
	ld hl,0db12h		;c0a5   ; se acabo el motor
	ld (hl),000h		;c0a8
interrupcion_sale:		; lee el estado del VDP y devuelve la pagina 0
	call 0013eh		;c0aa   ; BIOS RDVDP - Reads VDP status register | el estado del VDP otra vez
	push af			;c0ad
	ld hl,00000h		;c0ae   ; la pagina 0 como estaba (0xDB0E)
	ld a,(0db0eh)		;c0b1   ; 0xDB0E: el slot de la pagina 0 que habia
	call 04000h		;c0b4   ; -> f05 enaslt
	pop af			;c0b7
	ei			;c0b8   ; EI
	ret			;c0b9
sonido_cuadro:		; jp 0x8585 (el depurador lo cambia por ret para quitar el sonido)
	jp 08585h		;c0ba   ; -> f0D sonido_cada_cuadro
tecla_ctrl:		; la fila 7 del teclado: si CTRL (bit 4) esta pulsada, D = 0
	ld a,007h		;c0bd   ; fila 7
	call 00141h		;c0bf   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	and 010h		;c0c2   ; bit 4: CTRL
	ret nz			;c0c4
d_cero:		; D = 0 (y 0xC0C7 = el ret donde van a parar las llamadas al depurador)
	ld d,000h		;c0c5   ; D = 0: el depurador entraria a su menu
L_C0C7:
	ret			;c0c7   ; la version vendida llama aqui: nada

; ----------------------------------------------------------------------
; ===== EL DEPURADOR (muerto): banco 8 del cartucho en 0x6000 y call 0x6000 =====
; ----------------------------------------------------------------------
depurador:		; MUERTO: 0xC12D llama 0xC0C7 (el ret de antes) en vez de aqui
	ld a,0c9h		;c0c8   ; H.TIMI = ret mientras dura
	ld (0fd9ah),a		;c0ca
	call registros_banco		;c0cd
	ld a,(0db06h)		;c0d0   ; guarda los bancos
	ld bc,(0db07h)		;c0d3   ; 0xDB07/0xDB08
	push af			;c0d7
	push bc			;c0d8
	ld a,008h		;c0d9   ; banco 8 en 0x6000
	ld (07000h),a		;c0db
	call ram_escribible		;c0de
	call 06000h		;c0e1   ; -> f44 depurador | el depurador
	di			;c0e4
	call registros_banco		;c0e5   ; los bancos como estaban
	pop bc			;c0e8   ; C = 0xDB07, B = 0xDB08
	pop af			;c0e9
	ld (07000h),a		;c0ea   ; el banco de 0x6000 otra vez
	ld (0db07h),bc		;c0ed
	ld a,b			;c0f1
	ld (0b000h),a		;c0f2   ; banco de 0xA000
	ld a,c			;c0f5
	ld (09000h),a		;c0f6   ; banco de 0x8000
	call ram_escribible		;c0f9
	ld a,0c3h		;c0fc   ; H.TIMI = jp otra vez
	ld (0fd9ah),a		;c0fe
	ret			;c101
depurador_nada:		; ret: las llamadas al depurador de 0xC351 y f0D apuntan aqui en la version vendida
	ret			;c102
depurador_parada:		; MUERTO: guarda todos los registros y entra al depurador
	call depurador_guarda		;c103   ; todos los registros y entra
	pop af			;c106   ; quita AF de la pila
	ret			;c107
depurador_guarda:		; guarda todos los registros, mira si las interrupciones estaban permitidas (I con 0xDBC3 bit 7) y llama 0xC0C7
	push hl			;c108   ; HL, BC, DE
	push bc			;c109
	push de			;c10a
	exx			;c10b   ; los alternativos, IX, IY
	ex af,af'			;c10c   ; AF'
	push af			;c10d
	push hl			;c10e
	push bc			;c10f
	push de			;c110
	push ix		;c111   ; IX
	push iy		;c113   ; IY
	exx			;c115
	push hl			;c116   ; HL'
	ld hl,0dbc3h		;c117
	res 7,(hl)		;c11a   ; 0xDBC3 bit 7 = 0
	pop hl			;c11c
	ld a,i		;c11d   ; A = I: P/V dice si las interrupciones estaban permitidas
	ex af,af'			;c11f   ; A' = I (con P/V)
	ld a,(0dbc3h)		;c120
	bit 7,a		;c123
	jr z,depurador_guarda2		;c125   ; bit 7 a 0
	add a,a			;c127   ; bit 7 al acarreo
	jr depurador_guarda3		;c128
depurador_guarda2:		; con 0xDBC3 bit 7 a 0: se guarda el AF de I (su P/V = las interrupciones estaban permitidas)
	ex af,af'			;c12a   ; el de I
depurador_guarda3:		; y al depurador
	push af			;c12b   ; guarda AF
	di			;c12c
	call L_C0C7		;c12d   ; 0xC0C7: el ret (era 0xC0C8, el depurador)
	pop af			;c130
	ex af,af'			;c131   ; todo de vuelta
	exx			;c132
	pop iy		;c133   ; IY
	pop ix		;c135   ; IX
	pop de			;c137
	pop bc			;c138
	pop hl			;c139
	pop af			;c13a
	ex af,af'			;c13b   ; AF
	exx			;c13c   ; los normales
	pop de			;c13d
	pop bc			;c13e
	pop hl			;c13f
	ret po			;c140   ; las interrupciones estaban prohibidas: sigue igual
	ei			;c141   ; si no: EI
	ret			;c142

; ----------------------------------------------------------------------
; ===== TECLADO =====
; ----------------------------------------------------------------------
tecla:		; lee el teclado (0xC170, 0xC1C8) y la tecla pulsada de la matriz de 0xDB60
	call teclado_lee		;c143   ; la matriz de 0xDB60 y las teclas nuevas
	call tecla_nueva		;c146
tecla_pulsada:		; 0xDB16 = el caracter de la primera tecla pulsada de la matriz de 0xDB60 (9 filas de 8)
	ld hl,0db60h		;c149   ; 9 filas de 2 bytes (estado, nuevas)
	ld d,000h		;c14c   ; D = fila
	ld b,009h		;c14e   ; 9 filas
tecla_fila:		; una fila: A = su estado, C = 8 columnas
	ld a,(hl)			;c150   ; 8 columnas
	ld c,008h		;c151
tecla_bit:		; un bit
	rla			;c153   ; el bit de la izquierda
	jr c,tecla_caracter		;c154   ; pulsada: el caracter
	dec c			;c156   ; una columna menos
	jr nz,tecla_bit		;c157   ; los 8 bits
	inc hl			;c159   ; la fila siguiente (2 bytes)
	inc hl			;c15a
	inc d			;c15b   ; D + 1
	djnz tecla_fila		;c15c   ; las 9 filas
	ret			;c15e   ; ninguna
tecla_caracter:		; el caracter de la fila D, columna C (tabla 0xC1F7)
	dec c			;c15f   ; columna
	ld a,d			;c160   ; fila * 8 + columna
	add a,a			;c161
	add a,a			;c162
	add a,a			;c163
	add a,c			;c164   ; + columna
	ld hl,0c1f7h		;c165
	call 04173h		;c168   ; -> f05 suma_hl_a
	ld a,(hl)			;c16b   ; 0xDB16
	ld (0db16h),a		;c16c
	ret			;c16f
teclado_lee:		; lee las filas del teclado a la matriz de 0xDB60 (con las flechas de las filas 9-10 del teclado numerico)
	xor a			;c170   ; 0xDB15 y 0xDB16 a 0
	ld (0db15h),a		;c171
	ld (0db16h),a		;c174
	ld a,009h		;c177   ; filas 9 y 10: el teclado numerico, mezclado en la fila 0 y siguientes
	call 00141h		;c179   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c17c   ; a 1 las pulsadas
	ld e,a			;c17d   ; E = fila 9
	ld a,00ah		;c17e
	call 00141h		;c180   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c183   ; fila 10, a 1 las pulsadas
	rra			;c184   ; 3 bits de la fila 10 a E...
	rr e		;c185
	rra			;c187
	rr e		;c188
	rra			;c18a
	rr e		;c18b
	ld d,a			;c18d   ; D = lo que queda de la fila 10
	xor a			;c18e   ; fila 0 (cifras) con las del teclado numerico
	call 00141h		;c18f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c192   ; a 1 las pulsadas
	or e			;c193   ; + las del teclado numerico
	ld hl,0db60h		;c194
	call tecla_guarda		;c197   ; a la matriz
	ld a,001h		;c19a   ; fila 1
	call 00141h		;c19c   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c19f   ; a 1 las pulsadas
	ld e,a			;c1a0
	ld a,d			;c1a1
	and 007h		;c1a2   ; 3 bits de la fila 10
	or e			;c1a4
	call tecla_guarda		;c1a5   ; a la matriz
	ld a,002h		;c1a8   ; fila 2
	call 00141h		;c1aa   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;c1ad   ; a 1 las pulsadas
	ld e,a			;c1ae
	ld a,d			;c1af
	rra			;c1b0
	and 00ch		;c1b1   ; 2 bits mas
	or e			;c1b3
	call tecla_guarda		;c1b4   ; a la matriz
	ld a,003h		;c1b7   ; filas 3-8
	ld b,006h		;c1b9
teclado_fila:		; una fila con SNSMAT
	push af			;c1bb
	call 00141h		;c1bc   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | la fila A
	cpl			;c1bf   ; a 1 las pulsadas
	call tecla_guarda		;c1c0   ; a la matriz
	pop af			;c1c3
	inc a			;c1c4   ; la siguiente
	djnz teclado_fila		;c1c5   ; las 6
	ret			;c1c7
tecla_nueva:		; 0xDB15 = el caracter de la primera tecla recien pulsada (0xDB61, 0xDB63...)
	ld hl,0db61h		;c1c8   ; las teclas nuevas
	ld d,000h		;c1cb   ; D = fila
	ld b,009h		;c1cd   ; 9 filas
tecla_nueva_fila:		; una fila de las nuevas: C = 8 columnas
	ld a,(hl)			;c1cf   ; 8 columnas
	ld c,008h		;c1d0
tecla_nueva_bit:		; un bit
	rla			;c1d2   ; el de la izquierda
	jr c,tecla_nueva_car		;c1d3   ; nueva: el caracter
	dec c			;c1d5   ; una columna menos
	jr nz,tecla_nueva_bit		;c1d6   ; los 8
	inc hl			;c1d8   ; la fila siguiente
	inc hl			;c1d9
	inc d			;c1da   ; D + 1
	djnz tecla_nueva_fila		;c1db   ; las 9
	ret			;c1dd   ; ninguna
tecla_nueva_car:		; el caracter
	dec c			;c1de   ; columna
	ld a,d			;c1df
	add a,a			;c1e0
	add a,a			;c1e1
	add a,a			;c1e2
	add a,c			;c1e3   ; fila * 8 + columna
	ld hl,0c1f7h		;c1e4   ; la tabla
	call 04173h		;c1e7   ; -> f05 suma_hl_a
	ld a,(hl)			;c1ea
	ld (0db15h),a		;c1eb   ; 0xDB15 = el caracter
	ret			;c1ee
tecla_guarda:		; (HL) = A (estado de la fila) y (HL+1) = las que no estaban antes
	ld c,(hl)			;c1ef   ; el estado de antes
	ld (hl),a			;c1f0   ; el de ahora
	xor c			;c1f1   ; las nuevas: ahora si y antes no
	and (hl)			;c1f2
	inc hl			;c1f3
	ld (hl),a			;c1f4   ; (HL+1) = las nuevas
	inc hl			;c1f5
	ret			;c1f6   ; HL a la fila siguiente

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
; CODIGO 0xc23f..0xc4d6  (663 bytes)
; ======================================================================


reloj:		; el reloj de la partida: 0xDB20 cuenta 6 cuadros; despues decimas (0xDB21), segundos y minutos
	ld hl,0db20h		;c23f   ; 0xDB20: cuadros
	ld a,(hl)			;c242
	inc a			;c243
	ld (hl),a			;c244
	cp 006h		;c245
	ret c			;c247   ; menos de 6: nada
	ld (hl),000h		;c248   ; cada 6 cuadros
	inc hl			;c24a
	ld c,00ah		;c24b   ; decimas: hasta 10
	call reloj_cifra		;c24d   ; decimas
	ret c			;c250   ; no ha dado la vuelta
	ld c,03ch		;c251   ; segundos: hasta 60
	call reloj_cifra		;c253   ; segundos
	ret c			;c256   ; no ha dado la vuelta
	call reloj_cifra		;c257   ; minutos
	ret c			;c25a   ; (los minutos)
reloj_cifra:		; una palabra que solo crece y un contador que vuelve a 0 al llegar a C (CF = no ha dado la vuelta)
	inc (hl)			;c25b   ; la palabra
	inc hl			;c25c
	jr nz,L_C260		;c25d   ; sin acarreo
	inc (hl)			;c25f   ; acarreo al byte alto
L_C260:
	inc hl			;c260   ; el contador
	ld a,(hl)			;c261
	inc a			;c262
	ld (hl),a			;c263
	cp c			;c264
	ret c			;c265   ; menos de C: CF
	ld (hl),000h		;c266   ; a 0: la siguiente
	inc hl			;c268
	ret			;c269   ; HL a la siguiente
cf_a_0:		; CF = 0 y vuelve
	or a			;c26a   ; CF = 0
	ret			;c26b

; ----------------------------------------------------------------------
; ===== ERRORES: A = el numero (la tabla del depurador, f44 0x6EB1, les da nombre) =====
; ----------------------------------------------------------------------
error:		; A = numero de error: 0x05 CMD_BUF_OVER, 0x08 SCN_BUF_OVER, 0x21-0x29 del guion, 0x51-0x54 del disco (nombres del depurador)
	call bancos_normal		;c26c
	ld (0b54ah),a		;c26f   ; 0xB54A: el error para el depurador
	jp d_cero		;c272   ; y D = 0

; ----------------------------------------------------------------------
; ===== BANCOS DEL CARTUCHO DE SONIDO (64 KB de RAM en bancos de 8 KB) =====
; ----------------------------------------------------------------------
bancos_45:		; bancos 4 y 5 en la pagina 2 (0x8000-0xBFFF): la cache de lecturas
	di			;c275   ; escrituras a los registros de banco
	push af			;c276
	call registros_banco		;c277
	ld a,004h		;c27a
	push hl			;c27c
	jr bancos_p2_pon		;c27d   ; a ponerlos
bancos_67:		; bancos 6 y 7 en la pagina 2: el controlador de sonido (f0D)
	di			;c27f   ; escrituras a los registros
	push af			;c280
	call registros_banco		;c281
	ld a,006h		;c284
	push hl			;c286
	jr bancos_p2_pon		;c287   ; a ponerlos
bancos_normal:		; la disposicion normal: 0 y 1 en la pagina 1 (el motor), 2 y 3 en la pagina 2
	di			;c289
	push af			;c28a
	call registros_banco		;c28b   ; escrituras a los registros
	push hl			;c28e
	call bancos_01_p1		;c28f   ; bancos 0 y 1 en la pagina 1
	ld a,002h		;c292   ; y 2 y 3 en la pagina 2
bancos_p2_pon:		; bancos A, A+1 en la pagina 2 y RAM escribible
	call bancos_p2		;c294   ; 0xC2D1
	pop hl			;c297   ; HL otra vez
	call ram_escribible		;c298
	pop af			;c29b
	ei			;c29c   ; EI
	ret			;c29d
banco1_p2:		; SIN LLAMADA: banco 1 en 0x8000
	di			;c29e   ; escrituras a los registros
	push af			;c29f
	call registros_banco		;c2a0
	push hl			;c2a3
	ld a,001h		;c2a4   ; banco 1
	call banco_8000		;c2a6   ; en 0x8000
	pop hl			;c2a9
	call ram_escribible		;c2aa   ; RAM escribible otra vez
	pop af			;c2ad
	ei			;c2ae
	ret			;c2af
banco3_a000:		; banco 3 en 0xA000-0xBFFF
	di			;c2b0   ; escrituras a los registros
	push af			;c2b1
	call registros_banco		;c2b2
	push hl			;c2b5
	ld a,003h		;c2b6   ; banco 3
	call banco_a000		;c2b8   ; en 0xA000
	pop hl			;c2bb
	call ram_escribible		;c2bc   ; RAM escribible otra vez
	pop af			;c2bf
	ei			;c2c0
	ret			;c2c1
bancos_01_p1:		; bancos 0 y 1 en la pagina 1 (escribe 0x5000 y 0x7000)
	xor a			;c2c2   ; banco 0 en 0x4000 (0x5000)
	ld hl,0db05h		;c2c3
	ld (05000h),a		;c2c6   ; 0x5000 = 0: banco 0 en 0x4000
	ld (hl),a			;c2c9   ; 0xDB05 = 0
	inc a			;c2ca   ; banco 1 en 0x6000 (0x7000)
	inc hl			;c2cb
	ld (07000h),a		;c2cc   ; 0x7000 = 1: banco 1 en 0x6000
	ld (hl),a			;c2cf   ; 0xDB06 = 1
	ret			;c2d0
bancos_p2:		; bancos A y A+1 en la pagina 2 (escribe 0x9000 y 0xB000)
	call banco_8000		;c2d1   ; 0x9000
	inc a			;c2d4
banco_a000:		; banco A en 0xA000 (0xB000), apuntado en 0xDB08
	ld hl,0db08h		;c2d5   ; 0xB000
	ld (0b000h),a		;c2d8   ; el registro de 0xA000
	ld (hl),a			;c2db   ; 0xDB08 = A
	ret			;c2dc
banco_8000:		; banco A en 0x8000-0x9FFF (escribe 0x9000)
	ld hl,0db07h		;c2dd   ; 0x9000
	ld (09000h),a		;c2e0   ; el registro de 0x8000
	ld (hl),a			;c2e3   ; 0xDB07 = A
	ret			;c2e4
registros_banco_di:		; SIN LLAMADA: 0xC2ED con di/ei
	di			;c2e5   ; 0xC2ED
	push af			;c2e6
	call registros_banco		;c2e7
	pop af			;c2ea
	ei			;c2eb   ; EI
	ret			;c2ec
registros_banco:		; 0xBFFE = 0x20: la RAM no se escribe y las escrituras a 0x5000/0x7000/0x9000/0xB000 cambian banco
	ld a,020h		;c2ed   ; 0x20
	ld (0bffeh),a		;c2ef
	ret			;c2f2
ram_escribible_di:		; SIN LLAMADA: 0xC2FB con di/ei
	di			;c2f3   ; 0xC2FB
	push af			;c2f4
	call ram_escribible		;c2f5
	pop af			;c2f8
	ei			;c2f9   ; EI
	ret			;c2fa
ram_escribible:		; 0xBFFE = 0x30: la RAM del cartucho se puede escribir
	ld a,030h		;c2fb   ; 0x30
	ld (0bffeh),a		;c2fd
	ret			;c300

; ----------------------------------------------------------------------
; ===== DISCO: QUE DISCO HAY METIDO Y LECTURA DE FICHEROS =====
; ----------------------------------------------------------------------
disco_metido:		; lee el sector 0 del disco que haya y devuelve su numero (byte 0x1D del sector 0: 0, 1 o 2)
	di			;c301
	push de			;c302   ; guarda DE
	ld a,0ffh		;c303   ; al historial del depurador (quitado)
	call historial_disco		;c305
	pop de			;c308
	push iy		;c309   ; guarda IY, IX, HL, DE, BC
	push ix		;c30b
	push hl			;c30d
	push de			;c30e
	push bc			;c30f
	call musica_fuera		;c310   ; la musica fuera
	ld hl,0dbc4h		;c313   ; 0xDBC4 bit 0: leyendo
	set 0,(hl)		;c316
	call timi_fuera		;c318
	ld ix,0dbaah		;c31b
	ld (ix+000h),001h		;c31f   ; 0xDBAA = 1: leyendo
	ld de,0d200h		;c323   ; el sector 0 a 0xD200
	ld c,01ah		;c326   ; BDOS 0x1A: a 0xD200
	call 0f37dh		;c328   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	ld l,000h		;c32b   ; unidad 0, 1 sector...
	ld h,001h		;c32d
	ld de,00000h		;c32f   ; ...el 0
	ld c,02fh		;c332   ; BDOS 0x2F: leer
	call 0f37dh		;c334   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	call espera_disquetera		;c337   ; espera al motor de la disquetera
	di			;c33a
	ld a,(0dbb8h)		;c33b
	ld (0fd9ah),a		;c33e   ; H.TIMI como estaba
	ei			;c341   ; EI
	ld a,(0d21dh)		;c342   ; 0xD21D: el numero de disco (byte 0x1D del sector 0)
	pop bc			;c345   ; saca BC, DE, HL, IX, IY
	pop de			;c346
	pop hl			;c347
	pop ix		;c348
	pop iy		;c34a
	ret			;c34c
historial_disco:		; D = 4, E = A: al historial del depurador (va a 0xC102, el ret)
	push de			;c34d
	ld d,004h		;c34e   ; D = 4: disc_read
	ld e,a			;c350   ; E = el fichero
	call depurador_nada		;c351   ; (es un ret)
	pop de			;c354
	ret			;c355
lee_fichero:		; A = fichero (tabla de 0xC6CC), HL = desde (bytes), DE = destino, BC = cuantos
	push iy		;c356
	push ix		;c358
	ld ix,0dbaah		;c35a   ; 0xDBAA = 1: leyendo
	ld (ix+000h),001h		;c35e   ; 0xDBAA = 1
	call lectura		;c362   ; lee
	pop ix		;c365   ; IX, IY otra vez
	pop iy		;c367
	ret			;c369
lee_fichero_sin_timi:		; lo mismo con H.TIMI apagado durante la lectura
	di			;c36a
	call historial_disco		;c36b   ; al historial (quitado)
	call timi_fuera		;c36e   ; H.TIMI = ret
	jr lee_y_timi		;c371   ; lee y lo devuelve
lee_fichero_sin_timi2:		; lo mismo (otra entrada)
	di			;c373
	push af			;c374
	ld a,(0fd9ah)		;c375   ; guarda H.TIMI y pone ret
	ld (0dbb8h),a		;c378   ; 0xDBB8 = H.TIMI
	ld a,0c9h		;c37b
	ld (0fd9ah),a		;c37d   ; H.TIMI = ret
	pop af			;c380
lee_y_timi:		; lee y pone H.TIMI como estaba
	call lee_fichero		;c381   ; lee
	ld a,(0dbb8h)		;c384   ; H.TIMI otra vez
	ld (0fd9ah),a		;c387
	ret			;c38a
timi_fuera:		; guarda H.TIMI en 0xDBB8 y pone ret
	push af			;c38b
	ld a,(0fd9ah)		;c38c   ; guarda
	ld (0dbb8h),a		;c38f   ; 0xDBB8
	ld a,0c9h		;c392
	ld (0fd9ah),a		;c394   ; H.TIMI = ret
	pop af			;c397
	ret			;c398
lectura:		; rellena el registro de 0xDA00 y lee por la BDOS (0x1A pone el bufer, 0x2F lee sectores)
	di			;c399
	ld (0da00h),a		;c39a   ; el registro: fichero, desde, destino, cuantos
	ld (0da01h),hl		;c39d
	ld (0da03h),de		;c3a0
	ld (0da05h),bc		;c3a4
	ld ix,0da00h		;c3a8
	call sector_del_fichero		;c3ac   ; sector y cuantos
	call L_C491		;c3af   ; los trozos de delante y de detras
	call guarda_bordes		;c3b2   ; guarda lo que hay alrededor del destino (0xD600, 0xD800)
	call lee_sectores		;c3b5   ; lee sectores enteros
	call pon_bordes		;c3b8   ; y vuelve a poner lo de alrededor
espera_disquetera:		; 256 llamadas al H.TIMI de antes (0xDB09): la BIOS apaga el motor de la disquetera
	ld b,000h		;c3bb   ; 256 veces
espera_disquetera2:		; una
	push bc			;c3bd
	call 0db09h		;c3be   ; el H.TIMI que habia
	pop bc			;c3c1
	djnz espera_disquetera2		;c3c2   ; las B
	ret			;c3c4
lee_sectores:		; BDOS 0x1A (destino - lo de delante) y 0x2F (H sectores desde DE)
	ld e,(ix+00ch)		;c3c5   ; el destino retrasado
	ld d,(ix+00dh)		;c3c8
	push ix		;c3cb
	ld c,01ah		;c3cd   ; BDOS 0x1A
	call 0f37dh		;c3cf   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	pop ix		;c3d2
	ld l,000h		;c3d4   ; H = sectores, DE = el primero
	ld h,(ix+00bh)		;c3d6
	ld e,(ix+007h)		;c3d9
	ld d,(ix+008h)		;c3dc
	push ix		;c3df
	ld c,02fh		;c3e1   ; BDOS 0x2F
	call 0f37dh		;c3e3   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	pop ix		;c3e6   ; IX otra vez
	ret			;c3e8
guarda_bordes:		; los bytes que caen delante del destino (0x09 bytes) a 0xD600 y los de detras (0x10) a 0xD800
	ld c,(ix+009h)		;c3e9   ; delante
	ld b,(ix+00ah)		;c3ec
	ld a,c			;c3ef
	or b			;c3f0
	jr z,guarda_bordes2		;c3f1   ; nada delante
	ld l,(ix+00ch)		;c3f3
	ld h,(ix+00dh)		;c3f6   ; desde el destino retrasado
	ld de,0d600h		;c3f9   ; a 0xD600
	ldir		;c3fc
guarda_bordes2:		; los de detras
	ld c,(ix+010h)		;c3fe   ; detras
	ld b,(ix+011h)		;c401
	ld a,c			;c404
	or b			;c405
	ret z			;c406   ; nada detras
	ld l,(ix+00eh)		;c407
	ld h,(ix+00fh)		;c40a   ; desde el final
	ld de,0d800h		;c40d   ; a 0xD800
	ldir		;c410
	ret			;c412
pon_bordes:		; vuelve a poner lo de delante y lo de detras
	ld c,(ix+009h)		;c413   ; delante
	ld b,(ix+00ah)		;c416
	ld a,c			;c419
	or b			;c41a
	jr z,pon_bordes2		;c41b   ; nada delante
	ld e,(ix+00ch)		;c41d
	ld d,(ix+00dh)		;c420   ; al destino retrasado
	ld hl,0d600h		;c423
	ldir		;c426   ; desde 0xD600
pon_bordes2:		; los de detras
	ld c,(ix+010h)		;c428   ; detras
	ld b,(ix+011h)		;c42b
	ld a,c			;c42e
	or b			;c42f
	ret z			;c430   ; nada detras
	ld e,(ix+00eh)		;c431
	ld d,(ix+00fh)		;c434   ; al final
	ld hl,0d800h		;c437   ; desde 0xD800
	ldir		;c43a
	ret			;c43c
sector_del_fichero:		; la palabra del fichero en 0xC6CC: sector = (w >> 2) & 0x7FF, mas el desplazamiento / 512
	ld l,(ix+000h)		;c43d   ; la palabra del fichero
	ld h,000h		;c440
	add hl,hl			;c442
	ld de,0c6cch		;c443
	add hl,de			;c446   ; HL = 0xC6CC + fichero * 2
	ld e,(hl)			;c447
	inc hl			;c448
	ld d,(hl)			;c449
	rr d		;c44a   ; >> 2: el sector (11 bits)
	rr e		;c44c
	rr d		;c44e
	rr e		;c450
	ld a,d			;c452
	and 007h		;c453
	ld d,a			;c455   ; DE = el primer sector del fichero
	ld l,(ix+001h)		;c456   ; + desde / 512
	ld h,(ix+002h)		;c459
	ld bc,00200h		;c45c
sector_suma:		; un sector mas por cada 512
	and a			;c45f   ; 512
	sbc hl,bc		;c460
	jr c,sector_resto		;c462   ; menos de 512: lo de delante
	inc de			;c464   ; un sector mas
	jr sector_suma		;c465
sector_resto:		; desde % 512 = lo de delante; cuantos sectores (0x0B)
	add hl,bc			;c467   ; lo de delante (+9)
	ld (ix+009h),l		;c468
	ld (ix+00ah),h		;c46b   ; +9/+0x0A
	ld (ix+007h),e		;c46e   ; el sector (+7)
	ld (ix+008h),d		;c471   ; +7/+8
	ld e,(ix+005h)		;c474   ; delante + cuantos
	ld d,(ix+006h)		;c477
	add hl,de			;c47a
	ld (ix+012h),l		;c47b   ; +0x12/+0x13 = delante + cuantos
	ld (ix+013h),h		;c47e
	xor a			;c481   ; sectores
	ld bc,00200h		;c482
sector_cuenta:		; uno mas por cada 512
	inc a			;c485   ; cuenta
	and a			;c486
	sbc hl,bc		;c487
	jr z,sector_cuantos		;c489   ; justo: ya
	jr nc,sector_cuenta		;c48b   ; quedan: otro
sector_cuantos:		; +0x0B = cuantos sectores
	ld (ix+00bh),a		;c48d   ; guarda
	ret			;c490
L_C491:
	ld l,(ix+003h)		;c491   ; destino - delante = donde leer (+0x0C)
	ld h,(ix+004h)		;c494
	ld e,(ix+009h)		;c497
	ld d,(ix+00ah)		;c49a
	and a			;c49d
	sbc hl,de		;c49e
	ld (ix+00ch),l		;c4a0
	ld (ix+00dh),h		;c4a3   ; +0x0C/+0x0D
	ld l,(ix+003h)		;c4a6   ; destino + cuantos = el final (+0x0E)
	ld h,(ix+004h)		;c4a9
	ld e,(ix+005h)		;c4ac
	ld d,(ix+006h)		;c4af
	add hl,de			;c4b2
	ld (ix+00eh),l		;c4b3
	ld (ix+00fh),h		;c4b6   ; +0x0E/+0x0F
	ld l,(ix+012h)		;c4b9   ; lo que sobra del ultimo sector (+0x10)
	ld a,(ix+013h)		;c4bc
	and 001h		;c4bf
	ld h,a			;c4c1
	or l			;c4c2   ; H = el bit 8
	ex de,hl			;c4c3   ; DE = (delante + cuantos) % 512
	ld hl,00000h		;c4c4   ; justo: 0
	jr z,bordes_detras		;c4c7
	ld hl,00200h		;c4c9   ; si no: 512 - eso
	and a			;c4cc
	sbc hl,de		;c4cd
bordes_detras:		; +0x10
	ld (ix+010h),l		;c4cf   ; guarda
	ld (ix+011h),h		;c4d2
	ret			;c4d5

; ----------------------------------------------------------------------
; DATOS leido_C4D6: lo nombran f04@D214, f04@D215 (2 bytes)
;   0xc4d6..0xc4d8  (2 bytes)
DATA_leido_C4D6:
	defb 0d8h,0c4h	; c4d6

; ======================================================================
; CODIGO 0xc4d8..0xc6cc  (500 bytes)
; ======================================================================


error_disco:		; el manejador de errores de la disquetera: C = 1
	ld c,001h		;c4d8   ; C = 1: la respuesta al sistema
	ret			;c4da

; ----------------------------------------------------------------------
; ===== DESTINOS DE LA ORDEN 0x5C DEL GUION (tabla 0x7927 del motor) =====
; ----------------------------------------------------------------------
L_C4DB:
	call musica_fuera		;c4db   ; la musica fuera
	call carga_f09		;c4de   ; f09 en 0x7000 y su entrada 0x7000 (grabar)
	call 07000h		;c4e1   ; -> f09 graba_partida
	call motor_de_vram		;c4e4   ; el motor de la VRAM otra vez
	jp musica_0xEF0B		;c4e7
orden_5c_c4ea:		; si hay objetos en 0xBD00/0xBD40, los quita (0xCA7F, 0x6E1B); despues el guion de 0xB790
	ld hl,0bd01h		;c4ea   ; 0xBD00
	ld a,(hl)			;c4ed
	dec hl			;c4ee   ; byte bajo
	or (hl)			;c4ef
	call nz,precarga		;c4f0   ; hay: la precarga los quita
	ld hl,0bd41h		;c4f3   ; 0xBD40
	ld a,(hl)			;c4f6
	dec hl			;c4f7   ; byte bajo
	or (hl)			;c4f8
	call nz,06e1bh		;c4f9   ; -> f05 precarga_escena | hay: 0x6E1B
	call musicas_b790		;c4fc   ; 0xC7DF
	ld de,(0b528h)		;c4ff   ; 0xB528 -> 0xB540
	ld (0b540h),de		;c503   ; 0xB540 = 0xB528
	call musica_fuera		;c507   ; la musica fuera
	ld hl,0dbc4h		;c50a   ; 0xDBC4 bit 1 mientras
	set 1,(hl)		;c50d
	push hl			;c50f
	ld hl,(0b550h)		;c510   ; la peticion de 0xB550
	call sonido_ix		;c513
	pop hl			;c516
	res 1,(hl)		;c517   ; 0xDBC4 bit 1 = 0
	ret			;c519
partida_2:		; f09 con A = 2 (grabar/cargar partida) y vuelve a dejar el motor de la VRAM
	ld a,002h		;c51a   ; A = 2
	jr partida_a		;c51c
L_C51E:
	xor a			;c51e   ; A = 0
	jr partida_a		;c51f
L_C521:
	ld a,001h		;c521   ; A = 1
partida_a:		; la musica fuera, f09 y su 0x701C con A
	call espera_dbc0		;c523   ; espera al sonido
	call carga_f09		;c526   ; f09
	call 0701ch		;c529   ; -> f09 partida | grabar / cargar / mirar
motor_de_vram:		; la parte alta del motor otra vez desde la VRAM 0x19000
	ld hl,0c800h		;c52c   ; 0xC800 * 2
	ld de,07000h		;c52f   ; a 0x7000
	ld bc,01000h		;c532   ; 0x1000 bytes
	jp vram_a_ram		;c535
carga_f09:		; fichero 09 al banco 1 (= 0x7000-0x71FF del motor)
	di			;c538
	push af			;c539
	ld a,001h		;c53a   ; banco 1 en la pagina 2
	call banco_p2_8000		;c53c
	ld a,009h		;c53f   ; fichero 09 a 0x9000 (= 0x7000 del motor)
	ld de,09000h		;c541
	ld bc,00200h		;c544   ; 0x200 bytes
	call lee_desde_0		;c547   ; desde el principio
	di			;c54a
	ld a,002h		;c54b   ; y el banco 2
	call banco_p2_8000		;c54d
	pop af			;c550   ; AF otra vez
	ei			;c551   ; EI
	ret			;c552
lee_desde_0:		; lee el fichero A desde el principio
	ld hl,00000h		;c553   ; HL = 0
	jp lee_fichero_sin_timi		;c556
banco_p2_8000:		; banco A en 0x8000 con los registros
	push af			;c559   ; registros
	call registros_banco		;c55a
	pop af			;c55d
	call banco_8000		;c55e   ; el banco
	jp ram_escribible		;c561
carga_f07:		; fichero 07 en 0x9000 (0xDB81 = 1)
	ld a,001h		;c564   ; 0xDB81 = 1
	ld (0db81h),a		;c566
	ld a,007h		;c569   ; f07 en 0x9000
	ld de,09000h		;c56b
	ld bc,00800h		;c56e   ; 0x800 bytes
	jr lee_desde_0		;c571   ; desde el principio
transicion_pasos:		; 0xD13F hasta que acaba
	ld a,(ix+001h)		;c573   ; los parametros
	ld c,(ix+002h)		;c576   ; C = +2
	ld l,(ix+003h)		;c579
	ld h,(ix+004h)		;c57c   ; HL = +3/+4
	ld e,(ix+005h)		;c57f
	ld d,(ix+006h)		;c582   ; DE = +5/+6
	ld b,(ix+007h)		;c585   ; B = +7
	exx			;c588
	ld l,(ix+018h)		;c589   ; L' = +0x18
	exx			;c58c
	call transicion		;c58d   ; 0xD13F hasta CF
	jr nc,transicion_pasos		;c590   ; sin acabar: otro paso
	ret			;c592
creditos:		; OTRO PROGRAMA: fichero 41 a los bancos 0-1, fichero 0A en 0x8000 y jp 0x8056
	di			;c593   ; banco 0 en 0x8000
	xor a			;c594
	call banco_p2_8000		;c595   ; en la pagina 2
	ld a,041h		;c598   ; fichero 41: 0x1E00 a 0x8200 (banco 0)
	ld de,08200h		;c59a
	ld bc,01e00h		;c59d
	call lee_desde_0		;c5a0   ; desde el principio
	ld a,001h		;c5a3   ; banco 1
	call banco_p2_8000		;c5a5   ; en la pagina 2
	ld a,001h		;c5a8   ; 0xDBC8 = 1
	ld (0dbc8h),a		;c5aa
	ld a,041h		;c5ad   ; el resto del 41 al banco 1
	ld de,08000h		;c5af   ; a 0x8000 del banco 1
	ld bc,02000h		;c5b2   ; 0x2000 bytes
	ld hl,01e00h		;c5b5   ; desde 0x1E00 del fichero
	call lee_fichero_sin_timi		;c5b8
	call bancos_normal		;c5bb   ; fichero 0A en 0x8000 y al
	ld a,00ah		;c5be
	ld de,08000h		;c5c0
	ld bc,03e00h		;c5c3   ; 0x3E00 bytes
	call lee_desde_0		;c5c6   ; desde el principio
	jp 08056h		;c5c9   ; -> f0A creditos | y al programa de los creditos
carga_f45:		; fichero 45 en 0x9400 (0xDBBE bits 0 y 7)
	ld hl,0dbbeh		;c5cc   ; 0xDBBE bit 0: ya cargado
	bit 0,(hl)		;c5cf
	ret nz			;c5d1   ; ya: nada
	di			;c5d2   ; bits 0 y 7
	set 0,(hl)		;c5d3
	set 7,(hl)		;c5d5   ; bit 7
	ld a,045h		;c5d7   ; f45 en 0x9400
	ld de,09400h		;c5d9
	ld bc,00400h		;c5dc   ; 0x400 bytes
	jp lee_desde_0		;c5df
textos_a_vram:		; los 0x6000 primeros bytes del fichero de texto (0x0E + disco) a la VRAM 0x1A000, en 12 trozos, y 0x4C79
	ld a,00eh		;c5e2   ; fichero 0x0E + disco
	ld hl,00000h		;c5e4
	call 044eah		;c5e7   ; -> f05 fichero_texto
	ld de,0d000h		;c5ea   ; VRAM 0xD000 * 2
	ld b,00ch		;c5ed
textos_trozo:		; 0x800 bytes por 0xD200 a la VRAM
	push bc			;c5ef
	push af			;c5f0   ; guarda B, A, HL, DE
	push hl			;c5f1
	push de			;c5f2
	ld de,0d200h		;c5f3   ; lee 0x800
	ld bc,00800h		;c5f6
	call lee_fichero_sin_timi		;c5f9   ; lee
	ld hl,0d200h		;c5fc   ; a la VRAM
	pop de			;c5ff   ; DE = la VRAM / 2
	push de			;c600
	ld bc,00800h		;c601
	call ram_a_vram		;c604   ; a la VRAM
	pop de			;c607   ; 0x400 * 2 mas alla
	ld hl,00400h		;c608
	add hl,de			;c60b
	ex de,hl			;c60c   ; DE = el siguiente trozo de la VRAM
	pop hl			;c60d   ; 0x800 mas del fichero
	ld bc,00800h		;c60e
	add hl,bc			;c611   ; HL = el siguiente del fichero
	pop af			;c612
	pop bc			;c613
	djnz textos_trozo		;c614   ; los B trozos
	jp 04c79h		;c616   ; -> f05 listas_borra | y las listas a 0
letra_kanji:		; HL = Shift-JIS: busca su dibujo en la fuente de la RAM principal (indice 0x4000, dibujos 0x4E00 de 16 bytes) y lo pinta (0xCF53)
	push hl			;c619   ; RAM principal en las paginas 1 y 2
	push bc			;c61a
	push de			;c61b
	push hl			;c61c
	ld hl,04000h		;c61d
	ld a,(0f342h)		;c620   ; RAMAD1: la RAM de la pagina 1
	call 00024h		;c623   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,08000h		;c626
	ld a,(0f343h)		;c629   ; RAMAD2: la de la pagina 2
	call 00024h		;c62c   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;c62f
	ld a,h			;c630   ; 0: el primer dibujo
	or l			;c631
	call nz,kanji_busca		;c632   ; si no: busca su numero
	add hl,hl			;c635   ; numero * 16 + 0x4E00
	add hl,hl			;c636
	add hl,hl			;c637
	add hl,hl			;c638
	ld de,04e00h		;c639
	add hl,de			;c63c
	ld de,0d580h		;c63d   ; los 16 bytes a 0xD580
	ld bc,00010h		;c640
	ldir		;c643   ; 16 bytes
	ld hl,04000h		;c645   ; el cartucho otra vez
	ld a,(0db02h)		;c648   ; 0xDB02: el cartucho en la pagina 1
	call 00024h		;c64b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,08000h		;c64e
	ld a,(0db03h)		;c651   ; 0xDB03: en la pagina 2
	call 00024h		;c654   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;c657   ; (f0A escribe 0 aqui: el byte del ei)
	pop de			;c658
	pop bc			;c659
	push bc			;c65a
	push de			;c65b
	ld hl,0d580h		;c65c   ; lo pinta
	call letra_pinta		;c65f   ; 0xCF53
	pop de			;c662
	pop bc			;c663
	pop hl			;c664
	ret			;c665
kanji_busca:		; numero del dibujo del Shift-JIS HL: busqueda binaria en 0x4000-0x4C96
	ld de,04000h		;c666   ; entre 0x4000 y 0x4C96 (1611 codigos)
	ld bc,04c96h		;c669
	call busca_binaria		;c66c   ; busca HL
	ld bc,04000h		;c66f   ; (direccion - 0x4000) / 2
	and a			;c672
	sbc hl,bc		;c673
	srl h		;c675
	rr l		;c677
	ret			;c679   ; HL = el numero del dibujo
busca_binaria:		; busca HL en la lista ordenada de palabras (alto, bajo) entre DE y BC
	push hl			;c67a   ; HL' = lo buscado
	exx			;c67b
	pop hl			;c67c
	exx			;c67d
busca_paso:		; mitad del tramo; si quedan menos de 0x20 bytes, se acaba a mano
	push bc			;c67e   ; menos de 0x20?
	push bc			;c67f
	pop hl			;c680   ; HL = BC
	or a			;c681
	sbc hl,de		;c682   ; - DE: lo que queda
	ld bc,00020h		;c684
	sbc hl,bc		;c687   ; - 0x20
	pop bc			;c689
	jr c,busca_lineal		;c68a
	push de			;c68c   ; la mitad
	pop hl			;c68d
	add hl,bc			;c68e   ; HL = DE + BC
	srl h		;c68f
	rr l		;c691
	res 0,l		;c693   ; / 2, par: una palabra
	inc hl			;c695   ; byte alto de la palabra
	ld a,(hl)			;c696
	dec hl			;c697
	exx			;c698
	cp h			;c699   ; contra el alto de lo buscado
	exx			;c69a
	jr c,busca_abajo		;c69b   ; menor: abajo
	jr z,busca_bajo		;c69d   ; igual: el bajo
	jr busca_arriba		;c69f   ; mayor: arriba
busca_bajo:		; el byte bajo
	ld a,(hl)			;c6a1   ; compara
	exx			;c6a2
	cp l			;c6a3   ; contra el bajo
	exx			;c6a4
	jr c,busca_abajo		;c6a5   ; menor: abajo
	ret z			;c6a7   ; igual: aqui (HL)
	jr busca_arriba		;c6a8   ; mayor: arriba
busca_arriba:		; el tramo de arriba
	push hl			;c6aa   ; BC = la mitad
	pop bc			;c6ab
	jr busca_paso		;c6ac   ; otra vez
busca_abajo:		; el tramo de abajo
	ex de,hl			;c6ae   ; DE = la mitad
	jr busca_paso		;c6af
busca_lineal:		; los ultimos, uno a uno
	ex de,hl			;c6b1   ; lo buscado
	exx			;c6b2
	push hl			;c6b3
	exx			;c6b4
	pop bc			;c6b5   ; BC = lo buscado
	ld d,000h		;c6b6   ; D = hasta 256 palabras
	jr busca_lineal3		;c6b8
busca_lineal2:		; la palabra siguiente
	inc hl			;c6ba   ; +2
	inc hl			;c6bb
busca_lineal3:		; compara el bajo y el alto
	ld a,(hl)			;c6bc   ; bajo
	cp c			;c6bd
	jr nz,busca_lineal2		;c6be   ; el bajo no: la siguiente
	inc hl			;c6c0
	ld a,(hl)			;c6c1   ; alto
	cp b			;c6c2
	jr z,busca_encontrado		;c6c3   ; igual: encontrado
	inc hl			;c6c5
	dec d			;c6c6   ; una menos
	jr nz,busca_lineal3		;c6c7   ; las D
	ret			;c6c9   ; no esta
busca_encontrado:		; HL = su direccion
	dec hl			;c6ca   ; al principio de la palabra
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


orden_33:		; orden 0x33 y 0x3D del guion: 0xEEFF o no, a 0x46FC o 0x4706, y la orden de musica de 0xC983
	inc hl			;c75a   ; la segunda palabra: 0xEExx?
	ld a,(hl)			;c75b
	dec hl			;c75c
	cp 0eeh		;c75d
	jr z,orden_33_c		;c75f   ; 0xEExx
orden_33_b:		; 0x46FC
	call 046fch		;c761   ; -> f05 L_46FC | 0x46FC
	jr orden_33_d		;c764
orden_33_c:		; 0xEEFF: 0x46FC; si no, 0x4706
	ld a,(hl)			;c766   ; 0xFF?
	cp 0ffh		;c767
	jr z,orden_33_b		;c769   ; 0xEEFF? (0xFF y 0xEE)
	call 04706h		;c76b   ; -> f05 L_4706 | no: 0x4706
orden_33_d:		; la musica
	jp orden_musica		;c76e   ; 0xC983
L_C771:
	ld a,(0dbb2h)		;c771   ; 0xDBB2: musica pedida
	or a			;c774
	jr nz,guion_mira2		;c775   ; hay musica: 0x4725 directo
guion_mira:		; si 0xB514 no es 1: 0x4725, y si hay que seguir, 0x532D, 0x5348 y la direccion del guion (0xC78C)
	ld a,(0b514h)		;c777   ; 0xB514 = 1: nada
	cp 001h		;c77a
	ret z			;c77c
guion_mira2:		; 0x4725
	call 04725h		;c77d   ; -> f05 guardar_mira | 0x4725
	ret c			;c780   ; CF: no sigue
	call 0532dh		;c781   ; -> f05 copia_texto | 0x532D y 0x5348
	call 05348h		;c784   ; -> f05 pon_ff25 | 0x5348
	call guion_pon		;c787   ; el guion sigue en DE
	scf			;c78a   ; CF = 1
	ret			;c78b
guion_pon:		; 0xB702 = DE si es menor que 0xA8FC (si no, error 0x21)
	push hl			;c78c
	ld hl,0a8fch		;c78d   ; el limite
	or a			;c790
	sbc hl,de		;c791
	pop hl			;c793   ; HL otra vez
	ld a,021h		;c794   ; error 0x21
	jp c,error		;c796   ; DE >= 0xA8FC: error
	ld (0b702h),de		;c799   ; 0xB702 = DE
	ret			;c79d
orden_23:		; orden 0x23 del guion: si sigue, la lista de musicas al controlador (0x8000, 0xC7A4)
	call guion_mira		;c79e   ; 0xC777
	jp c,05301h		;c7a1   ; -> f05 orden_63
carga_musicas:		; la musica fuera y la lista de (HL) al controlador (0x8000 de los bancos 6-7) con A = disco
	call musica_fuera		;c7a4   ; la musica fuera
	di			;c7a7
	ld a,0c9h		;c7a8   ; H.TIMI = ret
	ld (0fd9ah),a		;c7aa
	ld a,(0b701h)		;c7ad   ; A = el disco metido
	call bancos_67		;c7b0   ; bancos 6-7
	ld a,001h		;c7b3   ; 0xA000 = 1
	ld (0a000h),a		;c7b5
	call 08000h		;c7b8   ; -> f0D carga_musicas | 0x8000 del controlador: carga las musicas
	dec hl			;c7bb   ; HL - 2
	dec hl			;c7bc
	call bancos_normal		;c7bd   ; bancos normales
	di			;c7c0
	ld a,0c3h		;c7c1   ; H.TIMI = jp
	ld (0fd9ah),a		;c7c3
	ei			;c7c6   ; EI
	jp tras_guion		;c7c7   ; y lo de detras del guion
sonido_19:		; 0xDBC0 = 0x19 y el sonido de 0xA120 (0xC8B6)
	ld a,019h		;c7ca   ; 0xDBC0 = 0x19
	ld (0dbc0h),a		;c7cc
	jp sonido_a120		;c7cf   ; el sonido de 0xA120
sonido_ix:		; 0xC88C guardando IX
	push ix		;c7d2
	call sonido		;c7d4   ; 0xC88C
	pop ix		;c7d7   ; IX otra vez
	ret			;c7d9
estado_sonido_bc00:		; 0xC7E7 a 0xBC00
	ld de,0bc00h		;c7da   ; 0xBC00
	jr estado_sonido		;c7dd
musicas_b790:		; la lista de musicas de 0xB790 al controlador (0xC7A4)
	ld hl,0b790h		;c7df   ; 0xB790
	jr carga_musicas		;c7e2
estado_sonido_b790:		; 0xC7E7 a 0xB790
	ld de,0b790h		;c7e4   ; 0xB790
estado_sonido:		; copia a DE las palabras de los 16 canales activos del controlador (0xA040, 10 bytes cada uno) y 0x5340
	call bancos_67		;c7e7   ; bancos 6-7
	ld hl,0a040h		;c7ea
	ld b,010h		;c7ed   ; 16 canales
estado_canal:		; un canal: si esta activo (bit 0), su palabra (+2/+3) a (DE)
	push bc			;c7ef   ; bit 0: canal activo
	push hl			;c7f0
	bit 0,(hl)		;c7f1
	inc hl			;c7f3
	inc hl			;c7f4
	jr z,estado_sonido2		;c7f5   ; no: el siguiente
	ld c,(hl)			;c7f7   ; su palabra
	inc hl			;c7f8
	ld b,(hl)			;c7f9
	inc hl			;c7fa
	call bancos_normal		;c7fb   ; para escribir en DE
	ld a,c			;c7fe
	ld (de),a			;c7ff   ; la palabra a (DE)
	inc de			;c800
	ld a,b			;c801
	ld (de),a			;c802
	inc de			;c803
	call bancos_67		;c804   ; los bancos 6-7 otra vez
estado_sonido2:		; el canal siguiente
	pop hl			;c807   ; +10
	ld bc,0000ah		;c808
	add hl,bc			;c80b   ; el siguiente
	pop bc			;c80c
	djnz estado_canal		;c80d   ; los 16
	call bancos_normal		;c80f   ; bancos normales y 0x5340
	jp 05340h		;c812   ; -> f05 pon_ff2b
musica_hl:		; HL = datos de una musica: bancos 6-7 y call 0x8315 del controlador (f0A la usa con 0x4200)
	call bancos_67		;c815   ; bancos 6-7
	call 08315h		;c818   ; -> f0D sonido_toca
	jp bancos_normal		;c81b   ; y los normales

; ----------------------------------------------------------------------
; ===== SONIDO: PETICIONES AL CONTROLADOR DE LOS BANCOS 6-7 =====
; ----------------------------------------------------------------------
musica_fuera:		; apaga la musica: 0xEF0C, espera 0x40 cuadros y 0xEF0A
	ei			;c81e
	call espera_dbc0		;c81f   ; espera a que acabe 0xDBC0
	push hl			;c822
	ld hl,0ef0ch		;c823   ; 0xEF0C
	call sonido_sin_timi		;c826   ; sin interrupciones
	ei			;c829
	xor a			;c82a   ; 0x40 cuadros
	ld (0dba7h),a		;c82b   ; 0xDBA7 = 0
musica_espera:		; hasta 0x40 cuadros
	ld a,(0dba7h)		;c82e   ; 0xDBA7
	cp 040h		;c831
	jr nz,musica_espera		;c833   ; aun no
	ld hl,0ef0ah		;c835   ; 0xEF0A
	call sonido_sin_timi		;c838   ; sin interrupciones
	ld hl,0dbb2h		;c83b   ; 0xDBB2 = 1
	ld (hl),001h		;c83e
	pop hl			;c840
	ret			;c841
espera_dbc0:		; espera a que 0xDBC0 sea 0
	push af			;c842   ; guarda A
espera_dbc0b:		; 0xDBC0
	ld a,(0dbc0h)		;c843   ; bucle
	or a			;c846
	jr nz,espera_dbc0b		;c847   ; aun no
	pop af			;c849
	ret			;c84a   ; AF de la pila
musica_88:		; orden 0x88: 0xDBB2 = 0x80
	ld a,080h		;c84b   ; 0x80
	ld (0dbb2h),a		;c84d   ; 0xDBB2 = 0x80
	ret			;c850
tras_guion:		; salta una 0xFF25/0xFF26 y, si lo siguiente no es 0x23, 0x82, 0x7F, 0x65 ni 0x88, la musica 0xEF0B
	ld a,(hl)			;c851   ; 0x25 o 0x26
	cp 025h		;c852
	jr z,tras_guion2		;c854   ; 0x25: a 0xC85B
	cp 026h		;c856
	jr nz,tras_guion3		;c858   ; ni 0x25 ni 0x26: 0xC85C
tras_guion2:		; salta la palabra
	inc hl			;c85a   ; +2
	inc hl			;c85b
tras_guion3:		; la orden
	ld a,(hl)			;c85c   ; A = la orden
tras_guion4:		; 0x23, 0x82, 0x7F, 0x65: nada; 0x88: 0xC84B
	cp 023h		;c85d   ; 0x23
	ret z			;c85f
	cp 082h		;c860
	ret z			;c862
	cp 07fh		;c863
	ret z			;c865
	cp 065h		;c866
	ret z			;c868
	cp 088h		;c869
	jr z,musica_88		;c86b   ; 0x88: 0xDBB2 = 0x80
musica_0xEF0B:		; pide 0xEF0B al controlador
	push hl			;c86d
	ld hl,0ef0bh		;c86e   ; 0xEF0B
	call sonido_sin_timi		;c871   ; sin interrupciones
	ei			;c874
	ld hl,0dbb2h		;c875   ; 0xDBB2 = 0
	ld (hl),000h		;c878   ; 0xDBB2 = 0
	pop hl			;c87a
	ret			;c87b
sonido_sin_timi:		; 0xC88C con H.TIMI apagado
	di			;c87c
	ld a,0c9h		;c87d   ; H.TIMI = ret
	ld (0fd9ah),a		;c87f
	call sonido		;c882   ; 0xC88C
	di			;c885   ; DI
	ld a,0c3h		;c886   ; H.TIMI = jp
	ld (0fd9ah),a		;c888   ; H.TIMI = jp
	ret			;c88b
sonido:		; HL = peticion; bancos 6-7 y call 0x8252 del controlador
	di			;c88c
	ld bc,(0db07h)		;c88d   ; guarda los bancos de la pagina 2
	push bc			;c891   ; los guarda
	call bancos_67		;c892
	call 08252h		;c895   ; -> f0D sonido_peticion | 0x8252: la peticion
	jr sonido_fin		;c898   ; los bancos de antes
sonido_844E:		; 0xCA01, bancos 6-7 y 0x844E con H.TIMI apagado
	push hl			;c89a
	call L_CA01		;c89b   ; 0xB550 = 0
	call bancos_67		;c89e
	di			;c8a1
	ld a,0c9h		;c8a2   ; H.TIMI = ret
	ld (0fd9ah),a		;c8a4   ; H.TIMI = ret
	call 0844eh		;c8a7   ; -> f0D sonido_844E | 0x844E
	di			;c8aa
	ld a,0c3h		;c8ab
	ld (0fd9ah),a		;c8ad   ; H.TIMI = jp
	ei			;c8b0   ; EI
	call bancos_normal		;c8b1   ; bancos normales
	pop hl			;c8b4
	ret			;c8b5
sonido_a120:		; HL = 0xA120 y 0xC8B9
	ld hl,0a120h		;c8b6   ; 0xA120
sonido_826F:		; bancos 6-7 y call 0x826F del controlador
	di			;c8b9
	ld bc,(0db07h)		;c8ba   ; guarda los bancos
	push bc			;c8be
	call bancos_67		;c8bf
	call 0826fh		;c8c2   ; -> f0D sonido_826F | 0x826F
sonido_fin:		; los bancos de antes y RAM escribible
	di			;c8c5   ; los bancos de antes
	pop bc			;c8c6
	ld (0db07h),bc		;c8c7   ; 0xDB07/0xDB08 = los de antes
	call registros_banco		;c8cb   ; escrituras a los registros
	ld a,c			;c8ce   ; el de 0x8000
	ld (09000h),a		;c8cf
	ld a,b			;c8d2   ; el de 0xA000
	ld (0b000h),a		;c8d3
	call ram_escribible		;c8d6   ; RAM escribible
	ei			;c8d9   ; EI
	ret			;c8da
azar16:		; 0xDBA1 = 0xDBA1 * 2 + su bit alto (y L + 1 si sale); da un bit al azar
	push hl			;c8db
	ld hl,(0dba1h)		;c8dc   ; 0xDBA1
	ld a,h			;c8df
	rlca			;c8e0   ; el bit alto a CF
	adc hl,hl		;c8e1   ; rota
	ld (0dba1h),hl		;c8e3   ; 0xDBA1 = HL * 2 + el bit
	pop hl			;c8e6
	ret nc			;c8e7   ; sin el bit: L tal cual
	inc l			;c8e8   ; con el: L + 1
	ret			;c8e9
voz_c:		; sonido 0x0C de la tabla de 0xC91F
	ld hl,0000ch		;c8ea   ; 0x0C
	jr voz_pide		;c8ed
voz:		; el pitido de cada letra segun quien habla (+0x19 = 0xFDxx): tabla de 0xC94C (0-7) y el sonido de 0xC91F
	ld a,(0db80h)		;c8ef   ; 0xDB80: sin voces
	and a			;c8f2
	ret nz			;c8f3   ; sin voces
	ld a,(0b880h)		;c8f4   ; 0xB880 bit 1: sin voces; bit 0: la voz 0x0C
	bit 1,a		;c8f7
	ret nz			;c8f9   ; sin voces
	bit 0,a		;c8fa
	jr nz,voz_c		;c8fc   ; la voz 0x0C
	ld e,(ix+019h)		;c8fe   ; quien habla
	ld d,000h		;c901
	ld hl,0c94ch		;c903
	add hl,de			;c906   ; HL = 0xC94C + quien
	ld a,(hl)			;c907
	cp 008h		;c908   ; 8 o mas: sin voz
	ld e,a			;c90a
	ret nc			;c90b
	call voz_5		;c90c   ; 0xC93F
	ex de,hl			;c90f
	add hl,hl			;c910   ; * 2 + un bit al azar: una de dos
	call azar16		;c911
voz_pide:		; la palabra de 0xC91F y 0xC8B9
	add hl,hl			;c914   ; * 2
	ld de,0c91fh		;c915
	add hl,de			;c918   ; HL = 0xC91F + voz * 2
	ld e,(hl)			;c919
	inc hl			;c91a
	ld d,(hl)			;c91b
	ex de,hl			;c91c   ; HL = la peticion
	jr sonido_826F		;c91d   ; al controlador (0xC8B9)

; ----------------------------------------------------------------------
; DATOS voces: 16 peticiones de sonido: dos por voz (8 voces) (32 bytes)
;   0xc91f..0xc93f  (32 bytes)
DATA_voces:
	defw 0a3b4h,0a408h,0a3b4h,0a408h,0a212h,0a266h,0a212h,0a266h	; c91f
	defw 0a16ah,0a1beh,0a2bah,0a337h,0a45ch,0a45ch,0a2ebh,0a368h	; c92f

; ======================================================================
; CODIGO 0xc93f..0xc94c  (13 bytes)
; ======================================================================


voz_5:		; con 0xB880 bit 7, la voz 5 pasa a ser la 7
	ld a,(0b880h)		;c93f   ; 0xB880 bit 7
	bit 7,a		;c942
	ret z			;c944   ; sin el bit: nada
	ld a,e			;c945
	cp 005h		;c946
	ret nz			;c948   ; no es la 5: nada
	ld e,007h		;c949   ; la 7
	ret			;c94b

; ----------------------------------------------------------------------
; DATOS voz_de: la voz de cada 0xFDxx (quien habla): 0-7, o 8 = ninguna (55
;   bytes)
;   0xc94c..0xc983  (55 bytes)
DATA_voz_de:
	defb 004h,004h,005h,005h,008h,008h,005h,000h	; c94c  ........
	defb 000h,003h,003h,003h,004h,008h,000h,002h	; c954  ........
	defb 001h,003h,000h,003h,001h,002h,000h,003h	; c95c  ........
	defb 002h,003h,003h,003h,002h,002h,003h,003h	; c964  ........
	defb 003h,002h,008h,008h,003h,008h,001h,003h	; c96c  ........
	defb 001h,002h,000h,002h,002h,008h,001h,008h	; c974  ........
	defb 003h,002h,001h,000h,004h,005h,006h	; c97c

; ======================================================================
; CODIGO 0xc983..0xca74  (241 bytes)
; ======================================================================


orden_musica:		; la palabra del guion: 0xEExx = canal (y otra palabra), 0xEFxx = ordenes de musica (0xCA1F); 0xEEFF = canal 0
	call 041e3h		;c983   ; -> f05 lee_palabra | la palabra
	ld c,0ffh		;c986   ; C = 0xFF: sin canal
	ld a,0eeh		;c988
	cp d			;c98a
	jr nz,orden_musica2		;c98b   ; no es 0xEExx
	ld a,0ffh		;c98d   ; 0xEEFF: canal a 0
	cp e			;c98f
	jp z,canal_0		;c990   ; 0xEEFF: canal 0
	ld c,e			;c993   ; C = canal y la palabra siguiente
	call 041e3h		;c994   ; -> f05 lee_palabra | DE = la musica
	jr orden_musica3		;c997
orden_musica2:		; 0xEFxx
	ld a,d			;c999   ; 0xEF?
	cp 0efh		;c99a
	jp z,orden_ef		;c99c   ; 0xEFxx: orden
orden_musica3:		; canal 0xFF: 0 (y si DE es de 0x5780 o mas, sin prioridad)
	ld a,c			;c99f   ; canal = 0xFF?
	inc a			;c9a0
	jr nz,orden_musica4		;c9a1   ; tiene canal
	inc c			;c9a3   ; C = 0
	call menor_5780		;c9a4
	jr c,orden_musica5		;c9a7   ; DE < 0x5780? (CF): sin mirar el canal
orden_musica4:		; si el canal (sin el bit 7) es menor que 0xB518, nada; si no, se apunta
	ld a,c			;c9a9   ; sin el bit 7
	res 7,a		;c9aa
	push hl			;c9ac
	ld hl,0b518h		;c9ad
	cp (hl)			;c9b0
	pop hl			;c9b1
	ret c			;c9b2   ; menor: nada
	bit 7,c		;c9b3   ; bit 7: sin apuntar
	jr nz,orden_musica5		;c9b5   ; bit 7: sin apuntar
	push hl			;c9b7
	ld hl,0b518h		;c9b8
	ld (hl),a			;c9bb   ; 0xB518 = el canal
	pop hl			;c9bc
orden_musica5:		; 0xEFxx, 0 = parar (0xC89A), o la musica DE
	ld a,d			;c9bd   ; 0xEF?
	cp 0efh		;c9be
	jp z,orden_ef		;c9c0   ; 0xEFxx: orden
	ld a,d			;c9c3   ; 0: parar
	or e			;c9c4
	jp z,sonido_844E		;c9c5   ; 0: parar
musica_pon:		; DE < 0x8080: musica (0xB550); DE < 0x5780: otra; si ya suena, nada
	call menor_8080		;c9c8   ; menor que 0x8080?
	jr c,musica_pon3		;c9cb   ; 0x8080 < DE: a pedirla
	call menor_5780		;c9cd
	jr c,musica_pon4		;c9d0   ; 0x5780 < DE: la de antes
	ld bc,(0b550h)		;c9d2   ; 0xB550: la que suena
	call 0417dh		;c9d6   ; -> f05 compara_debc
	ret z			;c9d9   ; ya suena: nada
	ld (0b550h),de		;c9da   ; 0xB550 = DE
musica_pon2:		; 0xB55E = BC (la que sonaba) y la peticion DE
	ld (0b55eh),bc		;c9de   ; la de antes
musica_pon3:		; la peticion DE
	push hl			;c9e2   ; HL = DE
	ex de,hl			;c9e3
	ld a,h			;c9e4
	or l			;c9e5   ; 0?
	call musica_pide		;c9e6   ; la pide
	pop hl			;c9e9
	ei			;c9ea   ; EI
	ret			;c9eb
musica_pide:		; HL de 0xA000 o mas: 0xC8B9; si no, 0xC88C
	ld a,h			;c9ec   ; 0xA000?
	cp 0a0h		;c9ed
	jp c,musica_pide2		;c9ef   ; menos: 0xC88C
	jp sonido_826F		;c9f2   ; 0xA000 o mas: 0xC8B9
musica_pon4:		; la de antes, y 0xB550 = 0
	ld bc,(0b550h)		;c9f5   ; la de antes
	call L_CA01		;c9f9   ; 0xB550 = 0
	jr musica_pon2		;c9fc   ; y a pedirla
musica_pide2:		; 0xC88C
	jp sonido		;c9fe   ; 0xC88C
L_CA01:
	push bc			;ca01   ; BC = 0
	ld bc,00000h		;ca02
	ld (0b550h),bc		;ca05   ; 0xB550 = 0
	pop bc			;ca09
	ret			;ca0a
canal_0:		; 0xB518 = 0
	xor a			;ca0b   ; 0
	ld (0b518h),a		;ca0c
	ret			;ca0f
menor_8080:		; CF si DE > 0x8080
	push hl			;ca10   ; 0x8080
	ld hl,08080h		;ca11
	jr compara_de		;ca14   ; HL - DE
menor_5780:		; CF si DE > 0x5780
	push hl			;ca16   ; 0x5780
	ld hl,05780h		;ca17
compara_de:		; 0x8080/0x5780 - DE
	or a			;ca1a   ; HL - DE
	sbc hl,de		;ca1b
	pop hl			;ca1d   ; HL otra vez
	ret			;ca1e
orden_ef:		; 0xEFxx (0xCA25)
	push hl			;ca1f
	call orden_ef2		;ca20   ; 0xCA25
	pop hl			;ca23
	ret			;ca24
orden_ef2:		; 0xEF00-04: sonidos de 0xCA74; 05 parar; 06 0x9D4C; 07 la de antes; 08 apunta la que suena; 09 la apuntada
	ld a,e			;ca25   ; 0-4: 0xCA60
	cp 005h		;ca26
	jr c,orden_ef_sonido		;ca28   ; 0-4: sonidos
	sub 005h		;ca2a   ; 5
	or a			;ca2c
	jr z,orden_ef5		;ca2d
	dec a			;ca2f   ; 6
	jr z,orden_ef6		;ca30
	dec a			;ca32   ; 7
	jr z,orden_ef7		;ca33
	dec a			;ca35   ; 8
	jr z,orden_ef8		;ca36
	dec a			;ca38
	ret nz			;ca39
	ld de,(0b564h)		;ca3a   ; 9: 0xB564
	jp musica_pon		;ca3e   ; y a ponerla
orden_ef5:		; 0xB550 = 0 y 0x9D3E
	call L_CA01		;ca41   ; sin musica
	ld hl,09d3eh		;ca44
	jp sonido_826F		;ca47   ; el sonido de 0x9D3E
orden_ef6:		; 0x9D4C
	ld hl,09d4ch		;ca4a   ; 0x9D4C
	jp sonido_826F		;ca4d
orden_ef7:		; la de antes (0xB55E)
	ld de,(0b55eh)		;ca50   ; 0xB55E
	jp musica_pon		;ca54
orden_ef8:		; 0xB564 = la que suena
	ld de,(0b550h)		;ca57   ; apunta
	ld (0b564h),de		;ca5b   ; 0xB564 = la que suena
	ret			;ca5f
orden_ef_sonido:		; 0xDBC0 = el byte de 0xCA74 + A y la peticion DE (0xC88C)
	push de			;ca60   ; 0xCA74 + A
	ld hl,0ca74h		;ca61
	add a,l			;ca64
	ld l,a			;ca65
	jr nc,orden_ef_sonido2		;ca66   ; sin acarreo
	inc h			;ca68   ; con acarreo
orden_ef_sonido2:		; 0xDBC0
	ld a,(hl)			;ca69   ; el byte
	ld (0dbc0h),a		;ca6a   ; 0xDBC0 = la espera
	call L_CA01		;ca6d   ; 0xB550 = 0
	pop hl			;ca70   ; HL = DE
	jp sonido		;ca71   ; al controlador

; ----------------------------------------------------------------------
; DATOS ef_cuadros: cuadros de espera de las ordenes 0xEF00-0xEF04 (5 bytes)
;   0xca74..0xca79  (5 bytes)
DATA_ef_cuadros:
	defb 038h,038h,070h,0a0h,0d0h	; ca74

; ======================================================================
; CODIGO 0xca79..0xcade  (101 bytes)
; ======================================================================


orden_7f:		; orden 0x7F del guion: precarga en la cache de los bancos 4-5 (lista de posiciones) y sigue
	call guion_mira		;ca79   ; 0xC777
	jp c,05301h		;ca7c   ; -> f05 orden_63
precarga:		; 0x551C, la musica fuera y la cache de 0x8000 vacia; la lista (0xCAAB) y despues 0xC851
	call 0551ch		;ca7f   ; -> f05 copia_bd80 | 0x551C
	call musica_fuera		;ca82
	call bancos_45		;ca85   ; la cache a 0
	push hl			;ca88
	ld hl,08000h		;ca89
	ld bc,000f7h		;ca8c   ; 0xF7 bytes a 0
	call 040e4h		;ca8f   ; -> f05 borra
	ld hl,08200h		;ca92   ; 0x81F1 = 0x8200: lo primero libre
	ld (081f1h),hl		;ca95
	pop hl			;ca98
	call precarga_lista		;ca99   ; la lista
	dec hl			;ca9c   ; HL - 2: la palabra 0xFFFF
	dec hl			;ca9d
	call bancos_normal		;ca9e   ; bancos normales
	push hl			;caa1
	ld hl,0dbc4h		;caa2   ; 0xDBC4 bit 0 = 0
	res 0,(hl)		;caa5   ; 0xDBC4 bit 0 = 0
	pop hl			;caa7
	jp tras_guion		;caa8   ; y lo de detras del guion
precarga_lista:		; palabras: 0xFFFF fin; 0xFExx tipo = xx; otra = posicion de un registro del tipo
	call banco3_a000		;caab   ; banco 3
	call 041e3h		;caae   ; -> f05 lee_palabra | la palabra
	call bancos_45		;cab1   ; bancos 4-5
	ld a,d			;cab4   ; 0xFFFF: fin
	inc a			;cab5
	ret z			;cab6   ; 0xFFFF: fin
	inc a			;cab7
	jr z,precarga_tipo		;cab8   ; 0xFExx: tipo
	push hl			;caba   ; un hueco en la cache (0xCBD5)
	push de			;cabb
	call cache_hueco		;cabc
	pop de			;cabf
	jr nc,precarga_llena		;cac0   ; no hay hueco
	ex de,hl			;cac2   ; la carga (0xCAD6)
	call precarga_una		;cac3   ; HL = la posicion
	pop hl			;cac6
	jr precarga_lista		;cac7   ; la siguiente
precarga_tipo:		; 0x81F0 = tipo (0 = 17, 1 = 1A, 2 = 1D, 3 = texto)
	ld a,e			;cac9   ; tipo
	ld (081f0h),a		;caca
	jr precarga_lista		;cacd
precarga_llena:		; no queda sitio: 0xDB7C = 5
	ld a,005h		;cacf   ; error 5 para el depurador
	ld (0db7ch),a		;cad1
	pop hl			;cad4
	ret			;cad5   ; HL de la pila
precarga_una:		; segun el tipo, por la tabla de 0xCADE
	push hl			;cad6   ; BC = posicion
	pop bc			;cad7
	ld a,(081f0h)		;cad8
	call 04158h		;cadb   ; -> f05 salta_tabla | salta por la tabla de detras (0xCADE)

; ----------------------------------------------------------------------
; DATOS saltos_CADE: tabla de saltos detras de la llamada de 0xCADB (4
;   palabras)
;   0xcade..0xcae6  (8 bytes)
DATA_saltos_CADE:
	defb 0e6h,0cah,015h,0cbh,043h,0cbh,071h,0cbh	; cade  ....C.q.

; ======================================================================
; CODIGO 0xcae6..0xcd60  (634 bytes)
; ======================================================================


precarga_17:		; una entrada del fichero 17: 0x204 bytes a lo libre
	push bc			;cae6
	pop hl			;cae7   ; HL = la posicion
	ld (ix+000h),001h		;cae8   ; entrada de la cache: 1, fichero, posicion, destino
	ld (ix+002h),l		;caec
	ld (ix+003h),h		;caef   ; +2/+3 = la posicion
	call banco3_a000		;caf2
	ld a,017h		;caf5   ; fichero 17 + disco
	call 044f8h		;caf7   ; -> f05 fichero_disco
	call bancos_45		;cafa
	ld (ix+001h),a		;cafd   ; +1 = el fichero
	ld de,(081f1h)		;cb00
	ld (ix+004h),e		;cb04
	ld (ix+005h),d		;cb07   ; +4/+5 = el destino (0x81F1)
	ld bc,00204h		;cb0a   ; 0x204 bytes (lee de mas: luego se mide)
	push de			;cb0d
	call lee_fichero_sin_timi		;cb0e
	pop hl			;cb11   ; HL = el destino
	jp precarga_mide		;cb12   ; a medir el largo
precarga_1a:		; una entrada del fichero 1A: 0x504 bytes
	push bc			;cb15
	pop hl			;cb16   ; HL = la posicion
	ld (ix+000h),001h		;cb17   ; entrada
	ld (ix+002h),l		;cb1b
	ld (ix+003h),h		;cb1e   ; +2/+3
	call banco3_a000		;cb21
	ld a,01ah		;cb24   ; fichero 1A + disco
	call 044f8h		;cb26   ; -> f05 fichero_disco
	call bancos_45		;cb29
	ld (ix+001h),a		;cb2c   ; +1 = el fichero
	ld de,(081f1h)		;cb2f
	ld (ix+004h),e		;cb33
	ld (ix+005h),d		;cb36   ; +4/+5 = el destino
	ld bc,00504h		;cb39   ; 0x504 bytes
	push de			;cb3c
	call lee_fichero_sin_timi		;cb3d
	pop hl			;cb40   ; HL = el destino
	jr precarga_mide		;cb41   ; a medir
precarga_1d:		; una entrada del fichero 1D: 0xA04 bytes
	push bc			;cb43
	pop hl			;cb44   ; HL = la posicion
	ld (ix+000h),001h		;cb45   ; entrada
	ld (ix+002h),l		;cb49
	ld (ix+003h),h		;cb4c   ; +2/+3
	call banco3_a000		;cb4f
	ld a,01dh		;cb52   ; fichero 1D + disco
	call 044f8h		;cb54   ; -> f05 fichero_disco
	call bancos_45		;cb57
	ld (ix+001h),a		;cb5a   ; +1 = el fichero
	ld de,(081f1h)		;cb5d
	ld (ix+004h),e		;cb61
	ld (ix+005h),d		;cb64   ; +4/+5 = el destino
	ld bc,00a04h		;cb67   ; 0xA04 bytes
	push de			;cb6a
	call lee_fichero_sin_timi		;cb6b
	pop hl			;cb6e   ; HL = el destino
	jr precarga_mide		;cb6f   ; a medir
precarga_texto:		; una pagina de texto: hasta 0xBE00
	push bc			;cb71
	pop hl			;cb72   ; HL = la posicion
	ld (ix+000h),001h		;cb73   ; entrada
	ld (ix+002h),l		;cb77
	ld (ix+003h),h		;cb7a   ; +2/+3
	call banco3_a000		;cb7d
	ld a,00eh		;cb80   ; fichero de texto 0x0E/0x11 + disco
	call 044eah		;cb82   ; -> f05 fichero_texto
	call bancos_45		;cb85
	ld (ix+001h),a		;cb88   ; +1 = el fichero
	ld de,(081f1h)		;cb8b
	ld (ix+004h),e		;cb8f
	ld (ix+005h),d		;cb92   ; +4/+5 = el destino
	ld hl,0be00h		;cb95   ; hasta 0xBE00
	and a			;cb98
	sbc hl,de		;cb99
	ld c,l			;cb9b   ; BC = 0xBE00 - el destino
	ld b,h			;cb9c
	ld l,(ix+002h)		;cb9d
	ld h,(ix+003h)		;cba0   ; HL = la posicion
	push de			;cba3
	call lee_fichero_sin_timi		;cba4
	pop hl			;cba7   ; HL = el destino
precarga_mide:		; el largo del registro: hasta la palabra 0xFFFF (incluida); y lo ocupado sube; si pasa de 0xBE00, error 5
	ld bc,00000h		;cba8   ; BC = 0
precarga_mide2:		; una palabra
	inc bc			;cbab   ; +2
	inc bc			;cbac
	ld a,(hl)			;cbad
	inc hl			;cbae
	and (hl)			;cbaf   ; A = bajo & alto
	inc hl			;cbb0
	inc a			;cbb1
	jr nz,precarga_mide2		;cbb2   ; no es 0xFFFF: otra
	ld (ix+006h),c		;cbb4   ; el largo en la entrada
	ld (ix+007h),b		;cbb7   ; +6/+7
	ld hl,(081f1h)		;cbba   ; 0x81F1 += largo
	add hl,bc			;cbbd
	ld (081f1h),hl		;cbbe   ; 0x81F1 = lo libre
	ld bc,0be00h		;cbc1
	and a			;cbc4
	sbc hl,bc		;cbc5
	ret c			;cbc7   ; cabe
	ld (ix+000h),000h		;cbc8   ; no cabe: la entrada fuera y error 5
	ld (ix+001h),000h		;cbcc   ; y su fichero
	ld a,005h		;cbd0
	jp error		;cbd2   ; error 5
cache_hueco:		; IX = la primera entrada libre de la cache (0x8000, 0x1F de 8 bytes); CF si la hay
	ld hl,08000h		;cbd5   ; 0x1F entradas
	ld de,00008h		;cbd8
	ld b,01fh		;cbdb   ; 0x1F entradas
cache_hueco2:		; una
	ld a,(hl)			;cbdd   ; libre?
	and a			;cbde
	jr z,cache_hueco3		;cbdf   ; libre: esta
	add hl,de			;cbe1
	djnz cache_hueco2		;cbe2   ; las 0x1F
	and a			;cbe4
	ret			;cbe5   ; CF = 0: ninguna
cache_hueco3:		; IX
	push hl			;cbe6   ; esta
	pop ix		;cbe7
	scf			;cbe9   ; IX
	ret			;cbea
cache_lee:		; lee todas las entradas de la cache (fichero, posicion, destino, cuantos)
	call bancos_45		;cbeb   ; bancos 4-5
	ld b,01fh		;cbee   ; 0x1F entradas
	ld ix,08000h		;cbf0
cache_lee2:		; una
	push bc			;cbf4
	ld a,(ix+000h)		;cbf5   ; vacia?
	and a			;cbf8
	jr z,cache_lee3		;cbf9   ; vacia: la siguiente
	ld a,(ix+001h)		;cbfb   ; A, HL, DE, BC de la entrada
	ld l,(ix+002h)		;cbfe
	ld h,(ix+003h)		;cc01
	ld e,(ix+004h)		;cc04
	ld d,(ix+005h)		;cc07
	ld c,(ix+006h)		;cc0a
	ld b,(ix+007h)		;cc0d
	call lee_fichero_sin_timi		;cc10   ; la lee otra vez
cache_lee3:		; la siguiente
	ld de,00008h		;cc13   ; +8
	add ix,de		;cc16   ; la siguiente
	pop bc			;cc18
	djnz cache_lee2		;cc19   ; las 0x1F
	jp bancos_normal		;cc1b

; ----------------------------------------------------------------------
; ===== VDP =====
; ----------------------------------------------------------------------
vram_a_ram:		; HL = VRAM / 2, DE = RAM, BC = bytes
	call vdp_espera		;cc1e
	call vram_lectura		;cc21   ; direccion de lectura
	call cuantos_bloques		;cc24   ; A = bloques, B = resto
vram_lee:		; BC bytes del VDP a (HL)
	ex af,af'			;cc27
	ld a,(00006h)		;cc28   ; puerto de datos
	ld c,a			;cc2b
	ex af,af'			;cc2c
vram_lee2:		; inir
	inir		;cc2d   ; 256 o C
	dec a			;cc2f
	jr nz,vram_lee2		;cc30   ; los bloques
	ex de,hl			;cc32   ; DE = la RAM
	ret			;cc33
cuantos_bloques:		; A = bloques de 256 y B = el resto (para inir/otir)
	ex de,hl			;cc34
	ld a,c			;cc35   ; C = 0: B bloques justos
	or a			;cc36
	ld a,b			;cc37
	ld b,c			;cc38
	ret z			;cc39   ; resto 0: A = B bloques
	inc a			;cc3a   ; si no: uno mas
	ret			;cc3b
ram_a_vram:		; HL = RAM, DE = VRAM / 2, BC = bytes (0xCC6E: la direccion se dobla)
	call vdp_espera		;cc3c
	ex de,hl			;cc3f   ; HL = la VRAM
	call vram_escritura		;cc40   ; direccion de escritura
	call cuantos_bloques		;cc43   ; A = bloques, B = resto
	ex af,af'			;cc46
	ld a,(00007h)		;cc47   ; puerto de datos
	ld c,a			;cc4a
	ex af,af'			;cc4b
ram_a_vram2:		; otir
	otir		;cc4c   ; bloques
	dec a			;cc4e
	jr nz,ram_a_vram2		;cc4f   ; los bloques
	ret			;cc51
rellena_vram:		; A = byte, HL = VRAM / 2, BC = bytes
	push de			;cc52
	push af			;cc53
	call vdp_espera		;cc54
	call vram_escritura		;cc57   ; direccion
	ld d,c			;cc5a   ; D = resto, B = bloques
	ld a,c			;cc5b
	or a			;cc5c
	jr z,rellena2		;cc5d   ; resto 0: B bloques justos
	inc b			;cc5f   ; si no: uno mas
rellena2:		; puerto
	ld a,(00007h)		;cc60   ; puerto de datos
	ld c,a			;cc63
	pop af			;cc64   ; A = el byte
rellena3:		; out
	out (c),a		;cc65   ; el byte
	dec d			;cc67
	jr nz,rellena3		;cc68   ; D veces...
	djnz rellena3		;cc6a   ; ...y B tandas
	pop de			;cc6c
	ret			;cc6d
vram_escritura:		; direccion de escritura del VDP desde HL * 2
	call vdp_espera		;cc6e
	push bc			;cc71
	ld a,(00007h)		;cc72   ; puerto de control
	inc a			;cc75
	ld c,a			;cc76   ; C = puerto de control
	ld a,h			;cc77   ; R14 = bits 14-16
	rlca			;cc78
	rlca			;cc79
	rlca			;cc7a
	and 007h		;cc7b
	di			;cc7d
	out (c),a		;cc7e
	ld a,08eh		;cc80   ; R14
	out (c),a		;cc82
	ld a,l			;cc84   ; bits 0-13 y escritura
	sla a		;cc85
	out (c),a		;cc87
	ld a,h			;cc89
	rl a		;cc8a
	and 03fh		;cc8c
	or 040h		;cc8e   ; bit 6 = escribir
	out (c),a		;cc90
	pop bc			;cc92
	ei			;cc93   ; EI
	ret			;cc94
vram_lectura:		; direccion de lectura del VDP desde HL * 2
	call vdp_espera		;cc95   ; espera
	push bc			;cc98
	ld a,(00007h)		;cc99
	inc a			;cc9c
	ld c,a			;cc9d   ; C = puerto de control
	ld a,h			;cc9e   ; R14
	rlca			;cc9f
	rlca			;cca0
	rlca			;cca1
	and 007h		;cca2
	di			;cca4
	out (c),a		;cca5
	ld a,08eh		;cca7   ; R14
	out (c),a		;cca9
	ld a,l			;ccab   ; bits 0-13
	sla a		;ccac
	out (c),a		;ccae
	ld a,h			;ccb0
	rl a		;ccb1
	and 03fh		;ccb3   ; bits 8-13 (bit 6 a 0: leer)
	out (c),a		;ccb5
	pop bc			;ccb7
	ei			;ccb8   ; EI
	ret			;ccb9
copia_ventana:		; el recuadro de IX (+2 Y, +3 X, +4 alto, +5 ancho) sube 10 lineas: copia desde 10 lineas mas abajo (pagina 0)
	ld e,(ix+002h)		;ccba   ; DE = destino: Y (+2), X (+3)
	ld a,e			;ccbd
	add a,00ah		;ccbe
	ld l,a			;ccc0   ; L = Y + 10: el origen
	ld h,(ix+003h)		;ccc1
	ld d,h			;ccc4   ; la misma X
	ld b,(ix+005h)		;ccc5   ; tamano
	ld c,(ix+004h)		;ccc8   ; B = ancho, C = alto
	xor a			;cccb   ; A = 0: pagina 0 a pagina 0
	jp vdp_copia		;cccc
pantalla_negra:		; pantalla apagada, todo de color 0x88, R23 = 0 y encendida
	call pantalla_no		;cccf   ; apagada
	ld a,088h		;ccd2   ; rectangulo de 0x88
	ld hl,00000h		;ccd4
	ld bc,000ech		;ccd7   ; B = 0: la linea entera; C = 0xEC lineas
	ld d,000h		;ccda   ; pagina 0
	call vdp_rellena		;ccdc
	call vdp_espera		;ccdf   ; espera al VDP
	ld b,000h		;cce2   ; R23 = 0
	ld c,017h		;cce4   ; R23 (el desplazamiento vertical)
	call 00047h		;cce6   ; BIOS WRTVDP - Writes data in the VDP-register
pantalla_si:		; R1 bit 6 a 1 y sprites encendidos (R8)
	ld a,(0f3e0h)		;cce9   ; R1 bit 6
	or 040h		;ccec
	ld b,a			;ccee   ; B = R1 con el bit 6
	ld c,001h		;ccef
	call 00047h		;ccf1   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0ffe7h)		;ccf4   ; R8 bit 1 a 0
	and 0fdh		;ccf7   ; sin el bit 1: sprites
	ld b,a			;ccf9
	ld c,008h		;ccfa
	jp 00047h		;ccfc   ; BIOS WRTVDP - Writes data in the VDP-register
pantalla_no:		; R1 bit 6 a 0 y sprites apagados
	ld a,(0f3e0h)		;ccff   ; R1 bit 6 a 0
	and 0bfh		;cd02   ; sin el bit 6: pantalla apagada
	ld b,a			;cd04
	ld c,001h		;cd05
	call 00047h		;cd07   ; BIOS WRTVDP - Writes data in the VDP-register
sprites_fuera:		; R8 bit 1 = 1
	ld a,(0ffe7h)		;cd0a   ; R8
	or 002h		;cd0d   ; bit 1: sin sprites
	ld b,a			;cd0f
	ld c,008h		;cd10
	jp 00047h		;cd12   ; BIOS WRTVDP - Writes data in the VDP-register
color_y_vram:		; el color A = DE (0xCD37) y su copia en la VRAM 0xF700 + A
	push bc			;cd15   ; el registro de paleta
	push hl			;cd16
	call color_vdp		;cd17
	dec c			;cd1a   ; C = el puerto de control
	ld hl,07b80h		;cd1b   ; 0x7B80 * 2 + color
	ld a,b			;cd1e
	add a,l			;cd1f
	ld l,a			;cd20   ; L = 0x80 + color
	call vram_escritura		;cd21
	dec c			;cd24   ; C = puerto de datos
	out (c),d		;cd25   ; los dos bytes
	nop			;cd27
	out (c),e		;cd28
	pop hl			;cd2a
	pop bc			;cd2b
	ei			;cd2c   ; EI
	ret			;cd2d
color_pon_vdp:		; solo el registro de paleta
	push bc			;cd2e
	push hl			;cd2f
	call color_vdp		;cd30   ; 0xCD37
	pop hl			;cd33
	pop bc			;cd34
	ei			;cd35   ; EI
	ret			;cd36
color_vdp:		; R16 = A y los dos bytes DE al puerto de la paleta
	ld b,a			;cd37   ; puerto de control
	ld a,(00007h)		;cd38
	inc a			;cd3b
	ld c,a			;cd3c
	di			;cd3d
	out (c),b		;cd3e
	ld a,090h		;cd40
	out (c),a		;cd42   ; R16 = el color
	inc c			;cd44   ; puerto de la paleta
	out (c),d		;cd45
	push af			;cd47
	pop af			;cd48
	out (c),e		;cd49   ; el segundo
	ret			;cd4b
paleta:		; los 16 colores de 0xCD60 (0xCD15 escribe cada uno)
	ld hl,0cd60h		;cd4c   ; 16 colores desde el 0
	ld b,010h		;cd4f
	ld a,000h		;cd51   ; desde el 0
paleta_color:		; uno
	ld d,(hl)			;cd53   ; DE
	inc hl			;cd54
	ld e,(hl)			;cd55
	inc hl			;cd56
	push af			;cd57
	call color_y_vram		;cd58
	pop af			;cd5b
	inc a			;cd5c   ; el siguiente
	djnz paleta_color		;cd5d   ; los 16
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


paleta_lista:		; lista de (numero, dos bytes) hasta 0xFF
	ld a,(hl)			;cd80   ; numero
	inc hl			;cd81
	inc a			;cd82
	ret z			;cd83   ; 0xFF: fin
	dec a			;cd84
	ld d,(hl)			;cd85   ; color
	inc hl			;cd86
	ld e,(hl)			;cd87
	inc hl			;cd88
	call color_y_vram		;cd89   ; lo pone
	jr paleta_lista		;cd8c   ; el siguiente
vdp_espera:		; espera a que acabe la orden del VDP (registro de estado 2, bit 0)
	ld a,002h		;cd8e   ; S#2
	call vdp_estado		;cd90
	rra			;cd93   ; bit 0: CE
	jr c,vdp_espera		;cd94
	ret			;cd96
vdp_estado:		; lee el registro de estado A del VDP
	push bc			;cd97
	push hl			;cd98
	ld hl,(00006h)		;cd99   ; puertos
	inc h			;cd9c
	inc l			;cd9d
	ld c,h			;cd9e   ; C = puerto de control, L = puerto de estado
	di			;cd9f
	out (c),a		;cda0
	ld a,08fh		;cda2   ; R15 = A
	out (c),a		;cda4
	ld c,l			;cda6
	in a,(c)		;cda7   ; lee
	push af			;cda9
	xor a			;cdaa   ; R15 = 0
	ld c,h			;cdab
	out (c),a		;cdac   ; R15 = 0
	ld a,08fh		;cdae
	out (c),a		;cdb0
	pop af			;cdb2
	pop hl			;cdb3
	pop bc			;cdb4
	ei			;cdb5   ; EI
	ret			;cdb6
vdp_rellena:		; orden del VDP desde R36 (rectangulo de un color)
	ex af,af'			;cdb7   ; A' = color
	call vdp_espera		;cdb8
	push bc			;cdbb
	ld a,(00007h)		;cdbc   ; R17 = 36 con incremento
	inc a			;cdbf
vdp_rellena2:		; C = puerto de control
	ld c,a			;cdc0   ; R36 en adelante
	ld a,024h		;cdc1
	di			;cdc3
	out (c),a		;cdc4
	ld a,091h		;cdc6
	out (c),a		;cdc8   ; R17 = 36 con incremento
	inc c			;cdca
	inc c			;cdcb   ; C = el puerto de los registros indirectos (0x9B)
	xor a			;cdcc   ; DX (en parejas de pixeles) y DY
	sla h		;cdcd
	rla			;cdcf
	out (c),h		;cdd0
	out (c),a		;cdd2   ; DX alto
	out (c),l		;cdd4   ; DY bajo
	out (c),d		;cdd6   ; DY alto (la pagina)
	pop hl			;cdd8   ; NX y NY
	xor a			;cdd9
	sla h		;cdda
	rla			;cddc
	out (c),h		;cddd
	out (c),a		;cddf   ; NX alto
	xor a			;cde1
	out (c),l		;cde2   ; NY bajo
	cp l			;cde4
	jr nz,vdp_rellena3		;cde5   ; distinto de 0
	inc a			;cde7   ; 0: 256 lineas
vdp_rellena3:		; NY alto
	out (c),a		;cde8   ; NY
	ex af,af'			;cdea   ; el color
	out (c),a		;cdeb
	xor a			;cded
	out (c),a		;cdee   ; R45 = 0
	ld a,0c0h		;cdf0   ; HMMV
	out (c),a		;cdf2
	ei			;cdf4   ; EI
	ret			;cdf5
vdp_copia:		; orden del VDP desde R32 (copia de un rectangulo)
	ex af,af'			;cdf6   ; A' = direccion y pagina
	call vdp_espera		;cdf7
	push bc			;cdfa
	ld a,(00007h)		;cdfb   ; R17 = 32
	inc a			;cdfe
vdp_copia_c:		; C = puerto
	ld c,a			;cdff   ; R32
	ld a,020h		;ce00
	di			;ce02
	out (c),a		;ce03
	ld a,091h		;ce05
	out (c),a		;ce07   ; R17 = 32 con incremento
	inc c			;ce09
	inc c			;ce0a   ; puerto 0x9B
	xor a			;ce0b   ; SX, SY y la pagina de origen
	sla h		;ce0c
	rla			;ce0e
	out (c),h		;ce0f
	out (c),a		;ce11   ; SX alto
	out (c),l		;ce13   ; SY bajo
	ex af,af'			;ce15
	ld b,a			;ce16
	and 001h		;ce17
	out (c),a		;ce19   ; SY alto = A' bit 0: la pagina de origen
	xor a			;ce1b   ; DX, DY y la de destino
	sla d		;ce1c
	rla			;ce1e
	out (c),d		;ce1f
	out (c),a		;ce21   ; DX alto
	out (c),e		;ce23   ; DY bajo
	ld a,b			;ce25
	rra			;ce26
	and 001h		;ce27
	out (c),a		;ce29   ; DY alto = A' bit 1: la de destino
	pop hl			;ce2b   ; NX, NY
	xor a			;ce2c
	sla h		;ce2d
	rla			;ce2f
	out (c),h		;ce30
	out (c),a		;ce32   ; NX alto
	out (c),l		;ce34   ; NY bajo
	xor a			;ce36
	out (c),a		;ce37
	out (c),a		;ce39   ; NY alto 0 y el color 0
	ld a,b			;ce3b   ; DIX/DIY
	and 03ch		;ce3c
	out (c),a		;ce3e   ; A' bits 2-5: R45
	ld a,0d0h		;ce40   ; HMMM
	out (c),a		;ce42
	ei			;ce44   ; EI
	ret			;ce45
vdp_cpu:		; orden del VDP desde R36 con los bytes de (HL) (de la CPU a la VRAM)
	ex af,af'			;ce46   ; A' = la pagina / operacion
	call vdp_espera		;ce47   ; espera
	push bc			;ce4a
	ld a,(00007h)		;ce4b
	inc a			;ce4e
	ld c,a			;ce4f   ; C = puerto de control
	ld a,024h		;ce50   ; R36
	di			;ce52
	out (c),a		;ce53
	ld a,091h		;ce55
	out (c),a		;ce57   ; R17 = 36 con incremento
	inc c			;ce59
	inc c			;ce5a   ; puerto 0x9B
	xor a			;ce5b   ; DX, DY
	sla d		;ce5c
	rla			;ce5e
	out (c),d		;ce5f
	out (c),a		;ce61   ; DX alto
	out (c),e		;ce63   ; DY bajo
	ex af,af'			;ce65
	out (c),a		;ce66   ; DY alto
	pop de			;ce68   ; DE = el tamano (era BC)
	xor a			;ce69
	sla d		;ce6a
	rla			;ce6c
	out (c),d		;ce6d
	out (c),a		;ce6f   ; NX alto
	out (c),e		;ce71   ; NY bajo
	out (c),a		;ce73
	ld a,(hl)			;ce75   ; el primer byte
	inc hl			;ce76
	out (c),a		;ce77
	xor a			;ce79
	out (c),a		;ce7a
	ld a,0f0h		;ce7c   ; HMMC
	out (c),a		;ce7e
	dec c			;ce80
	dec c			;ce81
	ld a,0ach		;ce82   ; R44 (sin incremento)
	out (c),a		;ce84
	ld a,091h		;ce86
	out (c),a		;ce88
	inc c			;ce8a
	inc c			;ce8b
L_CE8C:
	ld a,002h		;ce8c   ; S#2: TR para el byte siguiente
	call vdp_estado		;ce8e
	rra			;ce91
	jr nc,L_CE9E		;ce92
	add a,a			;ce94
	add a,a			;ce95
	jr nc,L_CE8C		;ce96
	ld a,(hl)			;ce98   ; un byte mas
	inc hl			;ce99
	out (c),a		;ce9a
	jr L_CE8C		;ce9c
L_CE9E:
	ei			;ce9e
	ret			;ce9f
vdp_copia2:		; orden del VDP desde R32 (otra variante)
	ex af,af'			;cea0
	call vdp_espera		;cea1   ; espera
	push bc			;cea4   ; C = puerto de control
	ld a,(00007h)		;cea5
	inc a			;cea8
	ld c,a			;cea9
	ld a,020h		;ceaa   ; R32
	di			;ceac
	out (c),a		;cead
	ld a,091h		;ceaf
	out (c),a		;ceb1
	inc c			;ceb3
	inc c			;ceb4
	ex af,af'			;ceb5   ; SX con su bit 8 en A
	ld b,a			;ceb6
	rla			;ceb7
	rla			;ceb8
	rl h		;ceb9
	ld a,000h		;cebb
	rla			;cebd
	out (c),h		;cebe
	out (c),a		;cec0
	out (c),l		;cec2
	ld a,b			;cec4   ; el bit 8 de SX y la pagina (bit 5 del modo)
	rra			;cec5
	rra			;cec6
	rra			;cec7
	rra			;cec8
	rra			;cec9
	and 001h		;ceca
	out (c),a		;cecc
	ld a,b			;cece   ; DX
	rla			;cecf
	rla			;ced0
	rl d		;ced1
	ld a,000h		;ced3   ; el bit 8 de DX
	rla			;ced5
	out (c),d		;ced6
	out (c),a		;ced8
	out (c),e		;ceda
	ld a,b			;cedc   ; la pagina de destino (bit 4 del modo)
	rra			;cedd
	rra			;cede
	rra			;cedf
	rra			;cee0
	and 001h		;cee1
	out (c),a		;cee3
	pop hl			;cee5   ; NX, NY
	xor a			;cee6
	sla h		;cee7
	rla			;cee9
	out (c),h		;ceea
	out (c),a		;ceec
	xor a			;ceee
	out (c),l		;ceef
	cp l			;cef1
	jr nz,vdp_copia2b		;cef2
	inc a			;cef4
vdp_copia2b:		; NY alto
	out (c),a		;cef5   ; NY
	out (c),a		;cef7
	out (c),a		;cef9
	ld a,b			;cefb   ; LMMM con la operacion de A
	and 00fh		;cefc
	or 090h		;cefe
	out (c),a		;cf00
	ei			;cf02
	ret			;cf03
tiras:		; B dibujos de 1 bit de (HL) en la VRAM DE (0xCF56) de 8 en 8
	call dibujo_pinta		;cf04   ; uno
	call L_D00A		;cf07
	djnz tiras		;cf0a
	ret			;cf0c
L_CF0D:
	push bc			;cf0d   ; guarda
	push de			;cf0e
	push hl			;cf0f
	push de			;cf10
	call a_colores		;cf11   ; a colores (0xCF2B)
	pop de			;cf14
	ld hl,0d500h		;cf15   ; 0x10 x 8 a la VRAM (HMMC)
	ld bc,01008h		;cf18
	ld a,001h		;cf1b
	call vdp_cpu		;cf1d
	call vdp_espera		;cf20
	pop hl			;cf23
	ld bc,00010h		;cf24   ; 16 bytes mas
	add hl,bc			;cf27
	pop de			;cf28
	pop bc			;cf29
	ret			;cf2a
a_colores:		; 16 bytes de 1 bit -> 0xD500 (4 bits por pixel): bit 1 = color C, bit 0 = 8
	ld b,010h		;cf2b   ; 16 filas
	ld de,0d500h		;cf2d
a_colores2:		; una fila: 8 pixeles
	push bc			;cf30
	push hl			;cf31
	ex de,hl			;cf32
	ld a,(de)			;cf33   ; el byte
	ld d,a			;cf34
	ld b,004h		;cf35
a_colores3:		; dos pixeles por byte
	ld a,c			;cf37   ; izquierda
	rl d		;cf38
	jr c,a_colores4		;cf3a
	ld a,008h		;cf3c
a_colores4:		; rld
	rld		;cf3e   ; al nibble
	ld a,c			;cf40
	rl d		;cf41
	jr c,a_colores5		;cf43
	ld a,008h		;cf45
a_colores5:		; derecha
	rld		;cf47   ; al nibble
	inc hl			;cf49
	djnz a_colores3		;cf4a
	ex de,hl			;cf4c
	pop hl			;cf4d
	inc hl			;cf4e
	pop bc			;cf4f
	djnz a_colores2		;cf50
	ret			;cf52
letra_pinta:		; 0xFAF6 = 0: la pagina 0
	xor a			;cf53   ; pagina 0
	jr dibujo_pinta2		;cf54
dibujo_pinta:		; 0xFAF6 = 1: la pagina 1 (+0x8000)
	ld a,001h		;cf56   ; pagina 1
dibujo_pinta2:		; los 16 bytes a colores y 8 filas de 8 bytes a la VRAM (D, E = columna, fila)
	ld (0faf6h),a		;cf58   ; la pagina
	push bc			;cf5b
	push de			;cf5c
	push hl			;cf5d
	push de			;cf5e
	call a_colores		;cf5f   ; a colores
	pop de			;cf62
	ld b,d			;cf63   ; VRAM = fila * 0x80 + columna / 2
	ld d,e			;cf64
	ld e,b			;cf65
	srl d		;cf66
	rr e		;cf68
	ld a,(0faf6h)		;cf6a
	and a			;cf6d
	jr z,dibujo_pinta3		;cf6e
	ld a,080h		;cf70
dibujo_pinta3:		; + la pagina
	add a,d			;cf72   ; D
	ld d,a			;cf73
	ld hl,0d500h		;cf74   ; 8 filas
	ld b,008h		;cf77
dibujo_fila:		; una fila de 8 bytes
	push bc			;cf79
	ld bc,00008h		;cf7a   ; 8 bytes
	call ram_a_vram		;cf7d   ; 8 bytes a la VRAM
	ex de,hl			;cf80
	ld bc,00080h		;cf81   ; la fila siguiente (0x80 bytes)
	add hl,bc			;cf84
	ex de,hl			;cf85
	pop bc			;cf86
	djnz dibujo_fila		;cf87
	pop hl			;cf89
	ld bc,00010h		;cf8a
	add hl,bc			;cf8d
	pop de			;cf8e
	pop bc			;cf8f
	ret			;cf90
letra_ix:		; la letra HL (al reves) con el color de IX+0x12
	push de			;cf91
	call cambia_hl		;cf92   ; H y L cambiados
	ex de,hl			;cf95
	pop hl			;cf96
	ld c,(ix+012h)		;cf97
	jp letra_kanji		;cf9a
texto_pinta:		; A = color: lista de (fila, columna) y letras Shift-JIS hasta 0xFF; 0xFE = nueva posicion
	ld (0db7bh),a		;cf9d   ; el color
	ld c,0ffh		;cfa0
texto_pos:		; la posicion
	ld d,(hl)			;cfa2   ; D, E
	inc hl			;cfa3
	ld e,(hl)			;cfa4
	inc hl			;cfa5
texto_letra:		; 0xFF: fin; 0xFE: posicion nueva
	ld a,(hl)			;cfa6   ; el byte
	inc hl			;cfa7
	ld b,a			;cfa8
	inc b			;cfa9
	jr z,texto_ff		;cfaa
	inc b			;cfac
	jr z,texto_fe		;cfad
texto_letra2:		; la letra y 8 pixeles a la derecha
	push hl			;cfaf   ; primer byte
	and c			;cfb0
	ld b,a			;cfb1
	ld a,(hl)			;cfb2
	and c			;cfb3
	ld h,a			;cfb4
	ld l,b			;cfb5
	push bc			;cfb6
	ld a,(0db7bh)		;cfb7
	ld c,a			;cfba
	call letra_kanji		;cfbb   ; pintada
	pop bc			;cfbe
	pop hl			;cfbf
	inc hl			;cfc0
	ld a,d			;cfc1   ; 8 a la derecha
	add a,008h		;cfc2
	ld d,a			;cfc4
	jr texto_letra		;cfc5
texto_ff:		; 0xFF: el siguiente 0xFF acaba
	ld b,(hl)			;cfc7   ; 0xFF 0xFF?
	inc b			;cfc8
	ret z			;cfc9
	jr texto_letra2		;cfca
texto_fe:		; 0xFE: 0xFE 0xFF = posicion nueva
	ld b,(hl)			;cfcc   ; 0xFE 0xFF?
	inc hl			;cfcd
	inc b			;cfce
	jr z,texto_pos		;cfcf
	dec hl			;cfd1
	jr texto_letra2		;cfd2
L_CFD4:
	push bc			;cfd4
	push hl			;cfd5
	push de			;cfd6
	call casilla_xy		;cfd7   ; la casilla A
	ld bc,00808h		;cfda   ; 8x8, operacion 1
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
	call casilla_xy		;cfe9   ; la casilla A
	ld bc,00808h		;cfec   ; 8x8, operacion 3
	ld a,003h		;cfef
	call vdp_copia		;cff1
	pop de			;cff4
	pop hl			;cff5
	pop bc			;cff6
	ret			;cff7
casilla_xy:		; A = casilla: H = columna * 8 (bits 0-4), L = fila * 8 (bits 5-7) de la pagina de dibujos
	ld b,a			;cff8   ; columna
	and 01fh		;cff9
	add a,a			;cffb
	add a,a			;cffc
	add a,a			;cffd
	ld h,a			;cffe
	ld a,b			;cfff   ; fila
	and 0e0h		;d000
	rrca			;d002
	rrca			;d003
	ld l,a			;d004
	ret			;d005
cambia_hl:		; H y L cambiados
	ld a,l			;d006   ; cambia
	ld l,h			;d007
	ld h,a			;d008
	ret			;d009
L_D00A:
	ld a,d			;d00a   ; 8 a la derecha
	add a,008h		;d00b
	ld d,a			;d00d
	ret nz			;d00e
	ld a,e			;d00f   ; y al pasar de 0xFF, 8 abajo
	add a,008h		;d010
	ld e,a			;d012
	ret			;d013
rejilla:		; A y B automodifican 0xD03F y 0xD01F; 0x65C1 y rellena una rejilla de 0x10 con bytes al azar de 0xD0C2 (o a 0)
	ld (0d03fh),a		;d014   ; automodifica el ld a de 0xD03E
	ld a,b			;d017
	ld (0d01fh),a		;d018
	call 065c1h		;d01b   ; -> f05 sprites_lee | 0x65C1
	ld a,000h		;d01e   ; (automodificado) * 7: la entrada de 0xD0B4
	ld c,a			;d020
	add a,a			;d021
	ld b,a			;d022
	add a,a			;d023
	add a,b			;d024
	add a,c			;d025
	ld hl,0d0b4h		;d026
	call 04173h		;d029   ; -> f05 suma_hl_a
	call 041d6h		;d02c   ; -> f05 lee_dos
	ld a,(hl)			;d02f   ; tres bytes a los ld de 0xD04E, 0xD062 y 0xD094
	inc hl			;d030
	ld (0d04fh),a		;d031
	ld a,(hl)			;d034
	ld (0d063h),a		;d035
	inc hl			;d038
	ld a,(hl)			;d039
	ld (0d095h),a		;d03a
	ex de,hl			;d03d
	ld a,000h		;d03e   ; (automodificado): 0 = borrar
	and a			;d040
	jr z,rejilla_borra		;d041
	xor a			;d043   ; 0xD0DA = 0
	ld (0d0dah),a		;d044
	dec b			;d047
	dec b			;d048
rejilla_col:		; una columna: el borde de arriba, el medio al azar y el de abajo
	push bc			;d049
	push hl			;d04a
	call azar_d0c2		;d04b   ; al azar
	and 000h		;d04e
	ld (hl),a			;d050
	ld de,00010h		;d051   ; 0x10 mas abajo
	add hl,de			;d054
rejilla_medio:		; al azar
	call azar_d0c2		;d055   ; el byte
	ld (hl),a			;d058
	ld de,00010h		;d059
	add hl,de			;d05c
	djnz rejilla_medio		;d05d
	call azar_d0c2		;d05f
	and 000h		;d062
	ld (hl),a			;d064
	pop hl			;d065
	call rejilla_sig		;d066
	pop bc			;d069
	dec c			;d06a
	jr nz,rejilla_col		;d06b
	call rejilla_fin		;d06d   ; 0xD0CA
	jp 065a5h		;d070   ; -> f05 sprites_a_vram
rejilla_borra:		; todo a 0 y 0xD0D9
	xor a			;d073   ; 0xD0CB = 0
	ld (0d0cbh),a		;d074
rejilla_borra2:		; una columna
	push bc			;d077
	push hl			;d078
	xor a			;d079   ; 0
rejilla_borra3:		; un byte
	ld (hl),a			;d07a   ; (HL) = 0
	ld de,00010h		;d07b   ; 0x10 mas abajo
	add hl,de			;d07e
	djnz rejilla_borra3		;d07f
	pop hl			;d081
	call rejilla_sig		;d082
	pop bc			;d085
	dec c			;d086
	jr nz,rejilla_borra2		;d087
	call rejilla_fin2		;d089
	ld (ix+000h),030h		;d08c   ; IX+0 = 0x30 y 0x65A5
	jp 065a5h		;d090   ; -> f05 sprites_a_vram
rejilla_sig:		; la siguiente columna; cada 0x10, la fila de 0x100 siguiente
	inc hl			;d093
	ld a,000h		;d094   ; (automodificado) cuenta
	dec a			;d096
	ld (0d095h),a		;d097
	ret nz			;d09a
	ld de,000f0h		;d09b   ; 0xF0 mas
	add hl,de			;d09e
	ld a,010h		;d09f
	ld (0d095h),a		;d0a1
	ret			;d0a4
azar_d0c2:		; un byte al azar de los 8 de 0xD0C2
	push hl			;d0a5
	call 04110h		;d0a6   ; -> f05 azar | 0x4110: al azar
	and 007h		;d0a9
	ld hl,0d0c2h		;d0ab
	call 04173h		;d0ae   ; -> f05 suma_hl_a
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


rejilla_fin:		; una vez (0xD0CB): 0x66B7 con 0x0F
	ld a,000h		;d0ca   ; automodificado
	and a			;d0cc
	ret nz			;d0cd
	ld a,00fh		;d0ce
	call 066b7h		;d0d0   ; -> f05 sprites_color
	ld a,001h		;d0d3
	ld (0d0cbh),a		;d0d5
	ret			;d0d8
rejilla_fin2:		; una vez (0xD0DA): 0x66B7 con 8
	ld a,000h		;d0d9   ; automodificado
	and a			;d0db
	ret nz			;d0dc
	ld a,008h		;d0dd
	call 066b7h		;d0df   ; -> f05 sprites_color
	ld a,001h		;d0e2
	ld (0d0dah),a		;d0e4
	ret			;d0e7
pantalla_paleta:		; pantalla negra con la paleta del cargador
	call pantalla_no		;d0e8   ; apagada
	call paleta		;d0eb   ; la paleta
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


transicion:		; un paso de la transicion: posiciones por 4 y 8, la primera vez se prepara (0xD192), y 0x43A3/0x42FA/0x4341 con el VDP
	push bc			;d13f   ; A = tipo
	ld b,a			;d140
	ld a,e			;d141   ; por 8 y por 4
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
	bit 1,b		;d153   ; bit 1: C por 4
	jr z,transicion2		;d155
	ld a,c			;d157
	add a,a			;d158
	add a,a			;d159
	ld c,a			;d15a
transicion2:		; si no estaba en marcha, se prepara
	ld a,(0b584h)		;d15b   ; 0xB584
	and a			;d15e
	call z,transicion_prepara		;d15f
	pop bc			;d162
	ld l,b			;d163
	push hl			;d164   ; las tres partes
	call transicion_c		;d165
	call transicion_a		;d168
	pop hl			;d16b
	call transicion_b		;d16c
	call transicion_copia		;d16f
	ld a,(0b58bh)		;d172   ; bit 0 del tipo: +4 o -4
	ld hl,0b58ah		;d175
	bit 0,a		;d178
	jr z,transicion_menos		;d17a
	inc (hl)			;d17c
	inc (hl)			;d17d
	inc (hl)			;d17e
	inc (hl)			;d17f
	jr transicion_paso		;d180
transicion_menos:		; -4
	dec (hl)			;d182   ; -4
	dec (hl)			;d183
	dec (hl)			;d184
	dec (hl)			;d185
transicion_paso:		; un paso menos; al acabar, CF
	or a			;d186   ; 0xB592
	ld hl,0b592h		;d187   ; 0xB592: pasos que quedan
	dec (hl)			;d18a
	ret nz			;d18b
	xor a			;d18c
	ld (0b584h),a		;d18d
	scf			;d190
	ret			;d191
transicion_prepara:		; guarda el tipo, la posicion, los pasos (L') y DE/HL en 0xB58A-0xB593
	ld a,b			;d192   ; tipo
	ld (0b58bh),a		;d193
	bit 0,a		;d196
	jr z,transicion_prepara2		;d198
	xor a			;d19a
	jr transicion_prepara3		;d19b
transicion_prepara2:		; C - 4
	ld a,c			;d19d   ; C - 4
	dec a			;d19e
	dec a			;d19f
	dec a			;d1a0
	dec a			;d1a1
transicion_prepara3:		; los datos
	ld (0b58ah),a		;d1a2   ; 0xB58A
	exx			;d1a5   ; L': los pasos
	ld a,l			;d1a6
	exx			;d1a7
	ld (0b593h),a		;d1a8
	ld (0b592h),a		;d1ab
	ld (0b58ch),de		;d1ae   ; las posiciones
	ld (0b58eh),hl		;d1b2
	ld a,001h		;d1b5   ; en marcha
	ld (0b584h),a		;d1b7
	ret			;d1ba
transicion_a:		; 0x42FA
	ld hl,(0b58eh)		;d1bb   ; 0x42FA
	ld a,(0b58bh)		;d1be
	ld bc,(0b58ch)		;d1c1
	jp 042fah		;d1c5   ; -> f05 transicion_a_paso
transicion_b:		; 0x4341
	ld a,(0b58bh)		;d1c8   ; 0x4341
	ld de,(0b58eh)		;d1cb
	ld bc,(0b58ch)		;d1cf
	jp 04341h		;d1d3   ; -> f05 transicion_b_paso
transicion_c:		; 0x43A3
	ld a,(0b58bh)		;d1d6   ; 0x43A3
	ld de,(0b58eh)		;d1d9
	ld bc,(0b58ch)		;d1dd
	jp 043a3h		;d1e1   ; -> f05 transicion_c_paso
transicion_copia:		; copia del VDP con los datos de 0xD200
	ld hl,(0d200h)		;d1e4   ; SX/SY, DX/DY, NX/NY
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
	ld hl,0da00h		;d1f5   ; 0xDA00 a 0
	ld de,0da01h		;d1f8
	ld bc,001ffh		;d1fb
	ld (hl),000h		;d1fe
	ldir		;d200
	ld hl,0fd9fh		;d202   ; los 5 bytes de H.TIMI (el de la disquetera) a 0xDB09
	ld de,0db09h		;d205
	ld bc,00005h		;d208
	ldir		;d20b
	ld a,0c9h		;d20d   ; H.TIMI y H.STKE = ret
	ld (0fd9fh),a		;d20f
	ld (0fd9ah),a		;d212
	ld hl,0c4d6h		;d215   ; DISKVE
	ld (0f323h),hl		;d218
	ld hl,00000h		;d21b   ; 0xF87F = 0
	ld (0f87fh),hl		;d21e
	ld a,(0fcc1h)		;d221   ; el slot de la BIOS (0xFCC1)
	ld (0db0eh),a		;d224
	call busca_cartucho		;d227   ; los slots del cartucho
	ld a,(0db02h)		;d22a   ; el cartucho en las paginas 1 y 2
	ld hl,04000h		;d22d
	call 00024h		;d230   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,(0db03h)		;d233
	ld hl,08000h		;d236
	call 00024h		;d239   ; BIOS ENASLT - Switches to specified slot and page definitively
	call registros_banco		;d23c   ; banco 0 y 1 en la pagina 2
	xor a			;d23f
	call bancos_p2		;d240
	call ram_escribible		;d243
	ld a,005h		;d246   ; el motor: 0x2000 al banco 0
	ld bc,02000h		;d248
	ld hl,00000h		;d24b
	ld de,08000h		;d24e
	call lee_fichero		;d251
	call registros_banco		;d254   ; banco 1
	ld a,001h		;d257
	call bancos_p2		;d259
	call ram_escribible		;d25c
	ld a,005h		;d25f   ; los otros 0x2000
	ld bc,02000h		;d261
	ld hl,02000h		;d264
	ld de,08000h		;d267
	call lee_fichero		;d26a
	call registros_banco		;d26d   ; bancos 0-1 en la pagina 1 y 6-7 en la 2
	call bancos_01_p1		;d270
	ld a,006h		;d273
	call bancos_p2		;d275
	call ram_escribible		;d278
	ld a,00dh		;d27b   ; el controlador de sonido
	ld bc,01e00h		;d27d
	ld hl,00000h		;d280
	ld de,08000h		;d283
	call lee_fichero		;d286
	ld a,042h		;d289   ; y sus datos (fichero 42)
	ld bc,00400h		;d28b
	ld hl,00000h		;d28e
	ld de,0a120h		;d291
	call lee_fichero		;d294
	ld hl,09dd8h		;d297   ; 0x9DD8-0xA11F a 0
	ld de,09dd9h		;d29a
	ld bc,00347h		;d29d
	ld (hl),000h		;d2a0
	ldir		;d2a2
	call registros_banco		;d2a4   ; bancos 4-5: 0x8000-0x81EF a 0 (la cache)
	call bancos_01_p1		;d2a7
	ld a,004h		;d2aa
	call bancos_p2		;d2ac
	call ram_escribible		;d2af
	ld hl,08000h		;d2b2
	ld de,08001h		;d2b5
	ld bc,001efh		;d2b8
	ld (hl),000h		;d2bb
	ldir		;d2bd
	call registros_banco		;d2bf   ; banco 2
	call bancos_01_p1		;d2c2
	ld a,002h		;d2c5
	call bancos_p2		;d2c7
	call ram_escribible		;d2ca
	ld a,046h		;d2cd   ; fichero 46
	ld bc,00400h		;d2cf
	ld hl,00000h		;d2d2
	ld de,08000h		;d2d5
	call lee_fichero		;d2d8
	call sonido_y_pantalla		;d2db   ; el sonido y la pantalla
	call 08000h		;d2de   ; -> f46 f46_entrada | las tres entradas de f46
	call 08164h		;d2e1   ; -> f46 f46_8164
	call 080b8h		;d2e4   ; -> f46 f46_80B8
	xor a			;d2e7   ; 0x8000-0x8FFF y 0xA000-0xBFFC a 0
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
	call int_en_ram		;d300   ; la interrupcion en 0x0038 de la RAM
	di			;d303   ; H.TIMI = jp 0xC007
	ld a,0c3h		;d304
	ld (0fd9ah),a		;d306
	ld hl,0c007h		;d309
	ld (0fd9bh),hl		;d30c
	xor a			;d30f   ; 0xF3DB = 0 (sin clic de teclas)
	ld (0f3dbh),a		;d310
	ret			;d313
sonido_y_pantalla:		; 0x8229 del controlador, la VRAM a 0, SCREEN 7, colores y los registros de 0xD363
	call registros_banco		;d314   ; bancos 6-7
	ld a,006h		;d317
	call bancos_p2		;d319
	call ram_escribible		;d31c
	call 08229h		;d31f   ; -> f0D sonido_inicio | 0x8229
	call registros_banco		;d322
	ld a,002h		;d325
	call bancos_p2		;d327
	call ram_escribible		;d32a
	xor a			;d32d   ; las dos paginas a 0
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
	ld a,007h		;d33f   ; SCREEN 7
	call 0005fh		;d341   ; BIOS CHGMOD - Switches to given screen mode
	xor a			;d344   ; color de borde 0
	ld (0f3ebh),a		;d345
	call 00062h		;d348   ; BIOS CHGCLR - Changes the screen colors
	ld b,006h		;d34b   ; 6 registros de 0xD363
	ld hl,0d363h		;d34d
registros_vdp:		; uno (C = registro, B = valor)
	push bc			;d350
	ld c,(hl)			;d351   ; C, B
	inc hl			;d352
	ld b,(hl)			;d353
	inc hl			;d354
	push hl			;d355
	call 00047h		;d356   ; BIOS WRTVDP - Writes data in the VDP-register
	pop hl			;d359
	pop bc			;d35a
	djnz registros_vdp		;d35b
	call paleta		;d35d   ; la paleta
	jp sprites_fuera		;d360

; ----------------------------------------------------------------------
; DATOS leido_D363: lo nombran f04@D34D (12 bytes)
;   0xd363..0xd36f  (12 bytes)
DATA_leido_D363:
	defb 001h,063h,005h,0efh,006h,01fh,008h,008h,009h,080h,00bh,001h	; d363  .c..........

; ======================================================================
; CODIGO 0xd36f..0xd4c2  (339 bytes)
; ======================================================================


int_en_ram:		; la interrupcion de 0xD38E a 0x0038 de la RAM de la pagina 0
	di			;d36f
	ld hl,00000h		;d370   ; RAM en la pagina 0
	ld a,(0f341h)		;d373
	call 04000h		;d376   ; -> f05 enaslt
	ld hl,L_D38E		;d379   ; 0x41 bytes
	ld de,00038h		;d37c
	ld bc,00041h		;d37f
	ldir		;d382
	ld a,(0fcc1h)		;d384   ; la BIOS otra vez
	ld hl,00000h		;d387
	call 04000h		;d38a   ; -> f05 enaslt
	ret			;d38d

; ----------------------------------------------------------------------
; ===== SE COPIA A 0x0038 (0xD379) Y SE EJECUTA ALLI, CON RAM EN LA PAGINA 0 =====
; ----------------------------------------------------------------------
L_D38E:
	jp 0004bh		;d38e   ; en 0x0038: la interrupcion esta en 0x004B
L_D391:
	out (0a8h),a		;d391   ; en 0x003B: el slot de la pagina 3 y su subslot
	ld a,(0ffffh)		;d393   ; el subslot (0xFFFF)
	cpl			;d396
	ld l,a			;d397
	and h			;d398
	or d			;d399
	ld (0ffffh),a		;d39a
	ld a,b			;d39d   ; y el slot
	out (0a8h),a		;d39e
	ret			;d3a0
L_D3A1:
	di			;d3a1   ; todos los registros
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
	ld a,(0f341h)		;d3b0   ; la pagina 0 es la RAM
	ld (0db0eh),a		;d3b3
	call interrupcion		;d3b6   ; la interrupcion de siempre
	ld a,(0fcc1h)		;d3b9   ; la pagina 0, la BIOS
	ld (0db0eh),a		;d3bc
	pop ix		;d3bf   ; los registros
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
	call busca_slot		;d3d2   ; el cartucho en la pagina 2
	ld a,l			;d3d5   ; 0xDB03 y 0xDB01
	ld (0db03h),a		;d3d6
	ld a,h			;d3d9
	ld (0db01h),a		;d3da
	ld hl,08000h		;d3dd
	ld a,(0db03h)		;d3e0
	call 00024h		;d3e3   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04000h		;d3e6   ; y en la pagina 1
	call busca_slot		;d3e9
	ld a,l			;d3ec
	ld (0db02h),a		;d3ed
	ld a,h			;d3f0
	ld (0db00h),a		;d3f1
	ld (0f342h),a		;d3f4   ; los slots de RAM de la BIOS apuntan al cartucho
	ld a,(0db01h)		;d3f7
	ld (0f343h),a		;d3fa
	ret			;d3fd
busca_slot:		; los dos slots con RAM en la pagina HL (0xD441) y cual es el cartucho: el que cambia de banco al escribir 0x1000 mas alla
	ld (0da06h),hl		;d3fe   ; la pagina
	call slots_ram		;d401   ; los slots con RAM
	ld hl,(0da06h)		;d404
	ld a,(0da00h)		;d407   ; el primero
	call 00024h		;d40a   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,(0da06h)		;d40d
	ld c,l			;d410
	ld b,h			;d411
	ld de,01000h		;d412
	add hl,de			;d415
	ex de,hl			;d416
	ld hl,0bffeh		;d417   ; escribe en el registro de banco (0x20) y en la RAM (0x30) y mira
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
	ld hl,(0da00h)		;d42e   ; si cambio, era el cartucho; si no, el otro
	ld a,(bc)			;d431
	or a			;d432
	jr z,busca_slot2		;d433
	ld a,h			;d435
	ld h,l			;d436
	ld l,a			;d437
busca_slot2:		; la pagina como estaba
	push hl			;d438   ; HL
	ld hl,(0da06h)		;d439
	call 00024h		;d43c   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop hl			;d43f
	ret			;d440
slots_ram:		; apunta en 0xDA00 los slots (y subslots) con RAM en la pagina
	exx			;d441
	ld hl,0da00h		;d442   ; 0xDA00
	exx			;d445
	ld hl,(0da06h)		;d446
	ld (0da02h),hl		;d449
	ld bc,00400h		;d44c   ; 4 slots
	ld hl,0fcc1h		;d44f
slots_ram2:		; uno; con subslots, los 4
	push bc			;d452
	push hl			;d453
	ld a,(hl)			;d454   ; 0xFCC1 + n: expandido?
	bit 7,a		;d455
	jr nz,slots_ram4		;d457
	ld a,c			;d459
	call es_ram		;d45a
slots_ram3:		; el siguiente
	pop hl			;d45d   ; siguiente
	pop bc			;d45e
	inc hl			;d45f
	inc c			;d460
	djnz slots_ram2		;d461
	ret			;d463
slots_ram4:		; slot expandido
	and 080h		;d464   ; con el bit 7
	or c			;d466
	call slots_ram5		;d467
	jr slots_ram3		;d46a
slots_ram5:		; sus 4 subslots
	ld b,004h		;d46c   ; 4
slots_ram6:		; uno
	push bc			;d46e
	call es_ram		;d46f   ; 0xD478
	pop bc			;d472
	add a,004h		;d473
	djnz slots_ram6		;d475
	ret			;d477
es_ram:		; CF si los 256 bytes de la pagina en el slot A se pueden escribir (invierte, lee, deshace)
	ld (0da04h),a		;d478   ; el slot
	ld hl,(0da02h)		;d47b
	ld b,000h		;d47e
es_ram2:		; un byte
	push bc			;d480
	ld a,(0da04h)		;d481
	ld hl,(0da06h)		;d484
	call 00024h		;d487   ; BIOS ENASLT - Switches to specified slot and page definitively | el slot en la pagina
	ld a,030h		;d48a   ; por si es el cartucho: RAM escribible
	ld (0bffeh),a		;d48c
	ld hl,(0da02h)		;d48f
	ld a,(hl)			;d492   ; invertido
	cpl			;d493
	push af			;d494
	ld hl,(0da02h)		;d495
	ld (hl),a			;d498
	ld hl,(0da02h)		;d499
	ld a,(hl)			;d49c   ; leido
	ld e,a			;d49d
	pop af			;d49e
	cp e			;d49f
	push af			;d4a0
	cpl			;d4a1   ; se deshace
	ld hl,(0da02h)		;d4a2
	ld (hl),a			;d4a5
	pop af			;d4a6
	pop bc			;d4a7
	jr nz,no_es_ram		;d4a8
	inc hl			;d4aa
	ld hl,(0da02h)		;d4ab   ; el siguiente
	inc hl			;d4ae
	ld (0da02h),hl		;d4af
	djnz es_ram2		;d4b2
	exx			;d4b4
	ld a,(0da04h)		;d4b5   ; se apunta
	ld (hl),a			;d4b8
	inc hl			;d4b9
	exx			;d4ba
	scf			;d4bb
	ret			;d4bc
no_es_ram:		; NC
	ld a,(0da04h)		;d4bd   ; no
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
