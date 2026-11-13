; ==========================================================================
; SNATCHER - Konami (1988) - MSX2 + cartucho de sonido - tres discos de 720 KB - f05 (se ejecuta en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_4E2B:	equ 0x04e2b
L_79D2:	equ 0x079d2

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l660eh:	equ 0x0660e
l695fh:	equ 0x0695f
l6966h:	equ 0x06966

; ======================================================================
; CODIGO 0x4000..0x4084  (132 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENASLT PROPIO: cambia de slot tambien la pagina 0 =====
; ----------------------------------------------------------------------
enaslt:		; HL = pagina, A = slot (como la BIOS 0x0024)
	di			;4000
	call L_4021		;4001
	jp m,L_400E		;4004
	in a,(0a8h)		;4007
	and c			;4009
	or b			;400a
	out (0a8h),a		;400b
	ret			;400d
L_400E:
	push hl			;400e
	call L_4046		;400f
	ld c,a			;4012
	ld b,000h		;4013
	ld a,l			;4015
	and h			;4016
	or d			;4017
	ld hl,0fcc5h		;4018
	add hl,bc			;401b
	ld (hl),a			;401c
	pop hl			;401d
	ld a,c			;401e
	jr enaslt		;401f
L_4021:
	di			;4021
	push af			;4022
	ld a,h			;4023
	rlca			;4024
	rlca			;4025
	and 003h		;4026
	ld e,a			;4028
	ld a,0c0h		;4029
L_402B:
	rlca			;402b
	rlca			;402c
	dec e			;402d
	jp p,L_402B		;402e
	ld e,a			;4031
	cpl			;4032
	ld c,a			;4033
	pop af			;4034
	push af			;4035
	and 003h		;4036
	inc a			;4038
	ld b,a			;4039
	ld a,0abh		;403a
L_403C:
	add a,055h		;403c
	djnz L_403C		;403e
	ld d,a			;4040
	and e			;4041
	ld b,a			;4042
	pop af			;4043
	and a			;4044
	ret			;4045
L_4046:
	push af			;4046
	ld a,d			;4047
	and 0c0h		;4048
	ld c,a			;404a
	pop af			;404b
	push af			;404c
	ld d,a			;404d
	in a,(0a8h)		;404e
	ld b,a			;4050
	and 03fh		;4051
	or c			;4053
	out (0a8h),a		;4054
	ld a,d			;4056
	rrca			;4057
	rrca			;4058
	and 003h		;4059
	ld d,a			;405b
	ld a,0abh		;405c
L_405E:
	add a,055h		;405e
	dec d			;4060
	jp p,L_405E		;4061
	and e			;4064
	ld d,a			;4065
	ld a,e			;4066
	cpl			;4067
	ld h,a			;4068
	ld a,(0ffffh)		;4069
	cpl			;406c
	ld l,a			;406d
	and h			;406e
	or d			;406f
	ld (0ffffh),a		;4070
	ld a,b			;4073
	out (0a8h),a		;4074
	pop af			;4076
	and 003h		;4077
	ret			;4079

; ----------------------------------------------------------------------
; ===== CADA CUADRO (desde la interrupcion del cargador, 0xC0A2): estados de 0xDB10 =====
; ----------------------------------------------------------------------
cada_cuadro:		; despacha por el estado 0xDB10 con la tabla de 0x4084
	ld hl,0db11h		;407a
	inc (hl)			;407d
	ld a,(0db10h)		;407e
	call salta_tabla		;4081

; ----------------------------------------------------------------------
; DATOS estados: 5 estados: 0x408E puesta en marcha (f06), 0x40A7, 0x40B1
;   (salta el depurador), 0x40D9, 0x454C (10 bytes)
;   0x4084..0x408e  (10 bytes)
DATA_estados:
	defw 0408eh,040a7h,040b1h,040d9h,0454ch	; 4084

; ======================================================================
; CODIGO 0x408e..0x41c5  (311 bytes)
; ======================================================================


estado_0:		; lee el fichero 06 en 0x8000 y lo llama
	call 0cccfh		;408e
	ld a,006h		;4091
	ld hl,00000h		;4093
	ld bc,00600h		;4096
	ld de,08000h		;4099
	call 0c373h		;409c
	call 08000h		;409f
L_40A2:
	ld hl,0db10h		;40a2
	inc (hl)			;40a5
	ret			;40a6
L_40A7:
	call 0806dh		;40a7
	ld a,(0db7ah)		;40aa
	or a			;40ad
	ret z			;40ae
	jr L_40A2		;40af
L_40B1:
	jr L_40A2		;40b1
carga_depurador:		; MUERTO: fichero 44 al banco 8 (la tabla da 0x40B1, jr 0x40A2)
	di			;40b3
	call 0c2edh		;40b4
	ld a,008h		;40b7
	call 0c2ddh		;40b9
	call 0c2fbh		;40bc
	ld a,044h		;40bf
	ld bc,01200h		;40c1
	ld hl,00000h		;40c4
	ld de,08000h		;40c7
	call 0c373h		;40ca
	call 0c2edh		;40cd
	ld a,002h		;40d0
	call 0c2ddh		;40d2
	call 0c2fbh		;40d5
	ei			;40d8
L_40D9:
	nop			;40d9
	nop			;40da
	nop			;40db
	nop			;40dc
	nop			;40dd
	nop			;40de
	call L_450F		;40df
	jr L_40A2		;40e2
borra:		; pone a 0 BC bytes desde HL
	xor a			;40e4
L_40E5:
	ld d,h			;40e5
	ld e,l			;40e6
	inc de			;40e7
	ld (hl),a			;40e8
	ldir		;40e9
	ret			;40eb
L_40EC:
	ld de,(0db13h)		;40ec
	ld (0b51ch),de		;40f0
	ret			;40f4
L_40F5:
	ld de,(0b51ch)		;40f5
	ld (0db13h),de		;40f9
	ret			;40fd
L_40FE:
	push af			;40fe
	call L_4136		;40ff
	jr L_4108		;4102
L_4104:
	push af			;4104
	call L_4110		;4105
L_4108:
	pop bc			;4108
	inc b			;4109
	ret z			;410a
L_410B:
	sub b			;410b
	jr nc,L_410B		;410c
	add a,b			;410e
	ret			;410f
L_4110:
	push hl			;4110
	push de			;4111
	ld hl,(0db13h)		;4112
	adc hl,hl		;4115
	adc hl,hl		;4117
	adc hl,hl		;4119
	ld de,(0db13h)		;411b
	ld a,h			;411f
	and 0b3h		;4120
	xor d			;4122
	ld d,a			;4123
	ld a,l			;4124
	and 05ah		;4125
	xor e			;4127
	ld e,a			;4128
	ld hl,095edh		;4129
	add hl,de			;412c
	inc hl			;412d
	ld (0db13h),hl		;412e
	ld a,h			;4131
	xor l			;4132
	pop de			;4133
	pop hl			;4134
	ret			;4135
L_4136:
	call L_4110		;4136
	push bc			;4139
	ld b,a			;413a
	ld a,r		;413b
	rra			;413d
	rra			;413e
	rra			;413f
	xor b			;4140
	add a,b			;4141
	pop bc			;4142
	ret			;4143
L_4144:
	ld l,a			;4144
	ld h,000h		;4145
	add hl,hl			;4147
	add hl,de			;4148
	ld e,(hl)			;4149
	inc hl			;414a
	ld d,(hl)			;414b
	ret			;414c
tabla_palabra:		; HL = la palabra A de la tabla HL
	add a,a			;414d
	add a,l			;414e
	jr nc,L_4152		;414f
	inc h			;4151
L_4152:
	ld l,a			;4152
	ld a,(hl)			;4153
	inc hl			;4154
	ld h,(hl)			;4155
	ld l,a			;4156
	ret			;4157
salta_tabla:		; A = indice; la tabla de saltos va detras del call (pop hl)
	add a,a			;4158
	pop hl			;4159
	add a,l			;415a
	ld l,a			;415b
	jr nc,L_415F		;415c
	inc h			;415e
L_415F:
	ld e,(hl)			;415f
	inc hl			;4160
	ld d,(hl)			;4161
	ex de,hl			;4162
	jp (hl)			;4163
salta_tabla_guarda:		; igual, guardando los registros
	ex (sp),hl			;4164
	push de			;4165
	ld e,a			;4166
	ld d,000h		;4167
	ex de,hl			;4169
	add hl,hl			;416a
	add hl,de			;416b
	ld e,(hl)			;416c
	inc hl			;416d
	ld d,(hl)			;416e
	ex de,hl			;416f
	pop de			;4170
	ex (sp),hl			;4171
	ret			;4172
suma_hl_a:		; HL += A
	add a,l			;4173
	ld l,a			;4174
	ret nc			;4175
	inc h			;4176
	ret			;4177
suma_de_a:		; DE += A
	add a,e			;4178
	ld e,a			;4179
	ret nc			;417a
	inc d			;417b
	ret			;417c
L_417D:
	ld a,d			;417d
	cp b			;417e
	ret nz			;417f
	ld a,e			;4180
	cp c			;4181
	ret			;4182
L_4183:
	ld a,h			;4183
	cp d			;4184
	ret nz			;4185
	ld a,l			;4186
	cp e			;4187
	ret			;4188
L_4189:
	push de			;4189
	ld a,e			;418a
	call L_4194		;418b
	pop de			;418e
	ld e,d			;418f
	ld d,000h		;4190
	add hl,de			;4192
	ret			;4193
L_4194:
	ld h,000h		;4194
	ld e,a			;4196
	ld l,a			;4197
	ld d,h			;4198
	add hl,hl			;4199
	add hl,hl			;419a
	add hl,de			;419b
	add hl,hl			;419c
	add hl,hl			;419d
	add hl,hl			;419e
	add hl,hl			;419f
	ret			;41a0
L_41A1:
	ld d,000h		;41a1
	ld l,d			;41a3
	add hl,hl			;41a4
	jr nc,L_41A8		;41a5
	add hl,de			;41a7
L_41A8:
	add hl,hl			;41a8
	jr nc,L_41AC		;41a9
	add hl,de			;41ab
L_41AC:
	add hl,hl			;41ac
	jr nc,L_41B0		;41ad
	add hl,de			;41af
L_41B0:
	add hl,hl			;41b0
	jr nc,L_41B4		;41b1
	add hl,de			;41b3
L_41B4:
	add hl,hl			;41b4
	jr nc,L_41B8		;41b5
	add hl,de			;41b7
L_41B8:
	add hl,hl			;41b8
	jr nc,L_41BC		;41b9
	add hl,de			;41bb
L_41BC:
	add hl,hl			;41bc
	jr nc,L_41C0		;41bd
	add hl,de			;41bf
L_41C0:
	add hl,hl			;41c0
	jr nc,L_41C4		;41c1
	add hl,de			;41c3
L_41C4:
	ret			;41c4

; ----------------------------------------------------------------------
; DATOS relleno_41C5: 0x33 repetido; nadie lo lee (4 bytes)
;   0x41c5..0x41c9  (4 bytes)
DATA_relleno_41C5:
	defb 033h,033h,033h,033h	; 41c5

; ======================================================================
; CODIGO 0x41c9..0x4ce3  (2842 bytes)
; ======================================================================


L_41C9:
	inc sp			;41c9
	inc sp			;41ca
L_41CB:
	inc sp			;41cb
	inc sp			;41cc
	ret			;41cd
L_41CE:
	ld a,h			;41ce
	cpl			;41cf
	ld h,a			;41d0
	ld a,l			;41d1
	cpl			;41d2
	ld l,a			;41d3
	inc hl			;41d4
	ret			;41d5
L_41D6:
	ld e,(hl)			;41d6
	inc hl			;41d7
	ld d,(hl)			;41d8
	inc hl			;41d9
L_41DA:
	ld c,(hl)			;41da
	inc hl			;41db
	ld b,(hl)			;41dc
	inc hl			;41dd
	ret			;41de
L_41DF:
	ld c,(hl)			;41df
	inc hl			;41e0
	ld b,(hl)			;41e1
	inc hl			;41e2
lee_palabra:		; DE = la palabra de (HL), HL += 2. Tambien es la orden 0x7C/0x7E del guion (salta un parametro)
	ld e,(hl)			;41e3
	inc hl			;41e4
	ld d,(hl)			;41e5
	inc hl			;41e6
	ret			;41e7
L_41E8:
	ld de,00040h		;41e8
	ld l,a			;41eb
	ld h,000h		;41ec
	call L_42BB		;41ee
	ld a,l			;41f1
	add a,040h		;41f2
	ld l,a			;41f4
	ld bc,00808h		;41f5
	ld a,003h		;41f8
	jp 0cdf6h		;41fa
L_41FD:
	ld c,a			;41fd
	call L_42CF		;41fe
	ld a,c			;4201
	ld l,a			;4202
	call L_42E4		;4203
	ld h,000h		;4206
	call L_42BB		;4208
	ld a,l			;420b
	add a,040h		;420c
	ld l,a			;420e
	ld bc,00808h		;420f
	ld a,001h		;4212
	jp 0cdf6h		;4214
L_4217:
	call L_42CF		;4217
	call L_42E4		;421a
	ex de,hl			;421d
	ld de,00040h		;421e
	ld bc,00808h		;4221
	ld a,002h		;4224
	jp 0cdf6h		;4226
L_4229:
	ld c,a			;4229
	call L_42CF		;422a
	ld a,c			;422d
	ld l,a			;422e
	ld h,000h		;422f
	call L_42BB		;4231
	ld a,l			;4234
	add a,040h		;4235
	ld l,a			;4237
	call L_42E4		;4238
	ex de,hl			;423b
	ld bc,00808h		;423c
	ld a,002h		;423f
	jp 0cdf6h		;4241
L_4244:
	ld de,00040h		;4244
	ld l,a			;4247
	ld h,000h		;4248
	call L_42BB		;424a
	ld bc,00808h		;424d
	ld a,038h		;4250
	jp 0cea0h		;4252
L_4255:
	ld c,a			;4255
	call L_42CF		;4256
	ld a,c			;4259
	ld l,a			;425a
	call L_42E4		;425b
	ld h,000h		;425e
	call L_42BB		;4260
	ld bc,00808h		;4263
	ld a,028h		;4266
	jp 0cea0h		;4268
L_426B:
	ld l,a			;426b
	ld h,000h		;426c
	call L_42BB		;426e
	ld de,00000h		;4271
	ld bc,00808h		;4274
	ld a,003h		;4277
	call 0cdf6h		;4279
	ld a,(05a41h)		;427c
	and 00fh		;427f
	ld l,0ech		;4281
	add a,a			;4283
	add a,a			;4284
	add a,a			;4285
	ld h,a			;4286
	ld a,(05a3bh)		;4287
	and a			;428a
	jr z,L_4291		;428b
	ld a,080h		;428d
	add a,h			;428f
	ld h,a			;4290
L_4291:
	ld de,00000h		;4291
	ld bc,00808h		;4294
	ld a,011h		;4297
	jp 0cea0h		;4299
L_429C:
	ld de,00040h		;429c
	ld hl,00000h		;429f
	ld bc,00808h		;42a2
	ld a,038h		;42a5
	jp 0cea0h		;42a7
L_42AA:
	call L_42CF		;42aa
	call L_42E4		;42ad
	ld hl,00040h		;42b0
	ld bc,00808h		;42b3
	ld a,001h		;42b6
	jp 0cdf6h		;42b8
L_42BB:
	ld a,l			;42bb
	and 01fh		;42bc
	add a,a			;42be
	add a,a			;42bf
	add a,a			;42c0
	rr h		;42c1
	rr l		;42c3
	rr h		;42c5
	rr l		;42c7
	ld h,a			;42c9
	ld a,l			;42ca
	and 0f8h		;42cb
	ld l,a			;42cd
	ret			;42ce
L_42CF:
	ld a,l			;42cf
	and 01fh		;42d0
	add a,a			;42d2
	add a,a			;42d3
	add a,a			;42d4
	ld d,a			;42d5
	dec h			;42d6
	rr h		;42d7
	rr l		;42d9
	rr h		;42db
	rr l		;42dd
	ld a,l			;42df
	and 0f8h		;42e0
	ld e,a			;42e2
	ret			;42e3
L_42E4:
	ld bc,(0db7eh)		;42e4
	ld a,(0b586h)		;42e8
	add a,a			;42eb
	add a,a			;42ec
	add a,a			;42ed
	add a,e			;42ee
	add a,c			;42ef
	ld e,a			;42f0
	ld a,(0b587h)		;42f1
	add a,a			;42f4
	add a,a			;42f5
	add a,d			;42f6
	add a,b			;42f7
	ld d,a			;42f8
	ret			;42f9
L_42FA:
	ld e,l			;42fa
	ld d,h			;42fb
	dec a			;42fc
	jr z,L_4316		;42fd
	dec a			;42ff
	jr z,L_4323		;4300
	dec a			;4302
	jr z,L_4334		;4303
	ld a,e			;4305
	add a,c			;4306
	ld e,a			;4307
	dec e			;4308
	ld a,e			;4309
	sub 004h		;430a
	ld l,a			;430c
	ld a,c			;430d
	sub 004h		;430e
	ld c,a			;4310
	ld a,008h		;4311
	jp 0cdf6h		;4313
L_4316:
	ld a,l			;4316
	add a,004h		;4317
	ld l,a			;4319
	ld a,c			;431a
	sub 004h		;431b
	ld c,a			;431d
	ld a,000h		;431e
	jp 0cdf6h		;4320
L_4323:
	ld a,d			;4323
	add a,b			;4324
	ld d,a			;4325
	dec d			;4326
	ld a,d			;4327
	sub 004h		;4328
	ld h,a			;432a
	ld a,b			;432b
	sub 004h		;432c
	ld b,a			;432e
	ld a,004h		;432f
	jp 0cdf6h		;4331
L_4334:
	ld a,h			;4334
	add a,004h		;4335
	ld h,a			;4337
	ld a,b			;4338
	sub 004h		;4339
	ld b,a			;433b
	ld a,000h		;433c
	jp 0cdf6h		;433e
L_4341:
	push af			;4341
	ld a,l			;4342
	add a,a			;4343
	add a,a			;4344
	add a,a			;4345
	ld l,a			;4346
	pop af			;4347
	dec a			;4348
	jr z,L_4363		;4349
	dec a			;434b
	jr z,L_437A		;434c
	dec a			;434e
	jr z,L_438C		;434f
	ld a,(0b58ah)		;4351
	add a,l			;4354
	ld l,e			;4355
	add a,l			;4356
	ld l,a			;4357
	ld h,d			;4358
	ld c,004h		;4359
	ld (0d202h),hl		;435b
	ld a,001h		;435e
	jp 0cdf6h		;4360
L_4363:
	ld a,(0b58ah)		;4363
	add a,l			;4366
	ld l,e			;4367
	add a,l			;4368
	ld l,a			;4369
	ld h,d			;436a
	ld a,e			;436b
	add a,c			;436c
	sub 004h		;436d
	ld e,a			;436f
	ld c,004h		;4370
	ld (0d202h),hl		;4372
	ld a,001h		;4375
	jp 0cdf6h		;4377
L_437A:
	ld a,(0b58ah)		;437a
	add a,l			;437d
	ld h,d			;437e
	add a,h			;437f
	ld h,a			;4380
	ld l,e			;4381
	ld b,004h		;4382
	ld (0d202h),hl		;4384
	ld a,001h		;4387
	jp 0cdf6h		;4389
L_438C:
	ld a,(0b58ah)		;438c
	add a,l			;438f
	ld h,d			;4390
	add a,h			;4391
	ld h,a			;4392
	ld l,e			;4393
	ld a,d			;4394
	add a,b			;4395
	sub 004h		;4396
	ld d,a			;4398
	ld b,004h		;4399
	ld (0d202h),hl		;439b
	ld a,001h		;439e
	jp 0cdf6h		;43a0
L_43A3:
	dec a			;43a3
	jr z,L_43C3		;43a4
	dec a			;43a6
	jr z,L_43D6		;43a7
	dec a			;43a9
	jr z,L_43ED		;43aa
	ld h,d			;43ac
	ld a,e			;43ad
	add a,c			;43ae
	sub 004h		;43af
	ld l,a			;43b1
	ld e,078h		;43b2
	ld c,004h		;43b4
	ld (0d200h),de		;43b6
	ld (0d204h),bc		;43ba
	ld a,002h		;43be
	jp 0cdf6h		;43c0
L_43C3:
	ld h,d			;43c3
	ld l,e			;43c4
	ld e,078h		;43c5
	ld c,004h		;43c7
	ld (0d200h),de		;43c9
	ld (0d204h),bc		;43cd
	ld a,002h		;43d1
	jp 0cdf6h		;43d3
L_43D6:
	ld l,e			;43d6
	ld a,d			;43d7
	add a,b			;43d8
	sub 004h		;43d9
	ld h,a			;43db
	ld d,0f8h		;43dc
	ld b,004h		;43de
	ld (0d200h),de		;43e0
	ld (0d204h),bc		;43e4
	ld a,002h		;43e8
	jp 0cdf6h		;43ea
L_43ED:
	ld l,e			;43ed
	ld h,d			;43ee
	ld d,0f8h		;43ef
	ld b,004h		;43f1
	ld (0d200h),de		;43f3
	ld (0d204h),bc		;43f7
	ld a,002h		;43fb
	jp 0cdf6h		;43fd
L_4400:
	call L_71CD		;4400
	scf			;4403
	ret nz			;4404
	call L_4E2B		;4405
	ld (0b536h),hl		;4408
	or a			;440b
	ret			;440c
L_440D:
	ld a,(0db1eh)		;440d
	or a			;4410
	ret nz			;4411
	ld hl,(0b536h)		;4412
	ld a,h			;4415
	or l			;4416
	ret z			;4417
	ld (0b538h),hl		;4418
	push hl			;441b
	call L_6CA7		;441c
	pop hl			;441f
	call 0c275h		;4420
	call 0c2b0h		;4423
	push hl			;4426
	ld hl,08000h		;4427
	ld de,0be00h		;442a
	ld bc,001f0h		;442d
	ldir		;4430
	pop hl			;4432
	call 0c289h		;4433
	xor a			;4436
	ld (0dbb9h),a		;4437
	ld a,014h		;443a
	call fichero_disco		;443c
	push hl			;443f
	call L_6B6A		;4440
	jr z,L_444E		;4443
	ld hl,0dbb9h		;4445
	inc (hl)			;4448
	call 0c81eh		;4449
	jr L_444E		;444c
L_444E:
	pop hl			;444e
	xor a			;444f
	ld (0dbaah),a		;4450
	ld a,014h		;4453
	call fichero_disco		;4455
	ld de,0b6a0h		;4458
	ld bc,00060h		;445b
	call lee_con_cache2		;445e
	ld hl,0c000h		;4461
	ld de,07000h		;4464
	ld bc,01000h		;4467
	call 0cc1eh		;446a
	call 0c275h		;446d
	ld de,0c000h		;4470
	ld hl,08200h		;4473
	ld bc,00e00h		;4476
	call 0cc3ch		;4479
	call 0c289h		;447c
	ld hl,0b6a0h		;447f
	call 071aah		;4482
	call 0c275h		;4485
	call 0c2b0h		;4488
	ld hl,0be00h		;448b
	ld de,08000h		;448e
	ld bc,001f0h		;4491
	ldir		;4494
	ld hl,0c000h		;4496
	ld de,08200h		;4499
	ld bc,00e00h		;449c
	call 0cc1eh		;449f
	call 0c289h		;44a2
	ld de,0c000h		;44a5
	ld hl,07000h		;44a8
	ld bc,01000h		;44ab
	call 0cc3ch		;44ae
	ld hl,0c800h		;44b1
	ld de,07000h		;44b4
	ld bc,01000h		;44b7
	call 0cc1eh		;44ba
	ld a,(0dbaah)		;44bd
	and a			;44c0
	call nz,0cbebh		;44c1
	ld hl,00000h		;44c4
	ld (0b536h),hl		;44c7
	call L_71E1		;44ca
	ld a,(0dba9h)		;44cd
	push hl			;44d0
	ld hl,0dba9h		;44d1
	ld (hl),000h		;44d4
	ld hl,0dbb2h		;44d6
	bit 0,(hl)		;44d9
	pop hl			;44db
	jp nz,0c85dh		;44dc
	push hl			;44df
	ld hl,0dbb9h		;44e0
	bit 0,(hl)		;44e3
	pop hl			;44e5
	ret z			;44e6
	jp 0c85dh		;44e7
fichero_texto:		; A = 0x0E + disco, y + 3 (el 0x11) si la posicion HL es impar
	call fichero_disco		;44ea
	bit 0,l		;44ed
	ret z			;44ef
	add a,003h		;44f0
	ret			;44f2
fichero_disco7:		; si A tiene el bit 7, le suma el disco (0x44F8)
	bit 7,a		;44f3
	ret z			;44f5
	res 7,a		;44f6
fichero_disco:		; A += el disco metido (0xB701); si no es el que pide el guion (0xB700), lo vuelve a mirar
	push hl			;44f8
	push af			;44f9
	ld hl,0b701h		;44fa
	ld a,(0b700h)		;44fd
	cp (hl)			;4500
	call nz,disco_metido		;4501
	pop af			;4504
	add a,(hl)			;4505
	pop hl			;4506
	ret			;4507
disco_metido:		; 0xC301 y lo apunta en 0xB701
	push hl			;4508
	call 0c301h		;4509
	pop hl			;450c
	ld (hl),a			;450d
	ret			;450e
L_450F:
	call L_4582		;450f
	call L_71B0		;4512
	call L_5749		;4515
	call L_4543		;4518
	call L_4535		;451b
	ld hl,01091h		;451e
	ld (0dba1h),hl		;4521
	jp 0cd4ch		;4524
L_4527:
	ld a,(0dbb7h)		;4527
	or a			;452a
	ret z			;452b
	ld a,(0b881h)		;452c
	bit 3,a		;452f
	ret z			;4531
	jp 09402h		;4532
L_4535:
	ld hl,09800h		;4535
	ld de,09801h		;4538
	ld bc,007ffh		;453b
	ld (hl),000h		;453e
	ldir		;4540
	ret			;4542
L_4543:
	ld hl,0b800h		;4543
	ld bc,001ffh		;4546
	jp borra		;4549
L_454C:
	call L_66C0		;454c
	call L_440D		;454f
	call L_6992		;4552
	call L_4579		;4555
	ld a,(0dbb2h)		;4558
	dec a			;455b
	push af			;455c
	call nz,L_5A4D		;455d
	call L_7E1C		;4560
	call L_45D7		;4563
	call L_72B6		;4566
	pop af			;4569
	jr z,L_4573		;456a
	ld a,(0b5d4h)		;456c
	and a			;456f
	call z,L_5768		;4570
L_4573:
	call L_4527		;4573
	jp L_6C36		;4576
L_4579:
	ld hl,0dbbeh		;4579
	bit 7,(hl)		;457c
	ret z			;457e
	jp 0940ah		;457f
L_4582:
	ld hl,0a700h		;4582
	ld (0b702h),hl		;4585
	call L_4844		;4588
	call L_48D3		;458b
	call L_4783		;458e
	ld de,0ff00h		;4591
	ld (0a200h),de		;4594
	ld de,(0b540h)		;4598
	ld a,d			;459c
	or e			;459d
	ret nz			;459e
	call L_45A6		;459f
	ld (0b540h),hl		;45a2
	ret			;45a5
L_45A6:
	push hl			;45a6
	call 0c301h		;45a7
	ld (0b701h),a		;45aa
	ld (0b700h),a		;45ad
	call 0c5e2h		;45b0
	call 0c143h		;45b3
	pop hl			;45b6
	nop			;45b7
	nop			;45b8
	nop			;45b9
	nop			;45ba
	nop			;45bb
	nop			;45bc
	xor a			;45bd
	push af			;45be
	ld hl,00000h		;45bf
	ld de,0d300h		;45c2
	ld bc,00040h		;45c5
	ld a,(0b701h)		;45c8
	add a,017h		;45cb
	call 0c36ah		;45cd
	ld hl,0d300h		;45d0
	pop af			;45d3
	jp tabla_palabra		;45d4
L_45D7:
	call L_5497		;45d7
	ld a,(0db81h)		;45da
	or a			;45dd
	call nz,L_466F		;45de
	call L_4685		;45e1
	call L_478F		;45e4
	call L_4618		;45e7
	call L_4645		;45ea
	call L_4685		;45ed
	call L_71CD		;45f0
	ret nz			;45f3
	ld hl,(0a700h)		;45f4
	ld a,h			;45f7
	or l			;45f8
	ret nz			;45f9
	ld a,(0b532h)		;45fa
	or a			;45fd
	ret nz			;45fe
	call 0c149h		;45ff
	call L_4916		;4602
	call L_4618		;4605
	ld a,(0b741h)		;4608
	or a			;460b
	call nz,L_4615		;460c
	call L_4645		;460f
	jp L_4685		;4612
L_4615:
	jp L_5645		;4615
L_4618:
	call L_462C		;4618
	ret z			;461b
	xor a			;461c
	ld (0b508h),a		;461d
	call L_4669		;4620
	ret z			;4623
	xor a			;4624
	ld d,a			;4625
	ld e,a			;4626
	ld (0b516h),de		;4627
	ret			;462b
L_462C:
	ld a,(0b51fh)		;462c
	ld de,(0b536h)		;462f
	or d			;4633
	or e			;4634
	ld (0b50ch),a		;4635
L_4638:
	ld de,(0b540h)		;4638
	ld a,d			;463c
	or e			;463d
	ld de,(0b522h)		;463e
	or d			;4642
	or e			;4643
	ret			;4644
L_4645:
	ld de,(0b522h)		;4645
	ld a,d			;4649
	or e			;464a
	ret z			;464b
	call L_4669		;464c
	jr z,L_465F		;464f
	ex de,hl			;4651
	ld de,0ff00h		;4652
	ld (0a200h),de		;4655
	ld (0b516h),hl		;4659
	call L_72DA		;465c
L_465F:
	call L_48D3		;465f
L_4662:
	ld hl,00000h		;4662
	ld (0b522h),hl		;4665
	ret			;4668
L_4669:
	ld a,d			;4669
	or a			;466a
	ret nz			;466b
	ld a,e			;466c
	dec a			;466d
	ret			;466e
L_466F:
	call 09000h		;466f
	ld a,(0db1dh)		;4672
	or a			;4675
	jp z,L_41CB		;4676
	xor a			;4679
	ld (0db81h),a		;467a
	ld (0b5d9h),a		;467d
	inc a			;4680
	ld (0b5aeh),a		;4681
	ret			;4684
L_4685:
	ld hl,(0b540h)		;4685
	ld a,h			;4688
	or l			;4689
	ret z			;468a
	ld (0b528h),hl		;468b
	ld de,0ff00h		;468e
	ld (0a000h),de		;4691
	call L_72CC		;4695
	call L_476C		;4698
L_469B:
	ld hl,00000h		;469b
	ld (0b540h),hl		;469e
	ret			;46a1
L_46A2:
	ld bc,0a702h		;46a2
	ld (0b56ah),bc		;46a5
	call L_71CD		;46a9
	ret nz			;46ac
	ld a,004h		;46ad
	ld (0b514h),a		;46af
	ld a,000h		;46b2
	ld (0b50dh),a		;46b4
	ld hl,0a700h		;46b7
	call guion		;46ba
	ld a,(0b526h)		;46bd
	bit 2,a		;46c0
	ret nz			;46c2
	push hl			;46c3
	ld de,0a700h		;46c4
	or a			;46c7
	sbc hl,de		;46c8
	ld d,h			;46ca
	ld e,l			;46cb
	ex (sp),hl			;46cc
	push hl			;46cd
	ld hl,00200h		;46ce
	or a			;46d1
	sbc hl,de		;46d2
	ld a,025h		;46d4
	call c,0c26ch		;46d6
	call z,0c26ch		;46d9
	ld b,h			;46dc
	ld c,l			;46dd
	pop hl			;46de
	ld de,0a700h		;46df
	ldir		;46e2
	pop bc			;46e4
	push bc			;46e5
	ld h,d			;46e6
	ld l,e			;46e7
	inc de			;46e8
	dec bc			;46e9
	ld (hl),000h		;46ea
	ldir		;46ec
	pop de			;46ee
	ld hl,(0b702h)		;46ef
	or a			;46f2
	sbc hl,de		;46f3
	ld (0b702h),hl		;46f5
	ret			;46f8
L_46F9:
	call L_474E		;46f9
L_46FC:
	call L_4725		;46fc
	jr c,L_4767		;46ff
	jr L_470F		;4701
L_4703:
	call L_474E		;4703
L_4706:
	call L_4725		;4706
	jr c,L_4765		;4709
	ldi		;470b
	ldi		;470d
L_470F:
	ldi		;470f
	ldi		;4711
	jr L_471E		;4713
L_4715:
	call L_474E		;4715
L_4718:
	call L_4725		;4718
	jp c,L_41CB		;471b
L_471E:
	ld (0b702h),de		;471e
	jp L_41CB		;4722
L_4725:
	ld a,(0b514h)		;4725
	cp 004h		;4728
	jp z,L_41CB		;472a
	ld a,(0b50dh)		;472d
	cp 000h		;4730
	scf			;4732
	ret nz			;4733
L_4734:
	ld de,(0b702h)		;4734
	ld a,e			;4738
	push hl			;4739
	ld hl,0a8fch		;473a
	or a			;473d
	sbc hl,de		;473e
	pop hl			;4740
	ld a,021h		;4741
	jp c,0c26ch		;4743
	dec hl			;4746
	dec hl			;4747
	ldi		;4748
	ldi		;474a
	or a			;474c
	ret			;474d
L_474E:
	ld a,(0b514h)		;474e
	cp 001h		;4751
	ret nz			;4753
	ld a,(0b53dh)		;4754
	or a			;4757
	ret nz			;4758
	ld a,(0b561h)		;4759
	or a			;475c
	ret z			;475d
	ex (sp),hl			;475e
	inc hl			;475f
	inc hl			;4760
	inc hl			;4761
	ex (sp),hl			;4762
	scf			;4763
	ret			;4764
L_4765:
	inc hl			;4765
	inc hl			;4766
L_4767:
	inc hl			;4767
	inc hl			;4768
	jp L_41CB		;4769
L_476C:
	ld a,(0b53dh)		;476c
	or a			;476f
	call z,L_47F2		;4770
	call L_6C31		;4773
	call L_469B		;4776
	xor a			;4779
	ld (0b881h),a		;477a
	ld (0b870h),a		;477d
	ld (0b871h),a		;4780
L_4783:
	ld hl,0a000h		;4783
	ld (0b524h),hl		;4786
	call L_4830		;4789
	jp L_4844		;478c
L_478F:
	ld (0b51ah),sp		;478f
	xor a			;4793
	ld (0b526h),a		;4794
	ld hl,(0a700h)		;4797
	ld a,h			;479a
	or l			;479b
	jp nz,L_46A2		;479c
	ld a,001h		;479f
	ld (0b514h),a		;47a1
	ld a,000h		;47a4
	ld (0b50dh),a		;47a6
	ld a,(0b510h)		;47a9
	ld de,01009h		;47ac
	call L_5446		;47af
	jp L_47FC		;47b2
L_47B5:
	ld a,(0b56ch)		;47b5
	bit 7,a		;47b8
	jr nz,L_47D9		;47ba
	ld bc,(0b53ch)		;47bc
	ld a,b			;47c0
	or c			;47c1
	ret nz			;47c2
	ld hl,(0b524h)		;47c3
	ld de,(0b560h)		;47c6
	or a			;47ca
	sbc hl,de		;47cb
	ret c			;47cd
L_47CE:
	xor a			;47ce
	ld d,a			;47cf
	ld e,a			;47d0
	ld (0b560h),de		;47d1
	ld (0b56ch),a		;47d5
	ret			;47d8
L_47D9:
	ld hl,0dbc4h		;47d9
	res 0,(hl)		;47dc
	call 0c86dh		;47de
	ld de,(0dbc5h)		;47e1
	call L_4D19		;47e5
	ld de,(0b560h)		;47e8
	ld (0b524h),de		;47ec
	jr L_47CE		;47f0
L_47F2:
	ld hl,0b56ch		;47f2
	ld a,(hl)			;47f5
	sub 001h		;47f6
	jr c,L_47CE		;47f8
	ld (hl),a			;47fa
	ret			;47fb
L_47FC:
	ld bc,0a002h		;47fc
	ld (0b56ah),bc		;47ff
	call L_48B6		;4803
	call L_47B5		;4806
	ld hl,(0b524h)		;4809
L_480C:
	push hl			;480c
	call guion		;480d
	ld a,(0b526h)		;4810
	bit 0,a		;4813
	jr nz,L_4824		;4815
	pop bc			;4817
	ld (0b524h),hl		;4818
	call es_orden		;481b
	jr c,L_480C		;481e
	ld (0b524h),hl		;4820
	ret			;4823
L_4824:
	pop hl			;4824
	ld (0b524h),hl		;4825
	res 0,a		;4828
	set 4,a		;482a
	ld (0b526h),a		;482c
	ret			;482f
L_4830:
	ld bc,(0a000h)		;4830
	inc b			;4834
	jr nz,L_483D		;4835
	ld a,081h		;4837
	cp c			;4839
	call nz,L_54C3		;483a
L_483D:
	ld de,01001h		;483d
	xor a			;4840
	jp L_5446		;4841
L_4844:
	xor a			;4844
	ld (0b515h),a		;4845
	ret			;4848
L_4849:
	ld a,001h		;4849
	ld (0b50dh),a		;484b
	ld hl,0b554h		;484e
	ld bc,00400h		;4851
L_4854:
	ld a,(hl)			;4854
	or a			;4855
	push hl			;4856
	push bc			;4857
	call nz,L_4864		;4858
	pop bc			;485b
	pop hl			;485c
	inc hl			;485d
	inc hl			;485e
	inc hl			;485f
	inc c			;4860
	djnz L_4854		;4861
	ret			;4863
L_4864:
	ld l,c			;4864
	ld h,000h		;4865
	add hl,hl			;4867
	ld de,04ce3h		;4868
	add hl,de			;486b
	ld a,(hl)			;486c
	inc hl			;486d
	ld l,(hl)			;486e
	ld h,a			;486f
	ld (0b56ah),hl		;4870
	ld l,000h		;4873
L_4875:
	call guion		;4875
	call es_orden		;4878
	jr c,L_4875		;487b
	cp 000h		;487d
	jr nz,L_4875		;487f
	ret			;4881
L_4882:
	ld a,(0b508h)		;4882
	or a			;4885
	ret z			;4886
	call L_7441		;4887
	call L_71F9		;488a
	xor a			;488d
	ld (0b508h),a		;488e
	ret			;4891
L_4892:
	call L_48A5		;4892
	ld de,01001h		;4895
	call L_4B87		;4898
	ld ix,0b600h		;489b
	call L_7869		;489f
	jp L_71F9		;48a2
L_48A5:
	ld hl,(0db24h)		;48a5
	ld de,(0b530h)		;48a8
	call L_48C7		;48ac
	ld (0b52ch),a		;48af
	ld (0b530h),hl		;48b2
	ret			;48b5
L_48B6:
	ld hl,(0db24h)		;48b6
	ld de,(0b52eh)		;48b9
	call L_48C7		;48bd
	ld (0b52ah),a		;48c0
	ld (0b52eh),hl		;48c3
	ret			;48c6
L_48C7:
	push hl			;48c7
	or a			;48c8
	sbc hl,de		;48c9
	ld a,h			;48cb
	or a			;48cc
	ld a,l			;48cd
	pop hl			;48ce
	ret z			;48cf
	ld a,0ffh		;48d0
	ret			;48d2
L_48D3:
	xor a			;48d3
	ld (0b549h),a		;48d4
	call L_48E5		;48d7
	ld a,000h		;48da
	ld (0b50dh),a		;48dc
	call L_4662		;48df
	jp L_4844		;48e2
L_48E5:
	xor a			;48e5
	ld (0b510h),a		;48e6
	ld de,0b404h		;48e9
	ld (0b502h),de		;48ec
	ld de,0ff00h		;48f0
	ld (0b400h),de		;48f3
	ld e,025h		;48f7
	ld (0b402h),de		;48f9
	call L_4910		;48fd
L_4900:
	ld de,0b300h		;4900
	ld (0b504h),de		;4903
	ld hl,(0b504h)		;4907
	ld de,0ff2bh		;490a
	ld (hl),e			;490d
	inc hl			;490e
	ld (hl),d			;490f
L_4910:
	ret			;4910
L_4911:
	ld a,(0db15h)		;4911
	jr L_4954		;4914
L_4916:
	ld a,(0b51eh)		;4916
	ld b,a			;4919
	ld a,(0b50ch)		;491a
	or b			;491d
	ret nz			;491e
	call L_40F5		;491f
	ld hl,(0b516h)		;4922
	ld a,h			;4925
	or l			;4926
	ret z			;4927
	ld a,002h		;4928
	ld (0b514h),a		;492a
	call L_4882		;492d
	call L_7228		;4930
	ld a,(0b527h)		;4933
	or a			;4936
	jr nz,L_4911		;4937
	ld a,(0b300h)		;4939
	cp 02bh		;493c
	jr z,L_4966		;493e
	ld a,(0db15h)		;4940
	call L_4997		;4943
	jr z,L_4966		;4946
	ld hl,0b54fh		;4948
	cp (hl)			;494b
	ret z			;494c
	cp 006h		;494d
	jr nz,L_4954		;494f
	ld a,(0b54fh)		;4951
L_4954:
	call L_514D		;4954
	ret c			;4957
	call 0c7cah		;4958
	ld a,001h		;495b
	ld (0b50dh),a		;495d
	xor a			;4960
	ld (0b50eh),a		;4961
	jr L_4969		;4964
L_4966:
	call L_48D3		;4966
L_4969:
	call L_4981		;4969
	ld a,(0b508h)		;496c
	ld hl,0b527h		;496f
	or (hl)			;4972
	ld hl,0b546h		;4973
	or (hl)			;4976
	ret nz			;4977
	call L_40EC		;4978
	call L_4892		;497b
	call L_48D3		;497e
L_4981:
	xor a			;4981
	ld (0b548h),a		;4982
	call L_4900		;4985
	call L_4C8F		;4988
	ld hl,0a205h		;498b
	ld (0b56ah),hl		;498e
	ld hl,0a200h		;4991
	push hl			;4994
	jr L_49A6		;4995
L_4997:
	ld b,a			;4997
	ld hl,(0b740h)		;4998
	ld a,h			;499b
	or l			;499c
	ld a,b			;499d
	ret nz			;499e
	cp 02eh		;499f
	ret			;49a1
L_49A2:
	push hl			;49a2
	call guion		;49a3
L_49A6:
	pop de			;49a6
	call es_orden		;49a7
	jr c,L_49A2		;49aa
	cp 000h		;49ac
	jr nz,L_49A2		;49ae
	call L_4849		;49b0
	jp L_51FF		;49b3
L_49B6:
	ld a,(0b514h)		;49b6
	cp 002h		;49b9
	jp nz,orden_63		;49bb
	ld a,0ffh		;49be
	ld (0b511h),a		;49c0
	ld a,(0b50dh)		;49c3
	cp 001h		;49c6
	jr z,L_49DF		;49c8
	ld a,(0b510h)		;49ca
	ld b,a			;49cd
	ld a,(0b50eh)		;49ce
	cp b			;49d1
	jr nz,L_4A0A		;49d2
	ld a,(0b50fh)		;49d4
	or b			;49d7
	nop			;49d8
	call nz,L_5209		;49d9
	jp L_4A0A		;49dc
L_49DF:
	push hl			;49df
	ld a,(0b50eh)		;49e0
	ld hl,0b404h		;49e3
	call L_5255		;49e6
	ex de,hl			;49e9
	pop hl			;49ea
	jr c,L_4A0A		;49eb
	call L_51EF		;49ed
	jr c,L_4A0A		;49f0
	ld a,(0b50eh)		;49f2
	inc a			;49f5
	ld (0b50eh),a		;49f6
	ld b,a			;49f9
	ld a,(0b510h)		;49fa
	cp b			;49fd
	jp z,L_4A2B		;49fe
L_4A01:
	call L_4A10		;4a01
	push af			;4a04
	call L_4A51		;4a05
	pop af			;4a08
	ret			;4a09
L_4A0A:
	call orden_63		;4a0a
	jp L_5294		;4a0d
L_4A10:
	call orden_63		;4a10
	jp L_518C		;4a13
L_4A16:
	push hl			;4a16
	call orden_63		;4a17
	call es_orden		;4a1a
	pop hl			;4a1d
	ret c			;4a1e
	cp 025h		;4a1f
	scf			;4a21
	ret z			;4a22
	ld c,001h		;4a23
	cp 005h		;4a25
	ret z			;4a27
	inc c			;4a28
	or a			;4a29
	ret			;4a2a
L_4A2B:
	ld a,(0b548h)		;4a2b
	or a			;4a2e
	jr z,L_4A3B		;4a2f
	cp 002h		;4a31
	jr z,L_4A01		;4a33
	call L_4A16		;4a35
	dec c			;4a38
	jr nz,L_4A01		;4a39
L_4A3B:
	call L_4A16		;4a3b
	jr c,L_4A44		;4a3e
	ld a,c			;4a40
	ld (0b548h),a		;4a41
L_4A44:
	ld a,000h		;4a44
	ld (0b50dh),a		;4a46
	call L_4A10		;4a49
	ld a,001h		;4a4c
	ld (0b50dh),a		;4a4e
L_4A51:
	ld a,(0b50eh)		;4a51
	dec a			;4a54
	ld (0b50eh),a		;4a55
	ret			;4a58
L_4A59:
	push hl			;4a59
	ld hl,0b510h		;4a5a
	ld a,(hl)			;4a5d
	inc (hl)			;4a5e
	pop hl			;4a5f
	ld b,a			;4a60
	ld a,(0b50eh)		;4a61
	inc a			;4a64
	cp b			;4a65
	jp orden_75		;4a66
orden_7A:		; orden 0x7A del guion
	ld a,(0b514h)		;4a69
	cp 002h		;4a6c
	jp nz,L_4A59		;4a6e
	ld a,(0b527h)		;4a71
	or a			;4a74
	jr nz,L_4A98		;4a75
	ld a,(0b50eh)		;4a77
	or a			;4a7a
	ld b,a			;4a7b
	ld a,(0b510h)		;4a7c
	cp b			;4a7f
	jp nz,L_4A0A		;4a80
	ld a,001h		;4a83
	ld (0b527h),a		;4a85
	call L_4734		;4a88
	ldi		;4a8b
	ldi		;4a8d
	push hl			;4a8f
	ld (0b702h),de		;4a90
	pop hl			;4a94
	jp L_5294		;4a95
L_4A98:
	inc hl			;4a98
	inc hl			;4a99
	xor a			;4a9a
	ld (0b545h),a		;4a9b
	ld (0b527h),a		;4a9e
	ld a,000h		;4aa1
	ld (0b548h),a		;4aa3
	ld (0b50dh),a		;4aa6
	call L_518C		;4aa9
	ld a,001h		;4aac
	ld (0b50dh),a		;4aae
	ld a,080h		;4ab1
	ld (0b549h),a		;4ab3
	ret			;4ab6
orden_mala:		; ordenes sin uso (43): error 0x22
	ld a,022h		;4ab7
	jp 0c26ch		;4ab9
orden_00:		; orden 0x00 del guion (el depurador la llama *)
	dec hl			;4abc
	dec hl			;4abd
orden_nada:		; ordenes que no hacen nada (31): ret
	ret			;4abe
orden_09:		; orden 0x09 del guion (el depurador la llama ifkeycs)
	exx			;4abf
	push de			;4ac0
	ld d,000h		;4ac1
	exx			;4ac3
	call L_4ACE		;4ac4
	exx			;4ac7
	pop de			;4ac8
	exx			;4ac9
	ret			;4aca
L_4ACB:
	call guion		;4acb
L_4ACE:
	call es_orden		;4ace
	jr c,L_4ACB		;4ad1
	cp 000h		;4ad3
	ret z			;4ad5
	cp 021h		;4ad6
	jr z,L_4B0D		;4ad8
	cp 022h		;4ada
	jr z,L_4B18		;4adc
	cp 013h		;4ade
	jp z,L_4BA6		;4ae0
	cp 005h		;4ae3
	ret c			;4ae5
	sub 00fh		;4ae6
	cp 00eh		;4ae8
	ret c			;4aea
	jr L_4ACB		;4aeb
orden_66:		; orden 0x66 del guion
	exx			;4aed
	push de			;4aee
	ld d,000h		;4aef
	exx			;4af1
	call guion		;4af2
	exx			;4af5
	ld a,d			;4af6
	pop de			;4af7
	and d			;4af8
	ld d,a			;4af9
	exx			;4afa
	ret			;4afb
orden_69:		; orden 0x69 del guion
	exx			;4afc
	push de			;4afd
	ld d,000h		;4afe
	exx			;4b00
	call guion		;4b01
	exx			;4b04
	ld a,d			;4b05
	neg		;4b06
	pop de			;4b08
	or d			;4b09
	ld d,a			;4b0a
	exx			;4b0b
	ret			;4b0c
L_4B0D:
	inc hl			;4b0d
	inc hl			;4b0e
	exx			;4b0f
	ld a,d			;4b10
	exx			;4b11
	cp 001h		;4b12
	jr nz,L_4B24		;4b14
	jr L_4B21		;4b16
L_4B18:
	inc hl			;4b18
	inc hl			;4b19
	exx			;4b1a
	ld a,d			;4b1b
	exx			;4b1c
	cp 0ffh		;4b1d
	jr nz,L_4B24		;4b1f
L_4B21:
	call L_51AE		;4b21
L_4B24:
	call orden_63		;4b24
	cp 000h		;4b27
	ret z			;4b29
	cp 021h		;4b2a
	jr z,L_4B0D		;4b2c
	cp 022h		;4b2e
	jr z,L_4B18		;4b30
	inc hl			;4b32
	inc hl			;4b33
	cp 013h		;4b34
	ret z			;4b36
	cp 00bh		;4b37
	jr z,L_4B3F		;4b39
	cp 009h		;4b3b
	jr nz,L_4B24		;4b3d
L_4B3F:
	call L_4B44		;4b3f
	jr L_4B24		;4b42
L_4B44:
	call orden_63		;4b44
	cp 000h		;4b47
	ret z			;4b49
	inc hl			;4b4a
	inc hl			;4b4b
	cp 013h		;4b4c
	ret z			;4b4e
	cp 00bh		;4b4f
	jr z,L_4B57		;4b51
	cp 009h		;4b53
	jr nz,L_4B44		;4b55
L_4B57:
	call L_4B44		;4b57
	jr L_4B44		;4b5a
orden_25:		; orden 0x25 del guion (el depurador la llama action)
	exx			;4b5c
	ld d,000h		;4b5d
	exx			;4b5f
	ret			;4b60
orden_5C:		; orden 0x5C del guion (el depurador la llama cmd_load)
	call L_46FC		;4b61
	call lee_palabra		;4b64
	push hl			;4b67
	ld bc,L_4B7C		;4b68
	push bc			;4b6b
	ex de,hl			;4b6c
	ld a,d			;4b6d
	or e			;4b6e
	jr z,L_4B7C		;4b6f
	ld de,07927h		;4b71
	dec hl			;4b74
	add hl,hl			;4b75
	add hl,de			;4b76
	ld e,(hl)			;4b77
	inc hl			;4b78
	ld d,(hl)			;4b79
	ex de,hl			;4b7a
	jp (hl)			;4b7b
L_4B7C:
	pop hl			;4b7c
	ret			;4b7d
orden_59:		; orden 0x59 del guion (el depurador la llama push)
	call lee_palabra		;4b7e
	ld a,(0b50dh)		;4b81
	cp 000h		;4b84
	ret nz			;4b86
L_4B87:
	push de			;4b87
	call L_53A9		;4b88
	pop de			;4b8b
	inc a			;4b8c
	ret z			;4b8d
	jp L_5446		;4b8e
orden_5A:		; orden 0x5A del guion (el depurador la llama wait_spcexe)
	call lee_palabra		;4b91
	ld a,(0b50dh)		;4b94
	cp 000h		;4b97
	ld a,000h		;4b99
	call z,L_5446		;4b9b
	call es_orden		;4b9e
	jr c,orden_5A		;4ba1
	cp 025h		;4ba3
	ret nz			;4ba5
L_4BA6:
	inc hl			;4ba6
	inc hl			;4ba7
orden_0F:		; orden 0x0F/0x67 del guion (el depurador la llama prms_end)
	ret			;4ba8
orden_7B:		; orden 0x7B del guion
	call lee_palabra		;4ba9
	push de			;4bac
	call lee_palabra		;4bad
	ld a,(0b50dh)		;4bb0
	cp 000h		;4bb3
	jp nz,L_41CB		;4bb5
	ld a,e			;4bb8
	pop de			;4bb9
	jp L_5446		;4bba
orden_58:		; orden 0x58 del guion (el depurador la llama bder_set)
	call lee_palabra		;4bbd
	ld a,(0b50dh)		;4bc0
	cp 000h		;4bc3
	ret nz			;4bc5
	ld a,001h		;4bc6
	jp L_5446		;4bc8
orden_68:		; orden 0x68 del guion
	push hl			;4bcb
	call lee_palabra		;4bcc
	call L_4BEA		;4bcf
	dec hl			;4bd2
	dec hl			;4bd3
	call L_5461		;4bd4
	push de			;4bd7
	call lee_palabra		;4bd8
	pop bc			;4bdb
	call L_417D		;4bdc
	pop de			;4bdf
	ccf			;4be0
	jr c,L_4C11		;4be1
	xor a			;4be3
	ld (de),a			;4be4
	inc de			;4be5
	ld (de),a			;4be6
	jp L_4C11		;4be7
L_4BEA:
	call L_4BF2		;4bea
	add a,e			;4bed
	ld e,a			;4bee
	ret nc			;4bef
	inc d			;4bf0
	ret			;4bf1
L_4BF2:
	ld a,(0b514h)		;4bf2
	cp 002h		;4bf5
	jr z,L_4BFD		;4bf7
	ld a,(0b52ah)		;4bf9
	ret			;4bfc
L_4BFD:
	ld a,(0b52ch)		;4bfd
	ret			;4c00
orden_79:		; orden 0x79 del guion
	ld a,(0b545h)		;4c01
	sub 001h		;4c04
	ccf			;4c06
	jr L_4C1A		;4c07
orden_50:		; orden 0x50 del guion (el depurador la llama scene_sub)
	call lee_palabra		;4c09
	call L_53A9		;4c0c
	sub 001h		;4c0f
L_4C11:
	call L_4C1A		;4c11
	call es_orden		;4c14
	jr c,orden_50		;4c17
	ret			;4c19
L_4C1A:
	sbc a,a			;4c1a
	add a,a			;4c1b
	inc a			;4c1c
	exx			;4c1d
	or d			;4c1e
	ld d,a			;4c1f
	exx			;4c20
	ret			;4c21
orden_74:		; orden 0x74 del guion
	push hl			;4c22
	ld hl,0b800h		;4c23
	ld bc,0005fh		;4c26
	call borra		;4c29
	ld hl,0b8a0h		;4c2c
	ld bc,0005fh		;4c2f
	call borra		;4c32
	pop hl			;4c35
	ret			;4c36
orden_52:		; orden 0x52 del guion (el depurador la llama wtalk)
	call lee_palabra		;4c37
	call L_52EA		;4c3a
	push af			;4c3d
	call lee_palabra		;4c3e
	call L_52EA		;4c41
	pop bc			;4c44
	cp b			;4c45
	scf			;4c46
	jr nz,L_4C1A		;4c47
	or a			;4c49
	jr L_4C1A		;4c4a
orden_51:		; orden 0x51 del guion (el depurador la llama key_all_clr)
	call lee_palabra		;4c4c
	call L_52EA		;4c4f
	push af			;4c52
	call lee_palabra		;4c53
	call L_52EA		;4c56
	pop bc			;4c59
	cp b			;4c5a
	jr L_4C1A		;4c5b
orden_6A:		; orden 0x6A del guion
	push hl			;4c5d
	ex de,hl			;4c5e
	ld hl,0b750h		;4c5f
	call L_51EF		;4c62
	pop hl			;4c65
	push af			;4c66
	ccf			;4c67
	ld a,(0b545h)		;4c68
	ld b,000h		;4c6b
	adc a,b			;4c6d
	ld (0b545h),a		;4c6e
	call orden_63		;4c71
	inc hl			;4c74
	inc hl			;4c75
	pop af			;4c76
	jr L_4C1A		;4c77
L_4C79:
	ld hl,0b552h		;4c79
	ld bc,0000ch		;4c7c
	jp borra		;4c7f
orden_62:		; orden 0x62 del guion
	call lee_palabra		;4c82
	ld a,d			;4c85
	inc a			;4c86
	ret z			;4c87
	push hl			;4c88
	call L_4C9C		;4c89
	pop hl			;4c8c
	jr orden_62		;4c8d
L_4C8F:
	ld hl,0b552h		;4c8f
	ld b,004h		;4c92
L_4C94:
	inc hl			;4c94
	inc hl			;4c95
	ld (hl),000h		;4c96
	inc hl			;4c98
	djnz L_4C94		;4c99
	ret			;4c9b
L_4C9C:
	call L_4CF3		;4c9c
	ret z			;4c9f
	push de			;4ca0
	ex de,hl			;4ca1
	ld de,0d300h		;4ca2
	ld bc,00004h		;4ca5
	call L_4CDB		;4ca8
	ld a,(0d302h)		;4cab
	cp 004h		;4cae
	jp nc,L_4CEB		;4cb0
	add a,a			;4cb3
	ld hl,04ce3h		;4cb4
	ld e,a			;4cb7
	ld d,000h		;4cb8
	add hl,de			;4cba
	ld d,(hl)			;4cbb
	inc hl			;4cbc
	ld b,(hl)			;4cbd
	pop hl			;4cbe
	ld c,000h		;4cbf
	ld e,c			;4cc1
	push hl			;4cc2
	call L_4CDB		;4cc3
	ld a,(0d302h)		;4cc6
	ld e,a			;4cc9
	add a,a			;4cca
	add a,e			;4ccb
	ld e,a			;4ccc
	ld d,000h		;4ccd
	ld hl,0b552h		;4ccf
	add hl,de			;4cd2
	pop de			;4cd3
	ld (hl),e			;4cd4
	inc hl			;4cd5
	ld (hl),d			;4cd6
	inc hl			;4cd7
	ld (hl),001h		;4cd8
	ret			;4cda
L_4CDB:
	ld a,01dh		;4cdb
	call fichero_disco		;4cdd
	jp lee_con_cache		;4ce0

; ----------------------------------------------------------------------
; DATOS leido_4CE3: lo nombran f05@4868, f05@4CB4 (8 bytes)
;   0x4ce3..0x4ceb  (8 bytes)
DATA_leido_4CE3:
	defb 0a9h,005h,0aeh,001h,0afh,001h,0b0h,003h	; 4ce3  ........

; ======================================================================
; CODIGO 0x4ceb..0x4f45  (602 bytes)
; ======================================================================


L_4CEB:
	ld a,026h		;4ceb
	call 0c26ch		;4ced
	jp L_41CB		;4cf0
L_4CF3:
	ld b,004h		;4cf3
	ld hl,0b552h		;4cf5
L_4CF8:
	call L_4D04		;4cf8
	jr z,L_4D00		;4cfb
	djnz L_4CF8		;4cfd
	ret			;4cff
L_4D00:
	dec hl			;4d00
	ld (hl),001h		;4d01
	ret			;4d03
L_4D04:
	ld a,(hl)			;4d04
	cp e			;4d05
	inc hl			;4d06
	ld a,(hl)			;4d07
	inc hl			;4d08
	inc hl			;4d09
	ret nz			;4d0a
	cp d			;4d0b
	ret			;4d0c
orden_5F:		; orden 0x5F del guion
	call L_46FC		;4d0d
	call lee_palabra		;4d10
	ld a,(0b50dh)		;4d13
	cp 000h		;4d16
	ret nz			;4d18
L_4D19:
	ld (0b522h),de		;4d19
	ret			;4d1d
orden_60:		; orden 0x60 del guion
	call L_46FC		;4d1e
	call lee_palabra		;4d21
L_4D24:
	ld a,(0b50dh)		;4d24
	cp 000h		;4d27
	ret nz			;4d29
	ld (0b540h),de		;4d2a
	ret			;4d2e
orden_76:		; orden 0x76 del guion
	call L_46FC		;4d2f
	call lee_palabra		;4d32
	ld a,025h		;4d35
	call L_531B		;4d37
	dec hl			;4d3a
	dec hl			;4d3b
	ret c			;4d3c
	jp L_4F7A		;4d3d
orden_38:		; orden 0x38 del guion (el depurador la llama CMD_call)
	call L_4706		;4d40
	dec hl			;4d43
	dec hl			;4d44
	ld de,0ff76h		;4d45
	call L_5461		;4d48
	push hl			;4d4b
	call L_5317		;4d4c
	ex (sp),hl			;4d4f
	inc hl			;4d50
	inc hl			;4d51
	ld de,0ff5eh		;4d52
	call L_5461		;4d55
	pop hl			;4d58
	jp L_4F7A		;4d59
orden_77:		; orden 0x77 del guion
	call L_46F9		;4d5c
	inc hl			;4d5f
	inc hl			;4d60
	call L_739D		;4d61
	ret c			;4d64
	jp L_4F7A		;4d65
orden_75:		; orden 0x75 del guion
	call L_46F9		;4d68
	dec hl			;4d6b
	dec hl			;4d6c
	ld de,0ff77h		;4d6d
	call L_5461		;4d70
	call L_4DBB		;4d73
	jp L_4F7A		;4d76
orden_78:		; orden 0x78 del guion
	ld a,(0b514h)		;4d79
	cp 002h		;4d7c
	call nz,L_46FC		;4d7e
	call lee_palabra		;4d81
	ld a,e			;4d84
	cp 0ffh		;4d85
	jr z,L_4D8C		;4d87
	ld (0b700h),a		;4d89
L_4D8C:
	push hl			;4d8c
	call 0c301h		;4d8d
	pop hl			;4d90
	ld b,a			;4d91
	ld a,(0b700h)		;4d92
	cp b			;4d95
	ld a,001h		;4d96
	call L_4DAA		;4d98
	jr nz,L_4DA4		;4d9b
	ld a,(0b700h)		;4d9d
	ld (0b701h),a		;4da0
	xor a			;4da3
L_4DA4:
	ld de,01010h		;4da4
	jp L_5446		;4da7
L_4DAA:
	push af			;4daa
	ld a,001h		;4dab
	jr z,L_4DB0		;4dad
	xor a			;4daf
L_4DB0:
	ld de,0100ah		;4db0
	call L_5446		;4db3
	pop af			;4db6
	ret			;4db7
orden_57:		; orden 0x57 del guion (el depurador la llama entry)
	call L_46F9		;4db8
L_4DBB:
	call lee_palabra		;4dbb
	ld a,(0b50dh)		;4dbe
	cp 000h		;4dc1
	ret nz			;4dc3
	ld bc,(0b536h)		;4dc4
	ld a,b			;4dc8
	or c			;4dc9
	jp nz,L_4F7A		;4dca
	push hl			;4dcd
	call L_550C		;4dce
	pop hl			;4dd1
	ret			;4dd2
orden_73:		; orden 0x73 del guion
	call L_4706		;4dd3
	call L_41DF		;4dd6
	push hl			;4dd9
	ld hl,0b770h		;4dda
	add hl,bc			;4ddd
	ld a,(hl)			;4dde
	ld (hl),001h		;4ddf
	or a			;4de1
	pop hl			;4de2
	ret nz			;4de3
	ld a,c			;4de4
	cp 010h		;4de5
	ret nc			;4de7
	jr L_4E17		;4de8
orden_65:		; orden 0x65 del guion
	ld a,(0b50dh)		;4dea
	cp 000h		;4ded
	jp nz,L_4BA6		;4def
	call L_4E0E		;4df2
	call es_orden		;4df5
	ret c			;4df8
	ex af,af'			;4df9
	ld a,(0b514h)		;4dfa
	cp 001h		;4dfd
	ret nz			;4dff
	ex af,af'			;4e00
L_4E01:
	cp 07fh		;4e01
	jr z,L_4E0A		;4e03
	cp 082h		;4e05
	jr z,L_4E0A		;4e07
	xor a			;4e09
L_4E0A:
	ld (0dba9h),a		;4e0a
	ret			;4e0d
L_4E0E:
	call L_4E2A		;4e0e
	call L_46FC		;4e11
	call lee_palabra		;4e14
L_4E17:
	ld a,e			;4e17
	or d			;4e18
	jr z,$+18		;4e19
	push hl			;4e1b
	ex de,hl			;4e1c
	call L_4400		;4e1d
	pop hl			;4e20
	jp c,L_4F7A		;4e21
	call es_orden		;4e24
	ret c			;4e27
	jr L_4E01		;4e28
L_4E2A:
	or 0afh		;4e2a
	ld (0b51fh),a		;4e2c
	ret			;4e2f
orden_06:		; orden 0x06 del guion (el depurador la llama set_tims)
	call L_4E41		;4e30
	ld a,b			;4e33
	call L_4104		;4e34
	ld b,a			;4e37
	call L_4EA0		;4e38
	ld bc,00010h		;4e3b
	jp L_52B0		;4e3e
L_4E41:
	ld b,000h		;4e41
	push hl			;4e43
	call L_4E49		;4e44
	pop hl			;4e47
	ret			;4e48
L_4E49:
	push bc			;4e49
	ld bc,01220h		;4e4a
	call L_52BA		;4e4d
	pop bc			;4e50
	ret c			;4e51
	inc b			;4e52
	jr L_4E49		;4e53
orden_07:		; orden 0x07 del guion (el depurador la llama if)
	ld b,(hl)			;4e55
	inc b			;4e56
	call nz,L_4E70		;4e57
	inc hl			;4e5a
	inc hl			;4e5b
	call lee_palabra		;4e5c
	push hl			;4e5f
	call L_52EA		;4e60
	cp b			;4e63
	pop hl			;4e64
	jr c,L_4EB7		;4e65
	ld bc,01120h		;4e67
	call L_52BA		;4e6a
	jp orden_06		;4e6d
L_4E70:
	ld a,(0b50dh)		;4e70
	cp 000h		;4e73
	ret nz			;4e75
	ld (hl),b			;4e76
	ret			;4e77
orden_0A:		; orden 0x0A del guion (el depurador la llama sblk_end)
	call lee_palabra		;4e78
	call L_53A9		;4e7b
	ld b,a			;4e7e
	inc b			;4e7f
	call L_4EA0		;4e80
	ld bc,00014h		;4e83
	jp L_52B0		;4e86
orden_08:		; orden 0x08 del guion (el depurador la llama set_prms)
	ld b,(hl)			;4e89
	inc b			;4e8a
	ld a,(0b50dh)		;4e8b
	cp 000h		;4e8e
	call z,L_4E9E		;4e90
	inc hl			;4e93
	inc hl			;4e94
	call L_4EA0		;4e95
	ld bc,00012h		;4e98
	jp L_52B0		;4e9b
L_4E9E:
	ld (hl),b			;4e9e
	ret			;4e9f
L_4EA0:
	dec b			;4ea0
	jr z,L_4EB2		;4ea1
L_4EA3:
	push bc			;4ea3
	push hl			;4ea4
	call L_4ECE		;4ea5
	jr nc,L_4EB0		;4ea8
	pop hl			;4eaa
	pop af			;4eab
	sub b			;4eac
	ld b,a			;4ead
	jr L_4EA3		;4eae
L_4EB0:
	pop bc			;4eb0
	pop bc			;4eb1
L_4EB2:
	jr L_4EB7		;4eb2
L_4EB4:
	call guion		;4eb4
L_4EB7:
	call es_orden		;4eb7
	jr c,L_4EB4		;4eba
	cp 025h		;4ebc
	ret z			;4ebe
	cp 005h		;4ebf
	ret c			;4ec1
	sub 00fh		;4ec2
	cp 00eh		;4ec4
	ret c			;4ec6
	add a,0efh		;4ec7
	cp 003h		;4ec9
	ret c			;4ecb
	jr L_4EB4		;4ecc
L_4ECE:
	push bc			;4ece
	ld bc,01220h		;4ecf
	call L_52BA		;4ed2
	pop bc			;4ed5
	ret c			;4ed6
	djnz L_4ECE		;4ed7
	ret			;4ed9
orden_44:		; orden 0x44 del guion (el depurador la llama parm)
	ld a,001h		;4eda
	ld (0b50fh),a		;4edc
	call L_4EEA		;4edf
	xor a			;4ee2
	ld (0b50fh),a		;4ee3
	ret			;4ee6
L_4EE7:
	call guion		;4ee7
L_4EEA:
	call es_orden		;4eea
	jr c,L_4EE7		;4eed
	cp 000h		;4eef
	ret z			;4ef1
	cp 045h		;4ef2
	jr nz,L_4EE7		;4ef4
	inc hl			;4ef6
	inc hl			;4ef7
orden_6B:		; orden 0x6B del guion
	ret			;4ef8
orden_7D:		; orden 0x7D del guion
	call L_4718		;4ef9
	push hl			;4efc
	call 0c143h		;4efd
	pop hl			;4f00
	cp 020h		;4f01
	jp nz,L_4F7A		;4f03
	ret			;4f06
orden_64:		; orden 0x64 del guion
	call L_4718		;4f07
	ld a,(0b600h)		;4f0a
	rlca			;4f0d
	jp nz,L_4F7A		;4f0e
	push hl			;4f11
	call L_4F29		;4f12
	call 0c143h		;4f15
	pop hl			;4f18
	cp 020h		;4f19
	jp nz,L_4F7A		;4f1b
	xor a			;4f1e
	ld (0b546h),a		;4f1f
	ld ix,0b600h		;4f22
	jp L_7869		;4f26
L_4F29:
	call L_4638		;4f29
	ret nz			;4f2c
	call L_71CD		;4f2d
	ret nz			;4f30
	ld hl,0b546h		;4f31
	ld a,(hl)			;4f34
	or a			;4f35
	ret nz			;4f36
	ld (hl),001h		;4f37
	ld de,0d300h		;4f39
	ld hl,04f45h		;4f3c
	call L_53A0		;4f3f
	jp L_747C		;4f42

; ----------------------------------------------------------------------
; DATOS leido_4F45: lo nombran f05@4F3C (9 bytes)
;   0x4f45..0x4f4e  (9 bytes)
DATA_leido_4F45:
	defb 053h,050h,041h,043h,045h,04bh,045h,059h,000h	; 4f45  SPACEKEY.

; ======================================================================
; CODIGO 0x4f4e..0x502a  (220 bytes)
; ======================================================================


L_4F4E:
	ld a,e			;4f4e
	or d			;4f4f
	ret z			;4f50
	srl d		;4f51
	rr e		;4f53
	inc de			;4f55
	ld (0b500h),de		;4f56
	jr L_4F7A		;4f5a
orden_6C:		; orden 0x6C del guion
	call L_46FC		;4f5c
	call lee_palabra		;4f5f
	ld bc,(0b500h)		;4f62
	ld a,b			;4f66
	or c			;4f67
	jr z,L_4F4E		;4f68
	dec bc			;4f6a
	ld (0b500h),bc		;4f6b
	ld a,b			;4f6f
	or c			;4f70
	ret z			;4f71
	jr L_4F7A		;4f72
orden_61:		; orden 0x61 del guion
	ld a,(0b514h)		;4f74
	cp 002h		;4f77
	ret z			;4f79
L_4F7A:
	ld a,(0b526h)		;4f7a
	ld c,a			;4f7d
	ld a,(0b514h)		;4f7e
	or c			;4f81
	ld (0b526h),a		;4f82
	ld a,001h		;4f85
	ld (0b50dh),a		;4f87
	ld a,(0b514h)		;4f8a
	cp 001h		;4f8d
	ret nz			;4f8f
	ld sp,(0b51ah)		;4f90
	ret			;4f94
orden_3E:		; orden 0x3E del guion (el depurador la llama wait)
	ret			;4f95
orden_37:		; orden 0x37 del guion (el depurador la llama key_res)
	call L_4706		;4f96
	jp L_5317		;4f99
orden_83:		; orden 0x83 del guion
	ret			;4f9c
orden_6D:		; orden 0x6D del guion
	call L_46FC		;4f9d
	ld de,(0b524h)		;4fa0
	ld (0b560h),de		;4fa4
	ld de,(0b516h)		;4fa8
	ld (0dbc5h),de		;4fac
	ld de,(0b528h)		;4fb0
	ld (0b53ch),de		;4fb4
	push hl			;4fb8
	call 0c7e4h		;4fb9
	pop hl			;4fbc
	jp orden_60		;4fbd
orden_6E:		; orden 0x6E del guion
	ld de,(0b516h)		;4fc0
	ld (0b53ah),de		;4fc4
	jp orden_5F		;4fc8
orden_86:		; orden 0x86 del guion
	call L_4718		;4fcb
	call L_4FDA		;4fce
	ld a,0ffh		;4fd1
	ld (0b56ch),a		;4fd3
	ret			;4fd6
orden_70:		; orden 0x70 del guion
	call L_4718		;4fd7
L_4FDA:
	push hl			;4fda
	pop hl			;4fdb
	ld de,(0b53ch)		;4fdc
	ld bc,00000h		;4fe0
	ld (0b53ch),bc		;4fe3
	ld a,001h		;4fe7
	ld (0b56ch),a		;4fe9
	jp L_4D24		;4fec
orden_71:		; orden 0x71 del guion
	call L_4718		;4fef
	ld de,(0b53ah)		;4ff2
	jp L_4D19		;4ff6
orden_6F:		; orden 0x6F del guion
	call lee_palabra		;4ff9
	push hl			;4ffc
	add hl,de			;4ffd
	dec hl			;4ffe
	dec hl			;4fff
	ld bc,00072h		;5000
	call L_51B8		;5003
	pop hl			;5006
	ret			;5007
orden_80:		; orden 0x80 del guion
	ret			;5008

; ----------------------------------------------------------------------
; ===== EL INTERPRETE DEL GUION: palabras 0xFFxx = orden xx (0x00-0x88) =====
; ----------------------------------------------------------------------
guion:		; ejecuta la orden de (HL): 0x530B dice si es orden; si no, 0x49B6
	call es_orden		;5009
	jp c,L_49B6		;500c
	ld bc,(0b56ah)		;500f
	ld a,h			;5013
	sub b			;5014
	cp c			;5015
	ld a,027h		;5016
	jp nc,0c26ch		;5018
	ld a,(hl)			;501b
	inc hl			;501c
	inc hl			;501d
	cp 089h		;501e
	ld b,a			;5020
	ld a,023h		;5021
	jp nc,0c26ch		;5023
	ld a,b			;5026
	call salta_tabla_guarda		;5027

; ----------------------------------------------------------------------
; DATOS ordenes: las 0x89 ordenes del guion: tabla de saltos (0x5027). Nombres
;   de algunas en el depurador (f44 0x690B) (274 bytes)
;   0x502a..0x513c  (274 bytes)
DATA_ordenes:
	defw 04abch,04abeh,04ab7h,04ab7h,04ab7h,0519ch,04e30h,04e55h	; 502a
	defw 04e89h,04abfh,04e78h,04ab7h,04ab7h,04ab7h,04ab7h,04ba8h	; 503a
	defw 04abeh,04abeh,04abeh,04abeh,04abeh,04abeh,04ab7h,04ab7h	; 504a
	defw 04ab7h,04ab7h,04ab7h,04ab7h,04ab7h,04abeh,04abeh,04abeh	; 505a
	defw 04abeh,04ab7h,04ab7h,0c79eh,04ab7h,04b5ch,04abeh,04ab7h	; 506a
	defw 04ab7h,04ab7h,04ab7h,04abeh,04abeh,04abeh,04abeh,04abeh	; 507a
	defw 04abeh,04abeh,04abeh,0c75ah,04ab7h,04ab7h,04ab7h,04f96h	; 508a
	defw 04d40h,04ab7h,04ab7h,04ab7h,04ab7h,0c75ah,04f95h,04ab7h	; 509a
	defw 04ab7h,04ab7h,04ab7h,04ab7h,04edah,04abeh,04abeh,04abeh	; 50aa
	defw 04ab7h,04ab7h,04ab7h,04ab7h,04ab7h,04ab7h,04abeh,04abeh	; 50ba
	defw 04c09h,04c4ch,04c37h,04ab7h,04ab7h,04ab7h,04ab7h,04db8h	; 50ca
	defw 04bbdh,04b7eh,04b91h,04abeh,04b61h,04abeh,04abeh,04d0dh	; 50da
	defw 04d1eh,04f74h,04c82h,05301h,04f07h,04deah,04aedh,04ba8h	; 50ea
	defw 04bcbh,04afch,04c5dh,04ef8h,04f5ch,04f9dh,04fc0h,04ff9h	; 50fa
	defw 04fd7h,04fefh,04abeh,04dd3h,04c22h,04d68h,04d2fh,04d5ch	; 510a
	defw 04d79h,04c01h,04a69h,04ba9h,041e3h,04ef9h,041e3h,0ca79h	; 511a
	defw 05008h,04abeh,06e15h,04f9ch,05147h,05142h,04fcbh,0513ch	; 512a
	defw 04abeh	; 513a  -> orden_nada

; ======================================================================
; CODIGO 0x513c..0x52a3  (359 bytes)
; ======================================================================


orden_87:		; orden 0x87 del guion
	push hl			;513c
	call 0c86dh		;513d
	pop hl			;5140
	ret			;5141
orden_85:		; orden 0x85 del guion
	xor a			;5142
	ld (0dbbfh),a		;5143
	ret			;5146
orden_84:		; orden 0x84 del guion
	push hl			;5147
	call L_54C3		;5148
	pop hl			;514b
	ret			;514c
L_514D:
	or a			;514d
	scf			;514e
	ret z			;514f
	push af			;5150
	ld a,(0b527h)		;5151
	or a			;5154
	call nz,L_5189		;5155
	jp c,L_41CB		;5158
	pop af			;515b
	sub 030h		;515c
	cp 00ah		;515e
	ccf			;5160
	ret c			;5161
	push af			;5162
	xor a			;5163
	ld (0db15h),a		;5164
	pop af			;5167
	ld (0b509h),a		;5168
	ld hl,0b300h		;516b
	call L_5255		;516e
	ret c			;5171
	ld de,(0b502h)		;5172
	call L_532D		;5176
	call L_5348		;5179
	ld (0b502h),de		;517c
	call L_5344		;5180
	ld hl,0b510h		;5183
	inc (hl)			;5186
	or a			;5187
	ret			;5188
L_5189:
	jp L_552D		;5189
L_518C:
	call es_orden		;518c
	jr c,L_51AE		;518f
	sub 005h		;5191
	cp 00ah		;5193
	jp c,guion		;5195
	jr L_51AE		;5198
L_519A:
	inc hl			;519a
	inc hl			;519b
orden_05:		; orden 0x05 del guion (el depurador la llama set_rnd_tims)
	exx			;519c
	push de			;519d
	exx			;519e
	ld bc,0000fh		;519f
	call L_51B8		;51a2
	ex af,af'			;51a5
	exx			;51a6
	ld a,d			;51a7
	pop de			;51a8
	or a			;51a9
	ld d,a			;51aa
	exx			;51ab
	ex af,af'			;51ac
	ret			;51ad
L_51AE:
	ld bc,00025h		;51ae
	jr L_51B8		;51b1
L_51B3:
	push bc			;51b3
	call guion		;51b4
	pop bc			;51b7
L_51B8:
	call es_orden		;51b8
	jr c,L_51B3		;51bb
	cp c			;51bd
	jr z,L_51EC		;51be
	cp b			;51c0
	jp z,L_52FF		;51c1
	cp 005h		;51c4
	ret c			;51c6
	cp 005h		;51c7
	jr z,L_51DE		;51c9
	sub 00fh		;51cb
	cp 00eh		;51cd
	ret c			;51cf
	add a,0efh		;51d0
	cp 003h		;51d2
	ret c			;51d4
	jr L_51B3		;51d5
L_51D7:
	push bc			;51d7
	call guion		;51d8
	pop bc			;51db
	jr L_51B8		;51dc
L_51DE:
	inc hl			;51de
	inc hl			;51df
	push bc			;51e0
	add a,00ah		;51e1
	ld c,a			;51e3
	ld b,000h		;51e4
	call L_51B8		;51e6
	pop bc			;51e9
	jr L_51B8		;51ea
L_51EC:
	inc hl			;51ec
	inc hl			;51ed
	ret			;51ee
L_51EF:
	ld bc,00025h		;51ef
	push de			;51f2
	push hl			;51f3
	call L_5270		;51f4
	pop hl			;51f7
	pop de			;51f8
	push af			;51f9
	call orden_63		;51fa
	pop af			;51fd
	ret			;51fe
L_51FF:
	ld de,(0b504h)		;51ff
	call L_5340		;5203
	jp L_4910		;5206
L_5209:
	ld bc,(0b56ah)		;5209
	ld a,h			;520d
	sub b			;520e
	cp c			;520f
	ld a,027h		;5210
	jp nc,0c26ch		;5212
	call L_5230		;5215
	ret nc			;5218
	ld de,(0b504h)		;5219
	call L_532D		;521d
	call L_5348		;5220
	ld (0b504h),de		;5223
	call L_5340		;5227
	ld a,001h		;522a
	ld (0b508h),a		;522c
	ret			;522f
L_5230:
	push hl			;5230
	ex de,hl			;5231
	call L_5237		;5232
	pop hl			;5235
	ret			;5236
L_5237:
	ld hl,0b300h		;5237
L_523A:
	call es_orden		;523a
	jr c,L_5247		;523d
	cp 02bh		;523f
	scf			;5241
	ret z			;5242
	inc hl			;5243
	inc hl			;5244
	jr L_523A		;5245
L_5247:
	ld bc,000ffh		;5247
	push de			;524a
	call L_5270		;524b
	pop de			;524e
	ret nc			;524f
	call orden_63		;5250
	jr L_523A		;5253
L_5255:
	ld bc,02b25h		;5255
	call L_5265		;5258
	ret c			;525b
	call es_orden		;525c
	cp 02bh		;525f
	scf			;5261
	ret z			;5262
	or a			;5263
	ret			;5264
L_5265:
	ld d,a			;5265
	or a			;5266
	inc d			;5267
L_5268:
	dec d			;5268
	ret z			;5269
	call L_52F1		;526a
	jr nc,L_5268		;526d
	ret			;526f
L_5270:
	ld a,(de)			;5270
	cp (hl)			;5271
	inc hl			;5272
	inc de			;5273
	ex af,af'			;5274
	ld a,(de)			;5275
	cp (hl)			;5276
	inc hl			;5277
	inc de			;5278
	scf			;5279
	ret nz			;527a
	cp 0ffh		;527b
	jr z,L_5284		;527d
	ex af,af'			;527f
	jr z,L_5270		;5280
	scf			;5282
	ret			;5283
L_5284:
	ld a,c			;5284
	inc a			;5285
	ret z			;5286
	ex af,af'			;5287
	jr nz,L_5290		;5288
	cp c			;528a
	ret z			;528b
	cp b			;528c
	ret z			;528d
	jr L_5270		;528e
L_5290:
	cp c			;5290
	ret z			;5291
	scf			;5292
	ret			;5293
L_5294:
	call es_orden		;5294
	jr c,$+22		;5297
	sub 005h		;5299
	cp 00ah		;529b
	jr nc,$+16		;529d
	add a,005h		;529f
	jr $+57		;52a1

; ----------------------------------------------------------------------
; DATOS suelto_52A3: nadie lo lee ni lo apunta (10 bytes)
;   0x52a3..0x52ad  (10 bytes)
DATA_suelto_52A3:
	defb 001h,013h,000h,018h,008h,001h,00fh,000h,018h,003h	; 52a3  ..........

; ======================================================================
; CODIGO 0x52ad..0x54fe  (593 bytes)
; ======================================================================


L_52AD:
	ld bc,00025h		;52ad
L_52B0:
	call L_52BA		;52b0
	jr c,L_52B7		;52b3
	cp c			;52b5
	ret z			;52b6
L_52B7:
	dec hl			;52b7
	dec hl			;52b8
	ret			;52b9
L_52BA:
	ld a,(hl)			;52ba
	inc hl			;52bb
	ex af,af'			;52bc
	ld a,(hl)			;52bd
	inc hl			;52be
	inc a			;52bf
	jr nz,L_52BA		;52c0
	ex af,af'			;52c2
	cp c			;52c3
	ret z			;52c4
	cp b			;52c5
	jp z,L_52FF		;52c6
	cp 005h		;52c9
	ret c			;52cb
	cp 00fh		;52cc
	jr c,L_52D5		;52ce
	cp 01dh		;52d0
	ret c			;52d2
	jr L_52BA		;52d3
L_52D5:
	call L_52DC		;52d5
	jr L_52BA		;52d8
L_52DA:
	inc hl			;52da
	inc hl			;52db
L_52DC:
	push bc			;52dc
	add a,00ah		;52dd
	ld c,a			;52df
	ld b,000h		;52e0
	call L_52BA		;52e2
	pop bc			;52e5
	ret nc			;52e6
	dec hl			;52e7
	dec hl			;52e8
	ret			;52e9
L_52EA:
	ld a,d			;52ea
	or a			;52eb
	jp nz,L_53A9		;52ec
	ld a,e			;52ef
	ret			;52f0
L_52F1:
	ld a,(hl)			;52f1
	inc hl			;52f2
	ex af,af'			;52f3
	ld a,(hl)			;52f4
	inc hl			;52f5
	inc a			;52f6
	jr nz,L_52F1		;52f7
	ex af,af'			;52f9
	cp c			;52fa
	ret z			;52fb
	cp b			;52fc
	jr nz,L_52F1		;52fd
L_52FF:
	scf			;52ff
	ret			;5300
orden_63:		; orden 0x63 del guion
	inc hl			;5301
	ld a,(hl)			;5302
	inc hl			;5303
	inc a			;5304
	jr nz,orden_63		;5305
	dec hl			;5307
	dec hl			;5308
	ld a,(hl)			;5309
	ret			;530a
es_orden:		; CF = 0 si (HL) es una palabra 0xFFxx (A = xx)
	ld a,(hl)			;530b
	ex af,af'			;530c
	inc hl			;530d
	ld a,(hl)			;530e
	dec hl			;530f
	cp 0ffh		;5310
	scf			;5312
	ret nz			;5313
	ex af,af'			;5314
	or a			;5315
	ret			;5316
L_5317:
	call lee_palabra		;5317
	ld a,(hl)			;531a
L_531B:
	inc hl			;531b
	inc hl			;531c
	push hl			;531d
	exx			;531e
	push de			;531f
	exx			;5320
	ex de,hl			;5321
	push ix		;5322
	call L_61A4		;5324
	pop ix		;5327
	pop de			;5329
	exx			;532a
	pop hl			;532b
	ret			;532c
L_532D:
	ld a,(hl)			;532d
	inc hl			;532e
	ex af,af'			;532f
	ld a,(hl)			;5330
	cp 0ffh		;5331
	jr z,L_533E		;5333
	inc hl			;5335
	ex af,af'			;5336
	ld (de),a			;5337
	inc de			;5338
	ex af,af'			;5339
	ld (de),a			;533a
	inc de			;533b
	jr L_532D		;533c
L_533E:
	dec hl			;533e
	ret			;533f
L_5340:
	ld a,02bh		;5340
	jr L_534A		;5342
L_5344:
	ld a,000h		;5344
	jr L_534A		;5346
L_5348:
	ld a,025h		;5348
L_534A:
	ex af,af'			;534a
	ld a,0ffh		;534b
	ex af,af'			;534d
L_534E:
	ld (de),a			;534e
	inc de			;534f
	ex af,af'			;5350
	ld (de),a			;5351
	inc de			;5352
	ret			;5353
L_5354:
	cp 020h		;5354
	ld de,08140h		;5356
	ret z			;5359
	cp 02ch		;535a
	ld de,08143h		;535c
	ret z			;535f
	push hl			;5360
	sub 030h		;5361
	jp c,L_41CB		;5363
	cp 00ah		;5366
	jr nc,L_5370		;5368
	ld e,a			;536a
	ld hl,0824fh		;536b
	jr L_5382		;536e
L_5370:
	sub 011h		;5370
	cp 020h		;5372
	jr c,L_5378		;5374
	sub 020h		;5376
L_5378:
	cp 01ah		;5378
	ccf			;537a
	jp c,L_41CB		;537b
	ld e,a			;537e
	ld hl,08260h		;537f
L_5382:
	ld d,000h		;5382
	add hl,de			;5384
	ex de,hl			;5385
	pop hl			;5386
	ret			;5387
L_5388:
	push hl			;5388
	ex de,hl			;5389
	jr L_5396		;538a
L_538C:
	push hl			;538c
	ex de,hl			;538d
	cp 00ah		;538e
	jr c,L_5394		;5390
	ld a,009h		;5392
L_5394:
	add a,030h		;5394
L_5396:
	call L_5354		;5396
	ld (hl),e			;5399
	inc hl			;539a
	ld (hl),d			;539b
	inc hl			;539c
	ex de,hl			;539d
	pop hl			;539e
	ret			;539f
L_53A0:
	ld a,(hl)			;53a0
	or a			;53a1
	ret z			;53a2
	call L_5388		;53a3
	inc hl			;53a6
	jr L_53A0		;53a7
L_53A9:
	push hl			;53a9
	ld hl,00234h		;53aa
	or a			;53ad
	sbc hl,de		;53ae
	pop hl			;53b0
	ld a,001h		;53b1
	ret z			;53b3
	push bc			;53b4
	ld c,000h		;53b5
	call L_53C7		;53b7
	pop bc			;53ba
	jr nz,L_53BF		;53bb
	ld a,(de)			;53bd
	ret			;53be
L_53BF:
	ld b,a			;53bf
	ld a,(de)			;53c0
	and b			;53c1
	sub 001h		;53c2
	sbc a,a			;53c4
	cpl			;53c5
	ret			;53c6
L_53C7:
	push hl			;53c7
	call L_53CD		;53c8
	pop hl			;53cb
	ret			;53cc
L_53CD:
	ld a,d			;53cd
	cp 008h		;53ce
	jr z,L_53EC		;53d0
	cp 0fdh		;53d2
	jr z,L_53F9		;53d4
	cp 010h		;53d6
	jr z,L_541E		;53d8
	jp m,L_53E2		;53da
	ld a,024h		;53dd
	jp 0c26ch		;53df
L_53E2:
	ld h,0b8h		;53e2
	call L_5430		;53e4
	ld a,d			;53e7
	sub b			;53e8
	ld d,a			;53e9
	jr L_5404		;53ea
L_53EC:
	ld hl,0bb20h		;53ec
	dec c			;53ef
	ld d,000h		;53f0
	jr nz,L_5404		;53f2
	ld hl,0bb50h		;53f4
	jr L_5404		;53f7
L_53F9:
	ld hl,0bb00h		;53f9
	dec c			;53fc
	ld d,000h		;53fd
	jr nz,L_5404		;53ff
	ld hl,0bb30h		;5401
L_5404:
	xor a			;5404
	ld b,003h		;5405
L_5407:
	srl d		;5407
	rr e		;5409
	rra			;540b
	djnz L_5407		;540c
	rlca			;540e
	rlca			;540f
	rlca			;5410
	and 007h		;5411
	ld b,a			;5413
	ld a,080h		;5414
	inc b			;5416
L_5417:
	rlca			;5417
	djnz L_5417		;5418
	add hl,de			;541a
	ex de,hl			;541b
	or a			;541c
	ret			;541d
L_541E:
	call L_5425		;541e
	add hl,de			;5421
	ex de,hl			;5422
	xor a			;5423
	ret			;5424
L_5425:
	ld a,e			;5425
	cp 080h		;5426
	ld hl,0a8a0h		;5428
	ret c			;542b
	ld hl,0a850h		;542c
	ret			;542f
L_5430:
	ld b,000h		;5430
	cp 004h		;5432
	ld l,000h		;5434
	ret c			;5436
	ld b,004h		;5437
	ld l,060h		;5439
	ret z			;543b
	ld l,070h		;543c
	ld b,005h		;543e
	cp b			;5440
	ret z			;5441
	inc b			;5442
	ld l,080h		;5443
	ret			;5445
L_5446:
	push af			;5446
	ld c,001h		;5447
	call L_53C7		;5449
	pop bc			;544c
	jr nz,L_5452		;544d
	ld a,b			;544f
	ld (de),a			;5450
	ret			;5451
L_5452:
	push af			;5452
	xor a			;5453
	sub b			;5454
	sbc a,a			;5455
	pop bc			;5456
	and b			;5457
	ld c,a			;5458
	ld a,b			;5459
	ex de,hl			;545a
	cpl			;545b
	and (hl)			;545c
	or c			;545d
	ld (hl),a			;545e
	ex de,hl			;545f
	ret			;5460
L_5461:
	ld (hl),e			;5461
	inc hl			;5462
	ld (hl),d			;5463
	inc hl			;5464
	ret			;5465
L_5466:
	ld e,a			;5466
	ld d,0fdh		;5467
	call L_53C7		;5469
	ld de,00030h		;546c
	add hl,de			;546f
	push hl			;5470
	pop hl			;5471
	di			;5472
	ld b,001h		;5473
	call L_5452		;5475
	ei			;5478
	ret			;5479
L_547A:
	ld hl,0b567h		;547a
	call L_5486		;547d
	ld bc,0002fh		;5480
	jp borra		;5483
L_5486:
	di			;5486
	bit 0,(hl)		;5487
	push af			;5489
	set 0,(hl)		;548a
	ld hl,0bb30h		;548c
	ld de,0bb60h		;548f
	pop af			;5492
	jr nz,L_54B5		;5493
	jr L_54AC		;5495
L_5497:
	ld hl,0b567h		;5497
	di			;549a
	res 0,(hl)		;549b
	ld hl,0bb60h		;549d
	ld de,0bb00h		;54a0
	call L_54AC		;54a3
	ld bc,0002fh		;54a6
	jp borra		;54a9
L_54AC:
	ld bc,00030h		;54ac
	push hl			;54af
	ldir		;54b0
	pop hl			;54b2
	ei			;54b3
	ret			;54b4
L_54B5:
	push hl			;54b5
	ld b,030h		;54b6
	ex de,hl			;54b8
L_54B9:
	ld a,(de)			;54b9
	or (hl)			;54ba
	ld (hl),a			;54bb
	inc hl			;54bc
	inc de			;54bd
	djnz L_54B9		;54be
	ei			;54c0
	pop hl			;54c1
	ret			;54c2
L_54C3:
	ld de,(0b53ch)		;54c3
	ld a,d			;54c7
	or e			;54c8
	ret nz			;54c9
	call 0c7dah		;54ca
	ld hl,054feh		;54cd
	ld bc,0bc30h		;54d0
	ld a,007h		;54d3
L_54D5:
	ld e,(hl)			;54d5
	inc hl			;54d6
	ld d,(hl)			;54d7
	inc hl			;54d8
	push hl			;54d9
	ex de,hl			;54da
	ld d,b			;54db
	ld e,c			;54dc
	ldi		;54dd
	ldi		;54df
	ld b,d			;54e1
	ld c,e			;54e2
	pop hl			;54e3
	dec a			;54e4
	jr nz,L_54D5		;54e5
	ld hl,0b800h		;54e7
	ld de,0b900h		;54ea
	ld bc,00100h		;54ed
	ldir		;54f0
	ld hl,0bd80h		;54f2
	ld de,0bd00h		;54f5
	ld bc,00080h		;54f8
	ldir		;54fb
	ret			;54fd

; ----------------------------------------------------------------------
; DATOS leido_54FE: lo nombran f05@54CD (14 bytes)
;   0x54fe..0x550c  (14 bytes)
DATA_leido_54FE:
	defb 028h,0b5h,018h,0b5h,050h,0b5h,05eh,0b5h,064h,0b5h,000h,0b7h,0c9h,0dbh	; 54fe  (...P.^.d.....

; ======================================================================
; CODIGO 0x550c..0x5610  (260 bytes)
; ======================================================================


L_550C:
	ld a,d			;550c
	or e			;550d
	ret z			;550e
	push hl			;550f
	ld hl,(0b50ah)		;5510
	ld (hl),e			;5513
	inc hl			;5514
	ld (hl),d			;5515
	inc hl			;5516
	ld (0b50ah),hl		;5517
	pop hl			;551a
	ret			;551b
L_551C:
	ld de,0bd80h		;551c
	jr L_5524		;551f
L_5521:
	ld de,0bdc0h		;5521
L_5524:
	push hl			;5524
	call L_532D		;5525
	call L_5348		;5528
	pop hl			;552b
	ret			;552c
L_552D:
	call L_562C		;552d
	call L_561F		;5530
	jp c,L_5560		;5533
	push hl			;5536
	push ix		;5537
	call L_7A7D		;5539
	pop ix		;553c
	pop hl			;553e
	ret c			;553f
	cp 00dh		;5540
	jp z,L_5560		;5542
	call L_5583		;5545
	ret c			;5548
	push af			;5549
	ld (ix+011h),000h		;554a
	call L_75B5		;554e
	pop af			;5551
	cp 00dh		;5552
	jr z,L_5560		;5554
	call L_561F		;5556
	push af			;5559
	call L_7A34		;555a
	pop af			;555d
	ccf			;555e
	ret c			;555f
L_5560:
	call L_7A53		;5560
	call L_561F		;5563
	jr c,L_556D		;5566
	ld (hl),02bh		;5568
	inc hl			;556a
	ld (hl),0ffh		;556b
L_556D:
	ld hl,00000h		;556d
	ld (0b740h),hl		;5570
	call L_55F1		;5573
	call L_557D		;5576
	or a			;5579
	jp L_41C9		;557a
L_557D:
	call L_562C		;557d
	jp L_7869		;5580
L_5583:
	cp 021h		;5583
	jr z,L_55AA		;5585
	cp 026h		;5587
	jr z,L_5598		;5589
	cp 008h		;558b
	jr nz,L_55BB		;558d
	ld (hl),051h		;558f
	inc hl			;5591
	ld (hl),081h		;5592
	or a			;5594
	jp L_55E5		;5595
L_5598:
	call L_55E5		;5598
	ret c			;559b
	call L_561F		;559c
	ret c			;559f
	ld a,(hl)			;55a0
	call L_7CB8		;55a1
	jr nz,L_55DF		;55a4
	inc (hl)			;55a6
	inc (hl)			;55a7
	jr L_55DF		;55a8
L_55AA:
	call L_55E5		;55aa
	ret c			;55ad
	call L_561F		;55ae
	ret c			;55b1
	ld a,(hl)			;55b2
	call L_7CAD		;55b3
	jr nz,L_55DF		;55b6
	inc (hl)			;55b8
	jr L_55DF		;55b9
L_55BB:
	cp 0f0h		;55bb
	jr z,L_55CD		;55bd
	cp 023h		;55bf
	jr z,L_55D2		;55c1
	cp 050h		;55c3
	jr nc,L_55D7		;55c5
	add a,01fh		;55c7
	ld d,082h		;55c9
	jr L_55DB		;55cb
L_55CD:
	ld de,089c6h		;55cd
	jr L_55DC		;55d0
L_55D2:
	ld de,0817ch		;55d2
	jr L_55DC		;55d5
L_55D7:
	sub 050h		;55d7
	ld d,083h		;55d9
L_55DB:
	ld e,a			;55db
L_55DC:
	ld (hl),e			;55dc
	inc hl			;55dd
	ld (hl),d			;55de
L_55DF:
	ld hl,0b744h		;55df
	inc (hl)			;55e2
	or a			;55e3
	ret			;55e4
L_55E5:
	ld a,(0b744h)		;55e5
	or a			;55e8
	scf			;55e9
	ret z			;55ea
	dec a			;55eb
	ld (0b744h),a		;55ec
	jr $+48		;55ef
L_55F1:
	xor a			;55f1
	ld de,0b750h		;55f2
	call L_55FB		;55f5
	jp L_5340		;55f8
L_55FB:
	ld b,00fh		;55fb
L_55FD:
	push af			;55fd
	push bc			;55fe
	push de			;55ff
	call L_5622		;5600
	pop de			;5603
	jp c,L_41C9		;5604
	ld c,(hl)			;5607
	inc hl			;5608
	ld b,(hl)			;5609
	inc hl			;560a
	ld a,b			;560b
	cp 083h		;560c
	jr $+5		;560e

; ----------------------------------------------------------------------
; DATOS suelto_5610: nadie lo lee ni lo apunta (3 bytes)
;   0x5610..0x5613  (3 bytes)
DATA_suelto_5610:
	defb 001h,025h,0ffh	; 5610

; ======================================================================
; CODIGO 0x5613..0x56e9  (214 bytes)
; ======================================================================


L_5613:
	ex de,hl			;5613
	ld (hl),c			;5614
	inc hl			;5615
	ld (hl),b			;5616
	inc hl			;5617
	ex de,hl			;5618
	pop bc			;5619
	pop af			;561a
	inc a			;561b
	djnz $-31		;561c
	ret			;561e
L_561F:
	ld a,(0b744h)		;561f
L_5622:
	inc a			;5622
	ld bc,02b36h		;5623
	ld hl,(0b68eh)		;5626
	jp L_5265		;5629
L_562C:
	ld hl,0b680h		;562c
	ld de,0d200h		;562f
	push de			;5632
	pop ix		;5633
	ld bc,00020h		;5635
	ldir		;5638
	ld a,(0d213h)		;563a
	res 6,a		;563d
	set 3,a		;563f
	ld (0d213h),a		;5641
	ret			;5644
L_5645:
	call L_562C		;5645
	call L_561F		;5648
	ret c			;564b
	ld a,(0b745h)		;564c
	inc a			;564f
	ld (0b745h),a		;5650
	rrca			;5653
	ld de,081a4h		;5654
	jr c,L_565A		;5657
	inc de			;5659
L_565A:
	call L_566A		;565a
	ld (ix+011h),000h		;565d
	ld a,(0d213h)		;5661
	and 007h		;5664
	call L_75B5		;5666
	ret			;5669
L_566A:
	ld a,h			;566a
	sub 090h		;566b
	cp 008h		;566d
	ret nc			;566f
	ld (hl),e			;5670
	inc hl			;5671
	ld (hl),d			;5672
	ret			;5673
L_5674:
	ld a,b			;5674
	call L_5685		;5675
	ret c			;5678
	add a,a			;5679
	add a,a			;567a
	add a,a			;567b
	add a,a			;567c
	ld b,a			;567d
	ld a,c			;567e
	call L_5685		;567f
	ret c			;5682
	or b			;5683
	ret			;5684
L_5685:
	sub 01fh		;5685
	cp 03ah		;5687
	jr nc,L_568E		;5689
	sub 030h		;568b
	ret			;568d
L_568E:
	sub 037h		;568e
	cp 010h		;5690
	ccf			;5692
	ret			;5693
L_5694:
	ld de,0b750h		;5694
	ld hl,056e9h		;5697
	ld b,004h		;569a
L_569C:
	ld a,(de)			;569c
	cp (hl)			;569d
	inc hl			;569e
	inc de			;569f
	ret nz			;56a0
	djnz L_569C		;56a1
	ex de,hl			;56a3
	ld bc,00018h		;56a4
	ld de,0d300h		;56a7
	ldir		;56aa
	ld hl,0d300h		;56ac
	ld de,0d340h		;56af
	ld b,006h		;56b2
L_56B4:
	push bc			;56b4
	ld b,(hl)			;56b5
	inc hl			;56b6
	inc hl			;56b7
	ld c,(hl)			;56b8
	inc hl			;56b9
	inc hl			;56ba
	call L_5674		;56bb
	ld (de),a			;56be
	inc de			;56bf
	pop bc			;56c0
	djnz L_56B4		;56c1
	ld hl,0d340h		;56c3
	call L_56DF		;56c6
	ret nz			;56c9
	ld hl,0d341h		;56ca
	call L_56DF		;56cd
	ret nz			;56d0
	ld a,(0d343h)		;56d1
	ld d,a			;56d4
	ld a,(0d341h)		;56d5
	ld e,a			;56d8
	ld a,(0d344h)		;56d9
	jp L_5446		;56dc
L_56DF:
	xor a			;56df
	ld b,003h		;56e0
L_56E2:
	xor (hl)			;56e2
	inc hl			;56e3
	inc hl			;56e4
	djnz L_56E2		;56e5
	or a			;56e7
	ret			;56e8

; ----------------------------------------------------------------------
; DATOS leido_56E9: lo nombran f05@5697 (4 bytes)
;   0x56e9..0x56ed  (4 bytes)
DATA_leido_56E9:
	defb 068h,083h,044h,083h	; 56e9

; ======================================================================
; CODIGO 0x56ed..0x5a3b  (846 bytes)
; ======================================================================


L_56ED:
	call L_5977		;56ed
	call L_5768		;56f0
	ld a,(087e0h)		;56f3
	xor 001h		;56f6
	ld (087e0h),a		;56f8
	ld hl,08880h		;56fb
	jr z,L_5703		;56fe
	ld hl,08080h		;5700
L_5703:
	ld b,060h		;5703
	call L_5998		;5705
	jp L_597D		;5708
L_570B:
	ld hl,L_572C		;570b
	ld (0579ch),hl		;570e
	ld (057d4h),hl		;5711
	call L_5768		;5714
	ld a,(087e0h)		;5717
	xor 001h		;571a
	ld (087e0h),a		;571c
	ld hl,L_57ED		;571f
	ld (0579ch),hl		;5722
	ld hl,L_57FF		;5725
	ld (057d4h),hl		;5728
	ret			;572b
L_572C:
	ld c,h			;572c
	ld a,(hl)			;572d
	inc a			;572e
	jr nz,L_573C		;572f
	ld a,0e0h		;5731
	cp l			;5733
	jr nz,L_573C		;5734
	bit 0,h		;5736
	jr nz,L_573C		;5738
	pop hl			;573a
	ret			;573b
L_573C:
	res 3,h		;573c
	set 2,h		;573e
	ld e,(hl)			;5740
	ld d,08ch		;5741
	xor a			;5743
	ld (hl),a			;5744
	ld (de),a			;5745
	ld h,c			;5746
	ld (hl),a			;5747
	ret			;5748
L_5749:
	ld a,001h		;5749
	ld (0b580h),a		;574b
	ret			;574e
L_574F:
	xor a			;574f
	ld (0b580h),a		;5750
L_5753:
	call L_575B		;5753
	xor a			;5756
	ld (087e0h),a		;5757
	ret			;575a
L_575B:
	ld hl,08000h		;575b
	ld b,000h		;575e
	call L_5998		;5760
	ld b,0c0h		;5763
	jp L_5998		;5765
L_5768:
	call L_59ED		;5768
	ld a,(0b580h)		;576b
	or a			;576e
	call nz,L_574F		;576f
	ld a,(087e0h)		;5772
	xor 001h		;5775
	ld (087e0h),a		;5777
	ld hl,08100h		;577a
	jr z,L_57B5		;577d
	call L_578A		;577f
	ld hl,08080h		;5782
	ld b,060h		;5785
	jp L_5998		;5787
L_578A:
	ld a,(0db7fh)		;578a
	sra a		;578d
	sra a		;578f
	sra a		;5791
	neg		;5793
	add a,l			;5795
	ld l,a			;5796
L_5797:
	ld a,(hl)			;5797
	set 3,h		;5798
	or (hl)			;579a
	call nz,L_57ED		;579b
	res 3,h		;579e
	inc hl			;57a0
	ld a,l			;57a1
	and 01fh		;57a2
	cp 01fh		;57a4
	jr c,L_5797		;57a6
	ld a,l			;57a8
	or 01fh		;57a9
	inc a			;57ab
	ld l,a			;57ac
	jr nz,L_578A		;57ad
	inc h			;57af
	bit 0,h		;57b0
	jr z,L_578A		;57b2
	ret			;57b4
L_57B5:
	set 3,h		;57b5
	call L_57C2		;57b7
	ld hl,08880h		;57ba
	ld b,060h		;57bd
	jp L_5998		;57bf
L_57C2:
	ld a,(0db7fh)		;57c2
	sra a		;57c5
	sra a		;57c7
	sra a		;57c9
	neg		;57cb
	add a,l			;57cd
	ld l,a			;57ce
L_57CF:
	ld a,(hl)			;57cf
	res 3,h		;57d0
	or (hl)			;57d2
	call nz,L_57FF		;57d3
	set 3,h		;57d6
	inc hl			;57d8
	ld a,l			;57d9
	and 01fh		;57da
	cp 01fh		;57dc
	jr c,L_57CF		;57de
	ld a,l			;57e0
	or 01fh		;57e1
	inc a			;57e3
	ld l,a			;57e4
	jr nz,L_57C2		;57e5
	inc h			;57e7
	bit 0,h		;57e8
	jr z,L_57C2		;57ea
	ret			;57ec
L_57ED:
	ld a,(hl)			;57ed
	ld (087e7h),hl		;57ee
	res 3,h		;57f1
	cp (hl)			;57f3
	jr z,L_584A		;57f4
	or a			;57f6
	jp z,L_58AF		;57f7
	ld a,(hl)			;57fa
	set 3,h		;57fb
	jr L_580F		;57fd
L_57FF:
	ld a,(hl)			;57ff
	ld (087e7h),hl		;5800
	set 3,h		;5803
	cp (hl)			;5805
	jr z,L_584A		;5806
	or a			;5808
	jp z,L_58AF		;5809
	ld a,(hl)			;580c
	res 3,h		;580d
L_580F:
	or a			;580f
	jr nz,L_5859		;5810
	call L_58C9		;5812
	ld hl,(087e7h)		;5815
	call L_581F		;5818
	ld hl,(087e7h)		;581b
	ret			;581e
L_581F:
	ld a,(hl)			;581f
	cp 0ffh		;5820
	jp z,L_58ED		;5822
	ld e,a			;5825
	ld d,08dh		;5826
	ld a,(de)			;5828
	bit 6,a		;5829
	jr z,L_5846		;582b
	ld a,(05a42h)		;582d
	or a			;5830
	jr z,L_5846		;5831
	ld a,e			;5833
	call L_426B		;5834
	ld hl,(087e7h)		;5837
	call L_4217		;583a
	call L_429C		;583d
	ld hl,(087e7h)		;5840
	jp L_42AA		;5843
L_5846:
	ld a,e			;5846
	jp L_4255		;5847
L_584A:
	cp 0ffh		;584a
	jp z,L_58ED		;584c
	ld e,a			;584f
	ld d,08dh		;5850
	ld a,(de)			;5852
	bit 6,a		;5853
	ret z			;5855
	jp L_5887		;5856
L_5859:
	ld a,(hl)			;5859
	cp 0ffh		;585a
	jp z,L_58ED		;585c
	ld e,a			;585f
	ld d,08dh		;5860
	ld a,(de)			;5862
	bit 6,a		;5863
	jp nz,L_5887		;5865
	ld a,(087ebh)		;5868
	cp 080h		;586b
	jr nc,L_587C		;586d
	ld a,(de)			;586f
	bit 7,a		;5870
	ld c,h			;5872
	set 2,h		;5873
	res 3,h		;5875
	ld a,(hl)			;5877
	ld h,c			;5878
	call z,L_41FD		;5879
L_587C:
	ld hl,(087e7h)		;587c
	ld a,(hl)			;587f
	call L_4255		;5880
	ld hl,(087e7h)		;5883
	ret			;5886
L_5887:
	ld a,(hl)			;5887
	call L_426B		;5888
	ld a,(05a3ch)		;588b
	or a			;588e
	ret z			;588f
	ld a,(087ebh)		;5890
	cp 080h		;5893
	ld hl,(087e7h)		;5895
	ld d,h			;5898
	res 3,h		;5899
	set 2,h		;589b
	ld a,(hl)			;589d
	ld h,d			;589e
	call L_5963		;589f
	call L_429C		;58a2
	ld hl,(087e7h)		;58a5
	call L_42AA		;58a8
	ld hl,(087e7h)		;58ab
	ret			;58ae
L_58AF:
	ld a,(087ebh)		;58af
	cp 080h		;58b2
	ret nc			;58b4
	ld c,h			;58b5
	set 2,h		;58b6
	res 3,h		;58b8
	ld e,(hl)			;58ba
	xor a			;58bb
	ld (hl),a			;58bc
	ld h,c			;58bd
	ld d,08ch		;58be
	ld (de),a			;58c0
	ld a,e			;58c1
	call L_41FD		;58c2
	ld hl,(087e7h)		;58c5
	ret			;58c8
L_58C9:
	ld a,(087ebh)		;58c9
	cp 080h		;58cc
	ret nc			;58ce
	ld e,l			;58cf
	ld d,08ch		;58d0
	ld b,000h		;58d2
L_58D4:
	ld a,(de)			;58d4
	or a			;58d5
	jr z,L_58DC		;58d6
	inc e			;58d8
	djnz L_58D4		;58d9
	ret			;58db
L_58DC:
	inc a			;58dc
	ld (de),a			;58dd
	ld a,h			;58de
	set 2,h		;58df
	res 3,h		;58e1
	ld (hl),e			;58e3
	ld h,a			;58e4
	ld a,e			;58e5
	call L_4229		;58e6
	ld hl,(087e7h)		;58e9
	ret			;58ec
L_58ED:
	ld c,l			;58ed
	ld a,h			;58ee
	and 001h		;58ef
	ld b,a			;58f1
	ld de,087dfh		;58f2
	ld hl,(08700h)		;58f5
L_58F8:
	dec l			;58f8
	dec l			;58f9
	jr z,L_591B		;58fa
	ld a,(hl)			;58fc
	dec l			;58fd
	cp c			;58fe
	jr nz,L_58F8		;58ff
	ld a,(hl)			;5901
	and 001h		;5902
	cp b			;5904
	jr nz,L_58F8		;5905
	inc l			;5907
	inc l			;5908
	ld a,(hl)			;5909
	exx			;590a
	ld l,a			;590b
	ld h,08dh		;590c
	ld a,(hl)			;590e
	cp 080h		;590f
	exx			;5911
	ld a,(hl)			;5912
	ld (de),a			;5913
	jr z,L_593A		;5914
	dec e			;5916
	dec l			;5917
	dec l			;5918
	jr L_58F8		;5919
L_591B:
	exx			;591b
	ld hl,(087e7h)		;591c
	ld a,(hl)			;591f
	call L_426B		;5920
	exx			;5923
	ld hl,(087e7h)		;5924
	set 2,h		;5927
	res 3,h		;5929
	ld a,(087ebh)		;592b
	cp 080h		;592e
	ld a,(hl)			;5930
	exx			;5931
	ld hl,(087e7h)		;5932
	call L_5963		;5935
	exx			;5938
	inc e			;5939
L_593A:
	ld a,(de)			;593a
	push de			;593b
	call L_5950		;593c
	pop de			;593f
	ld a,e			;5940
	inc e			;5941
	cp 0dfh		;5942
	jr nz,L_593A		;5944
	ld hl,(087e7h)		;5946
	call L_42AA		;5949
	ld hl,(087e7h)		;594c
	ret			;594f
L_5950:
	ld e,a			;5950
	ld d,08dh		;5951
	ld a,(de)			;5953
	bit 6,a		;5954
	ld a,e			;5956
	ld hl,(087e7h)		;5957
	jp z,L_4244		;595a
	call L_426B		;595d
	jp L_429C		;5960
L_5963:
	jp nc,L_4217		;5963
	jp L_41E8		;5966
L_5969:
	ld a,d			;5969
	cp 020h		;596a
	jr c,L_5970		;596c
	ld a,01fh		;596e
L_5970:
	ld (057a5h),a		;5970
	ld (057ddh),a		;5973
	ret			;5976
L_5977:
	ld a,080h		;5977
	ld (087ebh),a		;5979
	ret			;597c
L_597D:
	xor a			;597d
	ld (087ebh),a		;597e
	ret			;5981
L_5982:
	ld de,00040h		;5982
	ld hl,00000h		;5985
	jr L_5990		;5988
L_598A:
	ld hl,00040h		;598a
	ld de,00000h		;598d
L_5990:
	ld bc,00040h		;5990
	ld a,003h		;5993
	jp 0cdf6h		;5995
L_5998:
	xor a			;5998
L_5999:
	ld (hl),a			;5999
	inc l			;599a
	ld (hl),a			;599b
	inc l			;599c
	ld (hl),a			;599d
	inc l			;599e
	ld (hl),a			;599f
	inc l			;59a0
	ld (hl),a			;59a1
	inc l			;59a2
	ld (hl),a			;59a3
	inc l			;59a4
	ld (hl),a			;59a5
	inc l			;59a6
	ld (hl),a			;59a7
	inc hl			;59a8
	djnz L_5999		;59a9
	ret			;59ab
L_59AC:
	ld a,002h		;59ac
	ld (05a3bh),a		;59ae
	ret			;59b1
L_59B2:
	ld a,001h		;59b2
	ld (05a3bh),a		;59b4
	ret			;59b7
L_59B8:
	xor a			;59b8
	ld (05a3bh),a		;59b9
	ret			;59bc
L_59BD:
	ld a,(05a3ch)		;59bd
	or a			;59c0
	ret nz			;59c1
	ld a,e			;59c2
	ld (05a3ch),a		;59c3
	dec a			;59c6
	jr z,L_59CB		;59c7
	ld a,010h		;59c9
L_59CB:
	ld (05a41h),a		;59cb
	ld a,001h		;59ce
	ld (05a42h),a		;59d0
	ld (05a43h),a		;59d3
	ld a,h			;59d6
	sub l			;59d7
	inc a			;59d8
	ld h,a			;59d9
	ld b,a			;59da
	ld (05a3dh),hl		;59db
	ld h,08dh		;59de
L_59E0:
	set 6,(hl)		;59e0
	inc l			;59e2
	djnz L_59E0		;59e3
	ld a,d			;59e5
	ld (05a3fh),a		;59e6
	ld (05a40h),a		;59e9
	ret			;59ec
L_59ED:
	ld a,(05a3ch)		;59ed
	or a			;59f0
	ret z			;59f1
	xor a			;59f2
	ld (05a42h),a		;59f3
	ld hl,05a40h		;59f6
	dec (hl)			;59f9
	ret nz			;59fa
	ld a,(05a3fh)		;59fb
	ld (hl),a			;59fe
	ld hl,(05a3dh)		;59ff
	ld b,h			;5a02
	ld h,08dh		;5a03
	ld a,(05a3ch)		;5a05
	dec a			;5a08
	jr z,L_5A20		;5a09
	ld a,(05a41h)		;5a0b
	or a			;5a0e
	jr z,L_5A31		;5a0f
	dec a			;5a11
	jr nz,L_5A17		;5a12
	ld (05a43h),a		;5a14
L_5A17:
	ld (05a41h),a		;5a17
	ld a,001h		;5a1a
	ld (05a42h),a		;5a1c
	ret			;5a1f
L_5A20:
	ld a,(05a41h)		;5a20
	inc a			;5a23
	and 00fh		;5a24
	jr z,L_5A31		;5a26
	ld (05a41h),a		;5a28
	ld a,001h		;5a2b
	ld (05a42h),a		;5a2d
	ret			;5a30
L_5A31:
	res 6,(hl)		;5a31
	inc l			;5a33
	djnz L_5A31		;5a34
	xor a			;5a36
	ld (05a3ch),a		;5a37
	ret			;5a3a

; ----------------------------------------------------------------------
; DATOS leido_5A3B: lo nombran f05@4287, f05@59AE, f05@59B4, f05@59B9 (1
;   bytes)
;   0x5a3b..0x5a3c  (1 bytes)
DATA_leido_5A3B:
	defb 000h	; 5a3b

; ----------------------------------------------------------------------
; DATOS leido_5A3C: lo nombran f05@588B, f05@59BD, f05@59C3, f05@59ED y 4 mas
;   (1 bytes)
;   0x5a3c..0x5a3d  (1 bytes)
DATA_leido_5A3C:
	defb 000h	; 5a3c

; ----------------------------------------------------------------------
; DATOS leido_5A3D: lo nombran f05@59DB, f05@59FF (2 bytes)
;   0x5a3d..0x5a3f  (2 bytes)
DATA_leido_5A3D:
	defb 000h,000h	; 5a3d

; ----------------------------------------------------------------------
; DATOS leido_5A3F: lo nombran f05@59E6, f05@59FB (1 bytes)
;   0x5a3f..0x5a40  (1 bytes)
DATA_leido_5A3F:
	defb 000h	; 5a3f

; ----------------------------------------------------------------------
; DATOS leido_5A40: lo nombran f05@59E9, f05@59F6 (1 bytes)
;   0x5a40..0x5a41  (1 bytes)
DATA_leido_5A40:
	defb 000h	; 5a40

; ----------------------------------------------------------------------
; DATOS leido_5A41: lo nombran f05@427C, f05@59CB, f05@5A0B, f05@5A17 y 2 mas
;   (1 bytes)
;   0x5a41..0x5a42  (1 bytes)
DATA_leido_5A41:
	defb 000h	; 5a41

; ----------------------------------------------------------------------
; DATOS leido_5A42: lo nombran f05@582D, f05@59D0, f05@59F3, f05@5A1C y 1 mas
;   (1 bytes)
;   0x5a42..0x5a43  (1 bytes)
DATA_leido_5A42:
	defb 000h	; 5a42

; ----------------------------------------------------------------------
; DATOS leido_5A43: lo nombran f05@59D3, f05@5A14, f05@6287 (1 bytes)
;   0x5a43..0x5a44  (1 bytes)
DATA_leido_5A43:
	defb 000h	; 5a43

; ======================================================================
; CODIGO 0x5a44..0x5bd8  (404 bytes)
; ======================================================================


L_5A44:
	ld hl,08e00h		;5a44
	ld bc,001dfh		;5a47
	jp borra		;5a4a
L_5A4D:
	call L_5A68		;5a4d
	ld ix,08e00h		;5a50
	ld b,00fh		;5a54
L_5A56:
	ld a,(ix+000h)		;5a56
	and 07fh		;5a59
	push bc			;5a5b
	call nz,L_6264		;5a5c
	pop bc			;5a5f
	ld de,00020h		;5a60
	add ix,de		;5a63
	djnz L_5A56		;5a65
	ret			;5a67
L_5A68:
	ld a,(0b580h)		;5a68
	or a			;5a6b
	call nz,L_5A44		;5a6c
	ld hl,08702h		;5a6f
	ld (08700h),hl		;5a72
	ret			;5a75
L_5A76:
	ld a,001h		;5a76
L_5A78:
	call L_61EB		;5a78
	jp c,L_5C37		;5a7b
	ld a,(ix+000h)		;5a7e
	cp 080h		;5a81
	jr z,L_5A91		;5a83
	cp 001h		;5a85
	jr z,L_5A95		;5a87
	cp 007h		;5a89
	jr z,L_5A95		;5a8b
	cp 031h		;5a8d
	jr z,L_5A95		;5a8f
L_5A91:
	ld (ix+000h),030h		;5a91
L_5A95:
	ld a,(ix+01dh)		;5a95
	and 010h		;5a98
	ld (ix+01dh),a		;5a9a
	ld (ix+00ch),h		;5a9d
	ld (ix+00bh),l		;5aa0
	ld a,(ix+013h)		;5aa3
	and a			;5aa6
	call z,L_5AAD		;5aa7
	jp L_5AD7		;5aaa
L_5AAD:
	ld d,(ix+00ah)		;5aad
	ld e,(ix+009h)		;5ab0
	ld hl,0000bh		;5ab3
	add hl,de			;5ab6
L_5AB7:
	ld a,(hl)			;5ab7
	inc a			;5ab8
	ld (ix+013h),a		;5ab9
	ret			;5abc
L_5ABD:
	ld a,(0b5d6h)		;5abd
	bit 0,a		;5ac0
	ret nz			;5ac2
	ld hl,09800h		;5ac3
	ld de,(09806h)		;5ac6
	add hl,de			;5aca
L_5ACB:
	ld a,(hl)			;5acb
	cp 0e9h		;5acc
	inc hl			;5ace
	call z,L_5D55		;5acf
	cp 0e0h		;5ad2
	jr nz,L_5ACB		;5ad4
	ret			;5ad6
L_5AD7:
	call L_5B8F		;5ad7
	ld a,(hl)			;5ada
	cp 0e0h		;5adb
	inc hl			;5add
	jp nc,L_5BCB		;5ade
L_5AE1:
	ld (ix+007h),a		;5ae1
	call L_5D20		;5ae4
	ld a,(ix+000h)		;5ae7
	cp 040h		;5aea
	jr z,L_5B2F		;5aec
L_5AEE:
	call L_616E		;5aee
	ret c			;5af1
	ld a,(ix+000h)		;5af2
	cp 007h		;5af5
	jr z,L_5B04		;5af7
	cp 031h		;5af9
	ld a,007h		;5afb
	jr z,L_5B01		;5afd
	ld a,001h		;5aff
L_5B01:
	ld (ix+000h),a		;5b01
L_5B04:
	push de			;5b04
	call lee_palabra		;5b05
	ex (sp),hl			;5b08
	add hl,de			;5b09
	ld (ix+005h),l		;5b0a
	ld (ix+006h),h		;5b0d
	pop hl			;5b10
	call L_41D6		;5b11
	ld (ix+003h),d		;5b14
	ld (ix+004h),e		;5b17
	ld a,b			;5b1a
	and c			;5b1b
	inc a			;5b1c
	jr z,L_5B25		;5b1d
	ld (ix+001h),b		;5b1f
	ld (ix+002h),c		;5b22
L_5B25:
	call L_5B34		;5b25
	ld a,(ix+00dh)		;5b28
	or a			;5b2b
	jr z,L_5AD7		;5b2c
	ret			;5b2e
L_5B2F:
	ld (ix+003h),001h		;5b2f
	ret			;5b33
L_5B34:
	ld a,(ix+013h)		;5b34
	cp 0b4h		;5b37
	jr z,L_5B46		;5b39
	sub 090h		;5b3b
	cp 014h		;5b3d
	jr c,L_5B46		;5b3f
	sub 050h		;5b41
	cp 004h		;5b43
	ret nc			;5b45
L_5B46:
	push hl			;5b46
	ld b,(ix+001h)		;5b47
	ld c,(ix+002h)		;5b4a
	call L_5B5E		;5b4d
	call L_5B6A		;5b50
	call L_5B80		;5b53
	ld (ix+001h),b		;5b56
	ld (ix+002h),c		;5b59
	pop hl			;5b5c
	ret			;5b5d
L_5B5E:
	ld a,(0b5ach)		;5b5e
	add a,b			;5b61
	jr z,L_5B65		;5b62
	ret c			;5b64
L_5B65:
	ld a,(0b5ach)		;5b65
	jr L_5B7B		;5b68
L_5B6A:
	ld a,(0b5ach)		;5b6a
	neg		;5b6d
	ld h,a			;5b6f
	ld a,(0b589h)		;5b70
	srl a		;5b73
	add a,h			;5b75
	ld h,a			;5b76
	ld a,b			;5b77
	add a,d			;5b78
	sub h			;5b79
	ret c			;5b7a
L_5B7B:
	neg		;5b7b
	add a,b			;5b7d
	ld b,a			;5b7e
	ret			;5b7f
L_5B80:
	ld a,(0b5adh)		;5b80
	add a,c			;5b83
	jr z,L_5B87		;5b84
	ret c			;5b86
L_5B87:
	ld a,(0b5adh)		;5b87
	neg		;5b8a
	add a,c			;5b8c
	ld c,a			;5b8d
	ret			;5b8e
L_5B8F:
	ld a,(ix+015h)		;5b8f
	dec a			;5b92
	jr z,L_5B9F		;5b93
	jp p,L_5BA6		;5b95
	ld h,(ix+00ch)		;5b98
	ld l,(ix+00bh)		;5b9b
	ret			;5b9e
L_5B9F:
	ld h,(ix+00fh)		;5b9f
	ld l,(ix+00eh)		;5ba2
	ret			;5ba5
L_5BA6:
	ld h,(ix+011h)		;5ba6
	ld l,(ix+010h)		;5ba9
	ret			;5bac
L_5BAD:
	ld a,(ix+015h)		;5bad
	dec a			;5bb0
	jr z,L_5BBD		;5bb1
	jp p,L_5BC4		;5bb3
	ld (ix+00ch),h		;5bb6
	ld (ix+00bh),l		;5bb9
	ret			;5bbc
L_5BBD:
	ld (ix+00fh),h		;5bbd
	ld (ix+00eh),l		;5bc0
	ret			;5bc3
L_5BC4:
	ld (ix+011h),h		;5bc4
	ld (ix+010h),l		;5bc7
	ret			;5bca

; ----------------------------------------------------------------------
; ===== ANIMACIONES: ordenes de un byte 0xE0-0xFF =====
; ----------------------------------------------------------------------
L_5BCB:
	sub 0e0h		;5bcb
	cp 020h		;5bcd
	ccf			;5bcf
	ret c			;5bd0
	ld bc,0c26ah		;5bd1
	push bc			;5bd4
	call salta_tabla_guarda		;5bd5

; ----------------------------------------------------------------------
; DATOS saltos_5BD8: tabla de saltos detras de la llamada de 0x5BD5 (10
;   palabras) y un byte
;   0x5bd8..0x5bed  (21 bytes)
DATA_saltos_5BD8:
	defb 02ah,05ch,03ch,05ch,058h,05ch,006h,05dh,020h,05dh,02ah,05ch,0cah,05ch,038h,05dh	; 5bd8  *\<\X\.] ]*\.\8]
	defb 03ch,05dh,04fh,05dh,060h	; 5be8

