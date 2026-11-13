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
	ld (0a004h),a		;8000   ; A = disco
	push hl			;8003
	call marca_quedan		;8004   ; las que se quedan y las peticiones a 0
	call marca_cargadas		;8007
	pop hl			;800a
carga_lista:		; las palabras de la lista (0 se salta, 0xFFxx acaba): cada una, a cargar si no lo esta
	call 0c2b0h		;800b   ; -> f04 banco3_a000 | banco 3 para leer el guion
	call 041e3h		;800e   ; -> f05 lee_palabra | la palabra
	call 0c27fh		;8011   ; -> f04 bancos_67
	ld a,d			;8014   ; 0: la siguiente
	or e			;8015
	jr z,carga_lista		;8016   ; 0: la siguiente
	ld a,d			;8018   ; 0xFFxx: fin
	inc a			;8019
	jr z,carga_hace		;801a   ; 0xFFxx: a cargar las pedidas
	push hl			;801c
	call pide_musica		;801d   ; 0x80E3: ya cargada o a pedir
	pop hl			;8020
	jr carga_lista		;8021   ; la siguiente
carga_hace:		; junta las cargadas al principio (0x812D), quita las que sobran (0x8180) y carga las pedidas (0x8052)
	push hl			;8023
	ld hl,0a520h		;8024   ; desde 0xA520
	ld (0a001h),hl		;8027
	call junta		;802a
	call quita_huecos		;802d   ; quita las que no se quedan
	ld iy,0a0e0h		;8030   ; las peticiones
carga_peticion:		; una peticion: un hueco en la tabla (0x81E7) y la lee (0x8052); sin hueco, error 1
	bit 0,(iy+000h)		;8034   ; activa?
	jr z,carga_fin		;8038
	call hueco_tabla		;803a   ; hueco en la tabla de 16
	jp nc,no_cabe		;803d
	ld l,(iy+002h)		;8040   ; el numero
	ld h,(iy+003h)		;8043
	call carga_musica		;8046
	ld de,00004h		;8049   ; la siguiente
	add iy,de		;804c
	jr carga_peticion		;804e
carga_fin:		; vuelve
	pop hl			;8050   ; HL
	ret			;8051
carga_musica:		; la musica HL (posicion en el fichero 3E + disco): 2 bytes de largo y despues los datos, a lo libre
	push iy		;8052
	push ix		;8054
	ld a,03eh		;8056   ; fichero 3E + disco
	call 0c2b0h		;8058   ; -> f04 banco3_a000
	call 044f8h		;805b   ; -> f05 fichero_disco | A = 0x3E + el disco
	call 0c27fh		;805e   ; -> f04 bancos_67 | bancos 6-7 otra vez
	ld de,0d200h		;8061   ; los 2 bytes del largo a 0xD200
	ld bc,00002h		;8064
	push hl			;8067
	call 0c36ah		;8068   ; -> f04 lee_fichero_sin_timi
	ld bc,(0d200h)		;806b   ; cabe? (0x80AB)
	call cabe		;806f
	pop hl			;8072   ; HL = la posicion
	set 0,(ix+000h)		;8073   ; cargada y no movida
	res 1,(ix+000h)		;8077   ; bit 1 = 0: no movida
	push hl			;807b   ; donde va (+4) y lo libre avanza
	ld hl,(0a001h)		;807c
	ld (ix+004h),l		;807f
	ld (ix+005h),h		;8082   ; +4/+5 = lo libre (0xA001)
	add hl,bc			;8085
	ld (0a001h),hl		;8086   ; 0xA001 = lo libre + largo
	pop hl			;8089
	ld (ix+006h),c		;808a   ; largo (+6) y numero (+2)
	ld (ix+007h),b		;808d   ; +6/+7 = el largo
	ld (ix+002h),l		;8090
	ld (ix+003h),h		;8093   ; +2/+3 = la posicion (el numero)
	inc hl			;8096   ; los datos, detras de la cabecera
	inc hl			;8097
	ld a,03eh		;8098   ; el fichero otra vez
	call 0c2b0h		;809a   ; -> f04 banco3_a000
	call 044f8h		;809d   ; -> f05 fichero_disco
	call 0c27fh		;80a0   ; -> f04 bancos_67
	call 0c36ah		;80a3   ; -> f04 lee_fichero_sin_timi | los datos (BC bytes) a lo libre: DE lo dejo 0x80AB
	pop ix		;80a6
	pop iy		;80a8   ; IX, IY otra vez
	ret			;80aa
cabe:		; CF = 0 si BC bytes caben antes de 0xBE00
	ld de,(0a001h)		;80ab   ; lo libre
	ld hl,0be00h		;80af   ; 0xBE00 - libre - BC
	and a			;80b2
	sbc hl,de		;80b3
	and a			;80b5
	sbc hl,bc		;80b6   ; - BC
	ret nc			;80b8   ; caben: CF = 0
no_cabe:		; error 1
	ld a,001h		;80b9   ; error 1 (0xC26C)
	jp 0c26ch		;80bb   ; -> f04 error
marca_quedan:		; las musicas: solo queda el bit 2; las peticiones a 0
	call tabla_musicas		;80be   ; las 16
marca_quedan2:		; una
	ld a,(hl)			;80c1   ; bit 2
	and 004h		;80c2
	ld (hl),a			;80c4   ; solo se queda el bit 2
	add hl,de			;80c5   ; la siguiente (+DE)
	djnz marca_quedan2		;80c6   ; las B
	ld hl,0a0e0h		;80c8   ; las 16 peticiones a 0
	ld de,00004h		;80cb
	ld b,010h		;80ce   ; 16 de 4 bytes
peticiones_0:		; una
	ld (hl),000h		;80d0   ; 0
	add hl,de			;80d2
	djnz peticiones_0		;80d3   ; las 16
	ret			;80d5
marca_cargadas:		; las que tienen el bit 2 vuelven a estar cargadas
	call tabla_musicas		;80d6   ; las 16
marca_cargadas2:		; una
	bit 2,(hl)		;80d9   ; bit 2: cargada
	jr z,marca_cargadas3		;80db
	set 0,(hl)		;80dd   ; bit 0 = 1: cargada
marca_cargadas3:		; la siguiente
	add hl,de			;80df   ; +10
	djnz marca_cargadas2		;80e0   ; las B
	ret			;80e2
pide_musica:		; si la musica DE del disco ya esta, se queda; si no, una peticion en 0xA0E0
	ex de,hl			;80e3   ; HL = el numero
	ld ix,0a040h		;80e4   ; las 16 musicas
	call tabla_paso		;80e8
pide_mira:		; misma musica y mismo disco?
	ld a,(0a004h)		;80eb   ; disco
	cp (ix+001h)		;80ee
	jr nz,pide_mira2		;80f1   ; otro disco
	ld a,(ix+002h)		;80f3   ; numero
	cp l			;80f6   ; otro numero
	jr nz,pide_mira2		;80f7
	ld a,(ix+003h)		;80f9
	cp h			;80fc
	jr z,pide_ya		;80fd   ; la misma: ya esta
pide_mira2:		; la siguiente
	add ix,de		;80ff   ; +10
	djnz pide_mira		;8101
	ld iy,0a0e0h		;8103   ; un hueco en las peticiones
	ld de,00004h		;8107
	ld b,010h		;810a
pide_hueco:		; una peticion
	bit 0,(iy+000h)		;810c   ; ocupada?
	jr z,pide_pon		;8110   ; libre: aqui
	add iy,de		;8112   ; la siguiente
	djnz pide_hueco		;8114   ; las B
	ret			;8116   ; ninguna libre
pide_pon:		; la peticion: activa, disco, numero
	ld (iy+000h),001h		;8117   ; activa
	ld a,(0a004h)		;811b   ; disco
	ld (iy+001h),a		;811e
	ld (iy+002h),l		;8121   ; numero
	ld (iy+003h),h		;8124
	ret			;8127
pide_ya:		; ya estaba: se queda
	ld (ix+000h),001h		;8128   ; cargada
	ret			;812c
junta:		; las musicas cargadas, una detras de otra desde 0xA520 (las que se mueven: bit 1 y cuanto en +8)
	ld ix,0a040h		;812d   ; las 16
	ld b,010h		;8131
junta2:		; una
	push bc			;8133
	bit 0,(ix+000h)		;8134   ; cargada?
	jr z,junta4		;8138   ; no: la siguiente
	ld de,(0a001h)		;813a   ; donde esta - donde deberia
	ld l,(ix+004h)		;813e
	ld h,(ix+005h)		;8141
	and a			;8144
	sbc hl,de		;8145   ; HL = donde esta - donde deberia
	jr z,junta3		;8147   ; ya esta en su sitio
	ld (ix+008h),l		;8149   ; cuanto se mueve
	ld (ix+009h),h		;814c
	ld c,(ix+006h)		;814f   ; se copia
	ld b,(ix+007h)		;8152
	ld l,(ix+004h)		;8155
	ld h,(ix+005h)		;8158
	ldir		;815b   ; la musica baja al hueco
	set 1,(ix+000h)		;815d   ; movida
	ld hl,(0a001h)		;8161
	ld (ix+004h),l		;8164
	ld (ix+005h),h		;8167   ; +4/+5 = su sitio nuevo
junta3:		; lo libre avanza su largo
	ld hl,(0a001h)		;816a   ; + largo
	ld c,(ix+006h)		;816d
	ld b,(ix+007h)		;8170
	add hl,bc			;8173   ; + el largo
	ld (0a001h),hl		;8174   ; 0xA001 = lo libre
junta4:		; la siguiente
	ld de,0000ah		;8177   ; +10
	add ix,de		;817a   ; la siguiente
	pop bc			;817c
	djnz junta2		;817d   ; las B
	ret			;817f
quita_huecos:		; sube las entradas de la tabla para que no queden huecos (0x81AE corrige su numero en 0xA00F)
	call tabla_musicas		;8180   ; las 16
quita_huecos2:		; la primera libre
	bit 0,(hl)		;8183   ; cargada?
	jr z,quita_huecos3		;8185   ; libre: a subir las de detras
	add hl,de			;8187   ; la siguiente
	djnz quita_huecos2		;8188   ; las B
	ret			;818a   ; ninguna libre
quita_huecos3:		; la siguiente cargada detras
	ld a,b			;818b   ; DE = la libre
	ld c,e			;818c
	ld b,d			;818d
	ld e,l			;818e
	ld d,h			;818f
	add hl,bc			;8190   ; HL = la siguiente (+10)
	ld b,a			;8191
	dec b			;8192   ; B = las que quedan
quita_huecos4:		; una
	bit 0,(hl)		;8193   ; cargada?
	jr nz,quita_huecos6		;8195   ; cargada: a subirla
	ld a,00ah		;8197   ; +10
	add a,l			;8199   ; +10
	ld l,a			;819a
	jr nc,quita_huecos5		;819b   ; sin acarreo
	inc h			;819d   ; con acarreo: H + 1
quita_huecos5:		; sigue
	djnz quita_huecos4		;819e   ; siguiente
	ret			;81a0
quita_huecos6:		; la sube y la de abajo queda libre
	call indice_musica		;81a1   ; el indice en 0xA00F
	push hl			;81a4
	ld bc,0000ah		;81a5   ; 10 bytes
	ldir		;81a8   ; 10 bytes a la libre
	pop hl			;81aa
	ld (hl),b			;81ab   ; la de abajo libre (B = 0 tras el ldir)
	jr quita_huecos		;81ac   ; otra vuelta
indice_musica:		; en 0xA00F, la musica de la entrada HL pasa a la DE
	push hl			;81ae   ; (HL - 0xA036) / 10 y (DE - 0xA036) / 10
	push de			;81af
	ld bc,0a036h		;81b0
	or a			;81b3
	sbc hl,bc		;81b4   ; HL = HL - 0xA036
	ex de,hl			;81b6
	or a			;81b7
	sbc hl,bc		;81b8   ; DE - 0xA036
	call entrada_numero		;81ba   ; B = el numero de la entrada HL
	push bc			;81bd
	ex de,hl			;81be
	call entrada_numero		;81bf   ; y el numero de la otra entrada
	ld hl,0a00fh		;81c2   ; 0xA00F + numero
	ld c,b			;81c5
	ld b,000h		;81c6
	add hl,bc			;81c8   ; 0xA00F + el primero
	ex (sp),hl			;81c9
	ld c,h			;81ca
	ld hl,0a00fh		;81cb
	add hl,bc			;81ce   ; 0xA00F + el segundo
	pop de			;81cf
	ex de,hl			;81d0
	ldi		;81d1   ; se copia y la vieja a 0
	dec hl			;81d3
	ld (hl),000h		;81d4   ; la vieja a 0
	pop de			;81d6
	pop hl			;81d7
	ret			;81d8
entrada_numero:		; B = 16 - numero de la entrada HL (de 10 en 10)
	ld b,010h		;81d9   ; 16
entrada_numero2:		; uno
	push bc			;81db
	or a			;81dc
	ld bc,0000ah		;81dd   ; -10
	sbc hl,bc		;81e0
	pop bc			;81e2
	ret z			;81e3   ; Z: es esta
	djnz entrada_numero2		;81e4   ; la siguiente
	ret			;81e6
hueco_tabla:		; IX = la primera entrada libre de las 16 musicas (CF si la hay)
	call tabla_musicas		;81e7   ; las 16
hueco_tabla2:		; una
	bit 0,(hl)		;81ea   ; cargada?
	jr z,hueco_tabla3		;81ec   ; libre: esta
	add hl,de			;81ee   ; la siguiente
	djnz hueco_tabla2		;81ef   ; las B
	ret			;81f1   ; NC: ninguna
hueco_tabla3:		; esta
	scf			;81f2   ; CF
	push hl			;81f3
	pop ix		;81f4   ; IX = la entrada
	ret			;81f6
tabla_musicas:		; HL = 0xA040
	ld hl,0a040h		;81f7   ; 0xA040
tabla_paso:		; DE = 10, B = 16
	ld de,0000ah		;81fa   ; 10 bytes
	ld b,010h		;81fd   ; 16 entradas
	ret			;81ff
busca_musica:		; HL = donde esta la musica numero HL (CF si no esta cargada)
	ld ix,0a040h		;8200   ; las 16
	ld b,010h		;8204   ; 16 de 10 bytes
	ld de,0000ah		;8206
busca_musica2:		; una
	ld a,(ix+000h)		;8209   ; cargada?
	rra			;820c
	jr nc,busca_musica3		;820d   ; no
	ld a,(ix+002h)		;820f   ; el numero
	cp l			;8212
	jr nz,busca_musica3		;8213   ; no
	ld a,(ix+003h)		;8215
	cp h			;8218
	jr z,busca_musica4		;8219   ; si
busca_musica3:		; la siguiente
	add ix,de		;821b   ; +10
	djnz busca_musica2		;821d   ; las 16
	scf			;821f   ; no esta: CF
	ret			;8220
busca_musica4:		; esta
	ld l,(ix+004h)		;8221   ; su direccion
	ld h,(ix+005h)		;8224
	and a			;8227   ; CF = 0
	ret			;8228
sonido_inicio:		; lo llama el inicio del cargador (0xD31F): apaga los canales y el PSG (R7 = 0xBF)
	ld a,001h		;8229   ; 0xEF01 al despachador (0x82D8)
	call despacha		;822b
	ld a,0ffh		;822e   ; 0x9FE0, 0x9FE1 = 0xFF; 0x9FE2... = 1
	ld hl,09fe0h		;8230
	ld (hl),a			;8233   ; 0x9FE0 = 0xFF
	inc hl			;8234
	ld (hl),a			;8235   ; 0x9FE1 = 0xFF
	inc hl			;8236
	ld de,09fe3h		;8237
	ld (hl),001h		;823a   ; 0x9FE2 = 1...
	ld bc,0000eh		;823c
	ldir		;823f   ; ...y 0x9FE3-0x9FF0 tambien
	call scc_escribe		;8241   ; 0x9514 y 0x8565
	call scc_calla		;8244   ; el SCC callado
	ld a,0bfh		;8247   ; PSG R7 = 0xBF
	ld (09fd8h),a		;8249   ; 0x9FD8 = la copia de R7
	ld e,a			;824c
	ld a,007h		;824d   ; R7: ruido apagado, tonos apagados
	jp 00093h		;824f   ; BIOS WRTPSG - Writes data to PSG-register
sonido_peticion:		; HL = peticion (0xC88C)
	call filtro_disco		;8252   ; si se lee del disco, solo algunas
	ret c			;8255   ; no pasa
	push de			;8256
	ld d,001h		;8257   ; al historial (va al ret)
	call 0c102h		;8259   ; -> f04 depurador_nada | (0xC102 es un ret)
	pop de			;825c
	di			;825d   ; todo guardado
	push hl			;825e
	push de			;825f
	push bc			;8260
	push ix		;8261
	push af			;8263
	call despacha		;8264   ; la peticion
	pop af			;8267
	pop ix		;8268
	pop bc			;826a
	pop de			;826b
	pop hl			;826c
	ei			;826d   ; EI
	ret			;826e
sonido_826F:		; 0xC8B9
	call filtro_disco		;826f   ; filtro
	ret c			;8272   ; no pasa
	push de			;8273
	ld d,002h		;8274   ; al historial
	call 0c102h		;8276   ; -> f04 depurador_nada | (0xC102 es un ret)
	pop de			;8279
	di			;827a
	push hl			;827b
	push de			;827c
	push bc			;827d
	push ix		;827e
	push af			;8280
	call sonido_toca		;8281   ; 0x8315
	pop af			;8284
	pop ix		;8285
	pop bc			;8287
	pop de			;8288
	pop hl			;8289
	ei			;828a   ; EI
	ret			;828b
