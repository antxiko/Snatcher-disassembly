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


L_D200:
	ld hl,0db1fh		;d200
	ld (hl),001h		;d203
	ld hl,08000h		;d205
	ld a,(0f343h)		;d208
	call 00024h		;d20b   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,04000h		;d20e
	ld a,(0f342h)		;d211
	call 00024h		;d214   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,03dh		;d217
	ld hl,00000h		;d219
	ld de,08000h		;d21c
	ld bc,00e00h		;d21f
	call 0c373h		;d222
	ld hl,08000h		;d225
	ld de,04000h		;d228
	ld bc,00e00h		;d22b
	ldir		;d22e
	ld a,03bh		;d230
	ld hl,00000h		;d232
	ld de,08000h		;d235
	ld bc,03200h		;d238
	call 0c373h		;d23b
	ld hl,08000h		;d23e
	ld de,04e00h		;d241
	ld bc,03200h		;d244
	ldir		;d247
	ld hl,04000h		;d249
	ld a,(0db02h)		;d24c
	call 00024h		;d24f   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld a,03bh		;d252
	ld hl,03200h		;d254
	ld de,08000h		;d257
	ld bc,03600h		;d25a
	call 0c373h		;d25d
	ld a,03ch		;d260
	ld hl,00000h		;d262
	ld de,0ba00h		;d265
	ld bc,00600h		;d268
	call 0c373h		;d26b
	ld hl,08000h		;d26e
	ld a,(0db03h)		;d271
	call 00024h		;d274   ; BIOS ENASLT - Switches to specified slot and page definitively
	ld hl,0db1fh		;d277
	ld (hl),000h		;d27a
	ret			;d27c
L_D27D:
	ld a,008h		;d27d
	ld hl,00000h		;d27f
	ld de,09000h		;d282
	ld bc,01000h		;d285
	call 0c373h		;d288
	ld hl,09000h		;d28b
	ld de,0c000h		;d28e
	ld bc,01000h		;d291
	call 0cc3ch		;d294
	ld hl,07000h		;d297
	ld de,0c800h		;d29a
	ld bc,01000h		;d29d
	jp 0cc3ch		;d2a0

; ----------------------------------------------------------------------
; DATOS sin identificar  0xd2a3..0xd400  (349 bytes)
DATA_D2A3:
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
