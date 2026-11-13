; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f0C (se ejecuta en 0x9400)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09400


; ======================================================================
; CODIGO 0x9400..0x9404  (4 bytes)
; ======================================================================


f0C_entrada:		; jr 0x940B
	jr $+11		;9400
f0C_9402:		; jr 0x9412
	jr $+16		;9402

; ----------------------------------------------------------------------
; DATOS leido_9404: lo nombran f0C@9444, f0C@944C, f0C@94C6, f0C@95D4 y 1 mas
;   (1 bytes)
;   0x9404..0x9405  (1 bytes)
DATA_leido_9404:
	defb 000h	; 9404

; ----------------------------------------------------------------------
; DATOS leido_9405: lo nombran f0C@945A, f0C@9462, f0C@94CE, f0C@95D9 y 1 mas
;   (2 bytes)
;   0x9405..0x9407  (2 bytes)
DATA_leido_9405:
	defb 000h,000h	; 9405

; ----------------------------------------------------------------------
; DATOS leido_9407: lo nombran f0C@9412 (1 bytes)
;   0x9407..0x9408  (1 bytes)
DATA_leido_9407:
	defb 000h	; 9407

; ----------------------------------------------------------------------
; DATOS leido_9408: lo nombran f0C@9440, f0C@9450 (1 bytes)
;   0x9408..0x9409  (1 bytes)
DATA_leido_9408:
	defb 000h	; 9408

; ----------------------------------------------------------------------
; DATOS leido_9409: lo nombran f0C@9456, f0C@9466 (1 bytes)
;   0x9409..0x940a  (1 bytes)
DATA_leido_9409:
	defb 000h	; 9409

; ----------------------------------------------------------------------
; DATOS leido_940A: lo nombran f0C@9478, f0C@947C (1 bytes)
;   0x940a..0x940b  (1 bytes)
DATA_leido_940A:
	defb 000h	; 940a

; ======================================================================
; CODIGO 0x940b..0x94b4  (169 bytes)
; ======================================================================


L_940B:
	call L_943D		;940b
	call L_9506		;940e
	ret			;9411
L_9412:
	ld hl,09407h		;9412
	inc (hl)			;9415
	ld a,(hl)			;9416
	and 00fh		;9417
	ret nz			;9419
	ld a,(0b881h)		;941a
	bit 3,a		;941d
	ret z			;941f
	ld a,004h		;9420
	jp 06d99h		;9422
L_9425:
	in a,(008h)		;9425
	cpl			;9427
	bit 6,a		;9428
	ld a,005h		;942a
	ret nz			;942c
	xor a			;942d
	ld (0b51eh),a		;942e
	ld a,(0b5d9h)		;9431
	bit 7,a		;9434
	ld a,000h		;9436
	ret nz			;9438
	ld (0b5d9h),a		;9439
	ret			;943c
L_943D:
	ld bc,02c16h		;943d
	ld a,(09408h)		;9440
	ld d,a			;9443
	ld a,(09404h)		;9444
	call L_946A		;9447
	jr nc,L_9453		;944a
	ld (09404h),a		;944c
	ld a,d			;944f
	ld (09408h),a		;9450
L_9453:
	ld bc,01e0fh		;9453
	ld a,(09409h)		;9456
	ld d,a			;9459
	ld a,(09405h)		;945a
	call L_946A		;945d
	jr nc,L_9469		;9460
	ld (09405h),a		;9462
	ld a,d			;9465
	ld (09409h),a		;9466
L_9469:
	ret			;9469
L_946A:
	push af			;946a
	push bc			;946b
	call L_9478		;946c
	ld e,a			;946f
	pop bc			;9470
	pop af			;9471
	add a,e			;9472
	ld e,a			;9473
	add a,c			;9474
	cp b			;9475
	ld a,e			;9476
	ret			;9477
L_9478:
	ld a,(0940ah)		;9478
	inc a			;947b
	ld (0940ah),a		;947c
	and 00eh		;947f
	ld a,d			;9481
	ret nz			;9482
	push de			;9483
	call 04110h		;9484
	pop de			;9487
	and 007h		;9488
	sub 003h		;948a
	ld d,a			;948c
	ret nz			;948d
	ld a,0fch		;948e
	ld d,a			;9490
	ret			;9491