filtro_disco:		; mientras se lee del disco (0xDBC4 bit 0) solo pasan 0x9D4C, 0x9D3E y 0xEF0A-0xEF0E; las demas, CF (0xEF00-04 pasan a 0)
	or a			;828c
	ld a,(0dbc4h)		;828d   ; leyendo?
	bit 0,a		;8290
	ret z			;8292   ; no se lee: pasan todas
	ld bc,09d4ch		;8293   ; 0x9D4C
	call compara_bc		;8296
	ret z			;8299   ; 0x9D4C: pasa
	ld bc,09d3eh		;829a   ; 0x9D3E
	call compara_bc		;829d
	ret z			;82a0   ; 0x9D3E: pasa
	ld a,0efh		;82a1   ; 0xEFxx
	cp h			;82a3
	jr nz,filtro_disco2		;82a4   ; no es 0xEFxx
	ld a,l			;82a6   ; 0xEF0A-0xEF0E
	sub 00ah		;82a7
	cp 005h		;82a9
	ret c			;82ab   ; 0xEF0A-0xEF0E: pasan
	ld a,004h		;82ac   ; 0xEF00-04: nada (HL = 0)
	cp l			;82ae
	jr c,filtro_disco3		;82af   ; 0xEF05-0xEF09 y 0xEF0F+: a 0x82BC
	ld hl,00000h		;82b1   ; HL = 0 (nada) y pasa
	ret			;82b4
filtro_disco2:		; 0xDBC4 bit 1: no
	or a			;82b5   ; bit 1
	ld a,(0dbc4h)		;82b6
	bit 1,a		;82b9
	ret nz			;82bb   ; bit 1: pasa (CF = 0 del or a)
filtro_disco3:		; se acaba la lectura: 0xDBC4 bit 0 = 0 y 0xEF0B
	push hl			;82bc
	push af			;82bd
	push de			;82be
	push bc			;82bf
	push ix		;82c0
	ld hl,0dbc4h		;82c2   ; bit 0
	res 0,(hl)		;82c5   ; 0xDBC4 bit 0 = 0: ya no se lee
	call 0c86dh		;82c7   ; -> f04 musica_0xEF0B | 0xC86D
	pop ix		;82ca
	pop bc			;82cc
	pop de			;82cd
	pop af			;82ce
	pop hl			;82cf
	or a			;82d0
	ret			;82d1   ; CF = 0: pasa
compara_bc:		; Z si HL = BC
	ld a,b			;82d2   ; alto
	cp h			;82d3
	ret nz			;82d4   ; distinto: NZ
	ld a,c			;82d5   ; bajo
	cp l			;82d6
	ret			;82d7   ; Z si los dos iguales
despacha:		; la peticion HL: 0 = parar todo; 0xEFxx = ordenes; otra = musica o sonido
	ld a,h			;82d8   ; 0x0000: 0x844E
	cp 000h		;82d9
	jr nz,despacha_ef		;82db   ; no es 0
	ld a,l			;82dd
	cp 000h		;82de
	jp z,sonido_844E		;82e0   ; 0x0000: parar todo
despacha_ef:		; 0xEF00-02, 03, 04, 0A, 0B...
	ld a,h			;82e3   ; 0xEF?
	cp 0efh		;82e4
	jr nz,despacha_musica		;82e6
	ld a,l			;82e8   ; 0-2
	cp 003h		;82e9
	jp c,orden_ef00		;82eb
	jp z,orden_ef03		;82ee
	cp 004h		;82f1   ; 4
	jp z,orden_ef04		;82f3
	cp 00ah		;82f6   ; 0x0A
	jp z,orden_ef0a		;82f8
	cp 00bh		;82fb   ; 0x0B
	jp z,orden_ef0b		;82fd
	cp 00ch		;8300   ; 0x0C
	jp z,orden_ef0c		;8302
	cp 00dh		;8305   ; 0x0D
	jp z,orden_ef0d		;8307
	cp 00fh		;830a   ; 0x0F
	jp z,orden_ef0f		;830c
despacha_musica:		; HL = numero de musica: si esta cargada (0x8200), 0x8315 con su direccion
	push hl			;830f
	call busca_musica		;8310   ; donde esta
	pop de			;8313
	ret c			;8314   ; no esta cargada: nada
sonido_toca:		; DE = datos de una musica (0xC815)
	ld (09ffbh),de		;8315   ; 0x9FFB = donde estan sus datos
	ld a,h			;8319   ; numero de 0xA400 o mas: prioridad 0x1F; si no, 2 (efectos)
	cp 0a4h		;831a
	jr nc,prioridad_alta		;831c   ; 0xA4xx o mas: prioridad alta
	ld a,002h		;831e
	jr musica_empieza		;8320   ; empieza
prioridad_alta:		; 0x1F
	ld a,01fh		;8322   ; 0x1F
musica_empieza:		; la cabecera (0x12 bytes) a 0x9FC2 y cada canal que use (bits de 0x9FC2) con su prioridad (0x83D0)
	ld (09fc1h),a		;8324   ; 0x9FC1 = prioridad
	ld (09ff9h),hl		;8327   ; 0x9FF9 = la cabecera
	ld hl,09fc0h		;832a   ; si se estaba bajando el volumen, se para (0x8D1C)
	bit 0,(hl)		;832d
	call nz,L_8D1C		;832f   ; bajando: se para
	ld hl,09fc0h		;8332
	res 0,(hl)		;8335
	res 4,(hl)		;8337   ; sin subir
	ld hl,(09ff9h)		;8339   ; la cabecera
	ld de,09fc2h		;833c
	ld bc,00012h		;833f
	ldir		;8342   ; 0x12 bytes
	ld ix,09fc4h		;8344   ; IX = los desplazamientos de cada canal en la cabecera
	ld hl,09fc2h		;8348   ; bit del canal 1 (0x8430)
	ld a,(hl)			;834b
	ld de,(09ffbh)		;834c   ; DE = los datos
	call bit_canal1		;8350   ; su bit
	jr z,musica_canal2		;8353   ; no lo usa: el canal 2
	inc hl			;8355   ; su prioridad en la cabecera
	ld a,(hl)			;8356   ; la prioridad del canal y el canal 0x9DD9
	ld hl,09dd9h		;8357
	call canal_empieza		;835a   ; empieza
	inc ix		;835d   ; el desplazamiento del siguiente
	inc ix		;835f
musica_canal2:		; canal 2 (0x9E16)
	call bit_canal_sig		;8361   ; su bit
	jr z,musica_canal3		;8364   ; no lo usa
	inc hl			;8366
	ld a,(hl)			;8367
	ld hl,09e16h		;8368
	call canal_empieza		;836b   ; empieza
	inc ix		;836e
	inc ix		;8370
musica_canal3:		; canal 3 (0x9E53)
	call bit_canal_sig		;8372   ; su bit
	jr z,musica_canal4		;8375   ; no lo usa
	inc hl			;8377
	ld a,(hl)			;8378
	ld hl,09e53h		;8379
	call canal_empieza		;837c   ; empieza
	inc ix		;837f
	inc ix		;8381
musica_canal4:		; canal 4 (0x9E90)
	call bit_canal_sig		;8383   ; su bit
	jr z,musica_canal5		;8386   ; no lo usa
	inc hl			;8388
	ld a,(hl)			;8389
	ld hl,09e90h		;838a
	call canal_empieza		;838d   ; empieza
	inc ix		;8390
	inc ix		;8392
musica_canal5:		; canal 5 (0x9ECD)
	call bit_canal_sig		;8394   ; su bit
	jr z,musica_canal6		;8397   ; no lo usa
	inc hl			;8399
	ld a,(hl)			;839a
	ld hl,09ecdh		;839b
	call canal_empieza		;839e   ; empieza
	inc ix		;83a1
	inc ix		;83a3
musica_canal6:		; canal 6 (0x9F0A)
	call bit_canal_sig		;83a5   ; su bit
	jr z,musica_canal7		;83a8   ; no lo usa
	inc hl			;83aa
	ld a,(hl)			;83ab
	ld hl,09f0ah		;83ac
	call canal_empieza		;83af   ; empieza
	inc ix		;83b2
	inc ix		;83b4
musica_canal7:		; canal 7 (0x9F47)
	call bit_canal_sig		;83b6   ; su bit
	jr z,musica_canal8		;83b9   ; no lo usa
	inc hl			;83bb
	ld a,(hl)			;83bc
	ld hl,09f47h		;83bd
	call canal_empieza		;83c0   ; empieza
	inc ix		;83c3
	inc ix		;83c5
musica_canal8:		; canal 8 (0x9F84)
	call bit_canal_sig		;83c7   ; su bit
	ret z			;83ca   ; no lo usa
	inc hl			;83cb
	ld a,(hl)			;83cc
	ld hl,09f84h		;83cd   ; el canal 8
canal_empieza:		; si la prioridad A es menor que la del canal (HL), no se toca; si no, el canal se prepara para los datos de esta musica
	ld b,(hl)			;83d0   ; prioridad del canal
	cp b			;83d1
	ret c			;83d2   ; menor: no se toca
	call canal_calla		;83d3   ; el canal se calla (0x8DBF)
	ex de,hl			;83d6
	ld (de),a			;83d7   ; la prioridad del canal...
	dec de			;83d8
	ld hl,09fc1h		;83d9   ; la prioridad
	ld a,(hl)			;83dc
	ld (de),a			;83dd   ; ...y la de la musica delante
	inc de			;83de
	inc de			;83df
	ld hl,(09ff9h)		;83e0   ; los datos del canal: la musica + el desplazamiento de la cabecera
	ld c,(ix+000h)		;83e3
	ld b,(ix+001h)		;83e6
	add hl,bc			;83e9   ; HL = la musica + desplazamiento
	ex de,hl			;83ea
	ld (hl),e			;83eb
	inc hl			;83ec
	ld (hl),d			;83ed   ; el puntero
	inc hl			;83ee   ; contador a 1
	ld (hl),001h		;83ef
	inc hl			;83f1
	ex de,hl			;83f2
	ld bc,00028h		;83f3   ; 0x28 bytes a 0
	call borra_bc		;83f6   ; 0x28 bytes a 0
	ex de,hl			;83f9
	ld de,(09ffbh)		;83fa   ; el numero de la musica (+0x2E)
	ld (hl),e			;83fe
	inc hl			;83ff
	ld (hl),d			;8400   ; +0x2E/+0x2F = el numero
	inc hl			;8401
	ex de,hl			;8402
	call borra_12		;8403   ; 12 bytes mas a 0
	ld de,(09ffbh)		;8406
	call registro_musica		;840a   ; el bit del canal en el registro de canales (0x8E03)
	ld a,(09ffdh)		;840d
	or (hl)			;8410
	ld (hl),a			;8411   ; el bit del canal, en el registro
	ex de,hl			;8412
	set 2,(hl)		;8413   ; bit 2: en marcha
	ret			;8415
borra_12:		; 12 bytes a 0 desde DE
	ld bc,0000ch		;8416   ; 12
borra_bc:		; BC bytes a 0 desde DE
	ld h,d			;8419   ; el primero a 0 y ldir
	ld l,e			;841a
	inc de			;841b
	ld (hl),000h		;841c   ; el primero a 0
	ldir		;841e   ; el resto
	ret			;8420
canal_calla:		; 0x8DBF con IX = el canal
	push af			;8421
	push ix		;8422
	push hl			;8424
	pop ix		;8425   ; IX = HL - 1
	dec ix		;8427   ; IX = HL - 1
	call canal_suelta		;8429   ; lo suelta (0x8DBF)
	pop ix		;842c
	pop af			;842e
	ret			;842f
bit_canal1:		; 0x9FD9 = 1 y 0x9FFD = 0x80: el bit del primer canal
	ld a,001h		;8430   ; 1
	ld (09fd9h),a		;8432
	rrca			;8435   ; A = 0x80
	ld (09ffdh),a		;8436   ; 0x9FFD = 0x80
	jr bit_canal		;8439
bit_canal_sig:		; el bit del canal siguiente (0x9FD9 a la izquierda, 0x9FFD a la derecha)
	ld a,(09fd9h)		;843b   ; el siguiente
	rlca			;843e
	ld (09fd9h),a		;843f   ; 0x9FD9 = el bit de la mascara
	ld a,(09ffdh)		;8442
	rrca			;8445
	ld (09ffdh),a		;8446   ; 0x9FFD = el bit del registro
bit_canal:		; Z si la musica no usa este canal
	ld hl,09fc2h		;8449   ; la mascara de la cabecera
	and (hl)			;844c
	ret			;844d
sonido_844E:		; 0xC8A7
	call L_8D1C		;844e   ; todo callado
	jp todo_calla		;8451
orden_ef0f:		; 0xEF0F: nada
	ret			;8454
sube_volumen:		; 0x9FC0: bit 4 (subiendo), sin 0 ni 7; 0x9FD6 = 0x400
	ld hl,09fc0h		;8455   ; bits
	set 4,(hl)		;8458   ; subiendo
	res 0,(hl)		;845a   ; no bajando
	res 7,(hl)		;845c   ; sin el bit 7
	ld hl,00400h		;845e   ; 0x9FD6
	ld (09fd6h),hl		;8461
	ret			;8464
orden_ef0c:		; baja el volumen (si no se estaba bajando ya): bit 7 y, si se estaba bajando, bit 5
	ld hl,09fc0h		;8465   ; bit 7: ya
	bit 7,(hl)		;8468
	ret nz			;846a   ; ya se baja: nada
	set 7,(hl)		;846b   ; bit 7
	bit 0,(hl)		;846d
	jr z,baja_908		;846f   ; no se bajaba: 0x908
	set 5,(hl)		;8471   ; se bajaba: bit 5
	jr baja_908		;8473
orden_ef0d:		; bit 7 y baja de golpe
	set 7,(hl)		;8475   ; bit 7
	jr orden_ef00		;8477
baja_908:		; bajada 0x0908
	ld hl,00908h		;8479   ; 0x0908
	jr baja_volumen		;847c
orden_ef00:		; bajada 0x080E (tambien 0xEF01 y 0xEF02)
	ld hl,0080eh		;847e   ; 0x080E
	jr baja_volumen		;8481
orden_ef03:		; bajada 0x0814
	ld hl,00814h		;8483   ; 0x0814
	jr baja_volumen		;8486
orden_ef04:		; bajada 0x081A
	ld hl,0081ah		;8488   ; 0x081A
baja_volumen:		; 0x9FD4 = la velocidad; bit 0 (bajando), sin el 4; 0x9FD6 = 0
	ld (09fd4h),hl		;848b   ; la velocidad
	ld hl,09fc0h		;848e   ; bit 0
	set 0,(hl)		;8491
	res 4,(hl)		;8493   ; sin subir
	ld hl,09fd6h		;8495   ; 0x9FD6 = 0
	xor a			;8498
	ld (hl),a			;8499
	inc hl			;849a
	ld (hl),a			;849b
	ret			;849c
orden_ef0b:		; sigue despues de la pausa: devuelve los volumenes guardados (0x84BC) y, segun el bit 7, todo callado o subiendo
	ld hl,09fc0h		;849d   ; sin pausa
	res 1,(hl)		;84a0   ; bit 1 = 0: sin pausa
	bit 5,(hl)		;84a2   ; bit 5: se quitan el 5 y el 7
	jr z,orden_ef0b2		;84a4   ; sin el bit 5
	res 5,(hl)		;84a6
	res 7,(hl)		;84a8   ; bit 7 = 0
orden_ef0b2:		; bit 7?
	ld a,(09fc0h)		;84aa   ; bit 7
	bit 7,a		;84ad
	jr nz,orden_ef0b3		;84af   ; bit 7: a 0x84B7
	call devuelve_volumenes		;84b1
	jp sonido_844E		;84b4   ; y se para todo? (0x844E)
orden_ef0b3:		; y sube
	call devuelve_volumenes		;84b7   ; los volumenes
	jr sube_volumen		;84ba
devuelve_volumenes:		; los nibbles guardados en 0x9FF2/0x9FF3 a los canales 1-3, y 0x9FF1 al registro del SCC (0xB8AF)
	ld a,(09de5h)		;84bc   ; canal 1
	ld e,a			;84bf
	ld a,(09ff2h)		;84c0
	and 00fh		;84c3
	or e			;84c5   ; nibble bajo de 0x9FF2 al canal 1
	ld (09de5h),a		;84c6
	ld a,(09e22h)		;84c9   ; canal 2
	ld e,a			;84cc
	ld a,(09ff2h)		;84cd
	and 0f0h		;84d0
	rrca			;84d2
	rrca			;84d3
	rrca			;84d4
	rrca			;84d5
	or e			;84d6   ; nibble alto de 0x9FF2 al canal 2
	ld (09e22h),a		;84d7
	ld a,(09e5fh)		;84da   ; canal 3
	ld e,a			;84dd
	ld a,(09ff3h)		;84de
	and 00fh		;84e1
	or e			;84e3   ; nibble bajo de 0x9FF3 al canal 3
	ld (09e5fh),a		;84e4
	di			;84e7   ; banco 0x80: los registros del SCC
	call 0c2edh		;84e8   ; -> f04 registros_banco
	ld a,080h		;84eb
	ld (0b000h),a		;84ed   ; banco 0x80 en 0xA000: los registros del SCC
	ld a,(09ff1h)		;84f0   ; 0x9FF1 al registro de canales del SCC
	ld (0b8afh),a		;84f3
	ld a,007h		;84f6
	ld (0b000h),a		;84f8   ; banco 7 otra vez
	call 0c2fbh		;84fb   ; -> f04 ram_escribible
	ld a,0ffh		;84fe   ; 0x9FE0, 0x9FE1 = 0xFF
	ld hl,09fe0h		;8500
	ld (hl),a			;8503   ; 0x9FE0 = 0xFF
	inc hl			;8504
	ld (hl),a			;8505   ; 0x9FE1 = 0xFF
	jp scc_escribe		;8506   ; al SCC
orden_ef0a:		; pausa: guarda los volumenes de los canales 1-3 (0x9FF2/0x9FF3) y los deja a 0
	ld hl,09fc0h		;8509   ; bit 1: pausa
	set 1,(hl)		;850c
	bit 0,(hl)		;850e   ; bajando?
	jr z,orden_ef0a2		;8510
	res 0,(hl)		;8512   ; deja de bajar
