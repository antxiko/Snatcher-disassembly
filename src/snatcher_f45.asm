; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f45 (se ejecuta en 0x9400)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09400


; ======================================================================
; CODIGO 0x9400..0x952b  (299 bytes)
; ======================================================================


f45_mira_mueve:		; A = direccion (0-8): BA18 = el paso de la tabla de 0x955B (motor 0x6319)
	ld hl,0955bh		;9400   ; 0x414D: HL = la palabra A de la tabla
	call 0414dh		;9403   ; -> f05 tabla_palabra
	ld (0ba18h),hl		;9406   ; 0xBA18 = el paso (C = dy, B = dx)
	ret			;9409
f45_mira:		; cada cuadro, con 0xB5DA (motor 0x457F): lee la tecla, mueve la mira y la pinta
	ld a,(0b5dah)		;940a   ; 0xB5DA = 0: no hay tiroteo
	and a			;940d
	ret z			;940e   ; sin tiroteo: nada
	cp 002h		;940f   ; 2: solo se recoloca, sin leer teclas
	jr z,mira_limites		;9411
	ld a,(0b5ddh)		;9413   ; 0xB5DD = 0: tampoco se leen teclas
	and a			;9416
	jr z,mira_limites		;9417
	ld a,(0db6ch)		;9419   ; 0xDB6C bit 0 = 0: se acaba (0x951C)
	bit 0,a		;941c
	jp z,mira_fuera		;941e   ; se acabo el tiroteo
	call 0c143h		;9421   ; -> f04 tecla | la tecla: U I O / J K L son las casillas 1-6; las cifras 1-9 valen tal cual
	cp 04fh		;9424   ; 'O' = casilla 6
	ld c,036h		;9426   ; C = '6'
	jr z,tecla_cifra		;9428
	dec c			;942a
	cp 049h		;942b   ; 'I' = 5
	jr z,tecla_cifra		;942d
	dec c			;942f
	cp 055h		;9430   ; 'U' = 4
	jr z,tecla_cifra		;9432
	dec c			;9434
	cp 04ch		;9435   ; 'L' = 3
	jr z,tecla_cifra		;9437
	dec c			;9439
	cp 04bh		;943a   ; 'K' = 2
	jr z,tecla_cifra		;943c
	dec c			;943e
	cp 04ah		;943f   ; 'J' = 1
	jr nz,tecla_casilla		;9441   ; ninguna de las seis: la tecla tal cual
tecla_cifra:		; A = la cifra de la tecla de letra
	ld a,c			;9443   ; la cifra '1'-'6'
tecla_casilla:		; A = '1'-'9' -> 0-8; otra tecla -> 4 (quieta)
	sub 031h		;9444   ; cifra 1-9 -> 0-8; cualquier otra cosa, el centro (4)
	jr c,tecla_centro		;9446
	cp 009h		;9448   ; mas de '9': otra tecla
	jr c,tecla_paso		;944a
tecla_centro:		; A = 4: la casilla del centro, paso (0, 0)
	ld a,004h		;944c   ; el centro
tecla_paso:		; el paso de la casilla A
	call f45_mira_mueve		;944e   ; 0xBA18 = su paso
mira_limites:		; suma el paso a la mira (0xBA14 = Y, 0xBA15 = X: medido, la Y se compara con las filas) sin salirse del recuadro de 0xB586-0xB589
	ld bc,(0ba18h)		;9451   ; C = dy, B = dx
	ld a,b			;9455
	or c			;9456
	jr z,mira_mueve		;9457   ; paso (0, 0): no se ha movido
	xor a			;9459   ; si se ha movido, hay que volver a pintarla (0x94A7)
	ld (mira_pinta+1),a		;945a
mira_mueve:		; aplica el paso: Y en 0xBA14, X en 0xBA15, sin salir del recuadro
	ld hl,00000h		;945d   ; el paso ya se ha usado
	ld (0ba18h),hl		;9460   ; 0xBA18 = 0
	ld hl,(0b586h)		;9463   ; el recuadro: 0xB586 fila, 0xB587 columna (de la esquina), 0xB588 alto, 0xB589 ancho
	ld de,(0b588h)		;9466
	ld a,h			;946a   ; limite de la X: (columna + ancho) * 2 - 0x17
	add a,d			;946b
	add a,a			;946c
	sub 018h		;946d
	inc a			;946f
	ld d,a			;9470   ; D = limite de la X
	ld a,l			;9471   ; limite de la Y: (fila + alto) * 4 - 0x17
	add a,e			;9472
	add a,a			;9473
	add a,a			;9474
	sub 018h		;9475
	inc a			;9477
	ld e,a			;9478   ; E = limite de la Y
	ld a,(0ba14h)		;9479   ; Y nueva = Y + dy; si pasa del limite, no se mueve
	add a,c			;947c
	cp e			;947d   ; E = limite de abajo
	jr nc,mira_mueve_x		;947e
	ld e,a			;9480
	ld a,(0b586h)		;9481   ; ni si queda por encima de la fila de la esquina (* 4)
	add a,a			;9484
	add a,a			;9485
	ld c,a			;9486   ; C = fila de la esquina * 4
	ld a,e			;9487
	cp c			;9488
	jr c,mira_mueve_x		;9489
	ld a,e			;948b
	ld (0ba14h),a		;948c   ; Y nueva
