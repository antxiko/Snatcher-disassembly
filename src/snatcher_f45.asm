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
	ld (0ba18h),hl		;9406
	ret			;9409
f45_mira:		; cada cuadro, con 0xB5DA (motor 0x457F): lee la tecla, mueve la mira y la pinta
	ld a,(0b5dah)		;940a   ; 0xB5DA = 0: no hay tiroteo
	and a			;940d
	ret z			;940e
	cp 002h		;940f
	jr z,mira_limites		;9411
	ld a,(0b5ddh)		;9413
	and a			;9416
	jr z,mira_limites		;9417
	ld a,(0db6ch)		;9419   ; 0xDB6C bit 0 = 0: se acaba (0x951C)
	bit 0,a		;941c
	jp z,mira_fuera		;941e
	call 0c143h		;9421   ; -> f04 tecla | la tecla: U I O / J K L son las casillas 1-6; las cifras 1-9 valen tal cual
	cp 04fh		;9424
	ld c,036h		;9426
	jr z,L_9443		;9428
	dec c			;942a
	cp 049h		;942b
	jr z,L_9443		;942d
	dec c			;942f
	cp 055h		;9430
	jr z,L_9443		;9432
	dec c			;9434
	cp 04ch		;9435
	jr z,L_9443		;9437
	dec c			;9439
	cp 04bh		;943a
	jr z,L_9443		;943c
	dec c			;943e
	cp 04ah		;943f
	jr nz,L_9444		;9441
L_9443:
	ld a,c			;9443
L_9444:
	sub 031h		;9444   ; cifra 1-9 -> 0-8; cualquier otra cosa, el centro (4)
	jr c,L_944C		;9446
	cp 009h		;9448
	jr c,L_944E		;944a
L_944C:
	ld a,004h		;944c
L_944E:
	call f45_mira_mueve		;944e
mira_limites:		; suma el paso a la mira (0xBA14 x, 0xBA15 y) sin salirse del recuadro de 0xB586-0xB589
	ld bc,(0ba18h)		;9451
	ld a,b			;9455
	or c			;9456
	jr z,L_945D		;9457
	xor a			;9459   ; si se ha movido, hay que volver a pintarla (0x94A7)
	ld (mira_pinta+1),a		;945a
L_945D:
	ld hl,00000h		;945d   ; el paso ya se ha usado
	ld (0ba18h),hl		;9460
	ld hl,(0b586h)		;9463   ; el recuadro: 0xB586/0xB587 esquina, 0xB588/0xB589 tamano, en casillas de 4 o 2 pixeles
	ld de,(0b588h)		;9466
	ld a,h			;946a   ; limite derecho: (esquina + tamano) * 2 - 0x17
	add a,d			;946b
	add a,a			;946c
	sub 018h		;946d
	inc a			;946f
	ld d,a			;9470
	ld a,l			;9471   ; limite de abajo: (esquina + tamano) * 4 - 0x17
	add a,e			;9472
	add a,a			;9473
	add a,a			;9474
	sub 018h		;9475
	inc a			;9477
	ld e,a			;9478
	ld a,(0ba14h)		;9479   ; x nueva = x + paso; si pasa del limite, no se mueve
	add a,c			;947c
	cp e			;947d
	jr nc,L_948F		;947e
	ld e,a			;9480
	ld a,(0b586h)		;9481   ; ni si queda a la izquierda de la esquina
	add a,a			;9484
	add a,a			;9485
	ld c,a			;9486
	ld a,e			;9487
	cp c			;9488
	jr c,L_948F		;9489
	ld a,e			;948b
	ld (0ba14h),a		;948c
L_948F:
	ld a,(0ba15h)		;948f   ; lo mismo en vertical
	add a,b			;9492
	cp d			;9493
	jr nc,L_94A4		;9494
	ld d,a			;9496
	ld a,(0b587h)		;9497   ; ni por encima de la esquina
	add a,a			;949a
	ld b,a			;949b
	ld a,d			;949c
	cp b			;949d
	jr c,L_94A4		;949e
	ld a,d			;94a0   ; y nueva
	ld (0ba15h),a		;94a1
L_94A4:
	call mira_centro		;94a4   ; 0xBA16/0xBA17 = el centro de la mira (+6)
