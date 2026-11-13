; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f07 (se ejecuta en 0x9000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9131  (305 bytes)
; ======================================================================


L_9000:
	ld a,(093c4h)		;9000
	ld b,a			;9003
	djnz L_9027		;9004
	ld hl,0945fh		;9006
	ld (093c6h),hl		;9009
	ld hl,00000h		;900c
	ld (093bch),hl		;900f
	ld (093beh),hl		;9012
	ld (093cbh),hl		;9015
	ld (093cdh),hl		;9018
	ld de,01082h		;901b
	call 053a9h		;901e
	ld (093cah),a		;9021
	jp L_9255		;9024
L_9027:
	djnz L_9046		;9027
	ld hl,0940dh		;9029
	call 0c88ch		;902c
	ld de,0942fh		;902f
	call L_92A1		;9032
	ld de,0942fh		;9035
	call L_92A6		;9038
	call L_92D4		;903b
	ld a,020h		;903e
	ld (093c8h),a		;9040
	jp L_9255		;9043
L_9046:
	djnz L_904B		;9046
	jp L_925A		;9048
L_904B:
	djnz L_9055		;904b
	ld a,040h		;904d
	ld (093c8h),a		;904f
	jp L_9255		;9052
L_9055:
	djnz L_9075		;9055
	ld hl,094b5h		;9057
	call 0c88ch		;905a
	ld de,09435h		;905d
	call L_92A1		;9060
	ld de,09435h		;9063
	call L_92A6		;9066
	xor a			;9069
	ld (0b5a2h),a		;906a
	ld a,008h		;906d
	ld (093c8h),a		;906f
	jp L_9255		;9072
L_9075:
	djnz L_907A		;9075
	jp L_925A		;9077
L_907A:
	dec b			;907a
	jp nz,L_9135		;907b
	ld a,(093cbh)		;907e
	cp 030h		;9081
	jp z,L_924C		;9083
	and a			;9086
	jr z,L_9099		;9087
	cp 006h		;9089
	jr z,L_9099		;908b
	cp 012h		;908d
	jr z,L_9099		;908f
	cp 018h		;9091
	jr z,L_9099		;9093
	cp 024h		;9095
	jr nz,L_90AC		;9097
L_9099:
	ld (093cdh),a		;9099
	ld b,a			;909c
	ld a,r		;909d
	and 007h		;909f
	cp 005h		;90a1
	jr c,L_90A7		;90a3
	sub 003h		;90a5
L_90A7:
	add a,b			;90a7
	daa			;90a8
	ld (093cdh),a		;90a9
L_90AC:
	ld de,09441h		;90ac
	ld a,(093cah)		;90af
	call 04144h		;90b2
	ld hl,(093c6h)		;90b5
	ld c,(hl)			;90b8
	inc hl			;90b9
	ld (093c6h),hl		;90ba
	ld a,e			;90bd
	add a,010h		;90be
	ld e,a			;90c0
	ld a,(093cah)		;90c1
	ld hl,09131h		;90c4
	call 04173h		;90c7
	ld a,(hl)			;90ca
	ld b,a			;90cb
	ld a,r		;90cc
	rra			;90ce
	rra			;90cf
	and b			;90d0
	ld b,a			;90d1
	ld a,e			;90d2
	sub b			;90d3
	jr z,L_90D8		;90d4
	jr nc,L_90D9		;90d6
L_90D8:
	ld a,e			;90d8
L_90D9:
	rra			;90d9
	and 07fh		;90da
	ld (093c8h),a		;90dc
	ld a,027h		;90df
	ld b,a			;90e1
	ld a,(093cbh)		;90e2
	ld hl,093cdh		;90e5
	cp (hl)			;90e8
	jr z,L_90F4		;90e9
	ld hl,093ceh		;90eb
	inc (hl)			;90ee
	call L_92EB		;90ef
	jr L_90F5		;90f2
L_90F4:
	dec b			;90f4
L_90F5:
	add a,001h		;90f5
	daa			;90f7
	ld (093cbh),a		;90f8
L_90FB:
	push bc			;90fb
	call L_9123		;90fc
	call L_9118		;90ff
	ld h,c			;9102
	pop bc			;9103
	jr c,L_9110		;9104
	ld a,h			;9106
	cp 00ah		;9107
	jr c,L_910D		;9109
	ld a,001h		;910b
L_910D:
	ld c,a			;910d
	jr L_90FB		;910e
L_9110:
	ex de,hl			;9110
	ld a,b			;9111
	call 061a4h		;9112
	jp L_9255		;9115
L_9118:
	push bc			;9118
	push de			;9119
	ex de,hl			;911a
	ld a,025h		;911b
	call 061a4h		;911d
	pop de			;9120
	pop bc			;9121
	ret			;9122
L_9123:
	ld a,r		;9123
	rra			;9125
	rra			;9126
	and 001h		;9127
	add a,c			;9129
	ld c,a			;912a
	ld de,09449h		;912b
	jp 04144h		;912e

; ----------------------------------------------------------------------
; DATOS sin identificar  0x9131..0x9135  (4 bytes)
DATA_9131:
	defb 003h,007h,00bh,00fh	; 9131

; ======================================================================
; CODIGO 0x9135..0x93bc  (647 bytes)
; ======================================================================


L_9135:
	djnz L_9141		;9135
	ld hl,093c8h		;9137
	dec (hl)			;913a
	ret nz			;913b
	ld hl,093c4h		;913c
	dec (hl)			;913f
	ret			;9140
L_9141:
	djnz L_9146		;9141
	jp L_925A		;9143
L_9146:
	djnz L_915C		;9146
	ld de,0943bh		;9148
	call L_92A1		;914b
	ld de,0943bh		;914e
	call L_92A6		;9151
	ld a,020h		;9154
	ld (093c8h),a		;9156
	jp L_9255		;9159
L_915C:
	djnz L_9161		;915c
	jp L_925A		;915e
L_9161:
	djnz L_9173		;9161
	ld hl,093efh		;9163
	ld a,006h		;9166
	call 0cf9dh		;9168
	ld a,008h		;916b
	ld (093c8h),a		;916d
	jp L_9255		;9170
L_9173:
	djnz L_9178		;9173
	jp L_925A		;9175
L_9178:
	djnz L_9190		;9178
	ld hl,09b4bh		;917a
	call 0c88ch		;917d
	ld hl,093cfh		;9180
	ld a,005h		;9183
	call 0cf9dh		;9185
	ld a,008h		;9188
	ld (093c8h),a		;918a
	jp L_9255		;918d
L_9190:
	djnz L_9195		;9190
	jp L_925A		;9192
L_9195:
	djnz L_91BB		;9195
	call L_9262		;9197
	ld hl,093d9h		;919a
	call L_928C		;919d
	inc hl			;91a0
	inc hl			;91a1
	call L_928C		;91a2
	ld hl,09b4bh		;91a5
	call 0c88ch		;91a8
	ld hl,093d7h		;91ab
	ld a,005h		;91ae
	call 0cf9dh		;91b0
	ld a,008h		;91b3
	ld (093c8h),a		;91b5
	jp L_9255		;91b8
L_91BB:
	djnz L_91C0		;91bb
	jp L_925A		;91bd
L_91C0:
	djnz L_91E6		;91c0
	call L_926A		;91c2
	ld hl,093e1h		;91c5
	call L_928C		;91c8
	inc hl			;91cb
	inc hl			;91cc
	call L_928C		;91cd
	ld hl,09b4bh		;91d0
	call 0c88ch		;91d3
	ld hl,093dfh		;91d6
	ld a,005h		;91d9
	call 0cf9dh		;91db
	ld a,008h		;91de
	ld (093c8h),a		;91e0
	jp L_9255		;91e3
L_91E6:
	djnz L_91EB		;91e6
	jp L_925A		;91e8
L_91EB:
	djnz L_9211		;91eb
	call L_9272		;91ed
	ld hl,093e9h		;91f0
	call L_928C		;91f3
	inc hl			;91f6
	inc hl			;91f7
	call L_928C		;91f8
	ld hl,09b4bh		;91fb
	call 0c88ch		;91fe
	ld hl,093e7h		;9201
	ld a,005h		;9204
	call 0cf9dh		;9206
	ld a,020h		;9209
	ld (093c8h),a		;920b
	jp L_9255		;920e
L_9211:
	djnz L_9216		;9211
	jp L_925A		;9213
L_9216:
	djnz L_923B		;9216
	call L_92FB		;9218
	call L_9304		;921b
	call L_9320		;921e
	call L_9344		;9221
	call L_9372		;9224
	call L_9399		;9227
	call L_93A2		;922a
	xor a			;922d
	ld (093c4h),a		;922e
	ld (0ba00h),a		;9231
	inc a			;9234
	ld (0db1dh),a		;9235
	jp 069e5h		;9238
L_923B:
	xor a			;923b
	ld (0db1dh),a		;923c
	ld ix,0b600h		;923f
	call 07869h		;9243
	call 06973h		;9246
	jp L_9255		;9249
L_924C:
	ld hl,093c8h		;924c
	ld (hl),080h		;924f
	ld hl,093c4h		;9251
	inc (hl)			;9254
L_9255:
	ld hl,093c4h		;9255
	inc (hl)			;9258
	ret			;9259
L_925A:
	ld hl,093c8h		;925a
	dec (hl)			;925d
	ret nz			;925e
	jp L_9255		;925f
L_9262:
	ld hl,093d9h		;9262
	ld a,(0b5a2h)		;9265
	jr L_9278		;9268
L_926A:
	ld hl,093e1h		;926a
	ld a,(093bch)		;926d
	jr L_9278		;9270
L_9272:
	ld hl,093e9h		;9272
	ld a,(093bdh)		;9275
L_9278:
	ld c,a			;9278
	and 0f0h		;9279
	rra			;927b
	rra			;927c
	rra			;927d
	rra			;927e
	ld (hl),a			;927f
	inc hl			;9280
	ld (hl),000h		;9281
	inc hl			;9283
	ld a,c			;9284
	and 00fh		;9285
	ld (hl),a			;9287
	inc hl			;9288
	ld (hl),000h		;9289
	ret			;928b
L_928C:
	ld a,(hl)			;928c
	inc hl			;928d
	ld b,(hl)			;928e
	ld c,a			;928f
	cp 00ah		;9290
	jr nz,L_9297		;9292
	ld bc,0fdf1h		;9294
L_9297:
	ex de,hl			;9297
	ld hl,0824fh		;9298
	add hl,bc			;929b
	ex de,hl			;929c
	ld (hl),d			;929d
	dec hl			;929e
	ld (hl),e			;929f
	ret			;92a0
L_92A1:
	ld hl,00281h		;92a1
	jr L_92A9		;92a4
L_92A6:
	ld hl,00295h		;92a6
L_92A9:
	push de			;92a9
	push hl			;92aa
	call L_92C3		;92ab
	pop hl			;92ae
	ld de,00020h		;92af
	add hl,de			;92b2
	pop de			;92b3
	inc de			;92b4
	inc de			;92b5
	push de			;92b6
	push hl			;92b7
	call L_92C3		;92b8
	pop hl			;92bb
	ld de,00020h		;92bc
	add hl,de			;92bf
	pop de			;92c0
	inc de			;92c1
	inc de			;92c2
L_92C3:
	ld b,002h		;92c3
L_92C5:
	push bc			;92c5
	push de			;92c6
	push hl			;92c7
	ld a,(de)			;92c8
	call 04255h		;92c9
	pop hl			;92cc
	inc hl			;92cd
	pop de			;92ce
	inc de			;92cf
	pop bc			;92d0
	djnz L_92C5		;92d1
	ret			;92d3
L_92D4:
	ld b,00dh		;92d4
L_92D6:
	push bc			;92d6
	ld a,b			;92d7
	ld hl,0947eh		;92d8
	call L_95A0		;92db
	pop bc			;92de
	push bc			;92df
	ld a,b			;92e0
	ld hl,094b6h		;92e1
	call L_95A0		;92e4
	pop bc			;92e7
	djnz L_92D6		;92e8
	ret			;92ea
L_92EB:
	push af			;92eb
	push de			;92ec
	push bc			;92ed
	ld a,(093ceh)		;92ee
	ld hl,09627h		;92f1
	call L_95A0		;92f4
	pop bc			;92f7
	pop de			;92f8
	pop af			;92f9
	ret			;92fa
L_92FB:
	ld a,(093cah)		;92fb
	ld de,01004h		;92fe
	jp 05446h		;9301
L_9304:
	ld a,(093beh)		;9304
	ld c,a			;9307
	ld a,019h		;9308
	sub c			;930a
	ld c,a			;930b
	and a			;930c
	ld (093c3h),a		;930d
	push af			;9310
	ld a,001h		;9311
	ld de,001cbh		;9313
	call z,05446h		;9316
	pop af			;9319
	ld de,01011h		;931a
	jp 05446h		;931d
L_9320:
	ld a,(093c3h)		;9320
	ld c,000h		;9323
	and a			;9325
	jr z,L_933D		;9326
	inc c			;9328
	cp 003h		;9329
	jr c,L_933D		;932b
	inc c			;932d
	cp 008h		;932e
	jr c,L_933D		;9330
	inc c			;9332
	cp 015h		;9333
	jr c,L_933D		;9335
	inc c			;9337
	cp 019h		;9338
	jr c,L_933D		;933a
	inc c			;933c
L_933D:
	ld a,c			;933d
	ld de,01012h		;933e
	jp 05446h		;9341
L_9344:
	ld a,(093bch)		;9344
	ld c,a			;9347
	ld a,(0b5a2h)		;9348
	sub c			;934b
	daa			;934c
	ld (093c1h),a		;934d
	and a			;9350
	ld c,000h		;9351
	jr z,L_9360		;9353
	inc c			;9355
	cp 006h		;9356
	jr c,L_9360		;9358
	inc c			;935a
	cp 011h		;935b
	jr c,L_9360		;935d
	inc c			;935f
L_9360:
	ld a,c			;9360
	push af			;9361
	ld de,01003h		;9362
	call 05446h		;9365
	pop af			;9368
	and a			;9369
	ret nz			;936a
	inc a			;936b
	ld de,00201h		;936c
	jp 05446h		;936f
L_9372:
	ld a,(093bfh)		;9372
	cp 004h		;9375
	ld c,005h		;9377
	jr nc,L_9392		;9379
	dec c			;937b
	cp 003h		;937c
	jr z,L_9392		;937e
	dec c			;9380
	cp 002h		;9381
	jr z,L_9392		;9383
	dec c			;9385
	cp 001h		;9386
	jr z,L_9392		;9388
	dec c			;938a
	ld a,(093c1h)		;938b
	and a			;938e
	jr nz,L_9392		;938f
	dec c			;9391
L_9392:
	ld a,c			;9392
	ld de,01002h		;9393
	jp 05446h		;9396
L_9399:
	ld a,(093c2h)		;9399
	ld de,001cch		;939c
	jp 05446h		;939f
L_93A2:
	ld a,(093c3h)		;93a2
	cp 019h		;93a5
	ret nz			;93a7
	ld a,(093bfh)		;93a8
	cp 005h		;93ab
	ret nz			;93ad
	ld a,(093c1h)		;93ae
	cp 005h		;93b1
	ret nz			;93b3
	ld a,001h		;93b4
	ld de,0020ch		;93b6
	jp 05446h		;93b9

; ----------------------------------------------------------------------
; DATOS sin identificar  0x93bc..0x94ee  (306 bytes)
DATA_93BC:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93bc  ................
	defb 000h,000h,000h,0f0h,018h,051h,082h,054h,082h,0ffh,0ffh,0f0h,030h,040h,081h,040h	; 93cc  .....Q.T....0@.@
	defb 081h,0ffh,0ffh,0f0h,048h,051h,082h,054h,082h,0ffh,0ffh,0f0h,060h,040h,081h,040h	; 93dc  ....HQ.T....`@.@
	defb 081h,0ffh,0ffh,0c0h,000h,071h,082h,085h,082h,093h,082h,095h,082h,08ch,082h,094h	; 93ec  .....q..........
	defb 082h,093h,082h,0feh,0ffh,0b8h,018h,05eh,083h,05bh,081h,051h,083h,062h,083h,067h	; 93fc  .......^.[.Q.b.g
	defb 083h,094h,090h,0feh,0ffh,0b8h,030h,0adh,094h,0cbh,08eh,094h,090h,0feh,0ffh,0b8h	; 940c  ......0.........
	defb 048h,0bdh,096h,086h,092h,094h,090h,0feh,0ffh,0b8h,060h,0ebh,08ch,0cbh,08eh,094h	; 941c  H.........`.....
	defb 090h,0ffh,0ffh,0c1h,0c1h,0c4h,0c5h,0cah,0cbh,0c2h,0c2h,0c6h,0c7h,0cch,0cdh,0c3h	; 942c  ................
	defb 0c3h,0c8h,0c9h,0ceh,0cfh,030h,000h,014h,002h,00ch,004h,008h,006h,049h,094h,0c2h	; 943c  .....0.......I..
	defb 0fdh,0c3h,0fdh,0c4h,0fdh,0c5h,0fdh,0c6h,0fdh,0c7h,0fdh,0c8h,0fdh,0c9h,0fdh,0cah	; 944c  ................
	defb 0fdh,0c6h,0fdh,004h,002h,007h,004h,007h,006h,001h,008h,009h,003h,005h,008h,002h	; 945c  ................
	defb 004h,003h,009h,004h,005h,008h,002h,006h,004h,005h,001h,003h,009h,007h,004h,002h	; 946c  ................
	defb 006h,008h,000h,000h,000h,000h,081h,002h,097h,096h,061h,002h,08fh,096h,041h,002h	; 947c  ..........a...A.
	defb 08fh,096h,021h,002h,08fh,096h,001h,002h,08fh,096h,0e1h,001h,08fh,096h,0c1h,001h	; 948c  ..!.............
	defb 08fh,096h,0a1h,001h,08fh,096h,081h,001h,08fh,096h,061h,001h,08fh,096h,041h,001h	; 949c  ..........a...A.
	defb 08fh,096h,021h,001h,08fh,096h,001h,001h,08fh,096h,000h,000h,000h,000h,095h,002h	; 94ac  ..!.............
	defb 097h,096h,075h,002h,08fh,096h,055h,002h,08fh,096h,035h,002h,08fh,096h,015h,002h	; 94bc  ..u...U...5.....
	defb 08fh,096h,0f5h,001h,08fh,096h,0d5h,001h,08fh,096h,0b5h,001h,08fh,096h,095h,001h	; 94cc  ................
	defb 08fh,096h,075h,001h,08fh,096h,055h,001h,08fh,096h,035h,001h,08fh,096h,015h,001h	; 94dc  ..u...U...5.....
	defb 08fh,096h	; 94ec

; ======================================================================
; CODIGO 0x94ee..0x95bf  (209 bytes)
; ======================================================================


L_94EE:
	ld ix,0ba1eh		;94ee
	ld b,003h		;94f2
L_94F4:
	ld a,(ix+016h)		;94f4
	and a			;94f7
	call nz,L_9503		;94f8
	ld de,00018h		;94fb
	add ix,de		;94fe
	djnz L_94F4		;9500
	ret			;9502
L_9503:
	ld iy,08e00h		;9503
	ld c,00fh		;9507
L_9509:
	push bc			;9509
	bit 4,(iy+01dh)		;950a
	call nz,L_951B		;950e
	ld de,00020h		;9511
	add iy,de		;9514
	pop bc			;9516
	dec c			;9517
	jr nz,L_9509		;9518
	ret			;951a
L_951B:
	bit 3,(iy+01dh)		;951b
	ret nz			;951f
	ld a,(iy+002h)		;9520
	inc a			;9523
	add a,a			;9524
	add a,a			;9525
	ld l,a			;9526
	ld a,(iy+001h)		;9527
	add a,a			;952a
	add a,a			;952b
	ld h,a			;952c
	ld a,(iy+004h)		;952d
	dec a			;9530
	dec a			;9531
	add a,a			;9532
	add a,a			;9533
	ld e,a			;9534
	ld a,(iy+003h)		;9535
	add a,a			;9538
	add a,a			;9539
	ld d,a			;953a
	ld a,e			;953b
	add a,(ix+014h)		;953c
	ld c,a			;953f
	ld a,e			;9540
	add a,l			;9541
	sub (ix+012h)		;9542
	ld b,a			;9545
	ld a,c			;9546
	sub b			;9547
	ret c			;9548
	ld a,d			;9549
	add a,(ix+015h)		;954a
	ld c,a			;954d
	ld a,d			;954e
	add a,h			;954f
	sub (ix+013h)		;9550
	ld b,a			;9553
	ld a,c			;9554
	sub b			;9555
	ret c			;9556
	set 3,(iy+01dh)		;9557
	ld (iy+00dh),001h		;955b
	ld hl,093bch		;955f
	ld de,093beh		;9562
	exx			;9565
	ld hl,09939h		;9566
	exx			;9569
	ld c,000h		;956a
	ld a,(iy+007h)		;956c
	cp 005h		;956f
	jr z,L_957B		;9571
	inc hl			;9573
	inc de			;9574
	inc c			;9575
	exx			;9576
	ld hl,09bfah		;9577
	exx			;957a
L_957B:
	push hl			;957b
	push de			;957c
	push bc			;957d
	push ix		;957e
	push iy		;9580
	exx			;9582
	push hl			;9583
	exx			;9584
	pop hl			;9585
	call 0c88ch		;9586
	pop iy		;9589
	pop ix		;958b
	pop bc			;958d
	pop de			;958e
	pop hl			;958f
	ld a,001h		;9590
	add a,(hl)			;9592
	daa			;9593
	ld (hl),a			;9594
	ex de,hl			;9595
	inc (hl)			;9596
	ex de,hl			;9597
	dec c			;9598
	ret z			;9599
	ld hl,095bfh		;959a
	ld a,(093beh)		;959d
L_95A0:
	add a,a			;95a0
	add a,a			;95a1
	call 04173h		;95a2
	ld c,(hl)			;95a5
	inc hl			;95a6
	ld b,(hl)			;95a7
	inc hl			;95a8
	ld e,(hl)			;95a9
	inc hl			;95aa
	ld d,(hl)			;95ab
	push bc			;95ac
	pop hl			;95ad
	ld b,002h		;95ae
L_95B0:
	push bc			;95b0
	push de			;95b1
	push hl			;95b2
	ld a,(de)			;95b3
	call 04255h		;95b4
	pop hl			;95b7
	inc hl			;95b8
	pop de			;95b9
	inc de			;95ba
	pop bc			;95bb
	djnz L_95B0		;95bc
	ret			;95be

; ----------------------------------------------------------------------
; DATOS sin identificar  0x95bf..0x9800  (577 bytes)
DATA_95BF:
	defb 095h,002h,097h,096h,095h,002h,095h,096h,075h,002h,091h,096h,075h,002h,093h,096h	; 95bf  ........u...u...
	defb 055h,002h,091h,096h,055h,002h,093h,096h,035h,002h,091h,096h,035h,002h,093h,096h	; 95cf  U...U...5...5...
	defb 015h,002h,091h,096h,015h,002h,093h,096h,0f5h,001h,091h,096h,0f5h,001h,093h,096h	; 95df  ................
	defb 0d5h,001h,091h,096h,0d5h,001h,093h,096h,0b5h,001h,091h,096h,0b5h,001h,093h,096h	; 95ef  ................
	defb 095h,001h,091h,096h,095h,001h,093h,096h,075h,001h,091h,096h,075h,001h,093h,096h	; 95ff  ........u...u...
	defb 055h,001h,091h,096h,055h,001h,093h,096h,035h,001h,091h,096h,035h,001h,093h,096h	; 960f  U...U...5...5...
	defb 015h,001h,091h,096h,015h,001h,093h,096h,081h,002h,097h,096h,081h,002h,09dh,096h	; 961f  ................
	defb 061h,002h,099h,096h,061h,002h,09bh,096h,041h,002h,099h,096h,041h,002h,09bh,096h	; 962f  a...a...A...A...
	defb 021h,002h,099h,096h,021h,002h,09bh,096h,001h,002h,099h,096h,001h,002h,09bh,096h	; 963f  !...!...........
	defb 0e1h,001h,099h,096h,0e1h,001h,09bh,096h,0c1h,001h,099h,096h,0c1h,001h,09bh,096h	; 964f  ................
	defb 0a1h,001h,099h,096h,0a1h,001h,09bh,096h,081h,001h,099h,096h,081h,001h,09bh,096h	; 965f  ................
	defb 061h,001h,099h,096h,061h,001h,09bh,096h,041h,001h,099h,096h,041h,001h,09bh,096h	; 966f  a...a...A...A...
	defb 021h,001h,099h,096h,021h,001h,09bh,096h,001h,001h,099h,096h,001h,001h,09bh,096h	; 967f  !...!...........
	defb 0b7h,0b8h,0b9h,0bah,0bbh,0bch,0bdh,0beh,0bfh,0c0h,0d0h,0d1h,0d2h,0d3h,0d4h,0d5h	; 968f  ................
	defb 000h,013h,0ffh,00fh,0ffh,09dh,08eh,0a8h,095h,025h,0ffh,045h,0ffh,09dh,08eh,0a8h	; 969f  .........%.E....
	defb 095h,005h,0ffh,0a9h,08ch,0b9h,082h,0e9h,082h,005h,0ffh,069h,082h,074h,082h,06dh	; 96af  ...........i.t.m
	defb 082h,06ah,082h,064h,082h,071h,082h,0d8h,08fh,065h,0ffh,087h,000h,006h,0ffh,075h	; 96bf  .j.d.q...e.....u
	defb 0ffh,0c8h,03eh,020h,0ffh,075h,0ffh,018h,03fh,010h,0ffh,037h,0ffh,096h,0fdh,01bh	; 96cf  ..> .u..?..7....
	defb 000h,025h,0ffh,09dh,08eh,0bfh,082h,0e0h,08bh,006h,0ffh,075h,0ffh,050h,03fh,020h	; 96df  .%.........u.P?
	defb 0ffh,075h,0ffh,08eh,03fh,010h,0ffh,025h,0ffh,009h,0ffh,050h,0ffh,035h,001h,021h	; 96ef  .u..?..%...P.5.!
	defb 0ffh,066h,089h,09ch,091h,081h,083h,082h,083h,08ah,083h,07ch,081h,005h,0ffh,009h	; 96ff  .f.........|....
	defb 0ffh,050h,0ffh,035h,001h,021h,0ffh,09bh,08eh,040h,089h,065h,0ffh,0f3h,000h,008h	; 970f  .P.5.!...@.e....
	defb 0ffh,075h,0ffh,0f2h,04fh,020h,0ffh,075h,0ffh,020h,050h,012h,0ffh,037h,0ffh,08fh	; 971f  .u..O .u. P..7..
	defb 0fdh,01bh,000h,013h,0ffh,009h,0ffh,050h,0ffh,026h,001h,021h,0ffh,0d4h,090h,0cch	; 972f  .......P.&.!....
	defb 082h,04ch,08dh,0eah,08fh,065h,0ffh,0e7h,000h,075h,0ffh,0f2h,04fh,037h,0ffh,08fh	; 973f  .L...e...u..O7..
	defb 0fdh,01bh,000h,013h,0ffh,00fh,0ffh,013h,0ffh,009h,0ffh,050h,0ffh,036h,001h,069h	; 974f  ...........P.6.i
	defb 0ffh,050h,0ffh,033h,001h,021h,0ffh,081h,083h,082h,083h,069h,081h,086h,08eh,0d8h	; 975f  .P.3.!.....i....
	defb 090h,0eah,082h,06ah,081h,065h,0ffh,09fh,000h,008h,0ffh,000h,000h,075h,0ffh,064h	; 976f  ...j.e.......u.d
	defb 053h,030h,0ffh,075h,0ffh,0feh,053h,058h,0ffh,06ah,001h,009h,0ffh,050h,0ffh,022h	; 977f  S0.u..SX.j...P."
	defb 002h,022h,0ffh,057h,0ffh,05ch,054h,058h,0ffh,022h,002h,013h,0ffh,012h,0ffh,037h	; 978f  .".W.\TX.".....7
	defb 0ffh,0a2h,0fdh,01bh,000h,013h,0ffh,009h,0ffh,050h,0ffh,0e2h,001h,021h,0ffh,07dh	; 979f  .........P...!.}
	defb 083h,062h,083h,060h,083h,065h,0ffh,06fh,000h,008h,0ffh,075h,0ffh,08ch,04fh,020h	; 97af  .b.`.e.o...u..O
	defb 0ffh,075h,0ffh,0beh,04fh,012h,0ffh,037h,0ffh,0a0h,0fdh,01bh,000h,013h,0ffh,009h	; 97bf  .u..O..7........
	defb 0ffh,050h,0ffh,000h,004h,021h,0ffh,057h,083h,046h,083h,07eh,083h,07ch,081h,0cch	; 97cf  .P...!.W.F.~.|..
	defb 082h,0cah,08eh,05eh,090h,065h,0ffh,0c9h,000h,075h,0ffh,0e4h,024h,037h,0ffh,09dh	; 97df  ...^.e...u..$7..
	defb 0fdh,01bh,000h,013h,0ffh,00fh,0ffh,00fh,0ffh,000h,0ffh,0ffh,0ffh,044h,0ffh,0c5h	; 97ef  .............D..
	defb 08dh	; 97ff