mira_mueve_x:		; lo mismo con la X (0xBA15) y la columna de la esquina
	ld a,(0ba15h)		;948f   ; X nueva = X + dx
	add a,b			;9492
	cp d			;9493   ; D = limite derecho
	jr nc,L_94A4		;9494
	ld d,a			;9496
	ld a,(0b587h)		;9497   ; ni si queda a la izquierda de la columna de la esquina (* 2)
	add a,a			;949a
	ld b,a			;949b   ; B = columna de la esquina * 2
	ld a,d			;949c
	cp b			;949d
	jr c,L_94A4		;949e
	ld a,d			;94a0   ; la X
	ld (0ba15h),a		;94a1   ; X nueva
L_94A4:
	call mira_centro		;94a4   ; 0xBA16/0xBA17 = el centro de la mira (+6)
mira_pinta:		; el 0 de 0x94A8 es una bandera: se pinta una vez por movimiento
	ld a,000h		;94a7
	and a			;94a9   ; ya pintada: nada
	ret nz			;94aa
	inc a			;94ab   ; y se marca como pintada
	ld (mira_pinta+1),a		;94ac
mira_dibuja:		; borra 0xD200-0xD5FF, pinta las 24 lineas de 0x952B desde la mira (0x65B1) y lo manda a la VRAM 0xF800
	ld hl,0d200h		;94af   ; 0x400 bytes a 0 y las 0xB0 primeras de cada 0x100 a 0xFF
	ld de,0d201h		;94b2
	ld (hl),000h		;94b5   ; todo a 0...
	ld bc,003ffh		;94b7   ; 0x400 bytes
	ldir		;94ba
	ld hl,0d200h		;94bc   ; ...y en cada linea de 0x100, los 0xB0 primeros a 0xFF
	ld de,0d201h		;94bf
	ld (hl),0ffh		;94c2
	ld bc,000afh		;94c4
	ldir		;94c7
	ld hl,0d300h		;94c9   ; la segunda
	ld de,0d301h		;94cc
	ld (hl),0ffh		;94cf
	ld bc,000afh		;94d1
	ldir		;94d4
	ld hl,0d400h		;94d6   ; la tercera
	ld de,0d401h		;94d9
	ld (hl),0ffh		;94dc
	ld bc,000afh		;94de
	ldir		;94e1
	ld hl,0d500h		;94e3   ; la cuarta
	ld de,0d501h		;94e6
	ld (hl),0ffh		;94e9
	ld bc,000afh		;94eb
	ldir		;94ee
	ld de,(0ba14h)		;94f0   ; E = Y, D = X; 24 lineas (desplazamiento x, ancho) de la tabla 0x952B
	ld hl,0952bh		;94f4
	ld b,018h		;94f7   ; B = 24 lineas
mira_linea:		; una linea de la mira: x + desplazamiento, ancho B, con 0x65B1
	push bc			;94f9
	push de			;94fa
	ld a,(hl)			;94fb   ; X + el desplazamiento de esta linea
	add a,d			;94fc
	ld d,a			;94fd
	inc hl			;94fe
	ld a,(hl)			;94ff   ; B = el ancho de la linea
	inc hl			;9500
	ld b,a			;9501
	ld c,001h		;9502   ; C = 1 linea de alto
	push hl			;9504
	ld a,001h		;9505   ; 0x65B1 la pinta en el bufer de 0xD200
	call 065b1h		;9507   ; -> f05 sprites_rect
	pop hl			;950a
	pop de			;950b
	inc e			;950c   ; la linea siguiente
	pop bc			;950d
	djnz mira_linea		;950e   ; las 24
	ld hl,0d200h		;9510   ; al plano de la VRAM 0xF800 (0x7C00 * 2)
	ld de,07c00h		;9513
	ld bc,00400h		;9516   ; 0x400 bytes
	jp 0cc3ch		;9519   ; -> f04 ram_a_vram
