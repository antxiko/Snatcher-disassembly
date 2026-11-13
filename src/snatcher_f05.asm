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

; ======================================================================
; CODIGO 0x4000..0x4084  (132 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ENASLT PROPIO: cambia de slot tambien la pagina 0 =====
; ----------------------------------------------------------------------
enaslt:		; HL = pagina, A = slot (como la BIOS 0x0024)
	di			;4000
	call slot_mascaras		;4001   ; mascaras del slot (0x4021)
	jp m,enaslt_exp		;4004   ; slot expandido: 0x400E
	in a,(0a8h)		;4007   ; el slot primario de la pagina
	and c			;4009   ; sin los bits de la pagina
	or b			;400a   ; con el slot
	out (0a8h),a		;400b   ; a la vez
	ret			;400d
enaslt_exp:		; slot expandido: el subslot (0x4046), apuntado en 0xFCC5 + slot, y despues el primario
	push hl			;400e
	call subslot		;400f   ; el subslot
	ld c,a			;4012
	ld b,000h		;4013   ; BC = el slot
	ld a,l			;4015
	and h			;4016
	or d			;4017   ; los bits del subslot en su sitio
	ld hl,0fcc5h		;4018   ; SLTTBL (0xFCC5 + slot)
	add hl,bc			;401b
	ld (hl),a			;401c   ; SLTTBL + slot = el registro nuevo
	pop hl			;401d
	ld a,c			;401e   ; y el primario
	jr enaslt		;401f
slot_mascaras:		; A = slot, H = pagina: E = bits de la pagina, C = su mascara, B = el slot en su sitio; signo = expandido
	di			;4021   ; DI
	push af			;4022
	ld a,h			;4023   ; pagina = H / 0x40
	rlca			;4024
	rlca			;4025
	and 003h		;4026   ; 0-3
	ld e,a			;4028
	ld a,0c0h		;4029   ; la mascara de la pagina 0 (0xC0 rotada)
slot_mascaras2:		; E = 0x03 << (pagina * 2)
	rlca			;402b   ; dos bits por pagina
	rlca			;402c
	dec e			;402d
	jp p,slot_mascaras2		;402e   ; hasta la pagina
	ld e,a			;4031   ; E = los bits de la pagina
	cpl			;4032
	ld c,a			;4033   ; C = su contrario
	pop af			;4034
	push af			;4035   ; slot primario
	and 003h		;4036
	inc a			;4038
	ld b,a			;4039   ; B = slot + 1
	ld a,0abh		;403a   ; 0xAB + 0x55 = 0x00: empieza en 0
slot_mascaras3:		; D = slot repetido en las 4 paginas (0x55 * slot)
	add a,055h		;403c   ; + 0x55
	djnz slot_mascaras3		;403e   ; slot + 1 veces
	ld d,a			;4040
	and e			;4041
	ld b,a			;4042   ; B = el slot en los bits de la pagina
	pop af			;4043
	and a			;4044   ; S = bit 7 del slot (expandido)
	ret			;4045
subslot:		; el registro de subslots (0xFFFF) del slot A: la pagina 3 al slot, cambia los bits y la devuelve
	push af			;4046
	ld a,d			;4047   ; la pagina 3 del slot pedido
	and 0c0h		;4048
	ld c,a			;404a   ; C = los bits de la pagina 3 del slot
	pop af			;404b
	push af			;404c
	ld d,a			;404d
	in a,(0a8h)		;404e
	ld b,a			;4050   ; B = como estaba
	and 03fh		;4051
	or c			;4053
	out (0a8h),a		;4054   ; la pagina 3 al slot
	ld a,d			;4056   ; el subslot
	rrca			;4057
	rrca			;4058
	and 003h		;4059
	ld d,a			;405b   ; D = el subslot
	ld a,0abh		;405c
subslot2:		; repetido en las 4 paginas
	add a,055h		;405e   ; + 0x55
	dec d			;4060
	jp p,subslot2		;4061   ; subslot + 1 veces
	and e			;4064
	ld d,a			;4065   ; D = el subslot en los bits de la pagina
	ld a,e			;4066
	cpl			;4067
	ld h,a			;4068   ; H = la mascara contraria
	ld a,(0ffffh)		;4069   ; 0xFFFF se lee invertido
	cpl			;406c
	ld l,a			;406d   ; L = los subslots de ahora
	and h			;406e
	or d			;406f   ; con el nuevo
	ld (0ffffh),a		;4070   ; escrito
	ld a,b			;4073   ; la pagina 3 como estaba
	out (0a8h),a		;4074
	pop af			;4076
	and 003h		;4077   ; A = el slot primario
	ret			;4079

; ----------------------------------------------------------------------
; ===== CADA CUADRO (desde la interrupcion del cargador, 0xC0A2): estados de 0xDB10 =====
; ----------------------------------------------------------------------
cada_cuadro:		; despacha por el estado 0xDB10 con la tabla de 0x4084
	ld hl,0db11h		;407a   ; 0xDB11: cuadros
	inc (hl)			;407d
	ld a,(0db10h)		;407e   ; 0xDB10: el estado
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
	call 0cccfh		;408e   ; -> f04 pantalla_negra | pantalla negra
	ld a,006h		;4091   ; f06 en 0x8000
	ld hl,00000h		;4093
	ld bc,00600h		;4096   ; 0x600 bytes
	ld de,08000h		;4099
	call 0c373h		;409c   ; -> f04 lee_fichero_sin_timi2
	call 08000h		;409f   ; -> f06 f06_entrada
estado_sig:		; 0xDB10 + 1
	ld hl,0db10h		;40a2   ; el estado siguiente
	inc (hl)			;40a5
	ret			;40a6
estado_1:		; f06 cada cuadro hasta que 0xDB7A = 1
	call 0806dh		;40a7   ; -> f06 f06_cada_cuadro | 0x806D
	ld a,(0db7ah)		;40aa
	or a			;40ad
	ret z			;40ae   ; aun no
	jr estado_sig		;40af
estado_2:		; pasa al 3 (saltandose el depurador)
	jr estado_sig		;40b1   ; al siguiente
carga_depurador:		; MUERTO: fichero 44 al banco 8 (la tabla da 0x40B1, jr 0x40A2)
	di			;40b3
	call 0c2edh		;40b4   ; -> f04 registros_banco | banco 8 en 0x8000
	ld a,008h		;40b7
	call 0c2ddh		;40b9   ; -> f04 banco_8000
	call 0c2fbh		;40bc   ; -> f04 ram_escribible
	ld a,044h		;40bf   ; fichero 44
	ld bc,01200h		;40c1
	ld hl,00000h		;40c4   ; desde el principio
	ld de,08000h		;40c7   ; a 0x8000
	call 0c373h		;40ca   ; -> f04 lee_fichero_sin_timi2
	call 0c2edh		;40cd   ; -> f04 registros_banco | banco 2 otra vez
	ld a,002h		;40d0
	call 0c2ddh		;40d2   ; -> f04 banco_8000
	call 0c2fbh		;40d5   ; -> f04 ram_escribible
	ei			;40d8
estado_3:		; prepara el juego (0x450F) y al estado 4
	nop			;40d9   ; seis nop
	nop			;40da
	nop			;40db
	nop			;40dc
	nop			;40dd
	nop			;40de
	call juego_prepara		;40df   ; 0x450F
	jr estado_sig		;40e2   ; y al estado 4
borra:		; pone a 0 BC bytes desde HL
	xor a			;40e4   ; A = 0
rellena:		; BC bytes de A desde HL
	ld d,h			;40e5   ; DE = HL + 1
	ld e,l			;40e6
	inc de			;40e7
	ld (hl),a			;40e8
	ldir		;40e9   ; todo del primero
	ret			;40eb
azar_guarda:		; 0xB51C = la semilla del azar (0xDB13)
	ld de,(0db13h)		;40ec   ; 0xDB13
	ld (0b51ch),de		;40f0
	ret			;40f4
azar_repon:		; la semilla otra vez desde 0xB51C
	ld de,(0b51ch)		;40f5   ; 0xB51C
	ld (0db13h),de		;40f9
	ret			;40fd
azar_mod:		; A = azar (0x4136) modulo A+1
	push af			;40fe   ; 0x4136
	call azar_r		;40ff
	jr modulo		;4102   ; A modulo A + 1
azar_mod2:		; A = azar (0x4110) modulo A+1
	push af			;4104   ; 0x4110
	call azar		;4105
modulo:		; A modulo B
	pop bc			;4108   ; B = el maximo + 1
	inc b			;4109
	ret z			;410a   ; B = 0: tal cual
modulo2:		; resta
	sub b			;410b   ; hasta que no se pueda
	jr nc,modulo2		;410c
	add a,b			;410e   ; A = el resto
	ret			;410f
azar:		; 0xDB13 = f(0xDB13) (desplazamientos, xor y + 0x95ED + 1); A = H xor L
	push hl			;4110
	push de			;4111
	ld hl,(0db13h)		;4112   ; HL * 8
	adc hl,hl		;4115   ; *2
	adc hl,hl		;4117   ; *4
	adc hl,hl		;4119   ; *8
	ld de,(0db13h)		;411b
	ld a,h			;411f   ; mezcla con las mascaras 0xB3 y 0x5A
	and 0b3h		;4120
	xor d			;4122   ; D = (H & 0xB3) ^ D
	ld d,a			;4123
	ld a,l			;4124
	and 05ah		;4125
	xor e			;4127
	ld e,a			;4128   ; E = (L & 0x5A) ^ E
	ld hl,095edh		;4129   ; + 0x95EE
	add hl,de			;412c
	inc hl			;412d
	ld (0db13h),hl		;412e   ; la semilla nueva
	ld a,h			;4131
	xor l			;4132   ; A = H ^ L
	pop de			;4133
	pop hl			;4134
	ret			;4135
azar_r:		; azar mezclado con el registro R
	call azar		;4136   ; 0x4110
	push bc			;4139
	ld b,a			;413a
	ld a,r		;413b   ; R / 8
	rra			;413d
	rra			;413e
	rra			;413f
	xor b			;4140   ; ^ el azar
	add a,b			;4141   ; + el azar
	pop bc			;4142
	ret			;4143
tabla_de:		; DE = la palabra A de la tabla DE
	ld l,a			;4144   ; A * 2
	ld h,000h		;4145
	add hl,hl			;4147
	add hl,de			;4148   ; HL = DE + A * 2
	ld e,(hl)			;4149
	inc hl			;414a
	ld d,(hl)			;414b
	ret			;414c
tabla_palabra:		; HL = la palabra A de la tabla HL
	add a,a			;414d
	add a,l			;414e   ; HL + A * 2
	jr nc,tabla_palabra2		;414f   ; sin acarreo
	inc h			;4151   ; con acarreo
tabla_palabra2:		; la palabra
	ld l,a			;4152   ; (HL)
	ld a,(hl)			;4153
	inc hl			;4154
	ld h,(hl)			;4155
	ld l,a			;4156
	ret			;4157
salta_tabla:		; A = indice; la tabla de saltos va detras del call (pop hl)
	add a,a			;4158   ; indice * 2
	pop hl			;4159   ; HL = la tabla (la vuelta del call)
	add a,l			;415a
	ld l,a			;415b
	jr nc,salta_tabla2		;415c   ; sin acarreo
	inc h			;415e   ; con acarreo
salta_tabla2:		; el destino
	ld e,(hl)			;415f   ; la palabra
	inc hl			;4160
	ld d,(hl)			;4161
	ex de,hl			;4162
	jp (hl)			;4163   ; salta
salta_tabla_guarda:		; igual, guardando los registros
	ex (sp),hl			;4164   ; HL a la pila, la vuelta a HL
	push de			;4165
	ld e,a			;4166
	ld d,000h		;4167
	ex de,hl			;4169   ; HL = A
	add hl,hl			;416a   ; la palabra A de la tabla
	add hl,de			;416b
	ld e,(hl)			;416c
	inc hl			;416d
	ld d,(hl)			;416e
	ex de,hl			;416f
	pop de			;4170   ; DE otra vez
	ex (sp),hl			;4171   ; el destino queda en la pila: ret salta
	ret			;4172
suma_hl_a:		; HL += A
	add a,l			;4173
	ld l,a			;4174
	ret nc			;4175   ; sin acarreo
	inc h			;4176   ; con acarreo
	ret			;4177
suma_de_a:		; DE += A
	add a,e			;4178
	ld e,a			;4179
	ret nc			;417a   ; sin acarreo
	inc d			;417b   ; con acarreo
	ret			;417c
compara_debc:		; Z si DE = BC
	ld a,d			;417d   ; alto
	cp b			;417e
	ret nz			;417f   ; distinto
	ld a,e			;4180
	cp c			;4181
	ret			;4182   ; Z si iguales
compara_hlde:		; Z si HL = DE
	ld a,h			;4183   ; alto
	cp d			;4184
	ret nz			;4185   ; distinto
	ld a,l			;4186
	cp e			;4187
	ret			;4188   ; Z si iguales
por_40:		; HL = E * 0x28 + D (fila * 40 + columna)
	push de			;4189
	ld a,e			;418a   ; E * 0x28
	call por_28		;418b
	pop de			;418e
	ld e,d			;418f   ; DE = D (la columna)
	ld d,000h		;4190
	add hl,de			;4192   ; + columna
	ret			;4193
por_28:		; HL = A * 0x28
	ld h,000h		;4194   ; A * 5 * 8
	ld e,a			;4196
	ld l,a			;4197
	ld d,h			;4198   ; DE = A
	add hl,hl			;4199
	add hl,hl			;419a
	add hl,de			;419b   ; HL = A * 5
	add hl,hl			;419c   ; * 16
	add hl,hl			;419d
	add hl,hl			;419e
	add hl,hl			;419f
	ret			;41a0   ; * 8 (los tres add de arriba: *2 *4 *8)
multiplica:		; HL = H * E (8 bits por 8 bits)
	ld d,000h		;41a1   ; desplaza y suma
	ld l,d			;41a3   ; HL = H * 256
	add hl,hl			;41a4   ; bit 7
	jr nc,multiplica2		;41a5
	add hl,de			;41a7   ; + E
multiplica2:		; bit 6
	add hl,hl			;41a8   ; *2
	jr nc,multiplica3		;41a9
	add hl,de			;41ab   ; + E
multiplica3:		; bit 5
	add hl,hl			;41ac   ; *2
	jr nc,multiplica4		;41ad
	add hl,de			;41af   ; + E
multiplica4:		; bit 4
	add hl,hl			;41b0   ; *2
	jr nc,multiplica5		;41b1
	add hl,de			;41b3   ; + E
multiplica5:		; bit 3
	add hl,hl			;41b4   ; *2
	jr nc,multiplica6		;41b5
	add hl,de			;41b7   ; + E
multiplica6:		; bit 2
	add hl,hl			;41b8   ; *2
	jr nc,multiplica7		;41b9
	add hl,de			;41bb   ; + E
multiplica7:		; bit 1
	add hl,hl			;41bc   ; *2
	jr nc,multiplica8		;41bd
	add hl,de			;41bf   ; + E
multiplica8:		; bit 0
	add hl,hl			;41c0   ; *2
	jr nc,multiplica_fin		;41c1
	add hl,de			;41c3   ; + E
multiplica_fin:		; HL = H * E
	ret			;41c4   ; HL = el producto

; ----------------------------------------------------------------------
; DATOS relleno_41C5: 0x33 repetido; nadie lo lee (4 bytes)
;   0x41c5..0x41c9  (4 bytes)
DATA_relleno_41C5:
	defb 033h,033h,033h,033h	; 41c5

; ======================================================================
; CODIGO 0x41c9..0x4ce3  (2842 bytes)
; ======================================================================


sale_dos:		; quita dos direcciones de vuelta de la pila
	inc sp			;41c9   ; una
	inc sp			;41ca
sale_uno:		; quita una direccion de vuelta de la pila
	inc sp			;41cb   ; una
	inc sp			;41cc
	ret			;41cd   ; salta a la de mas arriba
negativo:		; HL = -HL
	ld a,h			;41ce   ; complemento a 2
	cpl			;41cf
	ld h,a			;41d0
	ld a,l			;41d1
	cpl			;41d2   ; bajo
	ld l,a			;41d3
	inc hl			;41d4   ; + 1
	ret			;41d5
lee_dos:		; DE y BC de (HL)
	ld e,(hl)			;41d6   ; DE
	inc hl			;41d7
	ld d,(hl)			;41d8
	inc hl			;41d9   ; HL a BC
lee_bc:		; BC de (HL)
	ld c,(hl)			;41da   ; BC
	inc hl			;41db
	ld b,(hl)			;41dc
	inc hl			;41dd   ; HL detras
	ret			;41de
lee_bc_de:		; BC y DE de (HL)
	ld c,(hl)			;41df   ; BC
	inc hl			;41e0
	ld b,(hl)			;41e1
	inc hl			;41e2   ; HL a DE
lee_palabra:		; DE = la palabra de (HL), HL += 2. Tambien es la orden 0x7C/0x7E del guion (salta un parametro)
	ld e,(hl)			;41e3   ; E
	inc hl			;41e4
	ld d,(hl)			;41e5   ; D
	inc hl			;41e6
	ret			;41e7   ; HL detras de la palabra
casilla_a_trabajo:		; la casilla A de la pagina de dibujos a X 0, Y 0x40 de la de trabajo (8x8)
	ld de,00040h		;41e8   ; destino
	ld l,a			;41eb   ; L = la casilla
	ld h,000h		;41ec
	call casilla_xy		;41ee   ; la casilla
	ld a,l			;41f1
	add a,040h		;41f2
	ld l,a			;41f4   ; SY + 0x40: de la parte baja de la pagina de dibujos
	ld bc,00808h		;41f5   ; 8x8, operacion 3
	ld a,003h		;41f8
	jp 0cdf6h		;41fa   ; -> f04 vdp_copia | de la pagina 1 a la 1
casilla_a_recuadro:		; la casilla A a la casilla HL del recuadro (8x8)
	ld c,a			;41fd
	call casilla_xy2		;41fe   ; el destino en el recuadro
	ld a,c			;4201
	ld l,a			;4202   ; L = la casilla
	call en_recuadro		;4203
	ld h,000h		;4206   ; el origen
	call casilla_xy		;4208
	ld a,l			;420b
	add a,040h		;420c
	ld l,a			;420e   ; SY + 0x40
	ld bc,00808h		;420f   ; 8x8
	ld a,001h		;4212   ; de la pagina 1 a la 0
	jp 0cdf6h		;4214   ; -> f04 vdp_copia
trabajo_a_recuadro:		; X 0, Y 0x40 de la pagina de trabajo a la casilla HL del recuadro
	call casilla_xy2		;4217   ; el destino
	call en_recuadro		;421a
	ex de,hl			;421d
	ld de,00040h		;421e
	ld bc,00808h		;4221   ; 8x8
	ld a,002h		;4224   ; de la pagina 0 a la 1
	jp 0cdf6h		;4226   ; -> f04 vdp_copia
casilla_a_recuadro2:		; como 0x41FD con la operacion 2
	ld c,a			;4229
	call casilla_xy2		;422a   ; destino
	ld a,c			;422d
	ld l,a			;422e
	ld h,000h		;422f
	call casilla_xy		;4231   ; la casilla
	ld a,l			;4234
	add a,040h		;4235
	ld l,a			;4237   ; SY + 0x40
	call en_recuadro		;4238
	ex de,hl			;423b
	ld bc,00808h		;423c   ; 8x8
	ld a,002h		;423f   ; de la pagina 1 a la 1
	jp 0cdf6h		;4241   ; -> f04 vdp_copia
casilla_lmmm:		; la casilla A a X 0, Y 0x40 con LMMM (operacion 0x38)
	ld de,00040h		;4244   ; destino
	ld l,a			;4247   ; L = la casilla
	ld h,000h		;4248
	call casilla_xy		;424a
	ld bc,00808h		;424d   ; 8x8
	ld a,038h		;4250   ; operacion 0x38
	jp 0cea0h		;4252   ; -> f04 vdp_copia2
casilla_lmmm2:		; la casilla A a la casilla HL del recuadro con LMMM (0x28)
	ld c,a			;4255
	call casilla_xy2		;4256   ; destino
	ld a,c			;4259
	ld l,a			;425a   ; L = la casilla
	call en_recuadro		;425b
	ld h,000h		;425e
	call casilla_xy		;4260   ; el origen
	ld bc,00808h		;4263   ; 8x8
	ld a,028h		;4266   ; operacion 0x28
	jp 0cea0h		;4268   ; -> f04 vdp_copia2
casilla_mezcla:		; la casilla A con la de 0x5A41 (de la pagina 0 o de la 0x80) en (0,0)
	ld l,a			;426b   ; la casilla A a (0, 0)
	ld h,000h		;426c
	call casilla_xy		;426e
	ld de,00000h		;4271   ; a X 0, Y 0
	ld bc,00808h		;4274
	ld a,003h		;4277   ; de la pagina 1 a la 1
	call 0cdf6h		;4279   ; -> f04 vdp_copia
	ld a,(05a41h)		;427c   ; la casilla de 0x5A41
	and 00fh		;427f
	ld l,0ech		;4281   ; SY = 0xEC
	add a,a			;4283
	add a,a			;4284
	add a,a			;4285
	ld h,a			;4286   ; SX = (casilla & 0x0F) * 8
	ld a,(05a3bh)		;4287   ; 0x5A3B: de la otra mitad
	and a			;428a
	jr z,casilla_mezcla2		;428b   ; 0: la primera mitad
	ld a,080h		;428d
	add a,h			;428f
	ld h,a			;4290   ; SX + 0x80
casilla_mezcla2:		; LMMM con la operacion 0x11
	ld de,00000h		;4291   ; a (0, 0)
	ld bc,00808h		;4294
	ld a,011h		;4297   ; operacion 0x11
	jp 0cea0h		;4299   ; -> f04 vdp_copia2
trabajo_lmmm:		; X 0, Y 0x40 a X 0, Y 0 con LMMM 0x38
	ld de,00040h		;429c   ; origen
	ld hl,00000h		;429f   ; a X 0, Y 0
	ld bc,00808h		;42a2
	ld a,038h		;42a5   ; operacion 0x38
	jp 0cea0h		;42a7   ; -> f04 vdp_copia2
trabajo_a_recuadro2:		; X 0, Y 0x40 a la casilla HL del recuadro
	call casilla_xy2		;42aa   ; destino
	call en_recuadro		;42ad
	ld hl,00040h		;42b0   ; desde X 0, Y 0x40
	ld bc,00808h		;42b3   ; 8x8
	ld a,001h		;42b6   ; de la pagina 1 a la 0
	jp 0cdf6h		;42b8   ; -> f04 vdp_copia
casilla_xy:		; HL = casilla (fila en H*8+.. columna 0-31): H = columna * 8, L = fila * 8
	ld a,l			;42bb   ; columna
	and 01fh		;42bc
	add a,a			;42be
	add a,a			;42bf
	add a,a			;42c0
	rr h		;42c1   ; fila
	rr l		;42c3
	rr h		;42c5
	rr l		;42c7
	ld h,a			;42c9   ; H = columna * 8
	ld a,l			;42ca
	and 0f8h		;42cb
	ld l,a			;42cd   ; L = fila * 8
	ret			;42ce
casilla_xy2:		; DE = la posicion de la casilla HL (fila desde 1)
	ld a,l			;42cf   ; columna * 8
	and 01fh		;42d0
	add a,a			;42d2
	add a,a			;42d3
	add a,a			;42d4
	ld d,a			;42d5   ; D = columna * 8
	dec h			;42d6   ; fila - 1
	rr h		;42d7
	rr l		;42d9
	rr h		;42db
	rr l		;42dd
	ld a,l			;42df
	and 0f8h		;42e0
	ld e,a			;42e2   ; E = (fila - 1) * 8
	ret			;42e3
en_recuadro:		; DE + la esquina del recuadro (0xB586/0xB587) + el desplazamiento (0xDB7E)
	ld bc,(0db7eh)		;42e4   ; el desplazamiento
	ld a,(0b586h)		;42e8   ; la fila (0xB586) * 8: la Y
	add a,a			;42eb
	add a,a			;42ec
	add a,a			;42ed
	add a,e			;42ee
	add a,c			;42ef   ; + el desplazamiento (C)
	ld e,a			;42f0
	ld a,(0b587h)		;42f1   ; la columna (0xB587) * 4: la X (en parejas)
	add a,a			;42f4
	add a,a			;42f5
	add a,d			;42f6
	add a,b			;42f7   ; + el desplazamiento (B)
	ld d,a			;42f8
	ret			;42f9
transicion_a_paso:		; un paso de la transicion de tipo A (1-4): copia una franja de 4 pixeles del borde (0xCDF6)
	ld e,l			;42fa   ; DE = HL
	ld d,h			;42fb
	dec a			;42fc
	jr z,trans_a1		;42fd   ; tipo 1, 2, 3; si no, el 4
	dec a			;42ff
	jr z,trans_a2		;4300
	dec a			;4302
	jr z,trans_a3		;4303
	ld a,e			;4305   ; tipo 4: borde de abajo: DY = y + alto - 1...
	add a,c			;4306
	ld e,a			;4307
	dec e			;4308
	ld a,e			;4309
	sub 004h		;430a
	ld l,a			;430c   ; ...SY = eso - 4
	ld a,c			;430d
	sub 004h		;430e
	ld c,a			;4310   ; alto - 4
	ld a,008h		;4311   ; hacia arriba (DIY)
	jp 0cdf6h		;4313   ; -> f04 vdp_copia
trans_a1:		; tipo 1: borde de arriba (SY + 4, alto - 4)
	ld a,l			;4316   ; SY + 4
	add a,004h		;4317
	ld l,a			;4319
	ld a,c			;431a
	sub 004h		;431b
	ld c,a			;431d   ; alto - 4
	ld a,000h		;431e
	jp 0cdf6h		;4320   ; -> f04 vdp_copia
trans_a2:		; tipo 2: borde derecho (DX + ancho - 1, ancho - 4)
	ld a,d			;4323   ; DX + ancho - 1
	add a,b			;4324
	ld d,a			;4325
	dec d			;4326
	ld a,d			;4327
	sub 004h		;4328
	ld h,a			;432a   ; SX = eso - 4
	ld a,b			;432b   ; ancho - 4
	sub 004h		;432c
	ld b,a			;432e
	ld a,004h		;432f   ; copia del VDP, operacion 4
	jp 0cdf6h		;4331   ; -> f04 vdp_copia
trans_a3:		; tipo 3: borde izquierdo (SX + 4, ancho - 4)
	ld a,h			;4334   ; SX + 4
	add a,004h		;4335
	ld h,a			;4337
	ld a,b			;4338
	sub 004h		;4339
	ld b,a			;433b   ; ancho - 4
	ld a,000h		;433c
	jp 0cdf6h		;433e   ; -> f04 vdp_copia
transicion_b_paso:		; otra franja de 4 pixeles segun el tipo y el avance 0xB58A
	push af			;4341
	ld a,l			;4342   ; L * 8
	add a,a			;4343
	add a,a			;4344
	add a,a			;4345
	ld l,a			;4346
	pop af			;4347
	dec a			;4348   ; tipo
	jr z,trans_b1		;4349
	dec a			;434b
	jr z,trans_b2		;434c
	dec a			;434e
	jr z,trans_b3		;434f
	ld a,(0b58ah)		;4351   ; tipo 4: SY = 0xB58A + L*8 + E
	add a,l			;4354
	ld l,e			;4355
	add a,l			;4356
	ld l,a			;4357
	ld h,d			;4358
	ld c,004h		;4359   ; 4 lineas
	ld (0d202h),hl		;435b   ; 0xD202 = el origen
	ld a,001h		;435e
	jp 0cdf6h		;4360   ; -> f04 vdp_copia
trans_b1:		; tipo 1
	ld a,(0b58ah)		;4363   ; avance
	add a,l			;4366
	ld l,e			;4367
	add a,l			;4368
	ld l,a			;4369
	ld h,d			;436a
	ld a,e			;436b   ; alto: E + C - 4
	add a,c			;436c
	sub 004h		;436d
	ld e,a			;436f
	ld c,004h		;4370   ; 4 lineas
	ld (0d202h),hl		;4372   ; 0xD202
	ld a,001h		;4375
	jp 0cdf6h		;4377   ; -> f04 vdp_copia
trans_b2:		; tipo 2
	ld a,(0b58ah)		;437a   ; SX = 0xB58A + L*8 + D
	add a,l			;437d
	ld h,d			;437e
	add a,h			;437f
	ld h,a			;4380
	ld l,e			;4381
	ld b,004h		;4382   ; 4 parejas
	ld (0d202h),hl		;4384
	ld a,001h		;4387
	jp 0cdf6h		;4389   ; -> f04 vdp_copia
trans_b3:		; tipo 3
	ld a,(0b58ah)		;438c   ; avance
	add a,l			;438f
	ld h,d			;4390
	add a,h			;4391
	ld h,a			;4392
	ld l,e			;4393
	ld a,d			;4394   ; ancho: D + B - 4
	add a,b			;4395
	sub 004h		;4396
	ld d,a			;4398
	ld b,004h		;4399   ; 4 parejas
	ld (0d202h),hl		;439b   ; 0xD202
	ld a,001h		;439e
	jp 0cdf6h		;43a0   ; -> f04 vdp_copia
transicion_c_paso:		; la franja que se guarda en 0xD200 para 0xD1E4 (segun el tipo)
	dec a			;43a3   ; tipo
	jr z,trans_c1		;43a4
	dec a			;43a6
	jr z,trans_c2		;43a7
	dec a			;43a9
	jr z,trans_c3		;43aa
	ld h,d			;43ac   ; tipo 4: DY = 0x78, SY = abajo - 4
	ld a,e			;43ad
	add a,c			;43ae
	sub 004h		;43af
	ld l,a			;43b1
	ld e,078h		;43b2
	ld c,004h		;43b4   ; 4 lineas
	ld (0d200h),de		;43b6   ; 0xD200 = el destino, 0xD204 = el tamano
	ld (0d204h),bc		;43ba
	ld a,002h		;43be
	jp 0cdf6h		;43c0   ; -> f04 vdp_copia
trans_c1:		; tipo 1
	ld h,d			;43c3   ; HL = DE
	ld l,e			;43c4
	ld e,078h		;43c5   ; DY = 0x78
	ld c,004h		;43c7   ; 4 lineas
	ld (0d200h),de		;43c9
	ld (0d204h),bc		;43cd
	ld a,002h		;43d1
	jp 0cdf6h		;43d3   ; -> f04 vdp_copia
trans_c2:		; tipo 2
	ld l,e			;43d6   ; DX = 0xF8 (parejas), SX = derecha - 4
	ld a,d			;43d7
	add a,b			;43d8
	sub 004h		;43d9
	ld h,a			;43db
	ld d,0f8h		;43dc
	ld b,004h		;43de   ; 4 parejas
	ld (0d200h),de		;43e0   ; origen y tamano para 0xD1E4
	ld (0d204h),bc		;43e4
	ld a,002h		;43e8
	jp 0cdf6h		;43ea   ; -> f04 vdp_copia
trans_c3:		; tipo 3
	ld l,e			;43ed   ; DX = 0xF8 (parejas)
	ld h,d			;43ee
	ld d,0f8h		;43ef
	ld b,004h		;43f1   ; 4 parejas
	ld (0d200h),de		;43f3
	ld (0d204h),bc		;43f7
	ld a,002h		;43fb
	jp 0cdf6h		;43fd   ; -> f04 vdp_copia
escena_pedida:		; NC si hay escena que cargar: 0xB536 = su posicion (0x4E2B)
	call texto_pendiente		;4400   ; 0x71CD: algo pendiente
	scf			;4403
	ret nz			;4404   ; no: CF
	call L_4E2B		;4405   ; 0x4E2B: la posicion
	ld (0b536h),hl		;4408   ; 0xB536 = la posicion
	or a			;440b
	ret			;440c   ; NC
escena_carga:		; si 0xB536 tiene una escena: el registro del fichero 14 (0x60 bytes en 0xB6A0) y f08 desde la VRAM para pintarla
	ld a,(0db1eh)		;440d   ; 0xDB1E: no
	or a			;4410
	ret nz			;4411   ; no
	ld hl,(0b536h)		;4412   ; 0xB536: la escena
	ld a,h			;4415
	or l			;4416
	ret z			;4417   ; ninguna
	ld (0b538h),hl		;4418   ; 0xB538 = la escena
	push hl			;441b
	call vida_llena		;441c   ; 0x6CA7
	pop hl			;441f
	call 0c275h		;4420   ; -> f04 bancos_45 | 0x1F0 bytes de 0x8000 (cache) a 0xBE00
	call 0c2b0h		;4423   ; -> f04 banco3_a000 | y el 3 en 0xA000
	push hl			;4426
	ld hl,08000h		;4427
	ld de,0be00h		;442a
	ld bc,001f0h		;442d
	ldir		;4430   ; 0xBE00 = la cache de 0x8000
	pop hl			;4432
	call 0c289h		;4433   ; -> f04 bancos_normal | bancos normales
	xor a			;4436   ; esta en la cache grande?
	ld (0dbb9h),a		;4437
	ld a,014h		;443a
	call fichero_disco		;443c   ; el fichero 14 + disco
	push hl			;443f
	call L_6B6A		;4440   ; esta en la cache?
	jr z,escena_pinta		;4443   ; si
	ld hl,0dbb9h		;4445   ; no: musica fuera
	inc (hl)			;4448
	call 0c81eh		;4449   ; -> f04 musica_fuera
	jr escena_pinta		;444c
escena_pinta:		; 0x60 bytes del registro (fichero 14) en 0xB6A0 y f08 (de la VRAM) lo pinta; la cache y el motor de vuelta
	pop hl			;444e
	xor a			;444f
	ld (0dbaah),a		;4450   ; 0xDBAA = 0
	ld a,014h		;4453   ; 0x60 bytes del fichero 14 + disco en 0xB6A0
	call fichero_disco		;4455
	ld de,0b6a0h		;4458
	ld bc,00060h		;445b
	call lee_con_cache2		;445e   ; por la cache
	ld hl,0c000h		;4461   ; f08 de la VRAM 0x18000 a 0x7000
	ld de,07000h		;4464
	ld bc,01000h		;4467   ; 0x1000 bytes
	call 0cc1eh		;446a   ; -> f04 vram_a_ram
	call 0c275h		;446d   ; -> f04 bancos_45 | los bancos 4-5 (0x8200) a la VRAM 0x18000 mientras
	ld de,0c000h		;4470
	ld hl,08200h		;4473
	ld bc,00e00h		;4476   ; 0xE00 bytes
	call 0cc3ch		;4479   ; -> f04 ram_a_vram
	call 0c289h		;447c   ; -> f04 bancos_normal
	ld hl,0b6a0h		;447f   ; f08 pinta la escena
	call 071aah		;4482   ; -> f08 f08_entrada
	call 0c275h		;4485   ; -> f04 bancos_45 | la cache otra vez
	call 0c2b0h		;4488   ; -> f04 banco3_a000
	ld hl,0be00h		;448b
	ld de,08000h		;448e
	ld bc,001f0h		;4491
	ldir		;4494   ; la cache de vuelta a 0x8000
	ld hl,0c000h		;4496   ; los bancos 4-5 de la VRAM
	ld de,08200h		;4499
	ld bc,00e00h		;449c   ; 0xE00 bytes
	call 0cc1eh		;449f   ; -> f04 vram_a_ram
	call 0c289h		;44a2   ; -> f04 bancos_normal
	ld de,0c000h		;44a5   ; f08 (cambiado) otra vez a la VRAM
	ld hl,07000h		;44a8
	ld bc,01000h		;44ab   ; 0x1000 bytes
	call 0cc3ch		;44ae   ; -> f04 ram_a_vram
	ld hl,0c800h		;44b1   ; la parte alta del motor de la VRAM 0x19000
	ld de,07000h		;44b4
	ld bc,01000h		;44b7   ; 0x1000 bytes
	call 0cc1eh		;44ba   ; -> f04 vram_a_ram
	ld a,(0dbaah)		;44bd   ; 0xDBAA: hay que releer la cache
	and a			;44c0
	call nz,0cbebh		;44c1   ; -> f04 cache_lee
	ld hl,00000h		;44c4   ; escena hecha
	ld (0b536h),hl		;44c7   ; 0xB536 = 0
	call texto_602		;44ca   ; 0x71E1
	ld a,(0dba9h)		;44cd   ; 0xDBA9 a 0; con musica pedida (0xDBB2) o fuera (0xDBB9), 0xC85D
	push hl			;44d0
	ld hl,0dba9h		;44d1
	ld (hl),000h		;44d4
	ld hl,0dbb2h		;44d6
	bit 0,(hl)		;44d9
	pop hl			;44db
	jp nz,0c85dh		;44dc   ; -> f04 tras_guion4 | con musica pedida
	push hl			;44df
	ld hl,0dbb9h		;44e0
	bit 0,(hl)		;44e3
	pop hl			;44e5
	ret z			;44e6   ; ni pedida ni fuera: nada
	jp 0c85dh		;44e7   ; -> f04 tras_guion4
fichero_texto:		; A = 0x0E + disco, y + 3 (el 0x11) si la posicion HL es impar
	call fichero_disco		;44ea
	bit 0,l		;44ed   ; impar: el 0x11
	ret z			;44ef
	add a,003h		;44f0   ; + 3
	ret			;44f2
fichero_disco7:		; si A tiene el bit 7, le suma el disco (0x44F8)
	bit 7,a		;44f3
	ret z			;44f5
	res 7,a		;44f6   ; sin el bit 7
fichero_disco:		; A += el disco metido (0xB701); si no es el que pide el guion (0xB700), lo vuelve a mirar
	push hl			;44f8
	push af			;44f9
	ld hl,0b701h		;44fa   ; 0xB701: el metido; 0xB700: el que pide el guion
	ld a,(0b700h)		;44fd
	cp (hl)			;4500
	call nz,disco_metido		;4501   ; distinto: a mirar
	pop af			;4504
	add a,(hl)			;4505   ; + disco
	pop hl			;4506
	ret			;4507
disco_metido:		; 0xC301 y lo apunta en 0xB701
	push hl			;4508
	call 0c301h		;4509   ; -> f04 disco_metido | el numero del disco
	pop hl			;450c
	ld (hl),a			;450d   ; 0xB701 = el disco
	ret			;450e
juego_prepara:		; estado 3: el guion inicial (0x4582), objetos, colores, 0xB800 y 0x9800 a 0, la semilla 0x1091 y la paleta
	call guion_inicial		;450f   ; el guion
	call textos_inicio		;4512   ; 0x71B0
	call repinta_pide		;4515   ; 0x5749
	call borra_b800		;4518   ; 0xB800 a 0
	call borra_9800		;451b   ; 0x9800 a 0
	ld hl,01091h		;451e   ; semilla del azar
	ld (0dba1h),hl		;4521
	jp 0cd4ch		;4524   ; -> f04 paleta
f0c_sonido:		; con f0C (0xDBB7) y 0xB881 bit 3, su 0x9402
	ld a,(0dbb7h)		;4527   ; f0C cargado?
	or a			;452a
	ret z			;452b   ; no: nada
	ld a,(0b881h)		;452c   ; 0xB881 bit 3
	bit 3,a		;452f
	ret z			;4531   ; bit 3 a 0: nada
	jp 09402h		;4532   ; -> f0C f0C_9402
borra_9800:		; 0x800 bytes a 0 en 0x9800
	ld hl,09800h		;4535   ; 0x9800
	ld de,09801h		;4538
	ld bc,007ffh		;453b
	ld (hl),000h		;453e
	ldir		;4540   ; 0x7FF bytes mas
	ret			;4542
borra_b800:		; 0x200 bytes a 0 en 0xB800
	ld hl,0b800h		;4543   ; 0xB800
	ld bc,001ffh		;4546
	jp borra		;4549   ; a 0
estado_4:		; EL JUEGO, cada 2 cuadros: objetos, escena, mira, sonido, guion, texto, trozos de 0x9400
	call objetos_hijos		;454c   ; 0x66C0
	call escena_carga		;454f   ; la escena pedida
	call mira_f0c		;4552   ; 0x6992 (con f0C)
	call f45_cuadro		;4555   ; f45
	ld a,(0dbb2h)		;4558   ; 0xDBB2 = 1: sin 0x5A4D
	dec a			;455b
	push af			;455c
	call nz,objetos_quitar		;455d
	call explosiones		;4560   ; 0x7E1C
	call guion_cuadro		;4563   ; el guion (0x45D7)
	call L_72B6		;4566   ; el texto (0x72B6)
	pop af			;4569
	jr z,estado_4b		;456a
	ld a,(0b5d4h)		;456c   ; 0xB5D4 = 0: 0x5768
	and a			;456f
	call z,pinta_cambios		;4570
estado_4b:		; f0C y 0x6C36
	call f0c_sonido		;4573   ; f0C
	jp cada_cuadro2		;4576
f45_cuadro:		; con 0xDBBE bit 7, f45 0x940A
	ld hl,0dbbeh		;4579   ; bit 7
	bit 7,(hl)		;457c
	ret z			;457e   ; sin el bit: nada
	jp 0940ah		;457f   ; -> f45 f45_mira
guion_inicial:		; 0xB702 = 0xA700; si no hay escena (0xB540), la primera: segun el disco, de la cabecera del fichero 17
	ld hl,0a700h		;4582   ; 0xB702: lo primero libre de 0xA700
	ld (0b702h),hl		;4585
	call b515_0		;4588   ; 0x4844, 0x48D3, 0x4783
	call menu_borra		;458b   ; el menu vacio
	call guion_a000		;458e   ; 0xB524 = 0xA000
	ld de,0ff00h		;4591   ; 0xA200 = 0xFF00 (vacio)
	ld (0a200h),de		;4594
	ld de,(0b540h)		;4598   ; 0xB540: ya hay escena
	ld a,d			;459c
	or e			;459d
	ret nz			;459e   ; ninguna: la del disco
	call escena_de_disco		;459f
	ld (0b540h),hl		;45a2   ; 0xB540 = la primera escena
	ret			;45a5
escena_de_disco:		; el disco metido; los textos a la VRAM; la tecla; y la palabra 0 de los 0x40 bytes del principio del fichero 17 + disco
	push hl			;45a6
	call 0c301h		;45a7   ; -> f04 disco_metido | que disco hay
	ld (0b701h),a		;45aa
	ld (0b700h),a		;45ad   ; los dos iguales
	call 0c5e2h		;45b0   ; -> f04 textos_a_vram | 0x6000 bytes de texto a la VRAM
	call 0c143h		;45b3   ; -> f04 tecla
	pop hl			;45b6
	nop			;45b7   ; seis nop
	nop			;45b8
	nop			;45b9
	nop			;45ba
	nop			;45bb
	nop			;45bc
	xor a			;45bd
	push af			;45be
	ld hl,00000h		;45bf   ; desde el principio
	ld de,0d300h		;45c2   ; a 0xD300
	ld bc,00040h		;45c5   ; 0x40 bytes del fichero 17 + disco a 0xD300
	ld a,(0b701h)		;45c8
	add a,017h		;45cb
	call 0c36ah		;45cd   ; -> f04 lee_fichero_sin_timi | lee
	ld hl,0d300h		;45d0   ; la palabra 0
	pop af			;45d3   ; A = 0: la palabra 0
	jp tabla_palabra		;45d4
guion_cuadro:		; el guion de cada cuadro: teclas, f07, escenas pedidas, ordenes de 0xA700...
	call bits_fd_pasa		;45d7   ; 0x5497
	ld a,(0db81h)		;45da   ; f07 (0xDB81)
	or a			;45dd
	call nz,f07_cuadro		;45de
	call escena_nueva		;45e1   ; escena nueva?
	call guion_paso		;45e4   ; un paso del guion
	call guion_otra		;45e7   ; algo nuevo?
	call guion_1a		;45ea   ; un registro 1A?
	call escena_nueva		;45ed
	call texto_pendiente		;45f0   ; algo pendiente: nada
	ret nz			;45f3   ; si
	ld hl,(0a700h)		;45f4   ; ordenes en 0xA700
	ld a,h			;45f7
	or l			;45f8
	ret nz			;45f9   ; hay: nada mas
	ld a,(0b532h)		;45fa   ; 0xB532
	or a			;45fd
	ret nz			;45fe   ; distinto de 0: nada
	call 0c149h		;45ff   ; -> f04 tecla_pulsada | la tecla
	call menu_cuadro		;4602   ; el menu
	call guion_otra		;4605
	ld a,(0b741h)		;4608   ; 0xB741: 0x5645
	or a			;460b
	call nz,guion_5645		;460c
	call guion_1a		;460f   ; un registro 1A?
	jp escena_nueva		;4612   ; y la escena nueva
guion_5645:		; 0x5645
	jp cursor		;4615   ; 0x5645
guion_otra:		; si hay algo (0x462C), 0xB508 = 0 y, si 0xB522 = 1, 0xB516 = 0
	call guion_algo		;4618   ; 0x462C
	ret z			;461b   ; nada: vuelve
	xor a			;461c
	ld (0b508h),a		;461d   ; 0xB508 = 0
	call uno		;4620   ; 0x4669
	ret z			;4623   ; 0xB522 distinto de 1: nada mas
	xor a			;4624
	ld d,a			;4625
	ld e,a			;4626
	ld (0b516h),de		;4627   ; 0xB516 = 0
	ret			;462b
guion_algo:		; NZ si hay escena (0xB536, 0xB51F), escena nueva (0xB540) o guion 0xB522
	ld a,(0b51fh)		;462c   ; 0xB51F y 0xB536
	ld de,(0b536h)		;462f
	or d			;4633
	or e			;4634
	ld (0b50ch),a		;4635   ; 0xB50C = 0xB51F | 0xB536
guion_algo2:		; 0xB540 o 0xB522
	ld de,(0b540h)		;4638   ; 0xB540
	ld a,d			;463c
	or e			;463d
	ld de,(0b522h)		;463e   ; y 0xB522
	or d			;4642
	or e			;4643
	ret			;4644   ; NZ si alguna
guion_1a:		; si 0xB522 trae un registro del fichero 1A (mas de 1): 0xA200 vacio, 0xB516 = el y se lee (0x72DA)
	ld de,(0b522h)		;4645   ; 0xB522
	ld a,d			;4649
	or e			;464a
	ret z			;464b   ; 0: nada
	call uno		;464c   ; 1: no se lee
	jr z,guion_1a2		;464f   ; 1: solo a 0
	ex de,hl			;4651   ; HL = el registro
	ld de,0ff00h		;4652   ; 0xA200 = 0xFF00
	ld (0a200h),de		;4655
	ld (0b516h),hl		;4659   ; 0xB516 = el
	call L_72DA		;465c   ; se lee (0x72DA)
guion_1a2:		; 0x48D3
	call menu_borra		;465f   ; 0x48D3
guion_1a_fin:		; 0xB522 = 0
	ld hl,00000h		;4662   ; 0
	ld (0b522h),hl		;4665
	ret			;4668
uno:		; Z si DE = 1
	ld a,d			;4669   ; D = 0 y E = 1?
	or a			;466a
	ret nz			;466b   ; D distinto de 0: NZ
	ld a,e			;466c
	dec a			;466d
	ret			;466e   ; Z si E = 1
f07_cuadro:		; f07 (0x9000); si 0xDB1D, se acaba: 0xDB81, 0xB5D9 a 0 y 0xB5AE = 1
	call 09000h		;466f   ; -> f07 tiro_cada_cuadro | f07
	ld a,(0db1dh)		;4672   ; 0xDB1D: acabo
	or a			;4675
	jp z,sale_uno		;4676   ; sigue: vuelve un nivel mas arriba
	xor a			;4679   ; fuera
	ld (0db81h),a		;467a
	ld (0b5d9h),a		;467d
	inc a			;4680   ; A = 1
	ld (0b5aeh),a		;4681
	ret			;4684
escena_nueva:		; si 0xB540 trae una: 0xB528 = ella, 0xA000 vacio, su registro del fichero 17 (0x72CC) y 0x476C
	ld hl,(0b540h)		;4685   ; 0xB540
	ld a,h			;4688
	or l			;4689
	ret z			;468a
	ld (0b528h),hl		;468b   ; la escena de ahora
	ld de,0ff00h		;468e   ; 0xA000 = 0xFF00
	ld (0a000h),de		;4691
	call L_72CC		;4695   ; 0x200 del fichero 17
	call escena_empieza		;4698
escena_hecha:		; 0xB540 = 0
	ld hl,00000h		;469b   ; 0
	ld (0b540h),hl		;469e
	ret			;46a1
ordenes_a700:		; ejecuta las ordenes de 0xA700 (0x5009) y quita lo ejecutado del bufer
	ld bc,0a702h		;46a2   ; 0xB56A: limite
	ld (0b56ah),bc		;46a5   ; 0xB56A = 0xA702
	call texto_pendiente		;46a9   ; pendiente: nada
	ret nz			;46ac   ; pendiente: nada
	ld a,004h		;46ad   ; 0xB514 = 4
	ld (0b514h),a		;46af
	ld a,000h		;46b2
	ld (0b50dh),a		;46b4   ; 0xB50D = 0
	ld hl,0a700h		;46b7   ; las ordenes
	call guion		;46ba   ; ejecuta (0x5009)
	ld a,(0b526h)		;46bd   ; 0xB526 bit 2: se quedan
	bit 2,a		;46c0
	ret nz			;46c2   ; se quedan: nada mas
	push hl			;46c3
	ld de,0a700h		;46c4   ; cuantos bytes se ejecutaron
	or a			;46c7
	sbc hl,de		;46c8
	ld d,h			;46ca   ; DE = los bytes ejecutados
	ld e,l			;46cb
	ex (sp),hl			;46cc   ; HL = donde se quedo; los bytes en la pila
	push hl			;46cd
	ld hl,00200h		;46ce   ; pasa de 0x200: error 0x25
	or a			;46d1
	sbc hl,de		;46d2   ; 0x200 - ejecutados
	ld a,025h		;46d4
	call c,0c26ch		;46d6   ; -> f04 error | menos: error
	call z,0c26ch		;46d9   ; -> f04 error | justo 0x200: error
	ld b,h			;46dc
	ld c,l			;46dd   ; BC = lo que queda
	pop hl			;46de   ; lo que queda al principio
	ld de,0a700h		;46df
	ldir		;46e2   ; lo que queda, al principio
	pop bc			;46e4
	push bc			;46e5   ; y lo de detras a 0
	ld h,d			;46e6
	ld l,e			;46e7
	inc de			;46e8
	dec bc			;46e9   ; los ejecutados - 1...
	ld (hl),000h		;46ea
	ldir		;46ec   ; ...a 0
	pop de			;46ee
	ld hl,(0b702h)		;46ef   ; 0xB702 - lo ejecutado
	or a			;46f2
	sbc hl,de		;46f3
	ld (0b702h),hl		;46f5   ; 0xB702 = el final nuevo
	ret			;46f8
L_46F9:
	call salto_saltar		;46f9   ; 0x474E
L_46FC:
	call guardar_mira		;46fc   ; 0x4725: copiar la orden al bufer?
	jr c,salta_2		;46ff   ; CF: no se copia
	jr guardar_orden2		;4701   ; se copia
guardar_orden4:		; 0x474E y copia 4 palabras de la orden al bufer de 0xA700
	call salto_saltar		;4703   ; 0x474E
L_4706:
	call guardar_mira		;4706   ; se copia?
	jr c,salta_4		;4709
	ldi		;470b   ; la orden y su parametro (4 bytes)
	ldi		;470d
guardar_orden2:		; 2 palabras
	ldi		;470f   ; 4 bytes mas
	ldi		;4711   ; dos bytes mas: el parametro
	jr guardar_orden_fin		;4713   ; y al final
guardar_orden0:		; 0x474E y solo la palabra de la orden
	call salto_saltar		;4715   ; 0x474E
L_4718:
	call guardar_mira		;4718   ; se copia?
	jp c,sale_uno		;471b
guardar_orden_fin:		; 0xB702 = el final del bufer; vuelve dos niveles
	ld (0b702h),de		;471e   ; el final
	jp sale_uno		;4722
guardar_mira:		; CF si no hay que copiar: en el modo 4 (ejecutando el bufer) se ejecuta; si no, se copia la palabra al bufer de 0xA700 (0x4734)
	ld a,(0b514h)		;4725   ; modo 4: ejecutar
	cp 004h		;4728
	jp z,sale_uno		;472a   ; modo 4: se ejecuta
	ld a,(0b50dh)		;472d   ; 0xB50D distinto de 0: CF
	cp 000h		;4730
	scf			;4732
	ret nz			;4733   ; NZ: CF, no se copia
guardar_palabra:		; copia la orden (HL-2) al bufer 0xB702; si pasa de 0xA8FC, error 0x21
	ld de,(0b702h)		;4734   ; el final del bufer
	ld a,e			;4738   ; (A = E, sin uso)
	push hl			;4739
	ld hl,0a8fch		;473a
	or a			;473d
	sbc hl,de		;473e   ; 0xA8FC - el final
	pop hl			;4740
	ld a,021h		;4741   ; error 0x21: bufer lleno
	jp c,0c26ch		;4743   ; -> f04 error
	dec hl			;4746   ; la palabra de la orden
	dec hl			;4747
	ldi		;4748   ; los 2 bytes de la palabra
	ldi		;474a
	or a			;474c   ; CF = 0
	ret			;474d
salto_saltar:		; en el modo 1 con 0xB561 y sin 0xB53D, la vuelta salta 3 bytes mas y CF
	ld a,(0b514h)		;474e   ; modo 1?
	cp 001h		;4751
	ret nz			;4753   ; no: nada
	ld a,(0b53dh)		;4754   ; 0xB53D
	or a			;4757
	ret nz			;4758   ; 0xB53D: nada
	ld a,(0b561h)		;4759   ; 0xB561
	or a			;475c
	ret z			;475d   ; 0xB561 = 0: nada
	ex (sp),hl			;475e   ; la vuelta + 3
	inc hl			;475f
	inc hl			;4760
	inc hl			;4761
	ex (sp),hl			;4762
	scf			;4763   ; CF
	ret			;4764
salta_4:		; HL + 4 y vuelve dos niveles
	inc hl			;4765   ; +2
	inc hl			;4766
salta_2:		; HL + 2 y vuelve dos niveles
	inc hl			;4767   ; +2
	inc hl			;4768
	jp sale_uno		;4769   ; vuelve dos niveles
escena_empieza:		; 0x47F2, 0x6C31, la escena hecha, 0xB881/0xB870/0xB871 a 0 y el guion de 0xA000 (0x4783)
	ld a,(0b53dh)		;476c   ; 0xB53D = 0: 0x47F2
	or a			;476f
	call z,guion_cuenta		;4770
	call b56e_0		;4773   ; 0x6C31
	call escena_hecha		;4776   ; 0xB540 = 0
	xor a			;4779   ; a 0
	ld (0b881h),a		;477a
	ld (0b870h),a		;477d
	ld (0b871h),a		;4780
guion_a000:		; 0xB524 = 0xA000 (el guion de la escena), 0x4830 y 0x4844
	ld hl,0a000h		;4783   ; por donde va el guion
	ld (0b524h),hl		;4786
	call guion_escena_var		;4789   ; 0x4830
	jp b515_0		;478c   ; y 0xB515 = 0
guion_paso:		; cada cuadro: si hay ordenes en 0xA700, esas; si no, modo 1 y el guion de 0xA000 (0x47FC)
	ld (0b51ah),sp		;478f   ; la pila, para salir de golpe
	xor a			;4793
	ld (0b526h),a		;4794   ; 0xB526 = 0
	ld hl,(0a700h)		;4797   ; 0xA700
	ld a,h			;479a
	or l			;479b
	jp nz,ordenes_a700		;479c   ; hay: esas
	ld a,001h		;479f   ; modo 1
	ld (0b514h),a		;47a1   ; 0xB514 = 1
	ld a,000h		;47a4
	ld (0b50dh),a		;47a6   ; 0xB50D = 0
	ld a,(0b510h)		;47a9   ; variable 0x1009 = 0xB510
	ld de,01009h		;47ac
	call pon_variable		;47af   ; variable 0x1009 = 0xB510
	jp guion_escena		;47b2   ; y el guion de la escena (0x47FC)
guion_salto:		; 0xB56C bit 7: 0x47D9; si no, si se ha llegado a 0xB560, se acaba el salto
	ld a,(0b56ch)		;47b5   ; bit 7
	bit 7,a		;47b8
	jr nz,guion_salto2		;47ba   ; bit 7: 0x47D9
	ld bc,(0b53ch)		;47bc   ; 0xB53C
	ld a,b			;47c0
	or c			;47c1
	ret nz			;47c2   ; 0xB53C distinto de 0: nada
	ld hl,(0b524h)		;47c3   ; 0xB524 >= 0xB560?
	ld de,(0b560h)		;47c6
	or a			;47ca
	sbc hl,de		;47cb
	ret c			;47cd   ; aun no ha llegado
guion_salto_fin:		; 0xB560 y 0xB56C a 0
	xor a			;47ce   ; a 0
	ld d,a			;47cf
	ld e,a			;47d0
	ld (0b560h),de		;47d1   ; 0xB560 = 0
	ld (0b56ch),a		;47d5   ; 0xB56C = 0
	ret			;47d8
guion_salto2:		; la lectura acabo: 0xEF0B, 0x4D19 con 0xDBC5 y el guion sigue en 0xB560
	ld hl,0dbc4h		;47d9   ; 0xDBC4 bit 0
	res 0,(hl)		;47dc
	call 0c86dh		;47de   ; -> f04 musica_0xEF0B | 0xC86D
	ld de,(0dbc5h)		;47e1   ; 0x4D19
	call pide_menu		;47e5
	ld de,(0b560h)		;47e8   ; sigue en 0xB560
	ld (0b524h),de		;47ec
	jr guion_salto_fin		;47f0
guion_cuenta:		; 0xB56C - 1 (0 lo para)
	ld hl,0b56ch		;47f2   ; 0xB56C
	ld a,(hl)			;47f5
	sub 001h		;47f6   ; - 1
	jr c,guion_salto_fin		;47f8   ; era 0: se acaba
	ld (hl),a			;47fa   ; guardado
	ret			;47fb
guion_escena:		; ejecuta el guion de 0xB524 (limite 0xA002) hasta una palabra que no sea orden, o hasta que 0xB526 bit 0 lo pare
	ld bc,0a002h		;47fc   ; el limite
	ld (0b56ah),bc		;47ff
	call tiempo_guion		;4803   ; el reloj (0x48B6)
	call guion_salto		;4806   ; saltos
	ld hl,(0b524h)		;4809   ; el guion
guion_escena2:		; una orden
	push hl			;480c
	call guion		;480d   ; ejecuta
	ld a,(0b526h)		;4810   ; 0xB526 bit 0: espera
	bit 0,a		;4813
	jr nz,guion_espera		;4815   ; espera: se queda aqui
	pop bc			;4817   ; quita la HL de antes
	ld (0b524h),hl		;4818   ; avanza
	call es_orden		;481b   ; la siguiente es orden?
	jr c,guion_escena2		;481e   ; si: otra
	ld (0b524h),hl		;4820   ; no: se queda ahi
	ret			;4823
guion_espera:		; bit 0 -> bit 4: se sigue en el cuadro siguiente
	pop hl			;4824   ; donde se quedo
	ld (0b524h),hl		;4825
	res 0,a		;4828   ; sin el bit 0...
	set 4,a		;482a   ; ...con el 4
	ld (0b526h),a		;482c
	ret			;482f
guion_escena_var:		; si 0xA000 no es 0xFFxx, 0x54C3 (salvo 0xFF81); variable 0x1001 = 0
	ld bc,(0a000h)		;4830   ; 0xA000
	inc b			;4834
	jr nz,L_483D		;4835   ; no es 0xFFxx: 0x483D
	ld a,081h		;4837
	cp c			;4839
	call nz,guarda_estado		;483a   ; 0xFFxx distinta de 0xFF81: guarda el estado
L_483D:
	ld de,01001h		;483d   ; variable 0x1001 = 0
	xor a			;4840
	jp pon_variable		;4841   ; a 0
b515_0:		; 0xB515 = 0
	xor a			;4844   ; 0
	ld (0b515h),a		;4845
	ret			;4848
guion_tablas:		; con 0xB50D = 1, ejecuta las listas de 0xB554 (4 de 3 bytes) por la tabla de 0x4CE3
	ld a,001h		;4849   ; 0xB50D = 1
	ld (0b50dh),a		;484b
	ld hl,0b554h		;484e   ; 4 listas
	ld bc,00400h		;4851
guion_tablas2:		; una
	ld a,(hl)			;4854   ; activa?
	or a			;4855
	push hl			;4856
	push bc			;4857
	call nz,guion_tabla		;4858   ; activa: la ejecuta
	pop bc			;485b
	pop hl			;485c
	inc hl			;485d   ; siguiente
	inc hl			;485e
	inc hl			;485f
	inc c			;4860
	djnz guion_tablas2		;4861   ; las B
	ret			;4863
guion_tabla:		; la lista C: su limite de 0x4CE3 y sus ordenes hasta la 0x00
	ld l,c			;4864   ; 0x4CE3 + C * 2
	ld h,000h		;4865
	add hl,hl			;4867
	ld de,04ce3h		;4868
	add hl,de			;486b   ; HL = 0x4CE3 + C * 2
	ld a,(hl)			;486c
	inc hl			;486d
	ld l,(hl)			;486e
	ld h,a			;486f
	ld (0b56ah),hl		;4870   ; el limite
	ld l,000h		;4873   ; HL = byte alto * 0x100: el principio de la lista
guion_tabla2:		; una orden
	call guion		;4875   ; ejecuta
	call es_orden		;4878   ; lo siguiente es orden?
	jr c,guion_tabla2		;487b   ; si: otra
	cp 000h		;487d   ; hasta la 0x00
	jr nz,guion_tabla2		;487f   ; hasta la 0x00
	ret			;4881
b508:		; si 0xB508: 0x7441, 0x71F9 y a 0
	ld a,(0b508h)		;4882   ; 0xB508
	or a			;4885
	ret z			;4886   ; 0: nada
	call menu_lista		;4887   ; 0x7441
	call menu_pinta		;488a   ; lo pinta
	xor a			;488d
	ld (0b508h),a		;488e   ; 0xB508 = 0
	ret			;4891
menu_fin:		; el tiempo (0x48A5), variable 0x1001 y la ventana de 0xB600
	call tiempo_menu		;4892   ; 0x48A5
	ld de,01001h		;4895   ; variable 0x1001
	call variable_mas		;4898
	ld ix,0b600h		;489b   ; la ventana
	call ventana_borra		;489f
	jp menu_pinta		;48a2
tiempo_menu:		; 0xB52C = cuanto ha pasado desde 0xB530 (0xFF si mucho); 0xB530 = ahora (0xDB24)
	ld hl,(0db24h)		;48a5   ; el reloj
	ld de,(0b530h)		;48a8
	call tiempo_diferencia		;48ac   ; A = la diferencia
	ld (0b52ch),a		;48af   ; 0xB52C
	ld (0b530h),hl		;48b2   ; 0xB530 = ahora
	ret			;48b5
tiempo_guion:		; 0xB52A = cuanto desde 0xB52E; 0xB52E = ahora
	ld hl,(0db24h)		;48b6   ; el reloj
	ld de,(0b52eh)		;48b9
	call tiempo_diferencia		;48bd   ; A = la diferencia
	ld (0b52ah),a		;48c0
	ld (0b52eh),hl		;48c3   ; 0xB52E = ahora
	ret			;48c6
tiempo_diferencia:		; A = HL - DE (0xFF si pasa de 255)
	push hl			;48c7   ; resta
	or a			;48c8
	sbc hl,de		;48c9
	ld a,h			;48cb
	or a			;48cc
	ld a,l			;48cd   ; A = el byte bajo
	pop hl			;48ce
	ret z			;48cf   ; H = 0: vale
	ld a,0ffh		;48d0   ; 0xFF
	ret			;48d2
menu_borra:		; el menu vacio (0x48E5), 0xB50D = 0, sin guion 1A
	xor a			;48d3   ; 0xB549 = 0
	ld (0b549h),a		;48d4
	call menu_vacio		;48d7   ; el menu vacio
	ld a,000h		;48da
	ld (0b50dh),a		;48dc   ; 0xB50D = 0
	call guion_1a_fin		;48df   ; 0xB522 = 0
	jp b515_0		;48e2   ; y 0xB515 = 0
menu_vacio:		; 0xB510 = 0; la lista de 0xB400 vacia (0xFF00, 0xFF25) y el texto de 0xB300 (0xFF2B)
	xor a			;48e5   ; 0 opciones
	ld (0b510h),a		;48e6
	ld de,0b404h		;48e9   ; 0xB502 = 0xB404
	ld (0b502h),de		;48ec
	ld de,0ff00h		;48f0   ; 0xFF00
	ld (0b400h),de		;48f3
	ld e,025h		;48f7   ; 0xFF25
	ld (0b402h),de		;48f9
	call nada_4910		;48fd
texto_vacio:		; 0xB504 = 0xB300 y 0xFF2B (fin) en el
	ld de,0b300h		;4900   ; 0xB300
	ld (0b504h),de		;4903
	ld hl,(0b504h)		;4907   ; 0xFF2B
	ld de,0ff2bh		;490a
	ld (hl),e			;490d
	inc hl			;490e
	ld (hl),d			;490f   ; 0xFF2B
nada_4910:		; ret
	ret			;4910   ; nada
menu_tecla2:		; la tecla 0xDB15
	ld a,(0db15h)		;4911   ; 0xDB15
	jr menu_elige		;4914
menu_cuadro:		; el menu de ordenes: con un registro 1A (0xB516), lee la tecla, elige la opcion y ejecuta su guion
	ld a,(0b51eh)		;4916   ; 0xB51E y 0xB50C: nada
	ld b,a			;4919
	ld a,(0b50ch)		;491a
	or b			;491d
	ret nz			;491e   ; alguno: nada
	call azar_repon		;491f   ; la semilla
	ld hl,(0b516h)		;4922   ; 0xB516: el registro
	ld a,h			;4925
	or l			;4926
	ret z			;4927   ; sin registro: nada
	ld a,002h		;4928   ; modo 2
	ld (0b514h),a		;492a
	call b508		;492d   ; 0xB508
	call menu_opciones		;4930   ; 0x7228
	ld a,(0b527h)		;4933   ; 0xB527
	or a			;4936
	jr nz,menu_tecla2		;4937
	ld a,(0b300h)		;4939   ; 0xB300 = 0x2B: sin texto
	cp 02bh		;493c
	jr z,menu_cancela		;493e
	ld a,(0db15h)		;4940   ; la tecla
	call tecla_menu		;4943
	jr z,menu_cancela		;4946
	ld hl,0b54fh		;4948   ; la misma que antes
	cp (hl)			;494b
	ret z			;494c
	cp 006h		;494d   ; 6: la de antes
	jr nz,menu_elige		;494f
	ld a,(0b54fh)		;4951
menu_elige:		; la opcion A (0x514D); con ella, el sonido y 0xB50D = 1
	call menu_cifra		;4954   ; 0x514D
	ret c			;4957   ; no vale: nada
	call 0c7cah		;4958   ; -> f04 sonido_19 | sonido
	ld a,001h		;495b   ; 0xB50D = 1
	ld (0b50dh),a		;495d
	xor a			;4960
	ld (0b50eh),a		;4961   ; 0xB50E = 0
	jr menu_ejecuta		;4964   ; y su guion
menu_cancela:		; el menu borrado
	call menu_borra		;4966   ; 0x48D3
menu_ejecuta:		; el guion de la opcion; si se acabo todo, el tiempo y el menu vacio
	call menu_guion		;4969   ; 0x4981
	ld a,(0b508h)		;496c   ; nada pendiente?
	ld hl,0b527h		;496f
	or (hl)			;4972
	ld hl,0b546h		;4973   ; 0xB527
	or (hl)			;4976   ; 0xB546
	ret nz			;4977   ; algo: se queda
	call azar_guarda		;4978   ; la semilla
	call menu_fin		;497b   ; el menu acabado
	call menu_borra		;497e   ; y vacio
menu_guion:		; el guion del registro 1A (0xA200) hasta la orden 0x00, despues 0x4849 y 0x51FF
	xor a			;4981   ; 0xB548 = 0
	ld (0b548h),a		;4982
	call texto_vacio		;4985   ; el texto vacio
	call listas_quita		;4988   ; 0x4C8F
	ld hl,0a205h		;498b   ; el limite
	ld (0b56ah),hl		;498e
	ld hl,0a200h		;4991
	push hl			;4994
	jr menu_guion3		;4995
tecla_menu:		; Z si la tecla A es el punto (0x2E) y no hay 0xB740
	ld b,a			;4997   ; 0xB740
	ld hl,(0b740h)		;4998
	ld a,h			;499b
	or l			;499c
	ld a,b			;499d
	ret nz			;499e   ; hay 0xB740: NZ
	cp 02eh		;499f
	ret			;49a1   ; Z si es '.'
menu_guion2:		; una orden
	push hl			;49a2
	call guion		;49a3   ; ejecuta
menu_guion3:		; la siguiente
	pop de			;49a6
	call es_orden		;49a7   ; orden?
	jr c,menu_guion2		;49aa
	cp 000h		;49ac   ; hasta la 0x00
	jr nz,menu_guion2		;49ae
	call guion_tablas		;49b0   ; las listas
	jp texto_menu_fin		;49b3
texto_del_guion:		; una palabra que no es orden: en el modo 2 (menu), es una opcion del menu
	ld a,(0b514h)		;49b6   ; modo 2?
	cp 002h		;49b9
	jp nz,orden_63		;49bb   ; no es el menu: se salta (0x63)
	ld a,0ffh		;49be   ; 0xB511 = 0xFF
	ld (0b511h),a		;49c0
	ld a,(0b50dh)		;49c3   ; 0xB50D = 1: apunta la opcion
	cp 001h		;49c6
	jr z,menu_opcion		;49c8   ; apunta la opcion
	ld a,(0b510h)		;49ca   ; ya estan todas?
	ld b,a			;49cd
	ld a,(0b50eh)		;49ce
	cp b			;49d1
	jr nz,menu_salta		;49d2   ; aun no: se salta
	ld a,(0b50fh)		;49d4   ; 0x5209
	or b			;49d7
	nop			;49d8   ; (un nop de relleno)
	call nz,texto_menu_pon		;49d9   ; la pone en el texto
	jp menu_salta		;49dc
menu_opcion:		; la opcion nueva (0x5255, 0x51EF); una mas
	push hl			;49df
	ld a,(0b50eh)		;49e0   ; su sitio en 0xB404
	ld hl,0b404h		;49e3
	call opcion_n		;49e6   ; DE = su sitio
	ex de,hl			;49e9
	pop hl			;49ea
	jr c,menu_salta		;49eb   ; no cabe: se salta
	call esta_en_lista		;49ed   ; 0x51EF
	jr c,menu_salta		;49f0   ; ya esta: se salta
	ld a,(0b50eh)		;49f2   ; una mas
	inc a			;49f5
	ld (0b50eh),a		;49f6   ; 0xB50E + 1
	ld b,a			;49f9
	ld a,(0b510h)		;49fa
	cp b			;49fd
	jp z,menu_completo		;49fe   ; todas: menu completo
menu_llena:		; todas las opciones: salta la orden (0x4A10) y una menos
	call menu_salta2		;4a01   ; 0x4A10
	push af			;4a04
	call menu_menos		;4a05   ; una menos
	pop af			;4a08
	ret			;4a09
menu_salta:		; salta la orden y lo que sigue (0x5294)
	call orden_63		;4a0a   ; salta
	jp salta_opcion		;4a0d
menu_salta2:		; salta la orden y 0x518C
	call orden_63		;4a10   ; salta
	jp opcion_sig		;4a13
menu_tipo:		; C = 1 si lo siguiente es la orden 0x05, 2 si es otra; CF si no es orden; Z con la 0x25
	push hl			;4a16
	call orden_63		;4a17   ; salta esta
	call es_orden		;4a1a   ; la siguiente es orden?
	pop hl			;4a1d
	ret c			;4a1e   ; no: CF
	cp 025h		;4a1f   ; 0x25
	scf			;4a21
	ret z			;4a22   ; 0x25: Z y CF
	ld c,001h		;4a23   ; 0x05: C = 1
	cp 005h		;4a25
	ret z			;4a27   ; 0x05: Z
	inc c			;4a28
	or a			;4a29
	ret			;4a2a   ; otra: NZ, C = 2
menu_completo:		; el menu ya tiene todas: segun 0xB548, cuantas se saltan
	ld a,(0b548h)		;4a2b   ; 0xB548
	or a			;4a2e
	jr z,menu_completo2		;4a2f   ; 0: a mirar
	cp 002h		;4a31
	jr z,menu_llena		;4a33   ; 2: llena
	call menu_tipo		;4a35   ; lo que sigue
	dec c			;4a38
	jr nz,menu_llena		;4a39   ; no es la 0x05: llena
menu_completo2:		; 0xB548 = C
	call menu_tipo		;4a3b   ; lo que sigue
	jr c,menu_completo3		;4a3e   ; no es orden: nada
	ld a,c			;4a40
	ld (0b548h),a		;4a41   ; 0xB548 = C
menu_completo3:		; salta con 0xB50D = 0 y lo vuelve a 1
	ld a,000h		;4a44   ; 0xB50D = 0
	ld (0b50dh),a		;4a46
	call menu_salta2		;4a49   ; salta
	ld a,001h		;4a4c
	ld (0b50dh),a		;4a4e   ; 0xB50D = 1
menu_menos:		; 0xB50E - 1
	ld a,(0b50eh)		;4a51   ; una menos
	dec a			;4a54
	ld (0b50eh),a		;4a55
	ret			;4a58
opcion_cuenta:		; 0xB510 + 1 y si 0xB50E + 1 era la elegida, 0x4D68
	push hl			;4a59
	ld hl,0b510h		;4a5a   ; una opcion mas
	ld a,(hl)			;4a5d
	inc (hl)			;4a5e   ; 0xB510 + 1 (A = el de antes)
	pop hl			;4a5f
	ld b,a			;4a60
	ld a,(0b50eh)		;4a61   ; la elegida?
	inc a			;4a64
	cp b			;4a65   ; Z si la elegida
	jp orden_75		;4a66   ; a 0x4D68
orden_7A:		; orden 0x7A del guion
	ld a,(0b514h)		;4a69   ; en el menu?
	cp 002h		;4a6c
	jp nz,opcion_cuenta		;4a6e   ; fuera del menu: cuenta la opcion
	ld a,(0b527h)		;4a71   ; 0xB527: ya elegida
	or a			;4a74
	jr nz,orden_7a_b		;4a75   ; ya: a 0x4A98
	ld a,(0b50eh)		;4a77   ; la ultima?
	or a			;4a7a
	ld b,a			;4a7b
	ld a,(0b510h)		;4a7c
	cp b			;4a7f
	jp nz,menu_salta		;4a80   ; no es la ultima: se salta
	ld a,001h		;4a83   ; 0xB527 = 1 y la orden al bufer
	ld (0b527h),a		;4a85
	call guardar_palabra		;4a88   ; la orden al bufer...
	ldi		;4a8b
	ldi		;4a8d   ; ...con su parametro
	push hl			;4a8f
	ld (0b702h),de		;4a90   ; 0xB702
	pop hl			;4a94
	jp salta_opcion		;4a95   ; y se salta la opcion
orden_7a_b:		; elegida: todo a 0, 0x518C y 0xB549 = 0x80
	inc hl			;4a98   ; la palabra
	inc hl			;4a99
	xor a			;4a9a
	ld (0b545h),a		;4a9b   ; 0xB545 = 0
	ld (0b527h),a		;4a9e   ; 0xB527 = 0
	ld a,000h		;4aa1
	ld (0b548h),a		;4aa3   ; 0xB548 = 0
	ld (0b50dh),a		;4aa6   ; 0xB50D = 0
	call opcion_sig		;4aa9   ; 0x518C
	ld a,001h		;4aac
	ld (0b50dh),a		;4aae   ; 0xB50D = 1
	ld a,080h		;4ab1
	ld (0b549h),a		;4ab3   ; 0xB549 = 0x80
	ret			;4ab6
orden_mala:		; ordenes sin uso (43): error 0x22
	ld a,022h		;4ab7   ; error 0x22: orden sin uso
	jp 0c26ch		;4ab9   ; -> f04 error
orden_00:		; orden 0x00 del guion (el depurador la llama *)
	dec hl			;4abc   ; la orden 0x00 se queda: el guion se para en ella
	dec hl			;4abd
orden_nada:		; ordenes que no hacen nada (31): ret
	ret			;4abe   ; nada
orden_09:		; orden 0x09 del guion (el depurador la llama ifkeycs)
	exx			;4abf   ; D' a 0 mientras dura el bloque
	push de			;4ac0
	ld d,000h		;4ac1   ; D' = 0
	exx			;4ac3
	call bloque2		;4ac4   ; el bloque
	exx			;4ac7
	pop de			;4ac8   ; D' como estaba
	exx			;4ac9
	ret			;4aca
bloque:		; las ordenes hasta la 0x00 (0x0005-0x000E y 0x0F-0x1C no cuentan)
	call guion		;4acb   ; una
bloque2:		; que es lo siguiente
	call es_orden		;4ace   ; orden?
	jr c,bloque		;4ad1
	cp 000h		;4ad3   ; 0x00: fin
	ret z			;4ad5
	cp 021h		;4ad6   ; 0x21: si es cierto
	jr z,bloque_si		;4ad8
	cp 022h		;4ada   ; 0x22: si es falso
	jr z,bloque_no		;4adc
	cp 013h		;4ade   ; 0x13: corta
	jp z,salta_orden		;4ae0
	cp 005h		;4ae3   ; menos de 5: fin
	ret c			;4ae5
	sub 00fh		;4ae6   ; 0x0F-0x1C: fin
	cp 00eh		;4ae8
	ret c			;4aea
	jr bloque		;4aeb
orden_66:		; orden 0x66 del guion
	exx			;4aed   ; orden 0x66: Y de la condicion siguiente con la de antes
	push de			;4aee
	ld d,000h		;4aef
	exx			;4af1   ; D' = 0
	call guion		;4af2   ; la condicion
	exx			;4af5
	ld a,d			;4af6   ; Y
	pop de			;4af7
	and d			;4af8   ; D' & la de antes
	ld d,a			;4af9
	exx			;4afa
	ret			;4afb
orden_69:		; orden 0x69 del guion
	exx			;4afc   ; orden 0x69: O negado
	push de			;4afd
	ld d,000h		;4afe   ; D' = 0
	exx			;4b00
	call guion		;4b01   ; la condicion
	exx			;4b04
	ld a,d			;4b05   ; -D' O D'
	neg		;4b06
	pop de			;4b08
	or d			;4b09   ; | la de antes
	ld d,a			;4b0a
	exx			;4b0b
	ret			;4b0c
bloque_si:		; 0x21: si D' = 1, lo de dentro (0x51AE)
	inc hl			;4b0d   ; salta la orden
	inc hl			;4b0e
	exx			;4b0f   ; D'
	ld a,d			;4b10
	exx			;4b11
	cp 001h		;4b12   ; cierto?
	jr nz,bloque_salta		;4b14   ; no: salta el bloque
	jr bloque_ejecuta2		;4b16   ; si: lo ejecuta
bloque_no:		; 0x22: si D' = 0xFF, lo de dentro
	inc hl			;4b18   ; salta la orden
	inc hl			;4b19
	exx			;4b1a   ; D'
	ld a,d			;4b1b
	exx			;4b1c
	cp 0ffh		;4b1d   ; falso?
	jr nz,bloque_salta		;4b1f   ; no: salta
bloque_ejecuta2:		; si (falso): lo de dentro
	call hasta_25		;4b21   ; ejecuta
bloque_salta:		; salta hasta la 0x00, la 0x21/0x22 siguiente o la 0x13 (con bloques dentro)
	call orden_63		;4b24   ; salta una
	cp 000h		;4b27
	ret z			;4b29   ; 0x00: fin
	cp 021h		;4b2a   ; 0x21
	jr z,bloque_si		;4b2c   ; 0x21: otra condicion
	cp 022h		;4b2e
	jr z,bloque_no		;4b30   ; 0x22: otra condicion
	inc hl			;4b32
	inc hl			;4b33
	cp 013h		;4b34   ; 0x13
	ret z			;4b36
	cp 00bh		;4b37   ; 0x0B o 0x09: bloque dentro
	jr z,bloque_dentro		;4b39   ; 0x0B: un bloque dentro
	cp 009h		;4b3b
	jr nz,bloque_salta		;4b3d   ; otra: sigue
bloque_dentro:		; salta el bloque de dentro
	call bloque_salta2		;4b3f   ; 0x4B44
	jr bloque_salta		;4b42
bloque_salta2:		; salta hasta su 0x00 o 0x13 (anidados)
	call orden_63		;4b44   ; una
	cp 000h		;4b47
	ret z			;4b49   ; 0x00: fin
	inc hl			;4b4a
	inc hl			;4b4b
	cp 013h		;4b4c   ; 0x13
	ret z			;4b4e   ; 0x13: fin
	cp 00bh		;4b4f   ; 0x0B o 0x09
	jr z,bloque_dentro2		;4b51   ; 0x0B: dentro
	cp 009h		;4b53
	jr nz,bloque_salta2		;4b55   ; otra: sigue
bloque_dentro2:		; otro nivel
	call bloque_salta2		;4b57   ; recursivo
	jr bloque_salta2		;4b5a
orden_25:		; orden 0x25 del guion (el depurador la llama action)
	exx			;4b5c   ; orden 0x25: D' = 0
	ld d,000h		;4b5d
	exx			;4b5f   ; D' = 0
	ret			;4b60
orden_5C:		; orden 0x5C del guion (el depurador la llama cmd_load)
	call L_46FC		;4b61   ; al bufer si toca
	call lee_palabra		;4b64   ; N
	push hl			;4b67
	ld bc,orden_5c_fin		;4b68   ; la vuelta
	push bc			;4b6b
	ex de,hl			;4b6c   ; 0: nada
	ld a,d			;4b6d
	or e			;4b6e
	jr z,orden_5c_fin		;4b6f   ; 0: nada
	ld de,07927h		;4b71   ; la tabla de 0x7927: N - 1
	dec hl			;4b74
	add hl,hl			;4b75
	add hl,de			;4b76   ; HL = 0x7927 + (N - 1) * 2
	ld e,(hl)			;4b77
	inc hl			;4b78
	ld d,(hl)			;4b79
	ex de,hl			;4b7a   ; HL = el destino
	jp (hl)			;4b7b   ; salta (vuelve a 0x4B7C)
orden_5c_fin:		; HL
	pop hl			;4b7c   ; el guion
	ret			;4b7d
orden_59:		; orden 0x59 del guion (el depurador la llama push)
	call lee_palabra		;4b7e   ; orden 0x59: variable DE + 1 (si no estaba a 0xFF)
	ld a,(0b50dh)		;4b81   ; 0xB50D = 0
	cp 000h		;4b84
	ret nz			;4b86
variable_mas:		; la variable DE + 1, salvo si es 0xFF
	push de			;4b87   ; su valor
	call lee_variable		;4b88
	pop de			;4b8b
	inc a			;4b8c   ; 0xFF: se queda
	ret z			;4b8d   ; 0xFF: nada
	jp pon_variable		;4b8e   ; guarda + 1
orden_5A:		; orden 0x5A del guion (el depurador la llama wait_spcexe)
	call lee_palabra		;4b91   ; orden 0x5A: las variables de la lista, a 0, hasta la orden 0x25
	ld a,(0b50dh)		;4b94   ; 0xB50D = 0
	cp 000h		;4b97
	ld a,000h		;4b99
	call z,pon_variable		;4b9b
	call es_orden		;4b9e   ; la siguiente
	jr c,orden_5A		;4ba1
	cp 025h		;4ba3   ; 0x25: fin
	ret nz			;4ba5
salta_orden:		; HL + 2
	inc hl			;4ba6   ; +2
	inc hl			;4ba7
orden_0F:		; orden 0x0F/0x67 del guion (el depurador la llama prms_end)
	ret			;4ba8   ; nada
orden_7B:		; orden 0x7B del guion
	call lee_palabra		;4ba9   ; orden 0x7B: variable = valor
	push de			;4bac
	call lee_palabra		;4bad   ; el valor
	ld a,(0b50dh)		;4bb0   ; 0xB50D = 0
	cp 000h		;4bb3
	jp nz,sale_uno		;4bb5
	ld a,e			;4bb8   ; a la variable
	pop de			;4bb9
	jp pon_variable		;4bba
orden_58:		; orden 0x58 del guion (el depurador la llama bder_set)
	call lee_palabra		;4bbd   ; orden 0x58: variable = 1
	ld a,(0b50dh)		;4bc0   ; 0xB50D = 0
	cp 000h		;4bc3
	ret nz			;4bc5
	ld a,001h		;4bc6   ; 1
	jp pon_variable		;4bc8
orden_68:		; orden 0x68 del guion
	push hl			;4bcb   ; orden 0x68: la palabra (variable) + el tiempo; si su contador llega a la palabra siguiente, cierto
	call lee_palabra		;4bcc   ; la variable
	call mas_tiempo		;4bcf   ; + el tiempo
	dec hl			;4bd2
	dec hl			;4bd3
	call pon_de		;4bd4   ; su sitio
	push de			;4bd7
	call lee_palabra		;4bd8   ; el limite
	pop bc			;4bdb   ; BC = el contador
	call compara_debc		;4bdc   ; igual?
	pop de			;4bdf
	ccf			;4be0   ; no llego
	jr c,condicion_lista		;4be1   ; no: falso
	xor a			;4be3   ; llego: a 0
	ld (de),a			;4be4   ; llego: el contador a 0
	inc de			;4be5
	ld (de),a			;4be6
	jp condicion_lista		;4be7   ; y cierto
mas_tiempo:		; DE + el tiempo (0x4BF2)
	call tiempo_de		;4bea   ; el tiempo
	add a,e			;4bed
	ld e,a			;4bee
	ret nc			;4bef   ; sin acarreo
	inc d			;4bf0   ; con acarreo
	ret			;4bf1
tiempo_de:		; A = el tiempo pasado: del menu (0xB52C) o del guion (0xB52A)
	ld a,(0b514h)		;4bf2   ; en el menu?
	cp 002h		;4bf5
	jr z,tiempo_menu2		;4bf7   ; si: 0xB52C
	ld a,(0b52ah)		;4bf9   ; el del guion
	ret			;4bfc
tiempo_menu2:		; 0xB52C
	ld a,(0b52ch)		;4bfd   ; el del menu
	ret			;4c00
orden_79:		; orden 0x79 del guion
	ld a,(0b545h)		;4c01   ; orden 0x79: cierto si 0xB545 no es 0
	sub 001h		;4c04
	ccf			;4c06   ; CF si 0xB545 = 0
	jr condicion		;4c07   ; a D'
orden_50:		; orden 0x50 del guion (el depurador la llama scene_sub)
	call lee_palabra		;4c09   ; orden 0x50: cierto si la variable es distinta de 0 (lista de variables)
	call lee_variable		;4c0c   ; su valor
	sub 001h		;4c0f
condicion_lista:		; la condicion y la siguiente variable mientras haya
	call condicion		;4c11   ; 0x4C1A
	call es_orden		;4c14   ; mas?
	jr c,orden_50		;4c17
	ret			;4c19
condicion:		; CF -> D' |= 0xFF (falso); NC -> D' |= 1 (cierto)
	sbc a,a			;4c1a   ; 0xFF o 1
	add a,a			;4c1b   ; 0xFE o 0
	inc a			;4c1c   ; 0xFF (falso) o 1 (cierto)
	exx			;4c1d   ; a D'
	or d			;4c1e
	ld d,a			;4c1f   ; D' |= eso
	exx			;4c20
	ret			;4c21
orden_74:		; orden 0x74 del guion
	push hl			;4c22   ; orden 0x74: 0xB800 y 0xB8A0 a 0 (0x5F bytes)
	ld hl,0b800h		;4c23
	ld bc,0005fh		;4c26   ; 0x5F bytes
	call borra		;4c29
	ld hl,0b8a0h		;4c2c   ; 0xB8A0
	ld bc,0005fh		;4c2f
	call borra		;4c32   ; a 0
	pop hl			;4c35
	ret			;4c36
orden_52:		; orden 0x52 del guion (el depurador la llama wtalk): cierto si las dos variables valen lo mismo
	call lee_palabra		;4c37   ; orden 0x52: CIERTO si las dos variables valen lo mismo (medido: distintas -> CF = 1 -> 0xFF, falso)
	call valor		;4c3a   ; A = su valor
	push af			;4c3d
	call lee_palabra		;4c3e   ; la segunda
	call valor		;4c41   ; A = el segundo
	pop bc			;4c44
	cp b			;4c45   ; compara
	scf			;4c46
	jr nz,condicion		;4c47   ; distintas: CF = 1, falso
	or a			;4c49   ; iguales: CF = 0, cierto
	jr condicion		;4c4a
orden_51:		; orden 0x51 del guion (el depurador la llama key_all_clr): cierto si la segunda >= la primera
	call lee_palabra		;4c4c   ; orden 0x51: CIERTO si la segunda vale lo mismo o mas que la primera
	call valor		;4c4f   ; A = su valor
	push af			;4c52
	call lee_palabra		;4c53   ; la segunda
	call valor		;4c56   ; A = el segundo
	pop bc			;4c59
	cp b			;4c5a   ; segunda < primera: CF, falso
	jr condicion		;4c5b   ; a D'
orden_6A:		; orden 0x6A del guion
	push hl			;4c5d   ; orden 0x6A: si la palabra esta en la lista de 0xB750 (0x51EF): cierto y 0xB545 + 1
	ex de,hl			;4c5e
	ld hl,0b750h		;4c5f   ; 0xB750
	call esta_en_lista		;4c62   ; esta?
	pop hl			;4c65
	push af			;4c66
	ccf			;4c67   ; CF = 1 si estaba
	ld a,(0b545h)		;4c68   ; 0xB545 + 1 si estaba
	ld b,000h		;4c6b
	adc a,b			;4c6d
	ld (0b545h),a		;4c6e   ; 0xB545 + CF
	call orden_63		;4c71   ; salta
	inc hl			;4c74
	inc hl			;4c75
	pop af			;4c76
	jr condicion		;4c77   ; a D'
listas_borra:		; 0xB552 (12 bytes) a 0
	ld hl,0b552h		;4c79   ; 0xB552
	ld bc,0000ch		;4c7c
	jp borra		;4c7f   ; a 0
orden_62:		; orden 0x62 del guion
	call lee_palabra		;4c82   ; orden 0x62: lista de posiciones del fichero 1D hasta 0xFFxx: cada una, una lista de guion (0x4C9C)
	ld a,d			;4c85   ; 0xFFxx: fin
	inc a			;4c86
	ret z			;4c87   ; fin
	push hl			;4c88
	call lista_carga		;4c89   ; una
	pop hl			;4c8c
	jr orden_62		;4c8d   ; la siguiente
listas_quita:		; las 4 listas de 0xB552 sin activar
	ld hl,0b552h		;4c8f   ; 0xB552
	ld b,004h		;4c92
listas_quita2:		; una
	inc hl			;4c94   ; +2: activa = 0
	inc hl			;4c95
	ld (hl),000h		;4c96   ; +2 = 0
	inc hl			;4c98
	djnz listas_quita2		;4c99   ; las B
	ret			;4c9b
lista_carga:		; si la posicion no esta ya (0x4CF3): su cabecera (4 bytes) y la lista del fichero 1D, en su sitio (tabla de 0x4CE3)
	call lista_esta		;4c9c   ; ya esta?
	ret z			;4c9f   ; ya esta: nada
	push de			;4ca0
	ex de,hl			;4ca1
	ld de,0d300h		;4ca2   ; la cabecera a 0xD300
	ld bc,00004h		;4ca5
	call lee_1d		;4ca8   ; lee 4 bytes
	ld a,(0d302h)		;4cab   ; +2: cual de las 4; mas de 3, error 0x26
	cp 004h		;4cae
	jp nc,lista_mala		;4cb0   ; 4 o mas: error
	add a,a			;4cb3   ; su sitio (0x4CE3)
	ld hl,04ce3h		;4cb4
	ld e,a			;4cb7
	ld d,000h		;4cb8
	add hl,de			;4cba
	ld d,(hl)			;4cbb
	inc hl			;4cbc
	ld b,(hl)			;4cbd   ; D, B = su sitio (alto) y su largo (alto)
	pop hl			;4cbe
	ld c,000h		;4cbf
	ld e,c			;4cc1   ; DE = D * 256, BC = B * 256
	push hl			;4cc2
	call lee_1d		;4cc3   ; la lista
	ld a,(0d302h)		;4cc6   ; su entrada en 0xB552: posicion y activa
	ld e,a			;4cc9
	add a,a			;4cca
	add a,e			;4ccb   ; * 3
	ld e,a			;4ccc
	ld d,000h		;4ccd
	ld hl,0b552h		;4ccf
	add hl,de			;4cd2   ; HL = 0xB552 + n * 3
	pop de			;4cd3
	ld (hl),e			;4cd4
	inc hl			;4cd5
	ld (hl),d			;4cd6   ; la posicion
	inc hl			;4cd7
	ld (hl),001h		;4cd8
	ret			;4cda
lee_1d:		; BC bytes del fichero 1D (+disco) en DE por la cache
	ld a,01dh		;4cdb   ; fichero 1D
	call fichero_disco		;4cdd
	jp lee_con_cache		;4ce0   ; por la cache

; ----------------------------------------------------------------------
; DATOS leido_4CE3: lo nombran f05@4868, f05@4CB4 (8 bytes)
;   0x4ce3..0x4ceb  (8 bytes)
DATA_leido_4CE3:
	defb 0a9h,005h,0aeh,001h,0afh,001h,0b0h,003h	; 4ce3  ........

; ======================================================================
; CODIGO 0x4ceb..0x4f45  (602 bytes)
; ======================================================================


lista_mala:		; error 0x26 y vuelve dos niveles
	ld a,026h		;4ceb   ; error 0x26
	call 0c26ch		;4ced   ; -> f04 error
	jp sale_uno		;4cf0   ; vuelve dos niveles
lista_esta:		; Z si la posicion ya esta en las 4 de 0xB552
	ld b,004h		;4cf3   ; las 4
	ld hl,0b552h		;4cf5
lista_esta2:		; una
	call lista_compara		;4cf8   ; 0x4D04
	jr z,lista_activa		;4cfb   ; esta: la activa
	djnz lista_esta2		;4cfd   ; la siguiente
	ret			;4cff   ; no esta: NZ
lista_activa:		; la entrada ya estaba: activa = 1 (Z)
	dec hl			;4d00   ; ya estaba: activa otra vez
	ld (hl),001h		;4d01
	ret			;4d03
lista_compara:		; Z si la entrada (HL) es DE; HL a la siguiente
	ld a,(hl)			;4d04   ; bajo
	cp e			;4d05
	inc hl			;4d06   ; HL a +1
	ld a,(hl)			;4d07
	inc hl			;4d08
	inc hl			;4d09   ; HL a la siguiente entrada (+3)
	ret nz			;4d0a   ; el bajo distinto: NZ
	cp d			;4d0b
	ret			;4d0c   ; Z si el alto tambien
orden_5F:		; orden 0x5F del guion
	call L_46FC		;4d0d   ; orden 0x5F: el registro del fichero 1A (el menu) siguiente = la palabra (0xB522)
	call lee_palabra		;4d10   ; la palabra
	ld a,(0b50dh)		;4d13   ; 0xB50D = 0
	cp 000h		;4d16
	ret nz			;4d18
pide_menu:		; 0xB522 = DE
	ld (0b522h),de		;4d19   ; 0xB522
	ret			;4d1d
orden_60:		; orden 0x60 del guion
	call L_46FC		;4d1e   ; orden 0x60: la ESCENA siguiente = la palabra (0xB540)
	call lee_palabra		;4d21   ; la palabra
pide_escena:		; 0xB540 = DE (con 0xB50D = 0)
	ld a,(0b50dh)		;4d24   ; 0xB50D = 0
	cp 000h		;4d27
	ret nz			;4d29
	ld (0b540h),de		;4d2a   ; 0xB540
	ret			;4d2e
orden_76:		; orden 0x76 del guion
	call L_46FC		;4d2f   ; orden 0x76: la palabra y busca la 0x25 (0x531B); si no esta, para
	call lee_palabra		;4d32   ; la palabra
	ld a,025h		;4d35
	call objeto_orden2		;4d37   ; 0x531B
	dec hl			;4d3a
	dec hl			;4d3b
	ret c			;4d3c   ; esta: sigue
	jp guion_para		;4d3d   ; no: para
orden_38:		; orden 0x38 del guion (el depurador la llama CMD_call)
	call L_4706		;4d40   ; orden 0x38: llamada: guarda el sitio con 0xFF76 / 0xFF5E en el bufer (0x5461) y para
	dec hl			;4d43
	dec hl			;4d44
	ld de,0ff76h		;4d45   ; 0xFF76
	call pon_de		;4d48   ; 0xFF76 al bufer
	push hl			;4d4b
	call objeto_orden		;4d4c   ; 0x5317
	ex (sp),hl			;4d4f
	inc hl			;4d50
	inc hl			;4d51
	ld de,0ff5eh		;4d52   ; 0xFF5E
	call pon_de		;4d55   ; 0xFF5E al bufer
	pop hl			;4d58
	jp guion_para		;4d59   ; y para
orden_77:		; orden 0x77 del guion
	call L_46F9		;4d5c   ; orden 0x77: espera a que acabe el texto (0x739D)
	inc hl			;4d5f
	inc hl			;4d60
	call texto_escribiendo		;4d61   ; 0x739D
	ret c			;4d64   ; CF: el guion sigue
	jp guion_para		;4d65   ; para
orden_75:		; orden 0x75 del guion
	call L_46F9		;4d68   ; orden 0x75: guarda 0xFF77 en el bufer, la palabra (0x4DBB) y para
	dec hl			;4d6b
	dec hl			;4d6c
	ld de,0ff77h		;4d6d   ; 0xFF77
	call pon_de		;4d70
	call pide_escena2		;4d73   ; 0x4DBB
	jp guion_para		;4d76
orden_78:		; orden 0x78 del guion
	ld a,(0b514h)		;4d79   ; orden 0x78: EL DISCO: la palabra = el disco que hace falta (0xFF = el mismo); mira el metido y lo dice en las variables 0x100A y 0x1010
	cp 002h		;4d7c
	call nz,L_46FC		;4d7e
	call lee_palabra		;4d81   ; la palabra
	ld a,e			;4d84
	cp 0ffh		;4d85   ; 0xFF: el que ya pedia
	jr z,disco_mira		;4d87
	ld (0b700h),a		;4d89   ; 0xB700 = el disco pedido
disco_mira:		; lee el sector 0 del disco metido y compara
	push hl			;4d8c
	call 0c301h		;4d8d   ; -> f04 disco_metido | 0xC301: el numero del disco metido
	pop hl			;4d90
	ld b,a			;4d91
	ld a,(0b700h)		;4d92
	cp b			;4d95   ; es el que pide el guion?
	ld a,001h		;4d96   ; variable 0x100A = 1 si es el bueno
	call disco_mira3		;4d98
	jr nz,disco_mira2		;4d9b   ; no: 0x4DA4
	ld a,(0b700h)		;4d9d   ; el bueno: 0xB701 = el, y 0x1010 = 0
	ld (0b701h),a		;4da0   ; 0xB701 = el pedido
	xor a			;4da3
disco_mira2:		; variable 0x1010 = 1 si no es el bueno (para el texto de cambiar de disco)
	ld de,01010h		;4da4   ; 0x1010
	jp pon_variable		;4da7
disco_mira3:		; variable 0x100A = 1 (Z) o 0
	push af			;4daa   ; guarda A
	ld a,001h		;4dab
	jr z,disco_mira4		;4dad   ; Z: 1
	xor a			;4daf   ; NZ: 0
disco_mira4:		; 0x100A
	ld de,0100ah		;4db0   ; la variable
	call pon_variable		;4db3
	pop af			;4db6   ; A como estaba
	ret			;4db7
orden_57:		; orden 0x57 del guion (el depurador la llama entry)
	call L_46F9		;4db8   ; orden 0x57: escena pedida = la palabra (0x550C) si no hay ya una
pide_escena2:		; la palabra; si ya hay escena pedida (0xB536), para; si no, 0x550C
	call lee_palabra		;4dbb   ; la palabra
	ld a,(0b50dh)		;4dbe
	cp 000h		;4dc1
	ret nz			;4dc3   ; no es 0: nada
	ld bc,(0b536h)		;4dc4   ; 0xB536
	ld a,b			;4dc8
	or c			;4dc9
	jp nz,guion_para		;4dca   ; ya hay: para
	push hl			;4dcd
	call pide_escena3		;4dce   ; 0x550C
	pop hl			;4dd1
	ret			;4dd2
orden_73:		; orden 0x73 del guion
	call L_4706		;4dd3   ; orden 0x73: una sola vez por numero (tabla de 0xB770): la primera vez, escena pedida
	call lee_bc_de		;4dd6   ; BC = numero, DE = la escena
	push hl			;4dd9
	ld hl,0b770h		;4dda   ; 0xB770 + numero
	add hl,bc			;4ddd
	ld a,(hl)			;4dde
	ld (hl),001h		;4ddf   ; marcado
	or a			;4de1
	pop hl			;4de2
	ret nz			;4de3   ; ya estaba: nada
	ld a,c			;4de4   ; menos de 0x10: 0x4E17
	cp 010h		;4de5
	ret nc			;4de7   ; 0x10 o mas: nada
	jr escena_pide		;4de8   ; la pide
orden_65:		; orden 0x65 del guion
	ld a,(0b50dh)		;4dea   ; orden 0x65: escena pedida (0x4E0E) y, en el modo 1, 0xDBA9 = 0x7F o 0x82 si lo siguiente es esa orden
	cp 000h		;4ded
	jp nz,salta_orden		;4def   ; no es 0: se salta
	call escena_pedida2		;4df2   ; 0x4E0E
	call es_orden		;4df5
	ret c			;4df8   ; no hay orden detras: nada
	ex af,af'			;4df9   ; modo 1?
	ld a,(0b514h)		;4dfa
	cp 001h		;4dfd
	ret nz			;4dff   ; no es el modo 1: nada
	ex af,af'			;4e00
marca_precarga:		; 0xDBA9 = 0x7F, 0x82 o 0
	cp 07fh		;4e01   ; 0x7F o 0x82
	jr z,marca_precarga2		;4e03
	cp 082h		;4e05
	jr z,marca_precarga2		;4e07   ; 0x82?
	xor a			;4e09
marca_precarga2:		; 0xDBA9
	ld (0dba9h),a		;4e0a   ; guarda
	ret			;4e0d
escena_pedida2:		; 0xB51F = 0xAF, al bufer y la palabra
	call b51f		;4e0e   ; 0xB51F
	call L_46FC		;4e11
	call lee_palabra		;4e14   ; la palabra
escena_pide:		; si DE no es 0: la escena (0x4400); si no hay, para
	ld a,e			;4e17   ; 0?
	or d			;4e18
	jr z,$+18		;4e19   ; 0: nada (a 0x4E2B)
	push hl			;4e1b
	ex de,hl			;4e1c
	call escena_pedida		;4e1d   ; 0x4400
	pop hl			;4e20
	jp c,guion_para		;4e21   ; no se pudo: para
	call es_orden		;4e24   ; lo siguiente
	ret c			;4e27   ; no es orden: nada
	jr marca_precarga		;4e28   ; marca la precarga
b51f:		; 0xB51F = 0xAF
	or 0afh		;4e2a   ; 0xAF
	ld (0b51fh),a		;4e2c   ; 0xB51F = 0xAF (o lo que traiga A)
	ret			;4e2f
orden_06:		; orden 0x06 del guion (el depurador la llama set_tims)
	call opciones_cuenta		;4e30   ; orden 0x06: una de las opciones al azar: cuenta las 0x20 (0x4E41), elige (0x4104) y la ejecuta (0x4EA0)
	ld a,b			;4e33   ; al azar
	call azar_mod2		;4e34
	ld b,a			;4e37
	call opcion_salta		;4e38   ; salta hasta ella
	ld bc,00010h		;4e3b
	jp busca_c		;4e3e
opciones_cuenta:		; B = cuantas 0x20 hay hasta la 0x12
	ld b,000h		;4e41   ; 0
	push hl			;4e43
	call opciones_cuenta2		;4e44
	pop hl			;4e47
	ret			;4e48   ; B = cuantas
opciones_cuenta2:		; una mas
	push bc			;4e49
	ld bc,01220h		;4e4a   ; 0x12, 0x20
	call salta_hasta		;4e4d   ; salta hasta la 0x20 o la 0x12
	pop bc			;4e50
	ret c			;4e51   ; la 0x12: fin
	inc b			;4e52   ; una 0x20 mas
	jr opciones_cuenta2		;4e53
orden_07:		; orden 0x07 del guion (el depurador la llama if)
	ld b,(hl)			;4e55   ; orden 0x07: si la variable es menor que el byte de la orden, salta; si no, como la 0x06
	inc b			;4e56
	call nz,guarda_byte		;4e57   ; 0xB50D = 0: guarda
	inc hl			;4e5a
	inc hl			;4e5b
	call lee_palabra		;4e5c   ; la variable
	push hl			;4e5f
	call valor		;4e60   ; su valor
	cp b			;4e63   ; menor: sigue
	pop hl			;4e64
	jr c,opcion_ejecuta3		;4e65
	ld bc,01120h		;4e67   ; 0x11, 0x20
	call salta_hasta		;4e6a
	jp orden_06		;4e6d
guarda_byte:		; (HL) = B con 0xB50D = 0
	ld a,(0b50dh)		;4e70   ; 0xB50D
	cp 000h		;4e73
	ret nz			;4e75   ; no es 0: nada
	ld (hl),b			;4e76   ; guarda B
	ret			;4e77
orden_0A:		; orden 0x0A del guion (el depurador la llama sblk_end)
	call lee_palabra		;4e78   ; orden 0x0A: la opcion numero (variable) + 1
	call lee_variable		;4e7b   ; su valor
	ld b,a			;4e7e
	inc b			;4e7f
	call opcion_salta		;4e80   ; salta hasta ella
	ld bc,00014h		;4e83
	jp busca_c		;4e86
orden_08:		; orden 0x08 del guion (el depurador la llama set_prms)
	ld b,(hl)			;4e89   ; orden 0x08: la opcion de su byte (y lo guarda)
	inc b			;4e8a   ; B = byte + 1
	ld a,(0b50dh)		;4e8b   ; 0xB50D = 0
	cp 000h		;4e8e
	call z,guarda_byte2		;4e90   ; guarda
	inc hl			;4e93
	inc hl			;4e94
	call opcion_salta		;4e95   ; salta hasta ella
	ld bc,00012h		;4e98
	jp busca_c		;4e9b   ; y busca la 0x12
guarda_byte2:		; (HL) = B
	ld (hl),b			;4e9e   ; guarda
	ret			;4e9f
opcion_salta:		; salta B - 1 opciones (0x4ECE) y ejecuta hasta la 0x25
	dec b			;4ea0   ; B - 1
	jr z,opcion_ejecuta		;4ea1
opcion_salta2:		; una
	push bc			;4ea3
	push hl			;4ea4
	call opcion_busca		;4ea5   ; 0x4ECE
	jr nc,opcion_salta3		;4ea8   ; la encontro
	pop hl			;4eaa   ; las que faltan
	pop af			;4eab
	sub b			;4eac
	ld b,a			;4ead   ; B = las que faltan
	jr opcion_salta2		;4eae
opcion_salta3:		; ya
	pop bc			;4eb0   ; limpia la pila
	pop bc			;4eb1
opcion_ejecuta:		; hasta la 0x25
	jr opcion_ejecuta3		;4eb2   ; 0x4EB7
opcion_ejecuta2:		; una orden
	call guion		;4eb4   ; ejecuta
opcion_ejecuta3:		; 0x25, menos de 5, 0x0F-0x1C o 0x20-0x22: fin
	call es_orden		;4eb7   ; orden?
	jr c,opcion_ejecuta2		;4eba   ; no es orden: otra
	cp 025h		;4ebc   ; 0x25: fin
	ret z			;4ebe
	cp 005h		;4ebf
	ret c			;4ec1   ; menos de 5: fin
	sub 00fh		;4ec2   ; 0x0F-0x1C
	cp 00eh		;4ec4
	ret c			;4ec6   ; 0x0F-0x1C: fin
	add a,0efh		;4ec7   ; 0x20-0x22
	cp 003h		;4ec9
	ret c			;4ecb   ; 0x20-0x22: fin
	jr opcion_ejecuta2		;4ecc   ; otra: sigue
opcion_busca:		; salta hasta la siguiente 0x20 (0x52BA)
	push bc			;4ece
	ld bc,01220h		;4ecf   ; 0x12, 0x20
	call salta_hasta		;4ed2   ; salta hasta la 0x20 (o la 0x12)
	pop bc			;4ed5
	ret c			;4ed6   ; la 0x12: CF
	djnz opcion_busca		;4ed7   ; las B
	ret			;4ed9
orden_44:		; orden 0x44 del guion (el depurador la llama parm)
	ld a,001h		;4eda   ; orden 0x44: 0xB50F = 1 mientras se ejecuta el bloque hasta la 0x45 o la 0x00
	ld (0b50fh),a		;4edc   ; 0xB50F = 1
	call bloque44b		;4edf   ; el bloque
	xor a			;4ee2
	ld (0b50fh),a		;4ee3   ; 0xB50F = 0
	ret			;4ee6
bloque44:		; una
	call guion		;4ee7   ; ejecuta
bloque44b:		; hasta la 0x00 o la 0x45
	call es_orden		;4eea   ; orden?
	jr c,bloque44		;4eed   ; no es orden: otra
	cp 000h		;4eef
	ret z			;4ef1   ; 0x00: fin
	cp 045h		;4ef2   ; 0x45
	jr nz,bloque44		;4ef4   ; otra: sigue
	inc hl			;4ef6
	inc hl			;4ef7   ; salta la 0x45
orden_6B:		; orden 0x6B del guion
	ret			;4ef8   ; nada
orden_7D:		; orden 0x7D del guion
	call L_4718		;4ef9   ; orden 0x7D: espera a que se pulse el espacio
	push hl			;4efc
	call 0c143h		;4efd   ; -> f04 tecla | la tecla
	pop hl			;4f00
	cp 020h		;4f01   ; espacio?
	jp nz,guion_para		;4f03
	ret			;4f06
orden_64:		; orden 0x64 del guion
	call L_4718		;4f07   ; orden 0x64: "SPACEKEY" y espera el espacio
	ld a,(0b600h)		;4f0a   ; 0xB600: ventana
	rlca			;4f0d
	jp nz,guion_para		;4f0e   ; ventana ocupada: para
	push hl			;4f11
	call letrero_spacekey		;4f12   ; el letrero
	call 0c143h		;4f15   ; -> f04 tecla | la tecla
	pop hl			;4f18
	cp 020h		;4f19   ; espacio?
	jp nz,guion_para		;4f1b   ; no: para
	xor a			;4f1e   ; pulsado: la ventana se borra
	ld (0b546h),a		;4f1f
	ld ix,0b600h		;4f22
	jp ventana_borra		;4f26
letrero_spacekey:		; una vez (0xB546): "SPACEKEY" de 0x4F45 en 0xD300 y se pinta (0x747C)
	call guion_algo2		;4f29   ; escena o guion pendientes: no
	ret nz			;4f2c   ; pendiente: no
	call texto_pendiente		;4f2d
	ret nz			;4f30   ; pendiente: no
	ld hl,0b546h		;4f31   ; 0xB546
	ld a,(hl)			;4f34
	or a			;4f35
	ret nz			;4f36   ; ya: nada
	ld (hl),001h		;4f37   ; marcado
	ld de,0d300h		;4f39   ; el texto
	ld hl,04f45h		;4f3c
	call pon_cadena		;4f3f   ; copia "SPACEKEY"
	jp menu_ventana		;4f42   ; y la ventana

; ----------------------------------------------------------------------
; DATOS leido_4F45: lo nombran f05@4F3C (9 bytes)
;   0x4f45..0x4f4e  (9 bytes)
DATA_leido_4F45:
	defb 053h,050h,041h,043h,045h,04bh,045h,059h,000h	; 4f45  SPACEKEY.

; ======================================================================
; CODIGO 0x4f4e..0x502a  (220 bytes)
; ======================================================================


espera_inicio:		; 0xB500 = DE / 2 + 1 y para
	ld a,e			;4f4e   ; 0: nada
	or d			;4f4f
	ret z			;4f50   ; 0: nada
	srl d		;4f51   ; / 2 + 1
	rr e		;4f53
	inc de			;4f55   ; + 1
	ld (0b500h),de		;4f56
	jr guion_para		;4f5a   ; y para
orden_6C:		; orden 0x6C del guion
	call L_46FC		;4f5c   ; orden 0x6C: espera N cuadros (0xB500): para hasta que se acaben
	call lee_palabra		;4f5f   ; N
	ld bc,(0b500h)		;4f62   ; la cuenta
	ld a,b			;4f66
	or c			;4f67
	jr z,espera_inicio		;4f68   ; 0: empieza la cuenta
	dec bc			;4f6a   ; una menos
	ld (0b500h),bc		;4f6b
	ld a,b			;4f6f
	or c			;4f70
	ret z			;4f71   ; llego a 0: sigue
	jr guion_para		;4f72   ; si no: para
orden_61:		; orden 0x61 del guion
	ld a,(0b514h)		;4f74   ; orden 0x61: para (salvo en el menu)
	cp 002h		;4f77
	ret z			;4f79   ; menu: nada
guion_para:		; 0xB526 |= modo; 0xB50D = 1; en el modo 1 vuelve a la pila de 0xB51A (se acaba el cuadro)
	ld a,(0b526h)		;4f7a   ; 0xB526
	ld c,a			;4f7d
	ld a,(0b514h)		;4f7e
	or c			;4f81
	ld (0b526h),a		;4f82   ; 0xB526 |= modo
	ld a,001h		;4f85   ; 0xB50D = 1
	ld (0b50dh),a		;4f87
	ld a,(0b514h)		;4f8a   ; modo 1: sale del guion
	cp 001h		;4f8d
	ret nz			;4f8f   ; no es el modo 1: vuelve
	ld sp,(0b51ah)		;4f90   ; la pila de antes del guion...
	ret			;4f94   ; ...y vuelve por ella: se acaba el cuadro
orden_3E:		; orden 0x3E del guion (el depurador la llama wait)
	ret			;4f95   ; nada
orden_37:		; orden 0x37 del guion (el depurador la llama key_res)
	call L_4706		;4f96   ; orden 0x37: al bufer y 0x5317
	jp objeto_orden		;4f99
orden_83:		; orden 0x83 del guion
	ret			;4f9c   ; nada
orden_6D:		; orden 0x6D del guion
	call L_46FC		;4f9d   ; orden 0x6D: guarda donde va (0xB560, 0xDBC5, 0xB53C), el sonido de 0xB790 y escena = la palabra (0x60)
	ld de,(0b524h)		;4fa0   ; 0xB524 -> 0xB560
	ld (0b560h),de		;4fa4
	ld de,(0b516h)		;4fa8   ; 0xB516 -> 0xDBC5
	ld (0dbc5h),de		;4fac
	ld de,(0b528h)		;4fb0   ; 0xB528 -> 0xB53C
	ld (0b53ch),de		;4fb4
	push hl			;4fb8   ; 0xC7E4
	call 0c7e4h		;4fb9   ; -> f04 estado_sonido_b790
	pop hl			;4fbc
	jp orden_60		;4fbd
orden_6E:		; orden 0x6E del guion
	ld de,(0b516h)		;4fc0   ; orden 0x6E: guarda el menu (0xB53A) y el siguiente = la palabra (0x5F)
	ld (0b53ah),de		;4fc4   ; 0xB53A
	jp orden_5F		;4fc8
orden_86:		; orden 0x86 del guion
	call L_4718		;4fcb   ; orden 0x86: vuelve a la escena guardada (0x4FDA) y 0xB56C = 0xFF
	call vuelve_escena		;4fce   ; 0x4FDA
	ld a,0ffh		;4fd1
	ld (0b56ch),a		;4fd3
	ret			;4fd6
orden_70:		; orden 0x70 del guion
	call L_4718		;4fd7   ; orden 0x70: vuelve a la escena guardada (0xB53C) con 0xB56C = 1
vuelve_escena:		; escena = 0xB53C y 0xB53C = 0
	push hl			;4fda
	pop hl			;4fdb   ; (push y pop: nada)
	ld de,(0b53ch)		;4fdc   ; 0xB53C
	ld bc,00000h		;4fe0
	ld (0b53ch),bc		;4fe3   ; 0xB53C = 0
	ld a,001h		;4fe7
	ld (0b56ch),a		;4fe9   ; 0xB56C = 1
	jp pide_escena		;4fec   ; la pide
orden_71:		; orden 0x71 del guion
	call L_4718		;4fef   ; orden 0x71: vuelve al menu guardado (0xB53A)
	ld de,(0b53ah)		;4ff2   ; 0xB53A
	jp pide_menu		;4ff6
orden_6F:		; orden 0x6F del guion
	call lee_palabra		;4ff9   ; orden 0x6F: salta la palabra de bytes y sigue buscando (0x51B8 con 0x72)
	push hl			;4ffc
	add hl,de			;4ffd   ; + desplazamiento
	dec hl			;4ffe
	dec hl			;4fff   ; HL = HL + DE - 2
	ld bc,00072h		;5000   ; B = 0, C = 0x72
	call busca		;5003   ; busca la 0x72
	pop hl			;5006
	ret			;5007
orden_80:		; orden 0x80 del guion
	ret			;5008   ; nada

; ----------------------------------------------------------------------
; ===== EL INTERPRETE DEL GUION: palabras 0xFFxx = orden xx (0x00-0x88) =====
; ----------------------------------------------------------------------
guion:		; ejecuta la orden de (HL): 0x530B dice si es orden; si no, 0x49B6
	call es_orden		;5009
	jp c,texto_del_guion		;500c   ; no es orden: texto
	ld bc,(0b56ah)		;500f   ; 0xB56A: el limite (alto) del guion
	ld a,h			;5013
	sub b			;5014
	cp c			;5015   ; H - el alto del limite >= C?
	ld a,027h		;5016   ; fuera: error 0x27
	jp nc,0c26ch		;5018   ; -> f04 error
	ld a,(hl)			;501b   ; la orden
	inc hl			;501c
	inc hl			;501d   ; HL a los parametros
	cp 089h		;501e   ; 0x89 o mas: error 0x23
	ld b,a			;5020   ; B = la orden
	ld a,023h		;5021
	jp nc,0c26ch		;5023   ; -> f04 error | 0x89 o mas: error 0x23
	ld a,b			;5026
	call salta_tabla_guarda		;5027   ; -> f04 orden_7f | salta por la tabla de 0x502A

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
	push hl			;513c   ; orden 0x87: 0xEF0B
	call 0c86dh		;513d   ; -> f04 musica_0xEF0B
	pop hl			;5140
	ret			;5141   ; HL otra vez
orden_85:		; orden 0x85 del guion
	xor a			;5142   ; orden 0x85: 0xDBBF = 0
	ld (0dbbfh),a		;5143   ; 0xDBBF = 0
	ret			;5146
orden_84:		; orden 0x84 del guion
	push hl			;5147   ; orden 0x84: 0x54C3
	call guarda_estado		;5148
	pop hl			;514b   ; HL otra vez
	ret			;514c
menu_cifra:		; A = tecla: 0 = nada (CF); una cifra 0-9: la opcion de ese numero (0x5255) a la lista del menu
	or a			;514d   ; 0: CF
	scf			;514e
	ret z			;514f
	push af			;5150
	ld a,(0b527h)		;5151   ; 0xB527: elegida ya: 0x552D
	or a			;5154
	call nz,menu_ya		;5155   ; ya elegida: 0x552D
	jp c,sale_uno		;5158   ; CF: vuelve dos niveles
	pop af			;515b   ; cifra?
	sub 030h		;515c
	cp 00ah		;515e
	ccf			;5160   ; 0-9?
	ret c			;5161   ; no: CF
	push af			;5162   ; 0xDB15 = 0
	xor a			;5163
	ld (0db15h),a		;5164   ; 0xDB15 = 0
	pop af			;5167
	ld (0b509h),a		;5168   ; 0xB509 = cifra
	ld hl,0b300h		;516b   ; la cifra-esima opcion del texto de 0xB300
	call opcion_n		;516e
	ret c			;5171   ; no la hay: CF
	ld de,(0b502h)		;5172   ; se copia a la lista (0xB502)
	call copia_texto		;5176   ; se copia
	call pon_ff25		;5179   ; con 0xFF25
	ld (0b502h),de		;517c   ; 0xB502 = el final
	call pon_ff00		;5180   ; y 0xFF00
	ld hl,0b510h		;5183   ; una opcion mas
	inc (hl)			;5186
	or a			;5187   ; CF = 0
	ret			;5188
menu_ya:		; 0x552D
	jp escribe		;5189   ; 0x552D
opcion_sig:		; lo siguiente: si es la orden 0x05-0x0E, se ejecuta; si no, salta hasta la 0x25
	call es_orden		;518c   ; orden?
	jr c,hasta_25		;518f   ; no: hasta la 0x25
	sub 005h		;5191   ; 0x05-0x0E
	cp 00ah		;5193
	jp c,guion		;5195   ; 0x05-0x0E: se ejecuta
	jr hasta_25		;5198   ; otra: hasta la 0x25
salta_y_05:		; salta la palabra y la orden 0x05
	inc hl			;519a   ; +2
	inc hl			;519b   ; (y la orden 0x05)
orden_05:		; orden 0x05 del guion (el depurador la llama set_rnd_tims): busca hasta la 0x0F ejecutando; despues D' = el resultado nuevo y E' el de antes
	exx			;519c   ; orden 0x05: busca hasta la 0x0F ejecutando, con D' guardado y OR al final
	push de			;519d   ; guarda DE'
	exx			;519e
	ld bc,0000fh		;519f   ; hasta la 0x0F
	call busca		;51a2
	ex af,af'			;51a5   ; D' = el nuevo (el or a solo pone las banderas); E' como estaba
	exx			;51a6
	ld a,d			;51a7
	pop de			;51a8   ; DE' de antes
	or a			;51a9
	ld d,a			;51aa   ; D' = el nuevo
	exx			;51ab
	ex af,af'			;51ac   ; las banderas del or
	ret			;51ad
hasta_25:		; salta hasta la 0x25 (0x51B8)
	ld bc,00025h		;51ae   ; C = 0x25
	jr busca		;51b1
busca_ejecuta:		; ejecuta la orden y sigue buscando
	push bc			;51b3
	call guion		;51b4   ; ejecuta
	pop bc			;51b7   ; BC otra vez
busca:		; hasta la orden C o la B (0x52FF); 0x05 abre un bloque hasta la 0x0F; menos de 5, 0x0F-0x1C o 0x20-0x22 acaban
	call es_orden		;51b8   ; orden?
	jr c,busca_ejecuta		;51bb
	cp c			;51bd   ; la que se busca
	jr z,busca_encontrada		;51be
	cp b			;51c0   ; la otra: 0x52FF
	jp z,encontrada_b		;51c1
	cp 005h		;51c4   ; menos de 5
	ret c			;51c6
	cp 005h		;51c7   ; 0x05: bloque
	jr z,busca_bloque		;51c9
	sub 00fh		;51cb   ; 0x0F-0x1C
	cp 00eh		;51cd
	ret c			;51cf
	add a,0efh		;51d0   ; 0x20-0x22
	cp 003h		;51d2
	ret c			;51d4
	jr busca_ejecuta		;51d5
busca_ejecuta2:		; ejecuta y sigue
	push bc			;51d7
	call guion		;51d8   ; ejecuta
	pop bc			;51db   ; BC otra vez
	jr busca		;51dc   ; sigue buscando
busca_bloque:		; el bloque de la 0x05 hasta su 0x0F
	inc hl			;51de   ; salta la orden
	inc hl			;51df
	push bc			;51e0
	add a,00ah		;51e1   ; C = A + 0x0A
	ld c,a			;51e3   ; C = la orden de cierre (A + 0x0A)
	ld b,000h		;51e4
	call busca		;51e6   ; busca su cierre
	pop bc			;51e9
	jr busca		;51ea   ; y sigue
busca_encontrada:		; salta la orden
	inc hl			;51ec   ; +2
	inc hl			;51ed
	ret			;51ee
esta_en_lista:		; CF = 0 si las palabras de DE estan en la lista HL (hasta la 0x25); salta la orden
	ld bc,00025h		;51ef   ; hasta la 0x25
	push de			;51f2
	push hl			;51f3
	call compara_textos		;51f4   ; compara
	pop hl			;51f7
	pop de			;51f8
	push af			;51f9
	call orden_63		;51fa   ; salta
	pop af			;51fd   ; CF de la comparacion
	ret			;51fe
texto_menu_fin:		; 0x5340 con el final del texto y 0x4910
	ld de,(0b504h)		;51ff   ; 0xB504
	call pon_ff2b		;5203   ; 0xFF2B al final
	jp nada_4910		;5206   ; (ret)
texto_menu_pon:		; la palabra (texto de una opcion) al texto de 0xB300 si no esta ya; 0xB508 = 1
	ld bc,(0b56ah)		;5209   ; dentro del limite?
	ld a,h			;520d
	sub b			;520e
	cp c			;520f
	ld a,027h		;5210
	jp nc,0c26ch		;5212   ; -> f04 error | fuera: error 0x27
	call texto_esta		;5215   ; ya esta?
	ret nc			;5218   ; ya esta: nada
	ld de,(0b504h)		;5219   ; se copia
	call copia_texto		;521d   ; al final del texto (0xB504)
	call pon_ff25		;5220   ; con 0xFF25
	ld (0b504h),de		;5223   ; 0xB504 = el final nuevo
	call pon_ff2b		;5227   ; y 0xFF2B
	ld a,001h		;522a   ; 0xB508 = 1
	ld (0b508h),a		;522c
	ret			;522f
texto_esta:		; CF si el texto DE ya esta en 0xB300
	push hl			;5230
	ex de,hl			;5231   ; 0x5237
	call texto_esta2		;5232
	pop hl			;5235   ; HL otra vez
	ret			;5236
texto_esta2:		; recorre 0xB300 hasta la 0x2B
	ld hl,0b300h		;5237   ; 0xB300
texto_esta3:		; una palabra
	call es_orden		;523a   ; orden?
	jr c,texto_esta4		;523d   ; orden: a comparar
	cp 02bh		;523f   ; 0x2B: fin
	scf			;5241
	ret z			;5242   ; 0x2B: CF, no esta
	inc hl			;5243
	inc hl			;5244
	jr texto_esta3		;5245   ; la siguiente
texto_esta4:		; compara un texto (0x5270)
	ld bc,000ffh		;5247   ; C = 0xFF
	push de			;524a
	call compara_textos		;524b   ; compara
	pop de			;524e
	ret nc			;524f   ; igual: NC, esta
	call orden_63		;5250   ; salta
	jr texto_esta3		;5253   ; el siguiente
opcion_n:		; la opcion numero A de la lista HL (separadas por 0x25, fin 0x2B); CF si no la hay
	ld bc,02b25h		;5255   ; 0x2B / 0x25
	call salta_n		;5258   ; salta A opciones
	ret c			;525b   ; no las hay: CF
	call es_orden		;525c   ; la 0x2B: no hay
	cp 02bh		;525f
	scf			;5261
	ret z			;5262   ; 0x2B: CF
	or a			;5263
	ret			;5264   ; CF = 0
salta_n:		; salta A tramos (0x52F1)
	ld d,a			;5265   ; A + 1
	or a			;5266
	inc d			;5267   ; D = A + 1
salta_n2:		; uno
	dec d			;5268   ; se acabo?
	ret z			;5269
	call salta_hasta2		;526a   ; un tramo
	jr nc,salta_n2		;526d
	ret			;526f
compara_textos:		; compara palabra a palabra DE con HL hasta 0xFFxx; Z/NC si iguales (con la orden C o B al final)
	ld a,(de)			;5270   ; bajo
	cp (hl)			;5271
	inc hl			;5272
	inc de			;5273   ; los dos avanzan
	ex af,af'			;5274   ; A' = la comparacion del bajo
	ld a,(de)			;5275   ; alto
	cp (hl)			;5276
	inc hl			;5277
	inc de			;5278
	scf			;5279
	ret nz			;527a   ; distinto: CF
	cp 0ffh		;527b   ; 0xFF: orden
	jr z,compara_orden		;527d   ; 0xFFxx: las dos son orden
	ex af,af'			;527f   ; la del bajo
	jr z,compara_textos		;5280   ; iguales: la siguiente
	scf			;5282
	ret			;5283   ; distinto: CF
compara_orden:		; las dos acaban en orden
	ld a,c			;5284   ; C = 0xFF: cualquiera
	inc a			;5285
	ret z			;5286   ; C = 0xFF: Z (iguales)
	ex af,af'			;5287
	jr nz,compara_orden2		;5288   ; el bajo distinto: 0x5290
	cp c			;528a
	ret z			;528b   ; la orden C: Z
	cp b			;528c
	ret z			;528d   ; la orden B: Z
	jr compara_textos		;528e   ; otra: sigue
compara_orden2:		; la de HL es la C?
	cp c			;5290   ; C?
	ret z			;5291   ; Z
	scf			;5292
	ret			;5293   ; CF
salta_opcion:		; salta lo de esta opcion
	call es_orden		;5294   ; orden?
	jr c,$+22		;5297   ; no es orden: $+22
	sub 005h		;5299   ; 0x05-0x0E
	cp 00ah		;529b
	jr nc,$+16		;529d   ; fuera de 0x05-0x0E: $+16
	add a,005h		;529f
	jr $+57		;52a1   ; la orden de cierre

; ----------------------------------------------------------------------
; DATOS suelto_52A3: nadie lo lee ni lo apunta (10 bytes)
;   0x52a3..0x52ad  (10 bytes)
DATA_suelto_52A3:
	defb 001h,013h,000h,018h,008h,001h,00fh,000h,018h,003h	; 52a3  ..........

; ======================================================================
; CODIGO 0x52ad..0x54fe  (593 bytes)
; ======================================================================


hasta_25b:		; C = 0x25
	ld bc,00025h		;52ad   ; 0x25
busca_c:		; hasta la orden C; vuelve con HL en ella
	call salta_hasta		;52b0   ; 0x52BA
	jr c,busca_c2		;52b3   ; no encontrada
	cp c			;52b5
	ret z			;52b6   ; la C: Z
busca_c2:		; HL en la orden
	dec hl			;52b7   ; -2
	dec hl			;52b8
	ret			;52b9
salta_hasta:		; salta palabras hasta la orden C (o la B) teniendo en cuenta los bloques 0x05-0x0E
	ld a,(hl)			;52ba   ; una palabra
	inc hl			;52bb
	ex af,af'			;52bc   ; A' = el bajo
	ld a,(hl)			;52bd   ; alto 0xFF?
	inc hl			;52be
	inc a			;52bf
	jr nz,salta_hasta		;52c0   ; no es orden: la siguiente
	ex af,af'			;52c2   ; la orden
	cp c			;52c3
	ret z			;52c4   ; la C: Z
	cp b			;52c5
	jp z,encontrada_b		;52c6   ; la B
	cp 005h		;52c9   ; menos de 5
	ret c			;52cb   ; menos de 5: CF
	cp 00fh		;52cc   ; 0x05-0x0E: bloque
	jr c,salta_bloque		;52ce   ; 0x05-0x0E: bloque
	cp 01dh		;52d0   ; 0x0F-0x1C
	ret c			;52d2   ; 0x0F-0x1C: CF
	jr salta_hasta		;52d3   ; otra: sigue
salta_bloque:		; salta el bloque
	call salta_bloque3		;52d5   ; 0x52DC
	jr salta_hasta		;52d8
salta_bloque2:		; +2
	inc hl			;52da   ; +2
	inc hl			;52db
salta_bloque3:		; hasta su cierre (A + 0x0A)
	push bc			;52dc
	add a,00ah		;52dd   ; el cierre
	ld c,a			;52df
	ld b,000h		;52e0
	call salta_hasta		;52e2   ; hasta el cierre
	pop bc			;52e5
	ret nc			;52e6   ; lo encontro: NC
	dec hl			;52e7
	dec hl			;52e8
	ret			;52e9   ; HL en la orden
valor:		; A = DE si es pequeno (D = 0), o la variable DE (0x53A9)
	ld a,d			;52ea   ; variable?
	or a			;52eb
	jp nz,lee_variable		;52ec   ; D distinto de 0: variable
	ld a,e			;52ef
	ret			;52f0   ; A = E
salta_hasta2:		; sin bloques: hasta la orden C o B
	ld a,(hl)			;52f1   ; una palabra
	inc hl			;52f2
	ex af,af'			;52f3
	ld a,(hl)			;52f4
	inc hl			;52f5
	inc a			;52f6
	jr nz,salta_hasta2		;52f7   ; no es orden
	ex af,af'			;52f9   ; C?
	cp c			;52fa
	ret z			;52fb   ; la C: Z
	cp b			;52fc
	jr nz,salta_hasta2		;52fd   ; otra: sigue
encontrada_b:		; CF: era la orden B
	scf			;52ff   ; CF
	ret			;5300
orden_63:		; orden 0x63 del guion
	inc hl			;5301   ; orden 0x63: salta palabras hasta la siguiente orden
	ld a,(hl)			;5302
	inc hl			;5303
	inc a			;5304   ; 0xFF?
	jr nz,orden_63		;5305   ; no: la siguiente
	dec hl			;5307   ; HL en la orden, A = cual
	dec hl			;5308
	ld a,(hl)			;5309
	ret			;530a   ; A = la orden
es_orden:		; CF = 0 si (HL) es una palabra 0xFFxx (A = xx)
	ld a,(hl)			;530b   ; el byte bajo
	ex af,af'			;530c
	inc hl			;530d
	ld a,(hl)			;530e
	dec hl			;530f
	cp 0ffh		;5310   ; alto 0xFF: orden
	scf			;5312
	ret nz			;5313   ; no es orden: CF
	ex af,af'			;5314
	or a			;5315   ; A = la orden, CF = 0
	ret			;5316
objeto_orden:		; DE = palabra, A = byte: el objeto de la orden (0x61A4) guardando D'
	call lee_palabra		;5317   ; la palabra
	ld a,(hl)			;531a
objeto_orden2:		; A y DE a 0x61A4
	inc hl			;531b   ; salta
	inc hl			;531c
	push hl			;531d
	exx			;531e
	push de			;531f
	exx			;5320   ; guarda DE'
	ex de,hl			;5321   ; HL = DE
	push ix		;5322
	call objeto_busca		;5324   ; 0x61A4: objetos
	pop ix		;5327   ; IX
	pop de			;5329
	exx			;532a
	pop hl			;532b   ; HL otra vez
	ret			;532c
copia_texto:		; copia palabras de HL a DE hasta la orden (0xFFxx)
	ld a,(hl)			;532d   ; bajo
	inc hl			;532e
	ex af,af'			;532f
	ld a,(hl)			;5330   ; alto 0xFF: fin
	cp 0ffh		;5331
	jr z,copia_texto2		;5333   ; orden: fin
	inc hl			;5335
	ex af,af'			;5336
	ld (de),a			;5337   ; el bajo
	inc de			;5338
	ex af,af'			;5339
	ld (de),a			;533a   ; el alto
	inc de			;533b
	jr copia_texto		;533c   ; la siguiente
copia_texto2:		; HL en la orden
	dec hl			;533e   ; -1
	ret			;533f
pon_ff2b:		; 0xFF2B en (DE)
	ld a,02bh		;5340   ; 0x2B
	jr pon_ff		;5342
pon_ff00:		; 0xFF00 en (DE)
	ld a,000h		;5344   ; 0x00
	jr pon_ff		;5346
pon_ff25:		; 0xFF25 en (DE)
	ld a,025h		;5348   ; 0x25
pon_ff:		; A' = 0xFF
	ex af,af'			;534a   ; alto 0xFF
	ld a,0ffh		;534b   ; A' = 0xFF
	ex af,af'			;534d
pon_palabra:		; (DE) = A, A'
	ld (de),a			;534e   ; bajo
	inc de			;534f
	ex af,af'			;5350
	ld (de),a			;5351   ; A'
	inc de			;5352
	ret			;5353
ascii_sjis:		; DE = Shift-JIS de la letra A (espacio 0x8140, coma 0x8143, cifras desde 0x824F, letras desde 0x8260); si no, vuelve dos niveles
	cp 020h		;5354   ; espacio
	ld de,08140h		;5356
	ret z			;5359   ; espacio
	cp 02ch		;535a   ; coma
	ld de,08143h		;535c
	ret z			;535f   ; coma
	push hl			;5360
	sub 030h		;5361   ; cifras
	jp c,sale_uno		;5363   ; menos de '0': no es
	cp 00ah		;5366
	jr nc,ascii_sjis2		;5368   ; no es cifra: letra
	ld e,a			;536a
	ld hl,0824fh		;536b
	jr ascii_sjis4		;536e   ; base 0x824F + cifra
ascii_sjis2:		; letras (mayusculas y minusculas)
	sub 011h		;5370   ; 'A' = 0
	cp 020h		;5372
	jr c,ascii_sjis3		;5374   ; mayuscula
	sub 020h		;5376   ; minuscula
ascii_sjis3:		; 0-25
	cp 01ah		;5378   ; mas: no
	ccf			;537a
	jp c,sale_uno		;537b   ; mas de la Z: no
	ld e,a			;537e
	ld hl,08260h		;537f   ; base 0x8260 + letra
ascii_sjis4:		; base + E
	ld d,000h		;5382   ; suma
	add hl,de			;5384
	ex de,hl			;5385   ; DE = el codigo
	pop hl			;5386
	ret			;5387
pon_ascii:		; la letra A en Shift-JIS en (DE)
	push hl			;5388   ; HL = DE
	ex de,hl			;5389
	jr pon_ascii2		;538a
pon_cifra:		; la cifra A (maximo 9) en Shift-JIS en (DE)
	push hl			;538c   ; hasta 9
	ex de,hl			;538d
	cp 00ah		;538e
	jr c,pon_cifra2		;5390
	ld a,009h		;5392   ; 9 como mucho
pon_cifra2:		; + '0'
	add a,030h		;5394   ; ASCII
pon_ascii2:		; a Shift-JIS y guardada
	call ascii_sjis		;5396   ; 0x5354
	ld (hl),e			;5399
	inc hl			;539a
	ld (hl),d			;539b   ; DE en Shift-JIS a (HL)
	inc hl			;539c
	ex de,hl			;539d   ; DE = el final
	pop hl			;539e
	ret			;539f
pon_cadena:		; la cadena ASCII de (HL) hasta 0 en Shift-JIS en (DE)
	ld a,(hl)			;53a0   ; 0: fin
	or a			;53a1
	ret z			;53a2   ; 0: fin
	call pon_ascii		;53a3   ; la letra
	inc hl			;53a6
	jr pon_cadena		;53a7   ; la siguiente
lee_variable:		; A = la variable DE del guion
	push hl			;53a9
	ld hl,00234h		;53aa   ; 0x0234: 1
	or a			;53ad
	sbc hl,de		;53ae
	pop hl			;53b0
	ld a,001h		;53b1
	ret z			;53b3   ; la 0x0234 siempre vale 1
	push bc			;53b4
	ld c,000h		;53b5   ; su sitio (0x53C7, C = 0: leer)
	call sitio_variable		;53b7
	pop bc			;53ba
	jr nz,lee_bit		;53bb   ; un bit: 0x53BF
	ld a,(de)			;53bd   ; un byte entero
	ret			;53be
lee_bit:		; un bit: 0 o 0xFF
	ld b,a			;53bf   ; mascara
	ld a,(de)			;53c0
	and b			;53c1   ; el bit
	sub 001h		;53c2
	sbc a,a			;53c4
	cpl			;53c5   ; 0xFF si esta, 0 si no
	ret			;53c6
sitio_variable:		; DE = direccion de la variable DE (y A = mascara si es un bit; Z si es un byte); C = 1 al escribir
	push hl			;53c7
	call sitio_variable2		;53c8   ; 0x53CD
	pop hl			;53cb
	ret			;53cc
sitio_variable2:		; por el byte alto
	ld a,d			;53cd   ; 0x08xx
	cp 008h		;53ce
	jr z,sitio_bb20		;53d0
	cp 0fdh		;53d2   ; 0xFDxx
	jr z,sitio_bb00		;53d4
	cp 010h		;53d6   ; 0x10xx
	jr z,sitio_10		;53d8
	jp m,sitio_b800		;53da
	ld a,024h		;53dd   ; otra: error 0x24
	jp 0c26ch		;53df   ; -> f04 error
sitio_b800:		; 0x00xx-0x07xx: bits desde 0xB800 (0x5430)
	ld h,0b8h		;53e2   ; 0xB800
	call grupo_b8		;53e4
	ld a,d			;53e7
	sub b			;53e8
	ld d,a			;53e9   ; D - B: el bloque dentro del grupo
	jr sitio_bit		;53ea   ; el bit
sitio_bb20:		; 0x08xx: bits en 0xBB20 o 0xBB50
	ld hl,0bb20h		;53ec   ; leer
	dec c			;53ef
	ld d,000h		;53f0   ; la palabra baja
	jr nz,sitio_bit		;53f2   ; leer: 0xBB20
	ld hl,0bb50h		;53f4   ; escribir: 0xBB50
	jr sitio_bit		;53f7
sitio_bb00:		; 0xFDxx: bits en 0xBB00 o 0xBB30
	ld hl,0bb00h		;53f9   ; leer
	dec c			;53fc
	ld d,000h		;53fd   ; D = 0
	jr nz,sitio_bit		;53ff   ; leer: 0xBB00
	ld hl,0bb30h		;5401   ; escribir: 0xBB30
sitio_bit:		; DE = numero de bit: byte = DE / 8 (desde HL), A = la mascara del bit
	xor a			;5404   ; / 8
	ld b,003h		;5405
sitio_bit2:		; un bit
	srl d		;5407   ; desplaza
	rr e		;5409
	rra			;540b
	djnz sitio_bit2		;540c   ; 3 veces: DE / 8, los tres bits a A
	rlca			;540e   ; el resto: el bit
	rlca			;540f
	rlca			;5410
	and 007h		;5411   ; A = el bit (0-7)
	ld b,a			;5413
	ld a,080h		;5414
	inc b			;5416   ; B = bit + 1
sitio_bit3:		; la mascara
	rlca			;5417   ; 1 << bit
	djnz sitio_bit3		;5418   ; A = 1 << bit
	add hl,de			;541a
	ex de,hl			;541b   ; DE = la direccion del byte
	or a			;541c
	ret			;541d   ; NZ: un bit
sitio_10:		; 0x10xx: byte
	call sitio_10b		;541e   ; 0x5425
	add hl,de			;5421
	ex de,hl			;5422   ; DE = base + xx
	xor a			;5423   ; Z: un byte
	ret			;5424
sitio_10b:		; 0xA8A0 si xx < 0x80, si no 0xA850
	ld a,e			;5425   ; 0x80?
	cp 080h		;5426
	ld hl,0a8a0h		;5428   ; menos de 0x80: 0xA8A0
	ret c			;542b
	ld hl,0a850h		;542c   ; si no: 0xA850
	ret			;542f
grupo_b8:		; segun D: base 0xB800 (0-3), 0xB860 (4), 0xB870 (5) o 0xB880 (6-7), y B = lo que se resta
	ld b,000h		;5430   ; 0-3
	cp 004h		;5432
	ld l,000h		;5434
	ret c			;5436   ; 0-3: 0xB800, B = 0
	ld b,004h		;5437   ; 4
	ld l,060h		;5439
	ret z			;543b   ; 4: 0xB860
	ld l,070h		;543c   ; 5
	ld b,005h		;543e
	cp b			;5440
	ret z			;5441   ; 5: 0xB870
	inc b			;5442
	ld l,080h		;5443
	ret			;5445   ; 6-7: 0xB880
pon_variable:		; la variable DE = A (byte o bit)
	push af			;5446
	ld c,001h		;5447   ; C = 1: escribir
	call sitio_variable		;5449
	pop bc			;544c
	jr nz,pon_bit		;544d   ; un bit
	ld a,b			;544f   ; un byte
	ld (de),a			;5450   ; el byte
	ret			;5451
pon_bit:		; el bit a 1 si A no es 0
	push af			;5452
	xor a			;5453   ; 0 o la mascara
	sub b			;5454
	sbc a,a			;5455   ; 0xFF si A no es 0
	pop bc			;5456
	and b			;5457   ; C = la mascara o 0
	ld c,a			;5458
	ld a,b			;5459   ; se cambia el bit
	ex de,hl			;545a
	cpl			;545b
	and (hl)			;545c   ; sin el bit...
	or c			;545d   ; ...y con el nuevo
	ld (hl),a			;545e
	ex de,hl			;545f
	ret			;5460
pon_de:		; (HL) = DE y HL + 2
	ld (hl),e			;5461   ; bajo
	inc hl			;5462
	ld (hl),d			;5463   ; alto
	inc hl			;5464
	ret			;5465   ; HL + 2
L_5466:
	ld e,a			;5466   ; SIN LLAMADA: el bit 0xFDxx + 0x30 a 1
	ld d,0fdh		;5467
	call sitio_variable		;5469
	ld de,00030h		;546c   ; + 0x30
	add hl,de			;546f   ; HL + 0x30
	push hl			;5470
	pop hl			;5471   ; (push y pop: nada)
	di			;5472
	ld b,001h		;5473
	call pon_bit		;5475   ; a 1
	ei			;5478
	ret			;5479   ; EI
bits_fd_junta:		; 0xB567 bit 0 y los bits 0xBB30 (los escritos) sobre los de 0xBB60; 0xBB30 a 0
	ld hl,0b567h		;547a   ; 0xB567
	call bits_fd_junta2		;547d
	ld bc,0002fh		;5480   ; 0x2F bytes a 0
	jp borra		;5483
bits_fd_junta2:		; la primera vez copia; despues OR
	di			;5486
	bit 0,(hl)		;5487   ; bit 0
	push af			;5489
	set 0,(hl)		;548a   ; marcado
	ld hl,0bb30h		;548c   ; 0xBB30 -> 0xBB60
	ld de,0bb60h		;548f
	pop af			;5492
	jr nz,or_30		;5493   ; ya estaba: OR
	jr copia_30		;5495   ; la primera: copia
bits_fd_pasa:		; los bits acumulados (0xBB60) pasan a ser los de lectura (0xBB00) y se borran
	ld hl,0b567h		;5497
	di			;549a
	res 0,(hl)		;549b   ; bit 0
	ld hl,0bb60h		;549d   ; 0xBB60 -> 0xBB00
	ld de,0bb00h		;54a0
	call copia_30		;54a3   ; 0xBB60 -> 0xBB00
	ld bc,0002fh		;54a6   ; a 0
	jp borra		;54a9   ; 0xBB60 a 0
copia_30:		; 0x30 bytes
	ld bc,00030h		;54ac   ; 0x30
	push hl			;54af
	ldir		;54b0   ; 0x30 bytes
	pop hl			;54b2
	ei			;54b3   ; EI
	ret			;54b4
or_30:		; 0x30 bytes con OR
	push hl			;54b5
	ld b,030h		;54b6   ; 0x30
	ex de,hl			;54b8
or_30b:		; uno
	ld a,(de)			;54b9   ; OR
	or (hl)			;54ba
	ld (hl),a			;54bb
	inc hl			;54bc
	inc de			;54bd
	djnz or_30b		;54be   ; los 0x30
	ei			;54c0   ; EI
	pop hl			;54c1
	ret			;54c2
guarda_estado:		; si no hay vuelta pendiente: el estado del sonido (0xBC00), 7 palabras de 0x54FE a 0xBC30, 0xB800 a 0xB900 y 0xBD80 a 0xBD00
	ld de,(0b53ch)		;54c3   ; 0xB53C
	ld a,d			;54c7
	or e			;54c8
	ret nz			;54c9   ; hay vuelta pendiente: nada
	call 0c7dah		;54ca   ; -> f04 estado_sonido_bc00 | el sonido a 0xBC00
	ld hl,054feh		;54cd   ; 7 variables de 0x54FE
	ld bc,0bc30h		;54d0
	ld a,007h		;54d3   ; 7 palabras
guarda_estado2:		; una palabra
	ld e,(hl)			;54d5   ; su direccion
	inc hl			;54d6
	ld d,(hl)			;54d7
	inc hl			;54d8
	push hl			;54d9
	ex de,hl			;54da   ; HL = la variable
	ld d,b			;54db
	ld e,c			;54dc   ; DE = el destino
	ldi		;54dd   ; 2 bytes
	ldi		;54df   ; los 2 bytes
	ld b,d			;54e1
	ld c,e			;54e2   ; BC = el destino siguiente
	pop hl			;54e3
	dec a			;54e4
	jr nz,guarda_estado2		;54e5   ; las 7
	ld hl,0b800h		;54e7   ; 0x100 bytes de 0xB800 a 0xB900
	ld de,0b900h		;54ea
	ld bc,00100h		;54ed
	ldir		;54f0
	ld hl,0bd80h		;54f2   ; 0x80 de 0xBD80 a 0xBD00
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


pide_escena3:		; la escena DE a la lista de 0xB50A
	ld a,d			;550c   ; 0: nada
	or e			;550d
	ret z			;550e   ; 0: nada
	push hl			;550f
	ld hl,(0b50ah)		;5510   ; la lista
	ld (hl),e			;5513
	inc hl			;5514
	ld (hl),d			;5515   ; la escena
	inc hl			;5516
	ld (0b50ah),hl		;5517   ; 0xB50A = el siguiente sitio
	pop hl			;551a
	ret			;551b
copia_bd80:		; el texto HL a 0xBD80 con 0xFF25
	ld de,0bd80h		;551c   ; 0xBD80
	jr copia_texto25		;551f
copia_bdc0:		; el texto HL a 0xBDC0 con 0xFF25
	ld de,0bdc0h		;5521   ; 0xBDC0
copia_texto25:		; copia y 0xFF25
	push hl			;5524
	call copia_texto		;5525   ; copia
	call pon_ff25		;5528   ; con 0xFF25
	pop hl			;552b
	ret			;552c
escribe:		; EL JUGADOR ESCRIBE: una letra (0x7A7D), borrar (0x0D = acabar), cifras y letras al texto de 0xB740
	call ventana_d200		;552d   ; 0x562C
	call texto_escrito		;5530   ; sitio?
	jp c,escribe_fin		;5533   ; sin sitio: acaba
	push hl			;5536
	push ix		;5537
	call tecla_escribe		;5539   ; la tecla
	pop ix		;553c
	pop hl			;553e
	ret c			;553f   ; nada: vuelve
	cp 00dh		;5540   ; RETURN: acaba
	jp z,escribe_fin		;5542
	call escribe_letra		;5545   ; la letra (0x5583)
	ret c			;5548   ; no vale: vuelve
	push af			;5549
	ld (ix+011h),000h		;554a   ; la ventana
	call ventana_cuadro		;554e   ; la ventana se repinta
	pop af			;5551
	cp 00dh		;5552
	jr z,escribe_fin		;5554   ; RETURN: acaba
	call texto_escrito		;5556   ; sitio
	push af			;5559
	call cursor_pon		;555a   ; el cursor
	pop af			;555d
	ccf			;555e
	ret c			;555f   ; cabe: vuelve con NC
escribe_fin:		; acaba: 0xFF2B al final, 0xB740 = 0, la lista de 0xB750 y la ventana
	call cursor_quita		;5560   ; el cursor fuera
	call texto_escrito		;5563
	jr c,escribe_fin2		;5566   ; sin sitio: sin 0xFF2B
	ld (hl),02bh		;5568   ; 0xFF2B
	inc hl			;556a
	ld (hl),0ffh		;556b   ; 0xFF2B
escribe_fin2:		; 0xB740 = 0
	ld hl,00000h		;556d   ; 0
	ld (0b740h),hl		;5570
	call lista_b750		;5573   ; 0x55F1
	call escribe_ventana		;5576   ; la ventana
	or a			;5579
	jp sale_dos		;557a   ; vuelve dos niveles
escribe_ventana:		; 0x562C y 0x7869
	call ventana_d200		;557d   ; IX
	jp ventana_borra		;5580
escribe_letra:		; A = tecla: 0x21 y 0x26 (marcas), 0x08 (borrar), cifras y letras a Shift-JIS en (HL)
	cp 021h		;5583   ; 0x21
	jr z,escribe_21		;5585   ; marca de sonoridad (dakuten)
	cp 026h		;5587   ; 0x26
	jr z,escribe_26		;5589   ; marca de semisonoridad (handakuten)
	cp 008h		;558b   ; 0x08: borrar
	jr nz,escribe_letra2		;558d   ; otra: a Shift-JIS
	ld (hl),051h		;558f   ; 0x8151 (_)
	inc hl			;5591
	ld (hl),081h		;5592   ; 0x8151 (la raya baja) en su sitio
	or a			;5594
	jp escribe_menos		;5595   ; una letra menos
escribe_26:		; la 0x26 sobre la letra de antes
	call escribe_menos		;5598   ; una menos
	ret c			;559b   ; no habia: nada
	call texto_escrito		;559c
	ret c			;559f
	ld a,(hl)			;55a0   ; la de antes
	call es_handakuten		;55a1
	jr nz,escribe_mas		;55a4   ; no la admite: igual
	inc (hl)			;55a6
	inc (hl)			;55a7   ; + 2: la misma letra con handakuten
	jr escribe_mas		;55a8
escribe_21:		; la 0x21 sobre la de antes
	call escribe_menos		;55aa   ; una menos
	ret c			;55ad
	call texto_escrito		;55ae
	ret c			;55b1
	ld a,(hl)			;55b2   ; la de antes
	call es_dakuten		;55b3
	jr nz,escribe_mas		;55b6   ; no la admite: igual
	inc (hl)			;55b8   ; + 1: con dakuten
	jr escribe_mas		;55b9
escribe_letra2:		; 0xF0 (0x89C6), 0x23 (0x817C), menos de 0x50 (0x82xx), mas (0x83xx)
	cp 0f0h		;55bb   ; 0xF0
	jr z,escribe_f0		;55bd   ; 0xF0
	cp 023h		;55bf   ; 0x23
	jr z,escribe_23		;55c1   ; 0x23
	cp 050h		;55c3   ; 0x50
	jr nc,escribe_83		;55c5   ; 0x50 o mas: katakana (0x83xx)
	add a,01fh		;55c7   ; + 0x1F...
	ld d,082h		;55c9   ; ...0x82xx (cifras y letras)
	jr escribe_8x		;55cb
escribe_f0:		; 0x89C6
	ld de,089c6h		;55cd   ; 0x89C6
	jr escribe_pon		;55d0
escribe_23:		; 0x817C
	ld de,0817ch		;55d2   ; 0x817C
	jr escribe_pon		;55d5
escribe_83:		; 0x83xx
	sub 050h		;55d7   ; - 0x50
	ld d,083h		;55d9
escribe_8x:		; E
	ld e,a			;55db   ; E
escribe_pon:		; (HL) = DE
	ld (hl),e			;55dc   ; guarda
	inc hl			;55dd
	ld (hl),d			;55de   ; el alto
escribe_mas:		; una letra mas (0xB744)
	ld hl,0b744h		;55df   ; 0xB744 + 1
	inc (hl)			;55e2
	or a			;55e3   ; CF = 0
	ret			;55e4
escribe_menos:		; una letra menos; CF si no habia
	ld a,(0b744h)		;55e5   ; 0xB744
	or a			;55e8
	scf			;55e9   ; 0: CF
	ret z			;55ea
	dec a			;55eb
	ld (0b744h),a		;55ec   ; 0xB744 - 1
	jr $+48		;55ef   ; al cursor
lista_b750:		; 0x55FB con 0xB750 y 0xFF2B
	xor a			;55f1
	ld de,0b750h		;55f2   ; 0xB750
	call lista_b750b		;55f5   ; la lista
	jp pon_ff2b		;55f8
lista_b750b:		; 15 entradas
	ld b,00fh		;55fb   ; 15
lista_b750_una:		; la primera palabra del texto escrito numero A a la lista de DE (si es 0x83xx, katakana)
	push af			;55fd
	push bc			;55fe
	push de			;55ff
	call texto_escrito2		;5600   ; el texto N
	pop de			;5603
	jp c,sale_dos		;5604   ; no hay: vuelve dos niveles
	ld c,(hl)			;5607   ; su primera palabra
	inc hl			;5608
	ld b,(hl)			;5609
	inc hl			;560a   ; BC = la palabra
	ld a,b			;560b
	cp 083h		;560c   ; katakana?
	jr $+5		;560e   ; (salta 0x5610: los 3 bytes 0x01 0x25 0xFF no se ejecutan)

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
	ld (hl),c			;5614   ; a la lista
	inc hl			;5615
	ld (hl),b			;5616
	inc hl			;5617
	ex de,hl			;5618
	pop bc			;5619
	pop af			;561a
	inc a			;561b   ; el siguiente
	djnz $-31		;561c
	ret			;561e
texto_escrito:		; HL = el texto que se esta escribiendo (0xB744 letras; 0xB68E)
	ld a,(0b744h)		;561f   ; 0xB744
texto_escrito2:		; el tramo A de 0xB68E (0x5265)
	inc a			;5622
	ld bc,02b36h		;5623   ; 0x2B, 0x36
	ld hl,(0b68eh)		;5626   ; HL = 0xB68E
	jp salta_n		;5629   ; salta A tramos
ventana_d200:		; la ventana de 0xB680 a 0xD200 (IX) con su +0x13 bit 3 y sin el 6
	ld hl,0b680h		;562c   ; 0x20 bytes
	ld de,0d200h		;562f
	push de			;5632
	pop ix		;5633   ; IX = 0xD200
	ld bc,00020h		;5635
	ldir		;5638   ; 0x20 bytes
	ld a,(0d213h)		;563a   ; +0x13
	res 6,a		;563d   ; sin el bit 6
	set 3,a		;563f   ; con el bit 3
	ld (0d213h),a		;5641
	ret			;5644
cursor:		; el cursor que parpadea donde se escribe (0x81A4 / 0x81A5)
	call ventana_d200		;5645   ; la ventana
	call texto_escrito		;5648
	ret c			;564b   ; sin sitio: nada
	ld a,(0b745h)		;564c   ; 0xB745: cuadros
	inc a			;564f
	ld (0b745h),a		;5650
	rrca			;5653   ; bit 0 a CF: cada cuadro cambia
	ld de,081a4h		;5654   ; 0x81A4 o 0x81A5
	jr c,cursor2		;5657   ; CF: 0x81A4
	inc de			;5659   ; si no: 0x81A5
cursor2:		; lo pone y pinta
	call pon_en_9000		;565a   ; 0x566A
	ld (ix+011h),000h		;565d   ; la ventana se repinta
	ld a,(0d213h)		;5661   ; 0x75B5
	and 007h		;5664
	call ventana_cuadro		;5666   ; los 3 bits bajos de +0x13
	ret			;5669
pon_en_9000:		; (HL) = DE si HL esta en 0x9000-0x97FF
	ld a,h			;566a   ; dentro?
	sub 090h		;566b
	cp 008h		;566d   ; fuera de 0x9000-0x97FF: nada
	ret nc			;566f
	ld (hl),e			;5670
	inc hl			;5671
	ld (hl),d			;5672   ; el alto
	ret			;5673
L_5674:
	ld a,b			;5674   ; dos letras hexadecimales (B, C, en Shift-JIS) -> A; CF si no lo son
	call sjis_hex		;5675
	ret c			;5678   ; no es hexadecimal
	add a,a			;5679   ; * 16
	add a,a			;567a
	add a,a			;567b
	add a,a			;567c
	ld b,a			;567d   ; B = la alta * 16
	ld a,c			;567e
	call sjis_hex		;567f
	ret c			;5682   ; no es hexadecimal
	or b			;5683
	ret			;5684   ; A = el byte
sjis_hex:		; la letra Shift-JIS (byte bajo) A -> 0-15; CF si no es hexadecimal
	sub 01fh		;5685   ; cifras
	cp 03ah		;5687
	jr nc,sjis_hex2		;5689   ; no es cifra
	sub 030h		;568b
	ret			;568d   ; 0-9
sjis_hex2:		; letras A-F
	sub 037h		;568e   ; A-F
	cp 010h		;5690
	ccf			;5692   ; CF si mas de 15
	ret			;5693
L_5694:
	ld de,0b750h		;5694   ; si lo escrito (0xB750) empieza por "ãƒ‰ã‚¤", 6 parejas de cifras hexadecimales: variable y valor (con su suma de prueba)
	ld hl,056e9h		;5697
	ld b,004h		;569a   ; 4 bytes
clave:		; compara
	ld a,(de)			;569c   ; un byte
	cp (hl)			;569d
	inc hl			;569e
	inc de			;569f
	ret nz			;56a0   ; distinto: NZ, no es la clave
	djnz clave		;56a1   ; las B
	ex de,hl			;56a3   ; HL = lo que sigue a la clave
	ld bc,00018h		;56a4   ; las 0x18 palabras siguientes a 0xD300
	ld de,0d300h		;56a7
	ldir		;56aa   ; a 0xD300
	ld hl,0d300h		;56ac   ; 6 parejas -> 6 bytes en 0xD340
	ld de,0d340h		;56af
	ld b,006h		;56b2   ; 6 bytes
clave2:		; una pareja
	push bc			;56b4
	ld b,(hl)			;56b5   ; B y C: las dos letras
	inc hl			;56b6
	inc hl			;56b7   ; (palabras: el byte bajo)
	ld c,(hl)			;56b8
	inc hl			;56b9
	inc hl			;56ba
	call L_5674		;56bb   ; a byte
	ld (de),a			;56be   ; el byte
	inc de			;56bf
	pop bc			;56c0
	djnz clave2		;56c1   ; los 6
	ld hl,0d340h		;56c3   ; suma de prueba: XOR de los bytes 0, 2, 4 = 0
	call xor3		;56c6
	ret nz			;56c9   ; no da 0: nada
	ld hl,0d341h		;56ca   ; y de los 1, 3, 5 = 0
	call xor3		;56cd
	ret nz			;56d0   ; no da 0: nada
	ld a,(0d343h)		;56d1   ; variable (0xD343, 0xD341) = 0xD344
	ld d,a			;56d4   ; D = el byte 3
	ld a,(0d341h)		;56d5
	ld e,a			;56d8   ; E = el byte 1
	ld a,(0d344h)		;56d9   ; A = el byte 4
	jp pon_variable		;56dc   ; variable DE = A
xor3:		; XOR de 3 bytes alternos; Z si da 0
	xor a			;56df   ; 3
	ld b,003h		;56e0
xor3b:		; uno
	xor (hl)			;56e2   ; xor
	inc hl			;56e3   ; de 2 en 2
	inc hl			;56e4
	djnz xor3b		;56e5   ; los 3
	or a			;56e7   ; Z si da 0
	ret			;56e8

; ----------------------------------------------------------------------
; DATOS clave_doi: "ãƒ‰ã‚¤" en Shift-JIS (0x8368, 0x8344): la clave de 0x5694
;   (4 bytes)
;   0x56e9..0x56ed  (4 bytes)
DATA_clave_doi:
	defb 068h,083h,044h,083h	; 56e9

; ======================================================================
; CODIGO 0x56ed..0x5a3b  (846 bytes)
; ======================================================================


pinta_todo:		; 0x5977, el mapa y repintar las 0x60 filas
	call capa_80		;56ed   ; 0x5977
	call pinta_cambios		;56f0   ; pinta lo que cambio
	ld a,(087e0h)		;56f3   ; 0x87E0: cual de los dos mapas
	xor 001h		;56f6
	ld (087e0h),a		;56f8   ; el otro
	ld hl,08880h		;56fb   ; 0x8880 o 0x8080
	jr z,pinta_todo2		;56fe   ; 0: 0x8880
	ld hl,08080h		;5700   ; 1: 0x8080
pinta_todo2:		; 0x60 filas (0x5998)
	ld b,060h		;5703   ; 0x60
	call borra_filas		;5705   ; borra las filas
	jp capa_00		;5708   ; y la capa 0
L_570B:
	ld hl,L_572C		;570b   ; instala 0x572C en los operandos de 0x579C y 0x57D4 para limpiar, y luego los normales
	ld (0579ch),hl		;570e   ; en el call de 0x579B
	ld (057d4h),hl		;5711   ; en el de 0x57D3
	call pinta_cambios		;5714   ; 0x5768
	ld a,(087e0h)		;5717
	xor 001h		;571a
	ld (087e0h),a		;571c   ; y el mapa otra vez como estaba
	ld hl,casilla_cambia		;571f   ; los normales
	ld (0579ch),hl		;5722
	ld hl,casilla_cambia2		;5725
	ld (057d4h),hl		;5728   ; en 0x57D3
	ret			;572b
L_572C:
	ld c,h			;572c   ; una casilla: si esta vacia (0xFF) en la fila 0xE0 par, sale; si no, la borra de los dos mapas
	ld a,(hl)			;572d
	inc a			;572e   ; 0xFF: vacia?
	jr nz,limpia_casilla		;572f
	ld a,0e0h		;5731   ; la fila 0xE0
	cp l			;5733
	jr nz,limpia_casilla		;5734   ; no es la fila 0xE0
	bit 0,h		;5736
	jr nz,limpia_casilla		;5738   ; H impar
	pop hl			;573a   ; vacia en la fila 0xE0 par: sale (quita la vuelta)
	ret			;573b
limpia_casilla:		; la casilla a 0 en los dos mapas y su marca (0x8Cxx)
	res 3,h		;573c   ; el otro mapa
	set 2,h		;573e   ; el otro mapa (0x88xx -> 0x84xx)
	ld e,(hl)			;5740
	ld d,08ch		;5741   ; DE = 0x8C00 + la casilla: su marca
	xor a			;5743   ; a 0
	ld (hl),a			;5744
	ld (de),a			;5745   ; la marca
	ld h,c			;5746
	ld (hl),a			;5747   ; y la de este mapa
	ret			;5748
repinta_pide:		; 0xB580 = 1: repintar todo
	ld a,001h		;5749   ; 1
	ld (0b580h),a		;574b   ; 0xB580 = 1
	ret			;574e
repinta_todo:		; 0xB580 = 0, los mapas vacios (0x575B) y 0x87E0 = 0
	xor a			;574f   ; 0
	ld (0b580h),a		;5750
repinta_todo2:		; 0x575B
	call mapas_vacios		;5753   ; vacios
	xor a			;5756
	ld (087e0h),a		;5757   ; 0x87E0 = 0
	ret			;575a
mapas_vacios:		; 0x8000-0x80FF y 0x80C0... (0x5998)
	ld hl,08000h		;575b   ; 0x8000
	ld b,000h		;575e
	call borra_filas		;5760
	ld b,0c0h		;5763   ; 0xC0
	jp borra_filas		;5765
pinta_cambios:		; cada cuadro: los objetos (0x59ED) y lo que cambio entre los dos mapas de casillas (0x8100/0x8900), alternando
	call fundido_paso		;5768   ; los objetos
	ld a,(0b580h)		;576b   ; repintar todo?
	or a			;576e
	call nz,repinta_todo		;576f   ; repintar todo
	ld a,(087e0h)		;5772   ; el mapa que toca
	xor 001h		;5775
	ld (087e0h),a		;5777   ; el otro
	ld hl,08100h		;577a
	jr z,cambios_otro		;577d   ; 1: el otro mapa
	call cambios_fila		;577f
	ld hl,08080h		;5782   ; y borra 0x8080
	ld b,060h		;5785
	jp borra_filas		;5787   ; 0x60 filas
cambios_fila:		; una fila del mapa 0x8100: las casillas distintas (0x57ED)
	ld a,(0db7fh)		;578a   ; el desplazamiento horizontal (0xDB7F / 8)
	sra a		;578d
	sra a		;578f
	sra a		;5791
	neg		;5793   ; - desplazamiento / 8
	add a,l			;5795
	ld l,a			;5796   ; L = la columna de la vista
cambios_casilla:		; si alguno de los dos mapas tiene algo
	ld a,(hl)			;5797   ; este o el otro
	set 3,h		;5798
	or (hl)			;579a   ; los dos mapas
	call nz,casilla_cambia		;579b   ; (se automodifica: 0x57ED o 0x572C)
	res 3,h		;579e   ; este mapa otra vez
	inc hl			;57a0
	ld a,l			;57a1   ; hasta la columna 0x1F
	and 01fh		;57a2
	cp 01fh		;57a4
	jr c,cambios_casilla		;57a6   ; hasta la columna 0x1F
	ld a,l			;57a8   ; la fila siguiente
	or 01fh		;57a9
	inc a			;57ab   ; la fila siguiente
	ld l,a			;57ac
	jr nz,cambios_fila		;57ad   ; hasta 0x100
	inc h			;57af   ; las dos mitades
	bit 0,h		;57b0
	jr z,cambios_fila		;57b2   ; la mitad de abajo
	ret			;57b4
cambios_otro:		; el otro mapa
	set 3,h		;57b5   ; 0x8900
	call cambios_fila2		;57b7
	ld hl,08880h		;57ba   ; y borrar el de 0x8880
	ld b,060h		;57bd
	jp borra_filas		;57bf
cambios_fila2:		; igual con el otro mapa
	ld a,(0db7fh)		;57c2   ; desplazamiento
	sra a		;57c5
	sra a		;57c7
	sra a		;57c9
	neg		;57cb   ; - desplazamiento / 8
	add a,l			;57cd
	ld l,a			;57ce
cambios_casilla2:		; una
	ld a,(hl)			;57cf   ; los dos
	res 3,h		;57d0
	or (hl)			;57d2   ; los dos
	call nz,casilla_cambia2		;57d3   ; (se automodifica: 0x57FF o 0x572C)
	set 3,h		;57d6   ; este otra vez
	inc hl			;57d8
	ld a,l			;57d9   ; hasta 0x1F
	and 01fh		;57da
	cp 01fh		;57dc
	jr c,cambios_casilla2		;57de   ; hasta 0x1F
	ld a,l			;57e0   ; siguiente fila
	or 01fh		;57e1
	inc a			;57e3   ; siguiente
	ld l,a			;57e4
	jr nz,cambios_fila2		;57e5   ; hasta 0x100
	inc h			;57e7   ; las dos mitades
	bit 0,h		;57e8
	jr z,cambios_fila2		;57ea   ; la mitad de abajo
	ret			;57ec
casilla_cambia:		; la casilla (HL) del mapa A comparada con la del B: igual, vacia o distinta
	ld a,(hl)			;57ed   ; 0x87E7 = la casilla
	ld (087e7h),hl		;57ee
	res 3,h		;57f1   ; la del otro mapa
	cp (hl)			;57f3
	jr z,casilla_igual		;57f4   ; igual: nada
	or a			;57f6
	jp z,casilla_vacia		;57f7   ; vacia: 0x58AF
	ld a,(hl)			;57fa
	set 3,h		;57fb
	jr casilla_pinta		;57fd
casilla_cambia2:		; lo mismo con los mapas al reves
	ld a,(hl)			;57ff   ; 0x87E7
	ld (087e7h),hl		;5800
	set 3,h		;5803   ; la del otro
	cp (hl)			;5805
	jr z,casilla_igual		;5806   ; igual: nada
	or a			;5808
	jp z,casilla_vacia		;5809   ; vacia
	ld a,(hl)			;580c
	res 3,h		;580d   ; este mapa
casilla_pinta:		; la nueva sobre el fondo: guarda el fondo (0x58C9) y pinta (0x581F)
	or a			;580f   ; habia algo?
	jr nz,casilla_encima		;5810   ; habia: encima
	call guarda_fondo		;5812   ; guarda el fondo
	ld hl,(087e7h)		;5815
	call casilla_dibujo		;5818   ; el dibujo
	ld hl,(087e7h)		;581b
	ret			;581e   ; HL = la casilla
casilla_dibujo:		; el dibujo (HL): 0xFF = objeto en movimiento (0x58ED); con transparencia (0x8Dxx bit 6) se mezcla con el fondo
	ld a,(hl)			;581f   ; 0xFF?
	cp 0ffh		;5820
	jp z,objeto_movil		;5822   ; 0xFF: objeto que se mueve
	ld e,a			;5825   ; su marca
	ld d,08dh		;5826
	ld a,(de)			;5828   ; su marca (0x8D00 + dibujo)
	bit 6,a		;5829
	jr z,casilla_opaca		;582b   ; opaca
	ld a,(05a42h)		;582d   ; 0x5A42: con fondo
	or a			;5830
	jr z,casilla_opaca		;5831   ; sin fondo: opaca
	ld a,e			;5833   ; mezcla (0x426B) y copia al recuadro
	call casilla_mezcla		;5834
	ld hl,(087e7h)		;5837
	call trabajo_a_recuadro		;583a   ; al recuadro...
	call trabajo_lmmm		;583d   ; ...el fondo con LMMM...
	ld hl,(087e7h)		;5840
	jp trabajo_a_recuadro2		;5843   ; ...y el resultado
casilla_opaca:		; opaca: el dibujo al recuadro con LMMM (0x4255)
	ld a,e			;5846   ; copia
	jp casilla_lmmm2		;5847
casilla_igual:		; la misma: si es transparente, otra vez (por si el fondo cambio)
	cp 0ffh		;584a   ; 0xFF?
	jp z,objeto_movil		;584c   ; 0xFF: objeto que se mueve
	ld e,a			;584f   ; su marca
	ld d,08dh		;5850
	ld a,(de)			;5852
	bit 6,a		;5853
	ret z			;5855   ; opaca: nada
	jp casilla_doble		;5856   ; transparente: otra vez
casilla_encima:		; algo encima de algo
	ld a,(hl)			;5859   ; 0xFF?
	cp 0ffh		;585a
	jp z,objeto_movil		;585c   ; 0xFF: objeto que se mueve
	ld e,a			;585f   ; la marca
	ld d,08dh		;5860
	ld a,(de)			;5862
	bit 6,a		;5863
	jp nz,casilla_doble		;5865   ; transparente sobre algo
	ld a,(087ebh)		;5868   ; 0x87EB: la capa
	cp 080h		;586b
	jr nc,casilla_encima2		;586d   ; capa 0x80 o mas: sin fondo
	ld a,(de)			;586f   ; opaca: el fondo guardado
	bit 7,a		;5870   ; bit 7 de la marca: sin fondo
	ld c,h			;5872
	set 2,h		;5873   ; el fondo guardado (0x84xx)
	res 3,h		;5875
	ld a,(hl)			;5877
	ld h,c			;5878   ; H otra vez
	call z,casilla_a_recuadro		;5879   ; el fondo al recuadro
casilla_encima2:		; y el dibujo
	ld hl,(087e7h)		;587c   ; la casilla
	ld a,(hl)			;587f
	call casilla_lmmm2		;5880   ; encima con LMMM
	ld hl,(087e7h)		;5883
	ret			;5886
casilla_doble:		; transparente sobre transparente
	ld a,(hl)			;5887   ; mezcla
	call casilla_mezcla		;5888
	ld a,(05a3ch)		;588b   ; 0x5A3C
	or a			;588e
	ret z			;588f   ; sin fundido: nada
	ld a,(087ebh)		;5890   ; la capa
	cp 080h		;5893   ; CF: capa menor de 0x80
	ld hl,(087e7h)		;5895   ; el fondo
	ld d,h			;5898
	res 3,h		;5899
	set 2,h		;589b   ; el fondo guardado (0x84xx)
	ld a,(hl)			;589d
	ld h,d			;589e
	call trabajo_o_casilla		;589f   ; el fondo o la casilla
	call trabajo_lmmm		;58a2   ; encima
	ld hl,(087e7h)		;58a5
	call trabajo_a_recuadro2		;58a8   ; al recuadro
	ld hl,(087e7h)		;58ab
	ret			;58ae
casilla_vacia:		; se vacia: el fondo guardado otra vez
	ld a,(087ebh)		;58af   ; la capa
	cp 080h		;58b2
	ret nc			;58b4   ; capa 0x80 o mas: nada
	ld c,h			;58b5   ; el fondo de esa casilla
	set 2,h		;58b6
	res 3,h		;58b8
	ld e,(hl)			;58ba
	xor a			;58bb
	ld (hl),a			;58bc   ; el sitio del fondo a 0
	ld h,c			;58bd
	ld d,08ch		;58be
	ld (de),a			;58c0   ; su hueco libre
	ld a,e			;58c1   ; al recuadro
	call casilla_a_recuadro		;58c2
	ld hl,(087e7h)		;58c5
	ret			;58c8
guarda_fondo:		; la casilla del fondo a un hueco libre de la pagina de trabajo (0x8Cxx)
	ld a,(087ebh)		;58c9   ; la capa
	cp 080h		;58cc
	ret nc			;58ce   ; capa 0x80 o mas: nada
	ld e,l			;58cf   ; 0x8C00 + columna
	ld d,08ch		;58d0
	ld b,000h		;58d2   ; 256 huecos como mucho
guarda_fondo2:		; un hueco libre
	ld a,(de)			;58d4   ; libre?
	or a			;58d5
	jr z,guarda_fondo3		;58d6   ; libre: este
	inc e			;58d8
	djnz guarda_fondo2		;58d9   ; todos
	ret			;58db
guarda_fondo3:		; ocupado, apuntado y copiado
	inc a			;58dc   ; ocupado
	ld (de),a			;58dd   ; ocupado
	ld a,h			;58de
	set 2,h		;58df
	res 3,h		;58e1
	ld (hl),e			;58e3   ; el hueco, apuntado en el mapa del fondo (0x84xx)
	ld h,a			;58e4
	ld a,e			;58e5   ; copia
	call casilla_a_recuadro2		;58e6   ; la casilla a ese hueco
	ld hl,(087e7h)		;58e9
	ret			;58ec
objeto_movil:		; la casilla de un objeto que se mueve: busca su entrada en la lista de 0x8700
	ld c,l			;58ed   ; columna
	ld a,h			;58ee
	and 001h		;58ef
	ld b,a			;58f1   ; B = la mitad (0 o 1)
	ld de,087dfh		;58f2   ; 0x87DF
	ld hl,(08700h)		;58f5   ; HL = el final de la lista
objeto_movil2:		; busca
	dec l			;58f8   ; la anterior
	dec l			;58f9
	jr z,objeto_movil3		;58fa   ; el principio: no hay mas
	ld a,(hl)			;58fc   ; su columna
	dec l			;58fd
	cp c			;58fe
	jr nz,objeto_movil2		;58ff   ; otra columna
	ld a,(hl)			;5901   ; la mitad
	and 001h		;5902
	cp b			;5904
	jr nz,objeto_movil2		;5905   ; otra mitad
	inc l			;5907   ; el dibujo y su marca
	inc l			;5908
	ld a,(hl)			;5909
	exx			;590a
	ld l,a			;590b
	ld h,08dh		;590c
	ld a,(hl)			;590e   ; su marca
	cp 080h		;590f   ; opaca (0x80)?
	exx			;5911
	ld a,(hl)			;5912   ; a la lista de 0x87DF
	ld (de),a			;5913   ; apilado
	jr z,objeto_movil4		;5914   ; opaca: ya no hace falta mas
	dec e			;5916
	dec l			;5917
	dec l			;5918
	jr objeto_movil2		;5919   ; la anterior
objeto_movil3:		; no hay mas: el fondo mezclado y los de encima
	exx			;591b
	ld hl,(087e7h)		;591c   ; el fondo de la casilla
	ld a,(hl)			;591f
	call casilla_mezcla		;5920   ; mezcla
	exx			;5923
	ld hl,(087e7h)		;5924   ; la capa
	set 2,h		;5927
	res 3,h		;5929
	ld a,(087ebh)		;592b
	cp 080h		;592e   ; CF: capa menor de 0x80
	ld a,(hl)			;5930
	exx			;5931
	ld hl,(087e7h)		;5932   ; 0x5963
	call trabajo_o_casilla		;5935   ; el fondo o la casilla
	exx			;5938
	inc e			;5939   ; desde el primero apilado
objeto_movil4:		; los dibujos apilados, uno a uno (0x5950)
	ld a,(de)			;593a   ; el dibujo
	push de			;593b
	call dibujo_apila		;593c   ; lo pone
	pop de			;593f
	ld a,e			;5940   ; hasta 0xDF
	inc e			;5941
	cp 0dfh		;5942
	jr nz,objeto_movil4		;5944   ; los apilados
	ld hl,(087e7h)		;5946   ; al recuadro
	call trabajo_a_recuadro2		;5949   ; al recuadro
	ld hl,(087e7h)		;594c
	ret			;594f
dibujo_apila:		; opaco: LMMM; transparente: mezcla
	ld e,a			;5950   ; su marca
	ld d,08dh		;5951
	ld a,(de)			;5953
	bit 6,a		;5954
	ld a,e			;5956   ; A = el dibujo
	ld hl,(087e7h)		;5957
	jp z,casilla_lmmm		;595a   ; opaco: LMMM
	call casilla_mezcla		;595d   ; mezcla
	jp trabajo_lmmm		;5960   ; y encima
trabajo_o_casilla:		; NC: 0x4217; CF: 0x41E8
	jp nc,trabajo_a_recuadro		;5963   ; NC
	jp casilla_a_trabajo		;5966
limite_columnas:		; hasta que columna se repinta (maximo 0x1F): en los cp de 0x57A4 y 0x57DC
	ld a,d			;5969   ; maximo 0x1F
	cp 020h		;596a
	jr c,limite_columnas2		;596c   ; menos de 0x20: vale
	ld a,01fh		;596e   ; 0x1F
limite_columnas2:		; automodifica
	ld (057a5h),a		;5970   ; los dos cp
	ld (057ddh),a		;5973   ; en el cp de 0x57DC
	ret			;5976
capa_80:		; 0x87EB = 0x80
	ld a,080h		;5977   ; 0x80
	ld (087ebh),a		;5979   ; 0x87EB = 0x80
	ret			;597c
capa_00:		; 0x87EB = 0
	xor a			;597d   ; 0
	ld (087ebh),a		;597e   ; 0x87EB = 0
	ret			;5981
copia_y0_a_y40:		; de Y 0 a Y 0x40 (la anchura entera, 0x40 lineas, pagina 1): DE = destino, HL = origen
	ld de,00040h		;5982   ; origen y destino
	ld hl,00000h		;5985   ; a X 0, Y 0
	jr copia_cuadro		;5988
copia_y40_a_y0:		; de Y 0x40 a Y 0 (lo mismo al reves)
	ld hl,00040h		;598a   ; al reves
	ld de,00000h		;598d
copia_cuadro:		; la anchura entera (NX = 0) x 0x40 lineas, operacion 3 (pagina 1 a 1)
	ld bc,00040h		;5990   ; B = 0: NX = 0, toda la linea; C = 0x40 lineas
	ld a,003h		;5993
	jp 0cdf6h		;5995   ; -> f04 vdp_copia
borra_filas:		; B filas de 8 bytes a 0 desde HL
	xor a			;5998   ; A = 0
borra_filas2:		; 8 bytes
	ld (hl),a			;5999   ; 8 seguidos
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
	inc hl			;59a8   ; la siguiente fila
	djnz borra_filas2		;59a9   ; las B filas
	ret			;59ab
fundido_2:		; 0x5A3B = 2
	ld a,002h		;59ac   ; 2
	ld (05a3bh),a		;59ae   ; 0x5A3B = 2
	ret			;59b1
fundido_1:		; 0x5A3B = 1
	ld a,001h		;59b2   ; 1
	ld (05a3bh),a		;59b4   ; 0x5A3B = 1
	ret			;59b7
fundido_0:		; 0x5A3B = 0
	xor a			;59b8   ; 0
	ld (05a3bh),a		;59b9   ; 0x5A3B = 0
	ret			;59bc
fundido_pon:		; si no hay ya uno: fundido E (1 aparecer, 2 desaparecer) de los dibujos L-H, cada D cuadros
	ld a,(05a3ch)		;59bd   ; ya hay uno
	or a			;59c0
	ret nz			;59c1   ; si: nada
	ld a,e			;59c2   ; el tipo
	ld (05a3ch),a		;59c3   ; 0x5A3C = el tipo
	dec a			;59c6   ; 1: desde 0; si no, desde 0x10
	jr z,fundido_empieza		;59c7   ; 1: desde 0
	ld a,010h		;59c9   ; 2: desde 0x10
fundido_empieza:		; 0x5A41 = el paso inicial; marca los dibujos L-H como transparentes
	ld (05a41h),a		;59cb   ; 0x5A41
	ld a,001h		;59ce   ; en marcha
	ld (05a42h),a		;59d0   ; 0x5A42 = 1
	ld (05a43h),a		;59d3   ; 0x5A43 = 1
	ld a,h			;59d6   ; cuantos dibujos
	sub l			;59d7
	inc a			;59d8
	ld h,a			;59d9   ; H = cuantos
	ld b,a			;59da
	ld (05a3dh),hl		;59db   ; 0x5A3D = el primero, 0x5A3E = cuantos
	ld h,08dh		;59de   ; las marcas: 0x8D00 + dibujo
fundido_marca:		; bit 6 en la marca de cada dibujo (transparente mientras dura)
	set 6,(hl)		;59e0   ; bit 6
	inc l			;59e2
	djnz fundido_marca		;59e3   ; los B
	ld a,d			;59e5   ; la velocidad
	ld (05a3fh),a		;59e6   ; 0x5A3F = cada cuantos cuadros
	ld (05a40h),a		;59e9   ; 0x5A40 = la cuenta
	ret			;59ec
fundido_paso:		; cada D cuadros, un paso (0x5A41 sube o baja); al acabar, quita el bit 6
	ld a,(05a3ch)		;59ed   ; en marcha?
	or a			;59f0
	ret z			;59f1   ; no: nada
	xor a			;59f2
	ld (05a42h),a		;59f3   ; 0x5A42 = 0
	ld hl,05a40h		;59f6   ; cuenta
	dec (hl)			;59f9
	ret nz			;59fa   ; aun no
	ld a,(05a3fh)		;59fb
	ld (hl),a			;59fe   ; la cuenta otra vez
	ld hl,(05a3dh)		;59ff
	ld b,h			;5a02   ; B = cuantos
	ld h,08dh		;5a03
	ld a,(05a3ch)		;5a05   ; tipo
	dec a			;5a08
	jr z,fundido_aparece		;5a09   ; 1: apareciendo
	ld a,(05a41h)		;5a0b   ; desapareciendo
	or a			;5a0e
	jr z,fundido_fin		;5a0f   ; llego a 0: fin
	dec a			;5a11   ; - 1
	jr nz,fundido_paso2		;5a12   ; no es 0
	ld (05a43h),a		;5a14   ; 0x5A43 = 0
fundido_paso2:		; el paso
	ld (05a41h),a		;5a17   ; 0x5A41
	ld a,001h		;5a1a
	ld (05a42h),a		;5a1c   ; 0x5A42 = 1: hay que repintar
	ret			;5a1f
fundido_aparece:		; sube hasta 0x0F
	ld a,(05a41h)		;5a20   ; + 1
	inc a			;5a23
	and 00fh		;5a24   ; hasta 0x0F
	jr z,fundido_fin		;5a26   ; da la vuelta: fin
	ld (05a41h),a		;5a28
	ld a,001h		;5a2b
	ld (05a42h),a		;5a2d   ; 0x5A42 = 1
	ret			;5a30
fundido_fin:		; los dibujos sin el bit 6 y se acaba
	res 6,(hl)		;5a31   ; bit 6 a 0
	inc l			;5a33
	djnz fundido_fin		;5a34   ; los B
	xor a			;5a36
	ld (05a3ch),a		;5a37   ; 0x5A3C = 0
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


objetos_vacios:		; 0x8E00 (0x1DF bytes) a 0
	ld hl,08e00h		;5a44   ; 0x8E00
	ld bc,001dfh		;5a47
	jp borra		;5a4a
objetos_quitar:		; la lista de movimiento y los 15 objetos de 0x8E00 fuera (0x6264)
	call movimiento_vacio		;5a4d   ; 0x5A68
	ld ix,08e00h		;5a50   ; 15 objetos
	ld b,00fh		;5a54
objetos_quitar2:		; uno
	ld a,(ix+000h)		;5a56   ; activo?
	and 07fh		;5a59
	push bc			;5a5b
	call nz,objeto_cuadro		;5a5c   ; activo: lo quita
	pop bc			;5a5f
	ld de,00020h		;5a60   ; +0x20
	add ix,de		;5a63   ; el siguiente
	djnz objetos_quitar2		;5a65   ; los B
	ret			;5a67
movimiento_vacio:		; 0x8700 = 0x8702 (la lista vacia); con 0xB580, los objetos tambien
	ld a,(0b580h)		;5a68   ; repintar todo?
	or a			;5a6b
	call nz,objetos_vacios		;5a6c   ; si: los objetos a 0
	ld hl,08702h		;5a6f   ; la lista
	ld (08700h),hl		;5a72   ; 0x8700 = 0x8702
	ret			;5a75
objeto_empieza:		; el objeto de la escena (A = 1): su animacion desde el principio
	ld a,001h		;5a76   ; A = 1
objeto_empieza2:		; busca el objeto A (0x61EB); estado 0x30 salvo los de 1, 7, 0x31
	call anim_n		;5a78   ; 0x61EB
	jp c,anim_fin		;5a7b   ; no esta
	ld a,(ix+000h)		;5a7e   ; +0: el estado
	cp 080h		;5a81
	jr z,objeto_estado30		;5a83   ; 0x80: estado 0x30
	cp 001h		;5a85
	jr z,objeto_empieza3		;5a87   ; 1: se queda
	cp 007h		;5a89
	jr z,objeto_empieza3		;5a8b   ; 7: se queda
	cp 031h		;5a8d
	jr z,objeto_empieza3		;5a8f   ; 0x31: se queda
objeto_estado30:		; 0x30
	ld (ix+000h),030h		;5a91   ; 0x30
objeto_empieza3:		; +0x1D solo el bit 4; +0x0B/+0x0C = el principio de la animacion
	ld a,(ix+01dh)		;5a95   ; +0x1D
	and 010h		;5a98
	ld (ix+01dh),a		;5a9a   ; +0x1D solo el bit 4
	ld (ix+00ch),h		;5a9d   ; por donde va la animacion
	ld (ix+00bh),l		;5aa0   ; +0x0B/+0x0C = HL
	ld a,(ix+013h)		;5aa3   ; +0x13 = 0: el numero del objeto, del registro
	and a			;5aa6
	call z,objeto_numero		;5aa7   ; 0: del registro
	jp animacion		;5aaa   ; y a animar
objeto_numero:		; +0x13 = el byte 0x0B del registro + 1
	ld d,(ix+00ah)		;5aad   ; el registro
	ld e,(ix+009h)		;5ab0
	ld hl,0000bh		;5ab3
	add hl,de			;5ab6   ; HL = el registro + 0x0B
objeto_numero2:		; + 1
	ld a,(hl)			;5ab7   ; +0x13
	inc a			;5ab8
	ld (ix+013h),a		;5ab9   ; +0x13 = byte + 1
	ret			;5abc
escena_ordenes:		; las ordenes 0xE9 del registro de la escena (desde 0x9806) hasta 0xE0
	ld a,(0b5d6h)		;5abd   ; 0xB5D6 bit 0: no
	bit 0,a		;5ac0
	ret nz			;5ac2   ; si: nada
	ld hl,09800h		;5ac3   ; 0x9800 + 0x9806
	ld de,(09806h)		;5ac6
	add hl,de			;5aca   ; HL = 0x9800 + (0x9806)
escena_ordenes2:		; un byte
	ld a,(hl)			;5acb   ; 0xE9: 0x5D55
	cp 0e9h		;5acc
	inc hl			;5ace   ; el siguiente
	call z,anim_6732		;5acf   ; 0xE9: un rectangulo
	cp 0e0h		;5ad2
	jr nz,escena_ordenes2		;5ad4   ; hasta 0xE0
	ret			;5ad6
animacion:		; la animacion del objeto IX: un byte < 0xE0 es un dibujo (con su posicion), 0xE0-0xFF ordenes
	call anim_puntero		;5ad7   ; por donde va
	ld a,(hl)			;5ada
	cp 0e0h		;5adb   ; 0xE0 o mas: orden
	inc hl			;5add
	jp nc,anim_orden		;5ade
animacion_dibujo:		; +7 = el dibujo y su registro (0x5D20)
	ld (ix+007h),a		;5ae1   ; +7
	call anim_e4		;5ae4
	ld a,(ix+000h)		;5ae7   ; +0 = 0x40: solo uno
	cp 040h		;5aea
	jr z,animacion_uno		;5aec
animacion_dibujo2:		; donde pintarlo (0x616E)
	call dibujo_rect		;5aee   ; 0x616E
	ret c			;5af1   ; no cabe: nada
	ld a,(ix+000h)		;5af2   ; estado 7 o 0x31: 7; si no, 1
	cp 007h		;5af5
	jr z,animacion_pos		;5af7   ; 7: a la posicion
	cp 031h		;5af9
	ld a,007h		;5afb
	jr z,animacion_estado		;5afd   ; 0x31: 7
	ld a,001h		;5aff   ; otro: 1
animacion_estado:		; +0
	ld (ix+000h),a		;5b01   ; guarda
animacion_pos:		; el dibujo: desplazamiento (+5/+6), posicion (+3/+4) y, si no es 0xFFFF, otra (+1/+2)
	push de			;5b04
	call lee_palabra		;5b05   ; la palabra
	ex (sp),hl			;5b08
	add hl,de			;5b09   ; + la palabra
	ld (ix+005h),l		;5b0a
	ld (ix+006h),h		;5b0d   ; +5/+6
	pop hl			;5b10
	call lee_dos		;5b11   ; dos palabras
	ld (ix+003h),d		;5b14   ; +3 = D
	ld (ix+004h),e		;5b17   ; +4 = E
	ld a,b			;5b1a
	and c			;5b1b   ; 0xFFFF?
	inc a			;5b1c
	jr z,animacion_pos2		;5b1d
	ld (ix+001h),b		;5b1f
	ld (ix+002h),c		;5b22
animacion_pos2:		; dentro del recuadro (0x5B34); con +0x0D = 0, el siguiente
	call recorta		;5b25   ; 0x5B34
	ld a,(ix+00dh)		;5b28
	or a			;5b2b
	jr z,animacion		;5b2c   ; sin espera: la siguiente orden
	ret			;5b2e
animacion_uno:		; +3 = 1
	ld (ix+003h),001h		;5b2f   ; 1
	ret			;5b33
recorta:		; los objetos 0xB4, 0x90-0xA3 y 0xE0-0xE3 se recortan al recuadro (0x5B5E, 0x5B6A, 0x5B80)
	ld a,(ix+013h)		;5b34   ; 0xB4
	cp 0b4h		;5b37
	jr z,recorta2		;5b39   ; 0xB4: se recorta
	sub 090h		;5b3b   ; 0x90-0xA3
	cp 014h		;5b3d
	jr c,recorta2		;5b3f   ; 0x90-0xA3: se recorta
	sub 050h		;5b41   ; 0xE0-0xE3
	cp 004h		;5b43
	ret nc			;5b45   ; los demas no
recorta2:		; B, C = la posicion
	push hl			;5b46   ; +1/+2
	ld b,(ix+001h)		;5b47
	ld c,(ix+002h)		;5b4a   ; B = X (+1), C = Y (+2)
	call recorta_izq		;5b4d
	call recorta_der		;5b50   ; X por la derecha
	call recorta_arriba		;5b53   ; Y por arriba
	ld (ix+001h),b		;5b56
	ld (ix+002h),c		;5b59   ; recortadas
	pop hl			;5b5c
	ret			;5b5d
recorta_izq:		; x por la izquierda
	ld a,(0b5ach)		;5b5e   ; + desplazamiento
	add a,b			;5b61
	jr z,recorta_izq2		;5b62   ; justo en el borde
	ret c			;5b64   ; dentro: nada
recorta_izq2:		; al borde
	ld a,(0b5ach)		;5b65   ; el borde
	jr recorta_mueve		;5b68
recorta_der:		; x por la derecha
	ld a,(0b5ach)		;5b6a   ; el borde derecho
	neg		;5b6d   ; - desplazamiento
	ld h,a			;5b6f
	ld a,(0b589h)		;5b70   ; + la mitad del ancho del recuadro
	srl a		;5b73
	add a,h			;5b75   ; + ancho / 2: el borde
	ld h,a			;5b76
	ld a,b			;5b77   ; se pasa?
	add a,d			;5b78
	sub h			;5b79   ; X + D - borde
	ret c			;5b7a   ; dentro: nada
recorta_mueve:		; B - A
	neg		;5b7b   ; resta
	add a,b			;5b7d
	ld b,a			;5b7e   ; B = B - lo que sobra
	ret			;5b7f
recorta_arriba:		; y por arriba
	ld a,(0b5adh)		;5b80   ; + desplazamiento
	add a,c			;5b83
	jr z,recorta_arriba2		;5b84   ; justo en el borde
	ret c			;5b86   ; dentro: nada
recorta_arriba2:		; al borde
	ld a,(0b5adh)		;5b87   ; el borde
	neg		;5b8a
	add a,c			;5b8c
	ld c,a			;5b8d   ; C = el borde
	ret			;5b8e
anim_puntero:		; HL = el puntero de la animacion segun +0x15 (0: +0x0B, 1: +0x0E, 2: +0x10)
	ld a,(ix+015h)		;5b8f   ; +0x15
	dec a			;5b92
	jr z,anim_puntero1		;5b93   ; 1: +0x0E
	jp p,anim_puntero2		;5b95   ; 2: +0x10
	ld h,(ix+00ch)		;5b98
	ld l,(ix+00bh)		;5b9b   ; 0: +0x0B
	ret			;5b9e
anim_puntero1:		; +0x0E
	ld h,(ix+00fh)		;5b9f   ; 1
	ld l,(ix+00eh)		;5ba2
	ret			;5ba5
anim_puntero2:		; +0x10
	ld h,(ix+011h)		;5ba6   ; 2
	ld l,(ix+010h)		;5ba9
	ret			;5bac
anim_guarda:		; guarda HL en el puntero que toca
	ld a,(ix+015h)		;5bad   ; +0x15
	dec a			;5bb0
	jr z,anim_guarda1		;5bb1   ; 1
	jp p,anim_guarda2		;5bb3   ; 2
	ld (ix+00ch),h		;5bb6
	ld (ix+00bh),l		;5bb9   ; 0
	ret			;5bbc
anim_guarda1:		; +0x0E
	ld (ix+00fh),h		;5bbd   ; 1
	ld (ix+00eh),l		;5bc0
	ret			;5bc3
anim_guarda2:		; +0x10
	ld (ix+011h),h		;5bc4   ; 2
	ld (ix+010h),l		;5bc7
	ret			;5bca

; ----------------------------------------------------------------------
; ===== ANIMACIONES: ordenes de un byte 0xE0-0xFF =====
; ----------------------------------------------------------------------
anim_orden:		; 0xE0-0xFF por la tabla de 0x5BD8 (vuelve por 0xC26A: CF = 0)
	sub 0e0h		;5bcb   ; 0-0x1F
	cp 020h		;5bcd
	ccf			;5bcf
	ret c			;5bd0   ; menos de 0xE0: CF
	ld bc,0c26ah		;5bd1   ; la vuelta: or a / ret
	push bc			;5bd4
	call salta_tabla_guarda		;5bd5   ; por la tabla de detras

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


anim_f2:		; 0xF2 n: el sonido n de la tabla de 0xD0FD (0xC76E)
	ld a,(hl)			;5c18   ; n * 2
	add a,a			;5c19
	inc hl			;5c1a   ; el parametro siguiente
	push hl			;5c1b
	push ix		;5c1c
	ld hl,0d0fdh		;5c1e   ; 0xD0FD + n * 2
	call suma_hl_a		;5c21   ; HL = la peticion
	call 0c76eh		;5c24   ; -> f04 orden_33_d | el sonido
	jp anim_saca_ix		;5c27
anim_e0:		; 0xE0/0xE5: vuelve de una subanimacion (+0x15); en la principal, se acaba (+0x1D bit 1)
	ld a,(ix+015h)		;5c2a   ; nivel
	or a			;5c2d
	jr z,anim_fin		;5c2e   ; la principal: fin
	dec (ix+015h)		;5c30   ; sube un nivel
	pop bc			;5c33   ; quita la vuelta
	jp animacion		;5c34   ; y sigue
anim_fin:		; +0x1D bit 1: acabada
	set 1,(ix+01dh)		;5c37   ; bit 1
	ret			;5c3b
anim_e1:		; 0xE1 n: entra en la subanimacion n (hasta 2 niveles)
	ld a,(ix+015h)		;5c3c   ; nivel 2: no
	cp 002h		;5c3f
	ld a,(hl)			;5c41
	inc hl			;5c42
	ret nc			;5c43   ; nivel 2: nada
	push af			;5c44
	call anim_guarda		;5c45   ; guarda por donde iba
	pop af			;5c48
	inc (ix+015h)		;5c49   ; un nivel mas
anim_salta:		; la animacion n del registro (0x61EB) y sigue alli
	call anim_n		;5c4c   ; 0x61EB
	ccf			;5c4f   ; CF = 1 si la hay
	ret nc			;5c50   ; no: nada
anim_sigue:		; guarda el puntero y la orden siguiente
	call anim_guarda		;5c51   ; guarda
	pop bc			;5c54   ; quita la vuelta
	jp animacion		;5c55   ; y sigue
anim_e2:		; 0xE2 n: salta a la animacion n
	ld a,(hl)			;5c58   ; n
	inc hl			;5c59
	jr anim_salta		;5c5a
anim_f9:		; 0xF9 d: estado 0x44 y dibujo d
	ld (ix+000h),044h		;5c5c   ; 0x44
	call anim_movimiento		;5c60
	ld a,(hl)			;5c63   ; +7 = d
	ld (ix+007h),a		;5c64
anim_avanza:		; HL + 1 y guarda
	inc hl			;5c67   ; +1
	jp anim_guarda		;5c68
anim_fa:		; 0xFA n a b: el tiroteo de f45 (0xC5CC): 0xB5DA = n, la mira en 0xBA14 = a (Y) y 0xBA15 = b (X)
	push hl			;5c6b
	call 0c5cch		;5c6c   ; -> f04 carga_f45 | f45
	pop hl			;5c6f
	ld a,(hl)			;5c70
	inc hl			;5c71
	call lee_palabra		;5c72   ; DE = a, b
	ld (0ba14h),de		;5c75   ; la mira
	ld (0b5dah),a		;5c79   ; el tiroteo
	dec a			;5c7c
	jr z,anim_sigue		;5c7d   ; 1: sigue
	ld (ix+000h),044h		;5c7f   ; si no: estado 0x44
	jr anim_sigue		;5c83
anim_ec:		; 0xEC n: la orden n de la tabla de 0x5C8A
	ld a,(hl)			;5c85   ; n
	inc hl			;5c86
	call salta_tabla_guarda		;5c87   ; por la tabla de detras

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


anim_ec1:		; 0xEC 1 a b: dibujo al azar entre a y b
	call lee_palabra		;5caa   ; la palabra
	ld a,d			;5cad
	sub e			;5cae
	call azar_mod		;5caf   ; al azar
	add a,e			;5cb2   ; + a
	jp anim_espera		;5cb3   ; como espera
anim_ec2:		; 0xEC 2 x y: posicion (+1/+2)
	call lee_palabra		;5cb6   ; la palabra
	ld (ix+002h),e		;5cb9   ; +2 = la primera (Y)
	ld (ix+001h),d		;5cbc   ; +1 = la segunda (X)
	jr $-110		;5cbf   ; y sigue
anim_ec3:		; 0xEC 3 x y: posicion (+3/+4)
	call lee_palabra		;5cc1   ; la palabra
	ld (ix+004h),e		;5cc4   ; +4
	ld (ix+003h),d		;5cc7   ; +3
anim_nada:		; nada (y la siguiente)
	jp anim_sigue		;5cca   ; sigue
anim_ec7:		; 0xEC 7 n a b: el color n de la paleta = a b (0xCD15)
	ld a,(hl)			;5ccd   ; n, a, b
	inc hl			;5cce
	ld d,(hl)			;5ccf
	inc hl			;5cd0
	ld e,(hl)			;5cd1   ; DE = el color
	inc hl			;5cd2
	push hl			;5cd3
	call 0cd15h		;5cd4   ; -> f04 color_y_vram | la paleta
	jp anim_saca_hl		;5cd7   ; HL otra vez y sigue
anim_eca:		; 0xEC 0x0A n: 0xB5A3 = n
	ld a,(hl)			;5cda   ; 0xB5A3
	inc hl			;5cdb
	ld (0b5a3h),a		;5cdc
	jp anim_sigue		;5cdf   ; sigue
anim_ecd:		; 0xEC 0x0D n: el dibujo siguiente (de 0 a n-1, en vuelta)
	ld b,(hl)			;5ce2   ; n
	inc hl			;5ce3
	ld a,(ix+007h)		;5ce4   ; +7 + 1
	inc a			;5ce7
	cp b			;5ce8
	jr c,anim_ecd2		;5ce9   ; menos de n: vale
	xor a			;5ceb   ; n: vuelta a 0
anim_ecd2:		; el dibujo
	jp animacion_dibujo		;5cec   ; 0x5AE1
anim_ece:		; 0xEC 0x0E: el numero del objeto (+0x13) del registro
	call objeto_numero2		;5cef   ; 0x5AB7
	inc hl			;5cf2
	jp anim_sigue		;5cf3   ; sigue
anim_fb:		; 0xFB a b: estado 0x45, +2 = a, +7 = b
	ld (ix+000h),045h		;5cf6   ; 0x45
	call lee_palabra		;5cfa   ; la palabra
	ld (ix+002h),e		;5cfd
	ld (ix+007h),d		;5d00
	jp anim_sigue		;5d03
anim_e3:		; 0xE3 a b c d: movimiento (+0x16, +0x19, +0x17, +0x18, +0x1A)
	call lee_dos		;5d06   ; dos palabras
	ld (ix+016h),e		;5d09
	ld (ix+01ah),c		;5d0c   ; +0x1A
	ld (ix+019h),d		;5d0f
	ld (ix+017h),b		;5d12   ; +0x17 = pasos...
	ld (ix+018h),b		;5d15   ; ...+0x18 los mismos
	ld a,b			;5d18   ; sin pasos: 0x62D4
	and a			;5d19
	call z,objeto_paso2		;5d1a   ; 0 pasos: 0x62D4
	jp anim_sigue		;5d1d   ; sigue
anim_e4:		; 0xE4 n: la espera del dibujo (+0x0D) = n (o +0x12 en los estados 7 y 0x31)
	ld a,(ix+000h)		;5d20   ; estado 7?
	cp 007h		;5d23
	jr z,anim_e4b		;5d25   ; 7: +0x12
	cp 031h		;5d27
	jr z,anim_e4b		;5d29   ; 0x31: +0x12
	ld a,(hl)			;5d2b   ; n
	inc hl			;5d2c
	jr anim_espera		;5d2d   ; como espera
anim_e4b:		; +0x12
	ld a,(ix+012h)		;5d2f   ; +0x12
anim_espera:		; +0x0D = A
	ld (ix+00dh),a		;5d32   ; +0x0D
	jp anim_guarda		;5d35
anim_e7:		; 0xE7/0xF7: estado 0x41 y un rectangulo (0x67A7)
	ld c,000h		;5d38   ; C = 0
	jr anim_rect		;5d3a
anim_e8:		; 0xE8: lo mismo con C = 1
	ld c,001h		;5d3c   ; C = 1
anim_rect:		; B, BC, DE y 0x67A7
	ld (ix+000h),041h		;5d3e   ; 0x41
	ld b,(hl)			;5d42   ; B = el byte
	push bc			;5d43
	inc hl			;5d44
	call lee_bc_de		;5d45   ; las palabras
	call anim_guarda		;5d48   ; guarda por donde iba
	pop hl			;5d4b
	jp rectangulo_mueve		;5d4c   ; y el rectangulo
anim_e9:		; 0xE9 a b c d e: 0x6732
	call anim_6732		;5d4f   ; 0x5D55
	jp anim_sigue		;5d52
anim_6732:		; BC, DE y A a 0x6732
	call lee_bc_de		;5d55   ; las palabras
	ld a,(hl)			;5d58   ; A = el byte
	inc hl			;5d59
	push hl			;5d5a
	call rectangulo		;5d5b   ; 0x6732
	pop hl			;5d5e
	ret			;5d5f   ; HL detras
anim_ea:		; 0xEA n m: un objeto nuevo (0x6237) con estado 0x40, el registro de este y la animacion m
	push ix		;5d60   ; el padre
	pop de			;5d62   ; DE = el padre
	push ix		;5d63
	push hl			;5d65
	ld a,(hl)			;5d66
	push hl			;5d67
	push de			;5d68
	push af			;5d69
	call objeto_n		;5d6a   ; objeto nuevo
	ld (ix+000h),040h		;5d6d   ; estado 0x40
	pop af			;5d71
	ld (ix+002h),a		;5d72   ; +2 = n
	ld l,a			;5d75
	pop de			;5d76
	ld a,009h		;5d77
	call suma_de_a		;5d79   ; DE = el padre + 9
	ld a,(de)			;5d7c   ; su registro (+9/+0x0A del padre)
	ld (ix+009h),a		;5d7d   ; +9
	inc de			;5d80
	ld a,(de)			;5d81
	ld (ix+00ah),a		;5d82   ; +0x0A
	ld a,l			;5d85   ; +0x13 = n - 0x0F
	add a,0f1h		;5d86
	ld (ix+013h),a		;5d88   ; +0x13 = n - 0x0F
	pop hl			;5d8b
	inc hl			;5d8c
	call anim_hijo		;5d8d   ; su animacion
	pop hl			;5d90
	inc hl			;5d91
	inc hl			;5d92
	pop ix		;5d93   ; IX = el padre
	jp anim_sigue		;5d95   ; sigue
anim_hijo:		; la animacion n del nuevo objeto
	ld a,(hl)			;5d98   ; n
	inc hl			;5d99
	call anim_n		;5d9a   ; la animacion n
	ccf			;5d9d
	ret nc			;5d9e   ; no la hay
	call anim_guarda		;5d9f
	jp animacion		;5da2   ; a animar
anim_ed:		; 0xED n: la orden n de la tabla de 0x5DAA
	ld a,(hl)			;5da5   ; n
	inc hl			;5da6
	call salta_tabla_guarda		;5da7   ; por la tabla de detras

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


anim_ed1b:		; 0xED 0x1B: f45 0x94AF (la mira)
	push hl			;5de6
	call 094afh		;5de7   ; -> f45 mira_dibuja | f45
	jp anim_saca_hl		;5dea   ; HL otra vez y sigue
anim_ed17:		; 0xED 0x17: 0xB5A9 = 0 y 0xB5D9 = 1
	xor a			;5ded   ; 0xB5A9
	ld (0b5a9h),a		;5dee   ; 0xB5A9 = 0
	inc a			;5df1
	jr anim_b5d9		;5df2   ; 0xB5D9 = 1
anim_ed18:		; 0xED 0x18: fuera la mira de f0C, 0x69CB, 0x7EB2, 0x66B7 con 8 y 0xB5A9 = 1
	push hl			;5df4
	xor a			;5df5   ; 0xBA00 = 0
	ld (0ba00h),a		;5df6   ; 0xBA00 = 0
	call mira_repinta		;5df9   ; la mira repintada
	call disparos_acaban		;5dfc   ; los disparos acaban
	ld a,008h		;5dff   ; 0x66B7
	call sprites_color		;5e01   ; color 8 a los sprites
	ld a,001h		;5e04   ; 0xB5A9 = 1
	ld (0b5a9h),a		;5e06   ; 0xB5A9 = 1
	pop hl			;5e09
	xor a			;5e0a
anim_b5d9:		; 0xB5D9 = A
	ld (0b5d9h),a		;5e0b   ; guarda
	jp anim_sigue		;5e0e
anim_ed0:		; 0xED 0/1: estado 0x30 (o 0x31 si era 7)
	ld a,(ix+000h)		;5e11   ; 0x31?
	cp 031h		;5e14
	jr z,anim_estado		;5e16   ; 0x31: se queda
	cp 007h		;5e18
	ld a,030h		;5e1a   ; 0x30
	jr nz,anim_estado		;5e1c   ; no era 7: 0x30
	ld a,031h		;5e1e   ; era 7: 0x31
anim_estado:		; +0 = A
	ld (ix+000h),a		;5e20   ; guarda
	jp anim_sigue		;5e23
anim_ed4:		; 0xED 4: estado 1
	ld (ix+000h),001h		;5e26   ; 1
	jp anim_sigue		;5e2a
anim_ed1a:		; 0xED 0x1A: rectangulo de color 0x88 en X 0xB0 parejas, Y 0, de 0x50 parejas x 0x38 lineas
	push hl			;5e2d
	ld hl,0b000h		;5e2e   ; H = 0xB0: X 0xB0 parejas (0x160 pixeles), L = 0: Y 0
	ld bc,05038h		;5e31   ; NX 0x50 parejas, NY 0x38 lineas
	jr anim_negro2		;5e34   ; de color 0x88
anim_ed13:		; 0xED 0x13: 0x6538
	push hl			;5e36
	call negro_2010		;5e37   ; 0x6538
	jp anim_saca_hl		;5e3a   ; HL otra vez y sigue
anim_ed12:		; 0xED 0x12: 0x652F y fuera
	push hl			;5e3d
	call negro_1010		;5e3e   ; 0x652F
	pop hl			;5e41
anim_ed9:		; 0xED 9: el objeto se quita (0x5E4C) y estado 0
	call objeto_libera		;5e42   ; 0x5E4C
anim_ed2:		; 0xED 2: estado 0
	ld (ix+000h),000h		;5e45   ; 0
	jp anim_sigue		;5e49
objeto_libera:		; devuelve su capa (0xB5D5) y su registro (0xB582)
	ld a,(0b5d5h)		;5e4c   ; la capa
	sub (ix+01eh)		;5e4f   ; - sus dibujos (+0x1E)
	ld (0b5d5h),a		;5e52   ; 0xB5D5 = la capa libre
	ld d,(ix+00ah)		;5e55   ; el registro
	ld e,(ix+009h)		;5e58
	ld (0b582h),de		;5e5b   ; 0xB582 = el sitio libre: su registro
	ret			;5e5f
anim_ed6:		; 0xED 6: estado 7
	ld (ix+000h),007h		;5e60   ; 7
	jp anim_sigue		;5e64
anim_ed3:		; 0xED 3 n: fuera los objetos de numero n (0x5E73)
	ld e,(hl)			;5e67   ; n
	inc hl			;5e68
	push hl			;5e69
	push ix		;5e6a
	ex de,hl			;5e6c
	call objetos_quita_n		;5e6d   ; quita los de numero n
	jp anim_saca_ix		;5e70   ; IX y HL otra vez y sigue
objetos_quita_n:		; los 15 objetos: si es el n (0x625E), estado 0
	ld ix,08e00h		;5e73   ; 15
	ld b,00fh		;5e77
objetos_quita_n2:		; uno
	ld a,(ix+000h)		;5e79   ; activo?
	and 07fh		;5e7c
	jr z,objetos_quita_n3		;5e7e   ; libre: el siguiente
	push bc			;5e80
	call nz,es_objeto		;5e81   ; es de numero n?
	pop bc			;5e84
	jr nz,objetos_quita_n3		;5e85   ; no
	ld (ix+000h),000h		;5e87   ; libre
objetos_quita_n3:		; el siguiente
	ld de,00020h		;5e8b   ; +0x20
	add ix,de		;5e8e
	djnz objetos_quita_n2		;5e90   ; los B
	ret			;5e92
anim_ed8:		; 0xED 8/0x0B: capa 0x80
	call capa_80		;5e93   ; 0x5977
	jp anim_sigue		;5e96
anim_edc:		; 0xED 0x0C: capa 0
	call capa_00		;5e99   ; 0x597D
	jp anim_sigue		;5e9c
anim_ed1d:		; 0xED 0x1D: rectangulo de color 0x88 de 0xA0 parejas x 0x68 lineas en X 8 parejas, Y 8
	push hl			;5e9f
	ld bc,0a068h		;5ea0   ; NX 0xA0 parejas (0x140 pixeles), NY 0x68 lineas...
	ld hl,00808h		;5ea3   ; ...en X 8 parejas, Y 8
	jr anim_negro2		;5ea6   ; de color 0x88
anim_ed1c:		; 0xED 0x1C: toda la pantalla (0xEC lineas)
	ld bc,000ech		;5ea8   ; tamano
	jr anim_negro		;5eab
anim_ed19:		; 0xED 0x19: 0xB0 x 0x78
	ld bc,0b078h		;5ead   ; tamano
anim_negro:		; desde (0, 0)
	push hl			;5eb0   ; origen
	ld hl,00000h		;5eb1
anim_negro2:		; rectangulo de color 0x88
	ld a,088h		;5eb4   ; 0x88
	ld d,000h		;5eb6   ; pagina 0
	call 0cdb7h		;5eb8   ; -> f04 vdp_rellena
	jp anim_saca_hl		;5ebb   ; HL otra vez y sigue
anim_ed7:		; 0xED 7: repinta todo y fuera
	push hl			;5ebe
	push ix		;5ebf
	call repinta_todo2		;5ec1   ; 0x5753
	pop ix		;5ec4
	pop hl			;5ec6
	jp anim_ed9		;5ec7   ; y fuera
anim_ed11:		; 0xED 0x11: 0xDB1E = 1
	ld a,001h		;5eca   ; 1
	jr anim_db1e		;5ecc
anim_ede:		; 0xED 0x0E: 0xDB1E = 0
	xor a			;5ece   ; 0
anim_db1e:		; 0xDB1E
	ld (0db1eh),a		;5ecf   ; guarda
	jp anim_sigue		;5ed2
anim_ed14:		; 0xED 0x14: 0xB5D4 = 1
	ld a,001h		;5ed5   ; 1
	jr anim_b5d4		;5ed7
anim_ed15:		; 0xED 0x15: 0xB5D4 = 0
	xor a			;5ed9   ; 0
anim_b5d4:		; 0xB5D4
	ld (0b5d4h),a		;5eda   ; guarda
	jp anim_sigue		;5edd
anim_ed10:		; 0xED 0x10: +0x1D bit 6 a 0
	res 6,(ix+01dh)		;5ee0   ; bit 6
	jp anim_sigue		;5ee4
anim_edf:		; 0xED 0x0F: +0x1D bit 6 a 1
	set 6,(ix+01dh)		;5ee7   ; bit 6
	jp anim_sigue		;5eeb
anim_eb:		; 0xEB: copia de Y 0x40 a Y 0 (0x598A)
	push hl			;5eee
	call copia_y40_a_y0		;5eef   ; 0x598A
	jp anim_saca_hl		;5ef2   ; HL otra vez y sigue
anim_f0:		; 0xF0: desplazamiento de la pantalla (0xB5AC/0xB5AD)
	ld a,(0b5ach)		;5ef5   ; -x * 4
	neg		;5ef8
	add a,a			;5efa
	add a,a			;5efb
	ld (05f21h),a		;5efc   ; (automodifica el sub de 0x5F20)
	ld a,(0b5adh)		;5eff   ; y la y en el de 0x5F0F
	neg		;5f02
	add a,a			;5f04   ; * 4
	add a,a			;5f05
	ld (05f10h),a		;5f06   ; en el sub de 0x5F0F
	ld a,(ix+002h)		;5f09   ; Y = +2 * 4 + byte - desplazamiento y (0x5F0F) + la fila de la esquina (0xB586) * 4
	add a,a			;5f0c
	add a,a			;5f0d
	add a,(hl)			;5f0e   ; + el byte
	sub 000h		;5f0f
	inc hl			;5f11
	ld e,a			;5f12   ; E = la Y
	ld a,(0b586h)		;5f13
	add a,a			;5f16
	add a,a			;5f17
	add a,e			;5f18
	ld e,a			;5f19
	ld a,(ix+001h)		;5f1a   ; X = +1 * 4 + byte - desplazamiento x (0x5F20)
	add a,a			;5f1d
	add a,a			;5f1e
	add a,(hl)			;5f1f   ; + el byte
	sub 000h		;5f20
	inc hl			;5f22
	call lee_bc		;5f23   ; BC = la palabra
	ld d,a			;5f26   ; D = la X
	ld a,(0b587h)		;5f27   ; + la esquina * 2
	add a,a			;5f2a
	add a,d			;5f2b
	ld d,a			;5f2c   ; + la columna de la esquina (0xB587) * 2
	push hl			;5f2d
	push ix		;5f2e
	push de			;5f30
	push bc			;5f31
	call objeto_hueco		;5f32   ; un objeto nuevo (0x6216) de estado 0x47
	pop bc			;5f35
	pop de			;5f36
	ld (ix+000h),047h		;5f37   ; estado 0x47
	ld (ix+002h),e		;5f3b   ; posicion y +0x19/+0x1A = BC
	ld (ix+001h),d		;5f3e
	ld (ix+019h),c		;5f41
	ld (ix+01ah),b		;5f44
	ld (ix+00dh),008h		;5f47   ; espera 8, tamano 2 x 2
	ld a,002h		;5f4b
	ld (ix+004h),a		;5f4d
	ld (ix+003h),a		;5f50
	call explosion_color		;5f53   ; 0x7EA3
	ld a,001h		;5f56   ; 0xB5AB = 1
	ld (0b5abh),a		;5f58
	jp anim_saca_ix		;5f5b
anim_ed5:		; 0xED 5: repinta, los objetos de estado 1 fuera, capa 0 y 0xB5D5 = 1
	push hl			;5f5e
	push ix		;5f5f
	call repinta_todo2		;5f61   ; repinta
	ld ix,08e00h		;5f64   ; 15 objetos
	ld b,00fh		;5f68
anim_ed5b:		; uno: estado 1 -> 0
	ld a,(ix+000h)		;5f6a   ; estado
	cp 001h		;5f6d
	jr nz,anim_ed5c		;5f6f   ; no es 1: nada
	ld (ix+000h),000h		;5f71   ; 0
anim_ed5c:		; el siguiente
	ld de,00020h		;5f75   ; +0x20
	add ix,de		;5f78
	djnz anim_ed5b		;5f7a   ; los B
	xor a			;5f7c   ; capa 0
	ld (087ebh),a		;5f7d   ; 0x87EB = 0
	inc a			;5f80
	ld (0b5d5h),a		;5f81   ; 0xB5D5 = 1
anim_saca_ix:		; IX de la pila
	pop ix		;5f84   ; IX
anim_saca_hl:		; HL de la pila y la orden siguiente
	pop hl			;5f86   ; HL
	jp anim_sigue		;5f87
anim_f1:		; 0xF1: 0xB5D4 = 0 y repinta todo
	push hl			;5f8a
	xor a			;5f8b   ; 0
	ld (0b5d4h),a		;5f8c
	call repinta_todo		;5f8f   ; repinta todo
	jr anim_saca_hl		;5f92   ; HL otra vez y sigue
anim_ee:		; 0xEE a b c d: estado 0x42 y las cuatro palabras a +1-+7 y +0x18
	ld (ix+000h),042h		;5f94   ; 0x42
	call lee_bc_de		;5f98   ; BC, DE
	ld (ix+001h),c		;5f9b
	ld (ix+002h),b		;5f9e   ; +1/+2 = BC
	ld (ix+003h),e		;5fa1
	ld (ix+004h),d		;5fa4   ; +3/+4 = DE
	call lee_bc_de		;5fa7   ; BC, DE otra vez
	ld (ix+005h),c		;5faa
	ld (ix+006h),b		;5fad   ; +5/+6
	ld (ix+007h),e		;5fb0
	ld (ix+018h),d		;5fb3   ; +7 y +0x18
	jp anim_guarda		;5fb6   ; guarda por donde iba
anim_ef:		; 0xEF n a b m: un objeto nuevo copiado de este (posicion, registro...) con la animacion n y el desplazamiento m
	push ix		;5fb9   ; el padre
	pop de			;5fbb
	push ix		;5fbc
	ld a,(hl)			;5fbe   ; n
	push af			;5fbf
	inc hl			;5fc0
	call lee_bc		;5fc1   ; BC
	ld a,(hl)			;5fc4   ; m
	inc hl			;5fc5
	push hl			;5fc6
	push bc			;5fc7
	push af			;5fc8
	push de			;5fc9
	call objeto_hueco		;5fca   ; un hueco
	pop de			;5fcd
	jr c,anim_ef_no		;5fce   ; no hay: nada
	ld a,(de)			;5fd0   ; estado: 7 o 0x31 se quedan; si no, 0x30
	cp 007h		;5fd1
	jr z,anim_ef2		;5fd3   ; 7: el mismo
	cp 031h		;5fd5
	jr z,anim_ef2		;5fd7   ; 0x31: el mismo
	ld a,030h		;5fd9
anim_ef2:		; copia del padre: estado, posicion, +8, el registro y +0x1E/+0x1F
	ld (ix+000h),a		;5fdb   ; estado
	inc de			;5fde
	ld a,(de)			;5fdf
	ld (ix+001h),a		;5fe0   ; +1
	inc de			;5fe3
	ld a,(de)			;5fe4
	ld (ix+002h),a		;5fe5   ; +2
	ld a,006h		;5fe8   ; +8 a +0x0A
	call suma_de_a		;5fea
	ld a,(de)			;5fed
	ld (ix+008h),a		;5fee   ; +8
	inc de			;5ff1
	ld a,(de)			;5ff2
	ld (ix+009h),a		;5ff3   ; +9
	inc de			;5ff6
	ld a,(de)			;5ff7
	ld (ix+00ah),a		;5ff8   ; +0x0A
	ld a,014h		;5ffb   ; +0x1E, +0x1F
	call suma_de_a		;5ffd
	ld a,(de)			;6000
	ld (ix+01eh),a		;6001   ; +0x1E
	inc de			;6004
	ld a,(de)			;6005
	ld (ix+01fh),a		;6006   ; +0x1F
	pop af			;6009
	call anim_ef_anim		;600a   ; su animacion
	pop bc			;600d
	jp c,anim_ef_no2		;600e   ; no la hay: limpia
	pop hl			;6011
	call objeto_numero2		;6012   ; el numero del objeto
	pop af			;6015
	call anim_ef_pos		;6016   ; la posicion (0x6032)
anim_ef3:		; sigue con el padre
	inc hl			;6019   ; +1
	pop ix		;601a
	jp anim_sigue		;601c   ; sigue
anim_ef_no:		; no habia sitio
	pop af			;601f   ; limpia la pila
	pop bc			;6020
anim_ef_no2:		; limpia
	pop hl			;6021   ; HL
	pop af			;6022   ; (la m)
	jr anim_ef3		;6023
anim_ef_anim:		; la animacion A del objeto nuevo (0x61EB)
	call anim_n		;6025   ; 0x61EB
	ret c			;6028   ; no la hay: CF
	ld (ix+00ch),h		;6029
	ld (ix+00bh),l		;602c   ; +0x0B/+0x0C
	jp animacion		;602f   ; a animar
anim_ef_pos:		; m = 0: la posicion BC; si no, + BC con signo (0x631E)
	and a			;6032   ; 0: tal cual
	jr nz,anim_ef_pos2		;6033   ; m: relativa
	ld (ix+002h),c		;6035   ; +2 (Y) = C
	ld (ix+001h),b		;6038   ; +1 (X) = B
	ret			;603b
anim_ef_pos2:		; relativa
	ld a,c			;603c   ; C a la Y (+2), con signo
	call con_signo		;603d
	add a,(ix+002h)		;6040
	ld (ix+002h),a		;6043
	ld a,b			;6046   ; B a la X (+1), con signo
	call con_signo		;6047
	add a,(ix+001h)		;604a
	ld (ix+001h),a		;604d
	ret			;6050
anim_ff:		; 0xFF a b: +0x12 = el estado del objeto ab (0x6241)
	push ix		;6051
	call lee_palabra		;6053   ; la palabra
	push hl			;6056
	ex de,hl			;6057
	call L_6241		;6058   ; el objeto
	ld (ix+012h),h		;605b   ; +0x12 = su H (el estado)
	pop hl			;605e
	pop ix		;605f
	jp anim_sigue		;6061   ; sigue
anim_f3:		; 0xF3: estado 2 y 0x640B
	ld (ix+000h),002h		;6064   ; 2
	jp anim_f3b		;6068
anim_f4:		; 0xF4 a b: posicion nueva y la de antes a +0x17/+0x18
	ld c,(hl)			;606b   ; a, b
	inc hl			;606c
	ld b,(hl)			;606d
	ld e,(ix+004h)		;606e   ; la de antes
	ld d,(ix+003h)		;6071   ; DE = la de antes (+3/+4)
	ld (ix+004h),c		;6074
	ld (ix+003h),b		;6077   ; +3/+4 = la nueva
	ld (ix+017h),e		;607a
	ld (ix+018h),d		;607d   ; +0x17/+0x18 = la de antes
	inc hl			;6080
anim_f4b:		; 0x6475
	jp dibujos_copia		;6081   ; 0x6475
anim_f6:		; 0xF6 a b c d: fundido de los dibujos del objeto (desde +8) si no hay otro
	call lee_bc_de		;6084   ; BC, DE
	ld a,(05a3ch)		;6087   ; ya hay fundido
	and a			;608a
	jp nz,anim_sigue		;608b   ; si: nada
	push hl			;608e
	ld h,(ix+008h)		;608f   ; los dibujos L-H desde la capa del objeto
	ld a,c			;6092
	add a,h			;6093
	ld l,a			;6094   ; L = capa + a
	ld a,b			;6095
	add a,h			;6096
	ld h,a			;6097   ; H = capa + b
	dec e			;6098   ; bit 0: +0x1D bit 7
	bit 0,e		;6099
	jr z,anim_f6b		;609b   ; bit 0 a 1: nada
	set 7,(ix+01dh)		;609d
anim_f6b:		; el tipo
	bit 1,e		;60a1   ; bit 1
	push af			;60a3
	res 1,e		;60a4
	inc e			;60a6   ; E = tipo (1 o 2)
	call fundido_velocidad		;60a7   ; la velocidad (0x60BB)
	ld a,e			;60aa
	and 003h		;60ab
	ld e,a			;60ad
	call fundido_pon		;60ae   ; el fundido
	pop af			;60b1
	jr z,anim_f6c		;60b2   ; sin el bit 1: sigue
	xor a			;60b4
	ld (05a3ch),a		;60b5   ; con el: se para ya (0x5A3C = 0)
anim_f6c:		; sigue
	jp anim_saca_hl		;60b8   ; HL
fundido_velocidad:		; la palabra de 0x60D1 (por los bits 4-5 de E) en el operando de 0x60CC
	push hl			;60bb   ; bits 4-5
	ld a,e			;60bc
	rra			;60bd
	rra			;60be
	rra			;60bf
	rra			;60c0
	and 003h		;60c1   ; 0-3
	ld hl,060d1h		;60c3
	call tabla_palabra		;60c6   ; HL = la rutina
	ld (060cdh),hl		;60c9   ; automodifica la llamada de 0x60CC
	call fundido_2		;60cc   ; (fundido_0, _1 o _2, segun la tabla)
	pop hl			;60cf
	ret			;60d0

; ----------------------------------------------------------------------
; DATOS fundido_tipos: 3 rutinas para el fundido: 0x59B8, 0x59AC, 0x59B2 (6
;   bytes)
;   0x60d1..0x60d7  (6 bytes)
DATA_fundido_tipos:
	defw 059b8h,059ach,059b2h	; 60d1  -> fundido_0 fundido_2 fundido_1

; ======================================================================
; CODIGO 0x60d7..0x6a0e  (2359 bytes)
; ======================================================================


anim_fc:		; 0xFC n: +0x1D bit 4 (blanco) = n
	ld a,(hl)			;60d7   ; n
	inc hl			;60d8
	and a			;60d9
	jr z,anim_fc0		;60da   ; 0: sin el bit
	set 4,(ix+01dh)		;60dc
	jp anim_sigue		;60e0   ; sigue
anim_fc0:		; bit 4 a 0
	res 4,(ix+01dh)		;60e3   ; 0
	jp anim_sigue		;60e7
anim_ecb:		; 0xEC 0x0B n: cuenta atras 0xB5A3; al acabar (con 0xB5A8) salta n bytes
	push hl			;60ea
	ld hl,0b5a3h		;60eb   ; 0xB5A3
	dec (hl)			;60ee
	pop hl			;60ef
	jr nz,anim_ecb4		;60f0   ; aun no
	ld a,(0b5a8h)		;60f2   ; 0xB5A8
	and a			;60f5
	jr z,anim_ecb2		;60f6   ; 0: sin salto
	set 3,(ix+01dh)		;60f8
anim_ecb2:		; el salto
	ld a,(hl)			;60fc   ; n
	inc hl			;60fd
	bit 3,(ix+01dh)		;60fe
	call nz,anim_ecb3		;6102   ; bit 3: salta n
	res 3,(ix+01dh)		;6105
	jp anim_sigue		;6109   ; sigue
anim_ecb3:		; salta y 0xB5A8 = 1
	call suma_hl_a		;610c   ; HL + n
	ld a,001h		;610f
	ld (0b5a8h),a		;6111   ; 0xB5A8 = 1
	ret			;6114
anim_ecb4:		; aun no: sigue
	res 3,(ix+01dh)		;6115   ; bit 3
	xor a			;6119
	ld (0b5a8h),a		;611a   ; 0xB5A8 = 0
	inc hl			;611d
	jp anim_sigue		;611e   ; sigue
anim_f8:		; 0xF8 a b: el objeto b con el estado a (0x61A4) y 0x6326
	ld a,(hl)			;6121   ; a
	inc hl			;6122
anim_f8b:		; b
	ld e,(hl)			;6123   ; b
	inc hl			;6124
	push hl			;6125
	push ix		;6126
	ex de,hl			;6128
	call objeto_busca		;6129   ; 0x61A4
	call objetos_pedidos		;612c
	jp anim_saca_ix		;612f   ; IX y HL otra vez y sigue
anim_fe:		; 0xFE a b c: un dibujo al azar entre b y b+a-1, distinto del de ahora, con espera c
	call lee_palabra		;6132   ; la palabra
	call azar_r		;6135   ; al azar
anim_fe2:		; modulo
	sub d			;6138   ; resta
	jr nc,anim_fe2		;6139   ; hasta pasarse
	neg		;613b   ; el resto
	dec a			;613d
	add a,e			;613e
	cp (ix+007h)		;613f   ; el mismo de antes: el siguiente
	jr nz,anim_fe3		;6142   ; distinto: vale
	inc a			;6144
	cp d			;6145
	jr c,anim_fe3		;6146   ; menos de D: vale
	xor a			;6148   ; vuelta a 0
anim_fe3:		; +7 y la espera
	ld (ix+007h),a		;6149   ; +7
	ld a,(hl)			;614c
	ld (ix+00dh),a		;614d   ; +0x0D = la espera
	inc hl			;6150
	call anim_guarda		;6151   ; guarda por donde iba
	jp animacion_dibujo2		;6154   ; y a pintarlo
anim_movimiento:		; +0x16 = E, +0x17/+0x18 = el byte, +0x0D = E * byte
	ld e,(hl)			;6157   ; +0x16
	ld (ix+016h),e		;6158
	inc hl			;615b
	ld a,(hl)			;615c
	ld (ix+017h),a		;615d
	ld (ix+018h),a		;6160   ; +0x18 lo mismo
	push hl			;6163
	ld h,a			;6164
	call multiplica		;6165   ; E * byte
	ld (ix+00dh),l		;6168   ; +0x0D = E * byte
	pop hl			;616b
	inc hl			;616c
	ret			;616d
dibujo_rect:		; HL = donde pintar el dibujo +7 del registro (tabla de 6 bytes por dibujo desde +2/+4); CF si no cabe
	ld l,(ix+007h)		;616e   ; el dibujo
dibujo_rect2:		; dibujo L
	ld h,000h		;6171   ; * 6
	add hl,hl			;6173
	ld b,h			;6174
	ld c,l			;6175
	add hl,hl			;6176
	add hl,bc			;6177   ; HL = dibujo * 6
	ld d,(ix+00ah)		;6178   ; el registro
	ld e,(ix+009h)		;617b   ; DE = el registro
	push de			;617e
	push hl			;617f
	ex de,hl			;6180
	ld de,00002h		;6181   ; +2: ancho
	add hl,de			;6184
	ld c,(hl)			;6185
	inc hl			;6186
	ld b,(hl)			;6187   ; BC = la palabra +2
	push bc			;6188
	inc hl			;6189   ; +5: la palabra siguiente
	inc hl			;618a
	inc hl			;618b
	ld a,(hl)			;618c
	inc hl			;618d
	ld h,(hl)			;618e
	ld l,a			;618f
	or a			;6190
	sbc hl,bc		;6191   ; HL = (+5) - (+2)
	ex de,hl			;6193
	pop hl			;6194
	ex (sp),hl			;6195
	ex de,hl			;6196
	dec hl			;6197
	or a			;6198
	sbc hl,de		;6199
	pop hl			;619b
	jp c,sale_uno		;619c   ; no cabe: vuelve dos niveles
	add hl,de			;619f
	pop de			;61a0
	add hl,de			;61a1
	or a			;61a2
	ret			;61a3   ; CF = 0
objeto_busca:		; busca los objetos de numero DE y les pone el estado A' (0x25 = preguntar); CF si no hay
	ex af,af'			;61a4   ; A'
	ld ix,08e00h		;61a5   ; 15
	ld b,00fh		;61a9
objeto_busca2:		; uno
	ld a,(ix+000h)		;61ab   ; activo?
	and 07fh		;61ae
	push bc			;61b0
	call nz,objeto_estado		;61b1   ; activo: es el?
	pop bc			;61b4
	bit 2,(ix+01dh)		;61b5   ; +0x1D bit 2: encontrado
	jr nz,objeto_busca3		;61b9   ; encontrado
	ld de,00020h		;61bb
	add ix,de		;61be   ; el siguiente
	djnz objeto_busca2		;61c0   ; los B
	scf			;61c2   ; no esta: CF
objeto_busca3:		; bit 2 a 0
	res 2,(ix+01dh)		;61c3   ; bit 2
	ret			;61c7
objeto_estado:		; si es el (0x625E): +0x14 = A' (o, con 0x25, si esta acabado)
	call es_objeto		;61c8   ; 0x625E
	ret nz			;61cb   ; no es el: nada
	ex af,af'			;61cc
	cp 025h		;61cd   ; 0x25: pregunta
	jr z,objeto_pregunta		;61cf   ; 0x25: pregunta
	ld (ix+014h),a		;61d1   ; +0x14
	res 1,(ix+01dh)		;61d4   ; sin el bit 1: no acabado
	ex af,af'			;61d8
	ret			;61d9
objeto_pregunta:		; encontrado: CF si esta acabado (+0x1D bit 1)
	set 2,(ix+01dh)		;61da   ; bit 2
	ld a,(ix+01dh)		;61de
	bit 1,a		;61e1
	jr nz,objeto_pregunta2		;61e3   ; acabado: CF
	ex af,af'			;61e5
	or a			;61e6
	ret			;61e7   ; no acabado: CF = 0
objeto_pregunta2:		; CF
	ex af,af'			;61e8   ; acabado
	scf			;61e9
	ret			;61ea
anim_n:		; HL = la animacion A del registro del objeto (lista desde la palabra +6); CF si no esta
	push af			;61eb   ; el registro
	ld d,(ix+00ah)		;61ec
	ld e,(ix+009h)		;61ef
	ld hl,00006h		;61f2   ; +6: donde empiezan las animaciones
	add hl,de			;61f5
	ld a,(hl)			;61f6
	inc hl			;61f7
	ld h,(hl)			;61f8
	ld l,a			;61f9
	add hl,de			;61fa   ; HL = el registro + (+6)
	pop af			;61fb
anim_n2:		; busca la A
	call anim_salta_fin		;61fc   ; 0x6205
	ret c			;61ff
	cp (hl)			;6200   ; su numero
	inc hl			;6201
	jr nz,anim_n2		;6202
	ret			;6204
anim_salta_fin:		; salta hasta 0xE0 (fin de una) o 0xE5 (fin de la lista: CF)
	ex af,af'			;6205   ; guarda A
anim_salta_fin2:		; un byte
	ld a,(hl)			;6206   ; 0xE5: fin
	inc hl			;6207
	cp 0e5h		;6208
	jr z,anim_no		;620a
	cp 0e0h		;620c   ; 0xE0
	jr nz,anim_salta_fin2		;620e
	ex af,af'			;6210
	or a			;6211
	ret			;6212
anim_no:		; CF
	ex af,af'			;6213   ; CF
	scf			;6214
	ret			;6215
objeto_hueco:		; IX = un objeto libre de los 15 de 0x8E00 (a 0); CF si no hay
	ld hl,08e00h		;6216   ; 15
	ld b,00fh		;6219
objeto_hueco2:		; uno
	ld a,(hl)			;621b   ; libre?
	or a			;621c
	jr z,objeto_hueco3		;621d
	ld de,00020h		;621f
	add hl,de			;6222
	djnz objeto_hueco2		;6223
	scf			;6225
	ret			;6226
objeto_reusa:		; IX a 0
	push ix		;6227   ; HL = IX
	pop hl			;6229
	jr objeto_borra		;622a
objeto_hueco3:		; este
	push hl			;622c   ; IX
	pop ix		;622d
objeto_borra:		; 0x1F bytes a 0
	ld bc,0001fh		;622f   ; 0x1F
	call borra		;6232
	or a			;6235
	ret			;6236
objeto_n:		; el objeto numero A + 0xF0 (0x6241): ese o uno libre
	add a,0f0h		;6237   ; + 0xF0
	ld l,a			;6239
	call L_6241		;623a
	jr z,objeto_reusa		;623d
	jr objeto_hueco		;623f
L_6241:
	ld ix,08e00h		;6241   ; 15
	ld b,00fh		;6245
objeto_n2:		; uno
	ld a,(ix+000h)		;6247   ; activo?
	and 07fh		;624a
	jr z,objeto_n3		;624c
	push bc			;624e
	call nz,es_objeto		;624f
	pop bc			;6252
	ret z			;6253
objeto_n3:		; el siguiente
	ld de,00020h		;6254   ; +0x20
	add ix,de		;6257
	djnz objeto_n2		;6259
	or 0ffh		;625b   ; NZ: no esta
	ret			;625d
es_objeto:		; Z si su numero (+0x13) es L + 1
	ld a,l			;625e   ; L + 1
	inc a			;625f
	cp (ix+013h)		;6260
	ret			;6263
objeto_cuadro:		; cada cuadro, segun el estado: pega sus dibujos (0x6358), mueve (0x62BC), fundido y estado pedido (0x6342)
	ld a,(ix+000h)		;6264   ; 0x47: nada
	cp 047h		;6267
	ret z			;6269
	cp 041h		;626a   ; 0x41: rectangulo
	jr z,objeto_41		;626c
	cp 042h		;626e   ; 0x42
	jp z,objeto_42		;6270
	cp 040h		;6273   ; 0x40: nada
	ret z			;6275
objeto_cuadro2:		; lo normal
	call objeto_al_mapa		;6276   ; al mapa
	call objeto_mueve		;6279   ; moverse
	call objeto_fundido		;627c   ; fundido
	jp objeto_pedido2		;627f
objeto_fundido:		; +0x1D bit 7: al acabar el fundido, estado 0x30
	bit 7,(ix+01dh)		;6282   ; bit 7?
	ret z			;6286
	ld a,(05a43h)		;6287   ; 0x5A43
	and a			;628a
	ret nz			;628b
	res 7,(ix+01dh)		;628c
	ld (ix+000h),030h		;6290
	ret			;6294
objeto_anima:		; la animacion y el estado pedido
	call animacion		;6295   ; animacion
	jp objeto_pedido2		;6298
objeto_41:		; el rectangulo (0x67ED); al acabar, estado 0x30
	call rectangulo_paso		;629b   ; 0x67ED
	ret nc			;629e
objeto_30:		; estado 0x30 y la animacion
	ld (ix+000h),030h		;629f   ; 0x30
	jr objeto_anima		;62a3
objeto_45:		; la rejilla del cargador (0xD014) con +2 y +7
	ld a,(ix+002h)		;62a5   ; +2, +7
	ld b,(ix+007h)		;62a8
	jp 0d014h		;62ab   ; -> f04 rejilla
objeto_42:		; con 0xB5D4: la transicion del cargador (0xC573); al acabar, 0xDB1E = 0 y estado 0x30
	ld a,(0b5d4h)		;62ae   ; 0xB5D4
	and a			;62b1
	ret z			;62b2
	call 0c573h		;62b3   ; -> f04 transicion_pasos | 0xC573
	xor a			;62b6
	ld (0db1eh),a		;62b7
	jr objeto_30		;62ba
objeto_mueve:		; pasos (+0x16) y la espera del dibujo (+0x0D); a 0, el dibujo siguiente
	ld a,(ix+016h)		;62bc   ; pasos
	or a			;62bf
	call nz,objeto_paso		;62c0
	ld a,(ix+00dh)		;62c3   ; la espera
	or a			;62c6
	ret z			;62c7
	dec a			;62c8
	ld (ix+00dh),a		;62c9
	ret nz			;62cc
	jp animacion		;62cd
objeto_paso:		; cada +0x17 cuadros un paso
	dec (ix+018h)		;62d0   ; +0x18: cuenta
	ret nz			;62d3
objeto_paso2:		; un paso menos: segun el estado
	dec (ix+016h)		;62d4   ; +0x16
	ld a,(ix+000h)		;62d7   ; 2: desplazamiento de los dibujos
	cp 002h		;62da
	jr z,objeto_paso_dibujo		;62dc
	cp 044h		;62de   ; 0x44: la mira (0x9400)
	jr z,objeto_paso_mira		;62e0
	ld a,(ix+01ah)		;62e2   ; si no, la casilla + (+0x1A, +0x19) con signo
	call con_signo		;62e5
	add a,(ix+001h)		;62e8
	ld (ix+001h),a		;62eb
	ld a,(ix+019h)		;62ee
	call con_signo		;62f1
	add a,(ix+002h)		;62f4
	ld (ix+002h),a		;62f7
	jr objeto_paso3		;62fa
objeto_paso_dibujo:		; estado 2: +5/+6 += +3
	ld e,(ix+005h)		;62fc   ; los dibujos
	ld d,(ix+006h)		;62ff
	ld a,(ix+003h)		;6302
	call suma_de_a		;6305
	ld (ix+005h),e		;6308
	ld (ix+006h),d		;630b
objeto_paso3:		; la cuenta otra vez
	ld a,(ix+017h)		;630e   ; +0x17
	ld (ix+018h),a		;6311
	ret			;6314
objeto_paso_mira:		; estado 0x44: f45 con +7 - 1
	ld a,(ix+007h)		;6315   ; +7 - 1
	dec a			;6318
	call 09400h		;6319   ; -> f45 f45_mira_mueve
	jr objeto_paso3		;631c
con_signo:		; A de 4 bits con signo (bit 3) a 8 bits
	bit 3,a		;631e   ; bit 3
	ret z			;6320
	and 007h		;6321
	neg		;6323
	ret			;6325
objetos_pedidos:		; el estado pedido de los objetos de numero L
	ld ix,08e00h		;6326   ; 15
	ld b,00fh		;632a
objetos_pedidos2:		; uno
	push bc			;632c
	ld a,(ix+000h)		;632d   ; activo?
	and 07fh		;6330
	call nz,objeto_pedido		;6332
	ld de,00020h		;6335
	add ix,de		;6338
	pop bc			;633a
	djnz objetos_pedidos2		;633b
	ret			;633d
objeto_pedido:		; si es el
	call es_objeto		;633e   ; 0x625E
	ret nz			;6341
objeto_pedido2:		; si tiene estado pedido (+0x14), su animacion desde el principio
	bit 6,(ix+01dh)		;6342   ; bit 6: no
	ret nz			;6346
	ld a,(ix+014h)		;6347   ; +0x14
	and a			;634a
	ret z			;634b
	ld (ix+015h),000h		;634c   ; nivel 0
	call objeto_empieza2		;6350
	ld (ix+014h),000h		;6353
	ret			;6357
objeto_al_mapa:		; los dibujos del objeto al mapa de casillas (0x63EE), con su capa
	ld a,(ix+000h)		;6358   ; 0x40: 0x66D8
	cp 040h		;635b
	jp z,objeto_color		;635d
	cp 045h		;6360   ; 0x45: 0x62A5
	jp z,objeto_45		;6362
	sub 001h		;6365   ; solo 1-7
	cp 007h		;6367
	ret nc			;6369
	ld d,(ix+001h)		;636a   ; la casilla en el mapa
	ld e,(ix+002h)		;636d
	call casilla_mapa		;6370
	ld d,(ix+006h)		;6373   ; los dibujos, el tamano y la capa (D')
	ld e,(ix+005h)		;6376
	ld b,(ix+003h)		;6379
	ld c,(ix+004h)		;637c
	exx			;637f
	ld d,(ix+008h)		;6380
	exx			;6383
	jp al_mapa		;6384
al_mapa:		; B x C dibujos de DE al mapa HL (filas de 0x20)
	ld a,b			;6387   ; vacio
	or c			;6388
	ret z			;6389
al_mapa_fila:		; una fila (sin pasar de 0x8400)
	bit 2,h		;638a   ; fuera
	ret nz			;638c
	push bc			;638d
	push hl			;638e
al_mapa_casilla:		; un dibujo: 0 no se pone; si la casilla esta libre, el dibujo + capa
	ld a,(de)			;638f   ; 0: transparente entero
	or a			;6390
	jr z,al_mapa_sig		;6391
	ld a,(hl)			;6393   ; ocupada?
	or a			;6394
	jr nz,al_mapa_encima		;6395
al_mapa_pon:		; dibujo + capa
	ld a,(de)			;6397   ; + D'
	exx			;6398
	add a,d			;6399
	exx			;639a
al_mapa_pon2:		; (HL)
	ld (hl),a			;639b   ; guarda
al_mapa_sig:		; la siguiente
	inc de			;639c   ; +1
	inc hl			;639d
	djnz al_mapa_casilla		;639e
	pop hl			;63a0
	ld bc,00020h		;63a1   ; la fila siguiente
	add hl,bc			;63a4
	bit 2,h		;63a5
	jp nz,sale_uno		;63a7
	pop bc			;63aa
	dec c			;63ab
	jr nz,al_mapa_fila		;63ac
	ret			;63ae
al_mapa_encima:		; ocupada: si lo de debajo es opaco (marca bit 7), se tapa; si no, 0xFF y los dos a la lista de 0x8700
	push hl			;63af   ; lo de debajo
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
	bit 7,(hl)		;63bb   ; opaco
	pop hl			;63bd
	jr nz,al_mapa_pon		;63be
	cp 0ffh		;63c0   ; 0xFF ya
	jr z,al_mapa_encima2		;63c2
	call lista_8700		;63c4   ; lo de debajo a la lista
al_mapa_encima2:		; el nuevo a la lista
	ld a,(de)			;63c7   ; + capa
	exx			;63c8
	add a,d			;63c9
	exx			;63ca
	call lista_8700		;63cb
	jr z,al_mapa_pon		;63ce
	ld a,0ffh		;63d0   ; 0xFF
	jr al_mapa_pon2		;63d2
lista_8700:		; apunta (casilla, dibujo) en la lista de 0x8700
	push de			;63d4   ; guarda
	push hl			;63d5
	ex de,hl			;63d6
	push de			;63d7
	ld hl,(08700h)		;63d8
	ld d,a			;63db
	ld a,l			;63dc   ; llena?
	dec a			;63dd
	ld a,d			;63de
	pop de			;63df
	jr z,lista_8700b		;63e0
	ld (hl),d			;63e2
	inc hl			;63e3
	ld (hl),e			;63e4
	inc hl			;63e5
	ld (hl),a			;63e6
	inc hl			;63e7
	ld (08700h),hl		;63e8
lista_8700b:		; vuelve
	pop hl			;63eb   ; guarda
	pop de			;63ec
	ret			;63ed
casilla_mapa:		; HL = la direccion de la casilla (E, D) en el mapa 0x8000 o 0x8800 (0x87E0)
	ld a,e			;63ee   ; (y + 8) * 0x20
	add a,008h		;63ef
	ld l,a			;63f1
	ld h,000h		;63f2
	ld b,h			;63f4
	add hl,hl			;63f5
	add hl,hl			;63f6
	add hl,hl			;63f7
	add hl,hl			;63f8
	add hl,hl			;63f9
	ld a,d			;63fa   ; + x + 8
	add a,008h		;63fb
	ld c,a			;63fd
	add hl,bc			;63fe
	ld bc,07ff8h		;63ff   ; - 0x8008 + 0x8000
	add hl,bc			;6402
	ld a,(087e0h)		;6403   ; el mapa que toca
	rrca			;6406
	ret c			;6407
	set 3,h		;6408
	ret			;640a
anim_f3b:		; movimiento con tamano y dibujos que se copian a lo libre (0xB582)
	call anim_movimiento		;640b   ; 0x6157
	push hl			;640e
	ld l,(hl)			;640f
	call dibujo_rect2		;6410   ; el rectangulo del dibujo
	jp c,sale_uno		;6413
	call suma_lee_bc		;6416   ; 0x646C
	ld a,(hl)			;6419   ; la casilla
	ld (ix+002h),a		;641a
	inc hl			;641d
	ld a,(hl)			;641e
	ld (ix+001h),a		;641f
	ld l,(ix+019h)		;6422   ; +0x19/+0x12: donde estan los dibujos
	ld h,(ix+012h)		;6425
	ld a,l			;6428
	or h			;6429
	jr nz,anim_f3c		;642a
	ld hl,(0b582h)		;642c
	ld (ix+019h),l		;642f
	ld (ix+012h),h		;6432
anim_f3c:		; +5/+6
	ld (ix+005h),l		;6435   ; guarda
	ld (ix+006h),h		;6438
	call copia_dibujos		;643b   ; los dibujos a lo libre
	pop hl			;643e
	inc hl			;643f
	push hl			;6440
	push de			;6441
	ld l,(hl)			;6442
	call dibujo_rect2		;6443
	jp c,sale_dos		;6446
	call suma_lee_bc		;6449   ; el segundo
	pop hl			;644c
	call copia_dibujos		;644d
	ld (0b582h),de		;6450   ; lo libre avanza
	pop hl			;6454
	inc hl			;6455   ; tamano
	ld a,(hl)			;6456
	ld (ix+004h),a		;6457
	inc hl			;645a
	ld a,(hl)			;645b
	ld (ix+003h),a		;645c
	jp anim_avanza		;645f
copia_dibujos:		; B filas de C bytes
	ex de,hl			;6462   ; DE <-> HL
copia_dibujos2:		; una fila
	push bc			;6463   ; C bytes
	ld b,000h		;6464
	ldir		;6466
	pop bc			;6468
	djnz copia_dibujos2		;6469
	ret			;646b
suma_lee_bc:		; BC, DE += BC, y BC otra vez
	call lee_bc		;646c   ; BC
	ex de,hl			;646f
	add hl,bc			;6470
	ex de,hl			;6471
	jp lee_bc		;6472
dibujos_copia:		; la palabra (x, y en el dibujo) y la espera: copia un trozo del dibujo a lo libre
	call lee_palabra		;6475   ; la palabra
	ld (0d200h),de		;6478
	ld a,(hl)			;647c   ; la espera
	ld (ix+00dh),a		;647d
	push hl			;6480
	call dibujo_rect		;6481   ; el rectangulo
	jp c,sale_uno		;6484
	ld c,(hl)			;6487
	inc hl			;6488
	ld b,(hl)			;6489
	ex de,hl			;648a
	add hl,bc			;648b
	push hl			;648c
	ld a,(0d200h)		;648d   ; fila * ancho + columna
	ld e,a			;6490
	ld h,(ix+018h)		;6491
	call multiplica		;6494
	ld a,(0d201h)		;6497
	call suma_hl_a		;649a
	pop de			;649d
	add hl,de			;649e
	ld b,(ix+004h)		;649f   ; tamano
	ld c,(ix+003h)		;64a2
	ld e,(ix+019h)		;64a5   ; donde
	ld d,(ix+012h)		;64a8
	xor a			;64ab
	ld (0d202h),a		;64ac
	ld a,d			;64af
	or e			;64b0
	jr nz,dibujos_copia2		;64b1
	ld de,(0b582h)		;64b3   ; lo libre
	ld (ix+019h),e		;64b7
	ld (ix+012h),d		;64ba
	ld a,001h		;64bd
	ld (0d202h),a		;64bf
dibujos_copia2:		; +5/+6
	ld (ix+005h),e		;64c2   ; guarda
	ld (ix+006h),d		;64c5
dibujos_copia3:		; una fila
	push bc			;64c8
	ld b,000h		;64c9   ; C bytes
	push hl			;64cb
	ldir		;64cc
	pop hl			;64ce
	ld a,(ix+018h)		;64cf   ; + ancho
	call suma_hl_a		;64d2
	pop bc			;64d5
	djnz dibujos_copia3		;64d6
	ld a,(0d202h)		;64d8   ; lo libre avanza
	and a			;64db
	jr z,dibujos_copia4		;64dc
	ld (0b582h),de		;64de
dibujos_copia4:		; sigue
	pop hl			;64e2
	ld a,(ix+00dh)		;64e3   ; espera
	and a			;64e6
	jp nz,anim_avanza		;64e7
	inc hl			;64ea
	jp anim_sigue		;64eb
anim_ec0:		; 0xEC 0 n ...: una de n palabras al azar y 0xF8
	call azar_lista		;64ee   ; 0x64FA
	jp anim_f8b		;64f1
anim_ec5:		; 0xEC 5 n ...: una de n animaciones al azar
	call azar_lista		;64f4   ; 0x64FA
	jp anim_salta		;64f7
azar_lista:		; A = un byte al azar de los n de la lista, distinto del de antes (+0x12)
	ld a,(hl)			;64fa   ; n
	inc hl			;64fb
	ld e,l			;64fc
	ld d,h			;64fd
	push af			;64fe
	call suma_de_a		;64ff
	pop af			;6502
	ld (azar_lista2+1),a		;6503   ; automodifica el cp de 0x6512
	call azar_mod		;6506   ; al azar
	ld (0651fh),a		;6509
	cp (ix+012h)		;650c   ; el de antes: el siguiente
	jr nz,azar_lista2		;650f
	inc a			;6511
azar_lista2:		; dentro de n
	cp 000h		;6512   ; (automodificado) n
	jp m,azar_lista3		;6514
	xor a			;6517
azar_lista3:		; +0x12 y el byte
	ld (ix+012h),a		;6518   ; guarda
	ld (0651fh),a		;651b
	ld a,000h		;651e   ; (automodificado) indice
	call suma_hl_a		;6520
	ld a,(hl)			;6523
	ex de,hl			;6524
	ret			;6525
negro_b000:		; rectangulo negro en 0xB000 de 0x50 x 0x38
	push hl			;6526
	ld hl,0b000h		;6527   ; posicion
	ld bc,05038h		;652a
	jr negro		;652d
negro_1010:		; en (0x10, 0x10) de 0x58 x 0x88
	push hl			;652f
	ld hl,01010h		;6530   ; posicion
	ld bc,08858h		;6533
	jr negro		;6536
negro_2010:		; en (0x10, 0x20) de 0x50 x 0x70
	push hl			;6538
	ld hl,02010h		;6539   ; posicion
	ld bc,07050h		;653c
negro:		; color 0x88
	ld a,088h		;653f   ; 0x88
	ld d,000h		;6541
	call 0cdb7h		;6543   ; -> f04 vdp_rellena
	pop hl			;6546
	ret			;6547
anim_ec8:		; 0xEC 8 x y w h x2 y2: copia un rectangulo de la pantalla
	call lee_palabra		;6548   ; origen
	sla e		;654b
	sla e		;654d
	sla e		;654f
	sla d		;6551
	sla d		;6553
	ld a,(hl)			;6555   ; tamano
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
	call lee_palabra		;6562   ; destino (en el ld de 0x6578)
	ld (06579h),hl		;6565
	sla e		;6568
	sla e		;656a
	sla e		;656c
	sla d		;656e
	sla d		;6570
	pop bc			;6572
	pop hl			;6573
	xor a			;6574
	call 0cdf6h		;6575   ; -> f04 vdp_copia | copia
	ld hl,00000h		;6578
	jp anim_sigue		;657b
anim_ecf:		; 0xEC 0x0F: copia de (0,0) con la operacion 1
	call lee_dos		;657e   ; BC, DE
	push hl			;6581
	ld hl,00000h		;6582
	ld a,001h		;6585
	call 0cdf6h		;6587   ; -> f04 vdp_copia
	pop hl			;658a
	jp anim_sigue		;658b
objeto_d_fuera:		; el objeto 0x0D fuera y los mapas vacios
	ld l,00dh		;658e   ; numero 0x0D
	call L_6241		;6590
	call objeto_libera		;6593
	jp mapas_vacios		;6596
sprites_pinta:		; lee la tabla de sprites de la VRAM (0xF800), pinta en ella (0x65B1) y la devuelve
	push af			;6599   ; 0x65C1
	push bc			;659a
	push de			;659b
	call sprites_lee		;659c
	pop de			;659f
	pop bc			;65a0
	pop af			;65a1
sprites_pinta2:		; pinta y devuelve
	call sprites_rect		;65a2   ; 0x65B1
sprites_a_vram:		; 0x400 de 0xD200 a la VRAM 0xF800
	ld de,07c00h		;65a5   ; 0x7C00 * 2
	ld hl,0d200h		;65a8
	ld bc,00400h		;65ab
	jp 0cc3ch		;65ae   ; -> f04 ram_a_vram
sprites_rect:		; B lineas de patrones (0x65D6)
	call sprites_modo		;65b1   ; 0x6611, 0x661E
	call sprites_linea_prepara		;65b4
sprites_rect2:		; una
	push bc			;65b7   ; 0x65D6
	push de			;65b8
	call sprites_linea		;65b9
	pop de			;65bc
	pop bc			;65bd
	djnz sprites_rect2		;65be
	ret			;65c0
sprites_lee:		; 0x400 de la VRAM 0xF800 a 0xD200
	ld hl,07c00h		;65c1   ; VRAM
	ld de,0d200h		;65c4
	ld bc,00400h		;65c7
	jp 0cc1eh		;65ca   ; -> f04 vram_a_ram
sprites_borra:		; 0xD200 (0x400) a 0
	ld hl,0d200h		;65cd   ; 0xD200
	ld bc,003ffh		;65d0
	jp borra		;65d3
sprites_linea:		; una linea: cada 16 bytes cambia de bloque (0xF0 mas)
	push hl			;65d6
	call sprites_bits		;65d7   ; 0x65E9
	pop hl			;65da
	inc hl			;65db
	exx			;65dc   ; E': cuenta de 16
	dec e			;65dd
	exx			;65de
	ret nz			;65df
	exx			;65e0
	ld e,010h		;65e1
	exx			;65e3
	ld de,000f0h		;65e4
	add hl,de			;65e7
	ret			;65e8
sprites_bits:		; pone o quita los bits de la linea (0x660D, 0x6608)
	push af			;65e9
	call bit_or		;65ea   ; el primer byte
	pop af			;65ed
	ld d,a			;65ee
	call mas_16		;65ef
	ld a,c			;65f2
	and a			;65f3
	jr z,sprites_bits3		;65f4
sprites_bits2:		; bytes enteros de la linea
	call bit_or		;65f6   ; uno
	call mas_16		;65f9
	dec c			;65fc   ; C veces
	jr nz,sprites_bits2		;65fd
sprites_bits3:		; el ultimo, parcial
	ld a,e			;65ff   ; mascara del final
	and a			;6600
	ld e,d			;6601
	ld d,a			;6602
	call nz,bit_or		;6603
	ld a,e			;6606
	ret			;6607
mas_16:		; HL + 0x10
	ld a,010h		;6608   ; 0x10
	jp suma_hl_a		;660a
bit_or:		; (HL) OR D (o AND, segun 0x6611)
	ld a,d			;660d   ; D
bit_op:		; (automodificado: or (hl) / and (hl))
	or (hl)			;660e
	ld (hl),a			;660f   ; guarda
	ret			;6610
sprites_modo:		; A = 0: AND (borrar), si no OR (pintar) en el operando de 0x660E
	and a			;6611   ; 0xA6 = and (hl)
	ld l,a			;6612
	ld a,0a6h		;6613
	jr nz,L_6619		;6615
	ld a,0b6h		;6617
L_6619:
	ld (bit_op),a		;6619   ; automodifica
	ld a,l			;661c
	ret			;661d
sprites_linea_prepara:		; de la posicion (E, D) y el ancho: HL en 0xD200, mascaras de principio y final, bytes enteros
	push af			;661e   ; E' = filas que quedan en el bloque
	ld a,e			;661f
	exx			;6620
	and 00fh		;6621
	sub 010h		;6623
	neg		;6625
	ld e,a			;6627
	exx			;6628   ; B' = alto
	ld a,b			;6629
	exx			;662a
	ld b,a			;662b
	exx			;662c
	ld b,c			;662d
	ld c,a			;662e
	push bc			;662f   ; guarda
	ld a,e			;6630   ; el bloque (bits 4-5 de E y el 3)
	and 030h		;6631
	add a,a			;6633
	bit 3,e		;6634
	jr z,L_6639		;6636
	inc a			;6638
L_6639:
	ld c,a			;6639
	ld a,d			;663a   ; la columna en bytes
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
	add hl,de			;6649   ; (fila * 0x10 + columna) * 8
	add hl,hl			;664a
	add hl,hl			;664b
	add hl,hl			;664c
	ld a,c			;664d   ; + la fila dentro del bloque
	and 007h		;664e
	ld e,a			;6650
	ld d,000h		;6651
	add hl,de			;6653   ; + 0xD200
	ld de,0d200h		;6654
	add hl,de			;6657
	pop de			;6658
	ld a,d			;6659   ; el bit de inicio
	and 007h		;665a
	sub 007h		;665c
	neg		;665e
	ld c,a			;6660
	exx			;6661
	ld c,a			;6662
	xor a			;6663
mascara_ini:		; bits a 1 desde el de inicio
	scf			;6664   ; un 1
	rla			;6665
	dec c			;6666
	jp m,mascara_ini3		;6667
	djnz mascara_ini		;666a
mascara_ini2:		; el resto a 0
	or a			;666c   ; un 0
	rla			;666d
	dec c			;666e
	jp p,mascara_ini2		;666f
mascara_ini3:		; D = mascara de inicio
	exx			;6672   ; D
	ld d,a			;6673
	ld e,000h		;6674
	ld a,c			;6676
	pop bc			;6677
	inc a			;6678
	sub c			;6679
	ld c,000h		;667a   ; sobra o falta
	jr nc,mascara_borra		;667c
	neg		;667e
	cp 008h		;6680   ; mas de 8: bytes enteros
	jr c,mascara_fin		;6682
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
mascara_fin:		; el final
	and a			;669b   ; E = 0
	ld e,000h		;669c
	jr z,mascara_borra		;669e
mascara_fin2:		; bits a 1
	scf			;66a0   ; uno
	rr e		;66a1
	dec a			;66a3
	jr nz,mascara_fin2		;66a4
mascara_borra:		; para borrar, las mascaras invertidas
	pop af			;66a6   ; modo
	dec a			;66a7
	ret m			;66a8
	push af			;66a9
	ld a,e			;66aa   ; invertir
	and a			;66ab
	jr z,mascara_borra2		;66ac
	cpl			;66ae
mascara_borra2:		; D
	ld e,a			;66af   ; E
	ld a,d			;66b0
	cpl			;66b1
	ld d,a			;66b2
	pop af			;66b3
	ret			;66b4
sprites_color8:		; color 8 a los sprites (0x66B7)
	ld a,008h		;66b5   ; 8
sprites_color:		; A en los colores de sprites de la VRAM 0xF480 (0x180 bytes)
	ld hl,07a40h		;66b7   ; 0x7A40 * 2
	ld bc,00180h		;66ba
	jp 0cc52h		;66bd   ; -> f04 rellena_vram
objetos_hijos:		; cada cuadro, los objetos de estado 0x40
	ld ix,08e00h		;66c0   ; 15
	ld b,00fh		;66c4
objetos_hijos2:		; uno
	ld a,(ix+000h)		;66c6   ; 0x40?
	cp 040h		;66c9
	push bc			;66cb
	call z,objeto_cuadro2		;66cc
	pop bc			;66cf
	ld de,00020h		;66d0
	add ix,de		;66d3
	djnz objetos_hijos2		;66d5
	ret			;66d7
objeto_color:		; estado 0x40: si +3, cambia el color +2 (de la paleta 8-15) por el +7 (lee la copia de la VRAM 0xF700)
	ld a,(ix+003h)		;66d8   ; +3: pedido
	and a			;66db
	ret z			;66dc
	ld (ix+003h),000h		;66dd
	ld a,(ix+002h)		;66e1   ; los dos colores (xor 8)
	ld b,(ix+007h)		;66e4
	di			;66e7
	xor 008h		;66e8
	push af			;66ea
	ld a,b			;66eb
	xor 008h		;66ec
	ld b,a			;66ee
	ld hl,07b80h		;66ef   ; 0x7B80 + color: su copia en la VRAM
	ld a,b			;66f2
	add a,l			;66f3
	ld l,a			;66f4
	ld a,(00007h)		;66f5   ; direccion de lectura de la VRAM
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
	ld a,(00006h)		;6712   ; lee los dos bytes
	ld c,a			;6715
	in d,(c)		;6716
	push af			;6718
	pop af			;6719
	in e,(c)		;671a
	pop bc			;671c
	ld a,(00007h)		;671d   ; R16 = el color
	inc a			;6720
	ld c,a			;6721
	out (c),b		;6722
	ld a,090h		;6724
	out (c),a		;6726
	inc c			;6728
	nop			;6729
	out (c),d		;672a   ; los dos bytes
	push af			;672c
	pop af			;672d
	out (c),e		;672e
	ei			;6730
	ret			;6731
rectangulo:		; A = tipo, BC, DE: rectangulo animado con sprites (0xB5B1-0xB5BA) dentro del recuadro
	push bc			;6732
	push de			;6733
	push af			;6734
	xor a			;6735   ; sin mira
	ld (0ba00h),a		;6736
	call mira_sprites_motor		;6739   ; 0x69E5
	pop af			;673c
	pop de			;673d
	pop bc			;673e
	ld (0b5b1h),a		;673f   ; 0xB5B1 = tipo
	ld a,d			;6742   ; los lados + 1
	and a			;6743
	jr z,rectangulo2		;6744
	inc d			;6746
rectangulo2:		; E
	ld a,e			;6747   ; E + 1
	and a			;6748
	jr z,rectangulo3		;6749
	inc e			;674b
rectangulo3:		; las esquinas de partida (0xB5B3-0xB5BA) en punto fijo
	ld h,c			;674c   ; 0xB5B3, 0xB5B5
	ld l,000h		;674d
	ld c,l			;674f
	ld (0b5b3h),hl		;6750
	ld (0b5b5h),bc		;6753
	ld h,e			;6757   ; 0xB5B7, 0xB5B9
	ld e,l			;6758
	ld (0b5b7h),hl		;6759
	ld (0b5b9h),de		;675c
	ld a,(0b5b1h)		;6760   ; tipo 0-1: sprites de color 8
	cp 002h		;6763
	call c,sprites_color8		;6765
	ld de,(0b586h)		;6768   ; el recuadro: maximo
	ld bc,(0b588h)		;676c
	ld a,b			;6770
	add a,d			;6771
	ld b,a			;6772
	ld a,c			;6773
	add a,e			;6774
	ld c,a			;6775
	cp 00fh		;6776   ; minimo 0x0F de alto
	jr nc,rectangulo4		;6778
	ld c,00fh		;677a
rectangulo4:		; minimo 0x2C de ancho
	ld a,b			;677c   ; 0x2D?
	cp 02dh		;677d
	jr nc,rectangulo5		;677f
	ld b,02ch		;6781
rectangulo5:		; en pixeles; tipo 2 nada; 0-1 pinta; 3 lee
	ld de,00000h		;6783   ; * 4 y * 2
	sla c		;6786
	sla c		;6788
	sla b		;678a
	ld a,(0b5b1h)		;678c   ; tipo
	cp 002h		;678f
	ret z			;6791
	jr nc,rectangulo_lee		;6792
	call sprites_pinta		;6794
	jr rectangulo_pinta		;6797
rectangulo_lee:		; lee los sprites
	call sprites_lee		;6799   ; 0x65C1
rectangulo_pinta:		; 0x6835
	ld a,(0b5b1h)		;679c   ; tipo sin bit 7
	and 07fh		;679f
	ld (0b5b1h),a		;67a1
	jp rectangulo_dibuja		;67a4
rectangulo_mueve:		; prepara el movimiento de las esquinas hasta (D, E)-(B, C) en 2^n pasos (0x6867)
	ld a,001h		;67a7   ; 0xB585 = 1: en marcha
	ld (0b585h),a		;67a9
	ld (0b5b1h),hl		;67ac
	push de			;67af
	ld a,(0b5b4h)		;67b0   ; esquina de arriba
	ld l,a			;67b3
	ld a,(0b5b6h)		;67b4
	ld h,a			;67b7
	ld e,c			;67b8
	ld d,b			;67b9
	call paso_esquina		;67ba   ; el paso
	ld (0b5bbh),hl		;67bd
	ld (0b5bdh),de		;67c0
	pop de			;67c4
	ld a,(0b5b8h)		;67c5   ; la de abajo
	ld l,a			;67c8
	ld a,(0b5bah)		;67c9
	ld h,a			;67cc
	inc d			;67cd
	inc e			;67ce
	call paso_esquina		;67cf
	ld (0b5bfh),hl		;67d2
	ld (0b5c1h),de		;67d5
	ld a,(0b5b2h)		;67d9   ; 2^n pasos
	and a			;67dc
	ld b,001h		;67dd
	jr z,rectangulo_pasos2		;67df
	ld b,a			;67e1
	ld a,001h		;67e2
rectangulo_pasos:		; 2^n
	add a,a			;67e4   ; * 2
	djnz rectangulo_pasos		;67e5
	ld b,a			;67e7
rectangulo_pasos2:		; 0xB5B2
	ld a,b			;67e8   ; guarda
	ld (0b5b2h),a		;67e9
	ret			;67ec
rectangulo_paso:		; un paso: posiciones (0x689F, 0x6808, 0x68A4), los sprites (0x68B5); CF al acabar
	call guarda_esq_vieja		;67ed   ; las de antes
	call rectangulo_suma		;67f0
	call guarda_esq_nueva		;67f3   ; las nuevas
	call rectangulo_sprites		;67f6   ; pinta
	or a			;67f9
	ld hl,0b5b2h		;67fa   ; pasos
	dec (hl)			;67fd
	ret nz			;67fe
	xor a			;67ff   ; se acabo
	ld (0b585h),a		;6800
	call mira_sprites_motor		;6803
	scf			;6806
	ret			;6807
rectangulo_suma:		; cada esquina + su paso
	ld hl,(0b5b3h)		;6808   ; 0xB5B3
	ld de,(0b5bbh)		;680b
	add hl,de			;680f
	ld (0b5b3h),hl		;6810
	ld hl,(0b5b5h)		;6813   ; 0xB5B5
	ld de,(0b5bdh)		;6816
	add hl,de			;681a
	ld (0b5b5h),hl		;681b
	ld hl,(0b5b7h)		;681e   ; 0xB5B7
	ld de,(0b5bfh)		;6821
	add hl,de			;6825
	ld (0b5b7h),hl		;6826
	ld hl,(0b5b9h)		;6829   ; 0xB5B9
	ld de,(0b5c1h)		;682c
	add hl,de			;6830
	ld (0b5b9h),hl		;6831
	ret			;6834
rectangulo_dibuja:		; ancho y alto (0x6854); si no son 0, pinta
	call rectangulo_tamano		;6835   ; tamano
	ld a,(0b5b1h)		;6838
	ld l,a			;683b
	ld a,b			;683c
	and a			;683d
	ret z			;683e
	ld a,c			;683f
	and a			;6840
	ret z			;6841
	ld a,l			;6842   ; el modo contrario
	xor 001h		;6843
	jp sprites_pinta2		;6845
rectangulo_dibuja2:		; B y C distintos de 0
	ld a,b			;6848   ; B
	and a			;6849
	ret z			;684a
	ld a,c			;684b
	and a			;684c
	ret z			;684d
	ld a,l			;684e
	xor 001h		;684f
	jp sprites_rect		;6851
rectangulo_tamano:		; C = ancho, B = alto
	ld a,(0b5b4h)		;6854   ; x
	ld e,a			;6857
	ld a,(0b5b8h)		;6858
	sub e			;685b
	ld c,a			;685c
	ld a,(0b5b6h)		;685d   ; y
	ld d,a			;6860
	ld a,(0b5bah)		;6861
	sub d			;6864
	ld b,a			;6865
	ret			;6866
paso_esquina:		; el paso (en punto fijo) de una esquina: (destino - origen) / pasos
	ld b,h			;6867   ; y
	ld c,l			;6868
	ld a,b			;6869
	sub d			;686a
	call paso_div		;686b
	call paso_signo		;686e
	push hl			;6871
	ld a,c			;6872   ; x
	sub e			;6873
	call paso_div		;6874
	call paso_signo		;6877
	pop de			;687a
	ret			;687b
paso_div:		; A / 2^n con su signo en 0xD600
	ld b,001h		;687c   ; signo
	jr nc,paso_div2		;687e
	neg		;6880
	dec b			;6882
paso_div2:		; H = A
	ld h,a			;6883   ; punto fijo
	ld l,000h		;6884
	ld a,b			;6886
	ld (0d600h),a		;6887
	ld a,(0b5b2h)		;688a   ; pasos
	and a			;688d
	ret z			;688e
	ld b,a			;688f
paso_div3:		; / 2
	srl h		;6890   ; >> 1
	rr l		;6892
	djnz paso_div3		;6894
	ret			;6896
paso_signo:		; negativo si hace falta
	ld a,(0d600h)		;6897   ; 0xD600
	dec a			;689a
	call z,negativo		;689b
	ret			;689e
guarda_esq_vieja:		; las posiciones de antes a 0xB5C4...
	ld de,0b5c4h		;689f   ; 0xB5C4
	jr guarda_esq		;68a2
guarda_esq_nueva:		; las nuevas a 0xB5C3...
	ld de,0b5c3h		;68a4   ; 0xB5C3
guarda_esq:		; 4 bytes altos
	ld b,004h		;68a7   ; 4
	ld c,0ffh		;68a9
	ld hl,0b5b4h		;68ab
guarda_esq2:		; uno
	ldi		;68ae   ; ldi
	inc hl			;68b0
	inc de			;68b1
	djnz guarda_esq2		;68b2
	ret			;68b4
rectangulo_sprites:		; lee los sprites, borra los lados viejos y pinta los nuevos (0x6937, 0x6916) y los devuelve
	call sprites_lee		;68b5   ; lee
	ld hl,0b5c3h		;68b8
	ld a,030h		;68bb   ; los jr de 0x695F y 0x6966
	ld (lado_rango2),a		;68bd
	ld a,038h		;68c0
	ld (lado_rango4),a		;68c2
	ld a,(0b5b1h)		;68c5   ; lados verticales: borrar
	xor 001h		;68c8
	exx			;68ca
	ld c,000h		;68cb
	ld hl,0b5c5h		;68cd
	ld de,0b5c9h		;68d0
	exx			;68d3
	call lado_v		;68d4
	ld a,(0b5b1h)		;68d7   ; horizontales: borrar
	xor 001h		;68da
	exx			;68dc
	ld c,000h		;68dd
	ld hl,0b5c3h		;68df
	ld de,0b5c7h		;68e2
	exx			;68e5
	call lado_h		;68e6
	ld a,038h		;68e9   ; los jr al reves
	ld (lado_rango2),a		;68eb
	ld a,030h		;68ee
	ld (lado_rango4),a		;68f0
	ld a,(0b5b1h)		;68f3   ; verticales: pintar
	exx			;68f6
	ld c,001h		;68f7
	ld hl,0b5c9h		;68f9
	ld de,0b5c5h		;68fc
	exx			;68ff
	call lado_v		;6900
	ld a,(0b5b1h)		;6903   ; horizontales: pintar
	exx			;6906
	ld c,001h		;6907
	ld hl,0b5c7h		;6909
	ld de,0b5c3h		;690c
	exx			;690f
	call lado_h		;6910
	jp sprites_a_vram		;6913
lado_h:		; un lado horizontal entre (HL) y (HL+1)
	ld c,a			;6916   ; modo
	ld a,(hl)			;6917
	ld e,a			;6918
	inc hl			;6919
	ld d,(hl)			;691a
	inc hl			;691b
	sub d			;691c
	ret z			;691d
	ld b,a			;691e   ; al reves: se cambian
	jr nc,lado_h2		;691f
	neg		;6921
	ld b,a			;6923
	ld d,e			;6924
	ld a,c			;6925
	xor 001h		;6926
	ld c,a			;6928
lado_h2:		; el rango
	call lado_rango		;6929   ; 0x695B
	ld a,c			;692c   ; B, C para pintar
	exx			;692d
	push hl			;692e
	ld l,c			;692f
	ld c,a			;6930
	exx			;6931
	ld a,b			;6932   ; E
	exx			;6933
	ld e,a			;6934
	jr lado_pinta		;6935
lado_v:		; un lado vertical
	ld b,a			;6937   ; modo
	ld a,(hl)			;6938
	ld d,a			;6939
	inc hl			;693a
	ld e,(hl)			;693b
	inc hl			;693c
	sub e			;693d
	ret z			;693e
	ld c,a			;693f
	jr nc,lado_v2		;6940   ; al reves: se cambian
	neg		;6942
	ld c,a			;6944
	ld e,d			;6945
	ld a,b			;6946
	xor 001h		;6947
	ld b,a			;6949
lado_v2:		; el rango
	call lado_rango		;694a   ; 0x695B
	ld a,c			;694d
	exx			;694e
	push hl			;694f
	ld l,b			;6950
	ld b,a			;6951
	exx			;6952
	ld a,b			;6953
	exx			;6954
	ld d,a			;6955
lado_pinta:		; 0x6848
	call rectangulo_dibuja2		;6956   ; pinta
	pop hl			;6959
	ret			;695a
lado_rango:		; B = desde, C = largo, cogiendo el menor de los dos extremos
	exx			;695b   ; el primero
	ld a,(hl)			;695c
	inc hl			;695d
	cp (hl)			;695e
lado_rango2:		; (automodificado: jr nc / jr c)
	jr nc,lado_rango3		;695f
	dec hl			;6961   ; el otro
lado_rango3:		; el segundo
	ex de,hl			;6962   ; el otro par
	ld a,(hl)			;6963
	inc hl			;6964
	cp (hl)			;6965
lado_rango4:		; (automodificado)
	jr nc,lado_rango5		;6966
	dec hl			;6968   ; el otro
lado_rango5:		; segun C
	ld a,c			;6969   ; C
	and a			;696a
	jr nz,lado_rango6		;696b
	ex de,hl			;696d
lado_rango6:		; largo
	ld a,(de)			;696e   ; resta
	sub (hl)			;696f
	ld c,a			;6970
	ld b,(hl)			;6971
	ret			;6972
mira_f0c_pon:		; si no habia: 0xB5D9 = 0x81, 0x6A6C = 0 y las cajas de la mira (0xBA08-0xBA11)
	ld hl,0b5d9h		;6973   ; 0xB5D9
	ld a,(hl)			;6976
	and a			;6977
	ret nz			;6978
	ld (06a6ch),a		;6979
	ld a,081h		;697c   ; 0x81
	ld (hl),a			;697e
	ld hl,00400h		;697f   ; 0xBA08
	ld (0ba08h),hl		;6982
	ld hl,01420h		;6985
	ld (0ba0ch),hl		;6988
	ld hl,02838h		;698b
	ld (0ba10h),hl		;698e
	ret			;6991
mira_f0c:		; cada cuadro con 0xB5D9: f0C (0x9400) o la mira del motor (0x7CDE)
	ld a,(0b5d9h)		;6992   ; 0xB5D9
	and a			;6995
	ret z			;6996
	ld a,(0dbb7h)		;6997   ; f0C
	or a			;699a
	jp nz,09400h		;699b   ; -> f0C f0C_entrada
	call disparos_m		;699e   ; 0x7CDE
	jp c,mira_fin		;69a1
	ld a,(0db6ch)		;69a4   ; 0xDB6C bit 0: tecla
	bit 0,a		;69a7
	ld a,005h		;69a9
	jr nz,mira_estado2		;69ab
	ld a,000h		;69ad   ; sin tecla: 0
	ld (0b51eh),a		;69af
	ld a,(0b5d9h)		;69b2
	bit 7,a		;69b5
	ld a,000h		;69b7
	jr nz,mira_estado2		;69b9
	ld (0b5d9h),a		;69bb
mira_estado2:		; el estado nuevo en 0xBA00 y repintar
	ld e,a			;69be   ; E
	ld hl,0ba00h		;69bf
	cp (hl)			;69c2
	jr z,mira_fin		;69c3
	ld a,(0b5a9h)		;69c5   ; 0xB5A9
	and a			;69c8
	ret nz			;69c9
	ld (hl),e			;69ca
mira_repinta:		; 0x69E5
	call mira_sprites_motor		;69cb   ; 0x69E5
mira_fin:		; 0x69D4 y 0x7D57
	call mira_f07		;69ce   ; 0x69D4
	jp dispara_m		;69d1
mira_f07:		; con la mira a la vista y f07 en el estado 7: 0x93C2 = 1
	ld a,(0ba00h)		;69d4   ; 0xBA00
	and a			;69d7
	ret z			;69d8
	ld a,(093c4h)		;69d9   ; f07
	cp 007h		;69dc
	ret nz			;69de
	ld a,001h		;69df
	ld (093c2h),a		;69e1
	ret			;69e4
mira_sprites_motor:		; colores y atributos de la mira (0x6A0E si se ve, 0x6A2E si no)
	call mira_sonido		;69e5   ; 0x6A65
	ld a,(0ba00h)		;69e8   ; 0xBA00
	and a			;69eb
	jr z,mira_sprites_motor2		;69ec
	ld a,00dh		;69ee
	ld hl,06a0eh		;69f0
	jr mira_sprites_motor3		;69f3
mira_sprites_motor2:		; color 8 y 0x6A2E
	ld a,008h		;69f5   ; 8
	ld hl,06a2eh		;69f7
mira_sprites_motor3:		; los colores (0x80 bytes de 0xF400)
	push hl			;69fa   ; HL
	ld hl,07a00h		;69fb
	ld bc,00080h		;69fe   ; 0x80 bytes
	call 0cc52h		;6a01   ; -> f04 rellena_vram
	pop hl			;6a04
	ld de,07b00h		;6a05   ; los atributos (0x20 bytes) a la VRAM 0xF600
	ld bc,00020h		;6a08
	jp 0cc3ch		;6a0b   ; -> f04 ram_a_vram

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


disparo_libre_m:		; como f0C 0x95FF: el disparo C o uno libre de 0xBA1E; CF si no hay
	ld hl,0ba1eh		;6a4e   ; 3 de 0x18
	ld b,003h		;6a51
	ld e,000h		;6a53
disparo_libre_m2:		; uno
	ld a,(hl)			;6a55   ; el mismo?
	cp c			;6a56
	jr z,disparo_libre_m3		;6a57
	and a			;6a59
	ret z			;6a5a
	inc e			;6a5b
	ld a,018h		;6a5c
	call suma_hl_a		;6a5e
	djnz disparo_libre_m2		;6a61
disparo_libre_m3:		; CF
	scf			;6a63   ; no hay
	ret			;6a64
mira_sonido:		; con la mira a la vista, una vez (0x6A6C), el sonido 0 de 0xD139
	ld a,(0ba00h)		;6a65   ; 0xBA00
	and a			;6a68
	jr z,mira_sonido2		;6a69
	ld a,000h		;6a6b   ; (automodificado) ya sono
	and a			;6a6d
	ret nz			;6a6e
	inc a			;6a6f
	ld (06a6ch),a		;6a70
	ld a,000h		;6a73   ; sonido 0
	push ix		;6a75
	push hl			;6a77
	add a,a			;6a78
	ld hl,0d139h		;6a79
	call suma_hl_a		;6a7c
	ld a,(hl)			;6a7f
	inc hl			;6a80
	ld h,(hl)			;6a81
	ld l,a			;6a82
	call 0c8b9h		;6a83   ; -> f04 sonido_826F
	pop hl			;6a86
	pop ix		;6a87
	ret			;6a89
mira_sonido2:		; 0x6A6C = 0
	ld (06a6ch),a		;6a8a   ; guarda
	ret			;6a8d

; ----------------------------------------------------------------------
; ===== LECTURAS CON CACHE (bancos 4-5, tabla de 0x1F x 8 bytes en 0x8000) =====
; ----------------------------------------------------------------------
lee_con_cache:		; como 0xC36A, pero mira antes la cache de 0x8000 (0x6AE2)
	call 0c275h		;6a8e   ; -> f04 bancos_45 | bancos 4-5: la cache
	push de			;6a91
	push af			;6a92
	push hl			;6a93
	push bc			;6a94
	push ix		;6a95
	call busca_cache		;6a97   ; esta?
	pop ix		;6a9a
	pop bc			;6a9c
	pop hl			;6a9d
	jp z,de_la_cache		;6a9e
	pop af			;6aa1   ; no: del disco
	pop de			;6aa2
	call 0c289h		;6aa3   ; -> f04 bancos_normal
	cp 00eh		;6aa6   ; texto (0x0E-0x10) por debajo de 0x5C00: de la VRAM (0x6C1F)
	jr c,lee_disco		;6aa8
	cp 011h		;6aaa
	call c,texto_en_vram		;6aac
	jp c,texto_de_vram		;6aaf
lee_disco:		; avisa (0x6AC0) y 0xC36A
	push de			;6ab2   ; 0x6AC0
	push af			;6ab3
	push bc			;6ab4
	push hl			;6ab5
	call aviso_lectura		;6ab6
	pop hl			;6ab9
	pop bc			;6aba
	pop af			;6abb
	pop de			;6abc
	jp 0c36ah		;6abd   ; -> f04 lee_fichero_sin_timi
aviso_lectura:		; ficheros 17-19: la musica fuera y 0xDBC4 bit 0; texto: espera al sonido
	ld d,a			;6ac0   ; 17-19?
	sub 017h		;6ac1
	cp 003h		;6ac3
	jr nc,aviso_texto		;6ac5
	call 0c81eh		;6ac7   ; -> f04 musica_fuera | la musica fuera
	ld a,080h		;6aca
	ld (0dbb2h),a		;6acc
	ld hl,0dbc4h		;6acf
	set 0,(hl)		;6ad2
	ret			;6ad4
aviso_texto:		; ficheros 0x0E-0x13: espera a 0xDBC0
	ld a,d			;6ad5   ; 0x0E-0x13?
	sub 00eh		;6ad6
	cp 006h		;6ad8
	ret nc			;6ada
espera_sonido:		; 0xDBC0 = 0
	ld a,(0dbc0h)		;6adb   ; espera
	or a			;6ade
	jr nz,espera_sonido		;6adf
	ret			;6ae1
busca_cache:		; Z si el trozo pedido esta en la cache
	ld ix,08000h		;6ae2   ; la cache de 0x8000 (0x3E entradas)
	ld b,03eh		;6ae6
busca_cache2:		; una: ocupada, mismo fichero, y el trozo dentro
	push hl			;6ae8
	bit 0,(ix+000h)		;6ae9   ; ocupada?
	jr z,busca_cache3		;6aed
	cp (ix+001h)		;6aef   ; fichero
	jr nz,busca_cache3		;6af2
	ld e,(ix+002h)		;6af4   ; desde
	ld d,(ix+003h)		;6af7
	and a			;6afa
	sbc hl,de		;6afb
	jr c,busca_cache3		;6afd
	ld (0da02h),hl		;6aff   ; 0xDA02: desplazamiento dentro
	ld l,(ix+006h)		;6b02   ; + largo
	ld h,(ix+007h)		;6b05
	add hl,de			;6b08
	ex de,hl			;6b09
	pop hl			;6b0a
	push hl			;6b0b
	and a			;6b0c
	sbc hl,de		;6b0d
	jr c,busca_cache4		;6b0f
busca_cache3:		; la siguiente
	pop hl			;6b11   ; +8
	ld de,00008h		;6b12
	add ix,de		;6b15
	djnz busca_cache2		;6b17
	inc b			;6b19   ; NZ: no esta
	ret			;6b1a
busca_cache4:		; esta: 0xDA00 = la entrada
	pop hl			;6b1b   ; IX
	push ix		;6b1c
	pop hl			;6b1e
	ld (0da00h),hl		;6b1f
	xor a			;6b22
	ret			;6b23
de_la_cache:		; copia de la cache (bancos 4-5) a 0xD300 y de alli al destino (bancos normales)
	pop af			;6b24
	pop de			;6b25
	push ix		;6b26
	push de			;6b28
	ld hl,(0da00h)		;6b29   ; la entrada
	push hl			;6b2c
	pop ix		;6b2d
	ld e,(ix+004h)		;6b2f   ; donde esta + desplazamiento
	ld d,(ix+005h)		;6b32
	ld hl,(0da02h)		;6b35
	add hl,de			;6b38
	ld de,0d300h		;6b39   ; a 0xD300
	push bc			;6b3c
	ldir		;6b3d
	pop bc			;6b3f
	pop de			;6b40
	ld hl,0d300h		;6b41   ; al destino
	call 0c289h		;6b44   ; -> f04 bancos_normal
	ldir		;6b47
	pop ix		;6b49
	ret			;6b4b
lee_con_cache2:		; lo mismo con la tabla de 0xBEF8
	cp 023h		;6b4c   ; graficos (0x23 o mas): bancos normales
	call nc,0c289h		;6b4e   ; -> f04 bancos_normal
	push de			;6b51
	push af			;6b52
	push hl			;6b53
	push bc			;6b54
	push ix		;6b55
	call L_6B6A		;6b57   ; en la cache grande?
	pop ix		;6b5a
	pop bc			;6b5c
	pop hl			;6b5d
	jr z,de_la_cache_g		;6b5e
	cp 023h		;6b60   ; graficos: bancos 4-5
	call nc,0c275h		;6b62   ; -> f04 bancos_45
	pop af			;6b65
	pop de			;6b66
	jp 0c36ah		;6b67   ; -> f04 lee_fichero_sin_timi
L_6B6A:
	ld ix,0bef8h		;6b6a   ; la cache grande: tabla de 0xBEF8 (0x1F)
	ld b,01fh		;6b6e
busca_cache_g:		; una
	push hl			;6b70
	bit 0,(ix+000h)		;6b71   ; ocupada?
	jr z,busca_cache_g2		;6b75
	cp (ix+001h)		;6b77   ; fichero
	jr nz,busca_cache_g2		;6b7a
	ld e,(ix+002h)		;6b7c   ; posicion exacta
	ld d,(ix+003h)		;6b7f
	and a			;6b82
	sbc hl,de		;6b83
	jp z,busca_cache4		;6b85
busca_cache_g2:		; la siguiente
	pop hl			;6b88   ; +8
	ld de,00008h		;6b89
	add ix,de		;6b8c
	djnz busca_cache_g		;6b8e
	inc b			;6b90
	ret			;6b91
de_la_cache_g:		; de la RAM principal de la pagina 0 (salvo graficos: intercambio, 0x6BCA)
	pop af			;6b92
	pop de			;6b93
	push ix		;6b94
	push de			;6b96
	ld hl,(0da00h)		;6b97   ; la entrada
	push hl			;6b9a
	pop ix		;6b9b
	ld hl,00000h		;6b9d   ; RAM principal en la pagina 0
	ld a,(0f341h)		;6ba0
	call enaslt		;6ba3
	ei			;6ba6
	ld l,(ix+004h)		;6ba7   ; donde, cuanto
	ld h,(ix+005h)		;6baa
	pop de			;6bad
	ld c,(ix+006h)		;6bae
	ld b,(ix+007h)		;6bb1
	ld a,(ix+001h)		;6bb4   ; graficos?
	cp 023h		;6bb7
	jr nc,de_la_cache_g2		;6bb9
	ldir		;6bbb
	ld hl,00000h		;6bbd   ; la BIOS otra vez
	ld a,(0fcc1h)		;6bc0
	call enaslt		;6bc3
	ei			;6bc6
	pop ix		;6bc7
	ret			;6bc9
de_la_cache_g2:		; graficos: se intercambian (0xDBAC-0xDBB1, 0xDBAB = 1)
	call 0c275h		;6bca   ; -> f04 bancos_45 | bancos 4-5
	ld (0dbach),hl		;6bcd
	ld (0dbaeh),de		;6bd0
	ld (0dbb0h),bc		;6bd4
	ld a,001h		;6bd8   ; 0xDBAB = 1: volver a intercambiar luego
	ld (0dbabh),a		;6bda
	call cache_cambia2		;6bdd
	pop ix		;6be0
	ret			;6be2
cache_cambia:		; intercambia otra vez (RAM principal en la pagina 0)
	ld hl,00000h		;6be3   ; RAM principal
	ld a,(0f341h)		;6be6
	call enaslt		;6be9
	ei			;6bec
cache_cambia2:		; 0x6C06 con los datos de 0xDBAC
	ld hl,(0dbach)		;6bed   ; HL, DE, BC
	ld de,(0dbaeh)		;6bf0
	ld bc,(0dbb0h)		;6bf4
	call intercambia		;6bf8
	ld hl,00000h		;6bfb   ; la BIOS
	ld a,(0fcc1h)		;6bfe
	call enaslt		;6c01
	ei			;6c04
	ret			;6c05
intercambia:		; BC bytes de (HL) y (DE) se cambian
	push bc			;6c06
	ld b,(hl)			;6c07   ; cambia un byte
	ld a,(de)			;6c08
	ld (hl),a			;6c09
	ld a,b			;6c0a
	ld (de),a			;6c0b
	pop bc			;6c0c
	inc hl			;6c0d   ; el siguiente
	inc de			;6c0e
	dec bc			;6c0f   ; BC veces
	ld a,b			;6c10
	or c			;6c11
	jr nz,intercambia		;6c12
	ret			;6c14
texto_en_vram:		; CF si la posicion HL es menor que 0x5C00
	push hl			;6c15   ; HL - 0x5C00
	push de			;6c16
	ld de,05c00h		;6c17
	sbc hl,de		;6c1a
	pop de			;6c1c
	pop hl			;6c1d
	ret			;6c1e
texto_de_vram:		; BC bytes de la VRAM 0x1A000 + posicion a DE
	push ix		;6c1f   ; posicion / 2 + 0xD000
	srl h		;6c21
	rr l		;6c23
	push bc			;6c25
	ld bc,0d000h		;6c26
	add hl,bc			;6c29
	pop bc			;6c2a
	call 0cc1eh		;6c2b   ; -> f04 vram_a_ram | 0xCC1E
	pop ix		;6c2e
	ret			;6c30
b56e_0:		; 0xB56E = 0
	xor a			;6c31   ; 0
	ld (0b56eh),a		;6c32
	ret			;6c35
cada_cuadro2:		; la vida (0x6CD1), los disparos (0x6C3F) y los bits del guion (0x547A)
	call vida_cuadro		;6c36   ; 0x6CD1
	call disparos_cuadro		;6c39
	jp bits_fd_junta		;6c3c
disparos_cuadro:		; con mira o disparos pendientes: f07 (0x94EE), f45 (0x957E) o 0x7F1E
	ld a,(0b59dh)		;6c3f   ; 0xB59D
	ld b,a			;6c42
	ld a,(0b5d9h)		;6c43
	or b			;6c46
	jr z,disparos_cuadro2		;6c47
	ld (0b56eh),a		;6c49
disparos_cuadro2:		; 0xB5DA o 0xB56E
	ld a,(0b5dah)		;6c4c   ; 0xB5DA
	ld b,a			;6c4f
	ld a,(0b56eh)		;6c50
	or b			;6c53
	ret z			;6c54
	ld a,(0db81h)		;6c55   ; f07
	or a			;6c58
	jp nz,094eeh		;6c59   ; -> f07 tiro_impactos
	ld a,(0b5dah)		;6c5c   ; con f45?
	or a			;6c5f
	ld a,(0b56eh)		;6c60
	jr nz,disparos_f45		;6c63
	or a			;6c65
	ret z			;6c66
	jp disparos_tocan		;6c67
disparos_f45:		; 0xB56E = 0: f45
	or a			;6c6a   ; 0?
	jp z,disparos_f45b		;6c6b
	jp disparos_tocan		;6c6e
disparos_f45b:		; f45 0x957E
	jp 0957eh		;6c71   ; -> f45 disparo
vida_cero:		; la vida (0xB5A0) y 0xB59E a 0 y fuera la barra
	xor a			;6c74   ; 0
	ld (0b5a0h),a		;6c75
	ld (0b59eh),a		;6c78
	jp barra_fuera		;6c7b
vida_resta:		; la vida - A; si se acaba, 0
	ld hl,0b5a0h		;6c7e   ; 0xB5A0
	ld b,a			;6c81
	ld a,(hl)			;6c82
	sub b			;6c83
	ld (hl),a			;6c84
	jr nc,vida_resta2		;6c85
	ld (hl),000h		;6c87   ; se acabo
	call vida_cero		;6c89
vida_resta2:		; 0x6CBD
	jp vida_variable		;6c8c   ; variable
vida_sube:		; la barra pintada (0x6D17); 0xB59F + 10; al pasar de 0xFFFF, vida 0xFF
	ld a,(0b5a1h)		;6c8f   ; 0xB5A1: barra pintada?
	or a			;6c92
	call z,barra_pinta		;6c93
	ld hl,(0b59fh)		;6c96   ; +10
	ld bc,0000ah		;6c99
	add hl,bc			;6c9c
	ld (0b59fh),hl		;6c9d
	ret nc			;6ca0
	ld a,0ffh		;6ca1   ; 0xFF
	ld (0b5a0h),a		;6ca3
	ret			;6ca6
vida_llena:		; vida 0x80 (la mitad) y la variable; sin barra
	ld a,080h		;6ca7   ; 0x80
	ld (0b5a0h),a		;6ca9
	ld (0b59eh),a		;6cac
	call vida_variable		;6caf
	xor a			;6cb2   ; 0xB59D = 0
	ld (0b59dh),a		;6cb3
	ld a,(0b5a1h)		;6cb6
	or a			;6cb9
	ret z			;6cba
	jr barra_fuera		;6cbb
vida_variable:		; variable 0x1005 = la vida
	ld a,(0b5a0h)		;6cbd   ; 0xB5A0
	and a			;6cc0
	push af			;6cc1
	call z,vida_cero		;6cc2
	pop af			;6cc5
	nop			;6cc6   ; cinco nop
	nop			;6cc7
	nop			;6cc8
	nop			;6cc9
	nop			;6cca
	ld de,01005h		;6ccb   ; 0x1005
	jp pon_variable		;6cce
vida_cuadro:		; el dano pendiente (0xB59D), subir, y la barra si cambio
	ld a,(0b59dh)		;6cd1   ; dano
	or a			;6cd4
	call nz,vida_resta		;6cd5
	xor a			;6cd8   ; 0
	ld (0b59dh),a		;6cd9
	ld a,(0b5a0h)		;6cdc   ; la vida
	or a			;6cdf
	ret z			;6ce0
	cp 080h		;6ce1   ; menos de 0x80: sube
	call c,vida_sube		;6ce3
	ld a,(0b5a0h)		;6ce6   ; cambio?
	ld hl,0b59eh		;6ce9
	cp (hl)			;6cec
	push af			;6ced
	call nz,barra_cambia		;6cee
	pop af			;6cf1
	ret z			;6cf2
	ld a,(0b5a0h)		;6cf3   ; 0x80: la barra fuera
	cp 080h		;6cf6
	ret nz			;6cf8
	ld a,(0b5a1h)		;6cf9
	or a			;6cfc
	ret z			;6cfd
barra_fuera:		; 0xB5A1 = 0 y la barra en negro
	xor a			;6cfe   ; 0
	ld (0b5a1h),a		;6cff
	ld hl,00078h		;6d02   ; rectangulo
	ld bc,0b008h		;6d05
	ld a,088h		;6d08
	ld d,000h		;6d0a
	jp 0cdb7h		;6d0c   ; -> f04 vdp_rellena
mira_motor:		; SIN LLAMADA: los objetos 0xFDD6 con el estado 0x1B (0x61A4)
	ld a,01bh		;6d0f   ; 0x1B
	ld hl,0fdd6h		;6d11
	jp objeto_busca		;6d14
barra_pinta:		; 0xB5A1 = 0x63 y la barra de vida: 5 filas de 0x14 bytes de 0x6DB1 a la VRAM y sus bordes
	ld a,063h		;6d17   ; pintada
	ld (0b5a1h),a		;6d19
	ld hl,06db1h		;6d1c   ; 5 filas
	ld de,03d04h		;6d1f
	ld b,005h		;6d22
barra_fila:		; una fila
	push bc			;6d24
	push hl			;6d25
	push de			;6d26
	ld bc,00014h		;6d27   ; 0x14 bytes
	call 0cc3ch		;6d2a   ; -> f04 ram_a_vram
	pop de			;6d2d
	ld hl,00080h		;6d2e   ; la siguiente (0x80)
	add hl,de			;6d31
	ex de,hl			;6d32
	pop hl			;6d33
	ld bc,00014h		;6d34
	add hl,bc			;6d37
	pop bc			;6d38
	djnz barra_fila		;6d39
	ld hl,01c7ah		;6d3b   ; bordes de 0xFF
	ld a,0ffh		;6d3e
	ld bc,08001h		;6d40
	ld d,000h		;6d43
	call 0cdb7h		;6d45   ; -> f04 vdp_rellena
	ld hl,01c7dh		;6d48
	ld a,0ffh		;6d4b
	ld bc,08001h		;6d4d
	ld d,000h		;6d50
	call 0cdb7h		;6d52   ; -> f04 vdp_rellena
	ld hl,09c7ah		;6d55
	ld a,0ffh		;6d58
	ld bc,00204h		;6d5a
	ld d,000h		;6d5d
	jp 0cdb7h		;6d5f   ; -> f04 vdp_rellena
barra_cambia:		; si 0xB5A2 lo permite, la parte llena y la vacia (0x6D80, 0x6D88)
	push hl			;6d62
	ld hl,0b5a2h		;6d63   ; cada dos cuadros
	bit 1,(hl)		;6d66
	jr nz,barra_cambia2		;6d68
	inc (hl)			;6d6a
	pop hl			;6d6b
	ret			;6d6c
barra_cambia2:		; la vida nueva
	pop hl			;6d6d   ; guarda
	ld (hl),a			;6d6e
	ld b,a			;6d6f
	ld a,080h		;6d70   ; 0x80 - vida
	sub b			;6d72
	push af			;6d73
	call barra_llena		;6d74
	pop af			;6d77
	ret c			;6d78
	ret z			;6d79
	ld b,a			;6d7a
	xor a			;6d7b
	call barra_trozo		;6d7c
	ret			;6d7f
barra_llena:		; el trozo lleno (color 0xAA)
	ld de,00050h		;6d80   ; posicion
	ld hl,01c7bh		;6d83
	ld a,0aah		;6d86
barra_trozo:		; rectangulo de A, B de ancho
	ld c,002h		;6d88   ; 2 de alto
	ld d,000h		;6d8a
	push hl			;6d8c
	push bc			;6d8d
	call 0cdb7h		;6d8e   ; -> f04 vdp_rellena
	pop bc			;6d91
	pop hl			;6d92
	ld a,b			;6d93   ; x + ancho
	add a,h			;6d94
	ld h,a			;6d95
	ret			;6d96
dano_30:		; dano 0x30
	ld a,030h		;6d97   ; 0x30
dano:		; dano A, salvo con 0xB881 bit 1 o 0xB566 bit 0 (el LIFE_CNTL del depurador); variable 0x0800 = 1
	push af			;6d99
	ld a,(0b881h)		;6d9a   ; 0xB881 bit 1: no
	bit 1,a		;6d9d
	pop bc			;6d9f
	ret nz			;6da0
	ld a,(0b566h)		;6da1   ; 0xB566 bit 0: invencible
	bit 0,a		;6da4
	ret nz			;6da6
	ld a,b			;6da7   ; 0xB59D
	ld (0b59dh),a		;6da8
	ld de,00800h		;6dab   ; variable 0x0800
	jp pon_variable		;6dae

; ----------------------------------------------------------------------
; DATOS barra_vida: el dibujo de la barra de vida: 5 filas de 0x14 bytes (100
;   bytes)
;   0x6db1..0x6e15  (100 bytes)
DATA_barra_vida:
	defb 088h,088h,08dh,0d8h,088h,088h,088h,0ddh,088h,088h,0ddh,0ddh,0ddh,088h,08dh,0ddh,0ddh,0d8h,088h,0ffh	; 6db1  ....................
	defb 088h,088h,0ddh,088h,088h,088h,08dh,0d8h,088h,08dh,0d8h,088h,08dh,088h,0ddh,088h,088h,0d8h,088h,0ffh	; 6dc5  ....................
	defb 088h,088h,0ddh,088h,088h,088h,08dh,0d8h,088h,08dh,0ddh,0d8h,088h,088h,0ddh,0ddh,088h,088h,088h,0ffh	; 6dd9  ....................
	defb 088h,08dh,0d8h,088h,08dh,088h,0ddh,088h,088h,0ddh,088h,088h,088h,08dh,0d8h,088h,08dh,088h,088h,0ffh	; 6ded  ....................
	defb 088h,08dh,0ddh,0ddh,0ddh,088h,0ddh,0d8h,088h,0ddh,088h,088h,088h,08dh,0ddh,0ddh,0d8h,088h,088h,088h	; 6e01  ....................

; ======================================================================
; CODIGO 0x6e15..0x6e7a  (101 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== ORDEN 0x82: PRECARGA DE UNA ESCENA (lista de posiciones hasta 0xFFFF) =====
; ----------------------------------------------------------------------
orden_82:		; orden 0x82 del guion
	call 0c777h		;6e15   ; -> f04 guion_mira | 0xC777: hay que seguir?
	jp c,orden_63		;6e18
precarga_escena:		; orden 0x82: copia la lista a 0xBDC0, la musica fuera, la cache vacia y la lista (0x6E45); despues lee todo (0xCBEB)
	call copia_bdc0		;6e1b   ; 0xBDC0
	call 0c81eh		;6e1e   ; -> f04 musica_fuera | la musica fuera
	call 0c275h		;6e21   ; -> f04 bancos_45 | bancos 4-5
	push hl			;6e24
	ld hl,080f8h		;6e25   ; 0x80F8 a 0
	ld bc,000f7h		;6e28
	call borra		;6e2b
	ld hl,00100h		;6e2e   ; 0x81F1 = 0x100: lo primero libre
	ld (081f1h),hl		;6e31
	pop hl			;6e34
	call precarga_lista		;6e35   ; la lista
	dec hl			;6e38
	dec hl			;6e39
	call 0c289h		;6e3a   ; -> f04 bancos_normal
	push hl			;6e3d
	call 0cbebh		;6e3e   ; -> f04 cache_lee | todas las entradas, del disco
	pop hl			;6e41
	jp 0c851h		;6e42   ; -> f04 tras_guion
precarga_lista:		; palabras: 0xFFFF fin; 0xFExx tipo = xx - 4; otra = posicion de un registro del tipo
	call 0c2b0h		;6e45   ; -> f04 banco3_a000 | banco 3
	call lee_palabra		;6e48   ; la palabra
	call 0c275h		;6e4b   ; -> f04 bancos_45
	ld a,d			;6e4e   ; 0xFFFF
	inc a			;6e4f
	ret z			;6e50
	inc a			;6e51   ; 0xFExx
	jr z,precarga_tipo		;6e52
	push hl			;6e54
	push de			;6e55
	call precarga_hueco		;6e56   ; un hueco (0x6F6B)
	pop de			;6e59
	jr nc,precarga_llena		;6e5a
	ex de,hl			;6e5c
	call precarga_una		;6e5d
	pop hl			;6e60
	jr precarga_lista		;6e61
precarga_tipo:		; 0x81F0 = xx - 4
	ld a,e			;6e63   ; tipo
	sub 004h		;6e64
	ld (081f0h),a		;6e66
	jr precarga_lista		;6e69
precarga_llena:		; 0xDB7C = 8 (error para el depurador)
	ld a,008h		;6e6b   ; 8
	ld (0db7ch),a		;6e6d
	pop hl			;6e70
	ret			;6e71
precarga_una:		; segun el tipo, por la tabla de 0x6E7A (0: fichero 14, 1: 20, 2: 17 con su guion)
	push hl			;6e72   ; BC = posicion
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


precarga_14:		; 0x60 bytes del fichero 14 + disco
	push bc			;6e80
	pop hl			;6e81
	ld (ix+000h),001h		;6e82   ; entrada: ocupada, fichero, posicion, destino
	ld (ix+002h),l		;6e86
	ld (ix+003h),h		;6e89
	push hl			;6e8c
	ld a,014h		;6e8d   ; fichero 14
	call precarga_entrada		;6e8f
	pop hl			;6e92
	ld bc,00060h		;6e93   ; 0x60 bytes
	ld (ix+006h),c		;6e96
	ld (ix+007h),b		;6e99
	push bc			;6e9c
	push de			;6e9d
	call 0c36ah		;6e9e   ; -> f04 lee_fichero_sin_timi | lee
	pop hl			;6ea1
	pop bc			;6ea2
	push bc			;6ea3
	jp L_6F2A		;6ea4
precarga_20:		; un registro del fichero 20 + disco (su largo de los 2 primeros bytes)
	push bc			;6ea7
	pop hl			;6ea8
	ld (ix+000h),001h		;6ea9   ; entrada
	ld (ix+002h),l		;6ead
	ld (ix+003h),h		;6eb0
	push hl			;6eb3
	ld a,020h		;6eb4   ; fichero 20
	call precarga_entrada		;6eb6
	pop hl			;6eb9
	push de			;6eba
	push af			;6ebb
	call lee_largo		;6ebc   ; el largo
	pop af			;6ebf
	push bc			;6ec0
	call 0c36ah		;6ec1   ; -> f04 lee_fichero_sin_timi | lee
	pop bc			;6ec4
	pop hl			;6ec5
	push bc			;6ec6
	call a_la_ram0		;6ec7   ; a la RAM principal (0x6FB0)
	pop bc			;6eca
	call L_6F2E		;6ecb
	ld hl,(081f3h)		;6ece   ; el registro dice el fichero (+8) y la posicion (+9) de sus graficos
	ld de,00008h		;6ed1
	add hl,de			;6ed4
	ld a,(hl)			;6ed5
	ld (081f5h),a		;6ed6
	inc hl			;6ed9
	ld e,(hl)			;6eda
	inc hl			;6edb
	ld d,(hl)			;6edc
	ld (081f6h),de		;6edd
	call precarga_esta		;6ee1   ; ya en la cache grande?
	ret nc			;6ee4
	ld a,002h		;6ee5   ; no: tipo 2 (los graficos)
	jp L_6E77		;6ee7
precarga_graficos:		; los graficos del registro (0x81F5 fichero, 0x81F6 posicion) a la cache grande
	ld (ix+000h),001h		;6eea   ; entrada
	ld hl,(081f6h)		;6eee
	ld (ix+002h),l		;6ef1
	ld (ix+003h),h		;6ef4
	dec hl			;6ef7
	dec hl			;6ef8
	push hl			;6ef9
	call 0c2b0h		;6efa   ; -> f04 banco3_a000 | banco 3
	ld a,(081f5h)		;6efd   ; fichero de graficos (con disco)
	call fichero_disco7		;6f00
	call 0c275h		;6f03   ; -> f04 bancos_45
	ld (ix+001h),a		;6f06
	ld de,(081f1h)		;6f09   ; destino
	ld (ix+004h),e		;6f0d
	ld (ix+005h),d		;6f10
	ld hl,08200h		;6f13   ; 0x81F3 = 0x8200
	ld (081f3h),hl		;6f16
	ex de,hl			;6f19
	pop hl			;6f1a
	push de			;6f1b
	push af			;6f1c
	call lee_largo		;6f1d   ; el largo
	inc hl			;6f20
	inc hl			;6f21
	pop af			;6f22
	push bc			;6f23
	call 0c36ah		;6f24   ; -> f04 lee_fichero_sin_timi | lee
	pop bc			;6f27
	pop hl			;6f28
	push bc			;6f29
L_6F2A:
	call a_la_ram0		;6f2a   ; a la RAM principal
	pop bc			;6f2d
L_6F2E:
	ld hl,(081f1h)		;6f2e   ; lo libre avanza
	add hl,bc			;6f31
	ld (081f1h),hl		;6f32
	ret			;6f35
lee_largo:		; los 2 primeros bytes (el largo) a 0x81F3 y a la entrada (+6/+7)
	push hl			;6f36
	push de			;6f37
	ld bc,00002h		;6f38   ; 2 bytes
	call 0c36ah		;6f3b   ; -> f04 lee_fichero_sin_timi
	ld hl,(081f3h)		;6f3e   ; el largo
	ld c,(hl)			;6f41
	inc hl			;6f42
	ld b,(hl)			;6f43
	ld (ix+006h),c		;6f44
	ld (ix+007h),b		;6f47
	pop de			;6f4a
	pop hl			;6f4b
	ret			;6f4c
precarga_entrada:		; fichero A (+disco) y destino (0x81F1) en la entrada IX
	call 0c2b0h		;6f4d   ; -> f04 banco3_a000 | banco 3
	call fichero_disco		;6f50   ; + disco
	call 0c275h		;6f53   ; -> f04 bancos_45
	ld (ix+001h),a		;6f56   ; +1: fichero
	ld de,(081f1h)		;6f59   ; +4/+5: destino
	ld (ix+004h),e		;6f5d
	ld (ix+005h),d		;6f60
	ld hl,08200h		;6f63   ; 0x81F3 = 0x8200
	ld (081f3h),hl		;6f66
	ex de,hl			;6f69
	ret			;6f6a
precarga_hueco:		; un hueco en la cache grande (0x80F8, 0x1F) (0xCBDD)
	ld hl,080f8h		;6f6b   ; 0x80F8
	ld de,00008h		;6f6e
	ld b,01fh		;6f71
	jp 0cbddh		;6f73   ; -> f04 cache_hueco2
precarga_esta:		; CF = 0 si los graficos de 0x81F5/0x81F6 ya estan en la cache grande
	ld a,(081f5h)		;6f76   ; fichero con disco
	call fichero_disco7		;6f79
	ld (081f8h),a		;6f7c
	ld hl,080f8h		;6f7f   ; 0x1F entradas
	ld de,00008h		;6f82
	ld b,01fh		;6f85
precarga_esta2:		; una
	ld a,(hl)			;6f87   ; ocupada?
	and a			;6f88
	jr z,precarga_hueco2		;6f89
	push hl			;6f8b
	exx			;6f8c
	pop hl			;6f8d
	inc hl			;6f8e   ; fichero
	ld a,(081f8h)		;6f8f
	cp (hl)			;6f92
	exx			;6f93
	jr nz,precarga_esta3		;6f94
	exx			;6f96   ; posicion
	inc hl			;6f97
	ld e,(hl)			;6f98
	inc hl			;6f99
	ld d,(hl)			;6f9a
	ld hl,(081f6h)		;6f9b
	and a			;6f9e
	sbc hl,de		;6f9f
	exx			;6fa1
	jr z,precarga_ya		;6fa2
precarga_esta3:		; la siguiente
	add hl,de			;6fa4   ; +8
	djnz precarga_esta2		;6fa5
	and a			;6fa7
	ret			;6fa8
precarga_hueco2:		; IX = la libre
	push hl			;6fa9   ; CF
	pop ix		;6faa
	scf			;6fac
	ret			;6fad
precarga_ya:		; esta
	and a			;6fae   ; NC
	ret			;6faf
a_la_ram0:		; copia lo leido a la RAM principal de la pagina 0 (la cache grande, hasta 0x4000)
	ld hl,00000h		;6fb0   ; RAM principal en la pagina 0
	ld a,(0f341h)		;6fb3
	push bc			;6fb6
	call enaslt		;6fb7
	pop bc			;6fba
	ld hl,(081f1h)		;6fbb   ; cabe por debajo de 0x4000?
	add hl,bc			;6fbe
	push bc			;6fbf
	ld bc,04000h		;6fc0
	and a			;6fc3
	sbc hl,bc		;6fc4
	pop bc			;6fc6
	jr nc,precarga_no_cabe		;6fc7
	ld hl,(081f3h)		;6fc9   ; de 0x81F3 al hueco de la RAM principal
	ld de,(081f1h)		;6fcc
	ldir		;6fd0
	ld h,b			;6fd2   ; la BIOS
	ld l,b			;6fd3
	ld a,(0fcc1h)		;6fd4
	jp enaslt		;6fd7
precarga_no_cabe:		; no cabe: la BIOS, la entrada fuera y error 8
	ld hl,00000h		;6fda   ; la BIOS
	ld a,(0fcc1h)		;6fdd
	call enaslt		;6fe0
	xor a			;6fe3   ; fuera
	ld (ix+000h),a		;6fe4
	ld (ix+001h),a		;6fe7
	ld a,008h		;6fea   ; error 8 (SCN_BUF_OVER)
	jp 0c26ch		;6fec   ; -> f04 error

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


textos_inicio:		; la cola de paginas vacia (0xB660), 0xB534 = 0, ventanas paradas
	ld hl,0b660h		;71b0   ; la cola
	ld (0b50ah),hl		;71b3
	ld bc,0001fh		;71b6
	call borra		;71b9
	ld (0b534h),bc		;71bc   ; 0xB534: la cabecera
	ld a,002h		;71c0   ; 0xB620 = 2
	ld (0b620h),a		;71c2
	ld a,007h		;71c5   ; 0xB5F2 = 7
	ld (0b5f2h),a		;71c7
	jp ventana_para		;71ca
texto_pendiente:		; NZ si hay paginas en la cola o una ventana escribiendo
	push hl			;71cd   ; la cola
	ld hl,(0b660h)		;71ce
	ld a,h			;71d1
	or l			;71d2
	pop hl			;71d3
	ret nz			;71d4
	ld a,(0b5e0h)		;71d5   ; 0xB5E0 bit 7
	bit 7,a		;71d8
	ret nz			;71da
	ld a,(0b620h)		;71db   ; 0xB620 bit 7
	bit 7,a		;71de
	ret			;71e0
texto_602:		; con la variable 0x0602, la pagina 0x18 a la cola; 0xB5E0 de 2 a 0
	ld de,00602h		;71e1   ; 0x0602
	call lee_variable		;71e4
	or a			;71e7
	ret z			;71e8
	ld de,00018h		;71e9   ; la pagina 0x0018
	call pide_escena3		;71ec
	ld a,(0b5e0h)		;71ef   ; 0xB5E0 = 2?
	sub 002h		;71f2
	ret nz			;71f4
	ld (0b5e0h),a		;71f5
	ret			;71f8
menu_pinta:		; sin 0xB741: si hay opciones, la lista; si no, "command:"
	ld a,(0b741h)		;71f9   ; 0xB741
	or a			;71fc
	ret nz			;71fd
	ld a,(0b510h)		;71fe   ; opciones?
	or a			;7201
	jr nz,menu_opcion_pinta		;7202
menu_command:		; el letrero "command:" (0x72AD) en la ventana (una vez: 0xB549 = 3)
	ld a,(0b741h)		;7204   ; 0xB741
	or a			;7207
	ret nz			;7208
	ld a,(0b549h)		;7209   ; ya puesto
	cp 003h		;720c
	ret z			;720e
	ld de,0d300h		;720f   ; 0xFF34 y la cadena
	ld a,034h		;7212
	call pon_ff		;7214
	ld hl,072adh		;7217
	call pon_cadena		;721a
	ld a,003h		;721d   ; a la ventana
	call ventana_texto		;721f
	ld a,003h		;7222
	ld (0b549h),a		;7224
	ret			;7227
menu_opciones:		; con 0xB549 = 2, las opciones (0x724B) una a una
	ld a,(0b741h)		;7228   ; 0xB741
	or a			;722b
	ret nz			;722c
	ld a,(0b549h)		;722d   ; 0xB549
	cp 002h		;7230
	ret nz			;7232
	ld a,(0b510h)		;7233   ; sin opciones: "command:"
	or a			;7236
	jr z,menu_command		;7237
menu_opciones2:		; "command:" y desde la 1
	call menu_command		;7239   ; el letrero
	ld a,001h		;723c
menu_opciones3:		; una
	push af			;723e   ; 0x724B
	call menu_opcion_pinta		;723f
	pop af			;7242
	ld hl,0b510h		;7243   ; todas?
	inc a			;7246
	cp (hl)			;7247
	jr c,menu_opciones3		;7248
	ret			;724a
menu_opcion_pinta:		; la opcion A entre 0x8173 y 0x8174 (los corchetes) en la ventana
	ex af,af'			;724b   ; 0xB549 bit 0
	ld a,(0b549h)		;724c
	bit 0,a		;724f
	jr z,menu_opciones2		;7251
	ex af,af'			;7253   ; la opcion A
	dec a			;7254
	ld hl,0b404h		;7255
	call opcion_n		;7258
	ret c			;725b
	ld de,0d300h		;725c   ; 0x8173
	ld a,081h		;725f
	ex af,af'			;7261
	ld a,073h		;7262
	call pon_palabra		;7264
	call copia_texto		;7267   ; su texto
	ld a,081h		;726a   ; 0x8174
	ex af,af'			;726c
	ld a,074h		;726d
	call pon_palabra		;726f
	ld a,085h		;7272
ventana_texto:		; el texto de 0xD300 a la ventana 0xB5E0 (con su estado A) sin perder la posicion
	push af			;7274   ; 0xFF2B al final
	call pon_ff2b		;7275
	ld ix,0b5e0h		;7278   ; la ventana
	ld a,(ix+000h)		;727c   ; ocupada: nada
	and 00fh		;727f
	cp 002h		;7281
	jp nz,sale_uno		;7283
	ld b,(ix+011h)		;7286   ; guarda la columna y el color
	ld (ix+011h),000h		;7289
	ld c,(ix+012h)		;728d
	ld a,(ix+012h)		;7290
	and 0f8h		;7293
	or 006h		;7295
	ld (ix+012h),a		;7297
	pop af			;729a
	ld (ix+000h),a		;729b   ; el estado
	push bc			;729e
	ld hl,0d300h		;729f   ; 0x7400
	call ventana_texto4		;72a2
	pop bc			;72a5
	ld (ix+011h),b		;72a6   ; la columna y el color otra vez
	ld (ix+012h),c		;72a9
	ret			;72ac

; ----------------------------------------------------------------------
; DATOS command: "command:",0 (el letrero del menu) (9 bytes)
;   0x72ad..0x72b6  (9 bytes)
DATA_command:
	defb 063h,06fh,06dh,06dh,061h,06eh,064h,03ah,000h	; 72ad  command:.

; ======================================================================
; CODIGO 0x72b6..0x7431  (379 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PAGINAS DE TEXTO: 0x400 del fichero 0x0E/0x11 (+disco) en 0x9000, o en 0x9400 con cabecera 0xFD03-06 =====
; ----------------------------------------------------------------------
L_72B6:
	call velocidad_texto		;72b6   ; la velocidad del texto
	call texto_pendiente		;72b9   ; nada pendiente
	ret z			;72bc
	ld hl,(0b660h)		;72bd   ; la cola
	ld a,h			;72c0
	or l			;72c1
	call nz,pagina_carga		;72c2
	call ventana_texto2		;72c5   ; la ventana 0xB5E0
	call ventana_9400		;72c8   ; la de 0x9400
	ret			;72cb
L_72CC:
	ld a,017h		;72cc   ; fichero 17 + disco: 0x200 a 0xA000
	call fichero_disco		;72ce
	ld de,0a000h		;72d1
	ld bc,00200h		;72d4
	jp lee_con_cache		;72d7
L_72DA:
	ld a,01ah		;72da   ; fichero 1A + disco: 0x500 a 0xA200
	call fichero_disco		;72dc
	ld de,0a200h		;72df
	ld bc,00500h		;72e2
	jp lee_con_cache		;72e5
L_72E8:
	ld a,01dh		;72e8   ; fichero 1D + disco: 0xA00 a 0xA900
	call fichero_disco		;72ea
	ld de,0a900h		;72ed
	ld bc,00a00h		;72f0
	jp lee_con_cache		;72f3
pagina_carga:		; la pagina de la cola: con cabecera 0xFD03-06, a 0x9400 (0x733C); si no, a 0x9000
	call pagina_cabecera		;72f6   ; la cabecera (0x737D)
	ld a,d			;72f9
	cp 0fdh		;72fa
	jr nz,pagina_9000		;72fc
	ld a,e			;72fe   ; 0xFD03 = 0, 0xFD06 = 1, 0xFD04 = 2, 0xFD05 = 3
	cp 003h		;72ff
	ld c,000h		;7301
	jr z,pagina_9400		;7303
	cp 006h		;7305
	ld c,001h		;7307
	jr z,pagina_9400		;7309
	cp 004h		;730b
	ld c,002h		;730d
	jr z,pagina_9400		;730f
	cp 005h		;7311
	ld c,003h		;7313
	jr z,pagina_9400		;7315
pagina_9000:		; 0x400 bytes del texto (0x0E/0x11 + disco) en 0x9000 si la ventana esta libre
	ld ix,0b5e0h		;7317   ; la ventana
	bit 7,(ix+000h)		;731b
	ret nz			;731f
	ld a,00eh		;7320   ; 0x400 del texto
	ld de,09000h		;7322
	ld bc,00400h		;7325
	call fichero_texto		;7328
	call lee_con_cache		;732b
	call cola_saca		;732e   ; fuera de la cola
	ld a,(ix+000h)		;7331   ; 2 -> 6
	cp 002h		;7334
	ret nz			;7336
	ld (ix+000h),006h		;7337
	ret			;733b
pagina_9400:		; 0x400 a 0x9400 (0xB533 = la variante)
	ld ix,0b620h		;733c   ; la otra ventana
	bit 7,(ix+000h)		;7340
	ret nz			;7344
	ld a,c			;7345   ; 0xB533
	ld (0b533h),a		;7346
	ld de,09400h		;7349
	ld bc,00400h		;734c
	ld a,00eh		;734f   ; del texto
	call fichero_texto		;7351
	call lee_con_cache		;7354
	ld (ix+000h),000h		;7357   ; libre
	xor a			;735b   ; sin f0C
	ld (0dbb7h),a		;735c
cola_saca:		; 0xB534 = 0 y la cola corre una
	xor a			;735f   ; la cabecera
	ld h,a			;7360
	ld l,a			;7361
	ld (0b534h),hl		;7362
	ld hl,(0b50ah)		;7365   ; 0xB50A - 2
	dec hl			;7368
	dec hl			;7369
	ld (0b50ah),hl		;736a
	ld hl,0b662h		;736d   ; 0x1E bytes
	ld de,0b660h		;7370
	ld bc,0001eh		;7373
	ldir		;7376
	ld (0b67eh),bc		;7378
	ret			;737c
pagina_cabecera:		; DE = los 2 primeros bytes de la pagina (0xB534)
	ld de,(0b534h)		;737d   ; ya leida
	ld a,d			;7381
	or e			;7382
	ret nz			;7383
	ld a,00eh		;7384   ; 2 bytes del texto
	ld de,0d300h		;7386
	ld bc,00002h		;7389
	push hl			;738c
	call fichero_texto		;738d
	call lee_con_cache		;7390
	ld de,(0d300h)		;7393   ; 0xB534
	ld (0b534h),de		;7397
	pop hl			;739b
	ret			;739c
texto_escribiendo:		; CF si la ventana 0xB5E0 no esta escribiendo
	ld ix,0b5e0h		;739d   ; bit 7
	ld a,(ix+000h)		;73a1
	bit 7,a		;73a4
	scf			;73a6
	ret z			;73a7
	or a			;73a8
	ret			;73a9
velocidad_texto:		; media de los cuadros de cada vuelta (0xDBBA) y la velocidad 0xDBBC (0, 1 o 2)
	ld hl,(0dbbah)		;73aa   ; maximo 0x10
	ld a,010h		;73ad
	cp h			;73af
	jr nc,velocidad_texto2		;73b0
	ld h,a			;73b2
velocidad_texto2:		; (3 * media + 0xDBBD) / 4
	ld d,h			;73b3   ; 3 *
	ld e,l			;73b4
	add hl,hl			;73b5
	add hl,hl			;73b6
	or a			;73b7
	sbc hl,de		;73b8
	ld a,(0dbbdh)		;73ba   ; + 0xDBBD
	ld d,a			;73bd
	ld e,000h		;73be
	add hl,de			;73c0
	srl h		;73c1   ; / 4
	rr l		;73c3
	srl h		;73c5
	rr l		;73c7
	ld (0dbbah),hl		;73c9
	ld a,h			;73cc   ; 9 o mas: 2
	ld hl,0dbbch		;73cd
	cp 009h		;73d0
	jr c,velocidad_texto3		;73d2
	ld (hl),002h		;73d4
	ret			;73d6
velocidad_texto3:		; menos: 1 o 0
	cp 007h		;73d7   ; 7 o mas: se queda
	ret nc			;73d9
	bit 2,(hl)		;73da
	jr nz,velocidad_1		;73dc
	cp 006h		;73de
	jr c,velocidad_0		;73e0
velocidad_1:		; 1
	ld (hl),001h		;73e2   ; 1
velocidad_0:		; menos de 4: 0
	cp 004h		;73e4   ; 4?
	ret nc			;73e6
	ld (hl),000h		;73e7
	ret			;73e9
ventana_para:		; 0xB5E0 = 0
	ld a,002h		;73ea   ; 0
	xor a			;73ec
	ld (0b5e0h),a		;73ed
	ret			;73f0
ventana_texto2:		; la ventana de 0x9000 sigue escribiendo
	ld a,(0b5e0h)		;73f1   ; 2?
	cp 002h		;73f4
	jr z,ventana_texto3		;73f6
	ld hl,0b549h		;73f8   ; 0xB549 bit 0
	res 0,(hl)		;73fb
ventana_texto3:		; desde 0x9000
	ld hl,09000h		;73fd   ; 0x9000
ventana_texto4:		; la ventana 0xB5E0 en (8, 0x1E) de 0x80 x 8 lineas
	ld ix,0b5e0h		;7400   ; la ventana
	ld bc,01e08h		;7404   ; tamano y sitio
	ld de,00880h		;7407
	xor a			;740a   ; pausa a 0
	ld (0db7dh),a		;740b
	ld a,006h		;740e
	jp ventana_cuadro		;7410
ventana_9400:		; la ventana 0xB620 con la variante (0xB533) de la tabla de 0x7431
	xor a			;7413   ; pausa a 0
	ld (0db7dh),a		;7414
	ld a,(0b533h)		;7417   ; 0xB533 * 4
	ld l,a			;741a
	ld h,000h		;741b
	add hl,hl			;741d
	add hl,hl			;741e
	ld de,07431h		;741f
	add hl,de			;7422
	call lee_dos		;7423
	ld ix,0b620h		;7426
	ld hl,09400h		;742a
	xor a			;742d
	jp ventana_cuadro		;742e

; ----------------------------------------------------------------------
; DATOS ventanas_9400: 4 variantes (sitio y tamano) de la ventana de 0x9400
;   (16 bytes)
;   0x7431..0x7441  (16 bytes)
DATA_ventanas_9400:
	defb 019h,010h,008h,011h	; 7431
	defb 041h,010h,004h,011h	; 7435
	defb 010h,020h,007h,00eh	; 7439
	defb 019h,010h,008h,012h	; 743d

; ======================================================================
; CODIGO 0x7441..0x74b7  (118 bytes)
; ======================================================================


menu_lista:		; las opciones de 0xB300 numeradas (o con S) en 0xD300 y la ventana del menu (0xB600)
	ld hl,0b300h		;7441   ; de 0xB300 a 0xD300
	ld de,0d300h		;7444
	xor a			;7447
	ld (0b54fh),a		;7448
menu_lista2:		; una opcion
	push af			;744b
	push de			;744c
	push af			;744d
	push hl			;744e
	push de			;744f
	call menu_numeracion		;7450   ; 0x74DD
	pop de			;7453
	pop hl			;7454
	ld a,034h		;7455   ; 0xFF34
	call pon_ff		;7457
	pop bc			;745a
	call menu_numero		;745b   ; el numero
	xor a			;745e   ; dos 0
	ld (de),a			;745f
	inc de			;7460
	ld (de),a			;7461
	inc de			;7462
	call copia_texto		;7463   ; su texto
	ex af,af'			;7466
	cp 02bh		;7467   ; fin?
	jr z,menu_lista3		;7469
	inc hl			;746b
	inc hl			;746c
	call pon_ff25		;746d   ; 0xFF25
	pop bc			;7470
	pop af			;7471
	inc a			;7472
	jr menu_lista2		;7473
menu_lista3:		; la ultima
	pop de			;7475   ; sin la ultima 0xFF25
	pop af			;7476
	or a			;7477
	jr z,menu_ventana		;7478
	dec de			;747a
	dec de			;747b
menu_ventana:		; 0xFF2B y la ventana de 0xB600 (copia de 0x74B7); con 0xB881 bit 2, en otro sitio
	call pon_ff2b		;747c   ; fin
	ld ix,0b600h		;747f   ; 0xB600 a 0
	ld hl,0b600h		;7483
	ld bc,0001fh		;7486
	call borra		;7489
	ld hl,074b7h		;748c   ; la plantilla
	ld de,0b600h		;748f
	ld bc,00014h		;7492
	ldir		;7495
	ld a,(0b881h)		;7497   ; 0xB881 bit 2
	bit 2,a		;749a
	jr z,menu_ventana2		;749c
	ld bc,06040h		;749e
	ld (0b602h),bc		;74a1
	ld a,003h		;74a5
	ld (0b608h),a		;74a7
menu_ventana2:		; pinta
	ld bc,(0b608h)		;74aa   ; 0xB608
	call ventana_tamano		;74ae
	call ventana_borra		;74b1
	jp ventana_cuadro		;74b4

; ----------------------------------------------------------------------
; DATOS ventana_menu: la ventana del menu: los 0x14 primeros bytes (20 bytes)
;   0x74b7..0x74cb  (20 bytes)
DATA_ventana_menu:
	defb 081h,000h,000h,0b4h,000h,000h,000h,000h,00ch,00ah,00ah,008h,000h,000h,000h,0d3h	; 74b7  ................
	defb 000h,000h,006h,042h	; 74c7

; ======================================================================
; CODIGO 0x74cb..0x74f7  (44 bytes)
; ======================================================================


menu_numero:		; la cifra B+1 (o la letra S la primera vez con 0xB54F)
	ld a,(0b54fh)		;74cb   ; 0xB54F
	inc a			;74ce
	ld a,b			;74cf
	jp nz,pon_cifra		;74d0
	add a,030h		;74d3   ; la S
	ld (0b54fh),a		;74d5
	ld a,053h		;74d8
	jp pon_ascii		;74da
menu_numeracion:		; si el menu es el de la lista 0x74F7 o 0x7509, 0xB54F
	ld a,(0b54fh)		;74dd   ; ya
	or a			;74e0
	ret nz			;74e1
	ld de,074f7h		;74e2   ; 0x74F7
	push hl			;74e5
	call menu_numeracion2		;74e6
	pop hl			;74e9
	ret nz			;74ea
	ld de,07509h		;74eb
menu_numeracion2:		; 0xB54F = esta o no
	call esta_en_lista		;74ee   ; 0x51EF
	ccf			;74f1
	sbc a,a			;74f2
	ld (0b54fh),a		;74f3
	ret			;74f6

; ----------------------------------------------------------------------
; DATOS menus_s: dos textos de menu que se numeran distinto (32 bytes)
;   0x74f7..0x7517  (32 bytes)
DATA_menus_s:
	defb 075h,083h,089h,083h,058h,083h,05eh,083h,07ch,081h,05ch,08dh,0a6h,082h,0e9h,082h	; 74f7  u...X.^.|.\.....
	defb 025h,0ffh,089h,083h,043h,083h,067h,083h,0aeh,093h,0a9h,082h,0b7h,082h,025h,0ffh	; 7507  %...C.g.......%.

; ======================================================================
; CODIGO 0x7517..0x76ea  (467 bytes)
; ======================================================================


letra:		; dibuja un caracter Shift-JIS con la fuente kanji de la RAM principal
	push hl			;7517
	push de			;7518
	push bc			;7519
	push ix		;751a
	push de			;751c
	bit 3,(ix+013h)		;751d   ; +0x13 bit 3: con la segunda forma
	call nz,letra_b746		;7521
	call z,letra_sitio		;7524   ; la posicion y la letra (0x7536)
	pop de			;7527
	call letra_voz		;7528   ; la voz (0x756D)
	pop ix		;752b
	pop bc			;752d
	pop de			;752e
	ld hl,0b746h		;752f   ; 0xB746 bit 0 a 0
	res 0,(hl)		;7532
	pop hl			;7534
	ret			;7535
letra_sitio:		; la posicion en pixeles: columna (+0x0D) * ancho + x; fila (+0x0C) * alto + y; 0xCF91 la pinta
	push de			;7536
	ld e,(ix+00dh)		;7537   ; columna * ancho de letra (+0x0B)
	ld h,(ix+00bh)		;753a
	call multiplica		;753d
	ld a,(0db7dh)		;7540   ; con pausa (0xDB7D): 4 menos
	or a			;7543
	ld a,(ix+003h)		;7544
	jr z,letra_sitio2		;7547
	sub 004h		;7549
letra_sitio2:		; + x de la ventana
	add a,l			;754b   ; + x + desplazamiento
	add a,(ix+007h)		;754c
	ld e,(ix+00ch)		;754f   ; fila * alto (+0x0A)
	ld h,(ix+00ah)		;7552
	call multiplica		;7555
	ld h,a			;7558
	ld a,(ix+002h)		;7559   ; + y
	add a,l			;755c
	ld l,a			;755d
	add a,(ix+006h)		;755e
	ld a,l			;7561
	ld l,h			;7562
	ld h,a			;7563
	pop de			;7564
	jp 0cf91h		;7565   ; -> f04 letra_ix | 0xCF91
letra_b746:		; Z si 0xB746 = 1
	ld a,(0b746h)		;7568   ; 0xB746 - 1
	dec a			;756b
	ret			;756c
letra_voz:		; en la ventana del texto, a partir de 3 de velocidad: el pitido (0xC8EF) y quien habla se anima (0x7595)
	push ix		;756d   ; es 0xB5E0?
	pop hl			;756f
	push de			;7570
	ld de,0b5e0h		;7571
	or a			;7574
	sbc hl,de		;7575
	pop de			;7577
	ret nz			;7578
	ld a,(ix+011h)		;7579   ; +0x11 >= 2
	cp 002h		;757c
	ret c			;757e
	push ix		;757f
	push de			;7581
	call es_letra		;7582   ; letra de verdad: el pitido
	call nc,0c8efh		;7585   ; -> f04 voz
	pop de			;7588
	pop ix		;7589
	call letra_boca		;758b   ; el objeto que habla
	ret c			;758e
	ld l,(ix+019h)		;758f   ; +0x19: su numero
	jp objeto_busca		;7592
letra_boca:		; A = 0x1D (habla) o 0x24 segun +0x0E; CF si no se anima
	call es_letra		;7595   ; letra?
	jr c,letra_boca2		;7598
	ld a,(ix+00eh)		;759a   ; +0x0E bit 2: no
	and 004h		;759d
	scf			;759f
	ret nz			;75a0
	ld h,0fdh		;75a1   ; bit 1: 0x1D
	and 002h		;75a3
	ld a,01dh		;75a5
	ret z			;75a7
letra_boca2:		; 0x24
	ld a,024h		;75a8   ; 0x24
	or a			;75aa
	ret			;75ab
es_letra:		; CF si D (byte alto) no esta entre 0x81 y 0xA0
	ld a,081h		;75ac   ; 0x81 o mas
	cp d			;75ae
	ccf			;75af
	ret c			;75b0
	ld a,0a0h		;75b1   ; 0xA0 o menos
	cp d			;75b3
	ret			;75b4
ventana_cuadro:		; la ventana IX segun su estado: 1 escribe, 2 nada, 3 0x76A6, 4 0x782C, 5 0x76AB; 6 o mas la abre
	ex af,af'			;75b5   ; A' = el parametro
	ld a,(ix+000h)		;75b6
	and 00fh		;75b9
	dec a			;75bb   ; 1: escribir
	jp z,ventana_escribe		;75bc
	dec a			;75bf   ; 2: nada
	ret z			;75c0
	dec a			;75c1   ; 3
	jp z,ventana_3		;75c2
	dec a			;75c5   ; 4
	jp z,ventana_4		;75c6
	dec a			;75c9   ; 5
	jp z,ventana_5		;75ca
	jp p,ventana_7		;75cd   ; 7 o mas
	ex af,af'			;75d0   ; 6: abre: +0x13 = A | 0x40, estado 0x81, letras de 10 x 8
	or 040h		;75d1
	ld (ix+013h),a		;75d3
	ld (ix+000h),081h		;75d6
	ld (ix+00ah),00ah		;75da
	ld (ix+00bh),008h		;75de
	ld (ix+006h),000h		;75e2   ; desplazamiento 0, sitio DE, tamano BC
	ld (ix+007h),000h		;75e6
	ld (ix+002h),e		;75ea
	ld (ix+003h),d		;75ed
	ld (ix+008h),c		;75f0
	ld (ix+009h),b		;75f3
	call texto_pon		;75f6   ; el texto HL
	call ventana_pixeles		;75f9
	ld a,(ix+013h)		;75fc   ; la columna de partida
	and 007h		;75ff
	ld (ix+00dh),a		;7601
	ld (ix+00ch),000h		;7604
	call ventana_valores		;7608   ; colores y velocidad (0x7610)
	call ventana_borra		;760b   ; la borra
	jr ventana_escribe		;760e
ventana_valores:		; +0x19 = 0xFF; velocidad 3; colores 7
	ld (ix+019h),0ffh		;7610   ; sin quien habla
	ld a,003h		;7614   ; 3
	ld (ix+011h),a		;7616
	ld (ix+010h),a		;7619
	ld (ix+015h),a		;761c
	ld a,007h		;761f   ; 7
	ld (ix+012h),a		;7621
	ld (ix+014h),a		;7624
	ret			;7627
ventana_tamano:		; tamano en pixeles y +0x16/+0x17
	call ventana_pixeles		;7628   ; 0x7636
	ld a,(ix+00fh)		;762b
	ld (ix+016h),a		;762e
	ld (ix+017h),008h		;7631
	ret			;7635
ventana_pixeles:		; +4 = C * ancho, +5 = B * alto
	push hl			;7636
	ld e,c			;7637   ; ancho
	ld h,(ix+00ah)		;7638
	call multiplica		;763b
	ld (ix+004h),l		;763e
	ld e,b			;7641   ; alto
	ld h,(ix+00bh)		;7642
	call multiplica		;7645
	ld (ix+005h),l		;7648
	pop hl			;764b
	ret			;764c
ventana_escribe:		; si la fila llego al final, borra; cada (+0x11 + velocidad) cuadros una palabra mas (0x76B4)
	ld a,(ix+00ch)		;764d   ; fila
	cp (ix+008h)		;7650
	call nc,ventana_borra		;7653
	ld a,(0db80h)		;7656   ; 0xDB80: de golpe
	and a			;7659
	jr nz,ventana_escribe2		;765a
	ld a,(ix+010h)		;765c   ; +0x10: cuenta
	ld hl,0dbbch		;765f
	cp (ix+011h)		;7662
	push af			;7665
	inc a			;7666
	add a,(hl)			;7667
	ld (ix+010h),a		;7668
	pop af			;766b
	ret c			;766c
	ld (ix+010h),a		;766d
ventana_escribe2:		; la palabra siguiente
	ld (ix+010h),000h		;7670   ; cuenta a 0
	ld h,(ix+00fh)		;7674   ; por donde va
	ld l,(ix+00eh)		;7677
	call texto		;767a   ; una palabra
	jp ventana_cuadro		;767d
texto_ff2b:		; 0xFF2B (fin de pagina): si venia de un nombre (0xFD00, +0x1A/+0x1B), vuelve al texto; si no, la ventana se para
	ld a,(ix+01bh)		;7680   ; +0x1B: dentro de un nombre
	or a			;7683
	jr z,texto_fin		;7684
	ld h,a			;7686   ; vuelve por donde iba
	ld l,(ix+01ah)		;7687
	ld (ix+00fh),h		;768a
	ld (ix+00eh),l		;768d
	ld (ix+01bh),000h		;7690   ; ya no
	ret			;7694
texto_fin:		; sin pausa y estado 2 (acabada)
	call pausa_0		;7695   ; pausa a 0
	ld (ix+000h),002h		;7698   ; estado 2
texto_pon:		; por donde va (+0x0E/+0x0F) = HL
	ld (ix+00fh),h		;769c   ; guarda
	ld (ix+00eh),l		;769f
	ret			;76a2
ventana_7:		; valores (0x7610) y 0x76A6
	call ventana_valores		;76a3   ; 0x7610
ventana_3:		; linea nueva (0x77B2)
	push hl			;76a6
	call texto_ff2d		;76a7   ; 0x77B2
	pop hl			;76aa
ventana_5:		; el texto HL y estado 0x81 (escribiendo)
	call texto_pon		;76ab   ; HL
	ld (ix+000h),081h		;76ae   ; 0x81
	jr ventana_escribe		;76b2

; ----------------------------------------------------------------------
; ===== EL INTERPRETE DE TEXTO: 0xFFxx codigos, 0xFDxx nombres, el resto Shift-JIS =====
; ----------------------------------------------------------------------
texto:		; lee la palabra de (HL): 0xFF -> 0x76E0, 0xFD -> 0x78A3 (nombre), 0x00 -> pausa, otra -> 0x7517 (letra)
	ld e,(hl)			;76b4
	inc hl			;76b5
	ld d,(hl)			;76b6
	inc hl			;76b7
	call crlf		;76b8   ; 0x0D0A = 0xFF25 (0x7895)
	ld a,d			;76bb   ; alto 0xFF: codigo
	cp 0ffh		;76bc
	jr z,L_76E0		;76be
	cp 0fdh		;76c0   ; 0xFD: nombre
	jp z,nombre		;76c2
	and a			;76c5   ; 0x00: pausa
	jr nz,texto_letra		;76c6
	inc a			;76c8   ; 0xDB7D = 1
	ld (0db7dh),a		;76c9
	jr texto_columna		;76cc
texto_letra:		; 0x7517
	call letra		;76ce   ; pinta
texto_columna:		; una columna mas; al llegar al ancho (+9), linea nueva (0x77BD)
	ld a,(ix+00dh)		;76d1   ; +0x0D
	inc a			;76d4
	ld (ix+00dh),a		;76d5
	cp (ix+009h)		;76d8   ; el ancho
	jp nc,linea_nueva		;76db
	jr texto_pon		;76de
L_76E0:
	ld a,e			;76e0   ; E - 0x25
	sub 025h		;76e1
	cp 030h		;76e3   ; 0x25-0x54 por la tabla; fuera, fin (0x7680)
	jr nc,texto_ff2b		;76e5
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
	call objeto_orden		;771a
	call texto_pon		;771d
	jp ventana_cuadro		;7720
texto_ff33:		; 0xFF33
	call lee_palabra		;7723   ; 0xFF33 a b: el sonido de la palabra (0xC7D2)
	push hl			;7726
	ex de,hl			;7727
	call 0c7d2h		;7728   ; -> f04 sonido_ix | 0xC7D2
	pop hl			;772b
	call texto_pon		;772c   ; sigue
	jp ventana_cuadro		;772f
texto_ff3c:		; 0xFF3C: borra la ventana (0x7869)
	call ventana_borra		;7732   ; 0x7869
	jp texto_pon		;7735
texto_ff36:		; 0xFF36: 0xB746 bit 0 y sigue
	push hl			;7738
	ld hl,0b746h		;7739   ; 0xB746
	set 0,(hl)		;773c
	pop hl			;773e
	call texto_pon		;773f   ; sigue
	jp ventana_cuadro		;7742
texto_ff3b:		; 0xFF3B a b: el byte de la direccion a = b (0x41D6); con 0xE0 en a, sale
	call lee_dos		;7745   ; DE = direccion, BC = valor
	push hl			;7748
	ex de,hl			;7749   ; (DE) = C
	ld (hl),c			;774a
	ex de,hl			;774b
	pop hl			;774c
	ld a,b			;774d   ; 0xE0: 0x41CB
	or a			;774e
	ld a,0e0h		;774f
	cp e			;7751
	jp z,sale_uno		;7752
	jp texto_pon		;7755   ; sigue
texto_ff39:		; 0xFF39: centra la linea (busca la 0xFF3A y calcula la columna)
	call linea_sig		;7758   ; linea nueva
	push hl			;775b
	push hl			;775c
	ld bc,02b3ah		;775d   ; hasta 0x2B o 0x3A
	call salta_hasta2		;7760
	pop de			;7763
	jr c,texto_ff39c		;7764
	sbc hl,de		;7766   ; cuantas letras
	ld a,l			;7768
	srl a		;7769
	dec a			;776b
	ld b,a			;776c
	ld a,(ix+009h)		;776d   ; (ancho - letras) / 2
	sub b			;7770
	jr nc,texto_ff39b		;7771
	xor a			;7773
texto_ff39b:		; / 2
	srl a		;7774   ; +0x0D
	ld (ix+00dh),a		;7776
texto_ff39c:		; sigue
	pop hl			;7779   ; HL
texto_ff3a:		; 0xFF3A: fin del centrado
	jp texto_pon		;777a
texto_ff35:		; 0xFF35: borra, guarda la ventana (0xB740-0xB744) y copia la de escribir (0xB680)
	call texto_pon		;777d   ; sigue
	call ventana_borra		;7780
	xor a			;7783   ; 0xB744 = 0
	ld (0b744h),a		;7784
	ld (0b740h),ix		;7787   ; 0xB740 = IX
	call texto_pon		;778b
	ld h,(ix+00fh)		;778e   ; 0xB742 = por donde va
	ld l,(ix+00eh)		;7791
	ld (0b742h),hl		;7794
	push ix		;7797   ; la ventana a 0xB680
	pop hl			;7799
	ld bc,00020h		;779a
	ld de,0b680h		;779d
	ldir		;77a0
	ld a,(0b693h)		;77a2   ; 0xB693 bit 3
	set 3,a		;77a5
	ld (0b693h),a		;77a7
texto_nada:		; 0xFF26-0xFF2A, 0xFF2C, 0xFF38: nada (ret)
	ret			;77aa
texto_ff34:		; 0xFF34: columna 0
	ld (ix+00dh),000h		;77ab   ; +0x0D = 0
	jp texto_pon		;77af
texto_ff2d:		; 0xFF2D: si la columna pasa del margen (+0x13), linea nueva
	ld a,(ix+013h)		;77b2   ; margen
	and 007h		;77b5
	cp (ix+00dh)		;77b7
	jp nc,texto_pon		;77ba
linea_nueva:		; sin pausa y la linea siguiente (0x77DE); salta una 0xFF25 detras
	call pausa_0		;77bd   ; pausa a 0
	call linea_sig		;77c0   ; 0x77DE
	ld e,(hl)			;77c3   ; la siguiente palabra
	inc hl			;77c4
	ld d,(hl)			;77c5
	dec hl			;77c6
	ld bc,0ff25h		;77c7   ; 0xFF25?
	call compara_debc		;77ca
	jp nz,texto_pon		;77cd
	inc hl			;77d0   ; salta
	inc hl			;77d1
	jp texto_pon		;77d2
texto_ff25:		; 0xFF25: salto de linea
	call pausa_0		;77d5   ; pausa a 0
	call linea_sig		;77d8
	jp texto_pon		;77db
linea_sig:		; columna = margen y una fila mas; al pasar del alto (+8), sube todo (0x77FB)
	ld a,(ix+013h)		;77de   ; margen
	and 007h		;77e1
	ld (ix+00dh),a		;77e3
	ld a,(ix+00ch)		;77e6   ; fila + 1
	inc a			;77e9
	cp (ix+008h)		;77ea
	jr nc,linea_sube		;77ed
	ld (ix+00ch),a		;77ef
	ret			;77f2
linea_sube:		; sube
	push hl			;77f3   ; 0x77FB
	call sube_texto		;77f4
	pop hl			;77f7
	jp texto_pon		;77f8
sube_texto:		; el texto de la ventana sube una fila (copia con el VDP) y la de abajo se borra
	ld e,(ix+002h)		;77fb   ; sitio
	ld d,(ix+003h)		;77fe
	push de			;7801
	call por_40		;7802   ; en pixeles
	ld b,(ix+005h)		;7805   ; tamano
	ld c,(ix+004h)		;7808
	ld d,(ix+00ah)		;780b
	push de			;780e
	ld a,c			;780f
	sub d			;7810
	ld c,a			;7811
	ld a,d			;7812
	push bc			;7813
	call 0ccbah		;7814   ; -> f04 copia_ventana | 0xCCBA
	pop bc			;7817
	pop hl			;7818
	pop de			;7819
	ld a,e			;781a   ; la de abajo
	add a,c			;781b
	ld e,a			;781c
	ld c,h			;781d
	jp rect_negro		;781e
ventana_guarda_estado:		; +0x18 = el estado y 0x84
	ld a,(ix+000h)		;7821   ; guarda
	ld (ix+018h),a		;7824
	ld (ix+000h),084h		;7827   ; 0x84
	ret			;782b
ventana_4:		; vuelve al estado guardado
	ld a,(ix+018h)		;782c   ; +0x18
	ld (ix+000h),a		;782f
	jr ventana_guarda_estado		;7832
texto_ff2e:		; 0xFF2E c: color c (guarda el de antes en +0x14)
	ld a,(ix+012h)		;7834   ; guarda
	ld (ix+014h),a		;7837
	ld a,(hl)			;783a   ; el nuevo
	inc hl			;783b
	inc hl			;783c
	ld (ix+012h),a		;783d
	jp texto_pon		;7840
texto_ff2f:		; 0xFF2F: el color de antes
	ld a,(ix+014h)		;7843   ; +0x14
	ld (ix+012h),a		;7846
	jp texto_pon		;7849
texto_ff30:		; 0xFF30 v: velocidad (4 - v) & 3 + 1 (guarda la de antes)
	ld a,(ix+011h)		;784c   ; guarda
	ld (ix+015h),a		;784f
	ld a,004h		;7852   ; 4 - v
	sub (hl)			;7854
	and 003h		;7855
	inc a			;7857
	inc hl			;7858
	inc hl			;7859
	ld (ix+011h),a		;785a
	jp texto_pon		;785d
texto_ff31:		; 0xFF31: la velocidad de antes
	ld a,(ix+015h)		;7860   ; +0x15
	ld (ix+011h),a		;7863
	jp texto_pon		;7866
ventana_borra:		; la ventana entera en negro (color 0x88) y columna y fila a 0
	push hl			;7869
	ld l,(ix+002h)		;786a   ; sitio y tamano
	ld h,(ix+003h)		;786d
	ld c,(ix+004h)		;7870
	ld b,(ix+005h)		;7873
	ld a,088h		;7876   ; 0x88
	ld d,000h		;7878
	call 0cdb7h		;787a   ; -> f04 vdp_rellena
	ld (ix+00dh),000h		;787d   ; a 0
	ld (ix+00ch),000h		;7881
	pop hl			;7885
L_7886:
	ret			;7886
rect_negro:		; rectangulo negro DE
	ld l,e			;7887   ; HL = DE
	ld h,d			;7888
	ld a,088h		;7889
	ld d,000h		;788b
	jp 0cdb7h		;788d   ; -> f04 vdp_rellena
pausa_0:		; 0xDB7D = 0
	xor a			;7890   ; 0
	ld (0db7dh),a		;7891
	ret			;7894
crlf:		; 0x0D0A -> 0xFF25
	push hl			;7895
	ld hl,00d0ah		;7896   ; 0x0D0A?
	or a			;7899
	sbc hl,de		;789a
	jr nz,L_78A1		;789c
	ld de,0ff25h		;789e   ; 0xFF25
L_78A1:
	pop hl			;78a1
	ret			;78a2
nombre:		; 0xFDxx: el nombre de quien habla (tabla de 0x700C) o, con 0xFD00, el texto de 0x6FF0
	push de			;78a3
	call texto_pon		;78a4   ; la columna y el estado se guardan
	pop de			;78a7
	ld a,e			;78a8   ; 0xFD00: el texto del protagonista (0x791B)
	or a			;78a9
	jp z,nombre_00		;78aa
	ld h,(ix+00fh)		;78ad   ; por donde va, estado y color
	ld l,(ix+00eh)		;78b0
	ld b,(ix+000h)		;78b3
	ld c,(ix+011h)		;78b6
	push hl			;78b9
	push bc			;78ba
	ld a,e			;78bb   ; +0x19 = quien habla
	ld (ix+019h),e		;78bc
	dec a			;78bf   ; 0x01-0x2E: la tabla de 0x700C
	cp 02eh		;78c0
	ld de,07077h		;78c2
	jr nc,nombre_pinta		;78c5
	ld de,0700ch		;78c7
	call tabla_de		;78ca
nombre_pinta:		; el nombre (byte de color y letras): con color, linea propia en ese color
	ex de,hl			;78cd   ; HL = el nombre
	ld a,(hl)			;78ce   ; 0xFF: sin nombre
	inc a			;78cf
	jr z,nombre_vuelve		;78d0
	ld a,(ix+014h)		;78d2   ; el color
	xor a			;78d5
	or (hl)			;78d6
	inc hl			;78d7
	ld (ix+014h),a		;78d8
	ld (ix+012h),a		;78db
	ld (ix+000h),003h		;78de   ; estado 3
	ld (ix+011h),000h		;78e2
	call texto_ff2d		;78e6   ; linea nueva
	ld (ix+00dh),000h		;78e9
	ld a,(ix+012h)		;78ed
	and 0f8h		;78f0
	or 005h		;78f2
	ld (ix+012h),a		;78f4
	call ventana_cuadro		;78f7   ; lo pinta
nombre_vuelve:		; el texto, el estado y el color de antes
	pop bc			;78fa   ; guarda
	pop hl			;78fb
	ld a,(ix+014h)		;78fc
	ld (ix+012h),a		;78ff
	ld (ix+00fh),h		;7902
	ld (ix+00eh),l		;7905
	ld (ix+000h),b		;7908
	ld (ix+011h),c		;790b
	ld a,(ix+013h)		;790e   ; la columna
	and 007h		;7911
	cp (ix+00dh)		;7913
	ret c			;7916
	ld (ix+00dh),a		;7917
	ret			;791a
nombre_00:		; 0xFD00: guarda por donde iba (+0x1A/+0x1B) y sigue en 0x6FF0 (el protagonista)
	ld (ix+01bh),h		;791b   ; guarda
	ld (ix+01ah),l		;791e
	ld hl,06ff0h		;7921   ; 0x6FF0
	jp texto_pon		;7924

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
	ld a,(0b701h)		;795d   ; variable 0x101E = el disco metido + 1
	inc a			;7960
	ld de,0101eh		;7961
	jp pon_variable		;7964
orden5c_7967:		; disco nuevo (0x7973) y 0xBD00 (0xFF bytes) a 0
	call disco_cambiado		;7967   ; 0x7973
	ld hl,0bd00h		;796a   ; 0xBD00
	ld bc,000ffh		;796d
	jp borra		;7970
disco_cambiado:		; si el disco metido no es el de antes (0xDBCB): sus textos a la VRAM (0xC5E2) y las listas fuera
	ld hl,0dbcbh		;7973   ; 0xDBCB
	ld a,(0b701h)		;7976
	cp (hl)			;7979
	ret z			;797a
	ld (hl),a			;797b
	call 0c5e2h		;797c   ; -> f04 textos_a_vram | los textos del disco nuevo
	jp listas_borra		;797f
L_7982:
	ld a,001h		;7982
	ld (0dbb7h),a		;7984   ; 0xDBB7 = 1: f0C
	ld a,00ch		;7987   ; fichero 0C en 0x9400
	ld bc,00400h		;7989
	ld hl,00000h		;798c
	ld de,09400h		;798f
	jp 0c36ah		;7992   ; -> f04 lee_fichero_sin_timi
orden5c_nada:		; ret
	ret			;7995
orden5c_ef0d:		; SIN LLAMADA: el sonido 0xEF0D
	ld hl,0ef0dh		;7996   ; 0xEF0D
	jp 0c88ch		;7999   ; -> f04 sonido
orden5c_ef0b:		; SIN LLAMADA: HL = 0xEF0B y dos nop
	ld hl,0ef0bh		;799c   ; 0xEF0B
	nop			;799f
	nop			;79a0
orden5c_ret:		; ret
	ret			;79a1
orden5c_negro:		; pantalla negra (0x79B0)
	call 0ccffh		;79a2   ; -> f04 pantalla_no | apagada
	jr pantalla_negra_m		;79a5
orden5c_negro2:		; pantalla negra, sin objetos y repinta
	call 0ccffh		;79a7   ; -> f04 pantalla_no | apagada
	call objetos_vacios		;79aa   ; sin objetos
	call repinta_todo		;79ad
pantalla_negra_m:		; sprites a 0, la pantalla de color 0x88 y encendida
	ld hl,07c00h		;79b0   ; 0xF800 a 0
	ld bc,00400h		;79b3
	ld a,000h		;79b6
	call 0cc52h		;79b8   ; -> f04 rellena_vram
	ld hl,00000h		;79bb   ; rectangulo
	ld bc,000ech		;79be
	ld a,088h		;79c1
	ld d,000h		;79c3
	call 0cdb7h		;79c5   ; -> f04 vdp_rellena
	call 0cd8eh		;79c8   ; -> f04 vdp_espera | espera al VDP
	jp 0cce9h		;79cb   ; -> f04 pantalla_si
orden5c_creditos:		; los creditos (0xC593)
	jp 0c593h		;79ce   ; -> f04 creditos
orden5c_602:		; variable 0x0602 = 1
	or 0afh		;79d1   ; A distinto de 0
	ld de,00602h		;79d3
	jp pon_variable		;79d6
orden5c_mira:		; 0xB5DD = 1 y 0xB51E = 2
	ld a,001h		;79d9   ; 0xB5DD
	ld (0b5ddh),a		;79db
	ld a,002h		;79de   ; 0xB51E
	ld (0b51eh),a		;79e0
	ret			;79e3
orden5c_dbc9_1:		; 0xDBC9 = 1
	ld a,001h		;79e4   ; 1
	jr orden5c_dbc9		;79e6
orden5c_dbc9_0:		; 0xDBC9 = 0
	xor a			;79e8   ; 0
orden5c_dbc9:		; 0xDBC9
	ld (0dbc9h),a		;79e9   ; guarda
orden5c_ret2:		; ret
	ret			;79ec
orden5c_d0e8:		; pantalla negra con la paleta (0xD0E8)
	jp 0d0e8h		;79ed   ; -> f04 pantalla_paleta
orden5c_nombre:		; lo escrito (0xB750) pasa a ser el nombre del protagonista (0x6FF0)
	ld hl,0b750h		;79f0   ; de 0xB750 al texto de 0x6FF0
	ld de,06ff0h		;79f3
	call copia_texto		;79f6
	call pon_ff2b		;79f9   ; fin
	ret			;79fc
orden5c_ret3:		; ret
	ret			;79fd
orden5c_mira2:		; la mira de f0C: 0xB5D9 = 1, 0xB51E = 1 y su caja (el recuadro en pixeles)
	xor a			;79fe   ; 0x6A6C
	ld (06a6ch),a		;79ff
	inc a			;7a02   ; en marcha
	ld (0b5d9h),a		;7a03
	ld (0b51eh),a		;7a06
	ld hl,(0b586h)		;7a09   ; esquina
	sla l		;7a0c
	sla l		;7a0e
	sla h		;7a10
	ld (0ba01h),hl		;7a12
	ld (0ba08h),hl		;7a15
	ld de,(0b588h)		;7a18   ; tamano
	sla e		;7a1c
	sla e		;7a1e
	sla d		;7a20
	ld (0ba03h),de		;7a22
	ret			;7a26
tecla_cifra:		; 0x7A33 = el byte de 0x7A73 + cifra
	ld e,a			;7a27   ; 0x7A73 + A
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


cursor_pon:		; con 0x7A33: los objetos 0x0D (y 0xDBCA = 1 si esta)
	jr c,cursor_quita		;7a34   ; CF: quitarlo
	ld a,(07a33h)		;7a36   ; el cursor
	or a			;7a39
	ret z			;7a3a
	push ix		;7a3b
	push hl			;7a3d
	ld l,00dh		;7a3e   ; el objeto 0x0D
	call objeto_busca		;7a40
	ld l,00dh		;7a43
	call L_6241		;7a45
	jr nz,cursor_pon2		;7a48
	ld a,001h		;7a4a
	ld (0dbcah),a		;7a4c
cursor_pon2:		; vuelve
	pop hl			;7a4f   ; HL
	pop ix		;7a50
	ret			;7a52
cursor_quita:		; si estaba (0xDBCA): fuera los objetos 0xB5 y 0x0D y el recuadro negro
	ld a,(0dbcah)		;7a53   ; 0xDBCA
	and a			;7a56
	ret z			;7a57
	xor a			;7a58   ; 0
	ld (0dbcah),a		;7a59
	push ix		;7a5c
	push hl			;7a5e
	ld l,0b5h		;7a5f   ; 0xB5
	call objetos_quita_n		;7a61
	call objeto_d_fuera		;7a64
	ld l,00dh		;7a67
	call objetos_quita_n		;7a69
	call negro_b000		;7a6c   ; negro
	pop hl			;7a6f
	pop ix		;7a70
	ret			;7a72

; ----------------------------------------------------------------------
; DATOS cifras_cursor: la posicion del cursor de cada cifra 0-9 (10 bytes)
;   0x7a73..0x7a7d  (10 bytes)
DATA_cifras_cursor:
	defb 089h,08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h	; 7a73  ..........

; ======================================================================
; CODIGO 0x7a7d..0x7afd  (128 bytes)
; ======================================================================


tecla_escribe:		; la tecla pulsada (0x7AB0) en Shift-JIS: L = el byte bajo y H = 0x83 (katakana); '?' = cancelar; con SHIFT, la siguiente
	xor a			;7a7d   ; 0x7A33 = 0
	ld (07a33h),a		;7a7e
	call tecla_lee		;7a81
	ret c			;7a84
	cp 03fh		;7a85   ; '?': CF
	scf			;7a87
	ret z			;7a88
	call tecla_shift		;7a89   ; con SHIFT (0x7A9A)
	ld l,a			;7a8c
	ld h,083h		;7a8d
	push af			;7a8f
	sub 030h		;7a90   ; cifra?
	cp 00ah		;7a92
	call c,tecla_cifra		;7a94
	pop af			;7a97
	or a			;7a98
	ret			;7a99
tecla_shift:		; con la tecla de mayusculas (0xDB6C), A + 1 (y la tercera, 0x23)
	ld b,a			;7a9a   ; 0xDB6C bit 0
	ld a,(0db6ch)		;7a9b
	bit 0,a		;7a9e
	ld a,b			;7aa0
	ret z			;7aa1
	inc l			;7aa2
	jr nz,tecla_shift2		;7aa3
	dec a			;7aa5
	ret			;7aa6
tecla_shift2:		; la tercera de la tabla: 0x23
	ld e,a			;7aa7   ; tercera?
	ld a,l			;7aa8
	cp 003h		;7aa9
	ld a,e			;7aab
	ret nz			;7aac
	ld a,023h		;7aad
	ret			;7aaf
tecla_lee:		; la primera tecla nueva de la matriz (0xDB71 hacia atras): B = fila * 8 + columna, y su letra de la tabla segun el modo
	ld hl,0db71h		;7ab0   ; la ultima fila
	xor a			;7ab3
	ld b,009h		;7ab4
tecla_lee2:		; una fila
	ld a,(hl)			;7ab6   ; nuevas
	dec hl			;7ab7
	dec hl			;7ab8
	or a			;7ab9
	jr nz,tecla_lee3		;7aba
	djnz tecla_lee2		;7abc
	xor a			;7abe   ; ninguna: CF
	scf			;7abf
	ret			;7ac0
tecla_lee3:		; la columna
	ld c,b			;7ac1   ; fila
	dec c			;7ac2
	ld b,008h		;7ac3
tecla_lee4:		; el bit
	rlca			;7ac5   ; rota
	jr c,tecla_lee5		;7ac6
	djnz tecla_lee4		;7ac8
	scf			;7aca
	ret			;7acb
tecla_lee5:		; fila * 8 + columna; las tablas: alfabeto (0x7AFD/0x7B45), o kana (0xB880 bit 3) JIS (0x7B8D/0x7BD5) o 50 sonidos (0xFCAD: 0x7C1D/0x7C65)
	dec b			;7acc   ; indice
	ld a,c			;7acd
	add a,a			;7ace
	add a,a			;7acf
	add a,a			;7ad0
	add a,b			;7ad1
	ld b,a			;7ad2
	ld a,(0b880h)		;7ad3   ; 0xB880 bit 3: kana
	bit 3,a		;7ad6
	ld hl,07afdh		;7ad8
	ld de,07b45h		;7adb
	jr z,tecla_lee6		;7ade
	ld a,(0fcadh)		;7ae0   ; 0xFCAD: la disposicion del teclado
	and a			;7ae3
	ld hl,07b8dh		;7ae4
	ld de,07bd5h		;7ae7
	jr z,tecla_lee6		;7aea
	ld hl,07c1dh		;7aec
	ld de,07c65h		;7aef
tecla_lee6:		; A = la letra, L = la otra tabla
	push de			;7af2   ; la primera tabla
	ld e,b			;7af3
	ld d,000h		;7af4
	add hl,de			;7af6
	ld a,(hl)			;7af7
	pop hl			;7af8   ; la segunda
	add hl,de			;7af9
	ld l,(hl)			;7afa
	or a			;7afb
	ret			;7afc

; ----------------------------------------------------------------------
; DATOS teclas: 6 tablas de 72 bytes (una por fila y columna de la matriz):
;   letras y kana de cada tecla, con y sin SHIFT (432 bytes)
;   0x7afd..0x7cad  (432 bytes)
DATA_teclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; 7afd  01234567
	defb 038h,039h,023h,03fh,03fh,03fh,03fh,03fh	; 7b05  89#?????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b0d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b15  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b1d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b25  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b2d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,008h,03fh,00dh	; 7b35  ?????.?.
	defb 03fh,0f0h,03fh,008h,03fh,03fh,03fh,03fh	; 7b3d  ?.?.????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b45  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b4d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b55  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b5d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b65  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b6d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b75  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b7d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7b85  ????????
	defb 0bdh,091h,093h,095h,097h,099h,0b9h,0bah	; 7b8d  ........
	defb 0bbh,0bch,0d9h,0dah,0dbh,0dch,0ddh,0d2h	; 7b95  ........
	defb 021h,026h,0d8h,0dfh,099h,0e3h,0a4h,0b7h	; 7b9d  !&......
	defb 0b3h,0a8h,09eh,0aah,0ach,0cdh,0c4h,0ceh	; 7ba5  ........
	defb 0d0h,0d1h,0d6h,0d4h,0c7h,0cah,09ah,0a0h	; 7bad  ........
	defb 0a6h,0a2h,0c1h,0b5h,09ch,0b0h,0beh,0aeh	; 7bb5  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7bbd  ????????
	defb 03fh,03fh,03fh,03fh,03fh,008h,03fh,00dh	; 7bc5  ?????.?.
	defb 03fh,0f0h,03fh,008h,03fh,03fh,03fh,03fh	; 7bcd  ?.?.????
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h	; 7bd5  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7bdd  ........
	defb 002h,000h,0ffh,000h,000h,000h,001h,001h	; 7be5  ........
	defb 0ffh,001h,001h,001h,001h,000h,001h,000h	; 7bed  ........
	defb 000h,000h,0ffh,0ffh,001h,059h,001h,001h	; 7bf5  .....Y..
	defb 001h,001h,001h,001h,001h,001h,001h,001h	; 7bfd  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7c05  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7c0d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7c15  ........
	defb 0dfh,0bbh,0c4h,091h,095h,097h,099h,0d4h	; 7c1d  ........
	defb 0d6h,0d8h,0cah,0c7h,023h,021h,026h,0dch	; 7c25  ....#!&.
	defb 0a0h,0d0h,0bch,0dbh,0d1h,0ddh,0b0h,0a2h	; 7c2d  ........
	defb 0ach,0a6h,093h,0beh,09ch,09eh,0bah,0cdh	; 7c35  ........
	defb 0bdh,0dah,0d2h,0ceh,0d9h,0aah,0aeh,0a8h	; 7c3d  ........
	defb 0b7h,09ah,0b9h,0c1h,0b5h,0a4h,0e3h,0b3h	; 7c45  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,03fh	; 7c4d  ????????
	defb 03fh,03fh,03fh,03fh,03fh,008h,03fh,00dh	; 7c55  ?????.?.
	defb 03fh,0f0h,03fh,008h,03fh,03fh,03fh,03fh	; 7c5d  ?.?.????
	defb 000h,000h,001h,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c65  ........
	defb 0ffh,0ffh,059h,001h,000h,002h,000h,000h	; 7c6d  ..Y.....
	defb 001h,000h,000h,000h,000h,000h,001h,001h	; 7c75  ........
	defb 001h,001h,0ffh,001h,001h,001h,000h,000h	; 7c7d  ........
	defb 000h,000h,000h,000h,000h,001h,001h,001h	; 7c85  ........
	defb 001h,001h,000h,001h,001h,001h,000h,0ffh	; 7c8d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7c95  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7c9d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7ca5  ........

; ======================================================================
; CODIGO 0x7cad..0x7cc3  (22 bytes)
; ======================================================================


es_dakuten:		; Z si A esta en la lista de 0x7CC3 (20 kana que admiten el signo de 0x21)
	push hl			;7cad
	ld hl,07cc3h		;7cae   ; 0x7CC3
	ld bc,00014h		;7cb1
	cpir		;7cb4
	pop hl			;7cb6
	ret			;7cb7
es_handakuten:		; Z si A esta en la lista de 0x7CD7 (5 kana)
	push hl			;7cb8
	ld hl,07cd7h		;7cb9   ; 0x7CD7
	ld bc,00005h		;7cbc
	cpir		;7cbf
	pop hl			;7cc1
	ret			;7cc2

; ----------------------------------------------------------------------
; DATOS kana_dakuten: los 20 kana que admiten dakuten (20 bytes)
;   0x7cc3..0x7cd7  (20 bytes)
DATA_kana_dakuten:
	defb 04ah,04ch,04eh,050h,052h,054h,056h,058h,05ah,05ch,05eh,060h,063h,065h,067h,06eh	; 7cc3  JLNPRTVXZ\^`cegn
	defb 071h,074h,077h,07ah	; 7cd3

; ----------------------------------------------------------------------
; DATOS kana_handakuten: los 5 kana que admiten handakuten (5 bytes)
;   0x7cd7..0x7cdc  (5 bytes)
DATA_kana_handakuten:
	defb 06eh,071h,074h,077h,07ah	; 7cd7

; ----------------------------------------------------------------------
; DATOS relleno_7CDC: 0x00 repetido; nadie lo lee (2 bytes)
;   0x7cdc..0x7cde  (2 bytes)
DATA_relleno_7CDC:
	defb 000h,000h	; 7cdc

; ======================================================================
; CODIGO 0x7cde..0x7d52  (116 bytes)
; ======================================================================


disparos_m:		; como f0C 0x9637: mueve los 3 disparos; CF si alguno sigue
	xor a			;7cde   ; ninguno
	ld (0d200h),a		;7cdf
	ld ix,0ba1eh		;7ce2   ; 3
	ld b,003h		;7ce6
disparos_m2:		; uno
	push bc			;7ce8
	call disparo_m		;7ce9   ; 0x7CFB
	pop bc			;7cec
	ld de,00018h		;7ced   ; +0x18
	add ix,de		;7cf0
	djnz disparos_m2		;7cf2
	ld a,(0d200h)		;7cf4   ; alguno?
	and a			;7cf7
	ret z			;7cf8
	scf			;7cf9
	ret			;7cfa
disparo_m:		; un disparo: cuadros, vida, dibujo de 0x7D52
	ld a,(ix+000h)		;7cfb   ; activo?
	and a			;7cfe
	ret z			;7cff
	ld a,001h		;7d00
	ld (0d200h),a		;7d02
	dec (ix+002h)		;7d05   ; cuadros
	ret nz			;7d08
	dec (ix+005h)		;7d09   ; vida
	jr z,disparo_m_fin		;7d0c
	ld a,(ix+005h)		;7d0e   ; el ultimo paso: +0x16
	cp 001h		;7d11
	jr nz,disparo_m_dibujo		;7d13
	ld (ix+016h),001h		;7d15
disparo_m_dibujo:		; el dibujo del paso al sprite
	ld a,(ix+005h)		;7d19   ; 0x7D52 + paso
	ld de,07d52h		;7d1c
	call suma_de_a		;7d1f
	ld a,(ix+001h)		;7d22   ; su atributo
	add a,a			;7d25
	ld hl,07b01h		;7d26
	call suma_hl_a		;7d29
	ld a,(de)			;7d2c
	ld bc,00001h		;7d2d
	call 0cc52h		;7d30   ; -> f04 rellena_vram
	ld (ix+002h),001h		;7d33
	ret			;7d37
disparo_m_fin:		; fuera
	ld a,(ix+001h)		;7d38   ; el atributo
	add a,a			;7d3b
	ld hl,07b00h		;7d3c
	call suma_hl_a		;7d3f
	ld a,0e0h		;7d42   ; y = 0xE0
	ld bc,00001h		;7d44
	call 0cc52h		;7d47   ; -> f04 rellena_vram
	xor a			;7d4a   ; libre
	ld (ix+000h),a		;7d4b
	ld (ix+016h),a		;7d4e
	ret			;7d51

; ----------------------------------------------------------------------
; DATOS disparo_dibujos: los dibujos de cada paso (5 bytes)
;   0x7d52..0x7d57  (5 bytes)
DATA_disparo_dibujos:
	defb 000h,090h,08ch,088h,084h	; 7d52

; ======================================================================
; CODIGO 0x7d57..0x7dfd  (166 bytes)
; ======================================================================


dispara_m:		; como f0C 0x96B0: cifras 1-9 o U I O / J K L
	ld a,(0ba00h)		;7d57   ; la mira a la vista?
	and a			;7d5a
	ret z			;7d5b
	ld a,(0db15h)		;7d5c   ; cifras
	sub 031h		;7d5f
	cp 009h		;7d61
	ld c,a			;7d63
	jr c,dispara_m2		;7d64
	ld a,(0db15h)		;7d66   ; letras
	cp 04fh		;7d69
	ld c,005h		;7d6b
	jr z,dispara_m2		;7d6d
	dec c			;7d6f
	cp 049h		;7d70
	jr z,dispara_m2		;7d72
	dec c			;7d74
	cp 055h		;7d75
	jr z,dispara_m2		;7d77
	dec c			;7d79
	cp 04ch		;7d7a
	jr z,dispara_m2		;7d7c
	dec c			;7d7e
	cp 04bh		;7d7f
	jr z,dispara_m2		;7d81
	dec c			;7d83
	cp 04ah		;7d84
	ret nz			;7d86
dispara_m2:		; C = casilla + 1: un disparo libre, cuenta, sonido y sprite
	inc c			;7d87   ; + 1
	call disparo_libre_m		;7d88   ; libre?
	ret c			;7d8b
	call cuenta_disparos_m		;7d8c   ; cuenta
	call sonido_disparo		;7d8f   ; sonido
	ld b,e			;7d92
	ld a,c			;7d93   ; los 6 bytes de la casilla (0x7EE2)
	add a,a			;7d94
	ld d,a			;7d95
	add a,a			;7d96
	add a,d			;7d97
	ld de,07ee2h		;7d98
	call suma_de_a		;7d9b
	push hl			;7d9e
	pop ix		;7d9f
	ld (hl),c			;7da1   ; numero, 0, 1
	inc hl			;7da2
	ld (hl),000h		;7da3
	inc hl			;7da5
	ld (hl),001h		;7da6
	inc hl			;7da8
	ld a,(de)			;7da9   ; la caja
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
	ld a,(de)			;7dbd   ; y, x
	ld (ix+007h),a		;7dbe
	ld (07dfdh),a		;7dc1
	inc de			;7dc4
	ld a,(de)			;7dc5
	ld (ix+009h),a		;7dc6
	ld (07dfeh),a		;7dc9
	ld (ix+005h),004h		;7dcc   ; vida 4
	ld (ix+002h),001h		;7dd0
	ld (ix+001h),b		;7dd4
	ld a,b			;7dd7   ; el atributo
	add a,a			;7dd8
	ld de,07b00h		;7dd9
	call suma_de_a		;7ddc
	ld hl,07dfdh		;7ddf
	ld bc,00004h		;7de2
	call 0cc3ch		;7de5   ; -> f04 ram_a_vram
	ld a,(ix+001h)		;7de8   ; los colores
	add a,a			;7deb
	add a,a			;7dec
	add a,a			;7ded
	ld hl,07a00h		;7dee
	call suma_hl_a		;7df1
	ld a,(07e00h)		;7df4
	ld bc,00010h		;7df7
	jp 0cc52h		;7dfa   ; -> f04 rellena_vram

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


sonido_disparo:		; el sonido 2 de la tabla de 0xD139
	ld a,002h		;7e01   ; 2
	push de			;7e03
	push bc			;7e04
	push ix		;7e05
	push hl			;7e07
	add a,a			;7e08
	ld hl,0d139h		;7e09   ; la peticion
	call suma_hl_a		;7e0c
	ld a,(hl)			;7e0f
	inc hl			;7e10
	ld h,(hl)			;7e11
	ld l,a			;7e12
	call 0c88ch		;7e13   ; -> f04 sonido
	pop hl			;7e16
	pop ix		;7e17
	pop bc			;7e19
	pop de			;7e1a
	ret			;7e1b
explosiones:		; cada cuadro, los objetos 0x47 (disparos del enemigo que se acercan): se pintan con sprites y, si llegan, dano
	xor a			;7e1c   ; 0x7E3B y 0xB5AB a 0
	ld (07e3bh),a		;7e1d
	ld (0b5abh),a		;7e20
	ld ix,08e00h		;7e23   ; 15
	ld b,00fh		;7e27
explosiones2:		; uno
	ld a,(ix+000h)		;7e29   ; 0x47?
	cp 047h		;7e2c
	push bc			;7e2e
	call z,explosion		;7e2f
	pop bc			;7e32
	ld de,00020h		;7e33
	add ix,de		;7e36
	djnz explosiones2		;7e38
	ld a,000h		;7e3a   ; (automodificado) alguno: a la VRAM
	and a			;7e3c
	ret z			;7e3d
	jp sprites_a_vram		;7e3e
explosion:		; la primera vez borra los sprites; un cuadro menos; al acabar, dano 0x30 y 0xB5A5 = 1
	ld a,(07e3bh)		;7e41   ; la primera
	and a			;7e44
	call z,sprites_borra		;7e45
	ld a,001h		;7e48   ; 0x7E3B = 1
	ld (07e3bh),a		;7e4a
	dec (ix+00dh)		;7e4d   ; +0x0D
	jr nz,explosion2		;7e50
	ld (ix+000h),000h		;7e52   ; llego: dano
	call dano_30		;7e56
	ld a,001h		;7e59
	ld (0b5a5h),a		;7e5b
	ret			;7e5e
explosion2:		; crece: la caja se abre por los dos lados (+0x19, +0x1A)
	ld a,001h		;7e5f   ; 0xB5AB = 1
	ld (0b5abh),a		;7e61
	ld a,(ix+002h)		;7e64   ; x - paso
	sub (ix+019h)		;7e67
	ld (ix+002h),a		;7e6a
	ld a,(ix+001h)		;7e6d   ; y - paso
	sub (ix+01ah)		;7e70
	ld (ix+001h),a		;7e73
	ld a,(ix+004h)		;7e76   ; ancho + 2 pasos
	add a,(ix+019h)		;7e79
	add a,(ix+019h)		;7e7c
	ld (ix+004h),a		;7e7f
	ld a,(ix+003h)		;7e82   ; alto + 2 pasos
	add a,(ix+01ah)		;7e85
	add a,(ix+01ah)		;7e88
	ld (ix+003h),a		;7e8b
	ld a,(0b5a9h)		;7e8e   ; 0xB5A9: no se pinta
	and a			;7e91
	ret nz			;7e92
	ld e,(ix+002h)		;7e93   ; el rectangulo con sprites
	ld d,(ix+001h)		;7e96
	ld c,(ix+004h)		;7e99
	ld b,(ix+003h)		;7e9c
	xor a			;7e9f
	jp sprites_rect		;7ea0
explosion_color:		; con explosiones y sin 0xB5A9, sprites de color 0x0E
	ld a,(0b5a9h)		;7ea3   ; 0xB5A9
	and a			;7ea6
	ret nz			;7ea7
	ld a,(0b5abh)		;7ea8   ; 0xB5AB
	and a			;7eab
	ret nz			;7eac
	ld a,00eh		;7ead
	jp sprites_color		;7eaf
disparos_acaban:		; los 3 disparos al ultimo cuadro y 0x7CDE
	push ix		;7eb2
	ld ix,0ba1eh		;7eb4   ; 3
	ld b,003h		;7eb8
	ld de,00018h		;7eba
disparos_acaban2:		; uno
	ld (ix+002h),001h		;7ebd   ; 1 y 1
	ld (ix+005h),001h		;7ec1
	add ix,de		;7ec5
	djnz disparos_acaban2		;7ec7
	call disparos_m		;7ec9
	pop ix		;7ecc
	ret			;7ece
cuenta_disparos_m:		; con f07 en el estado 7-9, 0xB5A2 + 1 en BCD
	ld a,(093c4h)		;7ecf   ; 0x93C4
	cp 007h		;7ed2
	jr z,cuenta_disparos_m2		;7ed4
	cp 008h		;7ed6
	jr z,cuenta_disparos_m2		;7ed8
	cp 009h		;7eda
	ret nz			;7edc
cuenta_disparos_m2:		; + 1
	ld a,(0b5a2h)		;7edd   ; BCD
	add a,001h		;7ee0
	daa			;7ee2
	ret z			;7ee3
	ld (0b5a2h),a		;7ee4
	ret			;7ee7

; ----------------------------------------------------------------------
; DATOS casillas_disparo (tramo): 6 bytes por casilla (1-9): caja y posicion
;   del disparo (60 bytes)
;   0x7ee8..0x7f1e  (54 bytes)  de 0x7ee2..0x7f1e (60 bytes)
DATA_casillas_disparo_7EE8:
	defb 02ah,000h,012h,01eh,054h,018h	; 7ee8
	defb 02ah,022h,012h,014h,054h,048h	; 7eee
	defb 02ah,03ah,012h,01eh,054h,078h	; 7ef4
	defb 016h,000h,010h,01eh,02ch,018h	; 7efa
	defb 016h,022h,010h,014h,02ch,048h	; 7f00
	defb 016h,03ah,010h,01eh,02ch,078h	; 7f06
	defb 000h,000h,012h,01eh,004h,018h	; 7f0c
	defb 000h,022h,012h,014h,004h,048h	; 7f12
	defb 000h,03ah,012h,01eh,004h,078h	; 7f18

; ======================================================================
; CODIGO 0x7f1e..0x7fe6  (200 bytes)
; ======================================================================


disparos_tocan:		; los disparos contra los blancos (0x7F31); variable 0x0801 = ningun blanco 0xD9/0x20 vivo
	call disparos_tocan2		;7f1e   ; 0x7F31
	call blancos_vivos		;7f21   ; 0x7FBE
	ccf			;7f24
	sbc a,a			;7f25
	push af			;7f26
	ld de,00801h		;7f27   ; 0x0801
	call pon_variable		;7f2a
	pop af			;7f2d
	ret z			;7f2e
	jr blanco_tocado		;7f2f
disparos_tocan2:		; los 3 disparos en su ultimo paso
	ld ix,0ba1eh		;7f31   ; 3
	ld b,003h		;7f35
disparos_tocan3:		; uno
	ld a,(ix+016h)		;7f37   ; +0x16
	and a			;7f3a
	call nz,disparo_blancos		;7f3b
	ld de,00018h		;7f3e
	add ix,de		;7f41
	djnz disparos_tocan3		;7f43
	ret			;7f45
disparo_blancos:		; los 15 objetos blanco (+0x1D bit 4)
	ld iy,08e00h		;7f46   ; 15
	ld c,00fh		;7f4a
disparo_blancos2:		; uno
	push bc			;7f4c
	bit 4,(iy+01dh)		;7f4d   ; blanco?
	call nz,disparo_toca		;7f51
	ld de,00020h		;7f54
	add iy,de		;7f57
	pop bc			;7f59
	dec c			;7f5a
	jr nz,disparo_blancos2		;7f5b
	ret			;7f5d
disparo_toca:		; si cae en su caja (y no estaba tocado)
	bit 3,(iy+01dh)		;7f5e   ; tocado
	ret nz			;7f62
	ld a,(iy+002h)		;7f63   ; caja en pixeles
	inc a			;7f66
	add a,a			;7f67
	add a,a			;7f68
	ld l,a			;7f69
	ld a,(iy+001h)		;7f6a   ; x
	add a,a			;7f6d
	add a,a			;7f6e
	ld h,a			;7f6f
	ld a,(iy+004h)		;7f70   ; ancho
	dec a			;7f73
	dec a			;7f74
	add a,a			;7f75
	add a,a			;7f76
	ld e,a			;7f77
	ld a,(iy+003h)		;7f78   ; alto
	add a,a			;7f7b
	add a,a			;7f7c
	ld d,a			;7f7d
	ld a,e			;7f7e   ; horizontal
	add a,(ix+014h)		;7f7f
	ld c,a			;7f82
	ld a,e			;7f83
	add a,l			;7f84
	sub (ix+012h)		;7f85
	ld b,a			;7f88
	ld a,c			;7f89
	sub b			;7f8a
	ret c			;7f8b
	ld a,d			;7f8c   ; vertical
	add a,(ix+015h)		;7f8d
	ld c,a			;7f90
	ld a,d			;7f91
	add a,h			;7f92
	sub (ix+013h)		;7f93
	ld b,a			;7f96
	ld a,c			;7f97
	sub b			;7f98
	ret c			;7f99
blanco_tocado:		; tocado: +0x0D = 1; segun su numero (+0x13): 8 -> variable 0x0803 y dano, 0x0D -> dano, otro -> 0x0802
	set 3,(iy+01dh)		;7f9a   ; bit 3
	ld (iy+00dh),001h		;7f9e
	ld a,(iy+013h)		;7fa2   ; numero
	cp 008h		;7fa5
	jr z,blanco_tocado8		;7fa7
	cp 00dh		;7fa9
	jr z,blanco_dano		;7fab
	ld a,001h		;7fad   ; variable 0x0802
	ld de,00802h		;7faf
	jp pon_variable		;7fb2
blanco_tocado8:		; variable 0x0803
	ld de,00803h		;7fb5   ; 0x0803
	call pon_variable		;7fb8
blanco_dano:		; dano 0x30
	jp dano_30		;7fbb   ; dano
blancos_vivos:		; CF si hay algun objeto de numero 0xD9 o 0x20 (C = cuantos)
	ld iy,08e00h		;7fbe   ; 15
	ld bc,00f00h		;7fc2
	ld de,00020h		;7fc5
blancos_vivos2:		; uno
	ld a,(iy+000h)		;7fc8   ; activo?
	or a			;7fcb
	jr z,blancos_vivos3		;7fcc
	ld a,(iy+013h)		;7fce   ; numero
	cp 0d9h		;7fd1
	call z,cuenta_c		;7fd3
	cp 020h		;7fd6
	call z,cuenta_c		;7fd8
blancos_vivos3:		; el siguiente
	add iy,de		;7fdb   ; +0x20
	djnz blancos_vivos2		;7fdd
	ld a,c			;7fdf   ; alguno?
	or a			;7fe0
	ret z			;7fe1
	scf			;7fe2
	ret			;7fe3
cuenta_c:		; C + 1
	inc c			;7fe4   ; uno mas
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