; ----------------------------------------------------------------------
; DATOS saltos_5BED: tabla de saltos detras de la llamada de 0x5BD5 (9
;   palabras) y un byte
;   0x5bed..0x5c00  (19 bytes)
DATA_saltos_5BED:
	defb 05dh,0eeh,05eh,085h,05ch,0a5h,05dh,094h,05fh,0b9h,05fh,0f5h,05eh,08ah,05fh,018h	; 5bed  ].^.\.]._._.^._.
	defb 05ch,064h,060h	; 5bfd

; ----------------------------------------------------------------------
; DATOS saltos_5C00: tabla de saltos detras de la llamada de 0x5BD5 (12
;   palabras)
;   0x5c00..0x5c18  (24 bytes)
DATA_saltos_5C00:
	defb 06bh,060h,081h,060h,084h,060h,038h,05dh,021h,061h,05ch,05ch,06bh,05ch,0f6h,05ch	; 5c00  k`.`.`8]!a\\k\.\
	defb 0d7h,060h,0fch,060h,032h,061h,051h,060h	; 5c10  .`.`2aQ`

; ======================================================================
; CODIGO 0x5c18..0x5c8a  (114 bytes)
; ======================================================================


L_5C18:
	ld a,(hl)			;5c18
	add a,a			;5c19
	inc hl			;5c1a
	push hl			;5c1b
	push ix		;5c1c
	ld hl,0d0fdh		;5c1e
	call suma_hl_a		;5c21
	call 0c76eh		;5c24
	jp L_5F84		;5c27