L_9492:
	ld a,(ix+000h)		;9492
	or a			;9495
	ret nz			;9496
	ld a,(0db15h)		;9497
	sub 031h		;949a
	cp 009h		;949c
	ret nc			;949e
	add a,a			;949f
	ld l,a			;94a0
	ld h,000h		;94a1
	ld de,094b4h		;94a3
	add hl,de			;94a6
	ld d,(hl)			;94a7
	inc hl			;94a8
	ld e,(hl)			;94a9
	call L_94C6		;94aa
	ret nc			;94ad
	call L_94D6		;94ae
	jp 07e01h		;94b1

; ----------------------------------------------------------------------
; DATOS leido_94B4: lo nombran f0C@94A3 (18 bytes)
;   0x94b4..0x94c6  (18 bytes)
DATA_leido_94B4:
	defb 00dh,02ah,027h,02ah,041h,02ah,00dh,019h,027h,019h,041h,019h,00dh,008h,027h,008h	; 94b4  .*'*A*..'.A...'.
	defb 041h,008h	; 94c4

; ======================================================================
; CODIGO 0x94c6..0x9501  (59 bytes)
; ======================================================================


L_94C6:
	ld a,(09404h)		;94c6
	add a,d			;94c9
	ld d,a			;94ca
	cp 050h		;94cb
	ret nc			;94cd
	ld a,(09405h)		;94ce
	add a,e			;94d1
	ld e,a			;94d2
	cp 034h		;94d3
	ret			;94d5
L_94D6:
	ld (ix+000h),001h		;94d6
	ld (ix+016h),000h		;94da
	ld (ix+007h),e		;94de
	ld (ix+009h),d		;94e1
	ld a,d			;94e4
	sub 00bh		;94e5
	ld (ix+013h),a		;94e7
	ld a,e			;94ea
	sub 006h		;94eb
	ld (ix+012h),a		;94ed
	ld ix,0ba1eh		;94f0
	ld (ix+014h),016h		;94f4
	ld (ix+015h),00dh		;94f8
	ld (ix+002h),008h		;94fc
	ret			;9500

; ----------------------------------------------------------------------
; DATOS suelto_9501: nadie lo lee ni lo apunta (5 bytes)
;   0x9501..0x9506  (5 bytes)
DATA_suelto_9501:
	defb 0ddh,036h,000h,000h,0c9h	; 9501

; ======================================================================
; CODIGO 0x9506..0x959c  (150 bytes)
; ======================================================================


L_9506:
	call L_9637		;9506
	jp c,L_954E		;9509
	ld a,(0db6ch)		;950c
	bit 0,a		;950f
	ld a,005h		;9511
	jr nz,L_9526		;9513
	ld a,000h		;9515
	ld (0b51eh),a		;9517
	ld a,(0b5d9h)		;951a
	bit 7,a		;951d
	ld a,000h		;951f
	jr nz,L_9526		;9521
	ld (0b5d9h),a		;9523
L_9526:
	ld hl,0ba00h		;9526
	cp (hl)			;9529
	ld e,a			;952a
	push af			;952b
	push de			;952c
	push hl			;952d
	call L_956B		;952e
	pop hl			;9531
	pop de			;9532
	pop af			;9533
	jr nz,L_953E		;9534
	call L_95F8		;9536
	jp z,L_954E		;9539
	jr L_9543		;953c
L_953E:
	call L_95F8		;953e
	jr z,L_954A		;9541
L_9543:
	xor a			;9543
	ld (0ba05h),a		;9544
	ld (0ba06h),a		;9547
L_954A:
	ld (hl),e			;954a
	call L_9565		;954b
L_954E:
	call L_9554		;954e
	jp L_96B0		;9551
L_9554:
	ld a,(0ba00h)		;9554
	and a			;9557
	ret z			;9558
	ld a,(093c4h)		;9559
	cp 007h		;955c
	ret nz			;955e
	ld a,001h		;955f
	ld (093c2h),a		;9561
	ret			;9564
L_9565:
	ld a,(0ba00h)		;9565
	and a			;9568
	jr z,L_9585		;9569
