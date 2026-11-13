; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f0B (se ejecuta en 0xD200)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d200


; ======================================================================
; CODIGO 0xd200..0xd2a3  (163 bytes)
; ======================================================================


f0B_fuente:		; la fuente kanji a la RAM principal: 3D a 0x4000, 3B a 0x4E00-0xB5FF, 3C a 0xBA00
	ld hl,0db1fh		;d200   ; 0xDB1F = 1 mientras la RAM principal esta en las paginas 1 y 2
	ld (hl),001h		;d203   ; 0xDB1F = 1
	ld hl,08000h		;d205   ; RAM principal en la pagina 2 y en la pagina 1
	ld a,(0f343h)		;d208   ; RAMAD2: el slot de la RAM principal de la pagina 2
	call 00024h		;d20b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04000h		;d20e   ; RAMAD1: la de la pagina 1
	ld a,(0f342h)		;d211
	call 00024h		;d214   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,03dh		;d217   ; el indice de la fuente (fichero 3D) a 0x4000
	ld hl,00000h		;d219   ; desde el byte 0, 0xE00 bytes, leidos en 0x8000 (RAM principal)...
	ld de,08000h		;d21c
	ld bc,00e00h		;d21f
	call 0c373h		;d222   ; -> f04 lee_fichero_sin_timi2
	ld hl,08000h		;d225   ; ...y copiados a 0x4000
	ld de,04000h		;d228
	ld bc,00e00h		;d22b
	ldir		;d22e
	ld a,03bh		;d230   ; los dibujos de la fuente (3B): 0x3200 a 0x4E00
	ld hl,00000h		;d232   ; desde el byte 0, 0x3200 bytes, en 0x8000...
	ld de,08000h		;d235
	ld bc,03200h		;d238
	call 0c373h		;d23b   ; -> f04 lee_fichero_sin_timi2
	ld hl,08000h		;d23e   ; ...y copiados a 0x4E00 (hasta 0x7FFF)
	ld de,04e00h		;d241
	ld bc,03200h		;d244
	ldir		;d247
	ld hl,04000h		;d249   ; el cartucho otra vez en la pagina 1, para leer el resto en la pagina 2 de la RAM principal
	ld a,(0db02h)		;d24c   ; 0xDB02: el slot del cartucho en la pagina 1
	call 00024h		;d24f   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,03bh		;d252   ; los 0x3600 bytes que faltan del 3B, a 0x8000-0xB5FF
	ld hl,03200h		;d254   ; desde el byte 0x3200 del fichero, directos a 0x8000 de la RAM principal
	ld de,08000h		;d257
	ld bc,03600h		;d25a
	call 0c373h		;d25d   ; -> f04 lee_fichero_sin_timi2
	ld a,03ch		;d260   ; fichero 3C a 0xBA00
	ld hl,00000h		;d262   ; desde el byte 0, 0x600 bytes
	ld de,0ba00h		;d265
	ld bc,00600h		;d268
	call 0c373h		;d26b   ; -> f04 lee_fichero_sin_timi2
	ld hl,08000h		;d26e   ; el cartucho otra vez en la pagina 2
	ld a,(0db03h)		;d271   ; 0xDB03: el slot del cartucho en la pagina 2
	call 00024h		;d274   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0db1fh		;d277
	ld (hl),000h		;d27a   ; 0xDB1F = 0: la RAM principal ya no esta puesta
	ret			;d27c
f0B_motor7:		; f08 a la VRAM 0x18000 (0xC000*2) y la parte alta del motor (0x7000) a la VRAM 0x19000
	ld a,008h		;d27d   ; f08 (la otra parte alta del motor) en 0x9000...
	ld hl,00000h		;d27f   ; desde el byte 0, 0x1000 bytes
	ld de,09000h		;d282
	ld bc,01000h		;d285
	call 0c373h		;d288   ; -> f04 lee_fichero_sin_timi2
	ld hl,09000h		;d28b   ; ...y a la VRAM 0x18000 (0xCC3C dobla la direccion)
	ld de,0c000h		;d28e
	ld bc,01000h		;d291   ; 0x1000 bytes
	call 0cc3ch		;d294   ; -> f04 ram_a_vram
	ld hl,07000h		;d297   ; la parte alta del motor de ahora, a la VRAM 0x19000, para volver a ponerla
	ld de,0c800h		;d29a   ; a la VRAM 0x19000 (0xC800 * 2)
	ld bc,01000h		;d29d
	jp 0cc3ch		;d2a0   ; -> f04 ram_a_vram

; ----------------------------------------------------------------------
; DATOS resto_D2A3: nadie lo lee; 256 de 349 bytes son copia de f04+1500 (lo
;   que habia en la memoria)
;   0xd2a3..0xd400  (349 bytes)
DATA_resto_D2A3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d2a3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d2b3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d2c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d2d3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d2e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09bh,0ffh,0ffh	; d2f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d303  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d313  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d323  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d333  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d343  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d353  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d363  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d373  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d383  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d393  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d3a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d3b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d3c3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; d3d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; d3e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d3f3  .............