L_5C2A:
	ld a,(ix+015h)		;5c2a
	or a			;5c2d
	jr z,L_5C37		;5c2e
	dec (ix+015h)		;5c30
	pop bc			;5c33
	jp L_5AD7		;5c34
L_5C37:
	set 1,(ix+01dh)		;5c37
	ret			;5c3b
L_5C3C:
	ld a,(ix+015h)		;5c3c
	cp 002h		;5c3f
	ld a,(hl)			;5c41
	inc hl			;5c42
	ret nc			;5c43
	push af			;5c44
	call L_5BAD		;5c45
	pop af			;5c48
	inc (ix+015h)		;5c49
L_5C4C:
	call L_61EB		;5c4c
	ccf			;5c4f
	ret nc			;5c50
L_5C51:
	call L_5BAD		;5c51
	pop bc			;5c54
	jp L_5AD7		;5c55
L_5C58:
	ld a,(hl)			;5c58
	inc hl			;5c59
	jr L_5C4C		;5c5a
L_5C5C:
	ld (ix+000h),044h		;5c5c
	call L_6157		;5c60
	ld a,(hl)			;5c63
	ld (ix+007h),a		;5c64
L_5C67:
	inc hl			;5c67
	jp L_5BAD		;5c68
L_5C6B:
	push hl			;5c6b
	call 0c5cch		;5c6c
	pop hl			;5c6f
	ld a,(hl)			;5c70
	inc hl			;5c71
	call lee_palabra		;5c72
	ld (0ba14h),de		;5c75
	ld (0b5dah),a		;5c79
	dec a			;5c7c
	jr z,L_5C51		;5c7d
	ld (ix+000h),044h		;5c7f
	jr L_5C51		;5c83