L_956B:
	ld hl,07a20h		;956b
	ld a,00dh		;956e
	ld bc,00040h		;9570
	call 0cc52h		;9573
	call L_95D4		;9576
	ld hl,0959ch		;9579
	ld de,07b08h		;957c
	ld bc,00010h		;957f
	jp 0cc3ch		;9582
L_9585:
	ld hl,07a00h		;9585
	ld a,008h		;9588
	ld bc,00080h		;958a
	call 0cc52h		;958d
	ld hl,095b4h		;9590
	ld de,07b00h		;9593
	ld bc,00020h		;9596
	jp 0cc3ch		;9599

; ----------------------------------------------------------------------
; DATOS leido_959C: lo nombran f0C@9579, f0C@95E1 (16 bytes)
;   0x959c..0x95ac  (16 bytes)
DATA_leido_959C:
	defb 016h,030h,080h,000h,016h,060h,080h,000h,03fh,030h,080h,000h,03fh,060h,080h,000h	; 959c  .0...`..?0..?`..

; ----------------------------------------------------------------------
; DATOS leido_95AC: lo nombran f0C@95DE (8 bytes)
;   0x95ac..0x95b4  (8 bytes)
DATA_leido_95AC:
	defb 016h,030h,016h,060h,03fh,030h,03fh,060h	; 95ac  .0.`?0?`

; ----------------------------------------------------------------------
; DATOS leido_95B4: lo nombran f0C@9590 (32 bytes)
;   0x95b4..0x95d4  (32 bytes)
DATA_leido_95B4:
	defb 000h,0c0h,018h,000h,000h,0e0h,01ch,000h,020h,0c0h,038h,000h,020h,0e0h,03ch,000h	; 95b4  ........ .8. .<.
	defb 040h,0c0h,058h,000h,040h,0e0h,05ch,000h,060h,0c0h,078h,000h,060h,0e0h,07ch,000h	; 95c4  @.X.@.\.`.x.`.|.

; ======================================================================
; CODIGO 0x95d4..0x96ab  (215 bytes)
; ======================================================================


L_95D4:
	ld a,(09404h)		;95d4
	add a,a			;95d7
	ld d,a			;95d8
	ld a,(09405h)		;95d9
	add a,a			;95dc
	ld e,a			;95dd
	ld hl,095ach		;95de
	ld bc,0959ch		;95e1
	ld a,004h		;95e4
L_95E6:
	ex af,af'			;95e6
	ld a,(hl)			;95e7
	add a,e			;95e8
	ld (bc),a			;95e9
	inc hl			;95ea
	inc bc			;95eb
	ld a,(hl)			;95ec
	add a,d			;95ed
	ld (bc),a			;95ee
	inc hl			;95ef
	inc bc			;95f0
	inc bc			;95f1
	inc bc			;95f2
	ex af,af'			;95f3
	dec a			;95f4
	jr nz,L_95E6		;95f5
	ret			;95f7
L_95F8:
	ld bc,(0ba05h)		;95f8
	ld a,b			;95fc
	or c			;95fd
	ret			;95fe
L_95FF:
	ld hl,0ba1eh		;95ff
	ld b,001h		;9602
	ld e,000h		;9604
L_9606:
	ld a,(hl)			;9606
	cp c			;9607
	jr z,L_9614		;9608
	and a			;960a
	ret z			;960b
	inc e			;960c
	ld a,018h		;960d
	call 04173h		;960f
	djnz L_9606		;9612
L_9614:
	scf			;9614
	ret			;9615
L_9616:
	nop			;9616
	ld a,(06a6ch)		;9617
	and a			;961a
	ret nz			;961b
	inc a			;961c
	ld (06a6ch),a		;961d
	ld a,000h		;9620
	push ix		;9622
	push hl			;9624
	add a,a			;9625
	ld hl,0d139h		;9626
	call 04173h		;9629
	ld a,(hl)			;962c
	inc hl			;962d
	ld h,(hl)			;962e
	ld l,a			;962f
	call 0c8b9h		;9630
	pop hl			;9633
	pop ix		;9634
	ret			;9636
