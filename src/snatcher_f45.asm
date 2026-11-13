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


f45_entrada:		; HL = la palabra A de la tabla de 0x955B -> 0xBA18 (motor 0x6319)
	ld hl,0955bh		;9400
	call 0414dh		;9403
	ld (0ba18h),hl		;9406
	ret			;9409
f45_940A:		; motor 0x457F (con 0xDBBE bit 7)
	ld a,(0b5dah)		;940a
	and a			;940d
	ret z			;940e
	cp 002h		;940f
	jr z,L_9451		;9411
	ld a,(0b5ddh)		;9413
	and a			;9416
	jr z,L_9451		;9417
	ld a,(0db6ch)		;9419
	bit 0,a		;941c
	jp z,L_951C		;941e
	call 0c143h		;9421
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
	sub 031h		;9444
	jr c,L_944C		;9446
	cp 009h		;9448
	jr c,L_944E		;944a
L_944C:
	ld a,004h		;944c
L_944E:
	call f45_entrada		;944e
L_9451:
	ld bc,(0ba18h)		;9451
	ld a,b			;9455
	or c			;9456
	jr z,L_945D		;9457
	xor a			;9459
	ld (L_94A7+1),a		;945a
L_945D:
	ld hl,00000h		;945d
	ld (0ba18h),hl		;9460
	ld hl,(0b586h)		;9463
	ld de,(0b588h)		;9466
	ld a,h			;946a
	add a,d			;946b
	add a,a			;946c
	sub 018h		;946d
	inc a			;946f
	ld d,a			;9470
	ld a,l			;9471
	add a,e			;9472
	add a,a			;9473
	add a,a			;9474
	sub 018h		;9475
	inc a			;9477
	ld e,a			;9478
	ld a,(0ba14h)		;9479
	add a,c			;947c
	cp e			;947d
	jr nc,L_948F		;947e
	ld e,a			;9480
	ld a,(0b586h)		;9481
	add a,a			;9484
	add a,a			;9485
	ld c,a			;9486
	ld a,e			;9487
	cp c			;9488
	jr c,L_948F		;9489
	ld a,e			;948b
	ld (0ba14h),a		;948c
L_948F:
	ld a,(0ba15h)		;948f
	add a,b			;9492
	cp d			;9493
	jr nc,L_94A4		;9494
	ld d,a			;9496
	ld a,(0b587h)		;9497
	add a,a			;949a
	ld b,a			;949b
	ld a,d			;949c
	cp b			;949d
	jr c,L_94A4		;949e
	ld a,d			;94a0
	ld (0ba15h),a		;94a1
L_94A4:
	call L_956D		;94a4
L_94A7:
	ld a,000h		;94a7
	and a			;94a9
	ret nz			;94aa
	inc a			;94ab
	ld (L_94A7+1),a		;94ac
L_94AF:
	ld hl,0d200h		;94af
	ld de,0d201h		;94b2
	ld (hl),000h		;94b5
	ld bc,003ffh		;94b7
	ldir		;94ba
	ld hl,0d200h		;94bc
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
	ld de,(0ba14h)		;94f0
	ld hl,0952bh		;94f4
	ld b,018h		;94f7
L_94F9:
	push bc			;94f9
	push de			;94fa
	ld a,(hl)			;94fb
	add a,d			;94fc
	ld d,a			;94fd
	inc hl			;94fe
	ld a,(hl)			;94ff
	inc hl			;9500
	ld b,a			;9501
	ld c,001h		;9502
	push hl			;9504
	ld a,001h		;9505
	call 065b1h		;9507
	pop hl			;950a
	pop de			;950b
	inc e			;950c
	pop bc			;950d
	djnz L_94F9		;950e
	ld hl,0d200h		;9510
	ld de,07c00h		;9513
	ld bc,00400h		;9516
	jp 0cc3ch		;9519
L_951C:
	xor a			;951c
	ld (0b51eh),a		;951d
	ld (0b5ddh),a		;9520
	ld l,a			;9523
	ld h,a			;9524
	ld (0ba18h),hl		;9525
	jp L_94A7		;9528

; ----------------------------------------------------------------------
; DATOS leido_952B: lo nombran f45@94F4 (48 bytes)
;   0x952b..0x955b  (48 bytes)
DATA_leido_952B:
	defb 009h,006h,007h,00ah,005h,00eh,004h,010h,003h,012h,002h,014h,002h,014h,001h,016h	; 952b  ................
	defb 001h,016h,000h,018h,000h,018h,000h,018h,000h,018h,000h,018h,000h,018h,001h,016h	; 953b  ................
	defb 001h,016h,002h,014h,002h,014h,003h,012h,004h,010h,005h,00eh,007h,00ah,009h,006h	; 954b  ................