mira_fuera:		; se acabo el tiroteo: 0xB51E, 0xB5DD y el paso a 0
	xor a			;951c   ; se acabo: 0xB51E = 0
	ld (0b51eh),a		;951d
	ld (0b5ddh),a		;9520   ; 0xB5DD = 0 y paso a 0
	ld l,a			;9523
	ld h,a			;9524
	ld (0ba18h),hl		;9525
	jp mira_pinta		;9528   ; y a pintar

; ----------------------------------------------------------------------
; DATOS mira_lineas: 24 parejas (desplazamiento x, ancho) de la mira (48
;   bytes)
;   0x952b..0x955b  (48 bytes)
DATA_mira_lineas:
	defb 009h,006h	; 952b
	defb 007h,00ah	; 952d
	defb 005h,00eh	; 952f
	defb 004h,010h	; 9531
	defb 003h,012h	; 9533
	defb 002h,014h	; 9535
	defb 002h,014h	; 9537
	defb 001h,016h	; 9539
	defb 001h,016h	; 953b
	defb 000h,018h	; 953d
	defb 000h,018h	; 953f
	defb 000h,018h	; 9541
	defb 000h,018h	; 9543
	defb 000h,018h	; 9545
	defb 000h,018h	; 9547
	defb 001h,016h	; 9549
	defb 001h,016h	; 954b
	defb 002h,014h	; 954d
	defb 002h,014h	; 954f
	defb 003h,012h	; 9551
	defb 004h,010h	; 9553
	defb 005h,00eh	; 9555
	defb 007h,00ah	; 9557
	defb 009h,006h	; 9559

; ----------------------------------------------------------------------
; DATOS mira_pasos: 9 pasos (dy, dx) de la mira, como el teclado numerico: el
;   1 (+4, -4) abajo a la izquierda, el 9 (-4, +4) arriba a la derecha (18
;   bytes)
;   0x955b..0x956d  (18 bytes)
DATA_955B:
	defb 004h,0fch	; 955b
	defb 004h,000h	; 955d
	defb 004h,004h	; 955f
	defb 000h,0fch	; 9561
	defb 000h,000h	; 9563
	defb 000h,004h	; 9565
	defb 0fch,0fch	; 9567
	defb 0fch,000h	; 9569
	defb 0fch,004h	; 956b

; ======================================================================
; CODIGO 0x956d..0x9655  (232 bytes)
; ======================================================================


mira_centro:		; 0xBA16 = Y + 6, 0xBA17 = X + 6: el centro de la mira
	ld a,(0ba14h)		;956d   ; Y + 6
	add a,006h		;9570
	ld (0ba16h),a		;9572
	ld a,(0ba15h)		;9575   ; X + 6
	add a,006h		;9578
	ld (0ba17h),a		;957a
	ret			;957d
disparo:		; mira que objetos de 0x8E00 tocan la mira, con tres tamanos de acierto (0x95DD) y anota el primero tocado
	ld hl,00c0ch		;957e   ; margen de 0x0C (alto y ancho), sin desplazamiento
	ld de,00000h		;9581
	call cuenta_tocados		;9584
	ld a,(09659h)		;9587   ; 0x9659 = cuantos tocados
	and a			;958a
	ret z			;958b   ; ninguno: fallo
	dec a			;958c
	jr z,L_95C3		;958d   ; uno solo: ese
	ld hl,00808h		;958f   ; si toca mas de uno, otra vez con 8 x 8 y 2 de mas
	ld de,00202h		;9592
	call cuenta_tocados		;9595
	ld a,(09659h)		;9598
	dec a			;959b
	jr z,L_95C3		;959c
	inc a			;959e   ; tantos como antes: con el primer margen
	ld hl,00c0ch		;959f
	ld de,00000h		;95a2
	jr z,margen_elegido		;95a5
	ld hl,00202h		;95a7   ; y si aun son varios, 2 x 2 con 5
	ld de,00505h		;95aa
	call cuenta_tocados		;95ad   ; 2 x 2 con 5 de desplazamiento
	ld a,(09659h)		;95b0
	and a			;95b3   ; alguno con el margen mas fino: ese
	jr nz,L_95C3		;95b4
	ld hl,00808h		;95b6   ; ninguno: se vuelve al de 8 x 8
	ld de,00202h		;95b9
margen_elegido:		; 0x9655-0x9658 = el margen HL y el desplazamiento DE con que se busca al tocado
	ld (09655h),hl		;95bc   ; el margen
	ld (09657h),de		;95bf   ; el desplazamiento
