; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f02 (se ejecuta en 0xC000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ----------------------------------------------------------------------
; DATOS leido_C000: lo nombran f03@B006, f03@B01A (30 bytes)
;   0xc000..0xc01e  (30 bytes)
DATA_leido_C000:
	defb 0ebh,004h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,002h,002h,000h,000h	; c000  ................
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,002h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc044  (38 bytes)
; ======================================================================


pon_gancho:		; lo llama la BIOS al leer el sector 0: copia "jp arranque" al gancho H.STKE (0xFEDA) y vuelve
	ld hl,L_C02A		;c01e   ; el jp de 0xC02A...
	ld de,0fedah		;c021   ; ...al gancho H.STKE, que la BIOS llama al acabar de arrancar
	ld bc,00003h		;c024   ; 3 bytes
	ldir		;c027
	ret			;c029   ; vuelve a la BIOS
L_C02A:
	jp arranque		;c02a
arranque:		; H.STKE: como el del disco 1, pero salta a 0xB000 sin mirar lo leido
	ld de,0b000h		;c02d   ; bufer de la BDOS en 0xB000
	ld c,01ah		;c030   ; BDOS 0x1A: los sectores se leeran en DE
	call 0f37dh		;c032   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	ld l,000h		;c035   ; H = 1 sector, desde el sector 1 (DE), unidad 0 (L)
	ld h,001h		;c037
	ld de,00001h		;c039
	ld c,02fh		;c03c   ; BDOS 0x2F: leer sectores
	call 0f37dh		;c03e   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	jp 0b000h		;c041   ; -> f03 sector1 | en este disco el sector 1 no es el arranque (es el fichero 07 o el 25): no se arranca desde aqui

; ----------------------------------------------------------------------
; DATOS resto_C044: nadie lo lee; 424 de 444 bytes son copia de f00+1B8,
;   f01+1E8, f01+44 (lo que habia en la memoria)
;   0xc044..0xc200  (444 bytes)
DATA_resto_C044:
	defb 018h,0feh,000h,003h,0c3h,000h,0b0h,018h,0feh,000h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c044  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c054  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c064  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c074  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c084  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c094  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0a4  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0b4  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0c4  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0d4  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0e4  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0b9h,0c9h,0f5h,0cdh	; c0f4  ................
	defb 008h,0c1h,0f1h,0c9h,0e5h,0c5h,0d5h,0d9h,008h,0f5h,0e5h,0c5h,0d5h,0ddh,0e5h,0fdh	; c104  ................
	defb 0e5h,0d9h,0e5h,021h,0c3h,0dbh,0cbh,0beh,0e1h,0edh,057h,008h,03ah,0c3h,0dbh,0cbh	; c114  ...!......W.:...
	defb 07fh,028h,003h,087h,018h,001h,008h,0f5h,0f3h,0cdh,0c7h,0c0h,0f1h,008h,0d9h,0fdh	; c124  .(..............
	defb 0e1h,0ddh,0e1h,0d1h,0c1h,0e1h,0f1h,008h,0d9h,0d1h,0c1h,0e1h,0e0h,0fbh,0c9h,0cdh	; c134  ................
	defb 070h,0c1h,0cdh,0c8h,0c1h,021h,060h,0dbh,016h,000h,006h,009h,07eh,00eh,008h,017h	; c144  p....!`.....~...
	defb 038h,009h,00dh,020h,0fah,023h,023h,014h,010h,0f2h,0c9h,00dh,07ah,087h,087h,087h	; c154  8.. .##.....z...
	defb 081h,021h,0f7h,0c1h,0cdh,073h,041h,07eh,032h,016h,0dbh,0c9h,0afh,032h,015h,0dbh	; c164  .!...sA~2....2..
	defb 032h,016h,0dbh,03eh,009h,0cdh,041h,001h,02fh,05fh,03eh,00ah,099h,041h,001h,02fh	; c174  2..>..A./_>..A./
	defb 01fh,0cbh,01bh,01fh,0cbh,01bh,01fh,0cbh,01bh,057h,0afh,0cdh,041h,001h,02fh,0b3h	; c184  .........W..A./.
	defb 021h,060h,0dbh,0cdh,0efh,0c1h,03eh,001h,0cdh,041h,001h,02fh,05fh,07ah,0eah,05fh	; c194  !`....>..A./_z._
	defb 0eah,05fh,0b6h,05fh,02bh,060h,09ch,088h,092h,0f3h,01ah,012h,010h,040h,010h,040h	; c1a4  ._._+`.......@.@
	defb 0a1h,081h,000h,000h,0b9h,0f1h,0afh,0f1h,0c6h,079h,085h,0ebh,002h,07ah,0afh,0f1h	; c1b4  .........y...z..
	defb 02bh,07ah,010h,040h,010h,040h,042h,000h,000h,000h,054h,000h,085h,0ebh,022h,001h	; c1c4  +z.@.@B...T...".
	defb 0c0h,074h,042h,000h,092h,0f3h,010h,004h,080h,060h,085h,0ebh,044h,001h,085h,0f1h	; c1d4  .tB......`..D...
	defb 0e3h,046h,0f9h,001h,007h,000h,085h,0ebh,0cfh,046h,0b8h,046h,000h,000h,046h,043h	; c1e4  .F.......F.F..FC
	defb 04bh,043h,0f5h,0deh,012h,088h,087h,0dbh,060h,05ch,0cch,05bh	; c1f4  KC......`\.[
