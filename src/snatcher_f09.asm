; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f09 (se ejecuta en 0x7000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07000


; ======================================================================
; CODIGO 0x7000..0x70f9  (249 bytes)
; ======================================================================


f09_entrada:		; 0xC4E1
	call L_7072		;7000
	ld hl,0d202h		;7003
	ld a,(0d205h)		;7006
	ld e,a			;7009
	ld d,000h		;700a
	add hl,de			;700c
	ld (hl),001h		;700d
	call L_7125		;700f
	call L_7159		;7012
	call L_70AD		;7015
	call L_709B		;7018
	ret			;701b
f09_partida:		; A = 0, 1 o 2 (0xC51E, 0xC521, 0xC51A)
	dec a			;701c
	jr z,L_7024		;701d
	jp p,L_7031		;701f
	jr L_705F		;7022
L_7024:
	call L_7072		;7024
	call L_70B8		;7027
	call L_7131		;702a
	call L_7165		;702d
	ret			;7030
L_7031:
	call L_7072		;7031
	ld hl,0d202h		;7034
	ld de,01015h		;7037
	call L_7051		;703a
	ld de,01016h		;703d
	call L_7051		;7040
	ld de,01017h		;7043
	call L_7051		;7046
	ld a,c			;7049
	ld de,01014h		;704a
	call 05446h		;704d
	ret			;7050
L_7051:
	ld a,(hl)			;7051
	push af			;7052
	push bc			;7053
	push hl			;7054
	call 05446h		;7055
	pop hl			;7058
	pop bc			;7059
	pop af			;705a
	or c			;705b
	ld c,a			;705c
	inc hl			;705d
	ret			;705e
L_705F:
	call L_7072		;705f
	call L_7148		;7062
	call 0c36ah		;7065
	ld a,(0d300h)		;7068
	ld de,01013h		;706b
	call 05446h		;706e
	ret			;7071
L_7072:
	call L_7087		;7072
	ld de,01083h		;7075
	call 053a9h		;7078
	ld (0d205h),a		;707b
	ld c,a			;707e
	add a,a			;707f
	add a,a			;7080
	add a,002h		;7081
	ld (0d201h),a		;7083
	ret			;7086
L_7087:
	call L_70A1		;7087
	call 0c36ah		;708a
	ld a,(0d200h)		;708d
	or a			;7090
	ret z			;7091
	ld hl,0d200h		;7092
	ld bc,0007fh		;7095
	jp 040e4h		;7098
L_709B:
	call L_70A1		;709b
	jp L_7184		;709e
L_70A1:
	ld hl,00000h		;70a1
	ld bc,00080h		;70a4
	ld de,0d200h		;70a7
	ld a,043h		;70aa
	ret			;70ac
L_70AD:
	ld c,0ffh		;70ad
	call L_70C0		;70af
	call L_7148		;70b2
	jp L_7184		;70b5
L_70B8:
	call L_7148		;70b8
	call 0c36ah		;70bb
	ld c,000h		;70be
L_70C0:
	exx			;70c0
	ld de,0d300h		;70c1
	exx			;70c4
	ld hl,070f9h		;70c5
L_70C8:
	ld b,(hl)			;70c8
	inc hl			;70c9
	ld a,b			;70ca
	and 07fh		;70cb
	ret z			;70cd
	bit 7,b		;70ce
	push af			;70d0
	push hl			;70d1
	jr z,L_70DB		;70d2
	ld b,a			;70d4
	bit 7,c		;70d5
	jr z,L_70DB		;70d7
	inc hl			;70d9
	inc hl			;70da
L_70DB:
	ld e,(hl)			;70db
	inc hl			;70dc
	ld d,(hl)			;70dd
	pop hl			;70de
	pop af			;70df
	jr z,L_70E4		;70e0
	inc hl			;70e2
	inc hl			;70e3
L_70E4:
	inc hl			;70e4
	inc hl			;70e5
L_70E6:
	bit 7,c		;70e6
	push af			;70e8
	jr nz,L_70EC		;70e9
	exx			;70eb
L_70EC:
	ld a,(de)			;70ec
	inc de			;70ed
	exx			;70ee
	ld (de),a			;70ef
	inc de			;70f0
	pop af			;70f1
	jr z,L_70F5		;70f2
	exx			;70f4
L_70F5:
	djnz L_70E6		;70f5
	jr L_70C8		;70f7

; ----------------------------------------------------------------------
; DATOS leido_70F9: lo nombran f09@70C5 (44 bytes)
;   0x70f9..0x7125  (44 bytes)
DATA_leido_70F9:
	defb 082h,000h,0b7h,03ah,0bch,014h,0f0h,06fh,082h,028h,0b5h,030h,0bch,0a0h,090h,0b7h	; 70f9  ...:...o.(.0....
	defb 000h,0bch,081h,018h,0b5h,032h,0bch,081h,0c9h,0dbh,03ch,0bch,082h,050h,0b5h,034h	; 7109  .....2....<..P.4
	defb 0bch,082h,05eh,0b5h,036h,0bch,082h,064h,0b5h,038h,0bch,000h	; 7119  ..^.6..d.8..

; ======================================================================
; CODIGO 0x7125..0x71ed  (200 bytes)
; ======================================================================


L_7125:
	ld hl,0b900h		;7125
	ld de,0d400h		;7128
	ld bc,00100h		;712b
	ldir		;712e
	ret			;7130
L_7131:
	ld de,0b800h		;7131
	call L_713A		;7134
	jp 0c36ah		;7137
L_713A:
	ld hl,00100h		;713a
	ld a,(0d201h)		;713d
	add a,h			;7140
	ld h,a			;7141
	ld bc,00100h		;7142
	ld a,043h		;7145
	ret			;7147
L_7148:
	ld hl,00000h		;7148
	ld a,(0d201h)		;714b
	add a,h			;714e
	ld h,a			;714f
	ld bc,00300h		;7150
	ld de,0d300h		;7153
	ld a,043h		;7156
	ret			;7158
L_7159:
	ld hl,0bd00h		;7159
	ld de,0d500h		;715c
	ld bc,00080h		;715f
	ldir		;7162
	ret			;7164
L_7165:
	ld hl,00200h		;7165
	ld a,(0d201h)		;7168
	add a,h			;716b
	ld h,a			;716c
	ld bc,00100h		;716d
	ld a,043h		;7170
	ld de,0bd00h		;7172
	call 0c36ah		;7175
	ld hl,0bd00h		;7178
	ld de,0bd80h		;717b
	ld bc,00100h		;717e
	ldir		;7181
	ret			;7183
L_7184:
	di			;7184
	push ix		;7185
	push hl			;7187
	ld hl,0fd9ah		;7188
	ld (hl),0c9h		;718b
	nop			;718d
	nop			;718e
	nop			;718f
	nop			;7190
	nop			;7191
	nop			;7192
	nop			;7193
	pop hl			;7194
	call L_71AA		;7195
	di			;7198
	ld ix,0fd9ah		;7199
	ld (ix+000h),0c3h		;719d
	nop			;71a1
	nop			;71a2
	nop			;71a3
	nop			;71a4
	nop			;71a5
	nop			;71a6
	pop ix		;71a7
	ret			;71a9
L_71AA:
	di			;71aa
	ld (0da00h),a		;71ab
	ld (0da01h),hl		;71ae
	ld (0da03h),de		;71b1
	ld (0da05h),bc		;71b5
	ld ix,0da00h		;71b9
	call 0c43dh		;71bd
	call 0c491h		;71c0
	call L_71C9		;71c3
	jp 0c3bbh		;71c6
L_71C9:
	ld e,(ix+003h)		;71c9
	ld d,(ix+004h)		;71cc
	push ix		;71cf

; ----------------------------------------------------------------------
; ===== ESCRIBE: BDOS 0x1A (bufer) y 0x30 (grabar sectores) =====
; ----------------------------------------------------------------------
	ld c,01ah		;71d1
	call 0f37dh		;71d3
	pop ix		;71d6
	ld l,000h		;71d8
	ld h,(ix+00bh)		;71da
	ld e,(ix+007h)		;71dd
	ld d,(ix+008h)		;71e0
	push ix		;71e3
	ld c,030h		;71e5
	call 0f37dh		;71e7
	pop ix		;71ea
	ret			;71ec

; ----------------------------------------------------------------------
; DATOS resto_71ED: nadie lo lee; 19 de 19 bytes son copia de f44+11ED (lo que
;   habia en la memoria)
;   0x71ed..0x7200  (19 bytes)
DATA_resto_71ED:
	defb 0efh,071h,00eh,001h,0c9h,000h,073h,09ah,073h,0a9h,073h,0b4h,073h,05ch,072h,09fh	; 71ed  .q....s.s.s.s\r.
	defb 072h,00dh,073h	; 71fd