orden_ef0a2:		; canal 1
	ld a,(09de5h)		;8514   ; su nibble bajo
	ld d,a			;8517
	and 00fh		;8518
	ld (09ff2h),a		;851a   ; 0x9FF2 nibble bajo = el del canal 1
	ld a,d			;851d
	and 0f0h		;851e
	ld (09de5h),a		;8520   ; el canal 1 sin volumen
	ld a,(09e22h)		;8523   ; canal 2
	ld d,a			;8526
	and 00fh		;8527
	rlca			;8529
	rlca			;852a
	rlca			;852b
	rlca			;852c
	ld e,a			;852d   ; E = el del canal 2, en el nibble alto
	ld a,(09ff2h)		;852e
	or e			;8531
	ld (09ff2h),a		;8532   ; 0x9FF2 nibble alto
	ld a,d			;8535
	and 0f0h		;8536
	ld (09e22h),a		;8538   ; el canal 2 sin volumen
	ld a,(09e5fh)		;853b   ; canal 3
	ld d,a			;853e
	and 00fh		;853f
	ld (09ff3h),a		;8541   ; 0x9FF3 = el del canal 3
	ld a,d			;8544
	and 0f0h		;8545
	ld (09e5fh),a		;8547   ; el canal 3 sin volumen
	ld a,(09de4h)		;854a   ; sin el bit 4 en los tres
	res 4,a		;854d
	ld (09de4h),a		;854f   ; canal 1
	ld a,(09e21h)		;8552
	res 4,a		;8555
	ld (09e21h),a		;8557   ; canal 2
	ld a,(09e5eh)		;855a
	res 4,a		;855d
	ld (09e5eh),a		;855f   ; canal 3
todo_calla:		; 0x9235 y el SCC callado
	call L_9235		;8562   ; 0x9235
scc_calla:		; los registros 0xB8AA-0xB8AF del SCC a 0 (volumenes y canales)
	di			;8565
	call 0c2edh		;8566   ; -> f04 registros_banco | banco 0x80
	ld a,080h		;8569
	ld (0b000h),a		;856b   ; banco 0x80 en 0xA000
	push hl			;856e
	ld hl,00000h		;856f   ; 0xB8AA-0xB8AF a 0
	ld (0b8aah),hl		;8572   ; volumen de los canales 1-2? (0xB8AA-0xB8AB)
	ld (0b8ach),hl		;8575
	ld (0b8aeh),hl		;8578   ; 0xB8AE-0xB8AF
	pop hl			;857b
	ld a,007h		;857c   ; banco 7 otra vez
	ld (0b000h),a		;857e
	call 0c2fbh		;8581   ; -> f04 ram_escribible
	ret			;8584
sonido_cada_cuadro:		; desde la interrupcion del cargador (0xC0BA, con los bancos 6-7)
	ld a,(0dbc0h)		;8585   ; 0xDBC0: cuenta atras
	or a			;8588
	jr z,cada_cuadro_musica		;8589   ; a 0: nada
	dec a			;858b
	ld (0dbc0h),a		;858c   ; - 1
cada_cuadro_musica:		; si 0xA000 dice que se movieron musicas, cada canal corrige su puntero (0x85D4)
	ld a,(0a000h)		;858f   ; 0xA000
	or a			;8592
	jp z,musica_cuadro		;8593   ; no: el cuadro de musica
	xor a			;8596   ; una vez
	ld (0a000h),a		;8597   ; 0xA000 = 0
	ld ix,09dd8h		;859a   ; los 8 canales
	call canal_reloca		;859e   ; canal 1
	ld ix,09e15h		;85a1
	call canal_reloca		;85a5   ; canal 2
	ld ix,09e52h		;85a8
	call canal_reloca		;85ac   ; canal 3
	ld ix,09e8fh		;85af
	call canal_reloca		;85b3   ; canal 4
	ld ix,09ecch		;85b6
	call canal_reloca		;85ba   ; canal 5
	ld ix,09f09h		;85bd
	call canal_reloca		;85c1   ; canal 6
	ld ix,09f46h		;85c4
	call canal_reloca		;85c8   ; canal 7
	ld ix,09f83h		;85cb
	call canal_reloca		;85cf   ; canal 8
	jr musica_cuadro		;85d2   ; y el cuadro de musica
canal_reloca:		; busca la musica del canal (+0x2E/+0x2F) y, si se movio, le resta lo que se movio a su puntero
	ld hl,0a042h		;85d4   ; las 16 musicas
	ld de,0000ah		;85d7   ; 10 bytes cada una
	ld b,010h		;85da
canal_reloca2:		; una
	ld a,(hl)			;85dc   ; el numero
	cp (ix+02eh)		;85dd
	jr nz,canal_reloca3		;85e0   ; no es esta
	inc hl			;85e2
	ld a,(hl)			;85e3
	dec hl			;85e4
	cp (ix+02fh)		;85e5
	jr z,canal_reloca4		;85e8   ; es esta
canal_reloca3:		; la siguiente
	add hl,de			;85ea   ; +10
	djnz canal_reloca2		;85eb
	jp canal_fin		;85ed   ; no esta: el canal se calla
canal_reloca4:		; movida?
	dec hl			;85f0   ; el estado
	dec hl			;85f1
	bit 1,(hl)		;85f2
	ret z			;85f4   ; no se movio: nada
	push hl			;85f5   ; lo que se movio (+8)
	dec de			;85f6
	dec de			;85f7
	add hl,de			;85f8   ; HL = +8 de la entrada
	ld a,(ix+002h)		;85f9   ; el puntero (+2/+3) menos eso
	sub (hl)			;85fc
	ld (ix+002h),a		;85fd   ; +2 - lo movido (byte bajo)
	inc hl			;8600
	ld a,(ix+003h)		;8601   ; el byte alto
	sbc a,(hl)			;8604
	ld (ix+003h),a		;8605   ; con acarreo
	dec hl			;8608
	ld a,(ix+017h)		;8609   ; y el puntero de la repeticion (+0x17/+0x18)
	sub (hl)			;860c
	ld (ix+017h),a		;860d   ; +0x17 - lo movido
	inc hl			;8610
	ld a,(ix+018h)		;8611
	sbc a,(hl)			;8614
	ld (ix+018h),a		;8615   ; con acarreo
	dec hl			;8618
	ld a,(ix+007h)		;8619   ; y el de vuelta (+7/+8)
	sub (hl)			;861c
	ld (ix+007h),a		;861d   ; +7 - lo movido
	inc hl			;8620
	ld a,(ix+008h)		;8621
	sbc a,(hl)			;8624
	ld (ix+008h),a		;8625   ; con acarreo
	pop hl			;8628
	ret			;8629
musica_cuadro:		; cada cuadro: el PSG R7, la pausa, bajar o subir el volumen y los 8 canales (0x86D1); despues al PSG y al SCC (0x9235)
	ld a,(09fd8h)		;862a   ; 0x9FD8: el R7 del PSG
	call psg_r7_pon		;862d   ; al PSG
	ld a,(09fc0h)		;8630   ; en pausa: nada
	bit 1,a		;8633
	ret nz			;8635   ; pausa
	ld a,(09fc0h)		;8636   ; bajando el volumen
	bit 0,a		;8639
	call nz,baja_general		;863b   ; 0x9FC0 bit 0: bajando
	ld a,(09fc0h)		;863e   ; subiendo
	bit 4,a		;8641
	call nz,sube_general		;8643   ; bit 4: subiendo
	ld a,080h		;8646   ; canal 1: bit 0x80 del registro de canales, bit 1 de la cuenta
	ld (09ffdh),a		;8648   ; 0x9FFD = 0x80
	ld a,001h		;864b
	ld (09fd9h),a		;864d   ; 0x9FD9 = 1
	ld ix,09dd8h		;8650
	call canal_cuadro		;8654   ; el canal 1
	ld a,040h		;8657   ; canal 2
	ld (09ffdh),a		;8659
	ld a,002h		;865c
	ld (09fd9h),a		;865e   ; 0x9FD9 = 2
	ld ix,09e15h		;8661
	call canal_cuadro		;8665   ; el canal 2
	ld a,020h		;8668   ; canal 3
	ld (09ffdh),a		;866a
	ld a,004h		;866d
	ld (09fd9h),a		;866f   ; 0x9FD9 = 4
	ld ix,09e52h		;8672
	call canal_cuadro		;8676   ; el canal 3
	ld a,010h		;8679   ; canal 4
	ld (09ffdh),a		;867b
	ld a,008h		;867e
	ld (09fd9h),a		;8680   ; 0x9FD9 = 8
	ld ix,09e8fh		;8683
	call canal_cuadro		;8687   ; el canal 4
	ld a,008h		;868a   ; canal 5
	ld (09ffdh),a		;868c
	ld a,010h		;868f
	ld (09fd9h),a		;8691   ; 0x9FD9 = 0x10
	ld ix,09ecch		;8694
	call canal_cuadro		;8698   ; el canal 5
	ld a,004h		;869b   ; canal 6
	ld (09ffdh),a		;869d
	ld a,020h		;86a0
	ld (09fd9h),a		;86a2   ; 0x9FD9 = 0x20
	ld ix,09f09h		;86a5
	call canal_cuadro		;86a9   ; el canal 6
	ld a,002h		;86ac   ; canal 7
	ld (09ffdh),a		;86ae
	ld a,040h		;86b1
	ld (09fd9h),a		;86b3   ; 0x9FD9 = 0x40
	ld ix,09f46h		;86b6
	call canal_cuadro		;86ba   ; el canal 7
	ld a,001h		;86bd   ; canal 8
	ld (09ffdh),a		;86bf
	ld a,080h		;86c2
	ld (09fd9h),a		;86c4   ; 0x9FD9 = 0x80
	ld ix,09f83h		;86c7
	call canal_cuadro		;86cb   ; el canal 8
	jp L_9235		;86ce   ; a los chips
canal_cuadro:		; si el canal esta en marcha, 0x86D9
	ld a,(ix+000h)		;86d1   ; +0: en marcha
	or a			;86d4
	call nz,canal_paso		;86d5   ; en marcha: un paso
	ret			;86d8
canal_paso:		; cuenta atras de la nota (+4, con +0x2C para las largas); al acabar, lee la siguiente; si no, los efectos (0x88EF)
	dec (ix+004h)		;86d9   ; +4: cuadros de la nota
	ld a,(ix+004h)		;86dc
	cp 0ffh		;86df   ; 0xFF: una vuelta de +0x2C
	jr z,canal_paso_largo		;86e1
	cp 000h		;86e3   ; 0: la siguiente nota
	jr z,canal_lee		;86e5
	jp canal_efectos		;86e7
canal_paso_largo:		; +0x2C - 1
	dec (ix+02ch)		;86ea   ; las vueltas
	jp canal_efectos		;86ed
canal_lee:		; si quedan vueltas, sigue; si no, los datos de (+2/+3)
	ld a,(ix+02ch)		;86f0   ; vueltas?
	or a			;86f3
	jp nz,canal_efectos		;86f4
	ld l,(ix+002h)		;86f7   ; el puntero de los datos
	ld h,(ix+003h)		;86fa
canal_byte:		; 0xFF = fin (0x8D73); 0xD0 o mas = orden (0x8E1C); menos = nota segun el modo (+9)
	ld a,(hl)			;86fd   ; 0xFF: el canal acaba
	cp 0ffh		;86fe
	jp z,canal_fin		;8700
	cp 0d0h		;8703   ; 0xD0-0xFE: orden
	jr c,canal_nota		;8705   ; menos de 0xD0: nota
	call orden_datos		;8707   ; la orden
	inc hl			;870a   ; el byte siguiente
	jp canal_byte		;870b   ; y otra vez
canal_nota:		; segun +9: bit 0 nota de tono, bit 1 nota de ruido/volumen, bits 2-4 bateria
	bit 0,(ix+009h)		;870e   ; bit 0
	jp nz,nota_tono		;8712   ; bit 0: tono
	bit 1,(ix+009h)		;8715   ; bit 1
	jp nz,nota_ruido		;8719   ; bit 1: ruido / volumen
	ld a,(ix+009h)		;871c   ; bits 2-4
	and 01ch		;871f
	jp nz,nota_bateria		;8721   ; bateria
	ret			;8724   ; ningun modo: nada
nota_tono:		; nibble bajo = duracion (* +0x14, el tempo); nibble alto = tono (0-0x0B, 0x0C o mas silencio)
	ld a,(hl)			;8725   ; la duracion
	and 00fh		;8726
	ld b,a			;8728   ; B = la duracion
	ld a,(ix+014h)		;8729   ; el tempo (+0x14)
	jr z,nota_tono4		;872c   ; duracion 0: el tempo tal cual
	ld e,a			;872e   ; E = el tempo
nota_tono2:		; duracion * tempo (con +0x2C de acarreo)
	add a,e			;872f   ; suma
	jr nc,nota_tono3		;8730   ; sin acarreo
	inc (ix+02ch)		;8732   ; acarreo a +0x2C
nota_tono3:		; el siguiente
	djnz nota_tono2		;8735   ; B veces
nota_tono4:		; +4 = cuadros; el tono
	ld (ix+004h),a		;8737   ; +4
	ld a,(hl)			;873a   ; nibble alto
	and 0f0h		;873b
	rrca			;873d
	rrca			;873e
	rrca			;873f
	rrca			;8740
	call puntero_sig		;8741   ; el puntero avanza
	bit 7,(ix+009h)		;8744   ; bit 7 de +9: solo la duracion
	ret nz			;8748
	cp 00ch		;8749   ; 0x0C o mas: silencio
	jr nc,nota_silencio		;874b
	ld hl,0878dh		;874d   ; el periodo del tono de 0x878D
	ld e,a			;8750
	ld d,000h		;8751
	add hl,de			;8753   ; la entrada del tono
	ld l,(hl)			;8754   ; L = el periodo
	ld h,000h		;8755
	ld a,(ix+016h)		;8757   ; desplazado +0x16 veces (la octava)
	or a			;875a
	jr z,nota_periodo		;875b   ; octava 0: tal cual
	ld b,a			;875d   ; B = cuantas veces
nota_octava:		; * 2
	add hl,hl			;875e   ; * 2
	djnz nota_octava		;875f
nota_periodo:		; +0x10/+0x11 = periodo; +0x12 = volumen (+0x15, bajado si se esta apagando)
	ld (ix+010h),l		;8761   ; periodo
	ld (ix+011h),h		;8764
	ld e,(ix+015h)		;8767   ; volumen
	ld a,(09fc0h)		;876a   ; bajando o subiendo: 0x8D3A
	and 011h		;876d
	call nz,volumen_general		;876f
	ld (ix+012h),e		;8772
	ld a,(ix+00dh)		;8775   ; +0x0D: nota nueva
	and 0f0h		;8778
	ld (ix+00dh),a		;877a
	set 1,(ix+00dh)		;877d
	jp nota_suena0		;8781   ; a sonar (0x885F)
nota_silencio:		; +0x0D sin nota
	ld a,(ix+00dh)		;8784   ; el nibble bajo a 0
	and 0f0h		;8787   ; nibble bajo a 0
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


nota_ruido:		; notas del modo 2: segun +0x0D, volumen y periodo del byte o de dos
	ld a,(ix+00dh)		;879a   ; +0x0D bits 0-1
	and 003h		;879d
	jr z,nota_duracion		;879f   ; 0: solo la duracion
	cp 001h		;87a1
	jr z,nota_ruido4		;87a3   ; 1: solo volumen
	ld a,(hl)			;87a5   ; el byte
	bit 6,(ix+00eh)		;87a6   ; +0x0E bit 6: solo periodo
	jr nz,nota_ruido2		;87aa   ; bit 6: solo periodo
	bit 5,(ix+00eh)		;87ac   ; bit 5: periodo de 4 bits
	jr nz,nota_ruido3		;87b0   ; bit 5: periodo de 4 bits
	and 0f0h		;87b2   ; nibble alto = volumen, el resto y el byte siguiente = periodo
	ld b,a			;87b4   ; B = volumen * 16
	xor (hl)			;87b5
	ld d,a			;87b6   ; D = el nibble bajo: parte alta del periodo
	inc hl			;87b7
	ld a,(hl)			;87b8
	ld (ix+010h),a		;87b9   ; +0x10 = el byte siguiente (bajo)
	ld (ix+011h),d		;87bc   ; +0x11 = el nibble (alto)
	ld a,b			;87bf
	rrca			;87c0
	rrca			;87c1
	rrca			;87c2
	rrca			;87c3
	ld b,a			;87c4   ; B = el volumen (0-15)
	jr nota_volumen		;87c5   ; a ponerlo
nota_ruido2:		; periodo de un byte
	ld (ix+010h),a		;87c7   ; +0x10
	jr nota_volumen3		;87ca
nota_ruido3:		; volumen y periodo de 4 bits
	and 0f0h		;87cc   ; volumen
	rrca			;87ce
	rrca			;87cf
	rrca			;87d0
	rrca			;87d1
	ld b,a			;87d2   ; B = el volumen
	ld a,(hl)			;87d3   ; periodo
	and 00fh		;87d4
	ld (ix+011h),a		;87d6   ; +0x11 = el periodo
	jr nota_volumen		;87d9   ; a ponerlo
nota_ruido4:		; solo volumen
	ld a,(hl)			;87db   ; nibble bajo
	and 00fh		;87dc
	ld b,a			;87de   ; B = el volumen
nota_volumen:		; canales 1-3 con +0x0D bit 2: volumen 0x10 (envolvente)
	ld a,(09fd9h)		;87df   ; canal del PSG?
	cp 008h		;87e2
	jr nc,nota_volumen2		;87e4   ; SCC (0x9FD9 >= 8): tal cual
	bit 2,(ix+00dh)		;87e6
	jr z,nota_volumen2		;87ea   ; sin envolvente: tal cual
	ld b,010h		;87ec
nota_volumen2:		; + 2
	inc b			;87ee   ; +2
	inc b			;87ef
	ld (ix+012h),b		;87f0   ; +0x12 = el volumen
nota_volumen3:		; bajando o subiendo, y a sonar
	ld e,(ix+012h)		;87f3   ; +0x12
	ld a,(09fc0h)		;87f6
	and 011h		;87f9
	call nz,volumen_general		;87fb   ; bajando o subiendo: lo corrige
	ld (ix+012h),e		;87fe   ; corregido
	call nota_suena0		;8801   ; a sonar
nota_duracion:		; la duracion (+0x13) a +4
	bit 7,(ix+009h)		;8804   ; sin bit 7
	ret nz			;8808   ; bit 7: ya esta
	call puntero_sig		;8809
	ld a,(ix+013h)		;880c   ; +0x13
	ld (ix+004h),a		;880f   ; +4 = la duracion
	ret			;8812
