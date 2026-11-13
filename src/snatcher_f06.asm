; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f06 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x805a  (90 bytes)
; ======================================================================


f06_entrada:		; pantalla negra, paleta de 0x805A y dibujos del logotipo de Konami
	call 0ccffh		;8000   ; -> f04 pantalla_no | pantalla apagada y paleta del cargador
	call 0cd4ch		;8003   ; -> f04 paleta
	ld hl,0805ah		;8006   ; 0xCD80: los 7 colores de 0x805A
	call 0cd80h		;8009   ; -> f04 paleta_lista
	ld bc,00f07h		;800c   ; R7 = 0x0F: el borde del color 15
	call 00047h		;800f   ; BIOS WRTVDP - Writes data in the VDP-register
	ld hl,02840h		;8012   ; rectangulo negro (0xCDB7): X 0x28 (en parejas de pixeles), Y 0x40...
	ld bc,0a848h		;8015   ; ...de 0xA8 parejas (336 pixeles) x 0x48 lineas...
	xor a			;8018
	ld d,001h		;8019   ; ...en la pagina 1 (D = parte alta de la Y)
	call 0cdb7h		;801b   ; -> f04 vdp_rellena
	ld hl,0810eh		;801e   ; tres tiras de dibujos de 1 bit (0xCF04: HL datos, DE destino, B dibujos)
	ld de,00800h		;8021
	ld bc,00d01h		;8024   ; 13 dibujos, color 1
	call 0cf04h		;8027   ; -> f04 tiras
	ld hl,081deh		;802a   ; la segunda: de 0x81DE, 13 dibujos, color 2
	ld de,07000h		;802d
	ld bc,00d02h		;8030
	call 0cf04h		;8033   ; -> f04 tiras
	ld hl,082aeh		;8036   ; la tercera: de 0x82AE, 26 dibujos, color 3
	ld de,0d800h		;8039
	ld bc,01a03h		;803c
	call 0cf04h		;803f   ; -> f04 tiras
	ld de,04040h		;8042   ; el logotipo con la lista de 0x80CD (0x80AD)
	ld hl,080cdh		;8045
	call logotipo		;8048
	call 0cce9h		;804b   ; -> f04 pantalla_si
	ld hl,0db78h		;804e   ; contadores del estado 1: 0x3C y 0x31 cuadros
	ld (hl),03ch		;8051   ; 0xDB78 = 0x3C
	inc hl			;8053
	ld (hl),031h		;8054   ; 0xDB79 = 0x31: lineas que le quedan a la barra
	inc hl			;8056
	ld (hl),000h		;8057   ; 0xDB7A = 0: la espera sigue
	ret			;8059