L_95C3:
	ld iy,08e00h		;95c3   ; el primero que toca: 0x964A
	ld b,00fh		;95c7
busca_tocado:		; el primer objeto que toca con el margen elegido: lo anota (0x964A)
	call objeto_toca		;95c9   ; toca?
	jp nc,tocado		;95cc   ; si: se anota y acaba
	add iy,de		;95cf   ; el siguiente objeto
	djnz busca_tocado		;95d1   ; los 15
	ret			;95d3
objeto_toca:		; un objeto (0x95F6) y DE = 0x20, el paso al siguiente
	push bc			;95d4   ; 0x95F6 mira si toca
	call objeto_en_mira		;95d5
	pop bc			;95d8
	ld de,00020h		;95d9   ; los objetos van de 0x20 en 0x20
	ret			;95dc
cuenta_tocados:		; con el margen HL y el desplazamiento DE, cuenta en 0x9659 los objetos que tocan
	xor a			;95dd   ; 0x9659 = 0 (ninguno tocado) y los margenes en 0x9655-0x9658
	ld (09659h),a		;95de
	ld (09655h),hl		;95e1
	ld (09657h),de		;95e4
	ld iy,08e00h		;95e8   ; 15 objetos de 0x20 bytes desde 0x8E00
	ld b,00fh		;95ec   ; 15 objetos
cuenta_uno:		; los 15 objetos de 0x8E00, contando los que tocan
	call objeto_toca		;95ee   ; toca? (lo cuenta)
	add iy,de		;95f1   ; el siguiente
	djnz cuenta_uno		;95f3   ; los 15
	ret			;95f5
objeto_en_mira:		; CF = 0 si el objeto IY (con el bit 4 de +0x1D: es blanco) cae dentro de la mira con el margen
	scf			;95f6   ; bit 4 de +0x1D: el objeto es un blanco
	bit 4,(iy+01dh)		;95f7
	ret z			;95fb   ; no es un blanco: CF = 1, no toca
	ld a,(iy+002h)		;95fc   ; su caja en pixeles (por 4): la Y = +2 * 4
	add a,a			;95ff
	add a,a			;9600
	ld l,a			;9601
	ld a,(iy+001h)		;9602   ; la X: +1 * 4 - 8
	add a,a			;9605
	add a,a			;9606
	sub 008h		;9607
	ld h,a			;9609
	ld a,(iy+004h)		;960a   ; el alto (+4) y el ancho (+3), por 4
	add a,a			;960d
	add a,a			;960e
	ld e,a			;960f
	ld a,(iy+003h)		;9610
	add a,a			;9613
	add a,a			;9614
	ld d,a			;9615
	ld a,(09655h)		;9616   ; VERTICAL (la Y): margen + alto...
	add a,e			;9619
	ld c,a			;961a
	ld a,e			;961b   ; ...y el borde de abajo de la caja
	add a,l			;961c
	ld l,a			;961d
	ld a,(0ba16h)		;961e   ; la Y del centro de la mira...
	ld b,a			;9621
	ld a,(09657h)		;9622   ; ...mas el desplazamiento
	add a,b			;9625
	ld b,a			;9626
	ld a,l			;9627   ; distancia del borde de abajo a la mira
	sub b			;9628
	ld b,a			;9629
	ld a,c			;962a   ; fuera de la caja + margen: no toca
	sub b			;962b
	ret c			;962c
	ld a,(09656h)		;962d   ; HORIZONTAL (la X): igual con el ancho
	add a,d			;9630
	ld c,a			;9631
	ld a,d			;9632
	add a,h			;9633
	ld h,a			;9634
	ld a,(0ba17h)		;9635   ; la X del centro de la mira, mas el desplazamiento
	ld b,a			;9638
	ld a,(09658h)		;9639
	add a,b			;963c
	ld b,a			;963d
	ld a,h			;963e   ; distancia del borde derecho a la mira
	sub b			;963f
	ld b,a			;9640
	ld a,c			;9641
	sub b			;9642   ; fuera: no toca
	ret c			;9643
	ld hl,09659h		;9644   ; toca: uno mas en 0x9659
	inc (hl)			;9647
	and a			;9648   ; CF = 0: toca
	ret			;9649
tocado:		; el guion se entera: variable 0xFD00 + (numero del objeto - 1) = 1 (0x5446)
	ld a,001h		;964a
	ld e,(iy+013h)		;964c   ; +0x13: el numero del objeto
	dec e			;964f
	ld d,0fdh		;9650   ; variable 0xFD00 + numero - 1 = 1
	jp 05446h		;9652   ; -> f05 pon_variable