mira_pinta:		; el 0 de 0x94A8 es una bandera: se pinta una vez por movimiento
	ld a,000h		;94a7
	and a			;94a9
	ret nz			;94aa
	inc a			;94ab   ; y se marca como pintada
	ld (mira_pinta+1),a		;94ac
mira_dibuja:		; borra 0xD200-0xD5FF, pinta las 24 lineas de 0x952B desde la mira (0x65B1) y lo manda a la VRAM 0xF800
	ld hl,0d200h		;94af   ; 0x400 bytes a 0 y las 0xB0 primeras de cada 0x100 a 0xFF
	ld de,0d201h		;94b2
	ld (hl),000h		;94b5
	ld bc,003ffh		;94b7
	ldir		;94ba
	ld hl,0d200h		;94bc   ; las 4 lineas de 0x100: 0xB0 bytes a 0xFF (0xD200, 0xD300, 0xD400, 0xD500)
	ld de,0d201h		;94bf
	ld (hl),0ffh		;94c2
	ld bc,000afh		;94c4
	ldir		;94c7
	ld hl,0d300h		;94c9
	ld de,0d301h		;94cc
	ld (hl),0ffh		;94cf
	ld bc,000afh		;94d1
	ldir		;94d4
	ld hl,0d400h		;94d6
	ld de,0d401h		;94d9
	ld (hl),0ffh		;94dc
	ld bc,000afh		;94de
	ldir		;94e1
	ld hl,0d500h		;94e3
	ld de,0d501h		;94e6
	ld (hl),0ffh		;94e9
	ld bc,000afh		;94eb
	ldir		;94ee
	ld de,(0ba14h)		;94f0   ; 24 lineas: (desplazamiento x, ancho) de la tabla 0x952B
	ld hl,0952bh		;94f4
	ld b,018h		;94f7   ; B = 24 lineas, DE = mira (x, y)
mira_linea:		; una linea de la mira: x + desplazamiento, ancho B, con 0x65B1
	push bc			;94f9
	push de			;94fa
	ld a,(hl)			;94fb   ; x + desplazamiento de la linea
	add a,d			;94fc
	ld d,a			;94fd
	inc hl			;94fe
	ld a,(hl)			;94ff   ; B = ancho
	inc hl			;9500
	ld b,a			;9501
	ld c,001h		;9502
	push hl			;9504
	ld a,001h		;9505   ; 0x65B1 la pinta en el bufer de 0xD200
	call 065b1h		;9507   ; -> f05 sprites_rect
	pop hl			;950a
	pop de			;950b
	inc e			;950c   ; la siguiente linea, una mas abajo
	pop bc			;950d
	djnz mira_linea		;950e
	ld hl,0d200h		;9510   ; al plano de la VRAM 0xF800 (0x7C00 * 2)
	ld de,07c00h		;9513
	ld bc,00400h		;9516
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
; DATOS mira_pasos: 9 pasos (dx, dy) de la mira, uno por casilla de la rejilla
;   (18 bytes)
;   0x955b..0x956d  (18 bytes)
DATA_mira_pasos:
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


mira_centro:		; 0xBA16/0xBA17 = la mira + 6
	ld a,(0ba14h)		;956d   ; x + 6
	add a,006h		;9570
	ld (0ba16h),a		;9572
	ld a,(0ba15h)		;9575
	add a,006h		;9578
	ld (0ba17h),a		;957a
	ret			;957d
disparo:		; mira que objetos de 0x8E00 tocan la mira, con tres tamanos de acierto (0x95DD) y anota el primero tocado
	ld hl,00c0ch		;957e   ; primero con un margen de 0x0C x 0x0C
	ld de,00000h		;9581
	call cuenta_tocados		;9584
	ld a,(09659h)		;9587
	and a			;958a
	ret z			;958b
	dec a			;958c
	jr z,L_95C3		;958d
	ld hl,00808h		;958f   ; si toca mas de uno, otra vez con 8 x 8 y 2 de mas
	ld de,00202h		;9592
	call cuenta_tocados		;9595
	ld a,(09659h)		;9598
	dec a			;959b
	jr z,L_95C3		;959c
	inc a			;959e
	ld hl,00c0ch		;959f
	ld de,00000h		;95a2
	jr z,L_95BC		;95a5
	ld hl,00202h		;95a7   ; y si aun son varios, 2 x 2 con 5
	ld de,00505h		;95aa
	call cuenta_tocados		;95ad
	ld a,(09659h)		;95b0
	and a			;95b3
	jr nz,L_95C3		;95b4
	ld hl,00808h		;95b6
	ld de,00202h		;95b9