; ----------------------------------------------------------------------
; DATOS leido_955B: lo nombran f45@9400 (18 bytes)
;   0x955b..0x956d  (18 bytes)
DATA_leido_955B:
	defb 004h,0fch,004h,000h,004h,004h,000h,0fch,000h,000h,000h,004h,0fch,0fch,0fch,000h	; 955b  ................
	defb 0fch,004h	; 956b

; ======================================================================
; CODIGO 0x956d..0x9655  (232 bytes)
; ======================================================================


L_956D:
	ld a,(0ba14h)		;956d
	add a,006h		;9570
	ld (0ba16h),a		;9572
	ld a,(0ba15h)		;9575
	add a,006h		;9578
	ld (0ba17h),a		;957a
	ret			;957d
L_957E:
	ld hl,00c0ch		;957e
	ld de,00000h		;9581
	call L_95DD		;9584
	ld a,(09659h)		;9587
	and a			;958a
	ret z			;958b
	dec a			;958c
	jr z,L_95C3		;958d
	ld hl,00808h		;958f
	ld de,00202h		;9592
	call L_95DD		;9595
	ld a,(09659h)		;9598
	dec a			;959b
	jr z,L_95C3		;959c
	inc a			;959e
	ld hl,00c0ch		;959f
	ld de,00000h		;95a2
	jr z,L_95BC		;95a5
	ld hl,00202h		;95a7
	ld de,00505h		;95aa
	call L_95DD		;95ad
	ld a,(09659h)		;95b0
	and a			;95b3
	jr nz,L_95C3		;95b4
	ld hl,00808h		;95b6
	ld de,00202h		;95b9
L_95BC:
	ld (09655h),hl		;95bc
	ld (09657h),de		;95bf
L_95C3:
	ld iy,08e00h		;95c3
	ld b,00fh		;95c7
L_95C9:
	call L_95D4		;95c9
	jp nc,L_964A		;95cc
	add iy,de		;95cf
	djnz L_95C9		;95d1
	ret			;95d3
L_95D4:
	push bc			;95d4
	call L_95F6		;95d5
	pop bc			;95d8
	ld de,00020h		;95d9
	ret			;95dc
L_95DD:
	xor a			;95dd
	ld (09659h),a		;95de
	ld (09655h),hl		;95e1
	ld (09657h),de		;95e4
	ld iy,08e00h		;95e8
	ld b,00fh		;95ec
L_95EE:
	call L_95D4		;95ee
	add iy,de		;95f1
	djnz L_95EE		;95f3
	ret			;95f5
L_95F6:
	scf			;95f6
	bit 4,(iy+01dh)		;95f7
	ret z			;95fb
	ld a,(iy+002h)		;95fc
	add a,a			;95ff
	add a,a			;9600
	ld l,a			;9601
	ld a,(iy+001h)		;9602
	add a,a			;9605
	add a,a			;9606
	sub 008h		;9607
	ld h,a			;9609
	ld a,(iy+004h)		;960a
	add a,a			;960d
	add a,a			;960e
	ld e,a			;960f
	ld a,(iy+003h)		;9610
	add a,a			;9613
	add a,a			;9614
	ld d,a			;9615
	ld a,(09655h)		;9616
	add a,e			;9619
	ld c,a			;961a
	ld a,e			;961b
	add a,l			;961c
	ld l,a			;961d
	ld a,(0ba16h)		;961e
	ld b,a			;9621
	ld a,(09657h)		;9622
	add a,b			;9625
	ld b,a			;9626
	ld a,l			;9627
	sub b			;9628
	ld b,a			;9629
	ld a,c			;962a
	sub b			;962b
	ret c			;962c
	ld a,(09656h)		;962d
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
	ld a,h			;963e
	sub b			;963f
	ld b,a			;9640
	ld a,c			;9641
	sub b			;9642
	ret c			;9643
	ld hl,09659h		;9644
	inc (hl)			;9647
	and a			;9648
	ret			;9649
L_964A:
	ld a,001h		;964a
	ld e,(iy+013h)		;964c
	dec e			;964f
	ld d,0fdh		;9650
	jp 05446h		;9652

; ----------------------------------------------------------------------
; DATOS leido_9655: lo nombran f45@95BC, f45@95E1, f45@9616 (1 bytes)
;   0x9655..0x9656  (1 bytes)
DATA_leido_9655:
	defb 000h	; 9655

; ----------------------------------------------------------------------
; DATOS leido_9656: lo nombran f45@962D (1 bytes)
;   0x9656..0x9657  (1 bytes)
DATA_leido_9656:
	defb 000h	; 9656

; ----------------------------------------------------------------------
; DATOS leido_9657: lo nombran f45@95BF, f45@95E4, f45@9622 (1 bytes)
;   0x9657..0x9658  (1 bytes)
DATA_leido_9657:
	defb 000h	; 9657

; ----------------------------------------------------------------------
; DATOS leido_9658: lo nombran f45@9639 (1 bytes)
;   0x9658..0x9659  (1 bytes)
DATA_leido_9658:
	defb 000h	; 9658