; ----------------------------------------------------------------------
; DATOS margenes: margen x/y y desplazamiento x/y del acierto, y 0x9659 =
;   cuantos objetos tocan (5 bytes)
;   0x9655..0x965a  (5 bytes)
DATA_margenes:
	defb 000h,000h,000h,000h,000h	; 9655

; ----------------------------------------------------------------------
; DATOS resto_965A: nadie lo lee; 420 de 422 bytes son copia de f0A+165C,
;   f0A+1702 (lo que habia en la memoria)
;   0x965a..0x9800  (422 bytes)
DATA_resto_965A:
	defb 000h,044h,041h,043h,048h,049h,07fh,020h,004h,020h,092h,04dh,075h,06ch,074h,069h	; 965a  .DACHI. . .Multi
	defb 02dh,054h,061h,073h,06bh,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h,088h	; 966a  -Task Control. .
	defb 054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,096h,020h,044h,069h,073h,063h	; 967a  T.ADACHI. . Disc
	defb 020h,04fh,070h,065h,072h,061h,074h,069h,06eh,067h,020h,053h,079h,073h,074h,065h	; 968a   Operating Syste
	defb 06dh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh,020h	; 969a  m. .T.ADACHI. .
	defb 02dh,020h,094h,02dh,020h,052h,045h,041h,04ch,020h,054h,049h,04dh,045h,020h,053h	; 96aa  - .- REAL TIME S
	defb 059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,004h,020h,093h,053h,068h,06fh,074h	; 96ba  YSTEM -. . .Shot
	defb 020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h,003h	; 96ca   Control Module.
	defb 020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,003h,020h,094h,048h,069h	; 96da   .M.OZAWA. . .Hi
	defb 074h,020h,044h,069h,072h,065h,063h,074h,069h,06fh,06eh,020h,04dh,06fh,064h,075h	; 96ea  t Direction Modu
	defb 06ch,065h,003h,020h,087h,048h,01eh,046h,055h,04bh,055h,049h,07fh,020h,006h,020h	; 96fa  le. .H.FUKUI. .
	defb 091h,052h,065h,061h,06ch,020h,054h,069h,06dh,065h,020h,043h,06fh,06eh,074h,072h	; 970a  .Real Time Contr
	defb 06fh,06ch,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,00ah	; 971a  ol. .T.ADACHI. .
	defb 020h,08ch,04ah,055h,04eh,04bh,045h,052h,027h,053h,020h,045h,059h,045h,046h,020h	; 972a   .JUNKER'S EYEF
	defb 08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,087h,048h,02eh	; 973a  .Programing. .H.
	defb 046h,055h,04bh,055h,049h,03ah,020h,08ch,043h,06fh,06dh,06dh,061h,06eh,064h,02dh	; 974a  FUKUI: .Command-
	defb 073h,069h,064h,065h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h,07fh	; 975a  side. .N.MATSUI.
	defb 020h,07fh,020h,031h,020h,08fh,02dh,020h,04dh,053h,058h,020h,056h,045h,052h,053h	; 976a   . 1 .- MSX VERS
	defb 049h,04fh,04eh,020h,02dh,07ch,020h,09bh,043h,068h,069h,065h,066h,020h,045h,064h	; 977a  ION -| .Chief Ed
	defb 069h,074h,06fh,072h,020h,066h,06fh,072h,020h,050h,072h,06fh,067h,072h,061h,06dh	; 978a  itor for Program
	defb 069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h,07fh	; 979a  ing. .H.FUKUI. .
	defb 020h,031h,020h,092h,02dh,020h,044h,049h,053h,050h,04ch,041h,059h,020h,053h,059h	; 97aa   1 .- DISPLAY SY
	defb 053h,054h,045h,04dh,020h,02dh,07fh,020h,008h,020h,08eh,044h,069h,073h,070h,06ch	; 97ba  STEM -. . .Displ
	defb 061h,079h,020h,04dh,06fh,064h,075h,06ch,065h,049h,020h,087h,043h,06fh,06eh,076h	; 97ca  ay ModuleI .Conv
	defb 065h,072h,074h,003h,020h,092h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04bh,02eh	; 97da  ert. .H.FUKUI/K.
	defb 054h,04fh,059h,04fh,048h,041h,052h,041h,031h,020h,08ah,050h,072h,06fh,067h,072h	; 97ea  TOYOHARA1 .Progr
	defb 061h,06dh,069h,06eh,067h,003h	; 97fa