L_9637:
	xor a			;9637
	ld (0d200h),a		;9638
	ld ix,0ba1eh		;963b
	ld b,003h		;963f
L_9641:
	push bc			;9641
	call L_9654		;9642
	pop bc			;9645
	ld de,00018h		;9646
	add ix,de		;9649
	djnz L_9641		;964b
	ld a,(0d200h)		;964d
	and a			;9650
	ret z			;9651
	scf			;9652
	ret			;9653
L_9654:
	ld a,(ix+000h)		;9654
	and a			;9657
	ret z			;9658
	ld a,001h		;9659
	ld (0d200h),a		;965b
	dec (ix+002h)		;965e
	ret nz			;9661
	dec (ix+005h)		;9662
	jr z,L_9691		;9665
	ld a,(ix+005h)		;9667
	cp 001h		;966a
	jr nz,L_9672		;966c
	ld (ix+016h),001h		;966e
L_9672:
	ld a,(ix+005h)		;9672
	ld de,096abh		;9675
	call 04178h		;9678
	ld a,(ix+001h)		;967b
	add a,a			;967e
	ld hl,07b01h		;967f
	call 04173h		;9682
	ld a,(de)			;9685
	ld bc,00001h		;9686
	call 0cc52h		;9689
	ld (ix+002h),001h		;968c
	ret			;9690
L_9691:
	ld a,(ix+001h)		;9691
	add a,a			;9694
	ld hl,07b00h		;9695
	call 04173h		;9698
	ld a,0e0h		;969b
	ld bc,00001h		;969d
	call 0cc52h		;96a0
	xor a			;96a3
	ld (ix+000h),a		;96a4
	ld (ix+016h),a		;96a7
	ret			;96aa

; ----------------------------------------------------------------------
; DATOS leido_96AB: lo nombran f0C@9675 (5 bytes)
;   0x96ab..0x96b0  (5 bytes)
DATA_leido_96AB:
	defb 000h,090h,08ch,088h,084h	; 96ab

; ======================================================================
; CODIGO 0x96b0..0x9781  (209 bytes)
; ======================================================================


L_96B0:
	ld a,(0ba00h)		;96b0
	and a			;96b3
	ret z			;96b4
	ld a,(0db15h)		;96b5
	sub 031h		;96b8
	cp 009h		;96ba
	ld c,a			;96bc
	jr c,L_96E0		;96bd
	ld a,(0db15h)		;96bf
	cp 04fh		;96c2
	ld c,005h		;96c4
	jr z,L_96E0		;96c6
	dec c			;96c8
	cp 049h		;96c9
	jr z,L_96E0		;96cb
	dec c			;96cd
	cp 055h		;96ce
	jr z,L_96E0		;96d0
	dec c			;96d2
	cp 04ch		;96d3
	jr z,L_96E0		;96d5
	dec c			;96d7
	cp 04bh		;96d8
	jr z,L_96E0		;96da
	dec c			;96dc
	cp 04ah		;96dd
	ret nz			;96df