nota_bateria:		; modo bateria: la duracion (0x8725) y la secuencia del golpe de la tabla (0x9B5A o 0x9C37 segun +0x29)
	set 7,(ix+009h)		;8813   ; bit 7: solo duracion
	call nota_tono		;8817   ; la duracion
	ld b,a			;881a   ; B = el golpe
	call bateria_tabla		;881b   ; la tabla
	ld a,b			;881e   ; la entrada del golpe
	add a,a			;881f
	ld e,a			;8820
	ld d,000h		;8821
	add hl,de			;8823   ; HL = la tabla + golpe * 2
	ld e,(hl)			;8824
	inc hl			;8825
	ld d,(hl)			;8826
	ex de,hl			;8827   ; HL = la secuencia
	ld a,(hl)			;8828   ; el primer byte
nota_bateria2:		; la secuencia como datos del canal; vuelve con +0x17/+0x18
	set 1,(ix+009h)		;8829   ; bit 1
	call canal_byte		;882d   ; lee
	res 1,(ix+009h)		;8830   ; sin el modo
	res 7,(ix+009h)		;8834   ; ni el bit 7
	ld a,(ix+013h)		;8838   ; la duracion de la secuencia
	ld (ix+019h),a		;883b   ; +0x19 = cuadros
	inc hl			;883e   ; +0x17/+0x18: por donde seguir
	ld (ix+017h),l		;883f
	ld (ix+018h),h		;8842
	set 0,(ix+00eh)		;8845   ; +0x0E bit 0: secuencia en marcha
	ret			;8849
bateria_tabla:		; HL = 0x9B5A (+0x29 = 1) o 0x9C37
	ld a,(ix+029h)		;884a   ; +0x29
	cp 001h		;884d
	ld hl,09b5ah		;884f
	ret z			;8852   ; 1: 0x9B5A
	ld hl,09c37h		;8853   ; si no: 0x9C37
	ret			;8856
puntero_sig:		; HL + 1 a +2/+3
	inc hl			;8857   ; +1
	ld (ix+002h),l		;8858
	ld (ix+003h),h		;885b   ; +2/+3 = HL
	ret			;885e
nota_suena0:		; la nota empieza a sonar: contadores de efectos a 0 y el volumen
	call periodo_pon		;885f   ; 0x8965
	res 4,(ix+00eh)		;8862   ; bits de los efectos a 0
	bit 4,(ix+03ch)		;8866
	jr z,L_8870		;886a
	set 6,(ix+03ch)		;886c
L_8870:
	res 5,(ix+03ch)		;8870
	ld a,(ix+00fh)		;8874   ; +0x0F sin los bits 3 y 5
	and 0d7h		;8877
	ld (ix+00fh),a		;8879
	xor a			;887c   ; contadores a 0
	ld (ix+01dh),a		;887d
	ld (ix+01eh),a		;8880
	ld (ix+031h),a		;8883   ; +0x31
	ld (ix+033h),a		;8886   ; +0x33
	res 6,(ix+030h)		;8889   ; +0x30 sin los bits 6...
	res 7,(ix+030h)		;888d   ; ...7...
	res 7,(ix+00dh)		;8891   ; +0x0D sin el bit 7
	res 5,(ix+030h)		;8895   ; +0x30 sin el 5...
	res 3,(ix+030h)		;8899   ; ...y el 3
	ld (ix+01fh),a		;889d   ; +0x1F
	ld (ix+020h),a		;88a0   ; +0x20
	set 2,(ix+00fh)		;88a3   ; +0x0F bit 2
	ld a,(ix+012h)		;88a7   ; el volumen
	bit 7,(ix+00eh)		;88aa   ; +0x0E bit 7: menos +0x15
	jr z,nota_suena2		;88ae
	ld e,(ix+015h)		;88b0
	sub e			;88b3   ; volumen - +0x15
	call m,cero		;88b4   ; negativo: 0
nota_suena2:		; +0x0C = volumen
	ld (ix+00ch),a		;88b7   ; +0x0C
	set 1,(ix+030h)		;88ba   ; +0x30 bit 1
	ld a,(09fd9h)		;88be   ; canal del PSG con envolvente: nada mas
	cp 008h		;88c1
	jr nc,nota_suena3		;88c3   ; SCC: sigue
	bit 2,(ix+00dh)		;88c5
	ret nz			;88c9   ; PSG con envolvente: nada
nota_suena3:		; +0x30 bit 0: sin cambio de onda
	bit 0,(ix+030h)		;88ca   ; +0x30 bit 0
	jr z,nota_suena4		;88ce   ; bit 0 a 0: a 0x88DD
	res 2,(ix+030h)		;88d0
	res 1,(ix+030h)		;88d4   ; sin los bits 1...
	res 2,(ix+00fh)		;88d8   ; ...ni el 2 de +0x0F
	ret			;88dc
nota_suena4:		; +0x0F bit 1: volumen de +0x25
	bit 1,(ix+00fh)		;88dd   ; bit 1
	ret z			;88e1   ; no: nada
	ld a,(ix+025h)		;88e2   ; +0x25
	ld (ix+00ch),a		;88e5
	res 2,(ix+00fh)		;88e8   ; +0x0F sin el bit 2
	ret			;88ec
cero:		; A = 0
	xor a			;88ed   ; 0
	ret			;88ee
canal_efectos:		; mientras suena: vibrato, envolventes, portamento...
	bit 0,(ix+00eh)		;88ef   ; +0x0E bit 0: secuencia de bateria
	jp nz,bateria_paso		;88f3
	bit 4,(ix+03ch)		;88f6   ; +0x3C bit 4
	call nz,portamento		;88fa
	bit 2,(ix+00eh)		;88fd   ; +0x0E bit 2
	call nz,vibrato		;8901   ; vibrato (0x8980)
	bit 0,(ix+00fh)		;8904   ; envolvente de volumen (0x89CE)
	call nz,envolvente		;8908
	bit 6,(ix+00fh)		;890b   ; la otra envolvente (0x8B8F)
	call nz,envolvente_b		;890f
	bit 6,(ix+00dh)		;8912   ; +0x0D bit 6: 0x8C9E
	call nz,barrido		;8916
	ld a,(09fc0h)		;8919   ; bajando el volumen general: cada 0x9FD4+1 cuadros, el canal uno menos
	bit 0,a		;891c
	ret z			;891e   ; no baja: nada
	ld a,(ix+009h)		;891f
	bit 1,a		;8922
	ret nz			;8924   ; modo ruido: nada
	ld a,(09fd4h)		;8925
	ld b,a			;8928
	inc b			;8929   ; B = 0x9FD4 + 1
	inc (ix+02dh)		;892a   ; +0x2D: cuenta
	ld a,(ix+02dh)		;892d
	cp b			;8930
	ret nz			;8931   ; aun no
	xor a			;8932
	ld (ix+02dh),a		;8933   ; +0x2D = 0
	dec (ix+00ch)		;8936   ; volumen - 1 (sin bajar de 0)
	ret p			;8939   ; 0 o mas: vale
	ld (ix+00ch),a		;893a   ; negativo: 0
	ret			;893d
bateria_paso:		; la secuencia del golpe: el byte siguiente o, con 0xFF, se acaba
	dec (ix+019h)		;893e   ; +0x19: cuadros
	ret nz			;8941   ; aun no
	ld l,(ix+017h)		;8942   ; por donde iba
	ld h,(ix+018h)		;8945
	ld a,(hl)			;8948   ; el byte
	cp 0ffh		;8949   ; 0xFF: fin del golpe
	jr z,bateria_fin		;894b
	set 7,(ix+009h)		;894d   ; bit 7: solo duracion
	jp nota_bateria2		;8951   ; lo lee
bateria_fin:		; sin golpe y en silencio
	res 0,(ix+00eh)		;8954   ; +0x0E bit 0
	xor a			;8958
	ld (ix+00ch),a		;8959   ; volumen 0
	ld a,(ix+00dh)		;895c   ; sin nota
	and 0f0h		;895f
	ld (ix+00dh),a		;8961   ; sin nota
	ret			;8964
periodo_pon:		; +0x0A/+0x0B = periodo (+0x10/+0x11) + desafinado (+0x26 con +0x0E bit 1)
	ld e,(ix+010h)		;8965   ; periodo
	ld d,(ix+011h)		;8968
	bit 1,(ix+00eh)		;896b   ; desafinado?
	jr z,periodo_pon2		;896f   ; no
	ld a,(ix+026h)		;8971
	add a,e			;8974   ; + desafinado
	ld e,a			;8975
	jr nc,periodo_pon2		;8976   ; sin acarreo
	inc d			;8978   ; acarreo
periodo_pon2:		; +0x0A/+0x0B
	ld (ix+00ah),e		;8979   ; al canal
	ld (ix+00bh),d		;897c   ; +0x0B
	ret			;897f
vibrato:		; cada +0x1B cuadros (la primera vez +0x1A) el periodo sube y baja +0x1C
	inc (ix+01eh)		;8980   ; +0x1E: cuenta
	ld a,(ix+01eh)		;8983
	ld b,(ix+00eh)		;8986   ; +0x0E bit 4: ya empezo
	bit 4,b		;8989   ; bit 4: ya empezo
	jr nz,vibrato2		;898b
	bit 3,b		;898d
	jr z,vibrato2		;898f   ; sin espera (bit 3 a 0)
	cp (ix+01ah)		;8991   ; la espera inicial (+0x1A)
	ret nz			;8994   ; aun no
	ld (ix+01eh),000h		;8995   ; +0x1E = 0
	set 4,(ix+00eh)		;8999   ; empezado
	jr vibrato3		;899d
vibrato2:		; el ritmo (+0x1B)
	cp (ix+01bh)		;899f   ; +0x1B
	ret nz			;89a2
vibrato3:		; una vez arriba, otra abajo (+0x1D alterna)
	ld e,(ix+00ah)		;89a3   ; periodo
	ld d,(ix+00bh)		;89a6   ; DE = el periodo
	ld b,(ix+01ch)		;89a9   ; +0x1C: cuanto
	ld a,(ix+01dh)		;89ac   ; +0x1D se invierte
	cpl			;89af
	ld (ix+01dh),a		;89b0   ; +0x1D = el contrario
	and a			;89b3
	ld a,e			;89b4
	jr nz,vibrato_baja		;89b5   ; tocaba bajar
	add a,b			;89b7   ; sube
	ld e,a			;89b8
	jr nc,vibrato4		;89b9   ; sin acarreo
	inc d			;89bb   ; con acarreo
	jr vibrato4		;89bc   ; al canal
vibrato_baja:		; baja
	sub b			;89be   ; resta
	ld e,a			;89bf
	jr nc,vibrato4		;89c0   ; sin acarreo
	dec d			;89c2   ; con acarreo
vibrato4:		; al canal
	ld (ix+00ah),e		;89c3   ; periodo
	ld (ix+00bh),d		;89c6
	ld (ix+01eh),000h		;89c9   ; +0x1E = 0: otra espera
	ret			;89cd
envolvente:		; el volumen de la nota segun la envolvente (0x89E1), salvo en el PSG con envolvente por hardware
	ld a,(09fd9h)		;89ce   ; canal del PSG?
	cp 008h		;89d1
	jr nc,envolvente2		;89d3   ; SCC: si
	bit 2,(ix+00dh)		;89d5
	ret nz			;89d9   ; PSG con envolvente: no
envolvente2:		; +0x0C
	call envolvente_paso		;89da   ; el volumen
	ld (ix+00ch),e		;89dd   ; +0x0C = el volumen
	ret			;89e0
envolvente_paso:		; E = volumen: ataque, caida, sostenido, segunda caida y final segun los bits de +0x0F y +0x30
	ld e,(ix+00ch)		;89e1   ; volumen y cuenta (+0x1F)
	inc (ix+01fh)		;89e4
	ld b,(ix+01fh)		;89e7
	ld a,(ix+02ch)		;89ea   ; nota larga: sin final
	or a			;89ed
	jr nz,envolvente_fase		;89ee   ; nota larga
	ld a,(ix+024h)		;89f0   ; al llegar a +0x24 cuadros del final, al final (0x8ADE)
	cp (ix+004h)		;89f3
	call nc,envolvente_al_final		;89f6   ; quedan +0x24 cuadros o menos: al final
envolvente_fase:		; segun la fase: final, sostenido, caida, ataque...
	bit 5,(ix+00fh)		;89f9   ; +0x0F bit 5: final
	jp nz,envolvente_final		;89fd   ; final
	bit 3,(ix+00fh)		;8a00   ; bit 3
	jr nz,envolvente_sostiene		;8a04   ; sostenido
	bit 2,(ix+00fh)		;8a06   ; bit 2
	jr nz,envolvente_cae		;8a0a   ; caida
	bit 1,(ix+030h)		;8a0c   ; +0x30 bit 1
	jr nz,envolvente_ataque		;8a10   ; ataque
	bit 2,(ix+030h)		;8a12   ; +0x30 bit 2
	jr nz,envolvente_sube		;8a16   ; subida
	ld a,(ix+035h)		;8a18   ; volumen - +0x35, sin bajar de +0x34
	ld d,a			;8a1b
	ld a,e			;8a1c
	sub d			;8a1d
	jr c,envolvente_min		;8a1e   ; por debajo de 0: el minimo
	cp (ix+034h)		;8a20
	jr nc,envolvente_cuenta		;8a23   ; por encima de +0x34: vale
envolvente_min:		; +0x34
	ld a,(ix+034h)		;8a25   ; el minimo
envolvente_cuenta:		; a +0x25 cuadros, la fase siguiente
	ld e,a			;8a28   ; cuadros
	ld a,b			;8a29
	cp (ix+025h)		;8a2a
	ret nz			;8a2d   ; aun no
	set 2,(ix+030h)		;8a2e   ; +0x30 bit 2: fase de subida
	ret			;8a32
envolvente_sube:		; sube hasta +0x12 - +0x36
	ld a,(ix+012h)		;8a33   ; el tope
	sub (ix+036h)		;8a36
	ld c,a			;8a39   ; C = el tope
	ld a,e			;8a3a   ; + 1
	inc a			;8a3b
	ld e,a			;8a3c
	cp c			;8a3d
	ret c			;8a3e   ; no ha llegado
	set 2,(ix+00fh)		;8a3f   ; llego: caida
	ld (ix+01fh),000h		;8a43
	ld e,c			;8a47   ; E = el tope
	ret			;8a48
envolvente_ataque:		; sube hasta +0x12
	ld a,e			;8a49   ; + 1
	inc a			;8a4a
	ld e,a			;8a4b
	cp (ix+012h)		;8a4c
	ret c			;8a4f   ; no ha llegado
	set 2,(ix+00fh)		;8a50   ; llego: fase siguiente
	ld e,(ix+012h)		;8a54
	ld (ix+01fh),000h		;8a57
	ret			;8a5b
envolvente_cae:		; baja de uno en uno hasta +0x34 durante +0x21 cuadros
	ld a,e			;8a5c   ; - 1
	dec a			;8a5d
	jp m,envolvente_cae_min		;8a5e   ; por debajo de 0
	cp (ix+034h)		;8a61
	jr c,envolvente_cae_min		;8a64   ; por debajo de +0x34
	ld e,a			;8a66   ; E = el volumen
	jr envolvente_cae2		;8a67
envolvente_cae_min:		; +0x34
	ld a,(ix+034h)		;8a69   ; el minimo
	ld e,a			;8a6c
envolvente_cae2:		; a +0x21 cuadros, fase siguiente
	ld a,b			;8a6d   ; cuadros
	cp (ix+021h)		;8a6e
	ret c			;8a71   ; aun no
	ld (ix+01fh),000h		;8a72
	set 3,(ix+00fh)		;8a76   ; sostenido
	ret			;8a7a
envolvente_sostiene:		; cada +0x22 cuadros uno menos, +0x23 veces
	bit 4,(ix+00fh)		;8a7b   ; bit 4
	jr nz,envolvente_sostiene2		;8a7f
	ld a,b			;8a81   ; +0x22
	cp (ix+022h)		;8a82
	ret nz			;8a85   ; aun no
	ld a,e			;8a86   ; - 1
	dec a			;8a87
	jp m,envolvente_sos_min		;8a88
	cp (ix+034h)		;8a8b
	jr c,envolvente_sos_min		;8a8e   ; por debajo de +0x34
	ld e,a			;8a90
	inc (ix+020h)		;8a91   ; veces
	ld a,(ix+020h)		;8a94
	cp (ix+023h)		;8a97
	ld (ix+01fh),000h		;8a9a   ; otra espera
	ret nz			;8a9e   ; no ha acabado
	set 5,(ix+00fh)		;8a9f   ; final
	ret			;8aa3
envolvente_sos_min:		; +0x34
	ld a,(ix+034h)		;8aa4   ; el minimo
	ld e,a			;8aa7
	ret			;8aa8
envolvente_sostiene2:		; baja +0x22 de golpe
	ld a,(ix+022h)		;8aa9   ; - +0x22
	ld d,a			;8aac
	ld a,e			;8aad
	sub d			;8aae
	jr c,envolvente_sos_min2		;8aaf   ; por debajo de 0
	cp (ix+034h)		;8ab1
	jr nc,envolvente_sostiene3		;8ab4   ; por encima de +0x34: vale
envolvente_sos_min2:		; +0x34
	ld a,(ix+034h)		;8ab6   ; el minimo
envolvente_sostiene3:		; a +0x23 cuadros, el final
	ld e,a			;8ab9   ; cuadros
	ld a,b			;8aba
	cp (ix+023h)		;8abb
	ret nz			;8abe   ; aun no
	set 5,(ix+00fh)		;8abf   ; final
	ret			;8ac3
envolvente_final:		; en los +0x24 ultimos cuadros, de uno en uno hasta +0x34
	ld a,(ix+024h)		;8ac4   ; +0x24
	cp (ix+004h)		;8ac7
	jr nc,envolvente_final2		;8aca   ; quedan menos: baja
	ret			;8acc   ; aun no
envolvente_final2:		; - 1
	ld a,e			;8acd   ; - 1
	dec a			;8ace
	jp m,envolvente_final_min		;8acf   ; por debajo de 0
	cp (ix+034h)		;8ad2
	jr c,envolvente_final_min		;8ad5   ; por debajo de +0x34
	jr envolvente_final3		;8ad7   ; vale
envolvente_final_min:		; +0x34
	ld a,(ix+034h)		;8ad9   ; el minimo
envolvente_final3:		; E
	ld e,a			;8adc   ; E
	ret			;8add