; ----------------------------------------------------------------------
; DATOS leido_9659: lo nombran f45@9587, f45@9598, f45@95B0, f45@95DE y 1 mas
;   (423 bytes)
;   0x9659..0x9800  (423 bytes)
DATA_leido_9659:
	defb 000h,000h,044h,041h,043h,048h,049h,07fh,020h,004h,020h,092h,04dh,075h,06ch,074h	; 9659  ..DACHI. . .Mult
	defb 069h,02dh,054h,061h,073h,06bh,020h,043h,06fh,06eh,074h,072h,06fh,06ch,003h,020h	; 9669  i-Task Control.
	defb 088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,096h,020h,044h,069h,073h	; 9679  .T.ADACHI. . Dis
	defb 063h,020h,04fh,070h,065h,072h,061h,074h,069h,06eh,067h,020h,053h,079h,073h,074h	; 9689  c Operating Syst
	defb 065h,06dh,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h,07fh	; 9699  em. .T.ADACHI. .
	defb 020h,02dh,020h,094h,02dh,020h,052h,045h,041h,04ch,020h,054h,049h,04dh,045h,020h	; 96a9   - .- REAL TIME
	defb 053h,059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,004h,020h,093h,053h,068h,06fh	; 96b9  SYSTEM -. . .Sho
	defb 074h,020h,043h,06fh,06eh,074h,072h,06fh,06ch,020h,04dh,06fh,064h,075h,06ch,065h	; 96c9  t Control Module
	defb 003h,020h,087h,04dh,02eh,04fh,05ah,041h,057h,041h,07fh,020h,003h,020h,094h,048h	; 96d9  . .M.OZAWA. . .H
	defb 069h,074h,020h,044h,069h,072h,065h,063h,074h,069h,06fh,06eh,020h,04dh,06fh,064h	; 96e9  it Direction Mod
	defb 075h,06ch,065h,003h,020h,087h,048h,01eh,046h,055h,04bh,055h,049h,07fh,020h,006h	; 96f9  ule. .H.FUKUI. .
	defb 020h,091h,052h,065h,061h,06ch,020h,054h,069h,06dh,065h,020h,043h,06fh,06eh,074h	; 9709   .Real Time Cont
	defb 072h,06fh,06ch,003h,020h,088h,054h,02eh,041h,044h,041h,043h,048h,049h,07fh,020h	; 9719  rol. .T.ADACHI.
	defb 00ah,020h,08ch,04ah,055h,04eh,04bh,045h,052h,027h,053h,020h,045h,059h,045h,046h	; 9729  . .JUNKER'S EYEF
	defb 020h,08ah,050h,072h,06fh,067h,072h,061h,06dh,069h,06eh,067h,003h,020h,087h,048h	; 9739   .Programing. .H
	defb 02eh,046h,055h,04bh,055h,049h,03ah,020h,08ch,043h,06fh,06dh,06dh,061h,06eh,064h	; 9749  .FUKUI: .Command
	defb 02dh,073h,069h,064h,065h,003h,020h,088h,04eh,02eh,04dh,041h,054h,053h,055h,049h	; 9759  -side. .N.MATSUI
	defb 07fh,020h,07fh,020h,031h,020h,08fh,02dh,020h,04dh,053h,058h,020h,056h,045h,052h	; 9769  . . 1 .- MSX VER
	defb 053h,049h,04fh,04eh,020h,02dh,07ch,020h,09bh,043h,068h,069h,065h,066h,020h,045h	; 9779  SION -| .Chief E
	defb 064h,069h,074h,06fh,072h,020h,066h,06fh,072h,020h,050h,072h,06fh,067h,072h,061h	; 9789  ditor for Progra
	defb 06dh,069h,06eh,067h,003h,020h,087h,048h,02eh,046h,055h,04bh,055h,049h,07fh,020h	; 9799  ming. .H.FUKUI.
	defb 07fh,020h,031h,020h,092h,02dh,020h,044h,049h,053h,050h,04ch,041h,059h,020h,053h	; 97a9  . 1 .- DISPLAY S
	defb 059h,053h,054h,045h,04dh,020h,02dh,07fh,020h,008h,020h,08eh,044h,069h,073h,070h	; 97b9  YSTEM -. . .Disp
	defb 06ch,061h,079h,020h,04dh,06fh,064h,075h,06ch,065h,049h,020h,087h,043h,06fh,06eh	; 97c9  lay ModuleI .Con
	defb 076h,065h,072h,074h,003h,020h,092h,048h,02eh,046h,055h,04bh,055h,049h,02fh,04bh	; 97d9  vert. .H.FUKUI/K
	defb 02eh,054h,04fh,059h,04fh,048h,041h,052h,041h,031h,020h,08ah,050h,072h,06fh,067h	; 97e9  .TOYOHARA1 .Prog
	defb 072h,061h,06dh,069h,06eh,067h,003h	; 97f9
