; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f09 (se ejecuta en 0x7000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07000


; ======================================================================
; CODIGO 0x7000..0x70f9  (249 bytes)
; ======================================================================


graba_partida:		; 0xC4E1: graba la partida en la casilla que diga el jugador
	call elige_casilla		;7000   ; el directorio y la casilla elegida (0xD205)
	ld hl,0d202h		;7003   ; marca la casilla como usada en el directorio (0xD202 + casilla)
	ld a,(0d205h)		;7006
	ld e,a			;7009   ; DE = la casilla
	ld d,000h		;700a
	add hl,de			;700c
	ld (hl),001h		;700d   ; usada
	call b900_a_d400		;700f   ; 0xB900 y 0xBD00 a 0xD400/0xD500, y las variables recogidas en 0xD300 (0x70AD)
	call bd00_a_d500		;7012   ; 0x80 bytes de 0xBD00 a 0xD500
	call graba_casilla		;7015   ; los 0x300 bytes en su casilla
	call graba_directorio		;7018   ; y el directorio, al sector de la casilla 0
	ret			;701b
partida:		; A = 0 mira una casilla, 1 carga, 2 dice que casillas hay usadas
	dec a			;701c   ; A = 1: cargar
	jr z,carga_partida		;701d
	jp p,casillas_usadas		;701f   ; A = 2 (o mas): que casillas hay
	jr mira_casilla		;7022   ; A = 0: mirar una
carga_partida:		; A = 1
	call elige_casilla		;7024
	call lee_casilla		;7027   ; los 0x300 bytes de la casilla, repartidos a sus variables (0x70B8)
	call lee_b800		;702a   ; 0x100 mas a 0xB800 y otros 0x100 a 0xBD00 (copiados a 0xBD80)
	call lee_bd00		;702d
	ret			;7030
casillas_usadas:		; A = 2: pone 1 en las variables 0x1015-0x1017 del guion por cada casilla usada, y su OR en 0x1014
	call elige_casilla		;7031   ; lee el directorio
	ld hl,0d202h		;7034   ; un byte del directorio por casilla
	ld de,01015h		;7037
	call casilla_a_variable		;703a   ; casilla 0
	ld de,01016h		;703d
	call casilla_a_variable		;7040   ; casilla 1
	ld de,01017h		;7043
	call casilla_a_variable		;7046   ; casilla 2
	ld a,c			;7049   ; 0x1014 = alguna casilla usada
	ld de,01014h		;704a
	call 05446h		;704d   ; -> f05 pon_variable
	ret			;7050
casilla_a_variable:		; DE = variable del guion (0x5446) = byte de (HL); C |= ese byte
	ld a,(hl)			;7051
	push af			;7052
	push bc			;7053
	push hl			;7054
	call 05446h		;7055   ; -> f05 pon_variable | la variable DE = A
	pop hl			;7058
	pop bc			;7059
	pop af			;705a
	or c			;705b   ; C acumula si hay alguna
	ld c,a			;705c
	inc hl			;705d   ; el byte de la casilla siguiente
	ret			;705e
mira_casilla:		; A = 0: lee los 0x300 bytes de la casilla y pone su primer byte en la variable 0x1013
	call elige_casilla		;705f
	call casilla_300		;7062   ; los 0x300 bytes de la casilla...
	call 0c36ah		;7065   ; -> f04 lee_fichero_sin_timi | ...en 0xD300
	ld a,(0d300h)		;7068   ; primer byte de la casilla: 0 si esta vacia
	ld de,01013h		;706b
	call 05446h		;706e   ; -> f05 pon_variable | 0x1013 = ese byte
	ret			;7071
elige_casilla:		; lee el directorio y pregunta la casilla (0x53A9 con 0x1083); 0xD201 = casilla * 4 + 2 (su sector * 2)
	call lee_directorio		;7072
	ld de,01083h		;7075   ; 0x53A9: el valor de la variable 0x1083 del guion = la casilla elegida
	call 053a9h		;7078   ; -> f05 lee_variable
	ld (0d205h),a		;707b   ; 0xD205 = la casilla
	ld c,a			;707e
	add a,a			;707f   ; 0xD201 = casilla * 4 + 2: el byte alto del desplazamiento (0x200 + casilla * 0x400)
	add a,a			;7080
	add a,002h		;7081
	ld (0d201h),a		;7083   ; 0xD201 = casilla * 4 + 2
	ret			;7086
lee_directorio:		; los 0x80 bytes del principio del fichero 43 en 0xD200; si el primero no es 0, lo borra (directorio nuevo)
	call directorio_args		;7087   ; HL = 0, BC = 0x80, DE = 0xD200, A = 0x43
	call 0c36ah		;708a   ; -> f04 lee_fichero_sin_timi
	ld a,(0d200h)		;708d
	or a			;7090   ; 0 = directorio bueno
	ret z			;7091
	ld hl,0d200h		;7092   ; cualquier otra cosa: disco sin partidas, se pone todo a 0
	ld bc,0007fh		;7095
	jp 040e4h		;7098   ; -> f05 borra | 0x7F bytes a 0 desde 0xD200
graba_directorio:		; 0xD200 (0x80 bytes) al principio del fichero 43
	call directorio_args		;709b
	jp graba_sin_timi		;709e
directorio_args:		; HL = 0 (desde), BC = 0x80 (cuantos), DE = 0xD200 (donde), A = 0x43 (fichero de partidas)
	ld hl,00000h		;70a1
	ld bc,00080h		;70a4   ; los 0x80 bytes del directorio
	ld de,0d200h		;70a7
	ld a,043h		;70aa   ; el fichero 43
	ret			;70ac
graba_casilla:		; recoge las variables en 0xD300 (C = 0xFF) y graba los 0x300 bytes en la casilla
	ld c,0ffh		;70ad   ; C = 0xFF: de las variables a 0xD300
	call recorre_tabla		;70af   ; las variables a 0xD300
	call casilla_300		;70b2
	jp graba_sin_timi		;70b5   ; y la casilla al disco
lee_casilla:		; lee los 0x300 bytes de la casilla en 0xD300 y los reparte (C = 0)
	call casilla_300		;70b8
	call 0c36ah		;70bb   ; -> f04 lee_fichero_sin_timi
	ld c,000h		;70be   ; C = 0: de 0xD300 a las variables
recorre_tabla:		; DE' = 0xD300, HL = la tabla de 0x70F9; C bit 7 dice hacia donde se copia
	exx			;70c0
	ld de,0d300h		;70c1   ; el puntero de la casilla, en el juego de registros de detras
	exx			;70c4
	ld hl,070f9h		;70c5   ; la tabla de lo que se graba
reparte:		; la tabla de 0x70F9: por entrada, un byte (cuantos, bit 7 = otra direccion si se graba) y la direccion
	ld b,(hl)			;70c8
	inc hl			;70c9   ; B = cuantos bytes
	ld a,b			;70ca
	and 07fh		;70cb   ; 0 = fin de la tabla
	ret z			;70cd
	bit 7,b		;70ce   ; bit 7: dos direcciones; con C bit 7 (grabar) vale la segunda
	push af			;70d0
	push hl			;70d1
	jr z,direccion_tabla		;70d2
	ld b,a			;70d4   ; B = cuantos, sin el bit 7
	bit 7,c		;70d5   ; grabando?
	jr z,direccion_tabla		;70d7
	inc hl			;70d9   ; grabando: la segunda direccion
	inc hl			;70da
direccion_tabla:		; DE = la direccion de la entrada; HL salta la segunda si la hay
	ld e,(hl)			;70db   ; DE = direccion de las variables
	inc hl			;70dc
	ld d,(hl)			;70dd
	pop hl			;70de   ; HL = la entrada
	pop af			;70df
	jr z,siguiente_entrada		;70e0   ; una sola direccion: HL salta 2 + 2...
salta_segunda:		; la entrada tenia dos direcciones: HL salta las dos
	inc hl			;70e2   ; ...y con dos, 2 mas
	inc hl			;70e3
siguiente_entrada:		; HL a la entrada siguiente de la tabla
	inc hl			;70e4   ; HL salta la direccion
	inc hl			;70e5
copia_bytes:		; B bytes entre las variables (DE) y la casilla (DE'): C bit 7 = grabar
	bit 7,c		;70e6   ; grabar (C bit 7)?
	push af			;70e8
	jr nz,copia_byte		;70e9
	exx			;70eb   ; cargar: de la casilla (DE') a las variables
copia_byte:		; un byte de DE a DE' (o al reves, segun C): la copia de la tabla
	ld a,(de)			;70ec   ; un byte de un lado...
	inc de			;70ed
	exx			;70ee
	ld (de),a			;70ef   ; ...al otro (con exx los dos punteros)
	inc de			;70f0
	pop af			;70f1
	jr z,otro_byte		;70f2   ; de vuelta al juego de registros de antes
	exx			;70f4
otro_byte:		; los B bytes de la entrada y a la siguiente
	djnz copia_bytes		;70f5   ; B bytes
	jr reparte		;70f7   ; la entrada siguiente

; ----------------------------------------------------------------------
; DATOS leido_70F9: lo nombran f09@70C5 (44 bytes)
;   0x70f9..0x7125  (44 bytes)
DATA_leido_70F9:
	defb 082h,000h,0b7h,03ah,0bch,014h,0f0h,06fh,082h,028h,0b5h,030h,0bch,0a0h,090h,0b7h	; 70f9  ...:...o.(.0....
	defb 000h,0bch,081h,018h,0b5h,032h,0bch,081h,0c9h,0dbh,03ch,0bch,082h,050h,0b5h,034h	; 7109  .....2....<..P.4
	defb 0bch,082h,05eh,0b5h,036h,0bch,082h,064h,0b5h,038h,0bch,000h	; 7119  ..^.6..d.8..

; ======================================================================
; CODIGO 0x7125..0x71ed  (200 bytes)
; ======================================================================


b900_a_d400:		; 0x100 bytes de 0xB900 a 0xD400 (para grabarlos con la casilla)
	ld hl,0b900h		;7125   ; 0xB900 -> 0xD400
	ld de,0d400h		;7128
	ld bc,00100h		;712b   ; 0x100 bytes
	ldir		;712e
	ret			;7130
lee_b800:		; 0x100 bytes de la casilla + 0x100 a 0xB800
	ld de,0b800h		;7131
	call casilla_mas_100		;7134   ; HL, BC y A de la casilla + 0x100
	jp 0c36ah		;7137   ; -> f04 lee_fichero_sin_timi | 0x100 bytes en 0xB800
casilla_mas_100:		; HL = desplazamiento de la casilla + 0x100, BC = 0x100, A = fichero 43
	ld hl,00100h		;713a   ; desplazamiento = 0x200 + casilla * 0x400, + 0x100
	ld a,(0d201h)		;713d
	add a,h			;7140
	ld h,a			;7141
	ld bc,00100h		;7142   ; 0x100 bytes
	ld a,043h		;7145   ; del fichero 43
	ret			;7147
casilla_300:		; HL = desplazamiento de la casilla, BC = 0x300, DE = 0xD300, A = fichero 43
	ld hl,00000h		;7148   ; desplazamiento = 0x200 + casilla * 0x400
	ld a,(0d201h)		;714b
	add a,h			;714e
	ld h,a			;714f
	ld bc,00300h		;7150   ; 0x300 bytes, a 0xD300, del fichero 43
	ld de,0d300h		;7153
	ld a,043h		;7156
	ret			;7158
bd00_a_d500:		; 0x80 bytes de 0xBD00 a 0xD500
	ld hl,0bd00h		;7159   ; 0xBD00 -> 0xD500
	ld de,0d500h		;715c
	ld bc,00080h		;715f   ; 0x80 bytes
	ldir		;7162
	ret			;7164
lee_bd00:		; 0x100 bytes de la casilla + 0x200 a 0xBD00 y copia a 0xBD80
	ld hl,00200h		;7165   ; desplazamiento = 0x200 + casilla * 0x400, + 0x200
	ld a,(0d201h)		;7168
	add a,h			;716b
	ld h,a			;716c
	ld bc,00100h		;716d   ; 0x100 bytes del fichero 43
	ld a,043h		;7170
	ld de,0bd00h		;7172   ; a 0xBD00
	call 0c36ah		;7175   ; -> f04 lee_fichero_sin_timi
	ld hl,0bd00h		;7178   ; copia a 0xBD80
	ld de,0bd80h		;717b
	ld bc,00100h		;717e   ; 0x100 bytes
	ldir		;7181
	ret			;7183
graba_sin_timi:		; graba (0x71AA) con H.TIMI apagado (ret en 0xFD9A)
	di			;7184
	push ix		;7185   ; guarda IX y HL
	push hl			;7187
	ld hl,0fd9ah		;7188   ; H.TIMI = ret mientras se graba
	ld (hl),0c9h		;718b
	nop			;718d   ; siete nop: un hueco sin nada
	nop			;718e
	nop			;718f
	nop			;7190
	nop			;7191
	nop			;7192
	nop			;7193
	pop hl			;7194   ; HL otra vez
	call graba		;7195   ; graba
	di			;7198   ; H.TIMI otra vez como estaba
	ld ix,0fd9ah		;7199   ; H.TIMI = jp otra vez
	ld (ix+000h),0c3h		;719d
	nop			;71a1   ; seis nop mas
	nop			;71a2
	nop			;71a3
	nop			;71a4
	nop			;71a5
	nop			;71a6
	pop ix		;71a7   ; IX otra vez
	ret			;71a9
graba:		; como la lectura del cargador (0xC399), pero con la BDOS 0x30: A fichero, HL desde, DE de donde, BC cuantos
	di			;71aa   ; el registro de la lectura en 0xDA00
	ld (0da00h),a		;71ab
	ld (0da01h),hl		;71ae
	ld (0da03h),de		;71b1
	ld (0da05h),bc		;71b5
	ld ix,0da00h		;71b9   ; IX = el registro
	call 0c43dh		;71bd   ; -> f04 sector_del_fichero | el primer sector (IX+7), lo de delante (IX+9) y cuantos sectores (IX+0x0B)
	call 0c491h		;71c0   ; -> f04 L_C491 | donde empieza el primer sector (IX+0x0C) y el final (IX+0x0E)
	call graba_bdos		;71c3   ; escribe
	jp 0c3bbh		;71c6   ; -> f04 espera_disquetera | y espera a que pare la disquetera
graba_bdos:		; BDOS 0x1A (la direccion de los datos) y 0x30 (escribir H sectores desde DE)
	ld e,(ix+003h)		;71c9   ; DE = de donde (IX+3)
	ld d,(ix+004h)		;71cc
	push ix		;71cf

; ----------------------------------------------------------------------
; ===== ESCRIBE: BDOS 0x1A (bufer) y 0x30 (grabar sectores) =====
; ----------------------------------------------------------------------
	ld c,01ah		;71d1   ; 0x1A: de donde
	call 0f37dh		;71d3   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	pop ix		;71d6
	ld l,000h		;71d8   ; L = unidad 0
	ld h,(ix+00bh)		;71da   ; H = cuantos sectores (IX+0x0B)
	ld e,(ix+007h)		;71dd   ; DE = el primer sector (IX+7)
	ld d,(ix+008h)		;71e0
	push ix		;71e3   ; guarda IX
	ld c,030h		;71e5   ; 0x30: graba
	call 0f37dh		;71e7   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	pop ix		;71ea
	ret			;71ec

; ----------------------------------------------------------------------
; DATOS resto_71ED: nadie lo lee; 19 de 19 bytes son copia de f44+11ED (lo que
;   habia en la memoria)
;   0x71ed..0x7200  (19 bytes)
DATA_resto_71ED:
	defb 0efh,071h,00eh,001h,0c9h,000h,073h,09ah,073h,0a9h,073h,0b4h,073h,05ch,072h,09fh	; 71ed  .q....s.s.s.s\r.
	defb 072h,00dh,073h	; 71fd
