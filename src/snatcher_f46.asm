; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f46 (se ejecuta en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8038  (56 bytes)
; ======================================================================


f46_entrada:		; colores y dibujos a la VRAM
	ld hl,000f0h		;8000   ; dos rectangulos negros (0xCDB7) en las filas 0xF0 y 0xF8
	ld bc,00007h		;8003   ; B = 0: NX = 0, la linea entera del VDP; C = 7 lineas (Y 0xF0, X 0)
	xor a			;8006   ; color 0
	call 0cdb7h		;8007   ; -> f04 vdp_rellena
	ld hl,000f8h		;800a   ; el segundo, en la linea 0xF8, de 8 lineas
	ld bc,00008h		;800d
	xor a			;8010   ; color 0
	call 0cdb7h		;8011   ; -> f04 vdp_rellena
	ld hl,0d600h		;8014   ; 0x200 bytes de 0x08 en 0xD600 y los 0x80 de 0x8038 detras
	ld de,0d601h		;8017   ; 0xD600 copiado sobre 0xD601: todo del primer byte
	ld bc,001ffh		;801a
	ld (hl),008h		;801d   ; 0x200 bytes de 0x08 (dos pixeles del color 8)
	ldir		;801f
	ld hl,08038h		;8021   ; los 0x80 de 0x8038 en 0xD800
	ld de,0d800h		;8024
	ld bc,00080h		;8027   ; 0x80 bytes
	ldir		;802a
	ld hl,0d600h		;802c   ; y los 0x280 a la VRAM 0xF400 (0x7A00 * 2)
	ld de,07a00h		;802f   ; a la VRAM 0xF400
	ld bc,00280h		;8032   ; 0x200 + 0x80 bytes
	jp 0cc3ch		;8035   ; -> f04 ram_a_vram

; ----------------------------------------------------------------------
; DATOS leido_8038: lo nombran f46@8021 (128 bytes)
;   0x8038..0x80b8  (128 bytes)
DATA_leido_8038:
	defb 0ffh,0c0h,018h,000h,0ffh,0e0h,01ch,000h,01fh,0c0h,038h,000h,01fh,0e0h,03ch,000h	; 8038  ..........8...<.
	defb 03fh,0c0h,058h,000h,03fh,0e0h,05ch,000h,05fh,0c0h,078h,000h,05fh,0e0h,07ch,000h	; 8048  ?.X.?.\._.x._.|.
	defb 0ffh,000h,000h,000h,0ffh,020h,004h,000h,0ffh,040h,008h,000h,0ffh,060h,00ch,000h	; 8058  ..... ...@...`..
	defb 0ffh,080h,010h,000h,0ffh,0a0h,014h,000h,01fh,000h,020h,000h,01fh,020h,024h,000h	; 8068  .......... .. $.
	defb 01fh,040h,028h,000h,01fh,060h,02ch,000h,01fh,080h,030h,000h,01fh,0a0h,034h,000h	; 8078  .@(..`,...0...4.
	defb 03fh,000h,040h,000h,03fh,020h,044h,000h,03fh,040h,048h,000h,03fh,060h,04ch,000h	; 8088  ?.@.? D.?@H.?`L.
	defb 03fh,080h,050h,000h,03fh,0a0h,054h,000h,05fh,000h,060h,000h,05fh,020h,064h,000h	; 8098  ?.P.?.T._.`._ d.
	defb 05fh,040h,068h,000h,05fh,060h,06ch,000h,05fh,080h,070h,000h,05fh,0a0h,074h,000h	; 80a8  _@h._`l._.p._.t.

; ======================================================================
; CODIGO 0x80b8..0x80c4  (12 bytes)
; ======================================================================


f46_80B8:		; 0xA0 bytes de 0x80C4 a la VRAM
	ld hl,080c4h		;80b8   ; 0xA0 bytes de 0x80C4 a la VRAM 0xFC00 (0x7E00 * 2)
	ld de,07e00h		;80bb
	ld bc,000a0h		;80be
	jp 0cc3ch		;80c1   ; -> f04 ram_a_vram

; ----------------------------------------------------------------------
; DATOS leido_80C4: lo nombran f46@80B8 (160 bytes)
;   0x80c4..0x8164  (160 bytes)
DATA_leido_80C4:
	defb 001h,001h,001h,001h,001h,001h,001h,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h	; 80c4  ................
	defb 080h,080h,080h,080h,080h,080h,080h,0ffh,0ffh,080h,080h,080h,080h,080h,080h,080h	; 80d4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80f4  ................
	defb 000h,000h,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h,000h	; 8104  ..????????????..
	defb 000h,000h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,000h,000h	; 8114  ................
	defb 000h,000h,000h,000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,000h,000h,000h,000h	; 8124  ................
	defb 000h,000h,000h,000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,000h,000h,000h,000h	; 8134  ................
	defb 000h,000h,000h,000h,000h,000h,003h,003h,003h,003h,000h,000h,000h,000h,000h,000h	; 8144  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,000h,000h,000h,000h,000h,000h	; 8154  ................

; ======================================================================
; CODIGO 0x8164..0x81c1  (93 bytes)
; ======================================================================


f46_8164:		; dibujos de 0x81C1 y 0x8241 a la VRAM
	ld hl,07600h		;8164   ; desde la VRAM 0xEC00 (0x7600 * 2)
	ld b,004h		;8167   ; 4 parejas de tiras
f46_tiras:		; 4 veces: 0x80 bytes de 0x81C1 y 0x80 de 0x8241 a la VRAM, uno tras otro
	push bc			;8169
	push hl			;816a
	ld de,081c1h		;816b   ; 0x80 bytes de 0x81C1 a la VRAM HL...
	ld bc,00080h		;816e
	ex de,hl			;8171
	call 0cc3ch		;8172   ; -> f04 ram_a_vram
	pop hl			;8175
	ld de,00080h		;8176   ; la VRAM 0x80 * 2 mas alla
	add hl,de			;8179
	push hl			;817a
	ld de,08241h		;817b   ; ...y 0x80 de 0x8241 a continuacion
	ld bc,00080h		;817e
	ex de,hl			;8181
	call 0cc3ch		;8182   ; -> f04 ram_a_vram
	pop hl			;8185
	ld de,00080h		;8186
	add hl,de			;8189
	pop bc			;818a   ; las 4 vueltas
	djnz f46_tiras		;818b
	ld hl,07640h		;818d   ; 8 franjas: 0xCC52 rellena con 0x00 y con 0xFF
	ld de,0043ch		;8190   ; D = 4: 8 bytes de 0x00; E = 0x3C: 0x78 bytes de 0xFF
	ld b,008h		;8193   ; 8 lineas
f46_franja:		; una franja de 0x00 (D*2 bytes) y otra de 0xFF (E*2 bytes); la siguiente, 8 mas estrecha
	push bc			;8195
	push hl			;8196
	ld a,d			;8197   ; C = D * 2 bytes de 0x00
	add a,a			;8198
	ld c,a			;8199
	ld b,000h		;819a
	xor a			;819c   ; de 0x00
	call 0cc52h		;819d   ; -> f04 rellena_vram
	pop hl			;81a0   ; la misma linea
	push hl			;81a1
	ld a,l			;81a2   ; la franja de 0xFF empieza D parejas mas alla
	add a,d			;81a3
	ld l,a			;81a4
	ld a,e			;81a5   ; C = E * 2 bytes de 0xFF, detras
	add a,a			;81a6
	ld c,a			;81a7
	ld b,000h		;81a8
	ld a,0ffh		;81aa   ; de 0xFF
	call 0cc52h		;81ac   ; -> f04 rellena_vram
	pop hl			;81af
	ld a,080h		;81b0   ; siguiente linea de la VRAM (HL += 0x80)
	call 04173h		;81b2   ; -> f05 suma_hl_a
	ld a,e			;81b5   ; la franja de 0xFF, 8 menos; la de 0x00, 8 mas
	sub 008h		;81b6
	ld e,a			;81b8
	ld a,d			;81b9
	add a,008h		;81ba
	ld d,a			;81bc
	pop bc			;81bd   ; las 8 lineas
	djnz f46_franja		;81be
	ret			;81c0

; ----------------------------------------------------------------------
; DATOS leido_81C1: lo nombran f46@816B (128 bytes)
;   0x81c1..0x8241  (128 bytes)
DATA_leido_81C1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0f0h,000h,000h,000h,0f0h,000h,000h,000h	; 81c1  ................
	defb 0f0h,000h,000h,000h,0f0h,000h,000h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h	; 81d1  ................
	defb 0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f0h	; 81e1  ................
	defb 0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 81f1  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h,0f0h	; 8201  ................
	defb 0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h	; 8211  ................
	defb 0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh	; 8221  ................
	defb 0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8231  ................

; ----------------------------------------------------------------------
; DATOS leido_8241: lo nombran f46@817B (447 bytes)
;   0x8241..0x8400  (447 bytes)
DATA_leido_8241:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8241  ................
	defb 000h,0f0h,000h,000h,000h,0f0h,000h,000h,000h,0f0h,000h,000h,000h,0f0h,000h,000h	; 8251  ................
	defb 000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h,000h,0f0h	; 8261  ................
	defb 000h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h,000h,0f0h,0f0h,0f0h	; 8271  ................
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; 8281  ................
	defb 0f0h,0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h,0f0h,0ffh,0f0h,0f0h	; 8291  ................
	defb 0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh,0f0h,0ffh	; 82a1  ................
	defb 0f0h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 82b1  ................
	defb 000h,021h,0c4h,0dbh,0cbh,086h,0cdh,06dh,0c8h,0ddh,0e1h,0c1h,0d1h,0f1h,0e1h,0b7h	; 82c1  .!.....m........
	defb 0c9h,078h,0bch,0c0h,079h,0bdh,0c9h,07ch,0feh,000h,020h,006h,07dh,0feh,000h,0cah	; 82d1  .x..y..|.. .}...
	defb 04eh,084h,07ch,0feh,0efh,020h,027h,07dh,0feh,003h,0dah,07eh,084h,0cah,083h,084h	; 82e1  N.|.. '}...~....
	defb 0feh,004h,0cah,088h,084h,0feh,00ah,0cah,009h,085h,0feh,00bh,0cah,09dh,084h,0feh	; 82f1  ................
	defb 00ch,0cah,065h,084h,0feh,00dh,0cah,075h,084h,0feh,00fh,0cah,054h,084h,0e5h,0cdh	; 8301  ..e....u....T...
	defb 000h,082h,0d1h,0d8h,0edh,053h,0fbh,09fh,07ch,0feh,0a4h,030h,004h,03eh,002h,018h	; 8311  .....S..|..0.>..
	defb 002h,03eh,01fh,032h,0c1h,09fh,022h,0f9h,09fh,021h,0c0h,09fh,0cbh,046h,0c4h,01ch	; 8321  .>.2.."..!...F..
	defb 08dh,021h,0c0h,09fh,0cbh,086h,0cbh,0a6h,02ah,0f9h,09fh,011h,0c2h,09fh,001h,012h	; 8331  .!......*.......
	defb 000h,0edh,0b0h,0ddh,021h,0c4h,09fh,021h,0c2h,09fh,07eh,0edh,05bh,0fbh,09fh,0cdh	; 8341  ....!..!..~.[...
	defb 030h,084h,028h,00ch,023h,07eh,021h,0d9h,09dh,0cdh,0d0h,083h,0ddh,023h,0ddh,023h	; 8351  0.(.#~!......#.#
	defb 0cdh,03bh,084h,028h,00ch,023h,07eh,021h,016h,09eh,0cdh,0d0h,083h,0ddh,023h,0ddh	; 8361  ...(.#~!......#.
	defb 023h,0cdh,03bh,084h,028h,00ch,023h,07eh,021h,053h,09eh,0cdh,0d0h,083h,0ddh,023h	; 8371  #...(.#~!S.....#
	defb 0ddh,023h,0cdh,03bh,084h,028h,00ch,023h,07eh,021h,090h,09eh,0cdh,0d0h,083h,0ddh	; 8381  .#...(.#~!......
	defb 023h,0ddh,023h,0cdh,03bh,084h,028h,00ch,023h,07eh,021h,0cdh,09eh,0cdh,0d0h,083h	; 8391  #.#...(.#~!.....
	defb 0ddh,023h,0ddh,023h,0cdh,03bh,084h,028h,00ch,023h,07eh,021h,00ah,09fh,0cdh,0d0h	; 83a1  .#.#...(.#~!....
	defb 083h,0ddh,023h,0ddh,023h,0cdh,03bh,084h,028h,00ch,023h,07eh,021h,047h,09fh,0cdh	; 83b1  ..#.#...(.#~!G..
	defb 0d0h,083h,0ddh,023h,0ddh,023h,0cdh,03bh,084h,0c8h,023h,07eh,021h,084h,09fh,046h	; 83c1  ...#.#....#~!..F
	defb 0b8h,0d8h,0cdh,021h,084h,0ebh,012h,01bh,021h,0c1h,09fh,07eh,012h,013h,013h,02ah	; 83d1  ...!....!..~...*
	defb 0f9h,09fh,0ddh,04eh,000h,0ddh,046h,001h,009h,0ebh,073h,023h,072h,023h,036h,001h	; 83e1  ...N..F...s#r#6.
	defb 023h,0ebh,001h,028h,000h,0cdh,019h,084h,0ebh,0edh,05bh,0fbh,09fh,073h,023h	; 83f1  #..(......[..s#