envolvente_al_final:		; +0x0F bit 5
	set 5,(ix+00fh)		;8ade   ; bit 5
	ret			;8ae2
portamento:		; con +0x3C bit 6: el periodo va hacia la nota en +0x3A pasos de +0x39 (bit 7 hacia abajo)
	bit 6,(ix+03ch)		;8ae3   ; bit 6: en marcha
	ret z			;8ae7
	bit 7,(ix+03ch)		;8ae8   ; bit 7: hacia abajo
	jp nz,portamento_baja		;8aec
	bit 5,(ix+03ch)		;8aef   ; bit 5: ya empezo
	jr nz,portamento_paso		;8af3
	ld l,(ix+010h)		;8af5   ; desde la nota, +0x3A pasos atras
	ld h,(ix+011h)		;8af8
	ld b,(ix+03ah)		;8afb
portamento_atras:		; un paso
	ld d,000h		;8afe   ; + +0x39
	ld e,(ix+039h)		;8b00
	add hl,de			;8b03   ; HL + paso
	jp nc,portamento_atras2		;8b04   ; sin acarreo
	sbc hl,de		;8b07   ; con acarreo: deshace
portamento_atras2:		; el siguiente
	djnz portamento_atras		;8b09   ; B veces
	jp portamento_empieza		;8b0b
portamento_paso:		; el periodo - +0x39 (minimo 1); al acabar los pasos, 0x8B78
	ld a,(ix+00ah)		;8b0e   ; resta
	ld d,(ix+00bh)		;8b11
	sbc a,(ix+039h)		;8b14   ; periodo - paso
	ld e,a			;8b17
	jp nc,portamento_paso3		;8b18   ; sin acarreo
	ld a,d			;8b1b
	or a			;8b1c
	jr nz,portamento_paso2		;8b1d   ; por debajo de 0x100: sigue
	ld de,00001h		;8b1f   ; 1 como minimo
	jr portamento_paso3		;8b22
portamento_paso2:		; - 0x100
	dec d			;8b24   ; D - 1
portamento_paso3:		; al canal y un paso menos
	ld (ix+00ah),e		;8b25   ; periodo
	ld (ix+00bh),d		;8b28   ; +0x0B
	dec (ix+03ah)		;8b2b   ; pasos
	ld a,(ix+03ah)		;8b2e
	or a			;8b31
	ret nz			;8b32   ; quedan
	jp portamento_fin		;8b33   ; se acabo
portamento_baja:		; hacia abajo
	bit 5,(ix+03ch)		;8b36   ; ya empezo?
	jp nz,portamento_baja_paso		;8b3a
	ld l,(ix+010h)		;8b3d   ; desde la nota, +0x3A pasos adelante
	ld h,(ix+011h)		;8b40
	ld b,(ix+03ah)		;8b43
portamento_baja2:		; un paso
	ld d,000h		;8b46   ; - +0x39
	ld e,(ix+039h)		;8b48
	sbc hl,de		;8b4b   ; HL - paso
	jp nc,portamento_baja3		;8b4d   ; sin acarreo
	add hl,de			;8b50   ; con acarreo: deshace
portamento_baja3:		; el siguiente
	djnz portamento_baja2		;8b51   ; B veces
portamento_empieza:		; el periodo de salida y bit 5
	ld (ix+00ah),l		;8b53   ; periodo
	ld (ix+00bh),h		;8b56   ; +0x0B
	set 5,(ix+03ch)		;8b59
	ret			;8b5d   ; +0x3C bit 5: en marcha
portamento_baja_paso:		; + +0x39 y un paso menos
	ld l,(ix+00ah)		;8b5e   ; periodo
	ld h,(ix+00bh)		;8b61
	ld d,000h		;8b64
	ld e,(ix+039h)		;8b66
	add hl,de			;8b69   ; + paso
	ld (ix+00ah),l		;8b6a
	ld (ix+00bh),h		;8b6d   ; al canal
	dec (ix+03ah)		;8b70   ; pasos
	ld a,(ix+03ah)		;8b73
	or a			;8b76
	ret nz			;8b77   ; quedan
portamento_fin:		; sin portamento, la nota y los pasos otra vez (+0x3B)
	res 6,(ix+03ch)		;8b78   ; bit 6
	ld e,(ix+010h)		;8b7c   ; el periodo de la nota
	ld d,(ix+011h)		;8b7f   ; DE = el periodo de la nota
	ld (ix+00ah),e		;8b82
	ld (ix+00bh),d		;8b85   ; al canal
	ld a,(ix+03bh)		;8b88   ; +0x3B -> +0x3A
	ld (ix+03ah),a		;8b8b
	ret			;8b8e
envolvente_b:		; la otra envolvente (+0x0F bit 6), salvo PSG con envolvente
	ld a,(09fd9h)		;8b8f   ; canal del PSG?
	cp 008h		;8b92
	jr nc,envolvente_b2		;8b94   ; SCC: si
	bit 2,(ix+00dh)		;8b96
	ret nz			;8b9a   ; PSG con envolvente: no
envolvente_b2:		; +0x0C
	call envolvente_b_paso		;8b9b   ; volumen
	ld (ix+00ch),e		;8b9e
	ret			;8ba1
envolvente_b_paso:		; fases como la otra, con un sostenido que baja en fracciones (+0x37/+0x38)
	ld e,(ix+00ch)		;8ba2   ; volumen y cuenta
	inc (ix+01fh)		;8ba5
	ld b,(ix+01fh)		;8ba8
	bit 3,(ix+00fh)		;8bab   ; bit 3
	jr nz,envolvente_b_sos		;8baf   ; sostenido fino
	bit 2,(ix+00fh)		;8bb1
	jp nz,envolvente_cae		;8bb5   ; caida, como la otra
	jp envolvente_ataque		;8bb8   ; ataque, como la otra
envolvente_b_sos:		; sostenido fino
	bit 3,(ix+030h)		;8bbb   ; +0x30 bit 3: nada
	ret nz			;8bbf
	bit 5,(ix+00fh)		;8bc0   ; final?
	jp nz,envolvente_b_final		;8bc4
	ld a,(ix+023h)		;8bc7   ; +0x23 y la fraccion (+0x37)
	ld d,a			;8bca
	bit 5,(ix+030h)		;8bcb   ; +0x30 bit 5: ya empezado
	ld a,(ix+037h)		;8bcf
	jr nz,envolvente_b_resta		;8bd2   ; ya: a restar
	set 5,(ix+030h)		;8bd4   ; la primera vez: volumen - +0x38 (minimo +0x34) en +0x20, y la fraccion = volumen * 16
	ld a,e			;8bd8
	sub (ix+038h)		;8bd9
	jr c,envolvente_b_min		;8bdc   ; por debajo de 0
	cp (ix+034h)		;8bde
	jr nc,envolvente_b2b		;8be1   ; por encima de +0x34: vale
envolvente_b_min:		; +0x34
	ld a,(ix+034h)		;8be3   ; el minimo
envolvente_b2b:		; +0x20 y fraccion
	ld (ix+020h),a		;8be6   ; +0x20
	ld a,e			;8be9   ; * 16
	rlca			;8bea
	rlca			;8beb
	rlca			;8bec
	rlca			;8bed
envolvente_b_resta:		; fraccion - +0x23
	sub d			;8bee   ; resta
	jp c,envolvente_b_tope		;8bef   ; por debajo de 0: el minimo
	ld (ix+037h),a		;8bf2   ; guarda
	rrca			;8bf5   ; el volumen es la fraccion / 16
	rrca			;8bf6
	rrca			;8bf7
	rrca			;8bf8
	and 00fh		;8bf9
	cp (ix+034h)		;8bfb
	jp c,envolvente_b_tope		;8bfe   ; por debajo de +0x34: el minimo
	ld a,(ix+037h)		;8c01   ; redondeo
	bit 3,a		;8c04
	jr z,envolvente_b_vol		;8c06   ; bit 3 a 0: sin redondeo
	add a,010h		;8c08   ; + medio
envolvente_b_vol:		; fraccion / 16
	rrca			;8c0a   ; los 4 bits altos
	rrca			;8c0b
	rrca			;8c0c
	rrca			;8c0d
	and 00fh		;8c0e
	ld e,a			;8c10   ; E = el volumen
	cp (ix+034h)		;8c11   ; llego al minimo: +0x30 bit 4
	jr nz,envolvente_b_fin		;8c14
envolvente_b_min2:		; +0x30 bit 4
	set 4,(ix+030h)		;8c16   ; en el minimo
envolvente_b_fin:		; a +0x22 cuadros, el final
	ld a,b			;8c1a   ; cuadros
	cp (ix+022h)		;8c1b
	ret nz			;8c1e   ; aun no
	set 5,(ix+00fh)		;8c1f   ; final
	res 5,(ix+030h)		;8c23   ; +0x30 sin el bit 5
	ld (ix+01fh),000h		;8c27   ; cuenta a 0
	ret			;8c2b
envolvente_b_tope:		; el minimo
	ld a,(ix+034h)		;8c2c   ; fraccion = minimo * 16
	rlca			;8c2f
	rlca			;8c30
	rlca			;8c31
	rlca			;8c32
	ld (ix+037h),a		;8c33   ; +0x37 = minimo * 16
	ld a,(ix+034h)		;8c36
	ld e,a			;8c39   ; E = el minimo
	jr envolvente_b_min2		;8c3a
envolvente_b_final:		; el final fino: la fraccion sube +0x24 cada cuadro hasta 0x0F
	ld a,(ix+024h)		;8c3c   ; +0x24
	ld d,a			;8c3f
	bit 5,(ix+030h)		;8c40
	ld a,(ix+037h)		;8c44   ; A = la fraccion
	jr nz,envolvente_b_final3		;8c47   ; ya empezado
	set 5,(ix+030h)		;8c49   ; la primera vez
	ld a,e			;8c4d
	bit 4,(ix+030h)		;8c4e   ; ya en el minimo: si pasa de +0x20, se para
	jr z,envolvente_b_final2		;8c52   ; no estaba en el minimo
	cp (ix+020h)		;8c54
	jr nc,envolvente_b_para		;8c57   ; ya paso: se para
envolvente_b_final2:		; * 16
	rlca			;8c59   ; fraccion
	rlca			;8c5a
	rlca			;8c5b
	rlca			;8c5c
envolvente_b_final3:		; + paso
	add a,d			;8c5d   ; suma
	ld (ix+037h),a		;8c5e   ; +0x37 = fraccion + paso
	jp c,envolvente_b_maximo		;8c61   ; acarreo: el maximo
	bit 3,a		;8c64   ; redondeo
	jr z,envolvente_b_final4		;8c66   ; sin redondeo
	add a,010h		;8c68   ; + medio
	jr c,envolvente_b_maximo		;8c6a   ; acarreo: el maximo
envolvente_b_final4:		; / 16
	rrca			;8c6c   ; los 4 bits altos
	rrca			;8c6d
	rrca			;8c6e
	rrca			;8c6f
	and 00fh		;8c70   ; el volumen
envolvente_b_final5:		; E y si se acaba
	ld e,a			;8c72   ; E
	bit 4,(ix+030h)		;8c73
	jr z,envolvente_b_final6		;8c77   ; no estaba en el minimo
	cp (ix+020h)		;8c79
	jr nc,envolvente_b_otra		;8c7c   ; llego a +0x20: a la otra fase
envolvente_b_final6:		; a +0x22 cuadros
	ld a,b			;8c7e   ; cuadros
	cp (ix+022h)		;8c7f
	ret nz			;8c82   ; aun no
envolvente_b_otra:		; vuelve a la fase de antes
	res 5,(ix+00fh)		;8c83   ; bits 5
	res 5,(ix+030h)		;8c87   ; +0x30 sin el bit 5
	ld (ix+01fh),000h		;8c8b   ; cuenta a 0
	ret			;8c8f
envolvente_b_maximo:		; 0x0F
	ld (ix+037h),0f0h		;8c90   ; tope
	ld a,00fh		;8c94   ; volumen 15
	jr envolvente_b_final5		;8c96
envolvente_b_para:		; +0x30 bit 3
	set 3,(ix+030h)		;8c98   ; bit 3
	jr envolvente_b_otra		;8c9c
barrido:		; +0x0D bit 6: +0x31 crece (+0x32 por cuadro, en 1/16) entre 0x10 y 0x1F (o hasta 0x0F)
	bit 7,(ix+030h)		;8c9e   ; +0x30 bit 7: parado
	ret nz			;8ca2
	bit 7,(ix+00dh)		;8ca3   ; la primera vez: +0x33 = 0x10
	jr nz,barrido2		;8ca7   ; ya empezado
	ld (ix+033h),010h		;8ca9
	res 6,(ix+030h)		;8cad   ; +0x30 sin el bit 6
	set 7,(ix+00dh)		;8cb1   ; +0x0D bit 7: empezado
barrido2:		; +0x33 + +0x32
	ld e,(ix+032h)		;8cb5   ; el paso
	ld a,(ix+033h)		;8cb8
	add a,e			;8cbb
	jr nc,barrido3		;8cbc
	set 6,(ix+030h)		;8cbe   ; acarreo: +0x30 bit 6
barrido3:		; /16
	ld (ix+033h),a		;8cc2   ; guarda
	and 0f0h		;8cc5   ; los 4 bits altos...
	rrca			;8cc7
	rrca			;8cc8
	rrca			;8cc9
	rrca			;8cca   ; ...a los bajos
	bit 6,(ix+030h)		;8ccb   ; acarreo?
	jr z,barrido5		;8ccf   ; sin acarreo
	bit 4,(ix+031h)		;8cd1   ; +0x31 bit 4
	jr z,barrido4		;8cd5   ; bit 4 a 0
	res 6,(ix+030h)		;8cd7   ; +0x30 sin el bit 6
	and 00fh		;8cdb   ; de 0 a 0x0F
	jr barrido5		;8cdd
barrido4:		; + 0x10
	add a,010h		;8cdf   ; + 0x10
barrido5:		; +0x31 sin pasar de 0x1F
	ld (ix+031h),a		;8ce1   ; guarda
	cp 020h		;8ce4   ; 0x20 o mas: & 0x1F
	ret c			;8ce6   ; menos de 0x20: vale
	and 01fh		;8ce7
	ld (ix+031h),a		;8ce9   ; & 0x1F
	ret			;8cec
baja_general:		; cada 0x9FD4 cuadros, 0x9FD7 + 1; al llegar a 0x9FD5 se acaba la bajada (y segun los bits 5 y 7, callar o pausar)
	ld de,09fd4h		;8ced   ; la velocidad
	ld a,(de)			;8cf0
	ld b,a			;8cf1   ; B = 0x9FD4: cuadros por paso
	inc de			;8cf2
	ld a,(de)			;8cf3
	ld c,a			;8cf4   ; C = 0x9FD5: pasos
	ld hl,09fd6h		;8cf5   ; 0x9FD6: cuadros
	inc (hl)			;8cf8
	ld a,(hl)			;8cf9
	cp b			;8cfa
	ret nz			;8cfb   ; aun no
	ld (hl),000h		;8cfc   ; 0x9FD6 = 0
	inc hl			;8cfe   ; 0x9FD7: cuanto se ha bajado
	inc (hl)			;8cff
	ld a,(hl)			;8d00
	cp c			;8d01
	ret nz			;8d02   ; aun no
	ld hl,09fc0h		;8d03   ; fin de la bajada
	res 0,(hl)		;8d06   ; sin bajar
	xor a			;8d08
	ld hl,09fd6h		;8d09
	ld (hl),a			;8d0c   ; 0x9FD6 = 0
	inc hl			;8d0d
	ld (hl),a			;8d0e
	ld a,(09fc0h)		;8d0f   ; bit 5: todo callado
	bit 5,a		;8d12
	call nz,L_8D1C		;8d14
	bit 7,a		;8d17   ; bit 7: pausa
	jp nz,orden_ef0a		;8d19
L_8D1C:
	ld de,0003dh		;8d1c   ; los 8 canales callados (0x8D73)
	ld ix,09dd8h		;8d1f
	ld b,008h		;8d23
	ld a,080h		;8d25   ; bit del canal 1
	jr calla_canal		;8d27
calla_sig:		; el bit del canal siguiente
	ld a,(09ffdh)		;8d29   ; a la derecha
	rrca			;8d2c
calla_canal:		; uno
	ld (09ffdh),a		;8d2d   ; 0x9FFD
	push bc			;8d30
	call canal_fin		;8d31
	pop bc			;8d34
	add ix,de		;8d35   ; + 0x3D
	djnz calla_sig		;8d37
	ret			;8d39
volumen_general:		; E = volumen - lo bajado (0x9FD7), sin bajar de 0; los canales del PSG con envolvente, 0
	ld a,(09e52h)		;8d3a   ; el canal 3 con 2
	cp 002h		;8d3d
	jr nz,volumen_general2		;8d3f
	ld a,(09fd9h)		;8d41
	and 0f3h		;8d44
	ret z			;8d46
volumen_general2:		; envolvente: 0
	bit 2,(ix+00dh)		;8d47   ; +0x0D bit 2
	jr nz,volumen_cero		;8d4b
	ld a,(09fd7h)		;8d4d   ; 0x9FD7
	ld b,a			;8d50
	ld a,e			;8d51
	sub b			;8d52
	ld e,000h		;8d53
	ret m			;8d55
	ld e,a			;8d56
	ret			;8d57
volumen_cero:		; E = 0
	ld e,000h		;8d58   ; 0
	ret			;8d5a
sube_general:		; cada 16 cuadros, 0x9FD7 - 1; al llegar a 0, se acaba la subida
	ld hl,09fd6h		;8d5b   ; cuadros
	inc (hl)			;8d5e
	ld a,(hl)			;8d5f
	cp 010h		;8d60
	ret nz			;8d62
	ld (hl),000h		;8d63
	inc hl			;8d65   ; 0x9FD7 - 1
	dec (hl)			;8d66
	ret nz			;8d67
	ld hl,09fc0h		;8d68   ; fin
	res 4,(hl)		;8d6b
	ld hl,09fd6h		;8d6d
	ld (hl),000h		;8d70
	ret			;8d72