L_5C85:
	ld a,(hl)			;5c85
	inc hl			;5c86
	call salta_tabla_guarda		;5c87

; ----------------------------------------------------------------------
; DATOS saltos_5C8A: tabla de saltos detras de la llamada de 0x5C87 (16
;   palabras)
;   0x5c8a..0x5caa  (32 bytes)
DATA_saltos_5C8A:
	defb 0eeh,064h,0aah,05ch,0b6h,05ch,0c1h,05ch,0cah,05ch,0f4h,064h,0cah,05ch,0cdh,05ch	; 5c8a  .d.\.\.\.\.d.\.\
	defb 048h,065h,0cah,05ch,0dah,05ch,0eah,060h,0cah,05ch,0e2h,05ch,0efh,05ch,07eh,065h	; 5c9a  He.\.\.`.\.\.\~e

; ======================================================================
; CODIGO 0x5caa..0x5daa  (256 bytes)
; ======================================================================


L_5CAA:
	call lee_palabra		;5caa
	ld a,d			;5cad
	sub e			;5cae
	call L_40FE		;5caf
	add a,e			;5cb2
	jp L_5D32		;5cb3
L_5CB6:
	call lee_palabra		;5cb6
	ld (ix+002h),e		;5cb9
	ld (ix+001h),d		;5cbc
	jr $-110		;5cbf
L_5CC1:
	call lee_palabra		;5cc1
	ld (ix+004h),e		;5cc4
	ld (ix+003h),d		;5cc7
L_5CCA:
	jp L_5C51		;5cca
L_5CCD:
	ld a,(hl)			;5ccd
	inc hl			;5cce
	ld d,(hl)			;5ccf
	inc hl			;5cd0
	ld e,(hl)			;5cd1
	inc hl			;5cd2
	push hl			;5cd3
	call 0cd15h		;5cd4
	jp L_5F86		;5cd7
L_5CDA:
	ld a,(hl)			;5cda
	inc hl			;5cdb
	ld (0b5a3h),a		;5cdc
	jp L_5C51		;5cdf
L_5CE2:
	ld b,(hl)			;5ce2
	inc hl			;5ce3
	ld a,(ix+007h)		;5ce4
	inc a			;5ce7
	cp b			;5ce8
	jr c,L_5CEC		;5ce9
	xor a			;5ceb
L_5CEC:
	jp L_5AE1		;5cec
L_5CEF:
	call L_5AB7		;5cef
	inc hl			;5cf2
	jp L_5C51		;5cf3
L_5CF6:
	ld (ix+000h),045h		;5cf6
	call lee_palabra		;5cfa
	ld (ix+002h),e		;5cfd
	ld (ix+007h),d		;5d00
	jp L_5C51		;5d03
L_5D06:
	call L_41D6		;5d06
	ld (ix+016h),e		;5d09
	ld (ix+01ah),c		;5d0c
	ld (ix+019h),d		;5d0f
	ld (ix+017h),b		;5d12
	ld (ix+018h),b		;5d15
	ld a,b			;5d18
	and a			;5d19
	call z,L_62D4		;5d1a
	jp L_5C51		;5d1d
L_5D20:
	ld a,(ix+000h)		;5d20
	cp 007h		;5d23
	jr z,L_5D2F		;5d25
	cp 031h		;5d27
	jr z,L_5D2F		;5d29
	ld a,(hl)			;5d2b
	inc hl			;5d2c
	jr L_5D32		;5d2d
L_5D2F:
	ld a,(ix+012h)		;5d2f
L_5D32:
	ld (ix+00dh),a		;5d32
	jp L_5BAD		;5d35
L_5D38:
	ld c,000h		;5d38
	jr L_5D3E		;5d3a
L_5D3C:
	ld c,001h		;5d3c
L_5D3E:
	ld (ix+000h),041h		;5d3e
	ld b,(hl)			;5d42
	push bc			;5d43
	inc hl			;5d44
	call L_41DF		;5d45
	call L_5BAD		;5d48
	pop hl			;5d4b
	jp L_67A7		;5d4c
L_5D4F:
	call L_5D55		;5d4f
	jp L_5C51		;5d52
L_5D55:
	call L_41DF		;5d55
	ld a,(hl)			;5d58
	inc hl			;5d59
	push hl			;5d5a
	call L_6732		;5d5b
	pop hl			;5d5e
	ret			;5d5f
L_5D60:
	push ix		;5d60
	pop de			;5d62
	push ix		;5d63
	push hl			;5d65
	ld a,(hl)			;5d66
	push hl			;5d67
	push de			;5d68
	push af			;5d69
	call L_6237		;5d6a
	ld (ix+000h),040h		;5d6d
	pop af			;5d71
	ld (ix+002h),a		;5d72
	ld l,a			;5d75
	pop de			;5d76
	ld a,009h		;5d77
	call suma_de_a		;5d79
	ld a,(de)			;5d7c
	ld (ix+009h),a		;5d7d
	inc de			;5d80
	ld a,(de)			;5d81
	ld (ix+00ah),a		;5d82
	ld a,l			;5d85
	add a,0f1h		;5d86
	ld (ix+013h),a		;5d88
	pop hl			;5d8b
	inc hl			;5d8c
	call L_5D98		;5d8d
	pop hl			;5d90
	inc hl			;5d91
	inc hl			;5d92
	pop ix		;5d93
	jp L_5C51		;5d95
L_5D98:
	ld a,(hl)			;5d98
	inc hl			;5d99
	call L_61EB		;5d9a
	ccf			;5d9d
	ret nc			;5d9e
	call L_5BAD		;5d9f
	jp L_5AD7		;5da2
L_5DA5:
	ld a,(hl)			;5da5
	inc hl			;5da6
	call salta_tabla_guarda		;5da7

; ----------------------------------------------------------------------
; DATOS saltos_5DAA: tabla de saltos detras de la llamada de 0x5DA7 (30
;   palabras)
;   0x5daa..0x5de6  (60 bytes)
DATA_saltos_5DAA:
	defb 011h,05eh,011h,05eh,045h,05eh,067h,05eh,026h,05eh,05eh,05fh,060h,05eh,0beh,05eh	; 5daa  .^.^E^g^&^^_`^.^
	defb 093h,05eh,042h,05eh,0cah,05ch,093h,05eh,099h,05eh,0cah,05ch,0ceh,05eh,0e7h,05eh	; 5dba  .^B^.\.^.^.\.^.^
	defb 0e0h,05eh,0cah,05eh,03dh,05eh,036h,05eh,0d5h,05eh,0d9h,05eh,0cah,05ch,0edh,05dh	; 5dca  .^.^=^6^.^.^.\.]
	defb 0f4h,05dh,0adh,05eh,02dh,05eh,0e6h,05dh,0a8h,05eh,09fh,05eh	; 5dda  .].^-^.].^.^

; ======================================================================
; CODIGO 0x5de6..0x60d1  (747 bytes)
; ======================================================================


L_5DE6:
	push hl			;5de6
	call 094afh		;5de7
	jp L_5F86		;5dea
L_5DED:
	xor a			;5ded
	ld (0b5a9h),a		;5dee
	inc a			;5df1
	jr L_5E0B		;5df2
L_5DF4:
	push hl			;5df4
	xor a			;5df5
	ld (0ba00h),a		;5df6
	call L_69CB		;5df9
	call L_7EB2		;5dfc
	ld a,008h		;5dff
	call L_66B7		;5e01
	ld a,001h		;5e04
	ld (0b5a9h),a		;5e06
	pop hl			;5e09
	xor a			;5e0a
L_5E0B:
	ld (0b5d9h),a		;5e0b
	jp L_5C51		;5e0e
L_5E11:
	ld a,(ix+000h)		;5e11
	cp 031h		;5e14
	jr z,L_5E20		;5e16
	cp 007h		;5e18
	ld a,030h		;5e1a
	jr nz,L_5E20		;5e1c
	ld a,031h		;5e1e
L_5E20:
	ld (ix+000h),a		;5e20
	jp L_5C51		;5e23
L_5E26:
	ld (ix+000h),001h		;5e26
	jp L_5C51		;5e2a
L_5E2D:
	push hl			;5e2d
	ld hl,0b000h		;5e2e
	ld bc,05038h		;5e31
	jr L_5EB4		;5e34
L_5E36:
	push hl			;5e36
	call L_6538		;5e37
	jp L_5F86		;5e3a
L_5E3D:
	push hl			;5e3d
	call L_652F		;5e3e
	pop hl			;5e41
L_5E42:
	call L_5E4C		;5e42
L_5E45:
	ld (ix+000h),000h		;5e45
	jp L_5C51		;5e49
L_5E4C:
	ld a,(0b5d5h)		;5e4c
	sub (ix+01eh)		;5e4f
	ld (0b5d5h),a		;5e52
	ld d,(ix+00ah)		;5e55
	ld e,(ix+009h)		;5e58
	ld (0b582h),de		;5e5b
	ret			;5e5f
L_5E60:
	ld (ix+000h),007h		;5e60
	jp L_5C51		;5e64
L_5E67:
	ld e,(hl)			;5e67
	inc hl			;5e68
	push hl			;5e69
	push ix		;5e6a
	ex de,hl			;5e6c
	call L_5E73		;5e6d
	jp L_5F84		;5e70
L_5E73:
	ld ix,08e00h		;5e73
	ld b,00fh		;5e77
L_5E79:
	ld a,(ix+000h)		;5e79
	and 07fh		;5e7c
	jr z,L_5E8B		;5e7e
	push bc			;5e80
	call nz,L_625E		;5e81
	pop bc			;5e84
	jr nz,L_5E8B		;5e85
	ld (ix+000h),000h		;5e87
L_5E8B:
	ld de,00020h		;5e8b
	add ix,de		;5e8e
	djnz L_5E79		;5e90
	ret			;5e92
L_5E93:
	call L_5977		;5e93
	jp L_5C51		;5e96
L_5E99:
	call L_597D		;5e99
	jp L_5C51		;5e9c
L_5E9F:
	push hl			;5e9f
	ld bc,0a068h		;5ea0
	ld hl,00808h		;5ea3
	jr L_5EB4		;5ea6
L_5EA8:
	ld bc,000ech		;5ea8
	jr L_5EB0		;5eab
L_5EAD:
	ld bc,0b078h		;5ead
L_5EB0:
	push hl			;5eb0
	ld hl,00000h		;5eb1
L_5EB4:
	ld a,088h		;5eb4
	ld d,000h		;5eb6
	call 0cdb7h		;5eb8
	jp L_5F86		;5ebb
L_5EBE:
	push hl			;5ebe
	push ix		;5ebf
	call L_5753		;5ec1
	pop ix		;5ec4
	pop hl			;5ec6
	jp L_5E42		;5ec7
L_5ECA:
	ld a,001h		;5eca
	jr L_5ECF		;5ecc
L_5ECE:
	xor a			;5ece
L_5ECF:
	ld (0db1eh),a		;5ecf
	jp L_5C51		;5ed2
L_5ED5:
	ld a,001h		;5ed5
	jr L_5EDA		;5ed7
L_5ED9:
	xor a			;5ed9
L_5EDA:
	ld (0b5d4h),a		;5eda
	jp L_5C51		;5edd
L_5EE0:
	res 6,(ix+01dh)		;5ee0
	jp L_5C51		;5ee4
L_5EE7:
	set 6,(ix+01dh)		;5ee7
	jp L_5C51		;5eeb
L_5EEE:
	push hl			;5eee
	call L_598A		;5eef
	jp L_5F86		;5ef2
L_5EF5:
	ld a,(0b5ach)		;5ef5
	neg		;5ef8
	add a,a			;5efa
	add a,a			;5efb
	ld (05f21h),a		;5efc
	ld a,(0b5adh)		;5eff
	neg		;5f02
	add a,a			;5f04
	add a,a			;5f05
	ld (05f10h),a		;5f06
	ld a,(ix+002h)		;5f09
	add a,a			;5f0c
	add a,a			;5f0d
	add a,(hl)			;5f0e
	sub 000h		;5f0f
	inc hl			;5f11
	ld e,a			;5f12
	ld a,(0b586h)		;5f13
	add a,a			;5f16
	add a,a			;5f17
	add a,e			;5f18
	ld e,a			;5f19
	ld a,(ix+001h)		;5f1a
	add a,a			;5f1d
	add a,a			;5f1e
	add a,(hl)			;5f1f
	sub 000h		;5f20
	inc hl			;5f22
	call L_41DA		;5f23
	ld d,a			;5f26
	ld a,(0b587h)		;5f27
	add a,a			;5f2a
	add a,d			;5f2b
	ld d,a			;5f2c
	push hl			;5f2d
	push ix		;5f2e
	push de			;5f30
	push bc			;5f31
	call L_6216		;5f32
	pop bc			;5f35
	pop de			;5f36
	ld (ix+000h),047h		;5f37
	ld (ix+002h),e		;5f3b
	ld (ix+001h),d		;5f3e
	ld (ix+019h),c		;5f41
	ld (ix+01ah),b		;5f44
	ld (ix+00dh),008h		;5f47
	ld a,002h		;5f4b
	ld (ix+004h),a		;5f4d
	ld (ix+003h),a		;5f50
	call L_7EA3		;5f53
	ld a,001h		;5f56
	ld (0b5abh),a		;5f58
	jp L_5F84		;5f5b
L_5F5E:
	push hl			;5f5e
	push ix		;5f5f
	call L_5753		;5f61
	ld ix,08e00h		;5f64
	ld b,00fh		;5f68
L_5F6A:
	ld a,(ix+000h)		;5f6a
	cp 001h		;5f6d
	jr nz,L_5F75		;5f6f
	ld (ix+000h),000h		;5f71
L_5F75:
	ld de,00020h		;5f75
	add ix,de		;5f78
	djnz L_5F6A		;5f7a
	xor a			;5f7c
	ld (087ebh),a		;5f7d
	inc a			;5f80
	ld (0b5d5h),a		;5f81
L_5F84:
	pop ix		;5f84
L_5F86:
	pop hl			;5f86
	jp L_5C51		;5f87
L_5F8A:
	push hl			;5f8a
	xor a			;5f8b
	ld (0b5d4h),a		;5f8c
	call L_574F		;5f8f
	jr L_5F86		;5f92
