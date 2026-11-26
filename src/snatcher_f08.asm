; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f08 (se ejecuta en 0x7000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07000


; ======================================================================
; CODIGO 0x7000..0x71c6  (454 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== GRAFICOS DE LAS ESCENAS: lee 0x2E00 del fichero y posicion que dicen los registros (0x20-0x22) =====
; ----------------------------------------------------------------------
objetos_inicio:		; 0xB582 = 0x9800 (el sitio libre para los registros de objetos) y 0x7007
	ld de,09800h		;7000   ; los registros de los objetos van detras del de la escena, desde 0x9800
	ld (0b582h),de		;7003
objetos_capa:		; 0x87EB = 0 y 0xB5D5 = 1 (la capa siguiente)
	xor a			;7007   ; 0x87EB = 0
	ld (087ebh),a		;7008
	inc a			;700b   ; 0xB5D5 = 1
	ld (0b5d5h),a		;700c
	ret			;700f
objeto_carga:		; HL = posicion en el fichero 20 (+disco): su largo (cabecera de 2 bytes), el registro en 0xB582 y sus graficos
	xor a			;7010
	ld (0b5d4h),a		;7011   ; 0xB5D4 = 0
	push hl			;7014
	ld bc,00002h		;7015   ; los 2 bytes de la cabecera = largo del registro
	ld de,0d200h		;7018   ; a 0xD200
	ld a,020h		;701b   ; el fichero 0x20 (+ el disco)
	call 044f8h		;701d   ; -> f05 fichero_disco
	call lee_fichero20		;7020   ; lee los 2 bytes
	pop hl			;7023
	ld bc,(0d200h)		;7024   ; el registro entero en el sitio libre
	ld de,(0b582h)		;7028   ; a donde diga 0xB582 (el sitio libre)
	push de			;702c
	push hl			;702d
	call lee_fichero20		;702e   ; lee el registro
	pop de			;7031
	call 06216h		;7032   ; -> f05 objeto_hueco | 0x6216: un hueco en la tabla de objetos (IX)
	pop hl			;7035
	push hl			;7036
	pop iy		;7037   ; IY = el registro
	ld (ix+000h),080h		;7039   ; objeto activo; +9/+0x0A = su registro
	ld (ix+00ah),h		;703d
	ld (ix+009h),l		;7040
	push hl			;7043
	ld c,(hl)			;7044   ; el sitio libre avanza el largo del registro (salvo con 0xB5D3)
	inc hl			;7045
	ld b,(hl)			;7046
	dec hl			;7047   ; HL = detras del registro
	add hl,bc			;7048
	ld a,(0b5d3h)		;7049
	and a			;704c
	jr nz,objeto_graficos		;704d   ; 0xB5D3: no avanza
	ld (0b582h),hl		;704f   ; 0xB582 = el sitio libre nuevo
objeto_graficos:		; la capa (0xB5D5), los colores del registro (+0x15) y los graficos (fichero +8, posicion +9) a 0x9000 (bancos 4-5)
	ld a,(0b5d5h)		;7052   ; +8 = capa
	ld (ix+008h),a		;7055
	call colores_defecto		;7058   ; colores por defecto (0x79C2) y los del registro (0x7AFC)
	pop hl			;705b
	ld de,00015h		;705c   ; los colores del registro, en +0x15
	add hl,de			;705f
	call colores_registro		;7060
	ld a,(iy+008h)		;7063   ; fichero de graficos (con el bit 7, + disco) y su posicion
	call 044f3h		;7066   ; -> f05 fichero_disco7
	ld l,(iy+009h)		;7069   ; HL = la posicion (+9/+0x0A)
	ld h,(iy+00ah)		;706c
	call 0c275h		;706f   ; -> f04 bancos_45 | bancos 4-5 en la pagina 2
	push hl			;7072
	call d200_a_8000		;7073   ; la tabla de colores al banco
	ld hl,0dbabh		;7076
	ld (hl),000h		;7079   ; 0xDBAB = 0
	pop hl			;707b
	ld de,09000h		;707c   ; 0x2E00 bytes a 0x9000 por la cache (0x6B4C)
	ld bc,02e00h		;707f
	call 06b4ch		;7082   ; -> f05 lee_con_cache2
	call 0c289h		;7085   ; -> f04 bancos_normal
	ld c,(ix+008h)		;7088   ; C = capa: descomprime en dibujos de 8x8 (0x7566)
	call 0c275h		;708b   ; -> f04 bancos_45
	push ix		;708e
	call descomprime_objeto		;7090   ; a dibujos de 8x8
	ld a,(0dbabh)		;7093
	and a			;7096
	call nz,06be3h		;7097   ; -> f05 cache_cambia | la cache se movio: a ponerla al dia
	pop ix		;709a
	call 0c289h		;709c   ; -> f04 bancos_normal
	ld a,(0da09h)		;709f   ; la capa siguiente: + los dibujos que ha ocupado (0xDA09)
	ld b,a			;70a2
	ld a,(0b5d5h)		;70a3
	add a,b			;70a6
	ld (0b5d5h),a		;70a7   ; 0xB5D5 = la capa siguiente
	dec (ix+008h)		;70aa   ; +8 = la capa - 1
	ld a,(0da09h)		;70ad
	ld (ix+01eh),a		;70b0   ; +0x1E = cuantos dibujos
	ld h,(ix+00ah)		;70b3   ; +0x1F = el byte 4 del registro
	ld l,(ix+009h)		;70b6
	ld de,00004h		;70b9
	add hl,de			;70bc
	ld a,(hl)			;70bd
	ld (ix+01fh),a		;70be   ; +0x1F
	ret			;70c1
escena_carga:		; HL = posicion en el fichero 20 (+disco): el registro de la escena (0x800) en 0x9800, sus graficos, el recuadro y el fondo
	xor a			;70c2   ; se acabaron los tiroteos y los trozos de 0x9000/0x9400
	ld (0b542h),a		;70c3
	ld (0b5d9h),a		;70c6   ; 0xB5D9 = 0
	call sin_mira		;70c9   ; sin mira
	ld (0b51eh),a		;70cc
	ld (0db81h),a		;70cf   ; 0xDB81 = 0 (f07 fuera)
	ld (0dbbeh),a		;70d2   ; 0xDBBE = 0 (f45 fuera)
	push hl			;70d5
	ld a,(0b5d4h)		;70d6   ; 0x7517: los tres disparos libres
	and a			;70d9
	call disparos_libres		;70da   ; libera los disparos
	pop hl			;70dd
	exx			;70de   ; HL a los alternativos
	ld hl,0b770h		;70df   ; 0xB770: 0x0F bytes a 0
	ld bc,0000fh		;70e2
	call 040e4h		;70e5   ; -> f05 borra | 0xB770-0xB77E a 0
	exx			;70e8
	ld bc,00800h		;70e9   ; 0x800 bytes del fichero 20 en 0x9800
	ld de,09800h		;70ec
	call lee_fichero20		;70ef   ; lee el registro de la escena
	ld a,(09804h)		;70f2   ; 0x9804 = 0: sin colores propios (0x718C)
	and a			;70f5
	call z,escena_colores		;70f6
	ld a,(09808h)		;70f9   ; fichero de graficos (0x9808) y posicion (0x9809)
	call 044f3h		;70fc   ; -> f05 fichero_disco7 | A = el fichero de graficos (+ disco)
	ld hl,0dbabh		;70ff
	ld (hl),000h		;7102   ; 0xDBAB = 0
	ld hl,(09809h)		;7104   ; HL = la posicion en el fichero
	call 0c275h		;7107   ; -> f04 bancos_45
	ld de,09000h		;710a   ; 0x2E00 a 0x9000 (bancos 4-5)
	ld bc,02e00h		;710d
	call 06b4ch		;7110   ; -> f05 lee_con_cache2 | por la cache
	call 0c289h		;7113   ; -> f04 bancos_normal
	ld a,(0b5d4h)		;7116   ; 0xB5D4 = 1: sin recuadro
	dec a			;7119
	jr z,escena_fondo		;711a   ; 1: directo al fondo
	ld hl,(09826h)		;711c   ; el recuadro de la escena: 0x9826 esquina, 0x9828 tamano
	ld bc,(09828h)		;711f
	ld (0b588h),bc		;7123   ; 0xB588 = alto (L) y ancho (H)
	ld (0b586h),hl		;7127   ; 0xB586 = fila (L) y columna (H)
	call recuadro_centro		;712a   ; el centro del recuadro
	ld hl,(09802h)		;712d   ; 0x9802: desplazamiento del dibujo
	call desplazamiento		;7130
escena_fondo:		; pinta el fondo: 0x9825 a 0xB596, y el dibujo descomprimido (0x77C9 o 0x7717 segun 0x9804)
	ld a,(09825h)		;7133   ; 0xB596
	ld (0b596h),a		;7136   ; 0xB596 = 0x9825
	ld bc,(09809h)		;7139
	ld hl,00000h		;713d
	ld de,(09828h)		;7140   ; DE = el tamano
	call casilla_a_vram		;7144   ; HL = la VRAM / 2 de la casilla
	ld a,(09804h)		;7147   ; 0x9804: dos formas de comprimir
	call 0c275h		;714a   ; -> f04 bancos_45
	and a			;714d
	jr z,escena_fondo2		;714e   ; 0: la primera forma
	call fondo_forma2		;7150   ; la segunda
	jr escena_fin		;7153   ; y al final
escena_fondo2:		; la forma de 0x7717
	call fondo_forma1		;7155   ; 0x7717
escena_fin:		; cache y bancos normales
	ld a,(0dbabh)		;7158   ; 0xDBAB: lo leido se queda en la cache (0x6BE3)
	and a			;715b
	call nz,06be3h		;715c   ; -> f05 cache_cambia
	jp 0c289h		;715f   ; -> f04 bancos_normal | bancos normales
escena_pinta:		; borra el recuadro (0x7429), los colores (0x748A), el dibujo a la pantalla (0x7A9C) y el sitio libre detras del registro
	ld a,(0b5d4h)		;7162   ; 0xB5D4 = 2: sin borrar
	dec a			;7165
	dec a			;7166
	call nz,recuadro_borra		;7167   ; 1 o 0: borra el recuadro
	call escena_colores_vdp		;716a   ; los 8 colores de la escena
	call copia_escena		;716d   ; el dibujo a la pantalla
objetos_tras_escena:		; 0xB582 = 0x9800 + el largo del registro de la escena
	call objetos_inicio		;7170   ; los objetos desde 0
	ld bc,(09800h)		;7173   ; largo = la palabra de 0x9800
	ld hl,09800h		;7177
	add hl,bc			;717a
	ld (0b582h),hl		;717b   ; detras del registro: el sitio libre de los objetos
	ret			;717e
casilla_a_vram:		; HL (fila, columna en casillas) -> direccion de la VRAM / 2
	ld a,h			;717f   ; columna * 4
	add a,a			;7180
	add a,a			;7181
	ld h,l			;7182   ; H = L de antes
	ld l,a			;7183   ; L = columna * 4
	ld a,h			;7184   ; fila * 8 + 0x80
	add a,a			;7185
	add a,a			;7186
	add a,a			;7187
	add a,080h		;7188
	ld h,a			;718a   ; H = fila * 8 + 0x80
	ret			;718b
escena_colores:		; los colores por defecto y los del registro de la escena (0x9815)
	call colores_defecto		;718c   ; por defecto
	ld hl,09815h		;718f   ; los del registro
	call colores_registro		;7192   ; los del registro
	call 0c275h		;7195   ; -> f04 bancos_45
	call d200_a_8000		;7198   ; la tabla de colores al banco
	jp 0c289h		;719b   ; -> f04 bancos_normal
d200_a_8000:		; 0x800 bytes de 0xD200 a 0x8000 (bancos 4-5)
	ld hl,0d200h		;719e   ; la tabla de colores, al banco
	ld de,08000h		;71a1
	ld bc,00800h		;71a4   ; 0x800 bytes
	ldir		;71a7
	ret			;71a9
f08_entrada:		; el motor la llama con HL = 0xB6A0 (0x60 bytes del fichero 14 + disco)
	xor a			;71aa
	ld (0b5d6h),a		;71ab   ; 0xB5D6 = 0
	ld (0b5aah),a		;71ae   ; 0xB5AA = 0
orden_escena:		; la orden siguiente de la lista (HL): 0 acaba (0x7447); 1-0x26 por la tabla de 0x71C6
	xor a			;71b1   ; 0xB59C = 0
	ld (0b59ch),a		;71b2
	ld a,(hl)			;71b5   ; el byte de orden
	and a			;71b6
	inc hl			;71b7
	jp z,recuadro_pinta		;71b8   ; 0: se acaba la lista y se pinta el recuadro
	dec a			;71bb   ; fuera de 1-0x26: se acaba
	cp 027h		;71bc
	ret nc			;71be   ; 0x27 o mas: fuera
	ld bc,orden_escena		;71bf   ; la vuelta: la orden siguiente
	push bc			;71c2
	call 04164h		;71c3   ; -> f05 salta_tabla_guarda | salta por la tabla de detras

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


orden_nada:		; las ordenes que no hacen nada
	ret			;7212   ; nada
orden_escena_25:		; 0x5A4D, 0x5768 (si 0xB5D4 = 0) y borra la tabla de sprites (0x721F)
	push hl			;7213
	call 05a4dh		;7214   ; -> f05 objetos_quitar | 0x5A4D
	ld a,(0b5d4h)		;7217
	and a			;721a
	call z,05768h		;721b   ; -> f05 pinta_cambios | y pinta lo que cambio
	pop hl			;721e
borra_sprites:		; 0x400 bytes a 0 en la VRAM 0xF800 (0x7C00 * 2)
	push hl			;721f
	ld hl,07c00h		;7220   ; 0x7C00 * 2 = 0xF800
	ld bc,00400h		;7223
	xor a			;7226
	call 0cc52h		;7227   ; -> f04 rellena_vram | a 0
	pop hl			;722a
	ret			;722b
orden_escena_11:		; escena nueva (palabra) con 0xB5D4 = 2
	ld a,002h		;722c   ; 0xB5D4 = 2
	jr escena_nueva		;722e
orden_escena_06:		; escena nueva (palabra) con 0xB5D4 = 1
	ld a,001h		;7230   ; 0xB5D4 = 1
escena_nueva:		; la palabra = posicion en el fichero 20; 0xDB1E = 1; carga la escena (0x70C2)
	call 041e3h		;7232   ; -> f05 lee_palabra | la posicion
	push hl			;7235
	ex de,hl			;7236   ; HL = la posicion
	ld (0b5d4h),a		;7237   ; 0xB5D4 = A
	ld a,001h		;723a
	ld (0db1eh),a		;723c   ; 0xDB1E = 1
	call escena_carga		;723f   ; carga la escena
	ld a,(0b5d4h)		;7242   ; 2 pasa a 1
	cp 002h		;7245
	jr nz,escena_nueva2		;7247
	dec a			;7249
	ld (0b5d4h),a		;724a   ; 0xB5D4 = 1
escena_nueva2:		; el sitio libre
	call objetos_tras_escena		;724d   ; 0x7170
	jr escena_objeto2		;7250
orden_escena_0C:		; la escena de antes otra vez (0x728E) con 0xB5D6 = 1
	ld a,001h		;7252   ; 0xB5D6 = 1
	ld (0b5d6h),a		;7254
	call escena_completa		;7257   ; carga y pinta
	jr escena_objeto		;725a   ; y el objeto de la escena
orden_escena_1B:		; como la 0x01 con 0xB59C = 1 (copia de otra forma, 0x7ACB)
	ld a,001h		;725c   ; 0xB59C = 1
	ld (0b59ch),a		;725e
	jr escena_y_pinta		;7261   ; carga y pinta
orden_escena_08:		; como la 0x01 con 0xB5D6 = 2
	ld a,002h		;7263   ; 0xB5D6 = 2
	jr escena_y_pinta_a		;7265
orden_escena_01:		; ESCENA: la palabra = su posicion en el fichero 20; la carga y la pinta
	ld a,001h		;7267   ; 0xB5D6 = 1
escena_y_pinta_a:		; 0xB5D6 = A y la orden 0x01
	ld (0b5d6h),a		;7269   ; 0xB5D6 = A
escena_y_pinta:		; la palabra: carga y pinta (0x728E)
	call 041e3h		;726c   ; -> f05 lee_palabra | la posicion
	push hl			;726f
	call escena_completa		;7270   ; carga y pinta
escena_objeto:		; 0x574F, 0x5A44, y la escena como objeto 0 de la tabla (0x6216) con su registro en 0x9800
	call 0574fh		;7273   ; -> f05 repinta_todo | 0x574F
escena_objeto2:		; la escena como objeto: un hueco con su registro en 0x9800, y a empezar
	call 05a44h		;7276   ; -> f05 objetos_vacios | 0x5A44: objetos vacios
	call 06216h		;7279   ; -> f05 objeto_hueco | un hueco (IX)
	ld (ix+000h),080h		;727c   ; activo, registro 0x9800
	ld de,09800h		;7280
	ld (ix+00ah),d		;7283
	ld (ix+009h),e		;7286
	call 05a76h		;7289   ; -> f05 objeto_empieza | a empezar
	pop hl			;728c
	ret			;728d
escena_completa:		; carga (0x70C2) y pinta (0x7162) la escena DE; 0x5ABD
	ex de,hl			;728e
	xor a			;728f   ; 0xB5D4 = 0
	ld (0b5d4h),a		;7290
	call escena_carga		;7293   ; carga
	call escena_pinta		;7296   ; pinta
	jp 05abdh		;7299   ; -> f05 escena_ordenes | y las ordenes de la escena
orden_escena_16:		; borra objetos (0x74A7) y pone uno (0x72B4) con 0x597D
	call objetos_borra		;729c   ; sin objetos
orden_escena_1C:		; pone un objeto (0x72B4) y 0x597D
	call objeto_pon		;729f   ; el objeto
	push hl			;72a2
	call 0597dh		;72a3   ; -> f05 capa_00 | 0x597D
	pop hl			;72a6
	ret			;72a7
orden_escena_10:		; borra objetos y pone uno, 0xB5A7 = 0
	call objetos_borra		;72a8   ; sin objetos
orden_escena_02:		; OBJETO: posicion en el fichero 20 y sitio (dos palabras); 0xB5A7 = 0
	call objeto_pon		;72ab   ; el objeto
orden_escena_22:		; 0xB5A7 = 0
	push hl			;72ae
	call capa_0		;72af   ; 0x750E
	pop hl			;72b2
	ret			;72b3
objeto_pon:		; dos palabras (0x41D6): DE = posicion en el fichero 20, BC = sitio (fila, columna)
	call 041d6h		;72b4   ; -> f05 lee_dos | DE, BC
	push hl			;72b7
	push bc			;72b8
	ex de,hl			;72b9
	xor a			;72ba   ; 0xB5D3 = 0: el registro ocupa sitio
objeto_pon2:		; carga el objeto (0x7010) y le pone el sitio
	ld (0b5d3h),a		;72bb   ; 0xB5D3
	xor a			;72be   ; 0xB5D4 = 0
	ld (0b5d4h),a		;72bf
	call objeto_carga		;72c2   ; 0x7010
	pop bc			;72c5   ; BC = el sitio
	ld (ix+001h),b		;72c6   ; +1/+2 = sitio
	ld (ix+002h),c		;72c9
	call 05a76h		;72cc   ; -> f05 objeto_empieza | a empezar
	pop hl			;72cf
	ret			;72d0
orden_escena_03:		; como la 0x02 sin ocupar sitio (0xB5D3 = 1)
	call objeto_pon_aparte		;72d1   ; 0x72D6
	jr orden_escena_22		;72d4
objeto_pon_aparte:		; dos palabras y 0xB5D3 = 1
	call 041d6h		;72d6   ; -> f05 lee_dos | DE, BC
	push hl			;72d9
	push bc			;72da   ; DE = el objeto, BC = el sitio
	ex de,hl			;72db
	ld a,001h		;72dc
	jp objeto_pon2		;72de
orden_escena_04:		; 0x7B88 (tambien la 0x0D)
	jp orden_escena_0D		;72e1   ; 0x7B88
orden_escena_09:		; quita el objeto IX (0x6264) y vuelve a la capa 1
	push hl			;72e4
	call 06264h		;72e5   ; -> f05 objeto_cuadro | 0x6264
	call 05768h		;72e8   ; -> f05 pinta_cambios | pinta lo que cambio
	call 05753h		;72eb   ; -> f05 repinta_todo2 | repinta
	call objetos_capa		;72ee   ; la capa otra vez
	ld (ix+000h),000h		;72f1   ; libre
	pop hl			;72f5
	ret			;72f6
orden_escena_23:		; sin mira (0xB5DA, 0xB5D9) y como la 0x14
	xor a			;72f7   ; 0xB5DA = 0xB5D9 = 0
	ld (0b5dah),a		;72f8
	ld (0b5d9h),a		;72fb
orden_escena_14:		; borra objetos y como la 0x0B
	call objetos_borra		;72fe   ; sin objetos
orden_escena_0B:		; pone un objeto, 0x5977 y 0xB5A7 = 1
	call objeto_pon		;7301   ; el objeto
	push hl			;7304
	call 05977h		;7305   ; -> f05 capa_80 | 0x5977
	call capa_1		;7308   ; 0xB5A7 = 1
	pop hl			;730b
	ret			;730c
orden_escena_1D:		; pone un objeto, 0xB5A7 = 1 y 0x5977
	call objeto_pon		;730d   ; el objeto
	call capa_1		;7310   ; 0xB5A7 = 1
	call 05977h		;7313   ; -> f05 capa_80 | 0x5977
	ret			;7316
orden_escena_0E:		; pantalla en negro de color 0x88 (tambien la 0x21)
	ld c,088h		;7317   ; C = 0x88
	jr pantalla_borra		;7319
orden_escena_07:		; pantalla en negro de color 0xFF
	ld c,0ffh		;731b   ; C = 0xFF
pantalla_borra:		; pantalla apagada, rectangulo de C de 0xE0 lineas y sin sprites
	xor a			;731d   ; 0xB5D6 = 0
	ld (0b5d6h),a		;731e
	push hl			;7321
	push bc			;7322
	call desplazamiento_0		;7323   ; 0x7530: desplazamiento 0
	call 05a44h		;7326   ; -> f05 objetos_vacios | sin objetos
	call 0ccffh		;7329   ; -> f04 pantalla_no | pantalla apagada
	pop bc			;732c
	ld a,c			;732d   ; el color
	ld bc,000e0h		;732e   ; B = 0: NX = 0, la linea entera; C = 0xE0 lineas
	ld d,000h		;7331   ; desde X 0, Y 0 de la pagina 0
	ld h,d			;7333
	ld l,d			;7334
	call 0cdb7h		;7335   ; -> f04 vdp_rellena | 0xCDB7
	call 0cd8eh		;7338   ; -> f04 vdp_espera | espera al VDP
	call borra_sprites		;733b   ; sin sprites
	pop hl			;733e
	ret			;733f
orden_escena_12:		; un color de la paleta: byte (numero, +8 si no tiene el bit 7) y byte (color de la tabla 0xCD70)
	ld a,(hl)			;7340   ; el numero
	bit 7,a		;7341
	jr nz,color_pon		;7343   ; con el bit 7: el numero tal cual
	add a,008h		;7345   ; sin el: 8 mas (los colores de la escena)
color_pon:		; C = numero
	ld c,a			;7347   ; C
	inc hl			;7348
	ld a,(hl)			;7349   ; el color
	inc hl			;734a
	push hl			;734b
	add a,a			;734c   ; la palabra A de 0xCD70
	ld hl,0cd70h		;734d
	call 04173h		;7350   ; -> f05 suma_hl_a
	ld d,(hl)			;7353   ; D, E = el color
	inc hl			;7354
	ld e,(hl)			;7355
	pop hl			;7356
	ld a,c			;7357   ; A = el numero
	jp 0cd2eh		;7358   ; -> f04 color_pon_vdp | 0xCD2E lo pone
orden_escena_13:		; pantalla encendida
	push hl			;735b
	call 0cce9h		;735c   ; -> f04 pantalla_si | 0xCCE9
	pop hl			;735f
	ret			;7360
orden_escena_26:		; como la 0x15 con el desplazamiento 0x9802 a 0
	xor a			;7361   ; 0x9802 = 0
	ld (09802h),a		;7362
	ld (09803h),a		;7365   ; 0x9803 = 0
orden_escena_15:		; RECUADRO: dos palabras = esquina y tamano (0xB586/0xB588)
	call 041d6h		;7368   ; -> f05 lee_dos | BC tamano, DE esquina
	ld (0b588h),bc		;736b   ; 0xB588 = el tamano
	ld (0b586h),de		;736f   ; 0xB586 = la esquina
	push hl			;7373
	call recuadro_centro		;7374   ; 0x74FE
	jr escena_574F		;7377   ; y a repintar
orden_escena_0F:		; la cortina (0x7AD0) y 0xB5D4 = 0xDB1E = 0
	push hl			;7379
	call cortina		;737a   ; 0x7AD0
	xor a			;737d
	ld (0b5d4h),a		;737e   ; 0xB5D4 = 0
	ld (0db1eh),a		;7381   ; 0xDB1E = 0
escena_574F:		; 0x574F
	call 0574fh		;7384   ; -> f05 repinta_todo | 0x574F
	pop hl			;7387
	ret			;7388
orden_escena_17:		; como la 0x0B, 0xB5AA = 1 y 0x5982
	call orden_escena_0B		;7389   ; 0x0B
	push hl			;738c
	ld a,001h		;738d   ; 0xB5AA = 1
	ld (0b5aah),a		;738f
	call objetos_capa		;7392   ; la capa
	call 05982h		;7395   ; -> f05 copia_y0_a_y40 | 0x5982
	pop hl			;7398
	ret			;7399
orden_escena_18:		; borra el recuadro (0x7429) con 0xB5D6 = 1
	ld a,001h		;739a   ; 0xB5D6 = 1
	ld (0b5d6h),a		;739c
	push hl			;739f
	call recuadro_borra		;73a0   ; borra
	pop hl			;73a3
	xor a			;73a4
	ld (0b5d6h),a		;73a5   ; 0xB5D6 = 0
	ret			;73a8
orden_escena_19:		; pinta el recuadro (0x7447) con 0xB5D6 = 1
	ld a,001h		;73a9   ; 0xB5D6 = 1
	ld (0b5d6h),a		;73ab
	push hl			;73ae
	call recuadro_pinta		;73af   ; pinta
	pop hl			;73b2
	ret			;73b3
orden_escena_1A:		; dos palabras, un byte y otra palabra: copia de un trozo de pantalla (0x7A91)
	call 041d6h		;73b4   ; -> f05 lee_dos | BC, DE
	ld a,(hl)			;73b7   ; A
	inc hl			;73b8
	push hl			;73b9
	push af			;73ba
	ld a,(hl)			;73bb   ; HL
	inc hl			;73bc
	ld h,(hl)			;73bd
	ld l,a			;73be
	pop af			;73bf
	call copia_trozo		;73c0   ; copia (0x7A91)
	pop hl			;73c3
	inc hl			;73c4   ; salta la palabra
	inc hl			;73c5
	ret			;73c6
orden_escena_1E:		; el recuadro (0xB586/0xB588) en negro de color 0x88
	push hl			;73c7
	call desplazamiento_0		;73c8   ; 0x7530
	call 0574fh		;73cb   ; -> f05 repinta_todo | repinta
	call 05a44h		;73ce   ; -> f05 objetos_vacios | sin objetos
	ld bc,(0b588h)		;73d1   ; tamano en pixeles
	ld a,b			;73d5
	add a,a			;73d6
	add a,a			;73d7
	ld b,a			;73d8   ; B = ancho * 4 (parejas)
	ld a,c			;73d9
	add a,a			;73da
	add a,a			;73db
	add a,a			;73dc
	ld c,a			;73dd   ; C = alto * 8 (lineas)
	ld hl,(0b586h)		;73de   ; esquina en pixeles
	ld a,h			;73e1
	add a,a			;73e2
	add a,a			;73e3
	ld h,a			;73e4   ; H = columna * 4 (parejas)
	ld a,l			;73e5
	add a,a			;73e6
	add a,a			;73e7
	add a,a			;73e8
	ld l,a			;73e9   ; L = fila * 8 (lineas)
	ld a,088h		;73ea   ; color 0x88
	ld d,000h		;73ec   ; pagina 0
	call 0cdb7h		;73ee   ; -> f04 vdp_rellena
	pop hl			;73f1
	ret			;73f2
orden_escena_1F:		; rectangulo negro de 0xA0 x 0x68 en (8, 8)
	push hl			;73f3
	ld bc,0a068h		;73f4   ; NX = 0xA0 parejas (0x140 pixeles), NY = 0x68 lineas...
	ld hl,00808h		;73f7   ; ...en X 8 parejas (0x10 pixeles), Y 8
	xor a			;73fa
	ld d,a			;73fb   ; color 0, pagina 0
	call 0cdb7h		;73fc   ; -> f04 vdp_rellena
	pop hl			;73ff
	ret			;7400
orden_escena_20:		; la paleta de 0x740A (0xCD80)
	push hl			;7401
	ld hl,0740ah		;7402   ; 0x740A
	call 0cd80h		;7405   ; -> f04 paleta_lista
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


recuadro_borra:		; con 0xB5D6, el recuadro de 0xB586/0xB588 en color 0 (0x6732)
	ld a,(0b5d6h)		;7429   ; 0xB5D6 = 0: nada
	and a			;742c
	ret z			;742d
	ld bc,(0b586h)		;742e   ; esquina y tamano
	ld de,(0b588h)		;7432   ; C = fila, B = columna; E = alto, D = ancho
	ld a,e			;7436
	add a,c			;7437
	add a,a			;7438
	ld c,a			;7439   ; C = (fila + alto) * 2
	dec a			;743a
	ld e,a			;743b   ; E = la ultima
	ld a,d			;743c
	add a,b			;743d
	add a,a			;743e
	dec a			;743f
	ld d,a			;7440   ; D = (columna + ancho) * 2 - 1
	sla b		;7441   ; B = columna * 2
	xor a			;7443   ; color 0
	jp 06732h		;7444   ; -> f05 rectangulo
recuadro_pinta:		; fin de la lista de la escena: 0xBA01-0xBA08 (0x7548) y, con 0xB5D6 bit 0, el recuadro con 0x67A7 y 0x67ED
	push hl			;7447
	call caja_mira		;7448   ; la caja de la mira
	pop hl			;744b
	ld a,(0b5d6h)		;744c   ; sin pintar
	bit 0,a		;744f   ; bit 0 = 0: sin pintar
	ret z			;7451
	push hl			;7452
	call 05a4dh		;7453   ; -> f05 objetos_quitar
	ld a,(0b5d4h)		;7456   ; 0xB5D4 = 0: pinta lo que cambio
	and a			;7459
	call z,05768h		;745a   ; -> f05 pinta_cambios
	ld hl,00300h		;745d   ; esquina y tamano en pixeles
	ld bc,(0b586h)		;7460
	ld de,(0b588h)		;7464
	ld a,e			;7468
	add a,c			;7469
	add a,a			;746a
	add a,a			;746b
	dec a			;746c
	ld e,a			;746d   ; E = (fila + alto) * 4 - 1
	ld a,d			;746e
	add a,b			;746f
	add a,a			;7470
	dec a			;7471
	ld d,a			;7472   ; D = (columna + ancho) * 2 - 1
	sla b		;7473   ; B = columna * 2
	sla c		;7475
	sla c		;7477   ; C = fila * 4
	call 067a7h		;7479   ; -> f05 rectangulo_mueve | 0x67A7
recuadro_espera:		; 0x67ED hasta que 0xB585 = 0
	call 067edh		;747c   ; -> f05 rectangulo_paso | 0x67ED
	ld a,(0b585h)		;747f
	and a			;7482
	jr nz,recuadro_espera		;7483   ; 0xB585: aun se mueve
	ld (0b5d6h),a		;7485   ; 0xB5D6 = 0
	pop hl			;7488
	ret			;7489
escena_colores_vdp:		; los 8 colores de 0x980D a la paleta 8-15 (tabla 0xCD70, 0xCD2E)
	ld b,008h		;748a   ; 8 colores desde el 8
	ld c,008h		;748c
	ld hl,0980dh		;748e   ; desde 0x980D
color_escena:		; un color
	push hl			;7491
	ld a,(hl)			;7492   ; de la tabla de 0xCD70
	add a,a			;7493
	ld hl,0cd70h		;7494
	call 04173h		;7497   ; -> f05 suma_hl_a
	ld d,(hl)			;749a   ; el color (dos bytes)
	inc hl			;749b
	ld e,(hl)			;749c
	ld a,c			;749d
	call 0cd2eh		;749e   ; -> f04 color_pon_vdp | al registro de paleta C
	inc c			;74a1   ; el siguiente numero
	pop hl			;74a2
	inc hl			;74a3
	djnz color_escena		;74a4   ; los 8
	ret			;74a6
objetos_borra:		; vuelve al sitio libre de la escena y borra los objetos de 0x8E20 (14) y 0x8100/0x8900
	push hl			;74a7
	call objetos_tras_escena		;74a8   ; 0x7170
	ld hl,08e20h		;74ab   ; 14 objetos de 0x8E20
	ld b,00eh		;74ae   ; 14 objetos
	call objeto_borra		;74b0   ; los borra
	ld hl,08100h		;74b3   ; 0x200 bytes a 0 en 0x8100 y en 0x8900
	ld bc,00200h		;74b6
	push bc			;74b9
	call 040e4h		;74ba   ; -> f05 borra | 0x8100
	ld hl,08900h		;74bd
	pop bc			;74c0
	call 040e4h		;74c1   ; -> f05 borra | 0x8900
	pop hl			;74c4
	ret			;74c5
objeto_borra:		; 0x1F bytes a 0, salvo los de 0x40
	push hl			;74c6
	push bc			;74c7
	ld a,(hl)			;74c8   ; 0x40: se queda
	cp 040h		;74c9
	jr z,objeto_borra2		;74cb
	ld bc,0001fh		;74cd   ; 0x1F bytes a 0
	call 040e4h		;74d0   ; -> f05 borra
objeto_borra2:		; el siguiente
	pop bc			;74d3
	pop hl			;74d4
	ld de,00020h		;74d5   ; 0x20 bytes
	add hl,de			;74d8
	djnz objeto_borra		;74d9   ; los B
	ret			;74db
lee_fichero20:		; BC bytes del fichero 20 (+disco) en DE por la cache (0x6B4C); salva 0xBE00 en 0x8000
	call 0c275h		;74dc   ; -> f04 bancos_45 | bancos 4-5 y banco 3
	call 0c2b0h		;74df   ; -> f04 banco3_a000
	push hl			;74e2   ; guarda HL, DE, BC
	push de			;74e3
	push bc			;74e4
	ld hl,0be00h		;74e5   ; 0xF8 bytes de 0xBE00 a 0x8000
	ld de,08000h		;74e8
	ld bc,000f8h		;74eb
	ldir		;74ee   ; 0xBE00 -> 0x8000
	pop bc			;74f0
	pop de			;74f1
	pop hl			;74f2
	call 0c289h		;74f3   ; -> f04 bancos_normal | bancos normales
	ld a,020h		;74f6   ; fichero 20 + disco
	call 044f8h		;74f8   ; -> f05 fichero_disco
	jp 06b4ch		;74fb   ; -> f05 lee_con_cache2 | por la cache
recuadro_centro:		; 0x5969 con la mitad del tamano menos el desplazamiento de 0x9803
	ld a,(0b589h)		;74fe   ; tamano / 2
	srl a		;7501
	ld d,a			;7503
	ld a,(09803h)		;7504   ; - 0x9803
	neg		;7507
	add a,d			;7509   ; D = ancho / 2 - 0x9803
	ld d,a			;750a
	jp 05969h		;750b   ; -> f05 limite_columnas | al motor
capa_0:		; 0xB5A7 = 0
	xor a			;750e   ; 0
	jr capa_pon		;750f
capa_1:		; 0xB5A7 = 1
	ld a,001h		;7511   ; 1
capa_pon:		; 0xB5A7 = A
	ld (0b5a7h),a		;7513   ; 0xB5A7
	ret			;7516
disparos_libres:		; los 3 disparos de 0xBA1E a 0
	push ix		;7517
	ld ix,0ba1eh		;7519   ; 3 de 0x18
	ld b,003h		;751d   ; 3 disparos
	ld de,00018h		;751f   ; de 0x18 bytes
disparo_libre_f08:		; uno
	xor a			;7522   ; +0 y +0x16
	ld (ix+000h),a		;7523
	ld (ix+016h),a		;7526
	add ix,de		;7529   ; el siguiente
	djnz disparo_libre_f08		;752b   ; los 3
	pop ix		;752d
	ret			;752f
desplazamiento_0:		; HL = 0
	ld hl,00000h		;7530   ; 0
desplazamiento:		; 0xB5AC/0xB5AD = HL y 0xDB7E = HL * 8
	ld a,h			;7533   ; 0xB5AC/0xB5AD
	ld (0b5ach),a		;7534
	ld a,l			;7537
	ld (0b5adh),a		;7538
	add a,a			;753b   ; por 8
	add a,a			;753c
	add a,a			;753d
	ld l,a			;753e   ; L = 0xB5AD * 8
	ld a,h			;753f
	add a,a			;7540
	add a,a			;7541
	add a,a			;7542
	ld h,a			;7543   ; H = 0xB5AC * 8
	ld (0db7eh),hl		;7544   ; 0xDB7E = las dos
	ret			;7547
caja_mira:		; 0xBA01/0xBA08 = esquina del recuadro en pixeles, 0xBA03 = tamano
	ld hl,(0b586h)		;7548   ; esquina
	sla l		;754b
	sla l		;754d
	sla h		;754f
	ld (0ba01h),hl		;7551   ; 0xBA01 = fila * 4, 0xBA02 = columna * 2
	ld (0ba08h),hl		;7554   ; y en 0xBA08
	ld de,(0b588h)		;7557   ; tamano
	sla e		;755b
	sla e		;755d
	sla d		;755f
	ld (0ba03h),de		;7561   ; 0xBA03 = alto * 4, 0xBA04 = ancho * 2
	ret			;7565
descomprime_objeto:		; C = capa: descomprime los graficos de 0x9000 a dibujos de 8x8 en 0xD200 (bloques de 0x20 dibujos) y los pasa a la tabla de 0x8800
	ld ix,0da00h		;7566   ; IX = 0xDA00: el estado de la descompresion
	xor a			;756a
	ld (0da05h),a		;756b   ; 0xDA05 = 0
	ld (0da09h),a		;756e   ; 0xDA09 = 0: dibujos hechos
	ld a,c			;7571   ; fila de la capa (C / 0x20) -> 0x8000 + fila * 0x400
	and 0e0h		;7572
	rrca			;7574
	rrca			;7575
	rrca			;7576
	ld h,a			;7577
	ld l,000h		;7578   ; HL = (C & 0xE0) / 8 * 0x100
	ld de,08000h		;757a
	add hl,de			;757d
	ex de,hl			;757e
	ld a,c			;757f   ; columna (C & 0x1F) * 4
	and 01fh		;7580
	add a,a			;7582
	add a,a			;7583
	ld l,a			;7584   ; L = columna * 4
	ld h,000h		;7585
	ex de,hl			;7587
	add hl,de			;7588
	ld (0da00h),hl		;7589   ; 0xDA00 = 0x8000 + fila * 0x400 + columna * 4
	ex de,hl			;758c
	add hl,hl			;758d   ; y su sitio en 0x8800
	ld de,08800h		;758e
	add hl,de			;7591
	ld (0da02h),hl		;7592   ; 0xDA02 = 0x8800 + columna * 8
	ld a,c			;7595   ; 0x8D00 + C: la marca de cada dibujo
	ld hl,08d00h		;7596
	call 04173h		;7599   ; -> f05 suma_hl_a
	ld (0da06h),hl		;759c   ; 0xDA06 = 0x8D00 + C
	ld a,c			;759f   ; dibujos que caben en la fila (0x20 - columna)
	and 01fh		;75a0
	ld d,020h		;75a2
	jr z,descomprime_bloque		;75a4   ; columna 0: 0x20 dibujos
	ld b,a			;75a6
	ld a,020h		;75a7
	sub b			;75a9
	ld d,a			;75aa   ; D = 0x20 - columna
descomprime_bloque:		; D = dibujos del bloque: fin en 0xD200 + D * 0x40
	ld a,d			;75ab   ; fin del bloque en 0xD200
	ld (0da04h),a		;75ac   ; 0xDA04 = D
	ld l,a			;75af   ; bytes: dibujos * 0x40
	ld h,000h		;75b0
	add hl,hl			;75b2
	add hl,hl			;75b3
	add hl,hl			;75b4
	add hl,hl			;75b5
	add hl,hl			;75b6
	add hl,hl			;75b7   ; HL = D * 0x40
	ld de,0d200h		;75b8
	add hl,de			;75bb
	ld (0da0ah),hl		;75bc   ; 0xDA0A = el fin del bloque
	ld hl,(0da00h)		;75bf   ; el destino de la tabla
	ld e,008h		;75c2   ; E = 8
	exx			;75c4
	ld hl,0d200h		;75c5   ; lee de 0x9000 por nibbles (C, B = 0xF0) y escribe en 0xD200
	ld de,09000h		;75c8
	ld c,0f0h		;75cb   ; C = B = 0xF0: la mascara del nibble
	ld b,c			;75cd
	exx			;75ce
descomprime_tramo:		; un nibble de control: 0 = cabecera larga; con el bit 3, N nibbles distintos; sin el, N veces el mismo
	call lee_nibble		;75cf   ; el nibble de control
	or a			;75d2
	jr z,cabecera_larga		;75d3   ; 0: cabecera larga (dos nibbles mas)
	bit 3,a		;75d5   ; bit 3: copia
	jr z,repite_nibble		;75d7   ; bit 3 a 0: repeticion
	and 0f7h		;75d9   ; B = N (sin el bit 3): copia de N nibbles
copia_nibbles:		; B nibbles tal cual
	ld b,a			;75db   ; cuantos
copia_nibble:		; uno
	call lee_nibble		;75dc   ; el nibble
	call pon_nibble		;75df   ; al bufer
	djnz copia_nibble		;75e2   ; los N
	jr descomprime_tramo		;75e4   ; el control siguiente
repite_nibble:		; B veces el nibble siguiente
	ld b,a			;75e6   ; cuantos
	call lee_nibble		;75e7
	ld c,a			;75ea   ; C = el nibble a repetir
repite_nibble2:		; uno
	ld a,c			;75eb   ; el nibble
	call pon_nibble		;75ec   ; al bufer
	djnz repite_nibble2		;75ef   ; las N veces
	jr descomprime_tramo		;75f1   ; el control siguiente
cabecera_larga:		; dos nibbles mas: 0 = fin; con el bit 7, copia; sin el, repeticion (hasta 0x7F)
	call lee_nibble		;75f3   ; nibble alto
	rrca			;75f6
	rrca			;75f7
	rrca			;75f8
	rrca			;75f9
	ld c,a			;75fa   ; C = nibble alto * 16
	call lee_nibble		;75fb   ; nibble bajo
	or c			;75fe   ; A = el byte de los dos
	or a			;75ff
	jr z,descomprime_fin		;7600   ; 0: fin de los graficos
	bit 7,a		;7602
	jr z,repite_nibble		;7604   ; bit 7 a 0: repeticion de A (1-0x7F)
	and 07fh		;7606   ; bit 7: copia de A & 0x7F
	jr copia_nibbles		;7608
descomprime_fin:		; si quedaba un bloque a medias, se pasa
	ld a,(0da05h)		;760a   ; dibujos pendientes
	and a			;760d
	ret z			;760e   ; ninguno pendiente
	ld (0da04h),a		;760f   ; 0xDA04 = los pendientes
bloque_pasa:		; los dibujos del bloque a la tabla (0x768B), las marcas (0x76B3) y a la VRAM (0x79DF, 0x79E4)
	call bloque_a_tabla		;7612   ; 0x768B
	ld a,(0da05h)		;7615   ; la cuenta de dibujos
	ld b,a			;7618
	ld a,(0da09h)		;7619
	add a,b			;761c
	ld (0da09h),a		;761d   ; 0xDA09 += los del bloque
	push bc			;7620
	call bloque_colores		;7621   ; colores (0x7A55)
	pop bc			;7624
	push bc			;7625
	call marcas_dibujos		;7626   ; marca opacos y transparentes
	pop bc			;7629
	jp bloque_vram		;762a   ; y a la VRAM
pon_nibble:		; A (nibble) en el bufer (HL') por mitades; al llenar el bloque lo pasa (0x7661)
	exx			;762d   ; B' = mascara de la mitad
	bit 0,b		;762e
	jr nz,pon_nibble_bajo		;7630   ; B' bit 0 = 1: la mitad baja
	rrca			;7632   ; nibble a la mitad alta
	rrca			;7633
	rrca			;7634
	rrca			;7635
	and b			;7636   ; solo esa mitad
	jr pon_nibble2		;7637
pon_nibble_bajo:		; la mitad baja, con la alta que ya estaba
	and b			;7639   ; mascara y lo que habia
	or (hl)			;763a
pon_nibble2:		; guarda y cambia de mitad
	ld (hl),a			;763b   ; guarda
	rrc b		;763c   ; la mitad siguiente
	rrc b		;763e
	rrc b		;7640
	rrc b		;7642
	bit 7,b		;7644   ; bit 7 = 1: acabo de escribir la alta; vuelve
	exx			;7646
	ret z			;7647   ; la alta: nada mas
	exx			;7648
	inc hl			;7649   ; un byte mas; cada 0x40, un dibujo mas (+5)
	ld a,l			;764a
	and 03fh		;764b
	jr nz,bloque_lleno		;764d   ; no es un dibujo entero
	inc (ix+005h)		;764f   ; 0xDA05 + 1: un dibujo mas
bloque_lleno:		; si se llega al final del bloque (0xDA0A), se pasa
	push de			;7652
	ex de,hl			;7653   ; fin del bloque?
	ld hl,(0da0ah)		;7654
	and a			;7657
	sbc hl,de		;7658   ; el puntero llego al fin del bloque?
	ex de,hl			;765a
	call z,bloque_nuevo		;765b   ; si: lo pasa y empieza otro
	pop de			;765e
	exx			;765f
	ret			;7660
bloque_nuevo:		; pasa el bloque y empieza otro de 0x20 dibujos en la fila siguiente
	exx			;7661
	push de			;7662
	push bc			;7663
	call bloque_pasa		;7664   ; 0x7612
	ld l,000h		;7667   ; la fila siguiente
	ld a,h			;7669
	and 0fch		;766a
	ld h,a			;766c
	ld (0da00h),hl		;766d   ; 0xDA00 = HL con L = 0 y H & 0xFC
	pop bc			;7670
	pop de			;7671
	exx			;7672
	xor a			;7673   ; bloque vacio
	ld (0da05h),a		;7674   ; 0xDA05 = 0
	ld (ix+004h),020h		;7677   ; +4 = 0x20 dibujos por bloque
	ld hl,0da00h		;767b
	ld (0da0ah),hl		;767e   ; 0xDA0A = 0xDA00: el fin del bloque, de nuevo
	ld hl,08800h		;7681
	ld (0da02h),hl		;7684   ; 0xDA02 = 0x8800
	ld hl,0d200h		;7687   ; HL' = 0xD200: el bufer desde el principio
	ret			;768a
bloque_a_tabla:		; los dibujos de 0xD200 (8 filas de 8 bytes) a su sitio en la tabla de 0x8800 (filas de 0x100)
	ld hl,(0da02h)		;768b   ; destino y origen
	ld de,0d200h		;768e   ; desde 0xD200
	ld a,(0da04h)		;7691
	ld b,a			;7694   ; B = dibujos
dibujo_a_tabla:		; un dibujo
	push bc			;7695
	push hl			;7696
	ld c,008h		;7697   ; 8 filas
fila_a_tabla:		; 8 bytes
	push hl			;7699
	ld b,008h		;769a   ; 8
byte_a_tabla:		; un byte
	ld a,(de)			;769c   ; ldi a mano
	ld (hl),a			;769d
	inc de			;769e
	inc hl			;769f
	djnz byte_a_tabla		;76a0
	pop hl			;76a2
	inc h			;76a3   ; la fila siguiente esta 0x100 mas alla
	dec c			;76a4
	jr nz,fila_a_tabla		;76a5   ; las 8 filas
	pop hl			;76a7   ; el dibujo siguiente: 8 bytes a la derecha
	ld a,008h		;76a8
	add a,l			;76aa
	ld l,a			;76ab
	jr nc,dibujo_siguiente		;76ac   ; sin acarreo
	inc h			;76ae   ; con acarreo: H + 1
dibujo_siguiente:		; 8 bytes a la derecha
	pop bc			;76af   ; el siguiente
	djnz dibujo_a_tabla		;76b0   ; los B dibujos
	ret			;76b2
marcas_dibujos:		; por dibujo: 0x80 si tiene algun pixel transparente (0) y 0 si es opaco, en 0x8D00
	xor a			;76b3   ; 0xDA08 = 0
	ld (0da08h),a		;76b4   ; 0xDA08 = 0
	ld hl,(0da02h)		;76b7
	ld (0da0ch),hl		;76ba   ; 0xDA0C = el primero
	ld a,(0da04h)		;76bd   ; dibujos
	ld c,a			;76c0   ; C = cuantos
marca_dibujo:		; un dibujo de 8x8
	ld hl,(0da0ch)		;76c1   ; su sitio
	ld b,008h		;76c4
marca_fila:		; 8 filas
	push bc			;76c6
	ld b,008h		;76c7   ; 8 bytes
marca_byte:		; dos pixeles: si alguno es 0, cuenta
	push bc			;76c9
	ld a,(hl)			;76ca   ; pixel bajo
	and 00fh		;76cb
	jr z,marca_transparente		;76cd   ; 0: transparente
	ld a,(hl)			;76cf   ; pixel alto
	and 0f0h		;76d0
	jr nz,marca_byte2		;76d2   ; alto 0: transparente (0x76D4 cuenta)
marca_transparente:		; un pixel 0 mas (+8)
	inc (ix+008h)		;76d4   ; cuenta
marca_byte2:		; el siguiente
	inc hl			;76d7   ; siguiente byte
	pop bc			;76d8
	djnz marca_byte		;76d9   ; los B bytes de la fila
	ld de,000f8h		;76db   ; la fila siguiente
	add hl,de			;76de   ; la fila siguiente (0x100 - 8)
	pop bc			;76df
	djnz marca_fila		;76e0   ; las filas
	ld hl,(0da0ch)		;76e2   ; el dibujo siguiente
	ld de,00008h		;76e5
	add hl,de			;76e8
	ld (0da0ch),hl		;76e9   ; 0xDA0C = el siguiente
	call 0c289h		;76ec   ; -> f04 bancos_normal
	ld a,(0da08h)		;76ef   ; opaco = 0x80; con transparentes = 0
	and a			;76f2   ; contado algun transparente?
	ld a,000h		;76f3
	jr nz,marca_pon		;76f5   ; si: 0
	ld a,080h		;76f7   ; no: 0x80 (opaco)
marca_pon:		; la marca en 0x8D00 y el siguiente
	ld de,(0da06h)		;76f9   ; 0xDA06
	ld (de),a			;76fd   ; al 0x8D00 + dibujo
	inc de			;76fe
	ld (0da06h),de		;76ff   ; 0xDA06 + 1
	call 0c275h		;7703   ; -> f04 bancos_45
	xor a			;7706
	ld (0da08h),a		;7707   ; 0xDA08 = 0
	dec c			;770a
	jr nz,marca_dibujo		;770b   ; los C dibujos
	ret			;770d
capa_altura:		; 0x87EB = A - 0x80 (minimo 0)
	sub 080h		;770e   ; A - 0x80
	jr nc,capa_altura2		;7710
	xor a			;7712   ; 0 como minimo
capa_altura2:		; 0x87EB
	ld (087ebh),a		;7713   ; guarda
	ret			;7716
fondo_forma1:		; descomprime el fondo (de 0x9000) a 0x8800 por nibbles, D filas de 0x20 dibujos, y lo manda a la VRAM
	push hl			;7717
	ld l,d			;7718   ; D * 0x20 + 0x8800: el final
	ld h,000h		;7719
	add hl,hl			;771b
	add hl,hl			;771c
	add hl,hl			;771d
	add hl,hl			;771e
	add hl,hl			;771f   ; HL = D * 0x20
	ld bc,08800h		;7720
	add hl,bc			;7723
	ld (0da00h),hl		;7724   ; 0xDA00 = 0x8800 + D * 0x20: el final del bufer
	pop hl			;7727
	exx			;7728
	ld hl,08800h		;7729   ; de 0x9000 a 0x8800
	ld de,09000h		;772c
	ld c,0f0h		;772f   ; C' = B' = 0xF0: empieza por el nibble alto
	ld b,c			;7731
	exx			;7732
fondo_tramo:		; como 0x75CF
	call lee_nibble		;7733   ; nibble de control
	or a			;7736
	jr z,fondo_larga		;7737   ; 0: cabecera larga
	bit 3,a		;7739
	jr z,fondo_repite		;773b   ; bit 3 a 0: repeticion
	res 3,a		;773d   ; B = N: copia de N
fondo_copia:		; B nibbles
	ld b,a			;773f   ; cuantos
fondo_copia1:		; uno
	call lee_nibble		;7740   ; el nibble
	call fondo_nibble		;7743   ; al bufer
	djnz fondo_copia1		;7746   ; los N
	jr fondo_tramo		;7748
fondo_repite:		; B veces el siguiente
	ld b,a			;774a   ; cuantos
	call lee_nibble		;774b
	ld c,a			;774e   ; C = el nibble a repetir
fondo_repite1:		; uno
	ld a,c			;774f   ; el nibble
	call fondo_nibble		;7750   ; al bufer
	djnz fondo_repite1		;7753   ; las N
	jr fondo_tramo		;7755
fondo_larga:		; cabecera larga
	call lee_nibble		;7757   ; alto
	rrca			;775a
	rrca			;775b
	rrca			;775c
	rrca			;775d
	ld c,a			;775e   ; C = nibble alto * 16
	call lee_nibble		;775f   ; bajo
	or c			;7762   ; el byte
	or a			;7763
	ret z			;7764   ; 0: fin
	bit 7,a		;7765
	jr z,fondo_repite		;7767   ; bit 7 a 0: repeticion
	res 7,a		;7769   ; bit 7: copia
	jr fondo_copia		;776b
fondo_nibble:		; como 0x762D; al llenar 0x8800-final, a la VRAM (0x77BB)
	exx			;776d   ; mitad
	bit 0,b		;776e
	jr nz,fondo_nibble_bajo		;7770   ; la mitad baja
	rrca			;7772   ; a la mitad alta
	rrca			;7773
	rrca			;7774
	rrca			;7775
	and b			;7776
	jr fondo_nibble2		;7777
fondo_nibble_bajo:		; mitad baja
	and b			;7779   ; con lo que habia
	or (hl)			;777a
fondo_nibble2:		; guarda y cambia de mitad
	ld (hl),a			;777b   ; guarda
	rrc b		;777c   ; cambia de mitad
	rrc b		;777e
	rrc b		;7780
	rrc b		;7782
	bit 7,b		;7784   ; bit 7: acabo de escribir la alta
	exx			;7786
	ret z			;7787   ; nada mas
	exx			;7788
	inc hl			;7789   ; fin del bufer?
	push de			;778a
	ex de,hl			;778b
	ld hl,(0da00h)		;778c
	and a			;778f
	sbc hl,de		;7790
	ex de,hl			;7792
	call z,fondo_vram		;7793   ; si: a la VRAM y desde 0x8800 otra vez
	pop de			;7796
	exx			;7797
	ret			;7798
lee_nibble:		; A = el nibble siguiente de (DE'), alto o bajo segun C'
	exx			;7799   ; C' = mascara
	bit 0,c		;779a
	jr nz,lee_nibble_bajo		;779c   ; bit 0 = 1: el nibble bajo
	ld a,(de)			;779e   ; nibble alto
	and c			;779f
	rrc c		;77a0   ; la mascara al bajo
	rrc c		;77a2
	rrc c		;77a4
	rrc c		;77a6
	rrca			;77a8   ; a los bits 0-3
	rrca			;77a9
	rrca			;77aa
	rrca			;77ab
	exx			;77ac
	ret			;77ad
lee_nibble_bajo:		; el bajo y DE' + 1
	ld a,(de)			;77ae   ; nibble bajo
	and c			;77af
	rrc c		;77b0   ; la mascara otra vez al alto
	rrc c		;77b2
	rrc c		;77b4
	rrc c		;77b6
	inc de			;77b8   ; el byte siguiente
	exx			;77b9
	ret			;77ba
fondo_vram:		; el bufer a la VRAM (0x7A31) y otra vez desde 0x8800
	exx			;77bb
	push de			;77bc
	push bc			;77bd
	ld b,d			;77be   ; B = D: las filas
	call tabla_vram		;77bf   ; 0x7A31
	pop bc			;77c2
	pop de			;77c3
	exx			;77c4
	ld hl,08800h		;77c5   ; HL' = 0x8800
	ret			;77c8
fondo_forma2:		; el fondo por planos: 4 flujos (0xD210-0xD216) de bits 8, 4, 2 y 1 que se suman en 0x8800
	push hl			;77c9
	ld l,d			;77ca   ; el final del bufer
	ld h,000h		;77cb
	add hl,hl			;77cd
	add hl,hl			;77ce
	add hl,hl			;77cf
	add hl,hl			;77d0
	add hl,hl			;77d1
	ld bc,08800h		;77d2
	add hl,bc			;77d5
	ld (0da00h),hl		;77d6   ; 0xDA00 = 0x8800 + D * 0x20
	push de			;77d9
	ld hl,0d200h		;77da   ; 0xD200-0xD207 a 0
	ld de,0d201h		;77dd
	ld (hl),000h		;77e0
	ld bc,00007h		;77e2
	ldir		;77e5   ; 0xD200-0xD207 a 0
	ld hl,09000h		;77e7   ; cabecera de 0x10 bytes de 0x9000 a 0xD208
	ld de,0d208h		;77ea
	ld bc,00010h		;77ed
	ldir		;77f0   ; 0x9000-0x900F -> 0xD208-0xD217
	ld de,09000h		;77f2   ; los cuatro desplazamientos, desde 0x9000
	ld hl,(0d210h)		;77f5
	add hl,de			;77f8
	ld (0d210h),hl		;77f9   ; 0xD210 = 0x9000 + el primero (plano de 8)
	ld a,(hl)			;77fc   ; el primer byte del primer plano - 0x80: 0xD225
	sub 080h		;77fd
	ld (0d225h),a		;77ff
	ld hl,(0d212h)		;7802
	add hl,de			;7805
	ld (0d212h),hl		;7806   ; 0xD212 = 0x9000 + el segundo (4)
	ld hl,(0d214h)		;7809
	add hl,de			;780c
	ld (0d214h),hl		;780d   ; 0xD214 (2)
	ld hl,(0d216h)		;7810
	add hl,de			;7813
	ld (0d216h),hl		;7814   ; 0xD216 (1)
	ld hl,0d208h		;7817   ; bit 3 en los 8 contadores
	ld b,008h		;781a
marca_planos:		; bit 3
	set 3,(hl)		;781c   ; bit 3
	inc hl			;781e
	djnz marca_planos		;781f   ; los 8
	ld hl,08800h		;7821   ; 0x8800 a 0
	ld de,08801h		;7824
	ld (hl),000h		;7827
	ld bc,007ffh		;7829
	ldir		;782c   ; 0x800 bytes a 0
	pop de			;782e
	pop hl			;782f
	exx			;7830   ; plano de 8 (o lleno, 0x7948)
	ld c,008h		;7831   ; C' = 8: el valor del plano
	ld de,(0d210h)		;7833
	ld hl,0d218h		;7837   ; su estado en 0xD218
	ld (0da02h),hl		;783a
	ld a,(0d225h)		;783d
	and a			;7840
	jr nz,plano8		;7841   ; no es 0x80: bits
	call plano_lleno		;7843   ; 0x80: el plano entero de 1 (0x7948)
	jr planos_resto		;7846   ; los otros
plano8:		; el plano de 8 con 0x78DB
	call plano_tramo		;7848   ; 0x78DB
planos_resto:		; los de 4, 2 y 1
	ld c,004h		;784b   ; 4
	ld de,(0d212h)		;784d   ; desde 0xD212
	ld hl,0d220h		;7851   ; estado en 0xD220
	ld (0da02h),hl		;7854
	call plano_tramo		;7857   ; su tanda
	ld c,002h		;785a   ; plano de 2
	ld de,(0d214h)		;785c   ; desde 0xD214
	ld hl,0d228h		;7860   ; estado en 0xD228
	ld (0da02h),hl		;7863
	call plano_tramo		;7866   ; su tanda
	ld c,001h		;7869   ; plano de 1
	ld de,(0d216h)		;786b   ; desde 0xD216
	ld hl,0d230h		;786f   ; estado en 0xD230
	ld (0da02h),hl		;7872
	call plano_tramo		;7875   ; su tanda
	call colores_bufer		;7878   ; colores y a la VRAM
	call fondo_a_vram		;787b   ; y a la VRAM
planos_sigue:		; la tanda siguiente de cada plano, hasta que se acaben
	ld c,008h		;787e   ; 8
	ld hl,0d218h		;7880   ; estado en 0xD218
	ld (0da02h),hl		;7883
	ld a,(0d225h)		;7886
	and a			;7889
	jr nz,plano8_sigue		;788a   ; bits
	call plano_lleno		;788c   ; lleno
	jr planos_sigue2		;788f
plano8_sigue:		; 0x78C3
	call plano_sigue		;7891   ; sigue
planos_sigue2:		; Z: se acabo
	exx			;7894   ; fin?
	ret z			;7895
	exx			;7896
	ld c,004h		;7897   ; 4
	ld hl,0d220h		;7899   ; estado en 0xD220
	ld (0da02h),hl		;789c
	call plano_sigue		;789f   ; sigue
	exx			;78a2
	ret z			;78a3   ; se acabo
	exx			;78a4
	ld c,002h		;78a5   ; 2
	ld hl,0d228h		;78a7   ; estado en 0xD228
	ld (0da02h),hl		;78aa
	call plano_sigue		;78ad   ; sigue
	ld c,001h		;78b0   ; 1
	ld hl,0d230h		;78b2   ; estado en 0xD230
	ld (0da02h),hl		;78b5
	call plano_sigue		;78b8   ; sigue
	call colores_bufer		;78bb   ; los colores
	call fondo_a_vram		;78be   ; a la VRAM
	jr planos_sigue		;78c1   ; la tanda siguiente
plano_sigue:		; retoma un plano donde lo dejo (contador y puntero en (0xDA02))
	ld hl,(0da02h)		;78c3   ; contador, puntero
	ld a,(hl)			;78c6
	inc hl			;78c7
	ld e,(hl)			;78c8   ; DE = el puntero
	inc hl			;78c9
	ld d,(hl)			;78ca
	ld hl,08800h		;78cb   ; HL = 0x8800 otra vez
	ld b,a			;78ce   ; B = el contador
	and 07fh		;78cf
	jr z,plano_tramo		;78d1   ; 0: a leer un control nuevo
	bit 7,b		;78d3   ; bit 7: estaba en una copia
	jr z,plano_repite		;78d5   ; bit 7 a 0: estaba en una repeticion
	res 7,b		;78d7   ; B = lo que quedaba de la copia
	jr plano_copia		;78d9
plano_tramo:		; bytes de control: 0 fin; bit 7 = N bytes copiados; sin el = N veces el siguiente
	ld hl,08800h		;78db   ; al principio del bufer
plano_control:		; el byte de control
	ld a,(de)			;78de   ; 0: fin
	and a			;78df
	ret z			;78e0   ; 0: fin del plano
	inc de			;78e1
	ld b,a			;78e2
	and 07fh		;78e3   ; bit 7?
	cp b			;78e5
	jr z,plano_repite		;78e6   ; sin el bit 7: repeticion
	ld b,a			;78e8   ; con el: copia de N bytes
plano_copia:		; N bytes, cada uno sumado (0x792C)
	ld a,(de)			;78e9   ; el byte
	inc de			;78ea
	push de			;78eb
	call suma_plano		;78ec   ; 4 pixeles de este plano
	push hl			;78ef
	ld de,(0da00h)		;78f0   ; bufer lleno?
	and a			;78f4
	sbc hl,de		;78f5
	pop hl			;78f7
	pop de			;78f8
	jr z,plano_lleno_copia		;78f9   ; lleno: guarda donde iba
	djnz plano_copia		;78fb   ; los N
	jr plano_control		;78fd   ; el control siguiente
plano_repite:		; N veces el mismo
	ld a,(de)			;78ff   ; el byte
	inc de			;7900
plano_repite1:		; uno
	push de			;7901
	push af			;7902
	call suma_plano		;7903   ; sumado
	pop af			;7906
	push hl			;7907
	ld de,(0da00h)		;7908   ; lleno?
	and a			;790c
	sbc hl,de		;790d
	pop hl			;790f
	pop de			;7910
	jr z,plano_guarda		;7911   ; lleno: guarda donde iba
	djnz plano_repite1		;7913   ; las N
	jr plano_control		;7915   ; el control siguiente
plano_lleno_copia:		; se paro en una copia: bit 7
	inc de			;7917   ; bit 7
	set 7,b		;7918
plano_guarda:		; guarda contador y puntero en (0xDA02) para seguir
	dec de			;791a   ; uno menos
	dec b			;791b   ; ...y la cuenta, la que queda
	ld a,b			;791c
	and a			;791d
	jr nz,plano_guarda2		;791e   ; quedan: el puntero en el byte
	inc de			;7920   ; no: detras
plano_guarda2:		; (0xDA02) = B, DE; NZ: hay mas
	ld hl,(0da02h)		;7921   ; guarda
	ld (hl),b			;7924   ; contador
	inc hl			;7925
	ld (hl),e			;7926   ; puntero
	inc hl			;7927
	ld (hl),d			;7928
	xor a			;7929
	inc a			;792a   ; NZ: queda plano
	ret			;792b
suma_plano:		; 4 pixeles: cada pareja de bits de D suma C*16 y C a los nibbles de (HL)
	push bc			;792c   ; C*16
	ld d,a			;792d   ; D = 8 bits: uno por pixel (8 pixeles)
	ld a,c			;792e
	add a,a			;792f
	add a,a			;7930
	add a,a			;7931
	add a,a			;7932
	ld e,a			;7933   ; E = C * 16 (el plano en el nibble alto)
	ld b,004h		;7934   ; 4 bytes
suma_pixel:		; dos pixeles
	xor a			;7936   ; A = 0
	rl d		;7937   ; el de la izquierda
	jr nc,suma_pixel2		;7939   ; bit a 0: nada en el pixel izquierdo
	add a,e			;793b   ; C * 16
suma_pixel2:		; el de la derecha
	rl d		;793c   ; bit
	jr nc,suma_guarda		;793e   ; bit a 0: nada en el derecho
	add a,c			;7940   ; + C
suma_guarda:		; suma y guarda
	add a,(hl)			;7941   ; suma
	ld (hl),a			;7942
	inc hl			;7943   ; el byte siguiente
	djnz suma_pixel		;7944   ; los 4
	pop bc			;7946
	ret			;7947
plano_lleno:		; todo el bufer con el plano lleno (0xFF)
	ld hl,08800h		;7948   ; 0xFF
	ld a,0ffh		;794b
plano_lleno1:		; un byte
	push af			;794d
	call suma_plano		;794e   ; suma
	pop af			;7951
	push hl			;7952   ; se acabo el bufer?
	ld de,(0da00h)		;7953
	and a			;7957
	sbc hl,de		;7958
	pop hl			;795a
	jr nz,plano_lleno1		;795b   ; no: otro
	and a			;795d   ; Z: fin
	ret			;795e
colores_bufer:		; cada nibble de 0x8800 pasa por la tabla de colores de 0xD200 (0x800 bytes)
	push bc			;795f   ; 0x800 bytes
	ld de,08800h		;7960
	ld bc,00800h		;7963   ; 0x800 bytes
color_byte:		; un byte: los dos nibbles por la tabla
	push bc			;7966
	ld a,(de)			;7967   ; alto
	ld b,a			;7968
	rra			;7969
	rra			;796a
	rra			;796b
	rra			;796c
	and 00fh		;796d
	ld h,0d2h		;796f   ; la tabla de colores (0xD2xx)
	ld l,a			;7971   ; ...L = el nibble: el color de la tabla
	ld a,(hl)			;7972   ; el color...
	add a,a			;7973
	add a,a			;7974
	add a,a			;7975
	add a,a			;7976
	ld c,a			;7977   ; ...al nibble alto
	ld a,b			;7978   ; bajo
	and 00fh		;7979
	ld h,0d2h		;797b
	ld l,a			;797d
	ld a,(hl)			;797e   ; el color del bajo
	or c			;797f   ; junta los dos
	ld (de),a			;7980   ; guardado
	inc de			;7981
	pop bc			;7982
	dec bc			;7983   ; 0x800 veces
	ld a,b			;7984
	or c			;7985
	jr nz,color_byte		;7986   ; los 0x800
	pop bc			;7988
	ret			;7989
fondo_a_vram:		; el bufer a la VRAM (0x7A38) y a 0
	exx			;798a   ; 0x7A38
	push de			;798b
	ld b,d			;798c   ; B = D: las filas
	call tabla_vram2		;798d
	pop de			;7990
	exx			;7991
	ld hl,08800h		;7992   ; borra 0x8800
	ld de,08801h		;7995
	ld (hl),000h		;7998
	ld bc,007ffh		;799a
	ldir		;799d
	ret			;799f
colores_tabla:		; A = fila de la tabla de 0xD200: los 16 colores de (DE) en nibbles, 8 veces
	add a,a			;79a0   ; fila * 8
	add a,a			;79a1
	add a,a			;79a2
	ld c,a			;79a3   ; C = fila * 8
	ld h,0d2h		;79a4   ; H = 0xD2: la tabla
	ld b,008h		;79a6   ; 8 lineas
colores_fila:		; una fila
	push bc			;79a8   ; de la tabla
	ld l,c			;79a9
	ld b,004h		;79aa   ; 4 bytes = 8 colores
colores_par:		; dos colores de un byte
	ld a,(de)			;79ac   ; alto
	and 0f0h		;79ad
	rrca			;79af
	rrca			;79b0
	rrca			;79b1
	rrca			;79b2
	ld (hl),a			;79b3   ; el color del nibble alto
	inc l			;79b4
	ld a,(de)			;79b5   ; bajo
	and 00fh		;79b6
	ld (hl),a			;79b8   ; el del bajo
	inc de			;79b9
	inc l			;79ba
	djnz colores_par		;79bb   ; los 4
	pop bc			;79bd
	inc h			;79be   ; la linea siguiente de la tabla (0x100 mas)
	djnz colores_fila		;79bf   ; las 8
	ret			;79c1
colores_defecto:		; la tabla de 0xD200: 8 filas con los colores 0-15 seguidos
	ld b,008h		;79c2   ; 8 filas
	ld hl,0d200h		;79c4   ; en 0xD200
	xor a			;79c7   ; desde el color 0
colores_defecto2:		; una fila
	push bc			;79c8
	ld b,010h		;79c9   ; 16
colores_defecto3:		; 8 veces el color
	push bc			;79cb
	ld bc,00008h		;79cc   ; 0x40E5
	call 040e5h		;79cf   ; -> f05 rellena | 8 bytes del color A
	pop bc			;79d2
	inc a			;79d3   ; el color siguiente (0-15)
	and 00fh		;79d4
	djnz colores_defecto3		;79d6   ; 8 filas de la tabla
	pop bc			;79d8
	inc h			;79d9   ; la linea siguiente (0x100 mas)
	ld l,000h		;79da
	djnz colores_defecto2		;79dc   ; las 8
	ret			;79de
bloque_colores:		; la tabla de colores al bloque (0x7A55) con B = 0
	ld b,000h		;79df   ; B = 0
	jp colores_dibujo		;79e1
bloque_vram:		; 8 filas del bloque a la VRAM (0xCC3C), con los sprites apagados si 0xB880 bit 6
	ld de,(0da00h)		;79e4   ; origen y destino
	ld hl,(0da02h)		;79e8
	di			;79eb
	ld a,020h		;79ec   ; banco 3 para mirar 0xB880 y otra vez el 5
	ld (0bffeh),a		;79ee   ; modo del cartucho 0x20 en 0xBFFE...
	ld a,003h		;79f1
	ld (0b000h),a		;79f3   ; ...para leer el banco 3 en 0xA000
	ld a,(0b880h)		;79f6
	bit 6,a		;79f9
	ld a,005h		;79fb
	ld (0b000h),a		;79fd   ; el banco 5 otra vez
	ld a,030h		;7a00
	ld (0bffeh),a		;7a02   ; 0xBFFE = 0x30
	ei			;7a05
	jr z,bloque_vram2		;7a06   ; bit 6 a 0: sin tocar los sprites
	push bc			;7a08   ; bit 6: sprites fuera
	push de			;7a09
	push hl			;7a0a
	call 0cd0ah		;7a0b   ; -> f04 sprites_fuera
	pop hl			;7a0e
	pop de			;7a0f
	pop bc			;7a10
	res 7,d		;7a11   ; la RAM por 0x0000-0x7FFF
bloque_vram2:		; C = 8 filas; DE = VRAM / 2, HL = RAM
	ld c,008h		;7a13   ; 8
bloque_fila:		; una fila: B * 8 bytes (o 0x100)
	push bc			;7a15
	push hl			;7a16
	ld a,b			;7a17   ; bytes
	add a,a			;7a18
	add a,a			;7a19
	add a,a			;7a1a
	ld c,a			;7a1b   ; C = B * 8 bytes
	ld b,000h		;7a1c
	jr nz,bloque_fila2		;7a1e   ; distinto de 0
	inc b			;7a20   ; B = 0: 0x100 bytes
bloque_fila2:		; a la VRAM
	call 0cc3ch		;7a21   ; -> f04 ram_a_vram | 0xCC3C
	ld hl,00080h		;7a24   ; la fila siguiente de la VRAM
	add hl,de			;7a27   ; la VRAM 0x100 mas alla (0x80 * 2): la linea siguiente
	ex de,hl			;7a28
	pop hl			;7a29
	inc h			;7a2a   ; la RAM 0x100 mas alla
	pop bc			;7a2b
	dec c			;7a2c
	jr nz,bloque_fila		;7a2d   ; las C filas
	ex de,hl			;7a2f
	ret			;7a30
tabla_vram:		; colores (0x7A55) y a la VRAM (0x7A38)
	push hl			;7a31
	push bc			;7a32
	call colores_dibujo		;7a33   ; 0x7A55
	pop bc			;7a36
	pop hl			;7a37
tabla_vram2:		; la tabla de 0x8800 (C = 8 filas de B * 4 bytes) a la VRAM DE
	ld de,08800h		;7a38   ; 8
	ld c,008h		;7a3b
tabla_fila:		; una fila
	push bc			;7a3d
	ld a,b			;7a3e   ; bytes
	add a,a			;7a3f
	add a,a			;7a40
	ld c,a			;7a41   ; C = B * 4
	ld b,000h		;7a42
	jr nz,tabla_fila2		;7a44   ; distinto de 0
	inc b			;7a46   ; 0: 0x100
tabla_fila2:		; a la VRAM
	ex de,hl			;7a47
	call 0cc3ch		;7a48   ; -> f04 ram_a_vram | 0xCC3C
	ex de,hl			;7a4b
	ld bc,00080h		;7a4c
	add hl,bc			;7a4f   ; la linea siguiente
	pop bc			;7a50
	dec c			;7a51
	jr nz,tabla_fila		;7a52   ; las C
	ret			;7a54
colores_dibujo:		; cada pixel de 0x8800 por la tabla de colores (D2xx), 8 filas
	ld hl,08800h		;7a55   ; B * 4 bytes
	ld a,b			;7a58
	add a,a			;7a59
	add a,a			;7a5a
	ld b,a			;7a5b   ; B = bytes por fila
	ld de,00000h		;7a5c   ; D = columna (0-7), E = fila (0-7) en el patron
	ld c,008h		;7a5f   ; 8 filas
colores_fila2:		; una fila
	push bc			;7a61   ; B
colores_byte2:		; un byte
	push bc			;7a62
	ld a,(hl)			;7a63   ; pixel alto: indice + columna
	and 0f0h		;7a64
	rrca			;7a66   ; nibble alto * 8 + columna...
	or d			;7a67
	ld c,a			;7a68
	ld a,e			;7a69
	add a,080h		;7a6a   ; fila de la tabla: 0x80 + fila
	ld b,a			;7a6c   ; ...en la fila 0x80 + E: la tabla de 0x8000 (un patron de 8x8 por color)
	ld a,(bc)			;7a6d   ; el color de verdad
	add a,a			;7a6e
	add a,a			;7a6f
	add a,a			;7a70
	add a,a			;7a71   ; al nibble alto
	push af			;7a72
	inc d			;7a73   ; la columna siguiente
	ld a,(hl)			;7a74   ; pixel bajo
	and 00fh		;7a75
	add a,a			;7a77
	add a,a			;7a78
	add a,a			;7a79   ; nibble bajo * 8
	or d			;7a7a   ; + columna
	ld c,a			;7a7b
	ld a,(bc)			;7a7c   ; el color
	and 00fh		;7a7d
	pop bc			;7a7f
	or b			;7a80   ; los dos pixeles juntos
	ld (hl),a			;7a81
	inc hl			;7a82
	inc d			;7a83
	res 3,d		;7a84   ; columna 0-7
	pop bc			;7a86   ; B bytes
	djnz colores_byte2		;7a87   ; los B bytes
	pop bc			;7a89
	inc e			;7a8a   ; la fila del patron siguiente
	res 3,e		;7a8b   ; de 0 a 7
	dec c			;7a8d
	jr nz,colores_fila2		;7a8e   ; las 8
	ret			;7a90
copia_trozo:		; HL (fila, columna) en pixeles y a 0x7AA7
	ld a,h			;7a91   ; columna * 4
	add a,a			;7a92
	add a,a			;7a93
	ld h,a			;7a94   ; H = columna * 4 (parejas)
	ld a,l			;7a95
	add a,a			;7a96
	add a,a			;7a97
	add a,a			;7a98
	ld l,a			;7a99   ; L = fila * 8 (lineas)
	jr copia_rect		;7a9a
copia_escena:		; el recuadro de 0x9826/0x9828 de la pagina de trabajo a la pantalla
	ld hl,00000h		;7a9c   ; desde (0,0)
	ld de,(09826h)		;7a9f
	ld bc,(09828h)		;7aa3
copia_rect:		; HL origen (automodificado en 0x7AAB), DE destino, BC tamano: copia del VDP (0xCDF6, o 0xCEA0 con 0xB59C)
	ld (07aabh),hl		;7aa7   ; el origen en el ld de 0x7AAA
	ld hl,00000h		;7aaa   ; (el 0 lo pisa 0x7AA7)
	ld a,e			;7aad   ; destino y tamano en pixeles
	add a,a			;7aae
	add a,a			;7aaf
	add a,a			;7ab0
	ld e,a			;7ab1   ; E = fila * 8
	ld a,d			;7ab2
	add a,a			;7ab3
	add a,a			;7ab4
	ld d,a			;7ab5   ; D = columna * 4
	ld a,c			;7ab6
	add a,a			;7ab7
	add a,a			;7ab8
	add a,a			;7ab9
	ld c,a			;7aba   ; C = alto * 8
	ld a,b			;7abb
	add a,a			;7abc
	add a,a			;7abd
	ld b,a			;7abe   ; B = ancho * 4
	ld a,(0b59ch)		;7abf   ; 0xB59C: la otra forma
	and a			;7ac2
	jp nz,copia_rect2		;7ac3   ; 0xB59C: la copia de 0xCEA0
	ld a,001h		;7ac6   ; de la pagina 1 a la 0
	jp 0cdf6h		;7ac8   ; -> f04 vdp_copia
copia_rect2:		; 0xCEA0 con 0x28
	ld a,028h		;7acb   ; 0x28
	jp 0cea0h		;7acd   ; -> f04 vdp_copia2
cortina:		; las 30 posiciones de 0x7ADE a 0xDB82 y la cortina que se abre (0x7D97)
	ld hl,07adeh		;7ad0   ; 0x1E bytes
	ld de,0db82h		;7ad3
	ld bc,0001eh		;7ad6   ; 30 bytes
	ldir		;7ad9
	jp cortina_abre		;7adb   ; y se abre

; ----------------------------------------------------------------------
; DATOS leido_7ADE: lo nombran f08@7AD0 (30 bytes)
;   0x7ade..0x7afc  (30 bytes)
DATA_leido_7ADE:
	defb 0d8h,06ah,0cah,078h,0beh,084h,0b4h,08eh,0ach,096h,0a6h,09ch,0a2h,0a0h,0a0h,0a2h	; 7ade  .j.x............
	defb 0a2h,0a0h,0a6h,09ch,0ach,096h,0b4h,08eh,0beh,084h,0cah,078h,0d8h,06ah	; 7aee  ...........x.j

; ======================================================================
; CODIGO 0x7afc..0x7f48  (1100 bytes)
; ======================================================================


colores_registro:		; los colores del registro (HL): 8 entradas de 2 bytes = color de la fuente kanji en 0xBA00 (RAM principal)
	ld de,0da00h		;7afc   ; 0x10 bytes a 0xDA00
	ld bc,00010h		;7aff
	ldir		;7b02
	ld hl,0da00h		;7b04   ; 7 filas + la 0
	ld bc,00701h		;7b07
colores_registro1:		; una fila
	push bc			;7b0a
	call colores_entrada		;7b0b   ; 0x7B14
	pop bc			;7b0e
	inc c			;7b0f   ; el color siguiente
	djnz colores_registro1		;7b10   ; los B
	ld c,000h		;7b12   ; C = 0
colores_entrada:		; la palabra: 0xFFFF = nada; si no, 0x7B23
	ld e,(hl)			;7b14   ; la palabra
	inc hl			;7b15
	ld d,(hl)			;7b16
	inc hl			;7b17
	ld a,e			;7b18   ; 0xFFFF?
	and d			;7b19
	inc a			;7b1a
	ret z			;7b1b   ; 0xFFFF: nada
	push hl			;7b1c   ; la entrada N
	ex de,hl			;7b1d
	call colores_de_ram		;7b1e   ; los colores N
	pop hl			;7b21
	ret			;7b22
colores_de_ram:		; 4 bytes de 0xBA00 + 4*N (RAM principal, fichero 3C) copiados 4 veces y a la tabla de colores (0x79A0)
	push hl			;7b23   ; RAM principal en la pagina 2
	push bc			;7b24
	ld a,(0f343h)		;7b25   ; RAMAD2: la RAM principal
	ld hl,08000h		;7b28
	call 00024h		;7b2b   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop bc			;7b2e
	pop hl			;7b2f
	ld a,c			;7b30   ; 0xBA00 + N * 4
	add hl,hl			;7b31
	add hl,hl			;7b32   ; N * 4
	ld de,0ba00h		;7b33
	add hl,de			;7b36   ; HL = 0xBA00 + N * 4
	ld bc,00004h		;7b37
	ld de,0da10h		;7b3a   ; a 0xDA10
	ldir		;7b3d
	push af			;7b3f   ; el cartucho otra vez
	ld a,(0db03h)		;7b40
	ld hl,08000h		;7b43
	call 00024h		;7b46   ; BIOS ENASLT - Switches to specified slot and page definitively
	pop af			;7b49
	ei			;7b4a   ; (ENASLT deja DI)
	ld de,(0da10h)		;7b4b   ; 4 bytes -> 8, y tres copias
	ld bc,(0da12h)		;7b4f   ; BC = los bytes 3 y 4
	ld hl,0da12h		;7b53   ; 0xDA10-0xDA17 = b0 b1 b0 b1 b2 b3 b2 b3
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
	ld de,0da18h		;7b64   ; 0xDA10 -> 0xDA18 (8 bytes)
	ld bc,00008h		;7b67
	ldir		;7b6a
	ld hl,0da18h		;7b6c
	ld de,0da20h		;7b6f   ; 0xDA18 -> 0xDA20
	ld bc,00008h		;7b72
	ldir		;7b75
	ld hl,0da20h		;7b77
	ld de,0da28h		;7b7a   ; 0xDA20 -> 0xDA28
	ld bc,00008h		;7b7d
	ldir		;7b80
	ld de,0da10h		;7b82   ; los 32 bytes = 8 filas de 8 colores (en nibbles)
	jp colores_tabla		;7b85
orden_escena_0D:		; quita objetos (0x7BAD) y otros cambian de dibujo (0x7B9D)
	push ix		;7b88
	push hl			;7b8a
	call objetos_quita		;7b8b   ; 0x7BAD
	call 056edh		;7b8e   ; -> f05 pinta_todo | 0x56ED
	pop hl			;7b91
	call objetos_cambia		;7b92   ; los cambios
	pop ix		;7b95   ; IX otra vez
	push hl			;7b97
	call 05768h		;7b98   ; -> f05 pinta_cambios | 0x5768
	pop hl			;7b9b
	ret			;7b9c
objetos_cambia:		; pares (palabra, byte) hasta 0: el objeto de esa palabra pasa a la capa del byte
	call 041e3h		;7b9d   ; -> f05 lee_palabra | la palabra
	ld a,d			;7ba0   ; 0: fin
	or e			;7ba1
	ret z			;7ba2   ; 0: fin
	ld c,(hl)			;7ba3   ; la capa
	inc hl			;7ba4
	push hl			;7ba5
	ex de,hl			;7ba6   ; el objeto
	call objeto_cambia		;7ba7   ; a la capa C
	pop hl			;7baa
	jr objetos_cambia		;7bab   ; el siguiente
objetos_quita:		; palabras hasta 0: quita los objetos con ese numero (0x7BBC)
	call 041e3h		;7bad   ; -> f05 lee_palabra | la palabra
	ld a,d			;7bb0
	or e			;7bb1
	ret z			;7bb2   ; 0: fin
	inc hl			;7bb3   ; salta un byte
	push hl			;7bb4
	ex de,hl			;7bb5
	call objeto_quita		;7bb6   ; lo quita
	pop hl			;7bb9
	jr objetos_quita		;7bba   ; el siguiente
objeto_quita:		; 0x5A68 y busca en los 15 objetos de 0x8E00 el de numero L+1 (+0x13)
	push hl			;7bbc   ; 0x5A68
	call 05a68h		;7bbd   ; -> f05 movimiento_vacio
	pop hl			;7bc0
	ld ix,08e00h		;7bc1   ; 15 objetos de 0x8E00
	ld b,00fh		;7bc5
objeto_quita2:		; uno
	ld a,(ix+000h)		;7bc7   ; activo?
	and 07fh		;7bca   ; activo (sin el bit 7)?
	push bc			;7bcc
	call nz,objeto_quita3		;7bcd   ; si: es el?
	pop bc			;7bd0
	ld de,00020h		;7bd1
	add ix,de		;7bd4   ; el siguiente (0x20 bytes)
	djnz objeto_quita2		;7bd6   ; los 15
	ret			;7bd8
objeto_quita3:		; si es el, 0x6264
	ld a,l			;7bd9   ; +0x13
	inc a			;7bda
	cp (ix+013h)		;7bdb   ; +0x13 = L + 1: es el
	ret nz			;7bde   ; no: nada
	push hl			;7bdf
	call 06264h		;7be0   ; -> f05 objeto_cuadro | lo quita
	pop hl			;7be3
	ret			;7be4
objeto_cambia:		; 0x7BEF hasta que no haya mas
	push hl			;7be5   ; 0x7BEF
	push bc			;7be6
	call objeto_capa		;7be7
	pop bc			;7bea
	pop hl			;7beb
	ret nz			;7bec   ; NZ: no hay mas
	jr objeto_cambia		;7bed   ; otro
objeto_capa:		; mueve los dibujos de un objeto a otra capa y recoloca los demas
	ld a,c			;7bef   ; la capa nueva
	ld (0d200h),a		;7bf0   ; 0xD200 = la capa nueva
	call 06241h		;7bf3   ; -> f05 L_6241 | 0x6241: el objeto
	ret nz			;7bf6   ; no esta: NZ
	ld a,(ix+008h)		;7bf7   ; su capa
	ld (0d201h),a		;7bfa   ; 0xD201 = su capa
	inc a			;7bfd
	ld b,a			;7bfe   ; B = capa + 1
	ld a,c			;7bff
	and a			;7c00   ; capa nueva 0?
	ld a,b			;7c01
	jr z,objeto_capa2		;7c02   ; si: destino = capa + 1
	add a,(ix+01fh)		;7c04   ; si no: + sus dibujos (+0x1F)
objeto_capa2:		; posiciones de origen y destino en la VRAM
	ld (0d202h),a		;7c07   ; destino
	ld d,a			;7c0a   ; fila * 8 (bits 5-7) y columna * 8 (bits 0-4)
	and 0e0h		;7c0b
	srl a		;7c0d
	srl a		;7c0f
	ld e,a			;7c11   ; E = fila * 8 (lineas)
	ld a,d			;7c12
	and 01fh		;7c13
	add a,a			;7c15
	add a,a			;7c16
	add a,a			;7c17
	ld d,a			;7c18   ; D = columna * 8 (parejas)
	ld a,b			;7c19   ; origen
	add a,(ix+01eh)		;7c1a   ; + la altura de su capa
	ld b,a			;7c1d
	ld h,a			;7c1e
	and 0e0h		;7c1f
	srl a		;7c21
	srl a		;7c23
	ld l,a			;7c25   ; L = fila * 8
	ld a,h			;7c26
	and 01fh		;7c27
	add a,a			;7c29
	add a,a			;7c2a
	add a,a			;7c2b
	ld h,a			;7c2c   ; H = columna * 8
	push bc			;7c2d
	ld a,(0b5d5h)		;7c2e   ; 0xB5D5 - capa
	sub b			;7c31   ; cuantos quedan entre la capa y la libre
	jr z,objeto_capa3		;7c32   ; ninguno
	jp c,objeto_fuera		;7c34   ; detras: fuera
	ld b,a			;7c37
	ld c,000h		;7c38   ; C = 0
	push bc			;7c3a
	call mueve_dibujos		;7c3b   ; los dibujos a su sitio nuevo (0x7D7F)
	pop bc			;7c3e
	ld a,(0d202h)		;7c3f
	ld de,08d00h		;7c42   ; y sus marcas en 0x8D00
	call 04178h		;7c45   ; -> f05 suma_de_a
	ld h,d			;7c48
	ld l,e			;7c49   ; HL = DE...
	ld a,b			;7c4a
	ld b,c			;7c4b
	ld c,a			;7c4c   ; ...BC = cuantos...
	call 04173h		;7c4d   ; -> f05 suma_hl_a | ...+ el origen
	ldir		;7c50   ; las marcas, al destino
objeto_capa3:		; la capa siguiente libre
	ld a,(0d200h)		;7c52   ; 0xD200
	and a			;7c55
	ld a,(ix+01eh)		;7c56   ; A = sus dibujos (+0x1E)
	jr z,objeto_capa4		;7c59   ; 0xD200 = 0: todos
	sub (ix+01fh)		;7c5b   ; si no: menos los de +0x1F
objeto_capa4:		; 0xB5D5
	ld (0d203h),a		;7c5e   ; 0xD203
	ld b,a			;7c61
	ld a,(0b5d5h)		;7c62   ; 0xB5D5 - eso
	sub b			;7c65
	jr nz,objeto_capa5		;7c66   ; no da 0
	inc a			;7c68   ; 0 -> 1
objeto_capa5:		; la altura
	ld (0b5d5h),a		;7c69   ; 0xB5D5
	call capa_altura		;7c6c   ; 0x87EB
	pop bc			;7c6f
	dec c			;7c70   ; C = 1: el objeto se queda; si no, se quita su registro
	ld l,(ix+009h)		;7c71   ; HL = su registro
	ld h,(ix+00ah)		;7c74
	jp z,objeto_marcas		;7c77
	push hl			;7c7a
	ld (0d204h),hl		;7c7b   ; 0xD204: su registro; 0xD206 su largo (0x41DA)
	call 041dah		;7c7e   ; -> f05 lee_bc
	pop hl			;7c81
	push hl			;7c82
	add hl,bc			;7c83   ; HL = detras de su registro
	pop de			;7c84
	ld (0d206h),bc		;7c85   ; 0xD206 = su largo
	push hl			;7c89
	ld c,l			;7c8a
	ld b,h			;7c8b
	ld hl,(0b582h)		;7c8c   ; lo que hay detras, hasta el sitio libre, se corre hacia atras
	or a			;7c8f
	sbc hl,bc		;7c90   ; BC = lo que hay de ahi al sitio libre
	ld c,l			;7c92
	ld b,h			;7c93
	ld a,l			;7c94
	or h			;7c95
	pop hl			;7c96
	jr z,objeto_registro		;7c97   ; nada: solo se quita
	ldir		;7c99   ; lo de detras, al sitio del registro
objeto_registro:		; quita su registro del sitio libre
	ld de,(0d206h)		;7c9b   ; 0xB582 - largo
	ld hl,(0b582h)		;7c9f
	or a			;7ca2
	sbc hl,de		;7ca3
	ld (0b582h),hl		;7ca5   ; 0xB582 = el sitio libre nuevo
	ld (ix+000h),000h		;7ca8   ; libre
	jr objetos_recoloca		;7cac   ; y los demas se recolocan
objeto_marcas:		; las marcas de transparencia que tocan a 0
	push hl			;7cae   ; las dos palabras del registro
	call 041d6h		;7caf   ; -> f05 lee_dos
	pop hl			;7cb2
	push hl			;7cb3   ; +0 del registro: el largo
	add hl,bc			;7cb4
	ld c,(hl)			;7cb5
	inc hl			;7cb6   ; BC = el largo de lo de detras
	ld b,(hl)			;7cb7
	pop hl			;7cb8
	add hl,bc			;7cb9   ; HL = su final
	ex de,hl			;7cba
	or a			;7cbb
	sbc hl,bc		;7cbc   ; desde el registro hasta el final
	ld c,l			;7cbe   ; BC = cuantas marcas
	ld b,h			;7cbf
	ld hl,0d202h		;7cc0   ; 0xD202: la capa nueva
objeto_marca:		; una marca
	ld a,(de)			;7cc3   ; menor que la capa?
	cp (hl)			;7cc4
	jr c,objeto_marca2		;7cc5   ; menor: se deja
	xor a			;7cc7
	ld (de),a			;7cc8   ; si no: a 0
objeto_marca2:		; la siguiente
	inc de			;7cc9   ; siguiente
	dec bc			;7cca
	ld a,b			;7ccb
	or c			;7ccc
	jr nz,objeto_marca		;7ccd   ; todas
objetos_recoloca:		; los 15 objetos (0x7CE9)
	ld ix,08e00h		;7ccf   ; 15
	ld b,00fh		;7cd3
	ld hl,0d201h		;7cd5   ; HL = 0xD201: la capa del quitado
objetos_recoloca1:		; uno
	ld a,(ix+000h)		;7cd8   ; activo?
	and a			;7cdb
	push bc			;7cdc
	call nz,objeto_recoloca		;7cdd   ; si: se recoloca
	pop bc			;7ce0
	ld de,00020h		;7ce1
	add ix,de		;7ce4   ; el siguiente
	djnz objetos_recoloca1		;7ce6   ; los 15
	ret			;7ce8
objeto_recoloca:		; baja su capa y sus punteros si estaban detras del quitado
	ld a,(ix+008h)		;7ce9   ; capa
	cp (hl)			;7cec   ; su capa >= la del quitado?
	call nc,objeto_baja_capa		;7ced
	ld a,(0d200h)		;7cf0   ; 0xD200: solo se mueve
	and a			;7cf3
	ret nz			;7cf4   ; solo se movia: nada mas
	push hl			;7cf5   ; su registro detras del quitado?
	ld hl,(0d204h)		;7cf6
	ld e,(ix+009h)		;7cf9
	ld d,(ix+00ah)		;7cfc
	or a			;7cff
	sbc hl,de		;7d00   ; registro del quitado - el suyo
	pop hl			;7d02
	ret nc			;7d03   ; el suyo estaba antes: nada
	ex de,hl			;7d04   ; resta el largo a sus punteros (+9, +5, +0x10, +0x0E, +0x0B, +0x1B)
	ld bc,(0d206h)		;7d05
	or a			;7d09
	sbc hl,bc		;7d0a
	ld (ix+009h),l		;7d0c
	ld (ix+00ah),h		;7d0f   ; +9/+0x0A = el registro - largo
	ld l,(ix+005h)		;7d12
	ld h,(ix+006h)		;7d15
	or a			;7d18
	sbc hl,bc		;7d19
	ld (ix+005h),l		;7d1b
	ld (ix+006h),h		;7d1e   ; +5/+6 - largo
	ld a,(ix+015h)		;7d21   ; +0x15: 1 o 2 punteros mas
	dec a			;7d24
	jr z,objeto_recoloca2		;7d25   ; 1: solo +0x0E
	dec a			;7d27   ; 2: tambien +0x10
	jr nz,objeto_recoloca3		;7d28   ; ni 1 ni 2: solo +0x0B
	ld l,(ix+010h)		;7d2a
	ld h,(ix+011h)		;7d2d
	or a			;7d30
	sbc hl,bc		;7d31
	ld (ix+010h),l		;7d33
	ld (ix+011h),h		;7d36   ; +0x10/+0x11 - largo
objeto_recoloca2:		; +0x0E
	ld l,(ix+00eh)		;7d39   ; +0x0E
	ld h,(ix+00fh)		;7d3c
	or a			;7d3f
	sbc hl,bc		;7d40
	ld (ix+00eh),l		;7d42
	ld (ix+00fh),h		;7d45   ; +0x0E/+0x0F - largo
objeto_recoloca3:		; +0x0B y +0x1B
	ld l,(ix+00bh)		;7d48   ; +0x0B
	ld h,(ix+00ch)		;7d4b
	or a			;7d4e
	sbc hl,bc		;7d4f   ; resta
	ld (ix+00bh),l		;7d51
	ld (ix+00ch),h		;7d54   ; +0x0B/+0x0C - largo
	ld l,(ix+01bh)		;7d57   ; +0x1B si no es 0
	ld h,(ix+01ch)		;7d5a
	ld a,h			;7d5d
	or l			;7d5e
	jr z,objeto_recoloca4		;7d5f   ; 0: sin el
	or a			;7d61
	sbc hl,bc		;7d62
	ld (ix+01bh),l		;7d64
	ld (ix+01ch),h		;7d67   ; +0x1B/+0x1C - largo
objeto_recoloca4:		; vuelve
	ex de,hl			;7d6a   ; HL
	ret			;7d6b
objeto_baja_capa:		; capa - 0xD203
	ret z			;7d6c   ; igual: nada
	ld a,(0d203h)		;7d6d
	ld b,a			;7d70   ; B = 0xD203
	ld a,(ix+008h)		;7d71
	sub b			;7d74
	ld (ix+008h),a		;7d75   ; la capa baja
	ret			;7d78
objeto_fuera:		; sin sitio: libre
	xor a			;7d79   ; libre
	ld (ix+000h),a		;7d7a
	pop bc			;7d7d   ; (el BC que se empujo)
	ret			;7d7e
mueve_dibujos:		; B dibujos de 8x8 de HL a DE en la VRAM
	push bc			;7d7f   ; 8x8
	ld bc,00808h		;7d80   ; 8 x 8 pixeles
	ld a,003h		;7d83   ; A = 3: de la pagina 1 a la pagina 1
	push de			;7d85
	push hl			;7d86
	call 0cdf6h		;7d87   ; -> f04 vdp_copia | 0xCDF6: copia
	pop de			;7d8a
	call 0d00ah		;7d8b   ; -> f04 L_D00A | siguiente columna en el origen
	ex de,hl			;7d8e
	pop de			;7d8f
	call 0d00ah		;7d90   ; -> f04 L_D00A | y en el destino
	pop bc			;7d93
	djnz mueve_dibujos		;7d94   ; los B
	ret			;7d96
cortina_abre:		; 15 pares de franjas que se abren hacia los lados (0xDB82-0xDB9F) hasta 0xFE
	ld h,090h		;7d97   ; rectangulo negro
	ld l,098h		;7d99   ; X 0x90 parejas (0x120 pixeles), Y 0x98
	ld bc,03010h		;7d9b   ; NX 0x30 parejas, NY 0x10 lineas
	ld a,000h		;7d9e   ; color 0, pagina 0
	ld d,000h		;7da0
	call 0cdb7h		;7da2   ; -> f04 vdp_rellena
cortina_paso:		; pinta las 30 franjas y las mueve 2 pixeles
	call cortina_i1		;7da5   ; franjas izquierdas y derechas
	call cortina_d1		;7da8   ; derecha 1
	call cortina_i2		;7dab   ; izquierda 2
	call cortina_d2		;7dae   ; derecha 2
	call cortina_i3		;7db1   ; izquierda 3
	call cortina_d3		;7db4   ; derecha 3
	call cortina_i4		;7db7   ; izquierda 4
	call cortina_d4		;7dba   ; derecha 4
	call cortina_i5		;7dbd   ; izquierda 5
	call cortina_d5		;7dc0   ; derecha 5
	call cortina_i6		;7dc3   ; izquierda 6
	call cortina_d6		;7dc6   ; derecha 6
	call cortina_i7		;7dc9   ; izquierda 7
	call cortina_d7		;7dcc   ; derecha 7
	call cortina_i8		;7dcf   ; izquierda 8
	call cortina_d8		;7dd2   ; derecha 8
	call cortina_i9		;7dd5   ; izquierda 9
	call cortina_d9		;7dd8   ; derecha 9
	call cortina_i10		;7ddb   ; izquierda 10
	call cortina_d10		;7dde   ; derecha 10
	call cortina_i11		;7de1   ; izquierda 11
	call cortina_d11		;7de4   ; derecha 11
	call cortina_i12		;7de7   ; izquierda 12
	call cortina_d12		;7dea   ; derecha 12
	call cortina_i13		;7ded   ; izquierda 13
	call cortina_d13		;7df0   ; derecha 13
	call cortina_i14		;7df3   ; izquierda 14
	call cortina_d14		;7df6   ; derecha 14
	call cortina_i15		;7df9   ; izquierda 15
	call cortina_d15		;7dfc   ; derecha 15
	ld hl,0db82h		;7dff   ; las izquierdas, 2 a la izquierda
	ld b,00fh		;7e02   ; 15 franjas
cortina_izq:		; una
	dec (hl)			;7e04   ; -2
	dec (hl)			;7e05
	inc hl			;7e06   ; la siguiente izquierda (de 2 en 2)
	inc hl			;7e07
	djnz cortina_izq		;7e08   ; las 15
	ld hl,0db83h		;7e0a   ; las derechas, 2 a la derecha
	ld b,00fh		;7e0d   ; 15 franjas
cortina_der:		; una
	inc (hl)			;7e0f   ; +2
	inc (hl)			;7e10
	inc hl			;7e11   ; la siguiente derecha
	inc hl			;7e12
	djnz cortina_der		;7e13   ; las 15
	ld a,(0db82h)		;7e15   ; 0xFE: la cortina se ha abierto del todo
	cp 0feh		;7e18
	ret z			;7e1a
	jr cortina_paso		;7e1b   ; otro paso
cortina_i1:		; franja izquierda 1
	ld a,(0db82h)		;7e1d   ; 0xDB82, fila 0
	ld l,000h		;7e20   ; Y de origen 0x0 (pagina 1)
	ld e,020h		;7e22   ; Y de destino 0x20 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e24   ; la franja
cortina_i2:		; franja izquierda 2
	ld a,(0db84h)		;7e26   ; 0xDB84
	ld l,008h		;7e29   ; Y de origen 0x8 (pagina 1)
	ld e,028h		;7e2b   ; Y de destino 0x28 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e2d   ; la franja
cortina_i3:		; franja izquierda 3
	ld a,(0db86h)		;7e2f   ; 0xDB86
	ld l,010h		;7e32   ; Y de origen 0x10 (pagina 1)
	ld e,030h		;7e34   ; Y de destino 0x30 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e36   ; la franja
cortina_i4:		; franja izquierda 4
	ld a,(0db88h)		;7e38   ; 0xDB88
	ld l,018h		;7e3b   ; Y de origen 0x18 (pagina 1)
	ld e,038h		;7e3d   ; Y de destino 0x38 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e3f   ; la franja
cortina_i5:		; franja izquierda 5
	ld a,(0db8ah)		;7e41   ; 0xDB8A
	ld l,020h		;7e44   ; Y de origen 0x20 (pagina 1)
	ld e,040h		;7e46   ; Y de destino 0x40 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e48   ; la franja
cortina_i6:		; franja izquierda 6
	ld a,(0db8ch)		;7e4a   ; 0xDB8C
	ld l,028h		;7e4d   ; Y de origen 0x28 (pagina 1)
	ld e,048h		;7e4f   ; Y de destino 0x48 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e51   ; la franja
cortina_i7:		; franja izquierda 7
	ld a,(0db8eh)		;7e53   ; 0xDB8E
	ld l,030h		;7e56   ; Y de origen 0x30 (pagina 1)
	ld e,050h		;7e58   ; Y de destino 0x50 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e5a   ; la franja
cortina_i8:		; franja izquierda 8
	ld a,(0db90h)		;7e5c   ; 0xDB90
	ld l,038h		;7e5f   ; Y de origen 0x38 (pagina 1)
	ld e,058h		;7e61   ; Y de destino 0x58 (0x20 mas abajo, pagina 0)
cortina_franja_i:		; una franja de 2 x 8 si no ha pasado de 0xA1
	cp 0a1h		;7e63   ; fuera
	ret nc			;7e65   ; 0xA1 o mas: ya no se pinta
	ld h,a			;7e66
	ld d,a			;7e67   ; H = D = la X (parejas): mismo sitio en las dos paginas
	ld bc,00208h		;7e68   ; 2 parejas x 8 lineas
	ld a,001h		;7e6b   ; de la pagina 1 a la 0
	jp 0cdf6h		;7e6d   ; -> f04 vdp_copia
cortina_i9:		; franja izquierda 9
	ld a,(0db92h)		;7e70   ; 0xDB92
	ld l,040h		;7e73   ; Y de origen 0x40 (pagina 1)
	ld e,060h		;7e75   ; Y de destino 0x60 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e77   ; la franja
cortina_i10:		; franja izquierda 10
	ld a,(0db94h)		;7e79   ; 0xDB94
	ld l,048h		;7e7c   ; Y de origen 0x48 (pagina 1)
	ld e,068h		;7e7e   ; Y de destino 0x68 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e80   ; la franja
cortina_i11:		; franja izquierda 11
	ld a,(0db96h)		;7e82   ; 0xDB96
	ld l,050h		;7e85   ; Y de origen 0x50 (pagina 1)
	ld e,070h		;7e87   ; Y de destino 0x70 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e89   ; la franja
cortina_i12:		; franja izquierda 12
	ld a,(0db98h)		;7e8b   ; 0xDB98
	ld l,058h		;7e8e   ; Y de origen 0x58 (pagina 1)
	ld e,078h		;7e90   ; Y de destino 0x78 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e92   ; la franja
cortina_i13:		; franja izquierda 13
	ld a,(0db9ah)		;7e94   ; 0xDB9A
	ld l,060h		;7e97   ; Y de origen 0x60 (pagina 1)
	ld e,080h		;7e99   ; Y de destino 0x80 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7e9b   ; la franja
cortina_i14:		; franja izquierda 14
	ld a,(0db9ch)		;7e9d   ; 0xDB9C
	ld l,068h		;7ea0   ; Y de origen 0x68 (pagina 1)
	ld e,088h		;7ea2   ; Y de destino 0x88 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7ea4   ; la franja
cortina_i15:		; franja izquierda 15
	ld a,(0db9eh)		;7ea6   ; 0xDB9E
	ld l,070h		;7ea9   ; Y de origen 0x70 (pagina 1)
	ld e,090h		;7eab   ; Y de destino 0x90 (0x20 mas abajo, pagina 0)
	jr cortina_franja_i		;7ead   ; la franja
cortina_d1:		; franja derecha 1
	ld a,(0db83h)		;7eaf   ; 0xDB83
	ld l,000h		;7eb2   ; Y de origen 0x0 (pagina 1)
	ld e,020h		;7eb4   ; Y de destino 0x20 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7eb6   ; la franja
cortina_d2:		; franja derecha 2
	ld a,(0db85h)		;7eb8   ; 0xDB85
	ld l,008h		;7ebb   ; Y de origen 0x8 (pagina 1)
	ld e,028h		;7ebd   ; Y de destino 0x28 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7ebf   ; la franja
cortina_d3:		; franja derecha 3
	ld a,(0db87h)		;7ec1   ; 0xDB87
	ld l,010h		;7ec4   ; Y de origen 0x10 (pagina 1)
	ld e,030h		;7ec6   ; Y de destino 0x30 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7ec8   ; la franja
cortina_d4:		; franja derecha 4
	ld a,(0db89h)		;7eca   ; 0xDB89
	ld l,018h		;7ecd   ; Y de origen 0x18 (pagina 1)
	ld e,038h		;7ecf   ; Y de destino 0x38 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7ed1   ; la franja
cortina_d5:		; franja derecha 5
	ld a,(0db8bh)		;7ed3   ; 0xDB8B
	ld l,020h		;7ed6   ; Y de origen 0x20 (pagina 1)
	ld e,040h		;7ed8   ; Y de destino 0x40 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7eda   ; la franja
cortina_d6:		; franja derecha 6
	ld a,(0db8dh)		;7edc   ; 0xDB8D
	ld l,028h		;7edf   ; Y de origen 0x28 (pagina 1)
	ld e,048h		;7ee1   ; Y de destino 0x48 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7ee3   ; la franja
cortina_d7:		; franja derecha 7
	ld a,(0db8fh)		;7ee5   ; 0xDB8F
	ld l,030h		;7ee8   ; Y de origen 0x30 (pagina 1)
	ld e,050h		;7eea   ; Y de destino 0x50 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7eec   ; la franja
cortina_d8:		; franja derecha 8
	ld a,(0db91h)		;7eee   ; 0xDB91
	ld l,038h		;7ef1   ; Y de origen 0x38 (pagina 1)
	ld e,058h		;7ef3   ; Y de destino 0x58 (0x20 mas abajo, pagina 0)
cortina_franja_d:		; una franja de 2 x 8 si ha pasado de 0xA2
	cp 0a2h		;7ef5   ; dentro
	ret c			;7ef7   ; menos de 0xA2: no se pinta
	ld h,a			;7ef8
	ld d,a			;7ef9   ; H = D = la X
	ld bc,00208h		;7efa   ; 2 parejas x 8 lineas
	ld a,001h		;7efd   ; de la pagina 1 a la 0
	jp 0cdf6h		;7eff   ; -> f04 vdp_copia
cortina_d9:		; franja derecha 9
	ld a,(0db93h)		;7f02   ; 0xDB93
	ld l,040h		;7f05   ; Y de origen 0x40 (pagina 1)
	ld e,060h		;7f07   ; Y de destino 0x60 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f09   ; la franja
cortina_d10:		; franja derecha 10
	ld a,(0db95h)		;7f0b   ; 0xDB95
	ld l,048h		;7f0e   ; Y de origen 0x48 (pagina 1)
	ld e,068h		;7f10   ; Y de destino 0x68 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f12   ; la franja
cortina_d11:		; franja derecha 11
	ld a,(0db97h)		;7f14   ; 0xDB97
	ld l,050h		;7f17   ; Y de origen 0x50 (pagina 1)
	ld e,070h		;7f19   ; Y de destino 0x70 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f1b   ; la franja
cortina_d12:		; franja derecha 12
	ld a,(0db99h)		;7f1d   ; 0xDB99
	ld l,058h		;7f20   ; Y de origen 0x58 (pagina 1)
	ld e,078h		;7f22   ; Y de destino 0x78 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f24   ; la franja
cortina_d13:		; franja derecha 13
	ld a,(0db9bh)		;7f26   ; 0xDB9B
	ld l,060h		;7f29   ; Y de origen 0x60 (pagina 1)
	ld e,080h		;7f2b   ; Y de destino 0x80 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f2d   ; la franja
cortina_d14:		; franja derecha 14
	ld a,(0db9dh)		;7f2f   ; 0xDB9D
	ld l,068h		;7f32   ; Y de origen 0x68 (pagina 1)
	ld e,088h		;7f34   ; Y de destino 0x88 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f36   ; la franja
cortina_d15:		; franja derecha 15
	ld a,(0db9fh)		;7f38   ; 0xDB9F
	ld l,070h		;7f3b   ; Y de origen 0x70 (pagina 1)
	ld e,090h		;7f3d   ; Y de destino 0x90 (0x20 mas abajo, pagina 0)
	jr cortina_franja_d		;7f3f   ; la franja
sin_mira:		; 0xDBB7 = 0xB5DA = A
	ld (0dbb7h),a		;7f41   ; 0xDBB7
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