canal_fin:		; el canal se calla y su estado a 0; en los del PSG, 0x9FDC
	call canal_suelta		;8d73   ; 0x8DBF
	xor a			;8d76   ; todo a 0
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
	ld a,(09fd9h)		;8d9e   ; canales 1-3 (PSG)
	cp 008h		;8da1
	ret nc			;8da3
	cp 004h		;8da4   ; el canal 3: los bits 0 y 1 de 0x9FDC; el 3 pasa al 2
	ld hl,09fdch		;8da6
	jr nz,canal_fin2		;8da9
	res 0,(hl)		;8dab
	res 1,(hl)		;8dad
	bit 3,(hl)		;8daf
	ret z			;8db1
	bit 2,(hl)		;8db2
	ret z			;8db4
	res 3,(hl)		;8db5
	set 2,(hl)		;8db7
	ret			;8db9
canal_fin2:		; bits 2 y 3
	res 2,(hl)		;8dba   ; a 0
	res 3,(hl)		;8dbc
	ret			;8dbe
canal_suelta:		; quita el canal de su musica (0x8DC9) guardando HL, DE, BC
	push hl			;8dbf   ; guarda
	push de			;8dc0
	push bc			;8dc1
	call canal_suelta2		;8dc2
	pop bc			;8dc5
	pop de			;8dc6
	pop hl			;8dc7
	ret			;8dc8
canal_suelta2:		; el bit del canal fuera del registro de su musica; si ya no le quedan canales, la musica deja de "quedarse"
	call musica_del_canal		;8dc9   ; su musica
	ret c			;8dcc   ; no la tiene: nada
	ld a,(09ffdh)		;8dcd   ; el bit
	cpl			;8dd0
	and (hl)			;8dd1
	ld (hl),a			;8dd2   ; sin el bit del canal
	ret nz			;8dd3   ; le quedan canales: nada mas
	ex de,hl			;8dd4   ; sin canales: bit 2 a 0
	res 2,(hl)		;8dd5
	ret			;8dd7
musica_del_canal:		; HL = el registro de canales de la musica del canal (0xA00F + n), DE = su entrada; CF si no esta
	ld hl,0a042h		;8dd8   ; las 16
	ld de,0000ah		;8ddb   ; 16 de 10 bytes
	ld b,010h		;8dde
musica_del_canal2:		; compara
	ld a,(hl)			;8de0   ; el numero
	cp (ix+02eh)		;8de1
	jr nz,musica_del_canal3		;8de4   ; no
	inc hl			;8de6
	ld a,(hl)			;8de7
	dec hl			;8de8
	cp (ix+02fh)		;8de9
	jr z,musica_si		;8dec   ; si
musica_del_canal3:		; la siguiente
	add hl,de			;8dee   ; +10
	djnz musica_del_canal2		;8def
musica_no:		; CF
	ld de,0a00fh		;8df1   ; 0xA00F
	ld h,d			;8df4
	ld l,e			;8df5
	scf			;8df6   ; CF: no esta
	ret			;8df7
musica_si:		; 0xA00F + n
	ld de,0a00fh		;8df8   ; n
	ld c,b			;8dfb
	ld b,000h		;8dfc
	ex de,hl			;8dfe   ; HL = 0xA00F + n, DE = la entrada
	add hl,bc			;8dff   ; HL = 0xA00F + n
	dec de			;8e00
	dec de			;8e01
	ret			;8e02   ; DE = la entrada (- 2)
registro_musica:		; lo mismo con el numero DE
	ld hl,0a042h		;8e03   ; las 16
	ld b,010h		;8e06
registro_musica2:		; compara
	ld a,(hl)			;8e08   ; bajo
	cp e			;8e09
	jr nz,registro_musica3		;8e0a   ; no
	inc hl			;8e0c
	ld a,(hl)			;8e0d
	dec hl			;8e0e
	cp d			;8e0f
	jr z,musica_si		;8e10   ; si
registro_musica3:		; la siguiente
	push bc			;8e12
	ld bc,0000ah		;8e13   ; +10
	add hl,bc			;8e16   ; la siguiente
	pop bc			;8e17
	djnz registro_musica2		;8e18   ; las B
	jr musica_no		;8e1a   ; ninguna
orden_datos:		; 0xD0-0xDF: 0-15; 0xE0-0xFE: 16-46 (la tabla de 0x8E37)
	cp 0e0h		;8e1c   ; 0xE0?
	jp c,orden_datos2		;8e1e
	and 01fh		;8e21   ; + 16
	add a,010h		;8e23
	jr L_8E29		;8e25
orden_datos2:		; 0xD0-0xDF
	and 00fh		;8e27   ; nibble

; ----------------------------------------------------------------------
; ===== ORDENES DE LOS DATOS DE MUSICA: A (0-0x2E) -> tabla de 0x8E37 =====
; ----------------------------------------------------------------------
L_8E29:
	push hl			;8e29   ; la tabla de 0x8E37
	ld hl,08e37h		;8e2a
	add a,a			;8e2d   ; A * 2
	ld e,a			;8e2e
	ld d,000h		;8e2f
	add hl,de			;8e31   ; la palabra A de 0x8E37
	ld e,(hl)			;8e32
	inc hl			;8e33
	ld d,(hl)			;8e34
	ex de,hl			;8e35   ; al manejador (con HL en la pila)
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


orden_d0:		; 0xD0-0xD5: octava = nibble bajo (+0x16 y +0x29)
	pop hl			;8e95
	ld a,(hl)			;8e96   ; la octava
	and 00fh		;8e97
	ld (ix+016h),a		;8e99
	ld (ix+029h),a		;8e9c   ; y en +0x29 (la tabla de la bateria)
	ret			;8e9f
orden_d6:		; 0xD6 a b: portamento hacia arriba, paso a, b pasos
	pop hl			;8ea0
	ld a,(ix+03ch)		;8ea1   ; +0x3C bits 4 y 6
	or 050h		;8ea4
	ld (ix+03ch),a		;8ea6
	res 7,(ix+03ch)		;8ea9   ; sin el bit 7: hacia arriba
	inc hl			;8ead   ; paso
	ld a,(hl)			;8eae
	ld (ix+039h),a		;8eaf   ; +0x39 = el paso
	inc hl			;8eb2   ; pasos
	ld a,(hl)			;8eb3
	ld (ix+03ah),a		;8eb4   ; +0x3A = pasos
	ld (ix+03bh),a		;8eb7   ; +0x3B = los mismos, para volver a empezar
	ret			;8eba
orden_d7:		; 0xD7 a b: portamento hacia abajo
	pop hl			;8ebb
	ld a,(ix+03ch)		;8ebc   ; bits 4, 6 y 7
	or 0d0h		;8ebf
	ld (ix+03ch),a		;8ec1
	inc hl			;8ec4   ; paso
	ld a,(hl)			;8ec5
	ld (ix+039h),a		;8ec6   ; +0x39
	inc hl			;8ec9   ; pasos
	ld a,(hl)			;8eca
	ld (ix+03ah),a		;8ecb   ; +0x3A
	ld (ix+03bh),a		;8ece   ; +0x3B
	ret			;8ed1
orden_d8:		; 0xD8: sin portamento
	pop hl			;8ed2
	ld a,(ix+03ch)		;8ed3   ; los bits altos a 0
	and 00fh		;8ed6
	ld (ix+03ch),a		;8ed8
	ret			;8edb
orden_db:		; 0xDB a: volumen minimo = a
	pop hl			;8edc
	inc hl			;8edd   ; a
	ld a,(hl)			;8ede   ; a
	jr orden_minimo		;8edf
orden_dc:		; 0xDC: volumen minimo 0
	pop hl			;8ee1
	xor a			;8ee2   ; 0
orden_minimo:		; +0x34
	ld (ix+034h),a		;8ee3   ; guarda
	ret			;8ee6
orden_dd:		; 0xDD a ...: envolvente (nibble alto de a < 8: con caida)
	pop hl			;8ee7
	inc hl			;8ee8   ; +0x0F solo el bit 7
	ld a,(ix+00fh)		;8ee9
	and 080h		;8eec
	ld (ix+00fh),a		;8eee   ; solo el bit 7
	ld a,(hl)			;8ef1   ; nibble alto
	and 0f0h		;8ef2
	rrca			;8ef4
	rrca			;8ef5
	rrca			;8ef6
	rrca			;8ef7   ; A = el nibble alto
	cp 008h		;8ef8
	jp nc,L_8F01		;8efa   ; 8 o mas: sin caida
	set 2,(ix+00fh)		;8efd
L_8F01:
	res 3,a		;8f01   ; cuadros de ataque (+0x21): nibble + 1
	inc a			;8f03
	bit 2,(ix+00fh)		;8f04
	jp nz,envolvente_b_pon		;8f08
	set 1,(ix+00fh)		;8f0b
envolvente_b_pon:		; los parametros
	ld (ix+021h),a		;8f0f   ; +0x21
	ld a,(hl)			;8f12   ; nibble bajo: +0x22
	and 00fh		;8f13
	ld (ix+022h),a		;8f15
	inc hl			;8f18
	ld a,(hl)			;8f19   ; el byte siguiente: +0x23 y +0x24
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
	ld a,(ix+023h)		;8f2a   ; +0x38 = +0x23 - +0x24
	sub b			;8f2d
	ld (ix+038h),a		;8f2e
	ld e,000h		;8f31   ; +0x23 / +0x22 en punto fijo (entero en el nibble alto, fraccion en el bajo)
	ld d,000h		;8f33
	ld b,(ix+022h)		;8f35
	ld a,(ix+023h)		;8f38
divide1:		; la parte entera
	sub b			;8f3b   ; resta
	jr c,divide1b		;8f3c
	inc d			;8f3e
	ld (ix+023h),a		;8f3f
	or a			;8f42
	jr z,divide1d		;8f43
	jr divide1		;8f45
divide1b:		; la fraccion
	ld a,b			;8f47   ; resto * 16
	ld b,(ix+023h)		;8f48
	sub b			;8f4b
	rlca			;8f4c
	rlca			;8f4d
	rlca			;8f4e
	rlca			;8f4f
	and 0f0h		;8f50
	ld (ix+023h),a		;8f52
	ld b,(ix+022h)		;8f55
divide1c:		; resta
	sub b			;8f58   ; resta
	jr c,divide1d		;8f59
	inc e			;8f5b
	ld (ix+023h),a		;8f5c
	or a			;8f5f
	jr z,divide1d		;8f60
	jr divide1c		;8f62
divide1d:		; junta entero y fraccion en +0x23
	ld a,e			;8f64   ; fraccion negada
	or a			;8f65
	jr z,divide1e		;8f66
	cpl			;8f68
	and 00fh		;8f69
divide1e:		; +0x23
	ld (ix+023h),a		;8f6b   ; guarda
	ld a,d			;8f6e   ; entero
	rlca			;8f6f
	rlca			;8f70
	rlca			;8f71
	rlca			;8f72
	and 0f0h		;8f73
	or (ix+023h)		;8f75
	ld (ix+023h),a		;8f78
	ld e,000h		;8f7b   ; lo mismo con +0x24
	ld d,000h		;8f7d
	ld b,(ix+022h)		;8f7f
	ld a,(ix+024h)		;8f82
divide2:		; la parte entera
	sub b			;8f85   ; resta
	jr c,divide2b		;8f86
	inc d			;8f88
	ld (ix+024h),a		;8f89
	or a			;8f8c
	jr z,divide2d		;8f8d
	jr divide2		;8f8f
divide2b:		; la fraccion
	ld a,b			;8f91   ; resto * 16
	ld b,(ix+024h)		;8f92
	sub b			;8f95
	rlca			;8f96
	rlca			;8f97
	rlca			;8f98
	rlca			;8f99
	and 0f0h		;8f9a
	ld (ix+024h),a		;8f9c
	ld b,(ix+022h)		;8f9f
divide2c:		; resta
	sub b			;8fa2   ; resta
	jr c,divide2d		;8fa3
	inc e			;8fa5
	ld (ix+024h),a		;8fa6
	or a			;8fa9
	jr z,divide2d		;8faa
	jr divide2c		;8fac
divide2d:		; junta
	ld a,e			;8fae   ; fraccion negada
	or a			;8faf
	jr z,divide2e		;8fb0
	cpl			;8fb2
	and 00fh		;8fb3
divide2e:		; +0x24
	ld (ix+024h),a		;8fb5   ; guarda
	ld a,d			;8fb8   ; entero
	rlca			;8fb9
	rlca			;8fba
	rlca			;8fbb
	rlca			;8fbc
	and 0f0h		;8fbd
	or (ix+024h)		;8fbf
	ld (ix+024h),a		;8fc2
	set 6,(ix+00fh)		;8fc5   ; +0x0F bit 6: esta envolvente
	ret			;8fc9
orden_e0:		; 0xE0/0xE2 a b: modo de nota (+0x0D, 0-3) y duracion fija (+0x13)
	pop hl			;8fca   ; HL
orden_modo:		; el modo y la duracion
	res 7,(ix+00eh)		;8fcb   ; +0x0E bit 7 a 0
	ld a,(hl)			;8fcf
	and 003h		;8fd0
	ld (ix+00dh),a		;8fd2
	ld b,a			;8fd5
	inc hl			;8fd6   ; la duracion
	ld a,(hl)			;8fd7
	ld (ix+013h),a		;8fd8
	ld a,b			;8fdb
	or a			;8fdc
	ret nz			;8fdd
	dec hl			;8fde
	ret			;8fdf
orden_e1:		; 0xE1/0xE3: como 0xE0 y el ruido del PSG en este canal (0x9FDC)
	pop hl			;8fe0
	ld a,(09fd9h)		;8fe1   ; el canal 3 (bit 4)?
	cp 004h		;8fe4
	ld a,(09fdch)		;8fe6
	jr nz,orden_e1b		;8fe9
	set 0,a		;8feb   ; bit 0, sin el 1
	res 1,a		;8fed
	ld (09fdch),a		;8fef
	jr orden_modo		;8ff2
orden_e1b:		; los otros canales: bit 2, sin el 3
	set 2,a		;8ff4   ; bits
	res 3,a		;8ff6
	ld (09fdch),a		;8ff8
	jr orden_modo		;8ffb
orden_e4:		; 0xE4 a: periodo del ruido (0x9FDA o 0x9FDB)
	pop hl			;8ffd
	inc hl			;8ffe   ; el periodo
	ld a,(hl)			;8fff
	and 01fh		;9000
	ld b,a			;9002
	ld a,(09fd9h)		;9003   ; canal 3?
	cp 004h		;9006
	ld a,b			;9008
	jr nz,orden_e4b		;9009
	ld (09fdah),a		;900b   ; 0x9FDA
	ld a,(09fdch)		;900e
	set 0,a		;9011
	res 1,a		;9013
	ld (09fdch),a		;9015
	ret			;9018
orden_e4b:		; 0x9FDB
	ld (09fdbh),a		;9019   ; 0x9FDB
	ld a,(09fdch)		;901c
	set 2,a		;901f
	res 3,a		;9021
	ld (09fdch),a		;9023
	ret			;9026
orden_e5:		; 0xE5 a b c: envolvente del PSG: forma (0x9FDD) y periodo (0x9FDF, 0x9FDE)
	pop hl			;9027
	inc hl			;9028   ; la forma
	res 3,(ix+00dh)		;9029
	ld a,(hl)			;902d
	ld (09fddh),a		;902e
	ld de,09fdch		;9031
	ld a,(de)			;9034
	set 5,a		;9035
	ld (de),a			;9037
	jp orden_e6b		;9038
orden_e6:		; 0xE6 b c: el periodo de la envolvente
	pop hl			;903b   ; HL
orden_e6b:		; bajo
	inc hl			;903c   ; 0x9FDF
	ld a,(hl)			;903d
	ld (09fdfh),a		;903e
	ld de,09fdch		;9041
	ld a,(de)			;9044
	set 6,a		;9045
	ld (de),a			;9047
	jp orden_e7b		;9048
orden_e7:		; 0xE7 c: el alto
	pop hl			;904b   ; HL
orden_e7b:		; alto y canal con envolvente
	inc hl			;904c   ; 0x9FDE
	ld a,(hl)			;904d
	ld (09fdeh),a		;904e
	ld de,09fdch		;9051
	ld a,(de)			;9054
	set 7,a		;9055
	ld (de),a			;9057
	set 2,(ix+00dh)		;9058
	ret			;905c
orden_e8:		; 0xE8: sin envolvente ni ruido
	pop hl			;905d   ; 0x9FDC = 0
	ld de,09fdch		;905e
	xor a			;9061
	ld (de),a			;9062
	ld a,(ix+00dh)		;9063
	and 0f3h		;9066
	ld (ix+00dh),a		;9068
	ret			;906b
orden_e9:		; 0xE9 a: tempo (+0x14)
	pop hl			;906c
	inc hl			;906d   ; el tempo
	ld a,(hl)			;906e
	ld (ix+014h),a		;906f
	xor a			;9072
	ld (ix+02ch),a		;9073
	ret			;9076
orden_ea:		; 0xEA a: volumen (nibble bajo, +0x15) y caida (nibble alto, +0x36)
	pop hl			;9077
	inc hl			;9078   ; nibble alto
	ld a,(hl)			;9079
	and 0f0h		;907a
	jr z,orden_ea2		;907c
	rrca			;907e
	rrca			;907f
	rrca			;9080
	rrca			;9081
	ld (ix+036h),a		;9082   ; +0x36
	set 0,(ix+030h)		;9085   ; +0x30 bit 0: con caida
	jr orden_ea3		;9089
orden_ea2:		; sin caida
	res 0,(ix+030h)		;908b   ; +0x30 bit 0
orden_ea3:		; volumen
	ld a,(hl)			;908f   ; +0x15
	and 00fh		;9090
	ld (ix+015h),a		;9092
	ret			;9095
orden_eb:		; 0xEB a b: la envolvente de cuatro fases (ataque, caida, sostenido, final)
	pop hl			;9096
	inc hl			;9097   ; +0x0F solo el bit 7
	ld a,(ix+00fh)		;9098
	and 080h		;909b
	ld (ix+00fh),a		;909d
	ld a,(hl)			;90a0   ; ataque
	and 0f0h		;90a1
	rrca			;90a3
	rrca			;90a4
	rrca			;90a5
	rrca			;90a6
	cp 008h		;90a7
	jp nc,orden_eb2		;90a9
	set 2,(ix+00fh)		;90ac