L_5F94:
	ld (ix+000h),042h		;5f94
	call L_41DF		;5f98
	ld (ix+001h),c		;5f9b
	ld (ix+002h),b		;5f9e
	ld (ix+003h),e		;5fa1
	ld (ix+004h),d		;5fa4
	call L_41DF		;5fa7
	ld (ix+005h),c		;5faa
	ld (ix+006h),b		;5fad
	ld (ix+007h),e		;5fb0
	ld (ix+018h),d		;5fb3
	jp L_5BAD		;5fb6
L_5FB9:
	push ix		;5fb9
	pop de			;5fbb
	push ix		;5fbc
	ld a,(hl)			;5fbe
	push af			;5fbf
	inc hl			;5fc0
	call L_41DA		;5fc1
	ld a,(hl)			;5fc4
	inc hl			;5fc5
	push hl			;5fc6
	push bc			;5fc7
	push af			;5fc8
	push de			;5fc9
	call L_6216		;5fca
	pop de			;5fcd
	jr c,L_601F		;5fce
	ld a,(de)			;5fd0
	cp 007h		;5fd1
	jr z,L_5FDB		;5fd3
	cp 031h		;5fd5
	jr z,L_5FDB		;5fd7
	ld a,030h		;5fd9
L_5FDB:
	ld (ix+000h),a		;5fdb
	inc de			;5fde
	ld a,(de)			;5fdf
	ld (ix+001h),a		;5fe0
	inc de			;5fe3
	ld a,(de)			;5fe4
	ld (ix+002h),a		;5fe5
	ld a,006h		;5fe8
	call suma_de_a		;5fea
	ld a,(de)			;5fed
	ld (ix+008h),a		;5fee
	inc de			;5ff1
	ld a,(de)			;5ff2
	ld (ix+009h),a		;5ff3
	inc de			;5ff6
	ld a,(de)			;5ff7
	ld (ix+00ah),a		;5ff8
	ld a,014h		;5ffb
	call suma_de_a		;5ffd
	ld a,(de)			;6000
	ld (ix+01eh),a		;6001
	inc de			;6004
	ld a,(de)			;6005
	ld (ix+01fh),a		;6006
	pop af			;6009
	call L_6025		;600a
	pop bc			;600d
	jp c,L_6021		;600e
	pop hl			;6011
	call L_5AB7		;6012
	pop af			;6015
	call L_6032		;6016
L_6019:
	inc hl			;6019
	pop ix		;601a
	jp L_5C51		;601c
L_601F:
	pop af			;601f
	pop bc			;6020
L_6021:
	pop hl			;6021
	pop af			;6022
	jr L_6019		;6023
L_6025:
	call L_61EB		;6025
	ret c			;6028
	ld (ix+00ch),h		;6029
	ld (ix+00bh),l		;602c
	jp L_5AD7		;602f
L_6032:
	and a			;6032
	jr nz,L_603C		;6033
	ld (ix+002h),c		;6035
	ld (ix+001h),b		;6038
	ret			;603b
L_603C:
	ld a,c			;603c
	call L_631E		;603d
	add a,(ix+002h)		;6040
	ld (ix+002h),a		;6043
	ld a,b			;6046
	call L_631E		;6047
	add a,(ix+001h)		;604a
	ld (ix+001h),a		;604d
	ret			;6050
L_6051:
	push ix		;6051
	call lee_palabra		;6053
	push hl			;6056
	ex de,hl			;6057
	call L_6241		;6058
	ld (ix+012h),h		;605b
	pop hl			;605e
	pop ix		;605f
	jp L_5C51		;6061
L_6064:
	ld (ix+000h),002h		;6064
	jp L_640B		;6068
L_606B:
	ld c,(hl)			;606b
	inc hl			;606c
	ld b,(hl)			;606d
	ld e,(ix+004h)		;606e
	ld d,(ix+003h)		;6071
	ld (ix+004h),c		;6074
	ld (ix+003h),b		;6077
	ld (ix+017h),e		;607a
	ld (ix+018h),d		;607d
	inc hl			;6080
L_6081:
	jp L_6475		;6081
L_6084:
	call L_41DF		;6084
	ld a,(05a3ch)		;6087
	and a			;608a
	jp nz,L_5C51		;608b
	push hl			;608e
	ld h,(ix+008h)		;608f
	ld a,c			;6092
	add a,h			;6093
	ld l,a			;6094
	ld a,b			;6095
	add a,h			;6096
	ld h,a			;6097
	dec e			;6098
	bit 0,e		;6099
	jr z,L_60A1		;609b
	set 7,(ix+01dh)		;609d
L_60A1:
	bit 1,e		;60a1
	push af			;60a3
	res 1,e		;60a4
	inc e			;60a6
	call L_60BB		;60a7
	ld a,e			;60aa
	and 003h		;60ab
	ld e,a			;60ad
	call L_59BD		;60ae
	pop af			;60b1
	jr z,L_60B8		;60b2
	xor a			;60b4
	ld (05a3ch),a		;60b5
L_60B8:
	jp L_5F86		;60b8
L_60BB:
	push hl			;60bb
	ld a,e			;60bc
	rra			;60bd
	rra			;60be
	rra			;60bf
	rra			;60c0
	and 003h		;60c1
	ld hl,060d1h		;60c3
	call tabla_palabra		;60c6
	ld (060cdh),hl		;60c9
	call L_59AC		;60cc
	pop hl			;60cf
	ret			;60d0

; ----------------------------------------------------------------------
; DATOS leido_60D1: lo nombran f05@60C3 (6 bytes)
;   0x60d1..0x60d7  (6 bytes)
DATA_leido_60D1:
	defb 0b8h,059h,0ach,059h,0b2h,059h	; 60d1

; ======================================================================
; CODIGO 0x60d7..0x6a0e  (2359 bytes)
; ======================================================================


L_60D7:
	ld a,(hl)			;60d7
	inc hl			;60d8
	and a			;60d9
	jr z,L_60E3		;60da
	set 4,(ix+01dh)		;60dc
	jp L_5C51		;60e0
L_60E3:
	res 4,(ix+01dh)		;60e3
	jp L_5C51		;60e7
L_60EA:
	push hl			;60ea
	ld hl,0b5a3h		;60eb
	dec (hl)			;60ee
	pop hl			;60ef
	jr nz,L_6115		;60f0
	ld a,(0b5a8h)		;60f2
	and a			;60f5
	jr z,L_60FC		;60f6
	set 3,(ix+01dh)		;60f8
L_60FC:
	ld a,(hl)			;60fc
	inc hl			;60fd
	bit 3,(ix+01dh)		;60fe
	call nz,L_610C		;6102
	res 3,(ix+01dh)		;6105
	jp L_5C51		;6109
L_610C:
	call suma_hl_a		;610c
	ld a,001h		;610f
	ld (0b5a8h),a		;6111
	ret			;6114
L_6115:
	res 3,(ix+01dh)		;6115
	xor a			;6119
	ld (0b5a8h),a		;611a
	inc hl			;611d
	jp L_5C51		;611e
L_6121:
	ld a,(hl)			;6121
	inc hl			;6122
L_6123:
	ld e,(hl)			;6123
	inc hl			;6124
	push hl			;6125
	push ix		;6126
	ex de,hl			;6128
	call L_61A4		;6129
	call L_6326		;612c
	jp L_5F84		;612f
L_6132:
	call lee_palabra		;6132
	call L_4136		;6135
L_6138:
	sub d			;6138
	jr nc,L_6138		;6139
	neg		;613b
	dec a			;613d
	add a,e			;613e
	cp (ix+007h)		;613f
	jr nz,L_6149		;6142
	inc a			;6144
	cp d			;6145
	jr c,L_6149		;6146
	xor a			;6148
L_6149:
	ld (ix+007h),a		;6149
	ld a,(hl)			;614c
	ld (ix+00dh),a		;614d
	inc hl			;6150
	call L_5BAD		;6151
	jp L_5AEE		;6154
L_6157:
	ld e,(hl)			;6157
	ld (ix+016h),e		;6158
	inc hl			;615b
	ld a,(hl)			;615c
	ld (ix+017h),a		;615d
	ld (ix+018h),a		;6160
	push hl			;6163
	ld h,a			;6164
	call L_41A1		;6165
	ld (ix+00dh),l		;6168
	pop hl			;616b
	inc hl			;616c
	ret			;616d
L_616E:
	ld l,(ix+007h)		;616e
L_6171:
	ld h,000h		;6171
	add hl,hl			;6173
	ld b,h			;6174
	ld c,l			;6175
	add hl,hl			;6176
	add hl,bc			;6177
	ld d,(ix+00ah)		;6178
	ld e,(ix+009h)		;617b
	push de			;617e
	push hl			;617f
	ex de,hl			;6180
	ld de,00002h		;6181
	add hl,de			;6184
	ld c,(hl)			;6185
	inc hl			;6186
	ld b,(hl)			;6187
	push bc			;6188
	inc hl			;6189
	inc hl			;618a
	inc hl			;618b
	ld a,(hl)			;618c
	inc hl			;618d
	ld h,(hl)			;618e
	ld l,a			;618f
	or a			;6190
	sbc hl,bc		;6191
	ex de,hl			;6193
	pop hl			;6194
	ex (sp),hl			;6195
	ex de,hl			;6196
	dec hl			;6197
	or a			;6198
	sbc hl,de		;6199
	pop hl			;619b
	jp c,L_41CB		;619c
	add hl,de			;619f
	pop de			;61a0
	add hl,de			;61a1
	or a			;61a2
	ret			;61a3
L_61A4:
	ex af,af'			;61a4
	ld ix,08e00h		;61a5
	ld b,00fh		;61a9
L_61AB:
	ld a,(ix+000h)		;61ab
	and 07fh		;61ae
	push bc			;61b0
	call nz,L_61C8		;61b1
	pop bc			;61b4
	bit 2,(ix+01dh)		;61b5
	jr nz,L_61C3		;61b9
	ld de,00020h		;61bb
	add ix,de		;61be
	djnz L_61AB		;61c0
	scf			;61c2
L_61C3:
	res 2,(ix+01dh)		;61c3
	ret			;61c7
L_61C8:
	call L_625E		;61c8
	ret nz			;61cb
	ex af,af'			;61cc
	cp 025h		;61cd
	jr z,L_61DA		;61cf
	ld (ix+014h),a		;61d1
	res 1,(ix+01dh)		;61d4
	ex af,af'			;61d8
	ret			;61d9
L_61DA:
	set 2,(ix+01dh)		;61da
	ld a,(ix+01dh)		;61de
	bit 1,a		;61e1
	jr nz,L_61E8		;61e3
	ex af,af'			;61e5
	or a			;61e6
	ret			;61e7
L_61E8:
	ex af,af'			;61e8
	scf			;61e9
	ret			;61ea
L_61EB:
	push af			;61eb
	ld d,(ix+00ah)		;61ec
	ld e,(ix+009h)		;61ef
	ld hl,00006h		;61f2
	add hl,de			;61f5
	ld a,(hl)			;61f6
	inc hl			;61f7
	ld h,(hl)			;61f8
	ld l,a			;61f9
	add hl,de			;61fa
	pop af			;61fb
L_61FC:
	call L_6205		;61fc
	ret c			;61ff
	cp (hl)			;6200
	inc hl			;6201
	jr nz,L_61FC		;6202
	ret			;6204
L_6205:
	ex af,af'			;6205
L_6206:
	ld a,(hl)			;6206
	inc hl			;6207
	cp 0e5h		;6208
	jr z,L_6213		;620a
	cp 0e0h		;620c
	jr nz,L_6206		;620e
	ex af,af'			;6210
	or a			;6211
	ret			;6212
L_6213:
	ex af,af'			;6213
	scf			;6214
	ret			;6215
L_6216:
	ld hl,08e00h		;6216
	ld b,00fh		;6219
L_621B:
	ld a,(hl)			;621b
	or a			;621c
	jr z,L_622C		;621d
	ld de,00020h		;621f
	add hl,de			;6222
	djnz L_621B		;6223
	scf			;6225
	ret			;6226
L_6227:
	push ix		;6227
	pop hl			;6229
	jr L_622F		;622a
L_622C:
	push hl			;622c
	pop ix		;622d
L_622F:
	ld bc,0001fh		;622f
	call borra		;6232
	or a			;6235
	ret			;6236
L_6237:
	add a,0f0h		;6237
	ld l,a			;6239
	call L_6241		;623a
	jr z,L_6227		;623d
	jr L_6216		;623f
L_6241:
	ld ix,08e00h		;6241
	ld b,00fh		;6245
L_6247:
	ld a,(ix+000h)		;6247
	and 07fh		;624a
	jr z,L_6254		;624c
	push bc			;624e
	call nz,L_625E		;624f
	pop bc			;6252
	ret z			;6253
L_6254:
	ld de,00020h		;6254
	add ix,de		;6257
	djnz L_6247		;6259
	or 0ffh		;625b
	ret			;625d
L_625E:
	ld a,l			;625e
	inc a			;625f
	cp (ix+013h)		;6260
	ret			;6263
L_6264:
	ld a,(ix+000h)		;6264
	cp 047h		;6267
	ret z			;6269
	cp 041h		;626a
	jr z,L_629B		;626c
	cp 042h		;626e
	jp z,L_62AE		;6270
	cp 040h		;6273
	ret z			;6275
L_6276:
	call L_6358		;6276
	call L_62BC		;6279
	call L_6282		;627c
	jp L_6342		;627f
L_6282:
	bit 7,(ix+01dh)		;6282
	ret z			;6286
	ld a,(05a43h)		;6287
	and a			;628a
	ret nz			;628b
	res 7,(ix+01dh)		;628c
	ld (ix+000h),030h		;6290
	ret			;6294
L_6295:
	call L_5AD7		;6295
	jp L_6342		;6298
L_629B:
	call L_67ED		;629b
	ret nc			;629e
L_629F:
	ld (ix+000h),030h		;629f
	jr L_6295		;62a3
L_62A5:
	ld a,(ix+002h)		;62a5
	ld b,(ix+007h)		;62a8
	jp 0d014h		;62ab
L_62AE:
	ld a,(0b5d4h)		;62ae
	and a			;62b1
	ret z			;62b2
	call 0c573h		;62b3
	xor a			;62b6
	ld (0db1eh),a		;62b7
	jr L_629F		;62ba
L_62BC:
	ld a,(ix+016h)		;62bc
	or a			;62bf
	call nz,L_62D0		;62c0
	ld a,(ix+00dh)		;62c3
	or a			;62c6
	ret z			;62c7
	dec a			;62c8
	ld (ix+00dh),a		;62c9
	ret nz			;62cc
	jp L_5AD7		;62cd
L_62D0:
	dec (ix+018h)		;62d0
	ret nz			;62d3
L_62D4:
	dec (ix+016h)		;62d4
	ld a,(ix+000h)		;62d7
	cp 002h		;62da
	jr z,L_62FC		;62dc
	cp 044h		;62de
	jr z,L_6315		;62e0
	ld a,(ix+01ah)		;62e2
	call L_631E		;62e5
	add a,(ix+001h)		;62e8
	ld (ix+001h),a		;62eb
	ld a,(ix+019h)		;62ee
	call L_631E		;62f1
	add a,(ix+002h)		;62f4
	ld (ix+002h),a		;62f7
	jr L_630E		;62fa
L_62FC:
	ld e,(ix+005h)		;62fc
	ld d,(ix+006h)		;62ff
	ld a,(ix+003h)		;6302
	call suma_de_a		;6305
	ld (ix+005h),e		;6308
	ld (ix+006h),d		;630b
L_630E:
	ld a,(ix+017h)		;630e
	ld (ix+018h),a		;6311
	ret			;6314
L_6315:
	ld a,(ix+007h)		;6315
	dec a			;6318
	call 09400h		;6319
	jr L_630E		;631c
L_631E:
	bit 3,a		;631e
	ret z			;6320
	and 007h		;6321
	neg		;6323
	ret			;6325
L_6326:
	ld ix,08e00h		;6326
	ld b,00fh		;632a
L_632C:
	push bc			;632c
	ld a,(ix+000h)		;632d
	and 07fh		;6330
	call nz,L_633E		;6332
	ld de,00020h		;6335
	add ix,de		;6338
	pop bc			;633a
	djnz L_632C		;633b
	ret			;633d
L_633E:
	call L_625E		;633e
	ret nz			;6341
L_6342:
	bit 6,(ix+01dh)		;6342
	ret nz			;6346
	ld a,(ix+014h)		;6347
	and a			;634a
	ret z			;634b
	ld (ix+015h),000h		;634c
	call L_5A78		;6350
	ld (ix+014h),000h		;6353
	ret			;6357
L_6358:
	ld a,(ix+000h)		;6358
	cp 040h		;635b
	jp z,L_66D8		;635d
	cp 045h		;6360
	jp z,L_62A5		;6362
	sub 001h		;6365
	cp 007h		;6367
	ret nc			;6369
	ld d,(ix+001h)		;636a
	ld e,(ix+002h)		;636d
	call L_63EE		;6370
	ld d,(ix+006h)		;6373
	ld e,(ix+005h)		;6376
	ld b,(ix+003h)		;6379
	ld c,(ix+004h)		;637c
	exx			;637f
	ld d,(ix+008h)		;6380
	exx			;6383
	jp L_6387		;6384
L_6387:
	ld a,b			;6387
	or c			;6388
	ret z			;6389
L_638A:
	bit 2,h		;638a
	ret nz			;638c
	push bc			;638d
	push hl			;638e
L_638F:
	ld a,(de)			;638f
	or a			;6390
	jr z,L_639C		;6391
	ld a,(hl)			;6393
	or a			;6394
	jr nz,L_63AF		;6395
L_6397:
	ld a,(de)			;6397
	exx			;6398
	add a,d			;6399
	exx			;639a
L_639B:
	ld (hl),a			;639b
L_639C:
	inc de			;639c
	inc hl			;639d
	djnz L_638F		;639e
	pop hl			;63a0
	ld bc,00020h		;63a1
	add hl,bc			;63a4
	bit 2,h		;63a5
	jp nz,L_41CB		;63a7
	pop bc			;63aa
	dec c			;63ab
	jr nz,L_638A		;63ac
	ret			;63ae
L_63AF:
	push hl			;63af
	ld h,a			;63b0
	ex de,hl			;63b1
	ld a,(hl)			;63b2
	exx			;63b3
	add a,d			;63b4
	exx			;63b5
	ld e,a			;63b6
	ex de,hl			;63b7
	ld a,h			;63b8
	ld h,08dh		;63b9
	bit 7,(hl)		;63bb
	pop hl			;63bd
	jr nz,L_6397		;63be
	cp 0ffh		;63c0
	jr z,L_63C7		;63c2
	call L_63D4		;63c4
L_63C7:
	ld a,(de)			;63c7
	exx			;63c8
	add a,d			;63c9
	exx			;63ca
	call L_63D4		;63cb
	jr z,L_6397		;63ce
	ld a,0ffh		;63d0
	jr L_639B		;63d2
L_63D4:
	push de			;63d4
	push hl			;63d5
	ex de,hl			;63d6
	push de			;63d7
	ld hl,(08700h)		;63d8
	ld d,a			;63db
	ld a,l			;63dc
	dec a			;63dd
	ld a,d			;63de
	pop de			;63df
	jr z,L_63EB		;63e0
	ld (hl),d			;63e2
	inc hl			;63e3
	ld (hl),e			;63e4
	inc hl			;63e5
	ld (hl),a			;63e6
	inc hl			;63e7
	ld (08700h),hl		;63e8
L_63EB:
	pop hl			;63eb
	pop de			;63ec
	ret			;63ed
L_63EE:
	ld a,e			;63ee
	add a,008h		;63ef
	ld l,a			;63f1
	ld h,000h		;63f2
	ld b,h			;63f4
	add hl,hl			;63f5
	add hl,hl			;63f6
	add hl,hl			;63f7
	add hl,hl			;63f8
	add hl,hl			;63f9
	ld a,d			;63fa
	add a,008h		;63fb
	ld c,a			;63fd
	add hl,bc			;63fe
	ld bc,07ff8h		;63ff
	add hl,bc			;6402
	ld a,(087e0h)		;6403
	rrca			;6406
	ret c			;6407
	set 3,h		;6408
	ret			;640a
L_640B:
	call L_6157		;640b
	push hl			;640e
	ld l,(hl)			;640f
	call L_6171		;6410
	jp c,L_41CB		;6413
	call L_646C		;6416
	ld a,(hl)			;6419
	ld (ix+002h),a		;641a
	inc hl			;641d
	ld a,(hl)			;641e
	ld (ix+001h),a		;641f
	ld l,(ix+019h)		;6422
	ld h,(ix+012h)		;6425
	ld a,l			;6428
	or h			;6429
	jr nz,L_6435		;642a
	ld hl,(0b582h)		;642c
	ld (ix+019h),l		;642f
	ld (ix+012h),h		;6432
L_6435:
	ld (ix+005h),l		;6435
	ld (ix+006h),h		;6438
	call L_6462		;643b
	pop hl			;643e
	inc hl			;643f
	push hl			;6440
	push de			;6441
	ld l,(hl)			;6442
	call L_6171		;6443
	jp c,L_41C9		;6446
	call L_646C		;6449
	pop hl			;644c
	call L_6462		;644d
	ld (0b582h),de		;6450
	pop hl			;6454
	inc hl			;6455
	ld a,(hl)			;6456
	ld (ix+004h),a		;6457
	inc hl			;645a
	ld a,(hl)			;645b
	ld (ix+003h),a		;645c
	jp L_5C67		;645f
L_6462:
	ex de,hl			;6462
L_6463:
	push bc			;6463
	ld b,000h		;6464
	ldir		;6466
	pop bc			;6468
	djnz L_6463		;6469
	ret			;646b
L_646C:
	call L_41DA		;646c
	ex de,hl			;646f
	add hl,bc			;6470
	ex de,hl			;6471
	jp L_41DA		;6472
L_6475:
	call lee_palabra		;6475
	ld (0d200h),de		;6478
	ld a,(hl)			;647c
	ld (ix+00dh),a		;647d
	push hl			;6480
	call L_616E		;6481
	jp c,L_41CB		;6484
	ld c,(hl)			;6487
	inc hl			;6488
	ld b,(hl)			;6489
	ex de,hl			;648a
	add hl,bc			;648b
	push hl			;648c
	ld a,(0d200h)		;648d
	ld e,a			;6490
	ld h,(ix+018h)		;6491
	call L_41A1		;6494
	ld a,(0d201h)		;6497
	call suma_hl_a		;649a
	pop de			;649d
	add hl,de			;649e
	ld b,(ix+004h)		;649f
	ld c,(ix+003h)		;64a2
	ld e,(ix+019h)		;64a5
	ld d,(ix+012h)		;64a8
	xor a			;64ab
	ld (0d202h),a		;64ac
	ld a,d			;64af
	or e			;64b0
	jr nz,L_64C2		;64b1
	ld de,(0b582h)		;64b3
	ld (ix+019h),e		;64b7
	ld (ix+012h),d		;64ba
	ld a,001h		;64bd
	ld (0d202h),a		;64bf
L_64C2:
	ld (ix+005h),e		;64c2
	ld (ix+006h),d		;64c5
L_64C8:
	push bc			;64c8
	ld b,000h		;64c9
	push hl			;64cb
	ldir		;64cc
	pop hl			;64ce
	ld a,(ix+018h)		;64cf
	call suma_hl_a		;64d2
	pop bc			;64d5
	djnz L_64C8		;64d6
	ld a,(0d202h)		;64d8
	and a			;64db
	jr z,L_64E2		;64dc
	ld (0b582h),de		;64de
L_64E2:
	pop hl			;64e2
	ld a,(ix+00dh)		;64e3
	and a			;64e6
	jp nz,L_5C67		;64e7
	inc hl			;64ea
	jp L_5C51		;64eb
L_64EE:
	call L_64FA		;64ee
	jp L_6123		;64f1
L_64F4:
	call L_64FA		;64f4
	jp L_5C4C		;64f7
L_64FA:
	ld a,(hl)			;64fa
	inc hl			;64fb
	ld e,l			;64fc
	ld d,h			;64fd
	push af			;64fe
	call suma_de_a		;64ff
	pop af			;6502
	ld (L_6512+1),a		;6503
	call L_40FE		;6506
	ld (0651fh),a		;6509
	cp (ix+012h)		;650c
	jr nz,L_6512		;650f
	inc a			;6511
L_6512:
	cp 000h		;6512
	jp m,L_6518		;6514
	xor a			;6517
L_6518:
	ld (ix+012h),a		;6518
	ld (0651fh),a		;651b
	ld a,000h		;651e
	call suma_hl_a		;6520
	ld a,(hl)			;6523
	ex de,hl			;6524
	ret			;6525
L_6526:
	push hl			;6526
	ld hl,0b000h		;6527
	ld bc,05038h		;652a
	jr L_653F		;652d
L_652F:
	push hl			;652f
	ld hl,01010h		;6530
	ld bc,08858h		;6533
	jr L_653F		;6536
L_6538:
	push hl			;6538
	ld hl,02010h		;6539
	ld bc,07050h		;653c
L_653F:
	ld a,088h		;653f
	ld d,000h		;6541
	call 0cdb7h		;6543
	pop hl			;6546
	ret			;6547
L_6548:
	call lee_palabra		;6548
	sla e		;654b
	sla e		;654d
	sla e		;654f
	sla d		;6551
	sla d		;6553
	ld a,(hl)			;6555
	add a,a			;6556
	add a,a			;6557
	add a,a			;6558
	ld c,a			;6559
	inc hl			;655a
	ld a,(hl)			;655b
	add a,a			;655c
	add a,a			;655d
	ld b,a			;655e
	inc hl			;655f
	push de			;6560
	push bc			;6561
	call lee_palabra		;6562
	ld (06579h),hl		;6565
	sla e		;6568
	sla e		;656a
	sla e		;656c
	sla d		;656e
	sla d		;6570
	pop bc			;6572
	pop hl			;6573
	xor a			;6574
	call 0cdf6h		;6575
	ld hl,00000h		;6578
	jp L_5C51		;657b
L_657E:
	call L_41D6		;657e
	push hl			;6581
	ld hl,00000h		;6582
	ld a,001h		;6585
	call 0cdf6h		;6587
	pop hl			;658a
	jp L_5C51		;658b
L_658E:
	ld l,00dh		;658e
	call L_6241		;6590
	call L_5E4C		;6593
	jp L_575B		;6596
L_6599:
	push af			;6599
	push bc			;659a
	push de			;659b
	call L_65C1		;659c
	pop de			;659f
	pop bc			;65a0
	pop af			;65a1
L_65A2:
	call L_65B1		;65a2
L_65A5:
	ld de,07c00h		;65a5
	ld hl,0d200h		;65a8
	ld bc,00400h		;65ab
	jp 0cc3ch		;65ae
L_65B1:
	call L_6611		;65b1
	call L_661E		;65b4
L_65B7:
	push bc			;65b7
	push de			;65b8
	call L_65D6		;65b9
	pop de			;65bc
	pop bc			;65bd
	djnz L_65B7		;65be
	ret			;65c0
L_65C1:
	ld hl,07c00h		;65c1
	ld de,0d200h		;65c4
	ld bc,00400h		;65c7
	jp 0cc1eh		;65ca
L_65CD:
	ld hl,0d200h		;65cd
	ld bc,003ffh		;65d0
	jp borra		;65d3
L_65D6:
	push hl			;65d6
	call L_65E9		;65d7
	pop hl			;65da
	inc hl			;65db
	exx			;65dc
	dec e			;65dd
	exx			;65de
	ret nz			;65df
	exx			;65e0
	ld e,010h		;65e1
	exx			;65e3
	ld de,000f0h		;65e4
	add hl,de			;65e7
	ret			;65e8
L_65E9:
	push af			;65e9
	call L_660D		;65ea
	pop af			;65ed
	ld d,a			;65ee
	call L_6608		;65ef
	ld a,c			;65f2
	and a			;65f3
	jr z,L_65FF		;65f4
L_65F6:
	call L_660D		;65f6
	call L_6608		;65f9
	dec c			;65fc
	jr nz,L_65F6		;65fd
L_65FF:
	ld a,e			;65ff
	and a			;6600
	ld e,d			;6601
	ld d,a			;6602
	call nz,L_660D		;6603
	ld a,e			;6606
	ret			;6607
L_6608:
	ld a,010h		;6608
	jp suma_hl_a		;660a
L_660D:
	ld a,d			;660d
L_660E:
	or (hl)			;660e
	ld (hl),a			;660f
	ret			;6610
L_6611:
	and a			;6611
	ld l,a			;6612
	ld a,0a6h		;6613
	jr nz,L_6619		;6615
	ld a,0b6h		;6617
L_6619:
	ld (l660eh),a		;6619
	ld a,l			;661c
	ret			;661d
L_661E:
	push af			;661e
	ld a,e			;661f
	exx			;6620
	and 00fh		;6621
	sub 010h		;6623
	neg		;6625
	ld e,a			;6627
	exx			;6628
	ld a,b			;6629
	exx			;662a
	ld b,a			;662b
	exx			;662c
	ld b,c			;662d
	ld c,a			;662e
	push bc			;662f
	ld a,e			;6630
	and 030h		;6631
	add a,a			;6633
	bit 3,e		;6634
	jr z,L_6639		;6636
	inc a			;6638
L_6639:
	ld c,a			;6639
	ld a,d			;663a
	and 0f8h		;663b
	srl a		;663d
	srl a		;663f
	push de			;6641
	ld d,c			;6642
	ld c,e			;6643
	ld e,d			;6644
	ld d,000h		;6645
	ld l,a			;6647
	ld h,d			;6648
	add hl,de			;6649
	add hl,hl			;664a
	add hl,hl			;664b
	add hl,hl			;664c
	ld a,c			;664d
	and 007h		;664e
	ld e,a			;6650
	ld d,000h		;6651
	add hl,de			;6653
	ld de,0d200h		;6654
	add hl,de			;6657
	pop de			;6658
	ld a,d			;6659
	and 007h		;665a
	sub 007h		;665c
	neg		;665e
	ld c,a			;6660
	exx			;6661
	ld c,a			;6662
	xor a			;6663
L_6664:
	scf			;6664
	rla			;6665
	dec c			;6666
	jp m,L_6672		;6667
	djnz L_6664		;666a
L_666C:
	or a			;666c
	rla			;666d
	dec c			;666e
	jp p,L_666C		;666f
L_6672:
	exx			;6672
	ld d,a			;6673
	ld e,000h		;6674
	ld a,c			;6676
	pop bc			;6677
	inc a			;6678
	sub c			;6679
	ld c,000h		;667a
	jr nc,L_66A6		;667c
	neg		;667e
	cp 008h		;6680
	jr c,L_669B		;6682
	ld e,000h		;6684
	rra			;6686
	rr e		;6687
	rra			;6689
	rr e		;668a
	rra			;668c
	rr e		;668d
	rr e		;668f
	rr e		;6691
	rr e		;6693
	rr e		;6695
	rr e		;6697
	ld c,a			;6699
	ld a,e			;669a
L_669B:
	and a			;669b
	ld e,000h		;669c
	jr z,L_66A6		;669e
L_66A0:
	scf			;66a0
	rr e		;66a1
	dec a			;66a3
	jr nz,L_66A0		;66a4
L_66A6:
	pop af			;66a6
	dec a			;66a7
	ret m			;66a8
	push af			;66a9
	ld a,e			;66aa
	and a			;66ab
	jr z,L_66AF		;66ac
	cpl			;66ae
L_66AF:
	ld e,a			;66af
	ld a,d			;66b0
	cpl			;66b1
	ld d,a			;66b2
	pop af			;66b3
	ret			;66b4
L_66B5:
	ld a,008h		;66b5
L_66B7:
	ld hl,07a40h		;66b7
	ld bc,00180h		;66ba
	jp 0cc52h		;66bd
L_66C0:
	ld ix,08e00h		;66c0
	ld b,00fh		;66c4
L_66C6:
	ld a,(ix+000h)		;66c6
	cp 040h		;66c9
	push bc			;66cb
	call z,L_6276		;66cc
	pop bc			;66cf
	ld de,00020h		;66d0
	add ix,de		;66d3
	djnz L_66C6		;66d5
	ret			;66d7
L_66D8:
	ld a,(ix+003h)		;66d8
	and a			;66db
	ret z			;66dc
	ld (ix+003h),000h		;66dd
	ld a,(ix+002h)		;66e1
	ld b,(ix+007h)		;66e4
	di			;66e7
	xor 008h		;66e8
	push af			;66ea
	ld a,b			;66eb
	xor 008h		;66ec
	ld b,a			;66ee
	ld hl,07b80h		;66ef
	ld a,b			;66f2
	add a,l			;66f3
	ld l,a			;66f4
	ld a,(00007h)		;66f5
	inc a			;66f8
	ld c,a			;66f9
	ld a,h			;66fa
	rlca			;66fb
	rlca			;66fc
	rlca			;66fd
	and 007h		;66fe
	out (c),a		;6700
	ld a,08eh		;6702
	out (c),a		;6704
	ld a,l			;6706
	sla a		;6707
	out (c),a		;6709
	ld a,h			;670b
	rl a		;670c
	and 03fh		;670e
	out (c),a		;6710
	ld a,(00006h)		;6712
	ld c,a			;6715
	in d,(c)		;6716
	push af			;6718
	pop af			;6719
	in e,(c)		;671a
	pop bc			;671c
	ld a,(00007h)		;671d
	inc a			;6720
	ld c,a			;6721
	out (c),b		;6722
	ld a,090h		;6724
	out (c),a		;6726
	inc c			;6728
	nop			;6729
	out (c),d		;672a
	push af			;672c
	pop af			;672d
	out (c),e		;672e
	ei			;6730
	ret			;6731
L_6732:
	push bc			;6732
	push de			;6733
	push af			;6734
	xor a			;6735
	ld (0ba00h),a		;6736
	call L_69E5		;6739
	pop af			;673c
	pop de			;673d
	pop bc			;673e
	ld (0b5b1h),a		;673f
	ld a,d			;6742
	and a			;6743
	jr z,L_6747		;6744
	inc d			;6746
L_6747:
	ld a,e			;6747
	and a			;6748
	jr z,L_674C		;6749
	inc e			;674b
L_674C:
	ld h,c			;674c
	ld l,000h		;674d
	ld c,l			;674f
	ld (0b5b3h),hl		;6750
	ld (0b5b5h),bc		;6753
	ld h,e			;6757
	ld e,l			;6758
	ld (0b5b7h),hl		;6759
	ld (0b5b9h),de		;675c
	ld a,(0b5b1h)		;6760
	cp 002h		;6763
	call c,L_66B5		;6765
	ld de,(0b586h)		;6768
	ld bc,(0b588h)		;676c
	ld a,b			;6770
	add a,d			;6771
	ld b,a			;6772
	ld a,c			;6773
	add a,e			;6774
	ld c,a			;6775
	cp 00fh		;6776
	jr nc,L_677C		;6778
	ld c,00fh		;677a
L_677C:
	ld a,b			;677c
	cp 02dh		;677d
	jr nc,L_6783		;677f
	ld b,02ch		;6781
L_6783:
	ld de,00000h		;6783
	sla c		;6786
	sla c		;6788
	sla b		;678a
	ld a,(0b5b1h)		;678c
	cp 002h		;678f
	ret z			;6791
	jr nc,L_6799		;6792
	call L_6599		;6794
	jr L_679C		;6797
L_6799:
	call L_65C1		;6799
L_679C:
	ld a,(0b5b1h)		;679c
	and 07fh		;679f
	ld (0b5b1h),a		;67a1
	jp L_6835		;67a4
L_67A7:
	ld a,001h		;67a7
	ld (0b585h),a		;67a9
	ld (0b5b1h),hl		;67ac
	push de			;67af
	ld a,(0b5b4h)		;67b0
	ld l,a			;67b3
	ld a,(0b5b6h)		;67b4
	ld h,a			;67b7
	ld e,c			;67b8
	ld d,b			;67b9
	call L_6867		;67ba
	ld (0b5bbh),hl		;67bd
	ld (0b5bdh),de		;67c0
	pop de			;67c4
	ld a,(0b5b8h)		;67c5
	ld l,a			;67c8
	ld a,(0b5bah)		;67c9
	ld h,a			;67cc
	inc d			;67cd
	inc e			;67ce
	call L_6867		;67cf
	ld (0b5bfh),hl		;67d2
	ld (0b5c1h),de		;67d5
	ld a,(0b5b2h)		;67d9
	and a			;67dc
	ld b,001h		;67dd
	jr z,L_67E8		;67df
	ld b,a			;67e1
	ld a,001h		;67e2
L_67E4:
	add a,a			;67e4
	djnz L_67E4		;67e5
	ld b,a			;67e7
L_67E8:
	ld a,b			;67e8
	ld (0b5b2h),a		;67e9
	ret			;67ec