L_95BC:
	ld (09655h),hl		;95bc
	ld (09657h),de		;95bf
L_95C3:
	ld iy,08e00h		;95c3   ; el primero que toca: 0x964A
	ld b,00fh		;95c7
L_95C9:
	call objeto_toca		;95c9
	jp nc,tocado		;95cc
	add iy,de		;95cf
	djnz L_95C9		;95d1
	ret			;95d3
objeto_toca:		; un objeto (0x95F6) y DE = 0x20, el paso al siguiente
	push bc			;95d4   ; 0x95F6 mira si toca
	call objeto_en_mira		;95d5
	pop bc			;95d8
	ld de,00020h		;95d9
	ret			;95dc
cuenta_tocados:		; con el margen HL y el desplazamiento DE, cuenta en 0x9659 los objetos que tocan
	xor a			;95dd   ; 0x9659 = 0 y los margenes en 0x9655-0x9658
	ld (09659h),a		;95de
	ld (09655h),hl		;95e1
	ld (09657h),de		;95e4
	ld iy,08e00h		;95e8   ; 15 objetos de 0x20 bytes desde 0x8E00
	ld b,00fh		;95ec
L_95EE:
	call objeto_toca		;95ee
	add iy,de		;95f1
	djnz L_95EE		;95f3
	ret			;95f5
objeto_en_mira:		; CF = 0 si el objeto IY (con el bit 4 de +0x1D: es blanco) cae dentro de la mira con el margen
	scf			;95f6   ; bit 4 de +0x1D: el objeto es un blanco
	bit 4,(iy+01dh)		;95f7
	ret z			;95fb
	ld a,(iy+002h)		;95fc   ; su caja en pixeles: +1/+2 posicion y +3/+4 tamano, por 4
	add a,a			;95ff
	add a,a			;9600
	ld l,a			;9601
	ld a,(iy+001h)		;9602   ; y la x, menos 8
	add a,a			;9605
	add a,a			;9606
	sub 008h		;9607
	ld h,a			;9609
	ld a,(iy+004h)		;960a   ; ancho y alto de la caja
	add a,a			;960d
	add a,a			;960e
	ld e,a			;960f
	ld a,(iy+003h)		;9610
	add a,a			;9613
	add a,a			;9614
	ld d,a			;9615
	ld a,(09655h)		;9616   ; horizontal: cabe la mira en la caja con el margen?
	add a,e			;9619
	ld c,a			;961a
	ld a,e			;961b
	add a,l			;961c
	ld l,a			;961d
	ld a,(0ba16h)		;961e
	ld b,a			;9621
	ld a,(09657h)		;9622   ; izquierda de la mira (centro - desplazamiento)
	add a,b			;9625
	ld b,a			;9626
	ld a,l			;9627
	sub b			;9628
	ld b,a			;9629
	ld a,c			;962a
	sub b			;962b
	ret c			;962c
	ld a,(09656h)		;962d   ; vertical
	add a,d			;9630
	ld c,a			;9631
	ld a,d			;9632
	add a,h			;9633
	ld h,a			;9634
	ld a,(0ba17h)		;9635
	ld b,a			;9638
	ld a,(09658h)		;9639
	add a,b			;963c
	ld b,a			;963d
	ld a,h			;963e   ; arriba de la mira
	sub b			;963f
	ld b,a			;9640
	ld a,c			;9641
	sub b			;9642
	ret c			;9643
	ld hl,09659h		;9644   ; toca: uno mas en 0x9659
	inc (hl)			;9647
	and a			;9648
	ret			;9649
tocado:		; el guion se entera: variable 0xFD00 + (numero del objeto - 1) = 1 (0x5446)
	ld a,001h		;964a
	ld e,(iy+013h)		;964c   ; +0x13: el numero del objeto
	dec e			;964f
	ld d,0fdh		;9650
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