L_96E0:
	inc c			;96e0
	call L_95FF		;96e1
	ret c			;96e4
	call L_9785		;96e5
	call 07e01h		;96e8
	ld b,e			;96eb
	ld a,c			;96ec
	add a,a			;96ed
	ld d,a			;96ee
	add a,a			;96ef
	add a,d			;96f0
	ld de,09792h		;96f1
	call 04178h		;96f4
	push hl			;96f7
	pop ix		;96f8
	exx			;96fa
	ld a,(09404h)		;96fb
	ld d,a			;96fe
	add a,a			;96ff
	ld b,a			;9700
	ld a,(09405h)		;9701
	ld e,a			;9704
	add a,a			;9705
	ld c,a			;9706
	exx			;9707
	ld (hl),c			;9708
	inc hl			;9709
	ld (hl),000h		;970a
	inc hl			;970c
	ld (hl),001h		;970d
	inc hl			;970f
	ld a,(de)			;9710
	exx			;9711
	add a,e			;9712
	exx			;9713
	ld (ix+012h),a		;9714
	inc de			;9717
	ld a,(de)			;9718
	exx			;9719
	add a,d			;971a
	exx			;971b
	ld (ix+013h),a		;971c
	inc de			;971f
	ld a,(de)			;9720
	ld (ix+014h),a		;9721
	inc de			;9724
	ld a,(de)			;9725
	ld (ix+015h),a		;9726
	inc de			;9729
	ld a,(de)			;972a
	exx			;972b
	add a,c			;972c
	exx			;972d
	ld (ix+007h),a		;972e
	ld (09781h),a		;9731
	add a,020h		;9734
	cp 080h		;9736
	jr nc,L_977C		;9738
	inc de			;973a
	ld a,(de)			;973b
	exx			;973c
	add a,b			;973d
	exx			;973e
	ld (ix+009h),a		;973f
	ld (09782h),a		;9742
	add a,000h		;9745
	cp 090h		;9747
	jr nc,L_977C		;9749
	ld (ix+005h),004h		;974b
	ld (ix+002h),001h		;974f
	ld (ix+001h),b		;9753
	ld a,b			;9756
	add a,a			;9757
	ld de,07b00h		;9758
	call 04178h		;975b
	ld hl,09781h		;975e
	ld bc,00004h		;9761
	call 0cc3ch		;9764
	ld a,(ix+001h)		;9767
	add a,a			;976a
	add a,a			;976b
	add a,a			;976c
	ld hl,07a00h		;976d
	call 04173h		;9770
	ld a,(09784h)		;9773
	ld bc,00010h		;9776
	jp 0cc52h		;9779
L_977C:
	ld (ix+000h),000h		;977c
	ret			;9780

; ----------------------------------------------------------------------
; DATOS leido_9781: lo nombran f0C@9731, f0C@975E (1 bytes)
;   0x9781..0x9782  (1 bytes)
DATA_leido_9781:
	defb 000h	; 9781

; ----------------------------------------------------------------------
; DATOS leido_9782: lo nombran f0C@9742 (2 bytes)
;   0x9782..0x9784  (2 bytes)
DATA_leido_9782:
	defb 000h,084h	; 9782

; ----------------------------------------------------------------------
; DATOS leido_9784: lo nombran f0C@9773 (1 bytes)
;   0x9784..0x9785  (1 bytes)
DATA_leido_9784:
	defb 00ah	; 9784

; ======================================================================
; CODIGO 0x9785..0x9798  (19 bytes)
; ======================================================================


L_9785:
	ld a,(093c4h)		;9785
	sub 007h		;9788
	cp 003h		;978a
	ret nc			;978c
	ld a,(0b5a2h)		;978d
	add a,001h		;9790
	daa			;9792
	ret z			;9793
	ld (0b5a2h),a		;9794
	ret			;9797

; ----------------------------------------------------------------------
; DATOS resto_9798: nadie lo lee; 103 de 104 bytes son copia de f05+3EE8,
;   f3B+49CF (lo que habia en la memoria)
;   0x9798..0x9800  (104 bytes)
DATA_resto_9798:
	defb 02ah,000h,012h,01eh,054h,018h,02ah,022h,012h,014h,054h,048h,02ah,03ah,012h,01eh	; 9798  *...T.*"..TH*:..
	defb 054h,078h,016h,000h,010h,01eh,02ch,018h,016h,022h,010h,014h,02ch,048h,016h,03ah	; 97a8  Tx....,.."..,H.:
	defb 010h,01eh,02ch,078h,000h,000h,012h,01eh,004h,018h,000h,022h,012h,014h,004h,048h	; 97b8  ..,x......."...H
	defb 000h,03ah,012h,01eh,004h,078h,000h,0ffh,033h,0feh,009h,0fch,067h,0ffh,011h,0fch	; 97c8  .:...x..3...g...
	defb 009h,0fch,019h,0fch,031h,0fch,063h,08eh,011h,0efh,065h,06bh,039h,0ceh,066h,011h	; 97d8  ....1.c...ek9.f.
	defb 07dh,0efh,054h,06bh,055h,0ceh,013h,05bh,031h,0fch,009h,0fch,067h,0ffh,011h,0fch	; 97e8  }.TkU..[1...g...
	defb 009h,0fch,019h,0fch,031h,0fch,063h,08eh	; 97f8  ....1.c.