L_67ED:
	call L_689F		;67ed
	call L_6808		;67f0
	call L_68A4		;67f3
	call L_68B5		;67f6
	or a			;67f9
	ld hl,0b5b2h		;67fa
	dec (hl)			;67fd
	ret nz			;67fe
	xor a			;67ff
	ld (0b585h),a		;6800
	call L_69E5		;6803
	scf			;6806
	ret			;6807
L_6808:
	ld hl,(0b5b3h)		;6808
	ld de,(0b5bbh)		;680b
	add hl,de			;680f
	ld (0b5b3h),hl		;6810
	ld hl,(0b5b5h)		;6813
	ld de,(0b5bdh)		;6816
	add hl,de			;681a
	ld (0b5b5h),hl		;681b
	ld hl,(0b5b7h)		;681e
	ld de,(0b5bfh)		;6821
	add hl,de			;6825
	ld (0b5b7h),hl		;6826
	ld hl,(0b5b9h)		;6829
	ld de,(0b5c1h)		;682c
	add hl,de			;6830
	ld (0b5b9h),hl		;6831
	ret			;6834
L_6835:
	call L_6854		;6835
	ld a,(0b5b1h)		;6838
	ld l,a			;683b
	ld a,b			;683c
	and a			;683d
	ret z			;683e
	ld a,c			;683f
	and a			;6840
	ret z			;6841
	ld a,l			;6842
	xor 001h		;6843
	jp L_65A2		;6845
L_6848:
	ld a,b			;6848
	and a			;6849
	ret z			;684a
	ld a,c			;684b
	and a			;684c
	ret z			;684d
	ld a,l			;684e
	xor 001h		;684f
	jp L_65B1		;6851
L_6854:
	ld a,(0b5b4h)		;6854
	ld e,a			;6857
	ld a,(0b5b8h)		;6858
	sub e			;685b
	ld c,a			;685c
	ld a,(0b5b6h)		;685d
	ld d,a			;6860
	ld a,(0b5bah)		;6861
	sub d			;6864
	ld b,a			;6865
	ret			;6866
L_6867:
	ld b,h			;6867
	ld c,l			;6868
	ld a,b			;6869
	sub d			;686a
	call L_687C		;686b
	call L_6897		;686e
	push hl			;6871
	ld a,c			;6872
	sub e			;6873
	call L_687C		;6874
	call L_6897		;6877
	pop de			;687a
	ret			;687b
L_687C:
	ld b,001h		;687c
	jr nc,L_6883		;687e
	neg		;6880
	dec b			;6882
L_6883:
	ld h,a			;6883
	ld l,000h		;6884
	ld a,b			;6886
	ld (0d600h),a		;6887
	ld a,(0b5b2h)		;688a
	and a			;688d
	ret z			;688e
	ld b,a			;688f
L_6890:
	srl h		;6890
	rr l		;6892
	djnz L_6890		;6894
	ret			;6896
L_6897:
	ld a,(0d600h)		;6897
	dec a			;689a
	call z,L_41CE		;689b
	ret			;689e
L_689F:
	ld de,0b5c4h		;689f
	jr L_68A7		;68a2
L_68A4:
	ld de,0b5c3h		;68a4
L_68A7:
	ld b,004h		;68a7
	ld c,0ffh		;68a9
	ld hl,0b5b4h		;68ab
L_68AE:
	ldi		;68ae
	inc hl			;68b0
	inc de			;68b1
	djnz L_68AE		;68b2
	ret			;68b4
L_68B5:
	call L_65C1		;68b5
	ld hl,0b5c3h		;68b8
	ld a,030h		;68bb
	ld (l695fh),a		;68bd
	ld a,038h		;68c0
	ld (l6966h),a		;68c2
	ld a,(0b5b1h)		;68c5
	xor 001h		;68c8
	exx			;68ca
	ld c,000h		;68cb
	ld hl,0b5c5h		;68cd
	ld de,0b5c9h		;68d0
	exx			;68d3
	call L_6937		;68d4
	ld a,(0b5b1h)		;68d7
	xor 001h		;68da
	exx			;68dc
	ld c,000h		;68dd
	ld hl,0b5c3h		;68df
	ld de,0b5c7h		;68e2
	exx			;68e5
	call L_6916		;68e6
	ld a,038h		;68e9
	ld (l695fh),a		;68eb
	ld a,030h		;68ee
	ld (l6966h),a		;68f0
	ld a,(0b5b1h)		;68f3
	exx			;68f6
	ld c,001h		;68f7
	ld hl,0b5c9h		;68f9
	ld de,0b5c5h		;68fc
	exx			;68ff
	call L_6937		;6900
	ld a,(0b5b1h)		;6903
	exx			;6906
	ld c,001h		;6907
	ld hl,0b5c7h		;6909
	ld de,0b5c3h		;690c
	exx			;690f
	call L_6916		;6910
	jp L_65A5		;6913
L_6916:
	ld c,a			;6916
	ld a,(hl)			;6917
	ld e,a			;6918
	inc hl			;6919
	ld d,(hl)			;691a
	inc hl			;691b
	sub d			;691c
	ret z			;691d
	ld b,a			;691e
	jr nc,L_6929		;691f
	neg		;6921
	ld b,a			;6923
	ld d,e			;6924
	ld a,c			;6925
	xor 001h		;6926
	ld c,a			;6928
L_6929:
	call L_695B		;6929
	ld a,c			;692c
	exx			;692d
	push hl			;692e
	ld l,c			;692f
	ld c,a			;6930
	exx			;6931
	ld a,b			;6932
	exx			;6933
	ld e,a			;6934
	jr L_6956		;6935
L_6937:
	ld b,a			;6937
	ld a,(hl)			;6938
	ld d,a			;6939
	inc hl			;693a
	ld e,(hl)			;693b
	inc hl			;693c
	sub e			;693d
	ret z			;693e
	ld c,a			;693f
	jr nc,L_694A		;6940
	neg		;6942
	ld c,a			;6944
	ld e,d			;6945
	ld a,b			;6946
	xor 001h		;6947
	ld b,a			;6949
L_694A:
	call L_695B		;694a
	ld a,c			;694d
	exx			;694e
	push hl			;694f
	ld l,b			;6950
	ld b,a			;6951
	exx			;6952
	ld a,b			;6953
	exx			;6954
	ld d,a			;6955
L_6956:
	call L_6848		;6956
	pop hl			;6959
	ret			;695a
L_695B:
	exx			;695b
	ld a,(hl)			;695c
	inc hl			;695d
	cp (hl)			;695e
L_695F:
	jr nc,L_6962		;695f
	dec hl			;6961
L_6962:
	ex de,hl			;6962
	ld a,(hl)			;6963
	inc hl			;6964
	cp (hl)			;6965
L_6966:
	jr nc,L_6969		;6966
	dec hl			;6968
L_6969:
	ld a,c			;6969
	and a			;696a
	jr nz,L_696E		;696b
	ex de,hl			;696d
L_696E:
	ld a,(de)			;696e
	sub (hl)			;696f
	ld c,a			;6970
	ld b,(hl)			;6971
	ret			;6972
L_6973:
	ld hl,0b5d9h		;6973
	ld a,(hl)			;6976
	and a			;6977
	ret nz			;6978
	ld (06a6ch),a		;6979
	ld a,081h		;697c
	ld (hl),a			;697e
	ld hl,00400h		;697f
	ld (0ba08h),hl		;6982
	ld hl,01420h		;6985
	ld (0ba0ch),hl		;6988
	ld hl,02838h		;698b
	ld (0ba10h),hl		;698e
	ret			;6991
L_6992:
	ld a,(0b5d9h)		;6992
	and a			;6995
	ret z			;6996
	ld a,(0dbb7h)		;6997
	or a			;699a
	jp nz,09400h		;699b
	call L_7CDE		;699e
	jp c,L_69CE		;69a1
	ld a,(0db6ch)		;69a4
	bit 0,a		;69a7
	ld a,005h		;69a9
	jr nz,L_69BE		;69ab
	ld a,000h		;69ad
	ld (0b51eh),a		;69af
	ld a,(0b5d9h)		;69b2
	bit 7,a		;69b5
	ld a,000h		;69b7
	jr nz,L_69BE		;69b9
	ld (0b5d9h),a		;69bb
L_69BE:
	ld e,a			;69be
	ld hl,0ba00h		;69bf
	cp (hl)			;69c2
	jr z,L_69CE		;69c3
	ld a,(0b5a9h)		;69c5
	and a			;69c8
	ret nz			;69c9
	ld (hl),e			;69ca
L_69CB:
	call L_69E5		;69cb
L_69CE:
	call L_69D4		;69ce
	jp L_7D57		;69d1
L_69D4:
	ld a,(0ba00h)		;69d4
	and a			;69d7
	ret z			;69d8
	ld a,(093c4h)		;69d9
	cp 007h		;69dc
	ret nz			;69de
	ld a,001h		;69df
	ld (093c2h),a		;69e1
	ret			;69e4
L_69E5:
	call L_6A65		;69e5
	ld a,(0ba00h)		;69e8
	and a			;69eb
	jr z,L_69F5		;69ec
	ld a,00dh		;69ee
	ld hl,06a0eh		;69f0
	jr L_69FA		;69f3
L_69F5:
	ld a,008h		;69f5
	ld hl,06a2eh		;69f7
L_69FA:
	push hl			;69fa
	ld hl,07a00h		;69fb
	ld bc,00080h		;69fe
	call 0cc52h		;6a01
	pop hl			;6a04
	ld de,07b00h		;6a05
	ld bc,00020h		;6a08
	jp 0cc3ch		;6a0b

; ----------------------------------------------------------------------
; DATOS leido_6A0E: lo nombran f05@69F0 (32 bytes)
;   0x6a0e..0x6a2e  (32 bytes)
DATA_leido_6A0E:
	defb 0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,000h,000h,0e0h,000h,000h,000h	; 6a0e  ................
	defb 016h,030h,080h,000h,016h,060h,080h,000h,03fh,030h,080h,000h,03fh,060h,080h,000h	; 6a1e  .0...`..?0..?`..

; ----------------------------------------------------------------------
; DATOS leido_6A2E: lo nombran f05@69F7 (32 bytes)
;   0x6a2e..0x6a4e  (32 bytes)
DATA_leido_6A2E:
	defb 0ffh,0c0h,018h,000h,0ffh,0e0h,01ch,000h,01fh,0c0h,038h,000h,01fh,0e0h,03ch,000h	; 6a2e  ..........8...<.
	defb 03fh,0c0h,058h,000h,03fh,0e0h,05ch,000h,05fh,0c0h,078h,000h,05fh,0e0h,07ch,000h	; 6a3e  ?.X.?.\._.x._.|.

; ======================================================================
; CODIGO 0x6a4e..0x6db1  (867 bytes)
; ======================================================================


L_6A4E:
	ld hl,0ba1eh		;6a4e
	ld b,003h		;6a51
	ld e,000h		;6a53
L_6A55:
	ld a,(hl)			;6a55
	cp c			;6a56
	jr z,L_6A63		;6a57
	and a			;6a59
	ret z			;6a5a
	inc e			;6a5b
	ld a,018h		;6a5c
	call suma_hl_a		;6a5e
	djnz L_6A55		;6a61
L_6A63:
	scf			;6a63
	ret			;6a64
L_6A65:
	ld a,(0ba00h)		;6a65
	and a			;6a68
	jr z,L_6A8A		;6a69
	ld a,000h		;6a6b
	and a			;6a6d
	ret nz			;6a6e
	inc a			;6a6f
	ld (06a6ch),a		;6a70
	ld a,000h		;6a73
	push ix		;6a75
	push hl			;6a77
	add a,a			;6a78
	ld hl,0d139h		;6a79
	call suma_hl_a		;6a7c
	ld a,(hl)			;6a7f
	inc hl			;6a80
	ld h,(hl)			;6a81
	ld l,a			;6a82
	call 0c8b9h		;6a83
	pop hl			;6a86
	pop ix		;6a87
	ret			;6a89
L_6A8A:
	ld (06a6ch),a		;6a8a
	ret			;6a8d

; ----------------------------------------------------------------------
; ===== LECTURAS CON CACHE (bancos 4-5, tabla de 0x1F x 8 bytes en 0x8000) =====
; ----------------------------------------------------------------------
lee_con_cache:		; como 0xC36A, pero mira antes la cache de 0x8000 (0x6AE2)
	call 0c275h		;6a8e
	push de			;6a91
	push af			;6a92
	push hl			;6a93
	push bc			;6a94
	push ix		;6a95
	call busca_cache		;6a97
	pop ix		;6a9a
	pop bc			;6a9c
	pop hl			;6a9d
	jp z,L_6B24		;6a9e
	pop af			;6aa1
	pop de			;6aa2
	call 0c289h		;6aa3
	cp 00eh		;6aa6
	jr c,L_6AB2		;6aa8
	cp 011h		;6aaa
	call c,L_6C15		;6aac
	jp c,L_6C1F		;6aaf
L_6AB2:
	push de			;6ab2
	push af			;6ab3
	push bc			;6ab4
	push hl			;6ab5
	call L_6AC0		;6ab6
	pop hl			;6ab9
	pop bc			;6aba
	pop af			;6abb
	pop de			;6abc
	jp 0c36ah		;6abd
L_6AC0:
	ld d,a			;6ac0
	sub 017h		;6ac1
	cp 003h		;6ac3
	jr nc,L_6AD5		;6ac5
	call 0c81eh		;6ac7
	ld a,080h		;6aca
	ld (0dbb2h),a		;6acc
	ld hl,0dbc4h		;6acf
	set 0,(hl)		;6ad2
	ret			;6ad4
L_6AD5:
	ld a,d			;6ad5
	sub 00eh		;6ad6
	cp 006h		;6ad8
	ret nc			;6ada
L_6ADB:
	ld a,(0dbc0h)		;6adb
	or a			;6ade
	jr nz,L_6ADB		;6adf
	ret			;6ae1
busca_cache:		; Z si el trozo pedido esta en la cache
	ld ix,08000h		;6ae2
	ld b,03eh		;6ae6
L_6AE8:
	push hl			;6ae8
	bit 0,(ix+000h)		;6ae9
	jr z,L_6B11		;6aed
	cp (ix+001h)		;6aef
	jr nz,L_6B11		;6af2
	ld e,(ix+002h)		;6af4
	ld d,(ix+003h)		;6af7
	and a			;6afa
	sbc hl,de		;6afb
	jr c,L_6B11		;6afd
	ld (0da02h),hl		;6aff
	ld l,(ix+006h)		;6b02
	ld h,(ix+007h)		;6b05
	add hl,de			;6b08
	ex de,hl			;6b09
	pop hl			;6b0a
	push hl			;6b0b
	and a			;6b0c
	sbc hl,de		;6b0d
	jr c,L_6B1B		;6b0f
L_6B11:
	pop hl			;6b11
	ld de,00008h		;6b12
	add ix,de		;6b15
	djnz L_6AE8		;6b17
	inc b			;6b19
	ret			;6b1a
L_6B1B:
	pop hl			;6b1b
	push ix		;6b1c
	pop hl			;6b1e
	ld (0da00h),hl		;6b1f
	xor a			;6b22
	ret			;6b23
L_6B24:
	pop af			;6b24
	pop de			;6b25
	push ix		;6b26
	push de			;6b28
	ld hl,(0da00h)		;6b29
	push hl			;6b2c
	pop ix		;6b2d
	ld e,(ix+004h)		;6b2f
	ld d,(ix+005h)		;6b32
	ld hl,(0da02h)		;6b35
	add hl,de			;6b38
	ld de,0d300h		;6b39
	push bc			;6b3c
	ldir		;6b3d
	pop bc			;6b3f
	pop de			;6b40
	ld hl,0d300h		;6b41
	call 0c289h		;6b44
	ldir		;6b47
	pop ix		;6b49
	ret			;6b4b
lee_con_cache2:		; lo mismo con la tabla de 0xBEF8
	cp 023h		;6b4c
	call nc,0c289h		;6b4e
	push de			;6b51
	push af			;6b52
	push hl			;6b53
	push bc			;6b54
	push ix		;6b55
	call L_6B6A		;6b57
	pop ix		;6b5a
	pop bc			;6b5c
	pop hl			;6b5d
	jr z,L_6B92		;6b5e
	cp 023h		;6b60
	call nc,0c275h		;6b62
	pop af			;6b65
	pop de			;6b66
	jp 0c36ah		;6b67
L_6B6A:
	ld ix,0bef8h		;6b6a
	ld b,01fh		;6b6e
L_6B70:
	push hl			;6b70
	bit 0,(ix+000h)		;6b71
	jr z,L_6B88		;6b75
	cp (ix+001h)		;6b77
	jr nz,L_6B88		;6b7a
	ld e,(ix+002h)		;6b7c
	ld d,(ix+003h)		;6b7f
	and a			;6b82
	sbc hl,de		;6b83
	jp z,L_6B1B		;6b85
L_6B88:
	pop hl			;6b88
	ld de,00008h		;6b89
	add ix,de		;6b8c
	djnz L_6B70		;6b8e
	inc b			;6b90
	ret			;6b91
L_6B92:
	pop af			;6b92
	pop de			;6b93
	push ix		;6b94
	push de			;6b96
	ld hl,(0da00h)		;6b97
	push hl			;6b9a
	pop ix		;6b9b
	ld hl,00000h		;6b9d
	ld a,(0f341h)		;6ba0
	call enaslt		;6ba3
	ei			;6ba6
	ld l,(ix+004h)		;6ba7
	ld h,(ix+005h)		;6baa
	pop de			;6bad
	ld c,(ix+006h)		;6bae
	ld b,(ix+007h)		;6bb1
	ld a,(ix+001h)		;6bb4
	cp 023h		;6bb7
	jr nc,L_6BCA		;6bb9
	ldir		;6bbb
	ld hl,00000h		;6bbd
	ld a,(0fcc1h)		;6bc0
	call enaslt		;6bc3
	ei			;6bc6
	pop ix		;6bc7
	ret			;6bc9
L_6BCA:
	call 0c275h		;6bca
	ld (0dbach),hl		;6bcd
	ld (0dbaeh),de		;6bd0
	ld (0dbb0h),bc		;6bd4
	ld a,001h		;6bd8
	ld (0dbabh),a		;6bda
	call L_6BED		;6bdd
	pop ix		;6be0
	ret			;6be2
L_6BE3:
	ld hl,00000h		;6be3
	ld a,(0f341h)		;6be6
	call enaslt		;6be9
	ei			;6bec
L_6BED:
	ld hl,(0dbach)		;6bed
	ld de,(0dbaeh)		;6bf0
	ld bc,(0dbb0h)		;6bf4
	call L_6C06		;6bf8
	ld hl,00000h		;6bfb
	ld a,(0fcc1h)		;6bfe
	call enaslt		;6c01
	ei			;6c04
	ret			;6c05
L_6C06:
	push bc			;6c06
	ld b,(hl)			;6c07
	ld a,(de)			;6c08
	ld (hl),a			;6c09
	ld a,b			;6c0a
	ld (de),a			;6c0b
	pop bc			;6c0c
	inc hl			;6c0d
	inc de			;6c0e
	dec bc			;6c0f
	ld a,b			;6c10
	or c			;6c11
	jr nz,L_6C06		;6c12
	ret			;6c14
L_6C15:
	push hl			;6c15
	push de			;6c16
	ld de,05c00h		;6c17
	sbc hl,de		;6c1a
	pop de			;6c1c
	pop hl			;6c1d
	ret			;6c1e
L_6C1F:
	push ix		;6c1f
	srl h		;6c21
	rr l		;6c23
	push bc			;6c25
	ld bc,0d000h		;6c26
	add hl,bc			;6c29
	pop bc			;6c2a
	call 0cc1eh		;6c2b
	pop ix		;6c2e
	ret			;6c30
L_6C31:
	xor a			;6c31
	ld (0b56eh),a		;6c32
	ret			;6c35
L_6C36:
	call L_6CD1		;6c36
	call L_6C3F		;6c39
	jp L_547A		;6c3c
L_6C3F:
	ld a,(0b59dh)		;6c3f
	ld b,a			;6c42
	ld a,(0b5d9h)		;6c43
	or b			;6c46
	jr z,L_6C4C		;6c47
	ld (0b56eh),a		;6c49
L_6C4C:
	ld a,(0b5dah)		;6c4c
	ld b,a			;6c4f
	ld a,(0b56eh)		;6c50
	or b			;6c53
	ret z			;6c54
	ld a,(0db81h)		;6c55
	or a			;6c58
	jp nz,094eeh		;6c59
	ld a,(0b5dah)		;6c5c
	or a			;6c5f
	ld a,(0b56eh)		;6c60
	jr nz,L_6C6A		;6c63
	or a			;6c65
	ret z			;6c66
	jp L_7F1E		;6c67
L_6C6A:
	or a			;6c6a
	jp z,L_6C71		;6c6b
	jp L_7F1E		;6c6e
L_6C71:
	jp 0957eh		;6c71
L_6C74:
	xor a			;6c74
	ld (0b5a0h),a		;6c75
	ld (0b59eh),a		;6c78
	jp L_6CFE		;6c7b
L_6C7E:
	ld hl,0b5a0h		;6c7e
	ld b,a			;6c81
	ld a,(hl)			;6c82
	sub b			;6c83
	ld (hl),a			;6c84
	jr nc,L_6C8C		;6c85
	ld (hl),000h		;6c87
	call L_6C74		;6c89
L_6C8C:
	jp L_6CBD		;6c8c
L_6C8F:
	ld a,(0b5a1h)		;6c8f
	or a			;6c92
	call z,L_6D17		;6c93
	ld hl,(0b59fh)		;6c96
	ld bc,0000ah		;6c99
	add hl,bc			;6c9c
	ld (0b59fh),hl		;6c9d
	ret nc			;6ca0
	ld a,0ffh		;6ca1
	ld (0b5a0h),a		;6ca3
	ret			;6ca6
L_6CA7:
	ld a,080h		;6ca7
	ld (0b5a0h),a		;6ca9
	ld (0b59eh),a		;6cac
	call L_6CBD		;6caf
	xor a			;6cb2
	ld (0b59dh),a		;6cb3
	ld a,(0b5a1h)		;6cb6
	or a			;6cb9
	ret z			;6cba
	jr L_6CFE		;6cbb
L_6CBD:
	ld a,(0b5a0h)		;6cbd
	and a			;6cc0
	push af			;6cc1
	call z,L_6C74		;6cc2
	pop af			;6cc5
	nop			;6cc6
	nop			;6cc7
	nop			;6cc8
	nop			;6cc9
	nop			;6cca
	ld de,01005h		;6ccb
	jp L_5446		;6cce
L_6CD1:
	ld a,(0b59dh)		;6cd1
	or a			;6cd4
	call nz,L_6C7E		;6cd5
	xor a			;6cd8
	ld (0b59dh),a		;6cd9
	ld a,(0b5a0h)		;6cdc
	or a			;6cdf
	ret z			;6ce0
	cp 080h		;6ce1
	call c,L_6C8F		;6ce3
	ld a,(0b5a0h)		;6ce6
	ld hl,0b59eh		;6ce9
	cp (hl)			;6cec
	push af			;6ced
	call nz,L_6D62		;6cee
	pop af			;6cf1
	ret z			;6cf2
	ld a,(0b5a0h)		;6cf3
	cp 080h		;6cf6
	ret nz			;6cf8
	ld a,(0b5a1h)		;6cf9
	or a			;6cfc
	ret z			;6cfd
L_6CFE:
	xor a			;6cfe
	ld (0b5a1h),a		;6cff
	ld hl,00078h		;6d02
	ld bc,0b008h		;6d05
	ld a,088h		;6d08
	ld d,000h		;6d0a
	jp 0cdb7h		;6d0c
L_6D0F:
	ld a,01bh		;6d0f
	ld hl,0fdd6h		;6d11
	jp L_61A4		;6d14
L_6D17:
	ld a,063h		;6d17
	ld (0b5a1h),a		;6d19
	ld hl,06db1h		;6d1c
	ld de,03d04h		;6d1f
	ld b,005h		;6d22
L_6D24:
	push bc			;6d24
	push hl			;6d25
	push de			;6d26
	ld bc,00014h		;6d27
	call 0cc3ch		;6d2a
	pop de			;6d2d
	ld hl,00080h		;6d2e
	add hl,de			;6d31
	ex de,hl			;6d32
	pop hl			;6d33
	ld bc,00014h		;6d34
	add hl,bc			;6d37
	pop bc			;6d38
	djnz L_6D24		;6d39
	ld hl,01c7ah		;6d3b
	ld a,0ffh		;6d3e
	ld bc,08001h		;6d40
	ld d,000h		;6d43
	call 0cdb7h		;6d45
	ld hl,01c7dh		;6d48
	ld a,0ffh		;6d4b
	ld bc,08001h		;6d4d
	ld d,000h		;6d50
	call 0cdb7h		;6d52
	ld hl,09c7ah		;6d55
	ld a,0ffh		;6d58
	ld bc,00204h		;6d5a
	ld d,000h		;6d5d
	jp 0cdb7h		;6d5f
L_6D62:
	push hl			;6d62
	ld hl,0b5a2h		;6d63
	bit 1,(hl)		;6d66
	jr nz,L_6D6D		;6d68
	inc (hl)			;6d6a
	pop hl			;6d6b
	ret			;6d6c
L_6D6D:
	pop hl			;6d6d
	ld (hl),a			;6d6e
	ld b,a			;6d6f
	ld a,080h		;6d70
	sub b			;6d72
	push af			;6d73
	call L_6D80		;6d74
	pop af			;6d77
	ret c			;6d78
	ret z			;6d79
	ld b,a			;6d7a
	xor a			;6d7b
	call L_6D88		;6d7c
	ret			;6d7f
L_6D80:
	ld de,00050h		;6d80
	ld hl,01c7bh		;6d83
	ld a,0aah		;6d86
L_6D88:
	ld c,002h		;6d88
	ld d,000h		;6d8a
	push hl			;6d8c
	push bc			;6d8d
	call 0cdb7h		;6d8e
	pop bc			;6d91
	pop hl			;6d92
	ld a,b			;6d93
	add a,h			;6d94
	ld h,a			;6d95
	ret			;6d96
L_6D97:
	ld a,030h		;6d97
L_6D99:
	push af			;6d99
	ld a,(0b881h)		;6d9a
	bit 1,a		;6d9d
	pop bc			;6d9f
	ret nz			;6da0
	ld a,(0b566h)		;6da1
	bit 0,a		;6da4
	ret nz			;6da6
	ld a,b			;6da7
	ld (0b59dh),a		;6da8
	ld de,00800h		;6dab
	jp L_5446		;6dae

; ----------------------------------------------------------------------
; DATOS leido_6DB1: lo nombran f05@6D1C (12 bytes)
;   0x6db1..0x6dbd  (12 bytes)
DATA_leido_6DB1:
	defb 088h,088h,08dh,0d8h,088h,088h,088h,0ddh,088h,088h,0ddh,0ddh	; 6db1  ............

; ----------------------------------------------------------------------
; DATOS leido_6DBD: lo nombran f44@6DAA (23 bytes)
;   0x6dbd..0x6dd4  (23 bytes)
DATA_leido_6DBD:
	defb 0ddh,088h,08dh,0ddh,0ddh,0d8h,088h,0ffh,088h,088h,0ddh,088h,088h,088h,08dh,0d8h	; 6dbd  ................
	defb 088h,08dh,0d8h,088h,08dh,088h,0ddh	; 6dcd

; ----------------------------------------------------------------------
; DATOS leido_6DD4: lo nombran f44@6DC8, f44@6DCF (12 bytes)
;   0x6dd4..0x6de0  (12 bytes)
DATA_leido_6DD4:
	defb 088h,088h,0d8h,088h,0ffh,088h,088h,0ddh,088h,088h,088h,08dh	; 6dd4  ............

; ----------------------------------------------------------------------
; DATOS leido_6DE0: lo nombran f44@6C32, f44@6CA1, f44@6CAF, f44@6CBD y 2 mas
;   (10 bytes)
;   0x6de0..0x6dea  (10 bytes)
DATA_leido_6DE0:
	defb 0d8h,088h,08dh,0ddh,0d8h,088h,088h,0ddh,0ddh,088h	; 6de0  ..........

; ----------------------------------------------------------------------
; DATOS leido_6DEA: lo nombran f44@6C3B, f44@6CAA, f44@6CB8, f44@6CC6 y 2 mas
;   (14 bytes)
;   0x6dea..0x6df8  (14 bytes)
DATA_leido_6DEA:
	defb 088h,088h,0ffh,088h,08dh,0d8h,088h,08dh,088h,0ddh,088h,088h,0ddh,088h	; 6dea  ..............

; ----------------------------------------------------------------------
; DATOS leido_6DF8: lo nombran f44@6160 (29 bytes)
;   0x6df8..0x6e15  (29 bytes)
DATA_leido_6DF8:
	defb 088h,088h,08dh,0d8h,088h,08dh,088h,088h,0ffh,088h,08dh,0ddh,0ddh,0ddh,088h,0ddh	; 6df8  ................
	defb 0d8h,088h,0ddh,088h,088h,088h,08dh,0ddh,0ddh,0d8h,088h,088h,088h	; 6e08  .............

; ======================================================================
; CODIGO 0x6e15..0x6e7a  (101 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ORDEN 0x82: PRECARGA DE UNA ESCENA (lista de posiciones hasta 0xFFFF) =====
; ----------------------------------------------------------------------
orden_82:		; orden 0x82 del guion
	call 0c777h		;6e15
	jp c,orden_63		;6e18
L_6E1B:
	call L_5521		;6e1b
	call 0c81eh		;6e1e
	call 0c275h		;6e21
	push hl			;6e24
	ld hl,080f8h		;6e25
	ld bc,000f7h		;6e28
	call borra		;6e2b
	ld hl,00100h		;6e2e
	ld (081f1h),hl		;6e31
	pop hl			;6e34
	call L_6E45		;6e35
	dec hl			;6e38
	dec hl			;6e39
	call 0c289h		;6e3a
	push hl			;6e3d
	call 0cbebh		;6e3e
	pop hl			;6e41
	jp 0c851h		;6e42
L_6E45:
	call 0c2b0h		;6e45
	call lee_palabra		;6e48
	call 0c275h		;6e4b
	ld a,d			;6e4e
	inc a			;6e4f
	ret z			;6e50
	inc a			;6e51
	jr z,L_6E63		;6e52
	push hl			;6e54
	push de			;6e55
	call L_6F6B		;6e56
	pop de			;6e59
	jr nc,L_6E6B		;6e5a
	ex de,hl			;6e5c
	call L_6E72		;6e5d
	pop hl			;6e60
	jr L_6E45		;6e61
L_6E63:
	ld a,e			;6e63
	sub 004h		;6e64
	ld (081f0h),a		;6e66
	jr L_6E45		;6e69
L_6E6B:
	ld a,008h		;6e6b
	ld (0db7ch),a		;6e6d
	pop hl			;6e70
	ret			;6e71
L_6E72:
	push hl			;6e72
	pop bc			;6e73
	ld a,(081f0h)		;6e74
L_6E77:
	call salta_tabla		;6e77

; ----------------------------------------------------------------------
; DATOS saltos_6E7A: tabla de saltos detras de la llamada de 0x6E77 (1
;   palabras) y un byte
;   0x6e7a..0x6e7d  (3 bytes)
DATA_saltos_6E7A:
	defb 080h,06eh,0a7h	; 6e7a

; ----------------------------------------------------------------------
; DATOS saltos_6E7D: tabla de saltos detras de la llamada de 0x6E77 (1
;   palabras) y un byte
;   0x6e7d..0x6e80  (3 bytes)
DATA_saltos_6E7D:
	defb 06eh,0eah,06eh	; 6e7d

; ======================================================================
; CODIGO 0x6e80..0x6fef  (367 bytes)
; ======================================================================


L_6E80:
	push bc			;6e80
	pop hl			;6e81
	ld (ix+000h),001h		;6e82
	ld (ix+002h),l		;6e86
	ld (ix+003h),h		;6e89
	push hl			;6e8c
	ld a,014h		;6e8d
	call L_6F4D		;6e8f
	pop hl			;6e92
	ld bc,00060h		;6e93
	ld (ix+006h),c		;6e96
	ld (ix+007h),b		;6e99
	push bc			;6e9c
	push de			;6e9d
	call 0c36ah		;6e9e
	pop hl			;6ea1
	pop bc			;6ea2
	push bc			;6ea3
	jp L_6F2A		;6ea4
L_6EA7:
	push bc			;6ea7
	pop hl			;6ea8
	ld (ix+000h),001h		;6ea9
	ld (ix+002h),l		;6ead
	ld (ix+003h),h		;6eb0
	push hl			;6eb3
	ld a,020h		;6eb4
	call L_6F4D		;6eb6
	pop hl			;6eb9
	push de			;6eba
	push af			;6ebb
	call L_6F36		;6ebc
	pop af			;6ebf
	push bc			;6ec0
	call 0c36ah		;6ec1
	pop bc			;6ec4
	pop hl			;6ec5
	push bc			;6ec6
	call a_la_ram0		;6ec7
	pop bc			;6eca
	call L_6F2E		;6ecb
	ld hl,(081f3h)		;6ece
	ld de,00008h		;6ed1
	add hl,de			;6ed4
	ld a,(hl)			;6ed5
	ld (081f5h),a		;6ed6
	inc hl			;6ed9
	ld e,(hl)			;6eda
	inc hl			;6edb
	ld d,(hl)			;6edc
	ld (081f6h),de		;6edd
	call L_6F76		;6ee1
	ret nc			;6ee4
	ld a,002h		;6ee5
	jp L_6E77		;6ee7
L_6EEA:
	ld (ix+000h),001h		;6eea
	ld hl,(081f6h)		;6eee
	ld (ix+002h),l		;6ef1
	ld (ix+003h),h		;6ef4
	dec hl			;6ef7
	dec hl			;6ef8
	push hl			;6ef9
	call 0c2b0h		;6efa
	ld a,(081f5h)		;6efd
	call fichero_disco7		;6f00
	call 0c275h		;6f03
	ld (ix+001h),a		;6f06
	ld de,(081f1h)		;6f09
	ld (ix+004h),e		;6f0d
	ld (ix+005h),d		;6f10
	ld hl,08200h		;6f13
	ld (081f3h),hl		;6f16
	ex de,hl			;6f19
	pop hl			;6f1a
	push de			;6f1b
	push af			;6f1c
	call L_6F36		;6f1d
	inc hl			;6f20
	inc hl			;6f21
	pop af			;6f22
	push bc			;6f23
	call 0c36ah		;6f24
	pop bc			;6f27
	pop hl			;6f28
	push bc			;6f29
L_6F2A:
	call a_la_ram0		;6f2a
	pop bc			;6f2d
L_6F2E:
	ld hl,(081f1h)		;6f2e
	add hl,bc			;6f31
	ld (081f1h),hl		;6f32
	ret			;6f35
L_6F36:
	push hl			;6f36
	push de			;6f37
	ld bc,00002h		;6f38
	call 0c36ah		;6f3b
	ld hl,(081f3h)		;6f3e
	ld c,(hl)			;6f41
	inc hl			;6f42
	ld b,(hl)			;6f43
	ld (ix+006h),c		;6f44
	ld (ix+007h),b		;6f47
	pop de			;6f4a
	pop hl			;6f4b
	ret			;6f4c
L_6F4D:
	call 0c2b0h		;6f4d
	call fichero_disco		;6f50
	call 0c275h		;6f53
	ld (ix+001h),a		;6f56
	ld de,(081f1h)		;6f59
	ld (ix+004h),e		;6f5d
	ld (ix+005h),d		;6f60
	ld hl,08200h		;6f63
	ld (081f3h),hl		;6f66
	ex de,hl			;6f69
	ret			;6f6a
L_6F6B:
	ld hl,080f8h		;6f6b
	ld de,00008h		;6f6e
	ld b,01fh		;6f71
	jp 0cbddh		;6f73
L_6F76:
	ld a,(081f5h)		;6f76
	call fichero_disco7		;6f79
	ld (081f8h),a		;6f7c
	ld hl,080f8h		;6f7f
	ld de,00008h		;6f82
	ld b,01fh		;6f85
L_6F87:
	ld a,(hl)			;6f87
	and a			;6f88
	jr z,L_6FA9		;6f89
	push hl			;6f8b
	exx			;6f8c
	pop hl			;6f8d
	inc hl			;6f8e
	ld a,(081f8h)		;6f8f
	cp (hl)			;6f92
	exx			;6f93
	jr nz,L_6FA4		;6f94
	exx			;6f96
	inc hl			;6f97
	ld e,(hl)			;6f98
	inc hl			;6f99
	ld d,(hl)			;6f9a
	ld hl,(081f6h)		;6f9b
	and a			;6f9e
	sbc hl,de		;6f9f
	exx			;6fa1
	jr z,L_6FAE		;6fa2
L_6FA4:
	add hl,de			;6fa4
	djnz L_6F87		;6fa5
	and a			;6fa7
	ret			;6fa8
L_6FA9:
	push hl			;6fa9
	pop ix		;6faa
	scf			;6fac
	ret			;6fad
L_6FAE:
	and a			;6fae
	ret			;6faf
a_la_ram0:		; copia lo leido a la RAM principal de la pagina 0 (la cache grande, hasta 0x4000)
	ld hl,00000h		;6fb0
	ld a,(0f341h)		;6fb3
	push bc			;6fb6
	call enaslt		;6fb7
	pop bc			;6fba
	ld hl,(081f1h)		;6fbb
	add hl,bc			;6fbe
	push bc			;6fbf
	ld bc,04000h		;6fc0
	and a			;6fc3
	sbc hl,bc		;6fc4
	pop bc			;6fc6
	jr nc,L_6FDA		;6fc7
	ld hl,(081f3h)		;6fc9
	ld de,(081f1h)		;6fcc
	ldir		;6fd0
	ld h,b			;6fd2
	ld l,b			;6fd3
	ld a,(0fcc1h)		;6fd4
	jp enaslt		;6fd7
L_6FDA:
	ld hl,00000h		;6fda
	ld a,(0fcc1h)		;6fdd
	call enaslt		;6fe0
	xor a			;6fe3
	ld (ix+000h),a		;6fe4
	ld (ix+001h),a		;6fe7
	ld a,008h		;6fea
	jp 0c26ch		;6fec

; ----------------------------------------------------------------------
; DATOS nombres: los nombres de quien habla (byte de color + Shift-JIS +
;   0xFF2B) y la tabla de 0x700C que los apunta; 0x6FEF = el protagonista (449
;   bytes)
;   0x6fef..0x71b0  (449 bytes)
DATA_nombres:
	defb 005h,04dh,083h,08ah,083h,041h,083h,093h,083h,02bh,0ffh,02bh,0ffh,02bh,0ffh,02bh	; 6fef  .M...A...+.+.+.+
	defb 0ffh,02bh,0ffh,02bh,0ffh,02bh,0ffh,02bh,0ffh,02bh,0ffh,02bh,0ffh,0efh,06fh,093h	; 6fff  .+.+.+.+.+.+..o.
	defb 070h,0a0h,070h,0a0h,070h,0a0h,070h,077h,070h,07ch,070h,07dh,071h,083h,070h,08ah	; 700f  p.p.p.pwp|p}q.p.
	defb 070h,0a7h,070h,077h,070h,0a0h,070h,0b2h,070h,0bfh,070h,0f4h,070h,0e9h,070h,0cch	; 701f  p.pwp.p.p.p.p.p.
	defb 070h,064h,071h,06dh,071h,086h,071h,057h,071h,091h,071h,00eh,071h,0ffh,070h,021h	; 702f  pdqmq.qWq.q.q.p!
	defb 071h,041h,071h,034h,071h,09ch,071h,0e9h,070h,0deh,070h,04eh,071h,074h,071h,077h	; 703f  qAq4q.q.p.pNqtqw
	defb 070h,077h,070h,0a5h,071h,077h,070h,06dh,070h,072h,070h,077h,070h,077h,070h,077h	; 704f  pwp.qwpmprpwpwpw
	defb 070h,0d7h,070h,0deh,070h,068h,070h,068h,070h,007h,071h,08bh,02bh,0ffh,007h,097h	; 705f  p.p.phphp.q.+...
	defb 08fh,02bh,0ffh,007h,06ah,092h,02bh,0ffh,007h,040h,081h,02bh,0ffh,007h,07eh,083h	; 706f  .+..j.+..@.+..~.
	defb 04ah,083h,02bh,0ffh,007h,0c7h,08bh,0b7h,092h,02bh,0ffh,007h,06eh,083h,08ah,083h	; 707f  J.+......+..n...
	defb 07ch,081h,02bh,0ffh,007h,081h,083h,05eh,083h,08bh,083h,04dh,083h,041h,083h,02bh	; 708f  |.+....^...M.A.+
	defb 0ffh,0ffh,02bh,0ffh,040h,081h,02bh,0ffh,007h,04dh,083h,075h,083h,058h,083h,093h	; 709f  ..+.@.+..M.u.X..
	defb 083h,02bh,0ffh,007h,04ah,083h,067h,083h,08ah,083h,07ch,081h,06bh,083h,02bh,0ffh	; 70af  .+..J.g...|.k.+.
	defb 007h,069h,083h,07ch,083h,08ch,083h,049h,083h,093h,083h,02bh,0ffh,007h,057h,083h	; 70bf  .i.|...I...+..W.
	defb 046h,083h,07eh,083h,07ch,081h,02bh,0ffh,007h,058h,093h,0f5h,088h,02bh,0ffh,007h	; 70cf  F.~.|.+..X...+..
	defb 0c4h,08ch,0d1h,082h,09eh,08dh,0ddh,082h,02bh,0ffh,007h,07dh,083h,058h,083h,05eh	; 70df  ........+..}.X.^
	defb 083h,07ch,081h,02bh,0ffh,007h,043h,083h,055h,083h,078h,083h,089h,083h,02bh,0ffh	; 70ef  .|.+..C.U.x...+.
	defb 007h,0a8h,082h,0cah,096h,089h,083h,043h,083h,05fh,083h,07ch,081h,02bh,0ffh,007h	; 70ff  .......C._.|.+..
	defb 08ch,083h,051h,083h,047h,083h,0cch,082h,0a8h,082h,0c1h,082h,0b3h,082h,0f1h,082h	; 710f  ..Q.G...........
	defb 02bh,0ffh,007h,052h,083h,045h,083h,06ch,083h,08ah,083h,084h,083h,062h,083h,054h	; 711f  +..R.E.l.....b.T
	defb 083h,093h,083h,02bh,0ffh,007h,0a8h,082h,0a9h,082h,0cbh,082h,0b3h,082h,0f1h,082h	; 712f  ...+............
	defb 02bh,0ffh,007h,047h,083h,043h,083h,08ah,083h,084h,083h,093h,083h,02bh,0ffh,007h	; 713f  +..G.C.......+..
	defb 0cah,092h,073h,08dh,06ch,090h,02bh,0ffh,007h,041h,083h,069h,083h,045h,083h,093h	; 714f  ..s.l.+..A.i.E..
	defb 083h,058h,083h,02bh,0ffh,007h,043h,083h,08fh,083h,093h,083h,02bh,0ffh,007h,08ah	; 715f  .X.+..C.....+...
	defb 083h,054h,083h,02bh,0ffh,007h,05eh,089h,05dh,093h,0e8h,08eh,02bh,0ffh,007h,0f3h	; 716f  .T.+..^.]...+...
	defb 08eh,074h,095h,0ech,08fh,02bh,0ffh,007h,0c2h,092h,040h,081h,0fch,08eh,050h,096h	; 717f  .t...+....@...P.
	defb 02bh,0ffh,007h,089h,083h,093h,083h,05fh,083h,080h,083h,02bh,0ffh,007h,067h,082h	; 718f  +......_...+..g.
	defb 051h,082h,06eh,082h,02bh,0ffh,007h,09fh,095h,0e4h,088h,0b3h,082h,0f1h,082h,02bh	; 719f  Q.n.+..........+
	defb 0ffh	; 71af