orden_eb2:		; +0x21
	res 3,a		;90b0   ; + 1
	inc a			;90b2
	bit 2,(ix+00fh)		;90b3
	jp nz,orden_eb3		;90b7
	set 1,(ix+00fh)		;90ba
orden_eb3:		; caida
	ld (ix+021h),a		;90be   ; +0x21
	ld a,(hl)			;90c1
	and 00fh		;90c2
	cp 008h		;90c4
	jp c,orden_eb4		;90c6
	set 4,(ix+00fh)		;90c9
orden_eb4:		; +0x22
	res 3,a		;90cd   ; + 1
	inc a			;90cf
	ld (ix+022h),a		;90d0
	inc hl			;90d3   ; sostenido y final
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
orden_ec:		; 0xEC: sin envolvente
	pop hl			;90e9
	ld a,(ix+00fh)		;90ea   ; +0x0F solo el bit 7
	and 080h		;90ed
	ld (ix+00fh),a		;90ef
	ret			;90f2
orden_ed:		; 0xED a: segunda caida
	pop hl			;90f3
	inc hl			;90f4   ; nibble alto
	ld a,(hl)			;90f5
	and 0f0h		;90f6
	rrca			;90f8
	rrca			;90f9
	rrca			;90fa
	rrca			;90fb
	jp z,orden_ed2		;90fc
	ld (ix+035h),a		;90ff   ; +0x35
	ld a,(hl)			;9102
	and 00fh		;9103
	ld (ix+025h),a		;9105   ; +0x25
	set 0,(ix+030h)		;9108
	ret			;910c
orden_ed2:		; sin ella
	res 0,(ix+030h)		;910d   ; +0x30 bit 0
	ld a,(hl)			;9111
	ld (ix+025h),a		;9112
	ret			;9115
orden_ee:		; 0xEE a: desafinado (+0x26)
	pop hl			;9116
	inc hl			;9117   ; +0x26
	ld a,(hl)			;9118
	ld (ix+026h),a		;9119
	set 1,(ix+00eh)		;911c
	ret			;9120
orden_ef:		; 0xEF: sin desafinado
	pop hl			;9121   ; +0x0E bit 1
	res 1,(ix+00eh)		;9122
	ret			;9126
orden_f0:		; 0xF0: sin vibrato
	pop hl			;9127
	ld a,(ix+00eh)		;9128   ; +0x0E bits
	and 0e2h		;912b
	ld (ix+00eh),a		;912d
	ret			;9130
orden_f1:		; 0xF1 a: vibrato: ritmo (nibble alto) y cuanto (nibble bajo)
	pop hl			;9131
	inc hl			;9132   ; bits 2 y 4
	ld a,(ix+00eh)		;9133
	or 014h		;9136
	ld (ix+00eh),a		;9138
	ld a,(hl)			;913b   ; ritmo
	and 00fh		;913c
	ld (ix+01ch),a		;913e
	ld a,(hl)			;9141   ; cuanto
	and 0f0h		;9142
	rrca			;9144
	rrca			;9145
	rrca			;9146
	rrca			;9147
	ld (ix+01bh),a		;9148
	ret			;914b
orden_f2:		; 0xF2 a: espera antes del vibrato
	pop hl			;914c
	inc hl			;914d   ; +0x1A
	ld a,(hl)			;914e
	ld (ix+01ah),a		;914f
	ld a,(ix+00eh)		;9152
	or 00ch		;9155
	ld (ix+00eh),a		;9157
	ret			;915a
orden_f3:		; 0xF3: sin espera
	pop hl			;915b   ; bit 3
	res 3,(ix+00eh)		;915c
	ret			;9160
orden_f4:		; 0xF4: nada
	pop hl			;9161
	ret			;9162
orden_f5:		; 0xF5: nada
	pop hl			;9163
	ret			;9164
orden_nada:		; 0xD9, 0xDA, 0xDE, 0xDF, 0xF6, 0xF7: nada
	pop hl			;9165
	ret			;9166
orden_f8:		; 0xF8 a: forma de onda del SCC (tabla 0x96FE); con el bit 7, y el barrido (b)
	pop hl			;9167
	inc hl			;9168   ; a
	ld a,(hl)			;9169
	bit 7,a		;916a
	jr nz,orden_f8b		;916c
	set 7,(ix+00fh)		;916e   ; +0x0F bit 7
	res 7,(ix+00dh)		;9172
	res 6,(ix+00dh)		;9176
	res 3,(ix+03ch)		;917a
onda_pon:		; +0x27/+0x28 = la palabra a de 0x96FE
	ld de,096feh		;917e   ; 0x96FE + a * 2
	add a,a			;9181
	add a,e			;9182
	ld e,a			;9183
	jr nc,onda_pon2		;9184
	inc d			;9186
onda_pon2:		; la direccion
	ld a,(de)			;9187   ; +0x27
	ld (ix+027h),a		;9188
	inc de			;918b
	ld a,(de)			;918c
	ld (ix+028h),a		;918d
	ret			;9190
orden_f8b:		; con barrido
	set 7,(ix+00fh)		;9191   ; bits
	set 6,(ix+00dh)		;9195
	set 7,(ix+00dh)		;9199
	res 3,(ix+03ch)		;919d
	ld a,(hl)			;91a1
	and 07fh		;91a2
	call onda_pon		;91a4
	inc hl			;91a7   ; b: velocidad del barrido (+0x32)
	ld a,(hl)			;91a8
	and 03fh		;91a9
	ld (ix+032h),a		;91ab
	ret			;91ae
orden_f9:		; 0xF9 a b: llamada: vuelve aqui (+7/+8) y salta atras (a b)
	pop hl			;91af
	inc hl			;91b0   ; el desplazamiento
	ld a,(hl)			;91b1
	ld e,a			;91b2
	inc hl			;91b3
	ld (ix+007h),l		;91b4   ; la vuelta
	ld (ix+008h),h		;91b7
	ld a,(hl)			;91ba
	ld d,a			;91bb
	sbc hl,de		;91bc
	ret			;91be
orden_fa:		; 0xFA: vuelve de la llamada
	pop hl			;91bf
	ld l,(ix+007h)		;91c0   ; +7/+8
	ld h,(ix+008h)		;91c3
	ret			;91c6
orden_fb:		; 0xFB n a b: repite n veces (cuenta +5) saltando atras
	pop hl			;91c7
	inc hl			;91c8
	ld a,(ix+005h)		;91c9   ; cuenta + 1
	inc a			;91cc
	cp (hl)			;91cd
	jr z,orden_fb2		;91ce
	ld (ix+005h),a		;91d0
	jr salto_atras		;91d3
orden_fb2:		; se acabaron las vueltas
	inc hl			;91d5   ; salta el salto
	inc hl			;91d6
	ld (ix+005h),000h		;91d7
	ret			;91db
orden_fc:		; 0xFC n a b: lo mismo con la cuenta +6
	pop hl			;91dc
	inc hl			;91dd
	ld a,(ix+006h)		;91de   ; cuenta + 1
	inc a			;91e1
	cp (hl)			;91e2
	jr z,orden_fc2		;91e3
	ld (ix+006h),a		;91e5
salto_atras:		; HL - la palabra
	inc hl			;91e8   ; el desplazamiento
	ld a,(hl)			;91e9
	ld e,a			;91ea
	inc hl			;91eb
	ld a,(hl)			;91ec
	ld d,a			;91ed
	sbc hl,de		;91ee
	inc hl			;91f0
	ret			;91f1
orden_fc2:		; se acabo
	inc hl			;91f2   ; salta el salto
	inc hl			;91f3
	ld (ix+006h),000h		;91f4
	ret			;91f8
orden_fd:		; 0xFD a b: salto atras siempre
	pop hl			;91f9
	call salto_atras		;91fa   ; salta
	dec hl			;91fd
	ret			;91fe
orden_fe:		; 0xFE a: el modo de nota (+9); al pasar al modo 1 o salir de el, guarda o devuelve +0x0E/+0x0F
	pop hl			;91ff
	inc hl			;9200
	ld b,(ix+009h)		;9201   ; el de antes
	ld a,(hl)			;9204
	ld (ix+009h),a		;9205
	cp 001h		;9208   ; al modo 1: devuelve
	ld a,b			;920a
	jp z,orden_fe2		;920b
	cp 001h		;920e
	ret nz			;9210
	ld a,(ix+00eh)		;9211   ; sale del 1: guarda y a 0
	ld (ix+02ah),a		;9214
	ld a,(ix+00fh)		;9217
	ld (ix+02bh),a		;921a
	xor a			;921d
	ld (ix+00eh),a		;921e
	ld (ix+00fh),a		;9221
	ret			;9224
orden_fe2:		; devuelve los efectos
	cp 001h		;9225
	ret z			;9227
	ld a,(ix+02ah)		;9228   ; +0x2A/+0x2B
	ld (ix+00eh),a		;922b
	ld a,(ix+02bh)		;922e
	ld (ix+00fh),a		;9231
	ret			;9234
L_9235:
	call a_chips		;9235   ; los 8 canales a los chips (0x923B) y 0x933E
	jp a_scc		;9238
a_chips:		; PSG (0x924A, 0x9260, 0x92AB, 0x92D2) y R7 (0x92FF)
	call ruido_uno		;923b   ; el ruido de los canales 1 y 3
	call psg_canales		;923e   ; tonos y volumenes
	call psg_ruido		;9241   ; periodo del ruido
	call psg_envolvente		;9244   ; envolvente
	jp psg_r7		;9247
ruido_uno:		; si los canales 1 y 3 quieren ruido, solo el 3
	ld hl,09de5h		;924a   ; canal 1
	ld a,(hl)			;924d
	and 001h		;924e
	jr z,L_925F		;9250
	ld hl,09e5fh		;9252   ; canal 3
	ld a,(hl)			;9255
	and 001h		;9256
	jr z,L_925F		;9258
	ld hl,09de5h		;925a
	res 0,(hl)		;925d
L_925F:
	ret			;925f
psg_canales:		; los 3 canales del PSG: periodo (R0-R5) y volumen (R8-R10)
	ld b,000h		;9260   ; R0, R8
	ld c,008h		;9262
	ld hl,09de2h		;9264
	call psg_canal		;9267
	ld hl,09e1fh		;926a   ; canal 2
	call psg_canal		;926d
	ld hl,09e5ch		;9270   ; canal 3
psg_canal:		; periodo y volumen de un canal; con 0xDBC7, el volumen bajado 4 (sin bajar de +0x28)
	ld e,(hl)			;9273   ; periodo bajo
	ld a,b			;9274
	call 00093h		;9275   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;9278
	inc b			;9279
	ld e,(hl)			;927a   ; periodo alto
	ld a,b			;927b
	call 00093h		;927c   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;927f
	ld e,(hl)			;9280   ; volumen
	ld a,(0dbc7h)		;9281   ; 0xDBC7: mas bajo
	or a			;9284
	jr z,psg_volumen2		;9285
	push hl			;9287
	ld a,e			;9288
	ld de,00028h		;9289
	bit 4,a		;928c   ; envolvente (bit 4): tal cual
	jr nz,psg_volumen		;928e
	sub 004h		;9290   ; - 4
	jr c,psg_minimo		;9292
	add hl,de			;9294   ; sin bajar del minimo del canal
	cp (hl)			;9295
	jr nc,psg_volumen		;9296
psg_minimo:		; el minimo
	ld a,(hl)			;9298   ; (HL)
psg_volumen:		; E
	ld e,a			;9299   ; E
	pop hl			;929a
psg_volumen2:		; al registro de volumen (salvo si el canal tiene el bit 3: ya puesto)
	ld a,c			;929b   ; C = R8 + canal
	inc b			;929c
	inc c			;929d
	inc hl			;929e
	bit 3,(hl)		;929f   ; ya puesto
	ret nz			;92a1
	call 00093h		;92a2   ; BIOS WRTPSG - Writes data to PSG-register | escribe
	bit 2,(hl)		;92a5   ; bit 2: una vez
	ret z			;92a7
	set 3,(hl)		;92a8
	ret			;92aa
psg_ruido:		; el periodo del ruido (R6): 0x9FDA o 0x9FDB, una vez
	ld hl,09fdch		;92ab   ; 0x9FDC
	bit 0,(hl)		;92ae
	jr z,psg_ruido2		;92b0
	res 0,(hl)		;92b2   ; bit 0 -> 1
	set 1,(hl)		;92b4
	ld a,(09fdah)		;92b6   ; R6 = 0x9FDA
	ld e,a			;92b9
	ld a,006h		;92ba
	jp 00093h		;92bc   ; BIOS WRTPSG - Writes data to PSG-register
psg_ruido2:		; el otro
	bit 1,(hl)		;92bf   ; bit 1: ya
	ret nz			;92c1
	bit 2,(hl)		;92c2
	ret z			;92c4
	res 2,(hl)		;92c5   ; bit 2 -> 3
	set 3,(hl)		;92c7
	ld a,(09fdbh)		;92c9   ; R6 = 0x9FDB
	ld e,a			;92cc
	ld a,006h		;92cd
	jp 00093h		;92cf   ; BIOS WRTPSG - Writes data to PSG-register
psg_envolvente:		; la envolvente: R11, R12 y R13 (forma)
	ld hl,09fdch		;92d2   ; bit 7: periodo alto
	bit 7,(hl)		;92d5
	ret z			;92d7
	res 7,(hl)		;92d8   ; R11
	ld a,(09fdeh)		;92da
	ld e,a			;92dd
	ld a,00bh		;92de
	call 00093h		;92e0   ; BIOS WRTPSG - Writes data to PSG-register
	bit 6,(hl)		;92e3   ; bit 6
	ret z			;92e5
	res 6,(hl)		;92e6   ; R12
	ld a,(09fdfh)		;92e8
	ld e,a			;92eb
	ld a,00ch		;92ec
	call 00093h		;92ee   ; BIOS WRTPSG - Writes data to PSG-register
	bit 5,(hl)		;92f1   ; bit 5: forma
	ret z			;92f3
	res 5,(hl)		;92f4   ; R13
	ld a,(09fddh)		;92f6
	ld e,a			;92f9
	ld a,00dh		;92fa
	jp 00093h		;92fc   ; BIOS WRTPSG - Writes data to PSG-register
psg_r7:		; R7 = tono y ruido de los tres canales segun su modo (tablas 0x9332, 0x9336, 0x933A)
	ld hl,09de5h		;92ff   ; canal 1
	ld a,(hl)			;9302
	ld hl,09332h		;9303
	call r7_tabla		;9306
	ld b,(hl)			;9309
	ld hl,09e22h		;930a   ; canal 2
	ld a,(hl)			;930d
	ld hl,09336h		;930e
	call r7_tabla		;9311
	ld c,(hl)			;9314
	ld hl,09e5fh		;9315   ; canal 3
	ld a,(hl)			;9318
	ld hl,0933ah		;9319
	call r7_tabla		;931c
	ld a,(hl)			;931f   ; junta los tres
	or b			;9320
	or c			;9321
psg_r7_pon:		; R7 = A (0x9FD8)
	ld e,a			;9322   ; guarda
	ld (09fd8h),a		;9323
	ld a,007h		;9326
	jp 00093h		;9328   ; BIOS WRTPSG - Writes data to PSG-register
r7_tabla:		; HL + (A & 3)
	and 003h		;932b   ; los 2 bits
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


a_scc:		; los 5 canales del SCC: lo que cambio (0x934A), los canales activos (0x94C2), al chip (0x9514) y las ondas (0x95DC)
	call scc_cambios		;933e   ; cambios
	call scc_activos		;9341   ; activos
	call scc_escribe		;9344   ; al chip
	jp scc_ondas		;9347
scc_cambios:		; por canal 4-8: periodo y volumen; 0x9FE0/0x9FE1 dicen que registro cambio (y el volumen bajado con 0xDBC7)
	ld ix,09fe0h		;934a   ; IX = los bits de cambio
	ld bc,09fech		;934e
	ld de,09fe2h		;9351
	ld hl,09e99h		;9354   ; canal 4: periodo bajo
	ld a,(de)			;9357
	res 0,(ix+000h)		;9358
	cp (hl)			;935c
	jr z,scc_c4_alto		;935d
	set 0,(ix+000h)		;935f
	ld a,(hl)			;9363
	ld (de),a			;9364
scc_c4_alto:		; periodo alto
	inc de			;9365   ; el siguiente
	inc hl			;9366
	ld a,(de)			;9367
	res 1,(ix+000h)		;9368
	cp (hl)			;936c
	jr z,scc_c4_vol		;936d
	set 1,(ix+000h)		;936f
	ld a,(hl)			;9373
	ld (de),a			;9374
scc_c4_vol:		; volumen
	inc de			;9375   ; el siguiente
	inc hl			;9376
	res 2,(ix+001h)		;9377
	ld a,(bc)			;937b
	cp (hl)			;937c
	jr z,scc_c5		;937d
	set 2,(ix+001h)		;937f
	ld a,(0dbc7h)		;9383   ; 0xDBC7: mas bajo
	or a			;9386
	jr z,scc_c4_vol3		;9387
	push hl			;9389
	ld a,(hl)			;938a
	sub 004h		;938b
	ld hl,09e9ch		;938d
	jr c,scc_c4_min		;9390
	cp (hl)			;9392
	jr nc,scc_c4_vol2		;9393
scc_c4_min:		; minimo
	ld a,(hl)			;9395   ; (HL)
scc_c4_vol2:		; guarda
	ld (bc),a			;9396   ; en BC
	pop hl			;9397
	jr scc_c5		;9398
scc_c4_vol3:		; tal cual
	ld a,(hl)			;939a   ; guarda
	ld (bc),a			;939b
scc_c5:		; canal 5
	inc bc			;939c   ; periodo bajo
	ld hl,09ed6h		;939d
	ld a,(de)			;93a0
	res 2,(ix+000h)		;93a1
	cp (hl)			;93a5
	jr z,scc_c5_alto		;93a6
	set 2,(ix+000h)		;93a8
	ld a,(hl)			;93ac
	ld (de),a			;93ad
scc_c5_alto:		; periodo alto
	inc de			;93ae   ; el siguiente
	inc hl			;93af
	ld a,(de)			;93b0
	res 3,(ix+000h)		;93b1
	cp (hl)			;93b5
	jr z,scc_c5_vol		;93b6
	set 3,(ix+000h)		;93b8
	ld a,(hl)			;93bc
	ld (de),a			;93bd
