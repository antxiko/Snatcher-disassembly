; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f00 (se ejecuta en 0xC000)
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
	defb 002h,070h,000h,0a0h,005h,0f9h,003h,000h,009h,000h,002h,000h,000h,000h	; c010  .p............

; ======================================================================
; CODIGO 0xc01e..0xc04d  (47 bytes)
; ======================================================================


pon_gancho:		; lo llama la BIOS al leer el sector 0: copia "jp arranque" al gancho H.STKE (0xFEDA) y vuelve
	ld hl,L_C02A		;c01e   ; el jp de 0xC02A...
	ld de,0fedah		;c021   ; ...al gancho H.STKE, que la BIOS llama al acabar de arrancar
	ld bc,00003h		;c024   ; 3 bytes
	ldir		;c027
	ret			;c029   ; vuelve a la BIOS
L_C02A:
	jp arranque		;c02a
arranque:		; H.STKE: la BIOS acaba de arrancar y llama aqui (0xC01E dejo jp 0xC02D en 0xFEDA)
	ld de,0b000h		;c02d   ; bufer de la BDOS en 0xB000
	ld c,01ah		;c030   ; BDOS 0x1A: los sectores se leeran en DE
	call 0f37dh		;c032   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	ld l,000h		;c035   ; H = 1 sector, desde el sector 1 (DE), unidad 0 (L)
	ld h,001h		;c037
	ld de,00001h		;c039
	ld c,02fh		;c03c   ; BDOS 0x2F: leer sectores
	call 0f37dh		;c03e   ; MSX-DOS BDOS - llamada al MSX-DOS desde BASIC/disco: C = funcion (0x2F leer sectores, 0x30 escribir, 0x1A DMA)
	ld a,(0b000h)		;c041   ; un sector 1 vacio (0xE5) es un disco sin formatear: se queda colgado en 0xC04B
	cp 0e5h		;c044
	jr z,L_C04B		;c046
	jp 0b000h		;c048   ; -> f03 sector1
L_C04B:
	jr L_C04B		;c04b   ; un disco sin formatear: colgado para siempre

; ----------------------------------------------------------------------
; DATOS resto_C04D: nadie lo lee; 393 de 435 bytes son copia de f01+4D,
;   f02+1B6, f04+180 (lo que habia en la memoria)
;   0xc04d..0xc200  (435 bytes)
DATA_resto_C04D:
	defb 000h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c04d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c05d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c06d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c07d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c08d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c09d  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0ad  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0bd  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0cd  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0dd  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; c0ed  ................
	defb 0e5h,0e5h,0e5h,0b9h,0c9h,0f5h,0cdh,008h,0c1h,0f1h,0c9h,0e5h,0c5h,0d5h,0d9h,008h	; c0fd  ................
	defb 0f5h,0e5h,0c5h,0d5h,0ddh,0e5h,0fdh,0e5h,0d9h,0e5h,021h,0c3h,0dbh,0cbh,0beh,0e1h	; c10d  ..........!.....
	defb 0edh,057h,008h,03ah,0c3h,0dbh,0cbh,07fh,028h,003h,087h,018h,001h,008h,0f5h,0f3h	; c11d  .W.:....(.......
	defb 0cdh,0c7h,0c0h,0f1h,008h,0d9h,0fdh,0e1h,0ddh,0e1h,0d1h,0c1h,0e1h,0f1h,008h,0d9h	; c12d  ................
	defb 0d1h,0c1h,0e1h,0e0h,0fbh,0c9h,0cdh,070h,0c1h,0cdh,0c8h,0c1h,021h,060h,0dbh,016h	; c13d  .......p....!`..
	defb 000h,006h,009h,07eh,00eh,008h,017h,038h,009h,00dh,020h,0fah,023h,023h,014h,010h	; c14d  ...~...8.. .##..
	defb 0f2h,0c9h,00dh,07ah,087h,087h,087h,081h,021h,0f7h,0c1h,0cdh,073h,041h,07eh,032h	; c15d  ...z....!...sA~2
	defb 016h,0dbh,0c9h,0afh,032h,015h,0dbh,032h,016h,0dbh,03eh,009h,0cdh,041h,001h,02fh	; c16d  ....2..2..>..A./
	defb 05fh,03eh,00ah,0cdh,041h,001h,02fh,01fh,0cbh,01bh,01fh,0cbh,01bh,01fh,0cbh,01bh	; c17d  _>..A./.........
	defb 057h,0afh,0cdh,041h,001h,02fh,0b3h,021h,060h,0dbh,0cdh,0efh,0c1h,03eh,001h,0cdh	; c18d  W..A./.!`....>..
	defb 041h,001h,02fh,05fh,07ah,0e6h,007h,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch	; c19d  A./_z..._._._+`.
	defb 088h,0eah,05fh,0eah,05fh,010h,040h,010h,040h,020h,022h,000h,000h,0b9h,0f1h,0afh	; c1ad  .._._.@.@ ".....
	defb 0f1h,0c6h,079h,085h,0ebh,002h,07ah,0afh,0f1h,02bh,07ah,010h,040h,010h,040h,042h	; c1bd  ..y...z..+z.@.@B
	defb 000h,000h,000h,054h,000h,085h,0ebh,022h,001h,0c0h,074h,042h,000h,092h,0f3h,010h	; c1cd  ...T..."..tB....
	defb 004h,080h,060h,085h,0ebh,044h,001h,085h,0f1h,0e3h,046h,0f9h,001h,008h,000h,085h	; c1dd  ..`..D....F.....
	defb 0ebh,0cfh,046h,0b8h,046h,001h,000h,04bh,043h,0f5h,0deh,012h,088h,087h,0dbh,060h	; c1ed  ..F.F..KC......`
	defb 05ch,0cch,05bh	; c1fd