; ======================================================================
; CODIGO 0x71b0..0x72ad  (253 bytes)
; ======================================================================


L_71B0:
	ld hl,0b660h		;71b0
	ld (0b50ah),hl		;71b3
	ld bc,0001fh		;71b6
	call borra		;71b9
	ld (0b534h),bc		;71bc
	ld a,002h		;71c0
	ld (0b620h),a		;71c2
	ld a,007h		;71c5
	ld (0b5f2h),a		;71c7
	jp L_73EA		;71ca
L_71CD:
	push hl			;71cd
	ld hl,(0b660h)		;71ce
	ld a,h			;71d1
	or l			;71d2
	pop hl			;71d3
	ret nz			;71d4
	ld a,(0b5e0h)		;71d5
	bit 7,a		;71d8
	ret nz			;71da
	ld a,(0b620h)		;71db
	bit 7,a		;71de
	ret			;71e0
L_71E1:
	ld de,00602h		;71e1
	call L_53A9		;71e4
	or a			;71e7
	ret z			;71e8
	ld de,00018h		;71e9
	call L_550C		;71ec
	ld a,(0b5e0h)		;71ef
	sub 002h		;71f2
	ret nz			;71f4
	ld (0b5e0h),a		;71f5
	ret			;71f8
L_71F9:
	ld a,(0b741h)		;71f9
	or a			;71fc
	ret nz			;71fd
	ld a,(0b510h)		;71fe
	or a			;7201
	jr nz,L_724B		;7202
L_7204:
	ld a,(0b741h)		;7204
	or a			;7207
	ret nz			;7208
	ld a,(0b549h)		;7209
	cp 003h		;720c
	ret z			;720e
	ld de,0d300h		;720f
	ld a,034h		;7212
	call L_534A		;7214
	ld hl,072adh		;7217
	call L_53A0		;721a
	ld a,003h		;721d
	call L_7274		;721f
	ld a,003h		;7222
	ld (0b549h),a		;7224
	ret			;7227
L_7228:
	ld a,(0b741h)		;7228
	or a			;722b
	ret nz			;722c
	ld a,(0b549h)		;722d
	cp 002h		;7230
	ret nz			;7232
	ld a,(0b510h)		;7233
	or a			;7236
	jr z,L_7204		;7237
L_7239:
	call L_7204		;7239
	ld a,001h		;723c
L_723E:
	push af			;723e
	call L_724B		;723f
	pop af			;7242
	ld hl,0b510h		;7243
	inc a			;7246
	cp (hl)			;7247
	jr c,L_723E		;7248
	ret			;724a
L_724B:
	ex af,af'			;724b
	ld a,(0b549h)		;724c
	bit 0,a		;724f
	jr z,L_7239		;7251
	ex af,af'			;7253
	dec a			;7254
	ld hl,0b404h		;7255
	call L_5255		;7258
	ret c			;725b
	ld de,0d300h		;725c
	ld a,081h		;725f
	ex af,af'			;7261
	ld a,073h		;7262
	call L_534E		;7264
	call L_532D		;7267
	ld a,081h		;726a
	ex af,af'			;726c
	ld a,074h		;726d
	call L_534E		;726f
	ld a,085h		;7272
L_7274:
	push af			;7274
	call L_5340		;7275
	ld ix,0b5e0h		;7278
	ld a,(ix+000h)		;727c
	and 00fh		;727f
	cp 002h		;7281
	jp nz,L_41CB		;7283
	ld b,(ix+011h)		;7286
	ld (ix+011h),000h		;7289
	ld c,(ix+012h)		;728d
	ld a,(ix+012h)		;7290
	and 0f8h		;7293
	or 006h		;7295
	ld (ix+012h),a		;7297
	pop af			;729a
	ld (ix+000h),a		;729b
	push bc			;729e
	ld hl,0d300h		;729f
	call L_7400		;72a2
	pop bc			;72a5
	ld (ix+011h),b		;72a6
	ld (ix+012h),c		;72a9
	ret			;72ac

; ----------------------------------------------------------------------
; DATOS leido_72AD: lo nombran f05@7217 (7 bytes)
;   0x72ad..0x72b4  (7 bytes)
DATA_leido_72AD:
	defb 063h,06fh,06dh,06dh,061h,06eh,064h	; 72ad

; ----------------------------------------------------------------------
; DATOS leido_72B4: lo nombran f08@729F, f08@72AB, f08@7301, f08@730D (2
;   bytes)
;   0x72b4..0x72b6  (2 bytes)
DATA_leido_72B4:
	defb 03ah,000h	; 72b4