; ----------------------------------------------------------------------
; DATOS leido_805A: lo nombran f06@8006 (19 bytes)
;   0x805a..0x806d  (19 bytes)
DATA_leido_805A:
	defb 000h,000h,000h,001h,070h,003h,002h,060h,001h,003h,044h,004h,008h,077h,007h,00fh	; 805a  ....p..`..D..w..
	defb 077h,007h,0ffh	; 806a

; ======================================================================
; CODIGO 0x806d..0x80cd  (96 bytes)
; ======================================================================


f06_cada_cuadro:		; cuenta 0xDB79; al final lee f0B en 0xD200 y lo llama (0xD200, 0xD27D)
	ld hl,0db78h		;806d   ; 0xDB79: lo que le queda a la barra
	inc hl			;8070
	dec (hl)			;8071   ; un cuadro menos
	jr nz,f06_barra		;8072   ; aun queda: crece la barra
	ld a,001h		;8074   ; se acabo la espera: 0xDB7A = 1 hace pasar al motor al estado siguiente
	ld (0db7ah),a		;8076
	ld a,00bh		;8079   ; f0B (la fuente y la parte alta del motor) en 0xD200
	ld hl,00000h		;807b   ; desde el byte 0, 0x200 bytes
	ld bc,00200h		;807e
	ld de,0d200h		;8081
	call 0c373h		;8084   ; -> f04 lee_fichero_sin_timi2
	call 0d200h		;8087   ; -> f0B f0B_fuente | la fuente kanji a la RAM principal
	call 0d27dh		;808a   ; -> f0B f0B_motor7 | f08 a la VRAM y la parte alta del motor guardada
	call 0ccffh		;808d   ; -> f04 pantalla_no | pantalla apagada para cambiar la paleta
	call 0cd4ch		;8090   ; -> f04 paleta | la paleta del cargador
	call 0cccfh		;8093   ; -> f04 pantalla_negra | y la pantalla en negro
	ld bc,00007h		;8096   ; R7 = 0: borde negro
	jp 00047h		;8099   ; BIOS WRTVDP - Writes data in the VDP-register
f06_barra:		; barra que crece: ancho 0x31 - contador, copiada con el VDP (0xCDF6)
	ld a,031h		;809c   ; alto = 0x31 - lo que queda: una linea mas cada cuadro
	sub (hl)			;809e
	ld c,a			;809f
	ld b,0a8h		;80a0   ; 0xA8 parejas (336 pixeles) de ancho, C lineas de alto
	ld hl,02840h		;80a2   ; de X 0x28 (parejas), Y 0x40 de la pagina 1...
	ld de,02840h		;80a5   ; ...al mismo sitio de la pagina 0 (A = 1: origen en la pagina 1)
	ld a,001h		;80a8
	jp 0cdf6h		;80aa   ; -> f04 vdp_copia
logotipo:		; pinta la lista de (HL): cada byte un dibujo de 8x8 (0xCFE6) hacia la derecha; 0xFE salta de fila; 0xFF acaba
	push de			;80ad   ; la columna y fila de esta fila del logotipo
L_80AE:
	ld a,(hl)			;80ae   ; el siguiente byte de la lista
	inc hl			;80af
	ld c,a			;80b0
	inc a			;80b1   ; 0xFF: fin de la lista
	jr z,L_80CB		;80b2
	inc a			;80b4   ; 0xFE: el byte siguiente se suma a la columna de inicio y baja 8 lineas
	jr nz,L_80C2		;80b5
	pop de			;80b7   ; vuelve a la columna y fila de inicio de la fila
	ld a,(hl)			;80b8   ; el desplazamiento de columna...
	inc hl			;80b9
	add a,d			;80ba   ; ...sumado a D (la columna)
	ld d,a			;80bb
	ld a,008h		;80bc   ; E (la fila) 8 lineas mas abajo
	add a,e			;80be
	ld e,a			;80bf
	jr logotipo		;80c0   ; la nueva fila
L_80C2:
	ld a,c			;80c2   ; un dibujo y 8 pixeles a la derecha (0xD00A)
	call 0cfe6h		;80c3   ; -> f04 L_CFE6 | dibujo C en la casilla DE (0xCFE6)
	call 0d00ah		;80c6   ; -> f04 L_D00A
	jr L_80AE		;80c9   ; el siguiente
L_80CB:
	pop de			;80cb   ; fin de la lista
	ret			;80cc

; ----------------------------------------------------------------------
; DATOS leido_80CD: lo nombran f06@8045 (65 bytes)
;   0x80cd..0x810e  (65 bytes)
DATA_leido_80CD:
	defb 001h,002h,003h,0feh,0f8h,004h,005h,006h,007h,0feh,0f0h,008h,009h,00ah,00bh,00eh	; 80cd  ................
	defb 00fh,010h,011h,01bh,01ch,01dh,01eh,01fh,020h,021h,022h,023h,024h,025h,026h,0feh	; 80dd  ........ !"#$%&.
	defb 000h,00ch,002h,00dh,012h,013h,014h,015h,027h,028h,029h,02ah,02bh,02ch,02dh,02eh	; 80ed  ........'()*+,-.
	defb 02fh,030h,031h,032h,033h,034h,0feh,010h,016h,019h,017h,0feh,0f8h,018h,019h,01ah	; 80fd  /01234..........
	defb 0ffh	; 810d

; ----------------------------------------------------------------------
; DATOS leido_810E: lo nombran f06@801E (208 bytes)
;   0x810e..0x81de  (208 bytes)
DATA_leido_810E:
	defb 000h,03fh,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,003h,0ffh,003h,0ffh,00fh,0ffh	; 810e  .?.?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 811e  ................
	defb 0ffh,0c0h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,0fch,000h,0fch,000h	; 812e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,00fh,000h,0ffh,03fh,0ffh	; 813e  ..............?.
	defb 00fh,0ffh,03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 814e  ..?.?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0ffh,000h,0f0h,000h	; 815e  ................
	defb 0f0h,000h,0f0h,000h,0c0h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 816e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,003h,000h,00fh,000h,03fh,000h,0ffh,000h,0ffh	; 817e  ...........?....
	defb 000h,0ffh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 818e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h	; 819e  ................
	defb 0ffh,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81ae  ................
	defb 003h,0ffh,003h,0ffh,003h,0ffh,00fh,0ffh,00fh,0ffh,00fh,0ffh,03fh,0ffh,03fh,0ffh	; 81be  ............?.?.
	defb 0ffh,000h,0fch,000h,0fch,000h,0f0h,000h,0f0h,000h,0f0h,000h,0c0h,000h,0c0h,000h	; 81ce  ................

; ----------------------------------------------------------------------
; DATOS leido_81DE: lo nombran f06@802A (208 bytes)
;   0x81de..0x82ae  (208 bytes)
DATA_leido_81DE:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,003h,000h,00fh	; 81de  ................
	defb 03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81ee  ?.?.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0fch,0ffh,0f0h	; 81fe  ................
	defb 0c0h,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 820e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh	; 821e  ...............?
	defb 000h,00fh,000h,03fh,000h,03fh,000h,0ffh,003h,0ffh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 822e  ...?.?..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h	; 823e  ................
	defb 0ffh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h,0fch,000h,0f0h,000h,000h,000h,000h,000h	; 824e  ................
	defb 000h,000h,000h,00fh,000h,0ffh,003h,0ffh,00fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 825e  ..........?.....
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,000h,0fch,000h,0f0h,000h,0c0h,000h,0c0h,000h,000h,000h	; 826e  ................
	defb 000h,003h,000h,003h,000h,003h,000h,00fh,000h,00fh,000h,00fh,000h,03fh,000h,03fh	; 827e  .............?.?
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 828e  ................
	defb 0ffh,0ffh,0ffh,0fch,0ffh,0fch,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0c0h,0ffh,0c0h	; 829e  ................

; ----------------------------------------------------------------------
; DATOS leido_82AE: lo nombran f06@8036 (850 bytes)
;   0x82ae..0x8600  (850 bytes)
DATA_leido_82AE:
	defb 00fh,0f0h,00fh,0f0h,03fh,0c0h,03fh,0c0h,03fh,0c3h,0ffh,00fh,0ffh,03fh,0ffh,0ffh	; 82ae  ....?.?.?....?..
	defb 003h,0ffh,00fh,0fch,03fh,0f0h,0ffh,0c3h,0ffh,00fh,0fch,00fh,0f0h,00fh,0c0h,03fh	; 82be  ....?..........?
	defb 003h,0ffh,03fh,0ffh,0ffh,0c0h,0ffh,000h,0fch,000h,0fch,000h,0f0h,000h,0f0h,000h	; 82ce  ..?.............
	defb 0f0h,000h,0ffh,000h,0ffh,0c0h,03fh,0c0h,03fh,0c0h,03fh,0c3h,03fh,0c3h,03fh,0c3h	; 82de  ......?.?.?.?.?.
	defb 03fh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,03fh,0fch,03fh,0fch,03fh,0fch,03fh	; 82ee  ?.?....?.?.?.?.?
	defb 000h,0ffh,000h,0ffh,003h,0fch,003h,0fch,003h,0fch,00fh,0f0h,00fh,0f0h,00fh,0f0h	; 82fe  ................
	defb 000h,00fh,000h,03fh,000h,0ffh,000h,0fch,003h,0fch,00fh,0f0h,00fh,0c0h,03fh,0c0h	; 830e  ...?..........?.
	defb 0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,000h,0fch,003h,0fch,003h,0fch,003h	; 831e  ................
	defb 03fh,0fch,03fh,0fch,0ffh,0fch,0ffh,03ch,0ffh,03ch,0fch,0fch,0fch,0fch,0fch,0fch	; 832e  ?.?....<.<......
	defb 000h,0ffh,000h,0ffh,003h,0ffh,003h,0f3h,00fh,0f3h,00fh,0cfh,03fh,0cfh,03fh,00fh	; 833e  ............?.?.
	defb 0ffh,003h,0ffh,003h,0fch,00fh,0fch,00fh,0fch,00fh,0f0h,03fh,0f0h,03fh,0f0h,03fh	; 834e  ...........?.?.?
	defb 0fch,000h,0fch,000h,0f0h,000h,0f0h,000h,0f0h,000h,0c0h,000h,0c0h,000h,0c0h,000h	; 835e  ................
	defb 000h,003h,000h,003h,000h,003h,000h,00fh,000h,00fh,000h,00fh,000h,03fh,000h,03fh	; 836e  .............?.?
	defb 0fch,0ffh,0fch,03fh,0fch,03fh,0f0h,03fh,0f0h,03fh,0f0h,00fh,0c0h,00fh,0c0h,00fh	; 837e  ...?.?.?.?......
	defb 0c0h,03fh,0c0h,03fh,0c0h,03fh,0f0h,03fh,0f0h,03fh,0f0h,03fh,0fch,00fh,0fch,000h	; 838e  .?.?.?.?.?.?....
	defb 0c0h,000h,0c0h,000h,0c0h,003h,0c0h,003h,0c0h,00fh,0f0h,03fh,0ffh,0ffh,0ffh,0fch	; 839e  ...........?....
	defb 0ffh,0cfh,0ffh,00fh,0ffh,00fh,0ffh,03fh,0fch,03fh,0f0h,03fh,0c0h,0ffh,000h,0ffh	; 83ae  .......?.?.?....
	defb 0f0h,03fh,0f0h,03fh,0f0h,03fh,0c0h,03fh,0c0h,03fh,0c0h,03fh,000h,03fh,000h,03fh	; 83be  .?.?.?.?.?.?.?.?
	defb 03fh,0c0h,03fh,0c0h,03fh,0c3h,0ffh,003h,0ffh,00fh,0ffh,03fh,0fch,03fh,0fch,0ffh	; 83ce  ?.?.?......?.?..
	defb 03fh,000h,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,0c0h,000h,000h,000h	; 83de  ?...............
	defb 0fch,00fh,0fch,00fh,0fch,00fh,0fch,03fh,0fch,03fh,0fch,03fh,0fch,0ffh,0fch,0ffh	; 83ee  .......?.?.?....
	defb 0f0h,0fch,0f0h,0fch,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,000h,0ffh,000h,0ffh	; 83fe  ................
	defb 0ffh,03fh,0fch,03fh,0f0h,03fh,0f0h,0ffh,0c0h,0ffh,0c0h,0ffh,003h,0fch,003h,0fch	; 840e  .?.?.?..........
	defb 0c0h,0ffh,0c0h,0ffh,0c0h,0ffh,003h,0fch,003h,0fch,003h,0fch,00fh,0f0h,00fh,0f0h	; 841e  ................
	defb 000h,03fh,000h,0c0h,003h,03fh,003h,030h,003h,03fh,003h,030h,000h,0c0h,000h,03fh	; 842e  .?...?.0.?.0...?
	defb 0c0h,000h,030h,000h,00ch,000h,0cch,000h,00ch,000h,0cch,000h,030h,000h,0c0h,000h	; 843e  ..0.........0...
	defb 000h,0afh,032h,0aah,0dbh,03eh,014h,0cdh,0f8h,044h,011h,0a0h,0b6h,001h,060h,000h	; 844e  ..2..>...D....`.
	defb 0cdh,04ch,06bh,021h,000h,0c0h,011h,000h,070h,001h,000h,010h,0cdh,01eh,0cch,0cdh	; 845e  .Lk!....p.......
	defb 075h,0c2h,011h,000h,0c0h,021h,000h,082h,001h,000h,00eh,0cdh,03ch,0cch,0cdh,089h	; 846e  u....!......<...
	defb 0c2h,021h,0a0h,0b6h,0cdh,0aah,071h,0cdh,075h,0c2h,0cdh,0b0h,0c2h,021h,000h,0beh	; 847e  .!....q.u....!..
	defb 011h,000h,080h,001h,0f0h,001h,0edh,0b0h,021h,000h,0c0h,011h,000h,082h,001h,000h	; 848e  ........!.......
	defb 00eh,0cdh,01eh,0cch,0cdh,089h,0c2h,011h,000h,0c0h,021h,000h,070h,001h,000h,010h	; 849e  ..........!.p...
	defb 0cdh,03ch,0cch,021h,000h,0c8h,011h,000h,070h,001h,000h,010h,0cdh,01eh,0cch,03ah	; 84ae  .<.!....p......:
	defb 0aah,0dbh,0a7h,0c4h,0ebh,0cbh,021h,000h,000h,022h,036h,0b5h,0cdh,0e1h,071h,03ah	; 84be  ......!.."6...q:
	defb 0a9h,0dbh,0e5h,021h,0a9h,0dbh,036h,000h,021h,0b2h,0dbh,0cbh,046h,0e1h,0c2h,05dh	; 84ce  ...!..6.!...F..]
	defb 0c8h,0e5h,021h,0b9h,0dbh,0cbh,046h,0e1h,0c8h,0c3h,05dh,0c8h,0cdh,0f8h,044h,0cbh	; 84de  ..!...F...]...D.
	defb 045h,0c8h,0c6h,003h,0c9h,0cbh,07fh,0c8h,0cbh,0bfh,0e5h,0f5h,021h,001h,0b7h,03ah	; 84ee  E...........!..:
	defb 000h,0b7h,0beh,0c4h,008h,045h,0f1h,086h,0e1h,0c9h,0e5h,0cdh,001h,0c3h,0e1h,077h	; 84fe  .....E.........w
	defb 0c9h,0cdh,082h,045h,0cdh,0b0h,071h,0cdh,049h,057h,0cdh,043h,045h,0cdh,035h,045h	; 850e  ...E..q.IW.CE.5E
	defb 021h,091h,010h,022h,0a1h,0dbh,0c3h,04ch,0cdh,03ah,0b7h,0dbh,0b7h,0c8h,03ah,081h	; 851e  !.."...L.:....:.
	defb 0b8h,0cbh,05fh,0c8h,0c3h,002h,094h,021h,000h,098h,011h,001h,098h,001h,0ffh,007h	; 852e  .._....!........
	defb 036h,000h,0edh,0b0h,0c9h,021h,000h,0b8h,001h,0ffh,001h,0c3h,0e4h,040h,0cdh,0c0h	; 853e  6....!.......@..
	defb 066h,0cdh,00dh,044h,0cdh,092h,069h,0cdh,079h,045h,03ah,0b2h,0dbh,03dh,0f5h,0c4h	; 854e  f..D..i.yE:..=..
	defb 04dh,05ah,0cdh,01ch,07eh,0cdh,0d7h,045h,0cdh,0b6h,072h,0f1h,028h,007h,03ah,0d4h	; 855e  MZ..~..E..r.(.:.
	defb 0b5h,0a7h,0cch,068h,057h,0cdh,027h,045h,0c3h,036h,06ch,021h,0beh,0dbh,0cbh,07eh	; 856e  ...hW.'E.6l!...~
	defb 0c8h,0c3h,00ah,094h,021h,000h,0a7h,022h,002h,0b7h,0cdh,044h,048h,0cdh,0d3h,048h	; 857e  ....!.."...DH..H
	defb 0cdh,083h,047h,011h,000h,0ffh,0edh,053h,000h,0a2h,0edh,05bh,040h,0b5h,07ah,0b3h	; 858e  ..G....S...[@.z.
	defb 0c0h,0cdh,0a6h,045h,022h,040h,0b5h,0c9h,0e5h,0cdh,001h,0c3h,032h,001h,0b7h,032h	; 859e  ...E"@......2..2
	defb 000h,0b7h,0cdh,0e2h,0c5h,0cdh,043h,0c1h,0e1h,000h,000h,000h,000h,000h,000h,0afh	; 85ae  ......C.........
	defb 0f5h,021h,000h,000h,011h,000h,0d3h,001h,040h,000h,03ah,001h,0b7h,0c6h,017h,0cdh	; 85be  .!......@.:.....
	defb 06ah,0c3h,021h,000h,0d3h,0f1h,0c3h,04dh,041h,0cdh,097h,054h,03ah,081h,0dbh,0b7h	; 85ce  j.!....MA..T:...
	defb 0c4h,06fh,046h,0cdh,085h,046h,0cdh,08fh,047h,0cdh,018h,046h,0cdh,045h,046h,0cdh	; 85de  .oF..F..G..F.EF.
	defb 085h,046h,0cdh,0cdh,071h,0c0h,02ah,000h,0a7h,07ch,0b5h,0c0h,03ah,032h,0b5h,0b7h	; 85ee  .F..q.*..|..:2..
	defb 0c0h,0cdh	; 85fe