scc_c5_vol:		; volumen
	inc de			;93be   ; el siguiente
	inc hl			;93bf
	res 3,(ix+001h)		;93c0
	ld a,(bc)			;93c4
	cp (hl)			;93c5
	jr z,scc_c6		;93c6
	set 3,(ix+001h)		;93c8
	ld a,(0dbc7h)		;93cc   ; mas bajo?
	or a			;93cf
	jr z,scc_c5_vol3		;93d0
	push hl			;93d2
	ld a,(hl)			;93d3
	sub 004h		;93d4
	ld hl,09ed9h		;93d6
	jr c,scc_c5_min		;93d9
	cp (hl)			;93db
	jr nc,scc_c5_vol2		;93dc
scc_c5_min:		; minimo
	ld a,(hl)			;93de   ; (HL)
scc_c5_vol2:		; guarda
	ld (bc),a			;93df   ; en BC
	pop hl			;93e0
	jr scc_c6		;93e1
scc_c5_vol3:		; tal cual
	ld a,(hl)			;93e3   ; guarda
	ld (bc),a			;93e4
scc_c6:		; canal 6
	inc bc			;93e5   ; periodo bajo
	ld hl,09f13h		;93e6
	ld a,(de)			;93e9
	res 4,(ix+000h)		;93ea
	cp (hl)			;93ee
	jr z,scc_c6_alto		;93ef
	set 4,(ix+000h)		;93f1
	ld a,(hl)			;93f5
	ld (de),a			;93f6
scc_c6_alto:		; periodo alto
	inc de			;93f7   ; el siguiente
	inc hl			;93f8
	ld a,(de)			;93f9
	res 5,(ix+000h)		;93fa
	cp (hl)			;93fe
	jr z,scc_c6_vol		;93ff
	set 5,(ix+000h)		;9401
	ld a,(hl)			;9405
	ld (de),a			;9406
scc_c6_vol:		; volumen
	inc de			;9407   ; el siguiente
	inc hl			;9408
	res 4,(ix+001h)		;9409
	ld a,(bc)			;940d
	cp (hl)			;940e
	jr z,scc_c7		;940f
	set 4,(ix+001h)		;9411
	ld a,(0dbc7h)		;9415   ; mas bajo?
	or a			;9418
	jr z,scc_c6_vol3		;9419
	push hl			;941b
	ld a,(hl)			;941c
	sub 004h		;941d
	ld hl,09f16h		;941f
	jr c,scc_c6_min		;9422
	cp (hl)			;9424
	jr nc,scc_c6_vol2		;9425
scc_c6_min:		; minimo
	ld a,(hl)			;9427   ; (HL)
scc_c6_vol2:		; guarda
	ld (bc),a			;9428   ; en BC
	pop hl			;9429
	jr scc_c7		;942a
scc_c6_vol3:		; tal cual
	ld a,(hl)			;942c   ; guarda
	ld (bc),a			;942d
scc_c7:		; canal 7
	inc bc			;942e   ; periodo bajo
	ld hl,09f50h		;942f
	ld a,(de)			;9432
	res 6,(ix+000h)		;9433
	cp (hl)			;9437
	jr z,scc_c7_alto		;9438
	set 6,(ix+000h)		;943a
	ld a,(hl)			;943e
	ld (de),a			;943f
scc_c7_alto:		; periodo alto
	inc de			;9440   ; el siguiente
	inc hl			;9441
	ld a,(de)			;9442
	res 7,(ix+000h)		;9443
	cp (hl)			;9447
	jr z,scc_c7_vol		;9448
	set 7,(ix+000h)		;944a
	ld a,(hl)			;944e
	ld (de),a			;944f
scc_c7_vol:		; volumen
	inc de			;9450   ; el siguiente
	inc hl			;9451
	res 5,(ix+001h)		;9452
	ld a,(bc)			;9456
	cp (hl)			;9457
	jr z,scc_c8		;9458
	set 5,(ix+001h)		;945a
	ld a,(0dbc7h)		;945e   ; mas bajo?
	or a			;9461
	jr z,scc_c7_vol3		;9462
	push hl			;9464
	ld a,(hl)			;9465
	sub 004h		;9466
	ld hl,09f53h		;9468
	jr c,scc_c7_min		;946b
	cp (hl)			;946d
	jr nc,scc_c7_vol2		;946e
scc_c7_min:		; minimo
	ld a,(hl)			;9470   ; (HL)
scc_c7_vol2:		; guarda
	ld (bc),a			;9471   ; en BC
	pop hl			;9472
	jr scc_c8		;9473
scc_c7_vol3:		; tal cual
	ld a,(hl)			;9475   ; guarda
	ld (bc),a			;9476
scc_c8:		; canal 8
	inc bc			;9477   ; periodo bajo
	ld hl,09f8dh		;9478
	ld a,(de)			;947b
	res 0,(ix+001h)		;947c
	cp (hl)			;9480
	jr z,scc_c8_alto		;9481
	set 0,(ix+001h)		;9483
	ld a,(hl)			;9487
	ld (de),a			;9488
scc_c8_alto:		; periodo alto
	inc de			;9489   ; el siguiente
	inc hl			;948a
	ld a,(de)			;948b
	res 1,(ix+001h)		;948c
	cp (hl)			;9490
	jr z,scc_c8_vol		;9491
	set 1,(ix+001h)		;9493
	ld a,(hl)			;9497
	ld (de),a			;9498
scc_c8_vol:		; volumen
	inc de			;9499   ; el siguiente
	inc hl			;949a
	res 6,(ix+001h)		;949b
	ld a,(bc)			;949f
	cp (hl)			;94a0
	jr z,scc_fin		;94a1
	set 6,(ix+001h)		;94a3
	ld a,(0dbc7h)		;94a7   ; mas bajo?
	or a			;94aa
	jr z,scc_c8_vol3		;94ab
	push hl			;94ad
	ld a,(hl)			;94ae
	sub 004h		;94af
	ld hl,09f90h		;94b1
	jr c,scc_c8_min		;94b4
	cp (hl)			;94b6
	jr nc,scc_c8_vol2		;94b7
scc_c8_min:		; minimo
	ld a,(hl)			;94b9   ; (HL)
scc_c8_vol2:		; guarda
	ld (bc),a			;94ba   ; en BC
	pop hl			;94bb
	jr scc_fin		;94bc
scc_c8_vol3:		; tal cual
	ld a,(hl)			;94be   ; guarda
	ld (bc),a			;94bf
scc_fin:		; vuelve
	inc bc			;94c0   ; BC + 1
	ret			;94c1
scc_activos:		; bit por canal del SCC con volumen distinto de 0; si cambia, 0x9FF1 y 0x9FE1 bit 7
	ld e,000h		;94c2   ; canal 4
	ld hl,09e9ch		;94c4
	ld c,001h		;94c7
	ld a,(hl)			;94c9
	or a			;94ca
	jr z,scc_act1		;94cb
	ld a,c			;94cd
scc_act1:		; junta
	or e			;94ce   ; OR
	ld e,a			;94cf
	ld hl,09ed9h		;94d0   ; canal 5
	sla c		;94d3
	ld a,(hl)			;94d5
	or a			;94d6
	jr z,scc_act2		;94d7
	ld a,c			;94d9
scc_act2:		; junta
	or e			;94da   ; OR
	ld e,a			;94db
	ld hl,09f16h		;94dc   ; canal 6
	sla c		;94df
	ld a,(hl)			;94e1
	or a			;94e2
	jr z,scc_act3		;94e3
	ld a,c			;94e5
scc_act3:		; junta
	or e			;94e6   ; OR
	ld e,a			;94e7
	ld hl,09f53h		;94e8   ; canal 7
	sla c		;94eb
	ld a,(hl)			;94ed
	or a			;94ee
	jr z,scc_act4		;94ef
	ld a,c			;94f1
scc_act4:		; junta
	or e			;94f2   ; OR
	ld e,a			;94f3
	ld hl,09f90h		;94f4   ; canal 8
	sla c		;94f7
	ld a,(hl)			;94f9
	or a			;94fa
	jr z,scc_act5		;94fb
	ld a,c			;94fd
scc_act5:		; junta
	or e			;94fe   ; OR
	ld e,a			;94ff
	ld hl,09ff1h		;9500   ; cambio?
	ld a,(hl)			;9503
	cp e			;9504
	jr z,scc_act_igual		;9505
	ld (hl),e			;9507
	ld hl,09fe1h		;9508
	set 7,(hl)		;950b
	ret			;950d
scc_act_igual:		; sin cambio
	ld hl,09fe1h		;950e   ; bit 7 a 0
	res 7,(hl)		;9511
	ret			;9513
scc_escribe:		; los registros del SCC que cambiaron (0x9FE2-0x9FF1 a 0xB8A0-0xB8AF), uno a uno con 0x95C8
	ld ix,09fe0h		;9514   ; IX = bits de cambio
	ld hl,09fe2h		;9518
	ld de,0b8a0h		;951b
	bit 0,(ix+000h)		;951e   ; el 0
	jr z,scc_r1		;9522
	call scc_pon		;9524
scc_r1:		; el registro 1
	inc hl			;9527   ; siguiente
	inc de			;9528
	bit 1,(ix+000h)		;9529
	jr z,scc_r2		;952d
	call scc_pon		;952f
scc_r2:		; el 2
	inc hl			;9532   ; siguiente
	inc de			;9533
	bit 2,(ix+000h)		;9534
	jr z,scc_r3		;9538
	call scc_pon		;953a
scc_r3:		; el 3
	inc hl			;953d   ; siguiente
	inc de			;953e
	bit 3,(ix+000h)		;953f
	jr z,scc_r4		;9543
	call scc_pon		;9545
scc_r4:		; el 4
	inc hl			;9548   ; siguiente
	inc de			;9549
	bit 4,(ix+000h)		;954a
	jr z,scc_r5		;954e
	call scc_pon		;9550
scc_r5:		; el 5
	inc hl			;9553   ; siguiente
	inc de			;9554
	bit 5,(ix+000h)		;9555
	jr z,scc_r6		;9559
	call scc_pon		;955b
scc_r6:		; el 6
	inc hl			;955e   ; siguiente
	inc de			;955f
	bit 6,(ix+000h)		;9560
	jr z,scc_r7		;9564
	call scc_pon		;9566
scc_r7:		; el 7
	inc hl			;9569   ; siguiente
	inc de			;956a
	bit 7,(ix+000h)		;956b
	jr z,scc_r8		;956f
	call scc_pon		;9571
scc_r8:		; el 8
	inc hl			;9574   ; siguiente
	inc de			;9575
	bit 0,(ix+001h)		;9576
	jr z,scc_r9		;957a
	call scc_pon		;957c
scc_r9:		; el 9
	inc hl			;957f   ; siguiente
	inc de			;9580
	bit 1,(ix+001h)		;9581
	jr z,scc_r10		;9585
	call scc_pon		;9587
scc_r10:		; el 10
	inc hl			;958a   ; siguiente
	inc de			;958b
	bit 2,(ix+001h)		;958c
	jr z,scc_r11		;9590
	call scc_pon		;9592
scc_r11:		; el 11
	inc hl			;9595   ; siguiente
	inc de			;9596
	bit 3,(ix+001h)		;9597
	jr z,scc_r12		;959b
	call scc_pon		;959d
scc_r12:		; el 12
	inc hl			;95a0   ; siguiente
	inc de			;95a1
	bit 4,(ix+001h)		;95a2
	jr z,scc_r13		;95a6
	call scc_pon		;95a8
scc_r13:		; el 13
	inc hl			;95ab   ; siguiente
	inc de			;95ac
	bit 5,(ix+001h)		;95ad
	jr z,scc_r14		;95b1
	call scc_pon		;95b3
scc_r14:		; el 14
	inc hl			;95b6   ; siguiente
	inc de			;95b7
	bit 6,(ix+001h)		;95b8
	jr z,scc_r15		;95bc
	call scc_pon		;95be
scc_r15:		; el 15
	inc hl			;95c1   ; siguiente
	inc de			;95c2
	bit 7,(ix+001h)		;95c3
	ret z			;95c7
scc_pon:		; (DE) del SCC = (HL): banco 0x80 en 0xA000 (los registros), escribe y banco 7 otra vez
	ld a,(hl)			;95c8   ; el valor
	ld c,a			;95c9
	call 0c2edh		;95ca   ; -> f04 registros_banco
	ld a,080h		;95cd   ; banco 0x80 = los registros del SCC
	ld (0b000h),a		;95cf
	ld a,c			;95d2
	ld (de),a			;95d3
	ld a,007h		;95d4   ; banco 7 otra vez
	ld (0b000h),a		;95d6
	jp 0c2fbh		;95d9   ; -> f04 ram_escribible
scc_ondas:		; la forma de onda (32 bytes) de los canales 4-8 que la cambiaron (+0x0F bit 7), a 0xB800-0xB880
	ld ix,09e8fh		;95dc   ; canal 4
	bit 7,(ix+00fh)		;95e0
	jr z,scc_onda5		;95e4
	res 7,(ix+00fh)		;95e6
	ld e,(ix+027h)		;95ea   ; la onda
	ld d,(ix+028h)		;95ed
	bit 6,(ix+00dh)		;95f0   ; con barrido: 0x96DF
	jr z,scc_onda4		;95f4
	set 7,(ix+00fh)		;95f6
	ex de,hl			;95fa
	ld de,0b800h		;95fb
	call onda_barrido		;95fe
	jr scc_onda5		;9601
scc_onda4:		; sin barrido
	ex de,hl			;9603   ; 0xB800
	ld de,0b800h		;9604
	call onda_copia		;9607
scc_onda5:		; canal 5
	ld ix,09ecch		;960a   ; 0xB820
	bit 7,(ix+00fh)		;960e   ; con onda nueva?
	jr z,scc_onda6		;9612
	res 7,(ix+00fh)		;9614
	ld e,(ix+027h)		;9618   ; la onda
	ld d,(ix+028h)		;961b
	bit 6,(ix+00dh)		;961e
	jr z,scc_onda5b		;9622
	set 7,(ix+00fh)		;9624
	ex de,hl			;9628
	ld de,0b820h		;9629
	call onda_barrido		;962c
	jr scc_onda6		;962f
scc_onda5b:		; sin barrido
	ex de,hl			;9631   ; 0xB820
	ld de,0b820h		;9632
	call onda_copia		;9635
scc_onda6:		; canal 6
	ld ix,09f09h		;9638   ; 0xB840
	bit 7,(ix+00fh)		;963c   ; con onda nueva?
	jr z,scc_onda7		;9640
	res 7,(ix+00fh)		;9642
	ld e,(ix+027h)		;9646   ; la onda
	ld d,(ix+028h)		;9649
	bit 6,(ix+00dh)		;964c
	jr z,scc_onda6b		;9650
	set 7,(ix+00fh)		;9652
	ex de,hl			;9656
	ld de,0b840h		;9657
	call onda_barrido		;965a
	jr scc_onda7		;965d
scc_onda6b:		; sin barrido
	ex de,hl			;965f   ; 0xB840
	ld de,0b840h		;9660
	call onda_copia		;9663
scc_onda7:		; canal 7
	ld ix,09f46h		;9666   ; 0xB860
	bit 7,(ix+00fh)		;966a   ; con onda nueva?
	jr z,scc_onda8		;966e
	res 7,(ix+00fh)		;9670
	ld e,(ix+027h)		;9674   ; la onda
	ld d,(ix+028h)		;9677
	bit 6,(ix+00dh)		;967a
	jr z,scc_onda7b		;967e
	set 7,(ix+00fh)		;9680
	ex de,hl			;9684
	ld de,0b860h		;9685
	call onda_barrido		;9688
	jr scc_onda8		;968b
scc_onda7b:		; sin barrido
	ex de,hl			;968d   ; 0xB860
	ld de,0b860h		;968e
	call onda_copia		;9691
scc_onda8:		; canal 8
	ld ix,09f83h		;9694   ; 0xB880
	bit 7,(ix+00fh)		;9698   ; con onda nueva?
	ret z			;969c
	res 7,(ix+00fh)		;969d
	ld e,(ix+027h)		;96a1   ; la onda
	ld d,(ix+028h)		;96a4
	bit 6,(ix+00dh)		;96a7
	jr z,scc_onda8b		;96ab
	set 7,(ix+00fh)		;96ad
	ex de,hl			;96b1
	ld de,0b880h		;96b2
	jr onda_barrido		;96b5
scc_onda8b:		; sin barrido
	ex de,hl			;96b7   ; 0xB880
	ld de,0b880h		;96b8
onda_copia:		; 32 bytes de onda al SCC con los canales callados mientras (0xB8AF)
	call 0c2edh		;96bb   ; -> f04 registros_banco | banco 0x80
	ld a,080h		;96be
	ld (0b000h),a		;96c0
	xor a			;96c3   ; canales callados
	ld (0b8afh),a		;96c4
	ld b,020h		;96c7
onda_copia2:		; un byte
	ld a,(hl)			;96c9   ; copia
	ld (de),a			;96ca
	inc hl			;96cb
	inc de			;96cc
	djnz onda_copia2		;96cd
	ld hl,0b8afh		;96cf   ; los canales otra vez
	ld de,09ff1h		;96d2
	ld a,(de)			;96d5
	ld (hl),a			;96d6
	ld a,007h		;96d7
	ld (0b000h),a		;96d9
	jp 0c2fbh		;96dc   ; -> f04 ram_escribible
onda_barrido:		; 32 bytes de la onda leyendo con el paso +0x31
	call 0c2edh		;96df   ; -> f04 registros_banco | banco 0x80
	ld a,080h		;96e2
	ld (0b000h),a		;96e4
	ld b,020h		;96e7
onda_barrido2:		; un byte
	ld a,(hl)			;96e9   ; copia
	ld (de),a			;96ea
	ld a,l			;96eb   ; + paso
	add a,(ix+031h)		;96ec
	ld l,a			;96ef
	jr nc,onda_barrido3		;96f0
	inc h			;96f2
onda_barrido3:		; el siguiente
	inc de			;96f3   ; siguiente
	djnz onda_barrido2		;96f4
	ld a,007h		;96f6   ; banco 7
	ld (0b000h),a		;96f8
	jp 0c2fbh		;96fb   ; -> f04 ram_escribible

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