; ======================================================================
; CODIGO 0x72b6..0x7431  (379 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PAGINAS DE TEXTO: 0x400 del fichero 0x0E/0x11 (+disco) en 0x9000, o en 0x9400 con cabecera 0xFD03-06 =====
; ----------------------------------------------------------------------
L_72B6:
	call L_73AA		;72b6
	call L_71CD		;72b9
	ret z			;72bc
	ld hl,(0b660h)		;72bd
	ld a,h			;72c0
	or l			;72c1
	call nz,L_72F6		;72c2
	call L_73F1		;72c5
	call L_7413		;72c8
	ret			;72cb
L_72CC:
	ld a,017h		;72cc
	call fichero_disco		;72ce
	ld de,0a000h		;72d1
	ld bc,00200h		;72d4
	jp lee_con_cache		;72d7
L_72DA:
	ld a,01ah		;72da
	call fichero_disco		;72dc
	ld de,0a200h		;72df
	ld bc,00500h		;72e2
	jp lee_con_cache		;72e5
L_72E8:
	ld a,01dh		;72e8
	call fichero_disco		;72ea
	ld de,0a900h		;72ed
	ld bc,00a00h		;72f0
	jp lee_con_cache		;72f3
L_72F6:
	call L_737D		;72f6
	ld a,d			;72f9
	cp 0fdh		;72fa
	jr nz,L_7317		;72fc
	ld a,e			;72fe
	cp 003h		;72ff
	ld c,000h		;7301
	jr z,L_733C		;7303
	cp 006h		;7305
	ld c,001h		;7307
	jr z,L_733C		;7309
	cp 004h		;730b
	ld c,002h		;730d
	jr z,L_733C		;730f
	cp 005h		;7311
	ld c,003h		;7313
	jr z,L_733C		;7315
L_7317:
	ld ix,0b5e0h		;7317
	bit 7,(ix+000h)		;731b
	ret nz			;731f
	ld a,00eh		;7320
	ld de,09000h		;7322
	ld bc,00400h		;7325
	call fichero_texto		;7328
	call lee_con_cache		;732b
	call L_735F		;732e
	ld a,(ix+000h)		;7331
	cp 002h		;7334
	ret nz			;7336
	ld (ix+000h),006h		;7337
	ret			;733b
L_733C:
	ld ix,0b620h		;733c
	bit 7,(ix+000h)		;7340
	ret nz			;7344
	ld a,c			;7345
	ld (0b533h),a		;7346
	ld de,09400h		;7349
	ld bc,00400h		;734c
	ld a,00eh		;734f
	call fichero_texto		;7351
	call lee_con_cache		;7354
	ld (ix+000h),000h		;7357
	xor a			;735b
	ld (0dbb7h),a		;735c
L_735F:
	xor a			;735f
	ld h,a			;7360
	ld l,a			;7361
	ld (0b534h),hl		;7362
	ld hl,(0b50ah)		;7365
	dec hl			;7368
	dec hl			;7369
	ld (0b50ah),hl		;736a
	ld hl,0b662h		;736d
	ld de,0b660h		;7370
	ld bc,0001eh		;7373
	ldir		;7376
	ld (0b67eh),bc		;7378
	ret			;737c
L_737D:
	ld de,(0b534h)		;737d
	ld a,d			;7381
	or e			;7382
	ret nz			;7383
	ld a,00eh		;7384
	ld de,0d300h		;7386
	ld bc,00002h		;7389
	push hl			;738c
	call fichero_texto		;738d
	call lee_con_cache		;7390
	ld de,(0d300h)		;7393
	ld (0b534h),de		;7397
	pop hl			;739b
	ret			;739c
L_739D:
	ld ix,0b5e0h		;739d
	ld a,(ix+000h)		;73a1
	bit 7,a		;73a4
	scf			;73a6
	ret z			;73a7
	or a			;73a8
	ret			;73a9
L_73AA:
	ld hl,(0dbbah)		;73aa
	ld a,010h		;73ad
	cp h			;73af
	jr nc,L_73B3		;73b0
	ld h,a			;73b2
L_73B3:
	ld d,h			;73b3
	ld e,l			;73b4
	add hl,hl			;73b5
	add hl,hl			;73b6
	or a			;73b7
	sbc hl,de		;73b8
	ld a,(0dbbdh)		;73ba
	ld d,a			;73bd
	ld e,000h		;73be
	add hl,de			;73c0
	srl h		;73c1
	rr l		;73c3
	srl h		;73c5
	rr l		;73c7
	ld (0dbbah),hl		;73c9
	ld a,h			;73cc
	ld hl,0dbbch		;73cd
	cp 009h		;73d0
	jr c,L_73D7		;73d2
	ld (hl),002h		;73d4
	ret			;73d6
L_73D7:
	cp 007h		;73d7
	ret nc			;73d9
	bit 2,(hl)		;73da
	jr nz,L_73E2		;73dc
	cp 006h		;73de
	jr c,L_73E4		;73e0
L_73E2:
	ld (hl),001h		;73e2
L_73E4:
	cp 004h		;73e4
	ret nc			;73e6
	ld (hl),000h		;73e7
	ret			;73e9
L_73EA:
	ld a,002h		;73ea
	xor a			;73ec
	ld (0b5e0h),a		;73ed
	ret			;73f0
L_73F1:
	ld a,(0b5e0h)		;73f1
	cp 002h		;73f4
	jr z,L_73FD		;73f6
	ld hl,0b549h		;73f8
	res 0,(hl)		;73fb
L_73FD:
	ld hl,09000h		;73fd
L_7400:
	ld ix,0b5e0h		;7400
	ld bc,01e08h		;7404
	ld de,00880h		;7407
	xor a			;740a
	ld (0db7dh),a		;740b
	ld a,006h		;740e
	jp L_75B5		;7410
L_7413:
	xor a			;7413
	ld (0db7dh),a		;7414
	ld a,(0b533h)		;7417
	ld l,a			;741a
	ld h,000h		;741b
	add hl,hl			;741d
	add hl,hl			;741e
	ld de,07431h		;741f
	add hl,de			;7422
	call L_41D6		;7423
	ld ix,0b620h		;7426
	ld hl,09400h		;742a
	xor a			;742d
	jp L_75B5		;742e

; ----------------------------------------------------------------------
; DATOS leido_7431: lo nombran f05@741F (16 bytes)
;   0x7431..0x7441  (16 bytes)
DATA_leido_7431:
	defb 019h,010h,008h,011h,041h,010h,004h,011h,010h,020h,007h,00eh,019h,010h,008h,012h	; 7431  ....A.... ......

; ======================================================================
; CODIGO 0x7441..0x74b7  (118 bytes)
; ======================================================================


L_7441:
	ld hl,0b300h		;7441
	ld de,0d300h		;7444
	xor a			;7447
	ld (0b54fh),a		;7448
L_744B:
	push af			;744b
	push de			;744c
	push af			;744d
	push hl			;744e
	push de			;744f
	call L_74DD		;7450
	pop de			;7453
	pop hl			;7454
	ld a,034h		;7455
	call L_534A		;7457
	pop bc			;745a
	call L_74CB		;745b
	xor a			;745e
	ld (de),a			;745f
	inc de			;7460
	ld (de),a			;7461
	inc de			;7462
	call L_532D		;7463
	ex af,af'			;7466
	cp 02bh		;7467
	jr z,L_7475		;7469
	inc hl			;746b
	inc hl			;746c
	call L_5348		;746d
	pop bc			;7470
	pop af			;7471
	inc a			;7472
	jr L_744B		;7473
L_7475:
	pop de			;7475
	pop af			;7476
	or a			;7477
	jr z,L_747C		;7478
	dec de			;747a
	dec de			;747b
L_747C:
	call L_5340		;747c
	ld ix,0b600h		;747f
	ld hl,0b600h		;7483
	ld bc,0001fh		;7486
	call borra		;7489
	ld hl,074b7h		;748c
	ld de,0b600h		;748f
	ld bc,00014h		;7492
	ldir		;7495
	ld a,(0b881h)		;7497
	bit 2,a		;749a
	jr z,L_74AA		;749c
	ld bc,06040h		;749e
	ld (0b602h),bc		;74a1
	ld a,003h		;74a5
	ld (0b608h),a		;74a7
L_74AA:
	ld bc,(0b608h)		;74aa
	call L_7628		;74ae
	call L_7869		;74b1
	jp L_75B5		;74b4

; ----------------------------------------------------------------------
; DATOS leido_74B7: lo nombran f05@748C (15 bytes)
;   0x74b7..0x74c6  (15 bytes)
DATA_leido_74B7:
	defb 081h,000h,000h,0b4h,000h,000h,000h,000h,00ch,00ah,00ah,008h,000h,000h,000h	; 74b7  ...............

; ----------------------------------------------------------------------
; DATOS leido_74C6: lo nombran f08@74B0 (5 bytes)
;   0x74c6..0x74cb  (5 bytes)
DATA_leido_74C6:
	defb 0d3h,000h,000h,006h,042h	; 74c6

; ======================================================================
; CODIGO 0x74cb..0x74f7  (44 bytes)
; ======================================================================


L_74CB:
	ld a,(0b54fh)		;74cb
	inc a			;74ce
	ld a,b			;74cf
	jp nz,L_538C		;74d0
	add a,030h		;74d3
	ld (0b54fh),a		;74d5
	ld a,053h		;74d8
	jp L_5388		;74da
L_74DD:
	ld a,(0b54fh)		;74dd
	or a			;74e0
	ret nz			;74e1
	ld de,074f7h		;74e2
	push hl			;74e5
	call L_74EE		;74e6
	pop hl			;74e9
	ret nz			;74ea
	ld de,07509h		;74eb
L_74EE:
	call L_51EF		;74ee
	ccf			;74f1
	sbc a,a			;74f2
	ld (0b54fh),a		;74f3
	ret			;74f6

; ----------------------------------------------------------------------
; DATOS leido_74F7: lo nombran f05@74E2 (7 bytes)
;   0x74f7..0x74fe  (7 bytes)
DATA_leido_74F7:
	defb 075h,083h,089h,083h,058h,083h,05eh	; 74f7

; ----------------------------------------------------------------------
; DATOS leido_74FE: lo nombran f08@712A, f08@7374 (11 bytes)
;   0x74fe..0x7509  (11 bytes)
DATA_leido_74FE:
	defb 083h,07ch,081h,05ch,08dh,0a6h,082h,0e9h,082h,025h,0ffh	; 74fe  .|.\.....%.

; ----------------------------------------------------------------------
; DATOS leido_7509: lo nombran f05@74EB (5 bytes)
;   0x7509..0x750e  (5 bytes)
DATA_leido_7509:
	defb 089h,083h,043h,083h,067h	; 7509

; ----------------------------------------------------------------------
; DATOS leido_750E: lo nombran f08@72AF (3 bytes)
;   0x750e..0x7511  (3 bytes)
DATA_leido_750E:
	defb 083h,0aeh,093h	; 750e

; ----------------------------------------------------------------------
; DATOS leido_7511: lo nombran f08@7308, f08@7310 (6 bytes)
;   0x7511..0x7517  (6 bytes)
DATA_leido_7511:
	defb 0a9h,082h,0b7h,082h,025h,0ffh	; 7511

; ======================================================================
; CODIGO 0x7517..0x76ea  (467 bytes)
; ======================================================================


letra:		; dibuja un caracter Shift-JIS con la fuente kanji de la RAM principal
	push hl			;7517
	push de			;7518
	push bc			;7519
	push ix		;751a
	push de			;751c
	bit 3,(ix+013h)		;751d
	call nz,L_7568		;7521
	call z,L_7536		;7524
	pop de			;7527
	call L_756D		;7528
	pop ix		;752b
	pop bc			;752d
	pop de			;752e
	ld hl,0b746h		;752f
	res 0,(hl)		;7532
	pop hl			;7534
	ret			;7535
L_7536:
	push de			;7536
	ld e,(ix+00dh)		;7537
	ld h,(ix+00bh)		;753a
	call L_41A1		;753d
	ld a,(0db7dh)		;7540
	or a			;7543
	ld a,(ix+003h)		;7544
	jr z,L_754B		;7547
	sub 004h		;7549
L_754B:
	add a,l			;754b
	add a,(ix+007h)		;754c
	ld e,(ix+00ch)		;754f
	ld h,(ix+00ah)		;7552
	call L_41A1		;7555
	ld h,a			;7558
	ld a,(ix+002h)		;7559
	add a,l			;755c
	ld l,a			;755d
	add a,(ix+006h)		;755e
	ld a,l			;7561
	ld l,h			;7562
	ld h,a			;7563
	pop de			;7564
	jp 0cf91h		;7565
L_7568:
	ld a,(0b746h)		;7568
	dec a			;756b
	ret			;756c
L_756D:
	push ix		;756d
	pop hl			;756f
	push de			;7570
	ld de,0b5e0h		;7571
	or a			;7574
	sbc hl,de		;7575
	pop de			;7577
	ret nz			;7578
	ld a,(ix+011h)		;7579
	cp 002h		;757c
	ret c			;757e
	push ix		;757f
	push de			;7581
	call L_75AC		;7582
	call nc,0c8efh		;7585
	pop de			;7588
	pop ix		;7589
	call L_7595		;758b
	ret c			;758e
	ld l,(ix+019h)		;758f
	jp L_61A4		;7592
L_7595:
	call L_75AC		;7595
	jr c,L_75A8		;7598
	ld a,(ix+00eh)		;759a
	and 004h		;759d
	scf			;759f
	ret nz			;75a0
	ld h,0fdh		;75a1
	and 002h		;75a3
	ld a,01dh		;75a5
	ret z			;75a7
L_75A8:
	ld a,024h		;75a8
	or a			;75aa
	ret			;75ab
L_75AC:
	ld a,081h		;75ac
	cp d			;75ae
	ccf			;75af
	ret c			;75b0
	ld a,0a0h		;75b1
	cp d			;75b3
	ret			;75b4
L_75B5:
	ex af,af'			;75b5
	ld a,(ix+000h)		;75b6
	and 00fh		;75b9
	dec a			;75bb
	jp z,L_764D		;75bc
	dec a			;75bf
	ret z			;75c0
	dec a			;75c1
	jp z,L_76A6		;75c2
	dec a			;75c5
	jp z,L_782C		;75c6
	dec a			;75c9
	jp z,L_76AB		;75ca
	jp p,L_76A3		;75cd
	ex af,af'			;75d0
	or 040h		;75d1
	ld (ix+013h),a		;75d3
	ld (ix+000h),081h		;75d6
	ld (ix+00ah),00ah		;75da
	ld (ix+00bh),008h		;75de
	ld (ix+006h),000h		;75e2
	ld (ix+007h),000h		;75e6
	ld (ix+002h),e		;75ea
	ld (ix+003h),d		;75ed
	ld (ix+008h),c		;75f0
	ld (ix+009h),b		;75f3
	call L_769C		;75f6
	call L_7636		;75f9
	ld a,(ix+013h)		;75fc
	and 007h		;75ff
	ld (ix+00dh),a		;7601
	ld (ix+00ch),000h		;7604
	call L_7610		;7608
	call L_7869		;760b
	jr L_764D		;760e
L_7610:
	ld (ix+019h),0ffh		;7610
	ld a,003h		;7614
	ld (ix+011h),a		;7616
	ld (ix+010h),a		;7619
	ld (ix+015h),a		;761c
	ld a,007h		;761f
	ld (ix+012h),a		;7621
	ld (ix+014h),a		;7624
	ret			;7627
L_7628:
	call L_7636		;7628
	ld a,(ix+00fh)		;762b
	ld (ix+016h),a		;762e
	ld (ix+017h),008h		;7631
	ret			;7635
L_7636:
	push hl			;7636
	ld e,c			;7637
	ld h,(ix+00ah)		;7638
	call L_41A1		;763b
	ld (ix+004h),l		;763e
	ld e,b			;7641
	ld h,(ix+00bh)		;7642
	call L_41A1		;7645
	ld (ix+005h),l		;7648
	pop hl			;764b
	ret			;764c
L_764D:
	ld a,(ix+00ch)		;764d
	cp (ix+008h)		;7650
	call nc,L_7869		;7653
	ld a,(0db80h)		;7656
	and a			;7659
	jr nz,L_7670		;765a
	ld a,(ix+010h)		;765c
	ld hl,0dbbch		;765f
	cp (ix+011h)		;7662
	push af			;7665
	inc a			;7666
	add a,(hl)			;7667
	ld (ix+010h),a		;7668
	pop af			;766b
	ret c			;766c
	ld (ix+010h),a		;766d
L_7670:
	ld (ix+010h),000h		;7670
	ld h,(ix+00fh)		;7674
	ld l,(ix+00eh)		;7677
	call texto		;767a
	jp L_75B5		;767d
L_7680:
	ld a,(ix+01bh)		;7680
	or a			;7683
	jr z,L_7695		;7684
	ld h,a			;7686
	ld l,(ix+01ah)		;7687
	ld (ix+00fh),h		;768a
	ld (ix+00eh),l		;768d
	ld (ix+01bh),000h		;7690
	ret			;7694
L_7695:
	call L_7890		;7695
	ld (ix+000h),002h		;7698
L_769C:
	ld (ix+00fh),h		;769c
	ld (ix+00eh),l		;769f
	ret			;76a2
L_76A3:
	call L_7610		;76a3
L_76A6:
	push hl			;76a6
	call L_77B2		;76a7
	pop hl			;76aa
L_76AB:
	call L_769C		;76ab
	ld (ix+000h),081h		;76ae
	jr L_764D		;76b2

; ----------------------------------------------------------------------
; ===== EL INTERPRETE DE TEXTO: 0xFFxx codigos, 0xFDxx nombres, el resto Shift-JIS =====
; ----------------------------------------------------------------------
texto:		; lee la palabra de (HL): 0xFF -> 0x76E0, 0xFD -> 0x78A3 (nombre), 0x00 -> pausa, otra -> 0x7517 (letra)
	ld e,(hl)			;76b4
	inc hl			;76b5
	ld d,(hl)			;76b6
	inc hl			;76b7
	call L_7895		;76b8
	ld a,d			;76bb
	cp 0ffh		;76bc
	jr z,L_76E0		;76be
	cp 0fdh		;76c0
	jp z,nombre		;76c2
	and a			;76c5
	jr nz,L_76CE		;76c6
	inc a			;76c8
	ld (0db7dh),a		;76c9
	jr L_76D1		;76cc
L_76CE:
	call letra		;76ce
L_76D1:
	ld a,(ix+00dh)		;76d1
	inc a			;76d4
	ld (ix+00dh),a		;76d5
	cp (ix+009h)		;76d8
	jp nc,L_77BD		;76db
	jr L_769C		;76de
L_76E0:
	ld a,e			;76e0
	sub 025h		;76e1
	cp 030h		;76e3
	jr nc,L_7680		;76e5
	call salta_tabla_guarda		;76e7

; ----------------------------------------------------------------------
; DATOS codigos_texto: 24 saltos de los codigos 0xFF25-0xFF3C (0x76E7). El
;   codigo admite 0x25-0x54: de 0x3D en adelante leeria detras de la tabla (48
;   bytes)
;   0x76ea..0x771a  (48 bytes)
DATA_codigos_texto:
	defw 077d5h,077aah,077aah,077aah,077aah,077aah,07680h,077aah	; 76ea
	defw 077b2h,07834h,07843h,0784ch,07860h,07886h,07723h,077abh	; 76fa
	defw 0777dh,07738h,0771ah,077aah,07758h,0777ah,07745h,07732h	; 770a

; ======================================================================
; CODIGO 0x771a..0x7927  (525 bytes)
; ======================================================================


L_771A:
	call L_5317		;771a
	call L_769C		;771d
	jp L_75B5		;7720
L_7723:
	call lee_palabra		;7723
	push hl			;7726
	ex de,hl			;7727
	call 0c7d2h		;7728
	pop hl			;772b
	call L_769C		;772c
	jp L_75B5		;772f
L_7732:
	call L_7869		;7732
	jp L_769C		;7735
L_7738:
	push hl			;7738
	ld hl,0b746h		;7739
	set 0,(hl)		;773c
	pop hl			;773e
	call L_769C		;773f
	jp L_75B5		;7742
L_7745:
	call L_41D6		;7745
	push hl			;7748
	ex de,hl			;7749
	ld (hl),c			;774a
	ex de,hl			;774b
	pop hl			;774c
	ld a,b			;774d
	or a			;774e
	ld a,0e0h		;774f
	cp e			;7751
	jp z,L_41CB		;7752
	jp L_769C		;7755
L_7758:
	call L_77DE		;7758
	push hl			;775b
	push hl			;775c
	ld bc,02b3ah		;775d
	call L_52F1		;7760
	pop de			;7763
	jr c,L_7779		;7764
	sbc hl,de		;7766
	ld a,l			;7768
	srl a		;7769
	dec a			;776b
	ld b,a			;776c
	ld a,(ix+009h)		;776d
	sub b			;7770
	jr nc,L_7774		;7771
	xor a			;7773
L_7774:
	srl a		;7774
	ld (ix+00dh),a		;7776
L_7779:
	pop hl			;7779
L_777A:
	jp L_769C		;777a
L_777D:
	call L_769C		;777d
	call L_7869		;7780
	xor a			;7783
	ld (0b744h),a		;7784
	ld (0b740h),ix		;7787
	call L_769C		;778b
	ld h,(ix+00fh)		;778e
	ld l,(ix+00eh)		;7791
	ld (0b742h),hl		;7794
	push ix		;7797
	pop hl			;7799
	ld bc,00020h		;779a
	ld de,0b680h		;779d
	ldir		;77a0
	ld a,(0b693h)		;77a2
	set 3,a		;77a5
	ld (0b693h),a		;77a7
L_77AA:
	ret			;77aa
L_77AB:
	ld (ix+00dh),000h		;77ab
	jp L_769C		;77af
L_77B2:
	ld a,(ix+013h)		;77b2
	and 007h		;77b5
	cp (ix+00dh)		;77b7
	jp nc,L_769C		;77ba
L_77BD:
	call L_7890		;77bd
	call L_77DE		;77c0
	ld e,(hl)			;77c3
	inc hl			;77c4
	ld d,(hl)			;77c5
	dec hl			;77c6
	ld bc,0ff25h		;77c7
	call L_417D		;77ca
	jp nz,L_769C		;77cd
	inc hl			;77d0
	inc hl			;77d1
	jp L_769C		;77d2
L_77D5:
	call L_7890		;77d5
	call L_77DE		;77d8
	jp L_769C		;77db
L_77DE:
	ld a,(ix+013h)		;77de
	and 007h		;77e1
	ld (ix+00dh),a		;77e3
	ld a,(ix+00ch)		;77e6
	inc a			;77e9
	cp (ix+008h)		;77ea
	jr nc,L_77F3		;77ed
	ld (ix+00ch),a		;77ef
	ret			;77f2
L_77F3:
	push hl			;77f3
	call L_77FB		;77f4
	pop hl			;77f7
	jp L_769C		;77f8
L_77FB:
	ld e,(ix+002h)		;77fb
	ld d,(ix+003h)		;77fe
	push de			;7801
	call L_4189		;7802
	ld b,(ix+005h)		;7805
	ld c,(ix+004h)		;7808
	ld d,(ix+00ah)		;780b
	push de			;780e
	ld a,c			;780f
	sub d			;7810
	ld c,a			;7811
	ld a,d			;7812
	push bc			;7813
	call 0ccbah		;7814
	pop bc			;7817
	pop hl			;7818
	pop de			;7819
	ld a,e			;781a
	add a,c			;781b
	ld e,a			;781c
	ld c,h			;781d
	jp L_7887		;781e
L_7821:
	ld a,(ix+000h)		;7821
	ld (ix+018h),a		;7824
	ld (ix+000h),084h		;7827
	ret			;782b
L_782C:
	ld a,(ix+018h)		;782c
	ld (ix+000h),a		;782f
	jr L_7821		;7832
L_7834:
	ld a,(ix+012h)		;7834
	ld (ix+014h),a		;7837
	ld a,(hl)			;783a
	inc hl			;783b
	inc hl			;783c
	ld (ix+012h),a		;783d
	jp L_769C		;7840
L_7843:
	ld a,(ix+014h)		;7843
	ld (ix+012h),a		;7846
	jp L_769C		;7849
L_784C:
	ld a,(ix+011h)		;784c
	ld (ix+015h),a		;784f
	ld a,004h		;7852
	sub (hl)			;7854
	and 003h		;7855
	inc a			;7857
	inc hl			;7858
	inc hl			;7859
	ld (ix+011h),a		;785a
	jp L_769C		;785d
L_7860:
	ld a,(ix+015h)		;7860
	ld (ix+011h),a		;7863
	jp L_769C		;7866
L_7869:
	push hl			;7869
	ld l,(ix+002h)		;786a
	ld h,(ix+003h)		;786d
	ld c,(ix+004h)		;7870
	ld b,(ix+005h)		;7873
	ld a,088h		;7876
	ld d,000h		;7878
	call 0cdb7h		;787a
	ld (ix+00dh),000h		;787d
	ld (ix+00ch),000h		;7881
	pop hl			;7885
L_7886:
	ret			;7886
L_7887:
	ld l,e			;7887
	ld h,d			;7888
	ld a,088h		;7889
	ld d,000h		;788b
	jp 0cdb7h		;788d
L_7890:
	xor a			;7890
	ld (0db7dh),a		;7891
	ret			;7894
L_7895:
	push hl			;7895
	ld hl,00d0ah		;7896
	or a			;7899
	sbc hl,de		;789a
	jr nz,L_78A1		;789c
	ld de,0ff25h		;789e
L_78A1:
	pop hl			;78a1
	ret			;78a2
nombre:		; 0xFDxx: el nombre de quien habla (tabla de 0x700C) o, con 0xFD00, el texto de 0x6FF0
	push de			;78a3
	call L_769C		;78a4
	pop de			;78a7
	ld a,e			;78a8
	or a			;78a9
	jp z,L_791B		;78aa
	ld h,(ix+00fh)		;78ad
	ld l,(ix+00eh)		;78b0
	ld b,(ix+000h)		;78b3
	ld c,(ix+011h)		;78b6
	push hl			;78b9
	push bc			;78ba
	ld a,e			;78bb
	ld (ix+019h),e		;78bc
	dec a			;78bf
	cp 02eh		;78c0
	ld de,07077h		;78c2
	jr nc,L_78CD		;78c5
	ld de,0700ch		;78c7
	call L_4144		;78ca
L_78CD:
	ex de,hl			;78cd
	ld a,(hl)			;78ce
	inc a			;78cf
	jr z,L_78FA		;78d0
	ld a,(ix+014h)		;78d2
	xor a			;78d5
	or (hl)			;78d6
	inc hl			;78d7
	ld (ix+014h),a		;78d8
	ld (ix+012h),a		;78db
	ld (ix+000h),003h		;78de
	ld (ix+011h),000h		;78e2
	call L_77B2		;78e6
	ld (ix+00dh),000h		;78e9
	ld a,(ix+012h)		;78ed
	and 0f8h		;78f0
	or 005h		;78f2
	ld (ix+012h),a		;78f4
	call L_75B5		;78f7
L_78FA:
	pop bc			;78fa
	pop hl			;78fb
	ld a,(ix+014h)		;78fc
	ld (ix+012h),a		;78ff
	ld (ix+00fh),h		;7902
	ld (ix+00eh),l		;7905
	ld (ix+000h),b		;7908
	ld (ix+011h),c		;790b
	ld a,(ix+013h)		;790e
	and 007h		;7911
	cp (ix+00dh)		;7913
	ret c			;7916
	ld (ix+00dh),a		;7917
	ret			;791a
L_791B:
	ld (ix+01bh),h		;791b
	ld (ix+01ah),l		;791e
	ld hl,06ff0h		;7921
	jp L_769C		;7924

; ----------------------------------------------------------------------
; DATOS ordenes_5C: 27 destinos de la orden 0x5C (0x4B71) (54 bytes)
;   0x7927..0x795d  (54 bytes)
DATA_ordenes_5C:
	defw 079fdh,079fdh,0c4dbh,0c51eh,079feh,0c564h,079f0h,079edh,079ech	; 7927
	defw 079e8h,079e4h,079a7h,079d9h,079d1h,079d2h,079ceh,0c521h,0c51ah	; 7939
	defw 07982h,079a1h,07995h,07995h,0c4eah,0795dh,07967h,079a2h,07973h	; 794b

; ======================================================================
; CODIGO 0x795d..0x7a33  (214 bytes)
; ======================================================================


L_795D:
	ld a,(0b701h)		;795d
	inc a			;7960
	ld de,0101eh		;7961
	jp L_5446		;7964
L_7967:
	call L_7973		;7967
	ld hl,0bd00h		;796a
	ld bc,000ffh		;796d
	jp borra		;7970
L_7973:
	ld hl,0dbcbh		;7973
	ld a,(0b701h)		;7976
	cp (hl)			;7979
	ret z			;797a
	ld (hl),a			;797b
	call 0c5e2h		;797c
	jp L_4C79		;797f
L_7982:
	ld a,001h		;7982
	ld (0dbb7h),a		;7984
	ld a,00ch		;7987
	ld bc,00400h		;7989
	ld hl,00000h		;798c
	ld de,09400h		;798f
	jp 0c36ah		;7992
L_7995:
	ret			;7995
L_7996:
	ld hl,0ef0dh		;7996
	jp 0c88ch		;7999
L_799C:
	ld hl,0ef0bh		;799c
	nop			;799f
	nop			;79a0
L_79A1:
	ret			;79a1
L_79A2:
	call 0ccffh		;79a2
	jr L_79B0		;79a5
L_79A7:
	call 0ccffh		;79a7
	call L_5A44		;79aa
	call L_574F		;79ad
L_79B0:
	ld hl,07c00h		;79b0
	ld bc,00400h		;79b3
	ld a,000h		;79b6
	call 0cc52h		;79b8
	ld hl,00000h		;79bb
	ld bc,000ech		;79be
	ld a,088h		;79c1
	ld d,000h		;79c3
	call 0cdb7h		;79c5
	call 0cd8eh		;79c8
	jp 0cce9h		;79cb
L_79CE:
	jp 0c593h		;79ce
L_79D1:
	or 0afh		;79d1
	ld de,00602h		;79d3
	jp L_5446		;79d6
L_79D9:
	ld a,001h		;79d9
	ld (0b5ddh),a		;79db
	ld a,002h		;79de
	ld (0b51eh),a		;79e0
	ret			;79e3
L_79E4:
	ld a,001h		;79e4
	jr L_79E9		;79e6
L_79E8:
	xor a			;79e8
L_79E9:
	ld (0dbc9h),a		;79e9
L_79EC:
	ret			;79ec
L_79ED:
	jp 0d0e8h		;79ed
L_79F0:
	ld hl,0b750h		;79f0
	ld de,06ff0h		;79f3
	call L_532D		;79f6
	call L_5340		;79f9
	ret			;79fc
L_79FD:
	ret			;79fd
L_79FE:
	xor a			;79fe
	ld (06a6ch),a		;79ff
	inc a			;7a02
	ld (0b5d9h),a		;7a03
	ld (0b51eh),a		;7a06
	ld hl,(0b586h)		;7a09
	sla l		;7a0c
	sla l		;7a0e
	sla h		;7a10
	ld (0ba01h),hl		;7a12
	ld (0ba08h),hl		;7a15
	ld de,(0b588h)		;7a18
	sla e		;7a1c
	sla e		;7a1e
	sla d		;7a20
	ld (0ba03h),de		;7a22
	ret			;7a26
L_7A27:
	ld e,a			;7a27
	ld d,000h		;7a28
	ld hl,07a73h		;7a2a
	add hl,de			;7a2d
	ld a,(hl)			;7a2e
	ld (07a33h),a		;7a2f
	ret			;7a32

; ----------------------------------------------------------------------
; DATOS leido_7A33: lo nombran f05@7A2F, f05@7A36, f05@7A7E (1 bytes)
;   0x7a33..0x7a34  (1 bytes)
DATA_leido_7A33:
	defb 000h	; 7a33

; ======================================================================
; CODIGO 0x7a34..0x7a73  (63 bytes)
; ======================================================================


L_7A34:
	jr c,L_7A53		;7a34
	ld a,(07a33h)		;7a36
	or a			;7a39
	ret z			;7a3a
	push ix		;7a3b
	push hl			;7a3d
	ld l,00dh		;7a3e
	call L_61A4		;7a40
	ld l,00dh		;7a43
	call L_6241		;7a45
	jr nz,L_7A4F		;7a48
	ld a,001h		;7a4a
	ld (0dbcah),a		;7a4c
L_7A4F:
	pop hl			;7a4f
	pop ix		;7a50
	ret			;7a52
L_7A53:
	ld a,(0dbcah)		;7a53
	and a			;7a56
	ret z			;7a57
	xor a			;7a58
	ld (0dbcah),a		;7a59
	push ix		;7a5c
	push hl			;7a5e
	ld l,0b5h		;7a5f
	call L_5E73		;7a61
	call L_658E		;7a64
	ld l,00dh		;7a67
	call L_5E73		;7a69
	call L_6526		;7a6c
	pop hl			;7a6f
	pop ix		;7a70
	ret			;7a72

; ----------------------------------------------------------------------
; DATOS leido_7A73: lo nombran f05@7A2A (10 bytes)
;   0x7a73..0x7a7d  (10 bytes)
DATA_leido_7A73:
	defb 089h,08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h	; 7a73  ..........

; ======================================================================
; CODIGO 0x7a7d..0x7afd  (128 bytes)
; ======================================================================


L_7A7D:
	xor a			;7a7d
	ld (07a33h),a		;7a7e
	call L_7AB0		;7a81
	ret c			;7a84
	cp 03fh		;7a85
	scf			;7a87
	ret z			;7a88
	call L_7A9A		;7a89
	ld l,a			;7a8c
	ld h,083h		;7a8d
	push af			;7a8f
	sub 030h		;7a90
	cp 00ah		;7a92
	call c,L_7A27		;7a94
	pop af			;7a97
	or a			;7a98
	ret			;7a99
L_7A9A:
	ld b,a			;7a9a
	ld a,(0db6ch)		;7a9b
	bit 0,a		;7a9e
	ld a,b			;7aa0
	ret z			;7aa1
	inc l			;7aa2
	jr nz,L_7AA7		;7aa3
	dec a			;7aa5
	ret			;7aa6
L_7AA7:
	ld e,a			;7aa7
	ld a,l			;7aa8
	cp 003h		;7aa9
	ld a,e			;7aab
	ret nz			;7aac
	ld a,023h		;7aad
	ret			;7aaf
L_7AB0:
	ld hl,0db71h		;7ab0
	xor a			;7ab3
	ld b,009h		;7ab4
L_7AB6:
	ld a,(hl)			;7ab6
	dec hl			;7ab7
	dec hl			;7ab8
	or a			;7ab9
	jr nz,L_7AC1		;7aba
	djnz L_7AB6		;7abc
	xor a			;7abe
	scf			;7abf
	ret			;7ac0
L_7AC1:
	ld c,b			;7ac1
	dec c			;7ac2
	ld b,008h		;7ac3
L_7AC5:
	rlca			;7ac5
	jr c,L_7ACC		;7ac6
	djnz L_7AC5		;7ac8
	scf			;7aca
	ret			;7acb
L_7ACC:
	dec b			;7acc
	ld a,c			;7acd
	add a,a			;7ace
	add a,a			;7acf
	add a,a			;7ad0
	add a,b			;7ad1
	ld b,a			;7ad2
	ld a,(0b880h)		;7ad3
	bit 3,a		;7ad6
	ld hl,07afdh		;7ad8
	ld de,07b45h		;7adb
	jr z,L_7AF2		;7ade
	ld a,(0fcadh)		;7ae0
	and a			;7ae3
	ld hl,07b8dh		;7ae4
	ld de,07bd5h		;7ae7
	jr z,L_7AF2		;7aea
	ld hl,07c1dh		;7aec
	ld de,07c65h		;7aef
L_7AF2:
	push de			;7af2
	ld e,b			;7af3
	ld d,000h		;7af4
	add hl,de			;7af6
	ld a,(hl)			;7af7
	pop hl			;7af8
	add hl,de			;7af9
	ld l,(hl)			;7afa
	or a			;7afb
	ret			;7afc

; ----------------------------------------------------------------------
; DATOS leido_7AFD: lo nombran f05@7AD8 (3 bytes)
;   0x7afd..0x7b00  (3 bytes)
DATA_leido_7AFD:
	defb 030h,031h,032h	; 7afd

; ----------------------------------------------------------------------
; DATOS leido_7B00: lo nombran f05@6A05, f05@7D3C, f05@7DD9, f0C@9593 y 2 mas
;   (1 bytes)
;   0x7b00..0x7b01  (1 bytes)
DATA_leido_7B00:
	defb 033h	; 7b00

; ----------------------------------------------------------------------
; DATOS leido_7B01: lo nombran f05@7D26, f0C@967F (7 bytes)
;   0x7b01..0x7b08  (7 bytes)
DATA_leido_7B01:
	defb 034h,035h,036h,037h,038h,039h,023h	; 7b01

; ----------------------------------------------------------------------
; DATOS leido_7B08: lo nombran f0C@957C (12 bytes)
;   0x7b08..0x7b14  (12 bytes)
DATA_leido_7B08:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b08  ????????????

; ----------------------------------------------------------------------
; DATOS leido_7B14: lo nombran f05@6745, f08@7B0B (15 bytes)
;   0x7b14..0x7b23  (15 bytes)
DATA_leido_7B14:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b14  ???????????????

; ----------------------------------------------------------------------
; DATOS leido_7B23: lo nombran f08@7B1E (34 bytes)
;   0x7b23..0x7b45  (34 bytes)
DATA_leido_7B23:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b23  ????????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,008h,03fh,00dh,03fh,0f0h,03fh,008h,03fh,03fh	; 7b33  ???????.?.?.?.??
	defb 03fh,03fh	; 7b43

; ----------------------------------------------------------------------
; DATOS leido_7B45: lo nombran f05@7ADB (18 bytes)
;   0x7b45..0x7b57  (18 bytes)
DATA_leido_7B45:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b45  ????????????????
	defb 03fh,03fh	; 7b55

; ----------------------------------------------------------------------
; DATOS leido_7B57: lo nombran f0D@8AAB (41 bytes)
;   0x7b57..0x7b80  (41 bytes)
DATA_leido_7B57:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b57  ????????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b67  ????????????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b77  ?????????

; ----------------------------------------------------------------------
; DATOS leido_7B80: lo nombran f04@CD1B, f05@66EF (8 bytes)
;   0x7b80..0x7b88  (8 bytes)
DATA_leido_7B80:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b80  ????????

; ----------------------------------------------------------------------
; DATOS leido_7B88: lo nombran f08@72E1 (5 bytes)
;   0x7b88..0x7b8d  (5 bytes)
DATA_leido_7B88:
	defb 03fh,03fh,03fh,03fh,03fh	; 7b88

; ----------------------------------------------------------------------
; DATOS leido_7B8D: lo nombran f05@7AE4 (16 bytes)
;   0x7b8d..0x7b9d  (16 bytes)
DATA_leido_7B8D:
	defb 0bdh,091h,093h,095h,097h,099h,0b9h,0bah,0bbh,0bch,0d9h,0dah,0dbh,0dch,0ddh,0d2h	; 7b8d  ................

; ----------------------------------------------------------------------
; DATOS leido_7B9D: lo nombran f08@7B92 (16 bytes)
;   0x7b9d..0x7bad  (16 bytes)
DATA_leido_7B9D:
	defb 021h,026h,0d8h,0dfh,099h,0e3h,0a4h,0b7h,0b3h,0a8h,09eh,0aah,0ach,0cdh,0c4h,0ceh	; 7b9d  !&..............

; ----------------------------------------------------------------------
; DATOS leido_7BAD: lo nombran f08@7B8B (15 bytes)
;   0x7bad..0x7bbc  (15 bytes)
DATA_leido_7BAD:
	defb 0d0h,0d1h,0d6h,0d4h,0c7h,0cah,09ah,0a0h,0a6h,0a2h,0c1h,0b5h,09ch,0b0h,0beh	; 7bad  ...............

; ----------------------------------------------------------------------
; DATOS leido_7BBC: lo nombran f08@7BB6 (4 bytes)
;   0x7bbc..0x7bc0  (4 bytes)
DATA_leido_7BBC:
	defb 0aeh,03fh,03fh,03fh	; 7bbc

; ----------------------------------------------------------------------
; DATOS leido_7BC0: lo nombran f0D@8A84 (9 bytes)
;   0x7bc0..0x7bc9  (9 bytes)
DATA_leido_7BC0:
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7bc0  ?????????

; ----------------------------------------------------------------------
; DATOS leido_7BC9: lo nombran f0D@8ACB (12 bytes)
;   0x7bc9..0x7bd5  (12 bytes)
DATA_leido_7BC9:
	defb 03fh,008h,03fh,00dh,03fh,0f0h,03fh,008h,03fh,03fh,03fh,03fh	; 7bc9  ?.?.?.?.????

; ----------------------------------------------------------------------
; DATOS leido_7BD5: lo nombran f05@7AE7 (4 bytes)
;   0x7bd5..0x7bd9  (4 bytes)
DATA_leido_7BD5:
	defb 000h,0ffh,0ffh,0ffh	; 7bd5

; ----------------------------------------------------------------------
; DATOS leido_7BD9: lo nombran f08@7BCD (12 bytes)
;   0x7bd9..0x7be5  (12 bytes)
DATA_leido_7BD9:
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7bd9  ............

; ----------------------------------------------------------------------
; DATOS leido_7BE5: lo nombran f08@7BA7 (10 bytes)
;   0x7be5..0x7bef  (10 bytes)
DATA_leido_7BE5:
	defb 002h,000h,0ffh,000h,000h,000h,001h,001h,0ffh,001h	; 7be5  ..........

; ----------------------------------------------------------------------
; DATOS leido_7BEF: lo nombran f08@7BE7 (17 bytes)
;   0x7bef..0x7c00  (17 bytes)
DATA_leido_7BEF:
	defb 001h,001h,001h,000h,001h,000h,000h,000h,0ffh,0ffh,001h,059h,001h,001h,001h,001h	; 7bef  ...........Y....
	defb 001h	; 7bff

; ----------------------------------------------------------------------
; DATOS leido_7C00: lo nombran f05@65A5, f05@65C1, f05@79B0, f08@7220 y 1 mas
;   (29 bytes)
;   0x7c00..0x7c1d  (29 bytes)
DATA_leido_7C00:
	defb 001h,001h,001h,001h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c10  .............

; ----------------------------------------------------------------------
; DATOS leido_7C1D: lo nombran f05@7AEC (72 bytes)
;   0x7c1d..0x7c65  (72 bytes)
DATA_leido_7C1D:
	defb 0dfh,0bbh,0c4h,091h,095h,097h,099h,0d4h,0d6h,0d8h,0cah,0c7h,023h,021h,026h,0dch	; 7c1d  ............#!&.
	defb 0a0h,0d0h,0bch,0dbh,0d1h,0ddh,0b0h,0a2h,0ach,0a6h,093h,0beh,09ch,09eh,0bah,0cdh	; 7c2d  ................
	defb 0bdh,0dah,0d2h,0ceh,0d9h,0aah,0aeh,0a8h,0b7h,09ah,0b9h,0c1h,0b5h,0a4h,0e3h,0b3h	; 7c3d  ................
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh,008h,03fh,00dh	; 7c4d  ?????????????.?.
	defb 03fh,0f0h,03fh,008h,03fh,03fh,03fh,03fh	; 7c5d  ?.?.????

; ----------------------------------------------------------------------
; DATOS leido_7C65: lo nombran f05@7AEF (72 bytes)
;   0x7c65..0x7cad  (72 bytes)
DATA_leido_7C65:
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,059h,001h,000h,002h,000h,000h	; 7c65  ..........Y.....
	defb 001h,000h,000h,000h,000h,000h,001h,001h,001h,001h,0ffh,001h,001h,001h,000h,000h	; 7c75  ................
	defb 000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,000h,001h,001h,001h,000h,0ffh	; 7c85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7c95  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7ca5  ........

; ======================================================================
; CODIGO 0x7cad..0x7cc3  (22 bytes)
; ======================================================================


L_7CAD:
	push hl			;7cad
	ld hl,07cc3h		;7cae
	ld bc,00014h		;7cb1
	cpir		;7cb4
	pop hl			;7cb6
	ret			;7cb7
L_7CB8:
	push hl			;7cb8
	ld hl,07cd7h		;7cb9
	ld bc,00005h		;7cbc
	cpir		;7cbf
	pop hl			;7cc1
	ret			;7cc2

; ----------------------------------------------------------------------
; DATOS leido_7CC3: lo nombran f05@7CAE (20 bytes)
;   0x7cc3..0x7cd7  (20 bytes)
DATA_leido_7CC3:
	defb 04ah,04ch,04eh,050h,052h,054h,056h,058h,05ah,05ch,05eh,060h,063h,065h,067h,06eh	; 7cc3  JLNPRTVXZ\^`cegn
	defb 071h,074h,077h,07ah	; 7cd3

; ----------------------------------------------------------------------
; DATOS leido_7CD7: lo nombran f05@7CB9 (7 bytes)
;   0x7cd7..0x7cde  (7 bytes)
DATA_leido_7CD7:
	defb 06eh,071h,074h,077h,07ah,000h,000h	; 7cd7

; ======================================================================
; CODIGO 0x7cde..0x7d52  (116 bytes)
; ======================================================================


L_7CDE:
	xor a			;7cde
	ld (0d200h),a		;7cdf
	ld ix,0ba1eh		;7ce2
	ld b,003h		;7ce6
L_7CE8:
	push bc			;7ce8
	call L_7CFB		;7ce9
	pop bc			;7cec
	ld de,00018h		;7ced
	add ix,de		;7cf0
	djnz L_7CE8		;7cf2
	ld a,(0d200h)		;7cf4
	and a			;7cf7
	ret z			;7cf8
	scf			;7cf9
	ret			;7cfa
L_7CFB:
	ld a,(ix+000h)		;7cfb
	and a			;7cfe
	ret z			;7cff
	ld a,001h		;7d00
	ld (0d200h),a		;7d02
	dec (ix+002h)		;7d05
	ret nz			;7d08
	dec (ix+005h)		;7d09
	jr z,L_7D38		;7d0c
	ld a,(ix+005h)		;7d0e
	cp 001h		;7d11
	jr nz,L_7D19		;7d13
	ld (ix+016h),001h		;7d15
L_7D19:
	ld a,(ix+005h)		;7d19
	ld de,07d52h		;7d1c
	call suma_de_a		;7d1f
	ld a,(ix+001h)		;7d22
	add a,a			;7d25
	ld hl,07b01h		;7d26
	call suma_hl_a		;7d29
	ld a,(de)			;7d2c
	ld bc,00001h		;7d2d
	call 0cc52h		;7d30
	ld (ix+002h),001h		;7d33
	ret			;7d37
L_7D38:
	ld a,(ix+001h)		;7d38
	add a,a			;7d3b
	ld hl,07b00h		;7d3c
	call suma_hl_a		;7d3f
	ld a,0e0h		;7d42
	ld bc,00001h		;7d44
	call 0cc52h		;7d47
	xor a			;7d4a
	ld (ix+000h),a		;7d4b
	ld (ix+016h),a		;7d4e
	ret			;7d51

; ----------------------------------------------------------------------
; DATOS leido_7D52: lo nombran f05@7D1C (5 bytes)
;   0x7d52..0x7d57  (5 bytes)
DATA_leido_7D52:
	defb 000h,090h,08ch,088h,084h	; 7d52

; ======================================================================
; CODIGO 0x7d57..0x7dfd  (166 bytes)
; ======================================================================


L_7D57:
	ld a,(0ba00h)		;7d57
	and a			;7d5a
	ret z			;7d5b
	ld a,(0db15h)		;7d5c
	sub 031h		;7d5f
	cp 009h		;7d61
	ld c,a			;7d63
	jr c,L_7D87		;7d64
	ld a,(0db15h)		;7d66
	cp 04fh		;7d69
	ld c,005h		;7d6b
	jr z,L_7D87		;7d6d
	dec c			;7d6f
	cp 049h		;7d70
	jr z,L_7D87		;7d72
	dec c			;7d74
	cp 055h		;7d75
	jr z,L_7D87		;7d77
	dec c			;7d79
	cp 04ch		;7d7a
	jr z,L_7D87		;7d7c
	dec c			;7d7e
	cp 04bh		;7d7f
	jr z,L_7D87		;7d81
	dec c			;7d83
	cp 04ah		;7d84
	ret nz			;7d86
L_7D87:
	inc c			;7d87
	call L_6A4E		;7d88
	ret c			;7d8b
	call L_7ECF		;7d8c
	call L_7E01		;7d8f
	ld b,e			;7d92
	ld a,c			;7d93
	add a,a			;7d94
	ld d,a			;7d95
	add a,a			;7d96
	add a,d			;7d97
	ld de,07ee2h		;7d98
	call suma_de_a		;7d9b
	push hl			;7d9e
	pop ix		;7d9f
	ld (hl),c			;7da1
	inc hl			;7da2
	ld (hl),000h		;7da3
	inc hl			;7da5
	ld (hl),001h		;7da6
	inc hl			;7da8
	ld a,(de)			;7da9
	ld (ix+012h),a		;7daa
	inc de			;7dad
	ld a,(de)			;7dae
	ld (ix+013h),a		;7daf
	inc de			;7db2
	ld a,(de)			;7db3
	ld (ix+014h),a		;7db4
	inc de			;7db7
	ld a,(de)			;7db8
	ld (ix+015h),a		;7db9
	inc de			;7dbc
	ld a,(de)			;7dbd
	ld (ix+007h),a		;7dbe
	ld (07dfdh),a		;7dc1
	inc de			;7dc4
	ld a,(de)			;7dc5
	ld (ix+009h),a		;7dc6
	ld (07dfeh),a		;7dc9
	ld (ix+005h),004h		;7dcc
	ld (ix+002h),001h		;7dd0
	ld (ix+001h),b		;7dd4
	ld a,b			;7dd7
	add a,a			;7dd8
	ld de,07b00h		;7dd9
	call suma_de_a		;7ddc
	ld hl,07dfdh		;7ddf
	ld bc,00004h		;7de2
	call 0cc3ch		;7de5
	ld a,(ix+001h)		;7de8
	add a,a			;7deb
	add a,a			;7dec
	add a,a			;7ded
	ld hl,07a00h		;7dee
	call suma_hl_a		;7df1
	ld a,(07e00h)		;7df4
	ld bc,00010h		;7df7
	jp 0cc52h		;7dfa

; ----------------------------------------------------------------------
; DATOS leido_7DFD: lo nombran f05@7DC1, f05@7DDF (1 bytes)
;   0x7dfd..0x7dfe  (1 bytes)
DATA_leido_7DFD:
	defb 000h	; 7dfd

; ----------------------------------------------------------------------
; DATOS leido_7DFE: lo nombran f05@7DC9 (2 bytes)
;   0x7dfe..0x7e00  (2 bytes)
DATA_leido_7DFE:
	defb 000h,084h	; 7dfe

; ----------------------------------------------------------------------
; DATOS leido_7E00: lo nombran f05@7DF4, f46@80BB (1 bytes)
;   0x7e00..0x7e01  (1 bytes)
DATA_leido_7E00:
	defb 00ah	; 7e00

; ======================================================================
; CODIGO 0x7e01..0x7ee8  (231 bytes)
; ======================================================================


L_7E01:
	ld a,002h		;7e01
	push de			;7e03
	push bc			;7e04
	push ix		;7e05
	push hl			;7e07
	add a,a			;7e08
	ld hl,0d139h		;7e09
	call suma_hl_a		;7e0c
	ld a,(hl)			;7e0f
	inc hl			;7e10
	ld h,(hl)			;7e11
	ld l,a			;7e12
	call 0c88ch		;7e13
	pop hl			;7e16
	pop ix		;7e17
	pop bc			;7e19
	pop de			;7e1a
	ret			;7e1b
L_7E1C:
	xor a			;7e1c
	ld (07e3bh),a		;7e1d
	ld (0b5abh),a		;7e20
	ld ix,08e00h		;7e23
	ld b,00fh		;7e27
L_7E29:
	ld a,(ix+000h)		;7e29
	cp 047h		;7e2c
	push bc			;7e2e
	call z,L_7E41		;7e2f
	pop bc			;7e32
	ld de,00020h		;7e33
	add ix,de		;7e36
	djnz L_7E29		;7e38
	ld a,000h		;7e3a
	and a			;7e3c
	ret z			;7e3d
	jp L_65A5		;7e3e
L_7E41:
	ld a,(07e3bh)		;7e41
	and a			;7e44
	call z,L_65CD		;7e45
	ld a,001h		;7e48
	ld (07e3bh),a		;7e4a
	dec (ix+00dh)		;7e4d
	jr nz,L_7E5F		;7e50
	ld (ix+000h),000h		;7e52
	call L_6D97		;7e56
	ld a,001h		;7e59
	ld (0b5a5h),a		;7e5b
	ret			;7e5e
L_7E5F:
	ld a,001h		;7e5f
	ld (0b5abh),a		;7e61
	ld a,(ix+002h)		;7e64
	sub (ix+019h)		;7e67
	ld (ix+002h),a		;7e6a
	ld a,(ix+001h)		;7e6d
	sub (ix+01ah)		;7e70
	ld (ix+001h),a		;7e73
	ld a,(ix+004h)		;7e76
	add a,(ix+019h)		;7e79
	add a,(ix+019h)		;7e7c
	ld (ix+004h),a		;7e7f
	ld a,(ix+003h)		;7e82
	add a,(ix+01ah)		;7e85
	add a,(ix+01ah)		;7e88
	ld (ix+003h),a		;7e8b
	ld a,(0b5a9h)		;7e8e
	and a			;7e91
	ret nz			;7e92
	ld e,(ix+002h)		;7e93
	ld d,(ix+001h)		;7e96
	ld c,(ix+004h)		;7e99
	ld b,(ix+003h)		;7e9c
	xor a			;7e9f
	jp L_65B1		;7ea0
L_7EA3:
	ld a,(0b5a9h)		;7ea3
	and a			;7ea6
	ret nz			;7ea7
	ld a,(0b5abh)		;7ea8
	and a			;7eab
	ret nz			;7eac
	ld a,00eh		;7ead
	jp L_66B7		;7eaf
L_7EB2:
	push ix		;7eb2
	ld ix,0ba1eh		;7eb4
	ld b,003h		;7eb8
	ld de,00018h		;7eba
L_7EBD:
	ld (ix+002h),001h		;7ebd
	ld (ix+005h),001h		;7ec1
	add ix,de		;7ec5
	djnz L_7EBD		;7ec7
	call L_7CDE		;7ec9
	pop ix		;7ecc
	ret			;7ece
L_7ECF:
	ld a,(093c4h)		;7ecf
	cp 007h		;7ed2
	jr z,L_7EDD		;7ed4
	cp 008h		;7ed6
	jr z,L_7EDD		;7ed8
	cp 009h		;7eda
	ret nz			;7edc
L_7EDD:
	ld a,(0b5a2h)		;7edd
	add a,001h		;7ee0
	daa			;7ee2
	ret z			;7ee3
	ld (0b5a2h),a		;7ee4
	ret			;7ee7

; ----------------------------------------------------------------------
; DATOS suelto_7EE8: nadie lo lee ni lo apunta (6 bytes)
;   0x7ee8..0x7eee  (6 bytes)
DATA_suelto_7EE8:
	defb 02ah,000h,012h,01eh,054h,018h	; 7ee8

; ----------------------------------------------------------------------
; DATOS leido_7EEE: lo nombran f08@7DD2 (15 bytes)
;   0x7eee..0x7efd  (15 bytes)
DATA_leido_7EEE:
	defb 02ah,022h,012h,014h,054h,048h,02ah,03ah,012h,01eh,054h,078h,016h,000h,010h	; 7eee  *"..TH*:..Tx...

; ----------------------------------------------------------------------
; DATOS leido_7EFD: lo nombran f05@7FA1 (4 bytes)
;   0x7efd..0x7f01  (4 bytes)
DATA_leido_7EFD:
	defb 01eh,02ch,018h,016h	; 7efd

; ----------------------------------------------------------------------
; DATOS leido_7F01: lo nombran f09@7094 (1 bytes)
;   0x7f01..0x7f02  (1 bytes)
DATA_leido_7F01:
	defb 022h	; 7f01

; ----------------------------------------------------------------------
; DATOS leido_7F02: lo nombran f08@7DD8 (9 bytes)
;   0x7f02..0x7f0b  (9 bytes)
DATA_leido_7F02:
	defb 010h,014h,02ch,048h,016h,03ah,010h,01eh,02ch	; 7f02  ..,H.:..,

; ----------------------------------------------------------------------
; DATOS leido_7F0B: lo nombran f08@7DDE (9 bytes)
;   0x7f0b..0x7f14  (9 bytes)
DATA_leido_7F0B:
	defb 078h,000h,000h,012h,01eh,004h,018h,000h,022h	; 7f0b  x......."

; ----------------------------------------------------------------------
; DATOS leido_7F14: lo nombran f08@7DE4 (9 bytes)
;   0x7f14..0x7f1d  (9 bytes)
DATA_leido_7F14:
	defb 012h,014h,004h,048h,000h,03ah,012h,01eh,004h	; 7f14  ...H.:...

; ----------------------------------------------------------------------
; DATOS leido_7F1D: lo nombran f08@7DEA (1 bytes)
;   0x7f1d..0x7f1e  (1 bytes)
DATA_leido_7F1D:
	defb 078h	; 7f1d

; ======================================================================
; CODIGO 0x7f1e..0x7fe6  (200 bytes)
; ======================================================================


L_7F1E:
	call L_7F31		;7f1e
	call L_7FBE		;7f21
	ccf			;7f24
	sbc a,a			;7f25
	push af			;7f26
	ld de,00801h		;7f27
	call L_5446		;7f2a
	pop af			;7f2d
	ret z			;7f2e
	jr L_7F9A		;7f2f
L_7F31:
	ld ix,0ba1eh		;7f31
	ld b,003h		;7f35
L_7F37:
	ld a,(ix+016h)		;7f37
	and a			;7f3a
	call nz,L_7F46		;7f3b
	ld de,00018h		;7f3e
	add ix,de		;7f41
	djnz L_7F37		;7f43
	ret			;7f45
L_7F46:
	ld iy,08e00h		;7f46
	ld c,00fh		;7f4a
L_7F4C:
	push bc			;7f4c
	bit 4,(iy+01dh)		;7f4d
	call nz,L_7F5E		;7f51
	ld de,00020h		;7f54
	add iy,de		;7f57
	pop bc			;7f59
	dec c			;7f5a
	jr nz,L_7F4C		;7f5b
	ret			;7f5d
L_7F5E:
	bit 3,(iy+01dh)		;7f5e
	ret nz			;7f62
	ld a,(iy+002h)		;7f63
	inc a			;7f66
	add a,a			;7f67
	add a,a			;7f68
	ld l,a			;7f69
	ld a,(iy+001h)		;7f6a
	add a,a			;7f6d
	add a,a			;7f6e
	ld h,a			;7f6f
	ld a,(iy+004h)		;7f70
	dec a			;7f73
	dec a			;7f74
	add a,a			;7f75
	add a,a			;7f76
	ld e,a			;7f77
	ld a,(iy+003h)		;7f78
	add a,a			;7f7b
	add a,a			;7f7c
	ld d,a			;7f7d
	ld a,e			;7f7e
	add a,(ix+014h)		;7f7f
	ld c,a			;7f82
	ld a,e			;7f83
	add a,l			;7f84
	sub (ix+012h)		;7f85
	ld b,a			;7f88
	ld a,c			;7f89
	sub b			;7f8a
	ret c			;7f8b
	ld a,d			;7f8c
	add a,(ix+015h)		;7f8d
	ld c,a			;7f90
	ld a,d			;7f91
	add a,h			;7f92
	sub (ix+013h)		;7f93
	ld b,a			;7f96
	ld a,c			;7f97
	sub b			;7f98
	ret c			;7f99
L_7F9A:
	set 3,(iy+01dh)		;7f9a
	ld (iy+00dh),001h		;7f9e
	ld a,(iy+013h)		;7fa2
	cp 008h		;7fa5
	jr z,L_7FB5		;7fa7
	cp 00dh		;7fa9
	jr z,L_7FBB		;7fab
	ld a,001h		;7fad
	ld de,00802h		;7faf
	jp L_5446		;7fb2
L_7FB5:
	ld de,00803h		;7fb5
	call L_5446		;7fb8
L_7FBB:
	jp L_6D97		;7fbb
L_7FBE:
	ld iy,08e00h		;7fbe
	ld bc,00f00h		;7fc2
	ld de,00020h		;7fc5
L_7FC8:
	ld a,(iy+000h)		;7fc8
	or a			;7fcb
	jr z,L_7FDB		;7fcc
	ld a,(iy+013h)		;7fce
	cp 0d9h		;7fd1
	call z,L_7FE4		;7fd3
	cp 020h		;7fd6
	call z,L_7FE4		;7fd8
L_7FDB:
	add iy,de		;7fdb
	djnz L_7FC8		;7fdd
	ld a,c			;7fdf
	or a			;7fe0
	ret z			;7fe1
	scf			;7fe2
	ret			;7fe3
L_7FE4:
	inc c			;7fe4
	ret			;7fe5

; ----------------------------------------------------------------------
; DATOS suelto_7FE6: nadie lo lee ni lo apunta (18 bytes)
;   0x7fe6..0x7ff8  (18 bytes)
DATA_suelto_7FE6:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fe6  ................
	defb 0ffh,0ffh	; 7ff6

; ----------------------------------------------------------------------
; DATOS leido_7FF8: lo nombran f05@63FF (7 bytes)
;   0x7ff8..0x7fff  (7 bytes)
DATA_leido_7FF8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,057h	; 7ff8

; ----------------------------------------------------------------------
; DATOS leido_7FFF: lo nombran f44@6D63 (1 bytes)
;   0x7fff..0x8000  (1 bytes)
DATA_leido_7FFF:
	defb 0ffh	; 7fff
