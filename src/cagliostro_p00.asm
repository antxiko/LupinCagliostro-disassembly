; ==========================================================================
; LUPIN III - CAGLIOSTRO NO SHIRO - Toho (1987) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 00 (en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del cartucho: "AB", INIT = 0x4048 y STATEMENT,
;   DEVICE, TEXT y reservado a 0
;   0x4000..0x4010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,048h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  ABH@............

; ======================================================================
; CODIGO 0x4010..0x415b  (331 bytes)
; ======================================================================


L_4010:
	di			;4010
	ld a,(0c183h)		;4011
	or a			;4014
	jr z,L_4043		;4015
	ld (0c184h),a		;4017
	xor a			;401a
	ld (0c183h),a		;401b
	call L_45CF		;401e
	call 09c13h		;4021
	call L_45D3		;4024
	ld a,(0c184h)		;4027
	ld (0c183h),a		;402a
	cp 002h		;402d
	jr z,L_4043		;402f
	xor a			;4031
	ld (0c183h),a		;4032
	call L_45F6		;4035
	call L_49B3		;4038
	call L_4DAE		;403b
	ld a,001h		;403e
	ld (0c183h),a		;4040
L_4043:
	call L_418E		;4043
	ei			;4046
	ret			;4047
L_4048:
	ld sp,0c140h		;4048
	ld b,010h		;404b
	xor a			;404d
	ld de,00000h		;404e
L_4051:
	call L_4475		;4051
	inc d			;4054
	djnz L_4051		;4055
	xor a			;4057
	ld (0c183h),a		;4058
	ld (0f3dbh),a		;405b
	ld a,0c3h		;405e
	ld (0fd9fh),a		;4060
	ld hl,L_4010		;4063
	ld (0fda0h),hl		;4066
	ld a,005h		;4069
	ld (0fcafh),a		;406b
	call L_468F		;406e
	call 00138h		;4071   ; BIOS RSLREG - Reads the primary slot register
	rrca			;4074
	rrca			;4075
	and 003h		;4076
	ld c,a			;4078
	ld b,000h		;4079
	ld hl,0fcc1h		;407b
	add hl,bc			;407e
	ld c,a			;407f
	ld a,(hl)			;4080
	and 080h		;4081
	or c			;4083
	ld c,a			;4084
	inc hl			;4085
	inc hl			;4086
	inc hl			;4087
	inc hl			;4088
	ld a,(hl)			;4089
	and 00ch		;408a
	or c			;408c
	ld hl,08000h		;408d
	call 00024h		;4090   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;4093
	ld a,001h		;4094
	ld (0687fh),a		;4096
	ld a,002h		;4099
	ld (0707fh),a		;409b
	ld hl,0c180h		;409e
	ld bc,02e80h		;40a1
	call L_45B5		;40a4
	call L_45E3		;40a7
	call L_4449		;40aa
	call 09b71h		;40ad
	call L_45CF		;40b0
	ld hl,0b000h		;40b3
	call 09b68h		;40b6
	call L_4D78		;40b9
	ld a,001h		;40bc
	ld (0c183h),a		;40be
	ei			;40c1
	ld hl,00000h		;40c2
	ld (0e16bh),hl		;40c5
	ld l,002h		;40c8
	ld (0e169h),hl		;40ca
L_40CD:
	ld hl,0e1a9h		;40cd
	ld bc,0002eh		;40d0
	call L_45B5		;40d3
	ld a,002h		;40d6
	ld (0e171h),a		;40d8
	ld (0e167h),a		;40db
	ld a,001h		;40de
	ld (0e1c3h),a		;40e0
	ld (0e1c7h),a		;40e3
	call L_43BC		;40e6
	ld hl,0e39ah		;40e9
	ld bc,00030h		;40ec
	call L_45B5		;40ef
	ld hl,00000h		;40f2
	ld (0e163h),hl		;40f5
	ld (0e165h),hl		;40f8
	ld (0e16dh),hl		;40fb
	ld hl,00006h		;40fe
	ld (0e16fh),hl		;4101
	call L_4721		;4104
	xor a			;4107
	ld (0e3d6h),a		;4108
	ld (0e168h),a		;410b
	ld (0e18bh),a		;410e
	ld (0e18eh),a		;4111
	ld (0dab1h),a		;4114
	ld (0dedbh),a		;4117
	ld (0e1a6h),a		;411a
	ld (0e1a7h),a		;411d
	ld (0e22dh),a		;4120
	call L_4415		;4123
L_4126:
	call L_4A47		;4126
	ld a,(0dab1h)		;4129
	or a			;412c
	jr nz,L_413F		;412d
	ld a,(0dedbh)		;412f
	or a			;4132
	jr nz,L_413A		;4133
	call L_41A1		;4135
	jr L_4126		;4138
L_413A:
	call L_41B8		;413a
	jr L_4126		;413d
L_413F:
	ld a,(0daafh)		;413f
	or a			;4142
	jp nz,L_41CB		;4143
	ld a,(0daaeh)		;4146
	or a			;4149
	jr z,L_4151		;414a
	call L_41D1		;414c
	jr L_4126		;414f
L_4151:
	call 09b71h		;4151
	ld a,(0dab1h)		;4154
	dec a			;4157
	call L_447D		;4158

; ----------------------------------------------------------------------
; DATOS tabla_415B: Tabla en linea de 8 saltos (call de p00:4158): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x415b..0x416b  (16 bytes)
DATA_tabla_415B:
	defb 06bh,041h,070h,041h,075h,041h,07ah,041h,07fh,041h,084h,041h,089h,041h,008h,042h	; 415b  kApAuAzA.A.A.A.B

; ======================================================================
; CODIGO 0x416b..0x44e4  (889 bytes)
; ======================================================================


L_416B:
	call L_42AF		;416b
	jr $-72		;416e
L_4170:
	call L_42CF		;4170
	jr $-77		;4173
L_4175:
	call L_42DB		;4175
	jr $-82		;4178
L_417A:
	call L_42EC		;417a
	jr $-87		;417d
L_417F:
	call L_430E		;417f
	jr $-92		;4182
L_4184:
	call L_4333		;4184
	jr $-97		;4187
L_4189:
	call L_4358		;4189
	jr $-102		;418c
L_418E:
	push bc			;418e
	ld a,(0c191h)		;418f
	ld b,a			;4192
	ld a,r		;4193
	add a,b			;4195
	ld (0c191h),a		;4196
	pop bc			;4199
	ret			;419a
L_419B:
	di			;419b
	call L_4A6E		;419c
	ei			;419f
	jp (hl)			;41a0
L_41A1:
	xor a			;41a1
	ld (0c50dh),a		;41a2
	call L_5DD8		;41a5
	call L_5E6D		;41a8
	xor a			;41ab
	ld b,043h		;41ac
	ld hl,0c50eh		;41ae
	call L_4BFB		;41b1
	ld a,001h		;41b4
	jr L_41C7		;41b6
L_41B8:
	xor a			;41b8
	ld (0c50dh),a		;41b9
	ld (0c183h),a		;41bc
	call 06349h		;41bf
	ld a,001h		;41c2
	ld (0c183h),a		;41c4
L_41C7:
	ld (0c50dh),a		;41c7
	ret			;41ca
L_41CB:
	call 06161h		;41cb
	jp L_40CD		;41ce
L_41D1:
	call 06101h		;41d1
	ld a,(0e1a7h)		;41d4
	or a			;41d7
	jr nz,L_41E4		;41d8
	ld a,(0e171h)		;41da
	or a			;41dd
	jr z,L_4202		;41de
	dec a			;41e0
	ld (0e171h),a		;41e1
L_41E4:
	call L_468F		;41e4
	call L_5957		;41e7
	ld hl,080d9h		;41ea
	ld (0e18fh),hl		;41ed
	xor a			;41f0
	ld (0e18eh),a		;41f1
	call L_59EA		;41f4
	ld a,(0e1a1h)		;41f7
	cp 003h		;41fa
	jp nz,L_4415		;41fc
	jp L_4419		;41ff
L_4202:
	ld a,001h		;4202
	ld (0daafh),a		;4204
	ret			;4207
L_4208:
	xor a			;4208
	ld (0c50dh),a		;4209
	call 061c5h		;420c
	jp L_40CD		;420f
L_4212:
	ld a,001h		;4212
	ld (0de4ch),a		;4214
	call L_4498		;4217
	ld hl,0c264h		;421a
	ld de,0de4dh		;421d
	ld bc,0007ch		;4220
	ldir		;4223
	ld hl,(0c18bh)		;4225
	ld de,0ee00h		;4228
	ld bc,00200h		;422b
	call 00059h		;422e   ; BIOS LDIRMV - Block transfers to memory from VRAM
	call L_4490		;4231
	ld a,020h		;4234
	ld bc,07030h		;4236
	ld h,0b0h		;4239
	ld ix,0c29ch		;423b
	call L_4D36		;423f
	ld a,020h		;4242
	ld bc,08030h		;4244
	ld h,0b8h		;4247
	ld ix,0c264h		;4249
	call L_4D36		;424d
	ld a,002h		;4250
	ld bc,0100eh		;4252
	ld de,0b01dh		;4255
	call L_4ABA		;4258
	ld a,002h		;425b
	ld bc,0100fh		;425d
	ld de,0b80fh		;4260
	call L_4ABA		;4263
	ld a,00eh		;4266
	call L_45BE		;4268
	xor a			;426b
L_426C:
	ld b,000h		;426c
L_426E:
	djnz L_426E		;426e
	dec a			;4270
	jr nz,L_426C		;4271
	xor a			;4273
	ld (0de4ah),a		;4274
	call 09d40h		;4277
L_427A:
	ld a,(0de4ah)		;427a
	or a			;427d
	jr z,L_427A		;427e
	call L_4498		;4280
	ld hl,0de4dh		;4283
	ld de,0c264h		;4286
	ld bc,0007ch		;4289
	ldir		;428c
	ld hl,0ee00h		;428e
	ld de,(0c18bh)		;4291
	ld bc,00200h		;4295
	call 0005ch		;4298   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call L_4490		;429b
	ld a,0dch		;429e
L_42A0:
	ld b,0ffh		;42a0
L_42A2:
	djnz L_42A2		;42a2
	dec a			;42a4
	jr nz,L_42A0		;42a5
	xor a			;42a7
	ld (0de4ch),a		;42a8
	call 09d4dh		;42ab
	ret			;42ae
L_42AF:
	ld bc,080a4h		;42af
	ld de,080b4h		;42b2
	call L_43DC		;42b5
	call L_43D1		;42b8
	ld a,004h		;42bb
	ld b,011h		;42bd
	ld hl,0d5f2h		;42bf
	call L_4BFB		;42c2
	ld a,001h		;42c5
	ld (0e1c3h),a		;42c7
	ld a,003h		;42ca
	jp L_436F		;42cc
L_42CF:
	ld bc,0109ch		;42cf
	ld de,010ach		;42d2
	call L_43DC		;42d5
	jp L_431A		;42d8
L_42DB:
	ld bc,01054h		;42db
	ld de,01064h		;42de
	call L_43DC		;42e1
	call L_43C6		;42e4
	ld a,002h		;42e7
	jp L_436F		;42e9
L_42EC:
	ld bc,0182ch		;42ec
	ld de,0183ch		;42ef
	call L_43DC		;42f2
	ld a,006h		;42f5
	ld b,011h		;42f7
	ld hl,0cda6h		;42f9
	call L_4BFB		;42fc
	ld a,007h		;42ff
	ld b,006h		;4301
	ld hl,0d1a6h		;4303
	call L_4BFB		;4306
	ld a,002h		;4309
	jp L_436F		;430b
L_430E:
	ld bc,010a4h		;430e
	ld de,010b4h		;4311
	call L_43DC		;4314
	call L_43D1		;4317
L_431A:
	ld a,002h		;431a
	ld b,00bh		;431c
	ld hl,0d1a6h		;431e
	call L_4BFB		;4321
	ld a,003h		;4324
	ld b,005h		;4326
	ld hl,0d5f2h		;4328
	call L_4BFB		;432b
	ld a,003h		;432e
	jp L_436F		;4330
L_4333:
	ld bc,00844h		;4333
	ld de,00854h		;4336
	call L_43DC		;4339
	call L_43C6		;433c
	ld a,009h		;433f
	ld b,008h		;4341
	ld hl,0d1a6h		;4343
	call L_4BFB		;4346
	ld a,00bh		;4349
	ld b,008h		;434b
	ld hl,0d5f2h		;434d
	call L_4BFB		;4350
	ld a,003h		;4353
	jp L_436F		;4355
L_4358:
	ld bc,040a4h		;4358
	ld de,040b4h		;435b
	call L_43DC		;435e
	ld a,00bh		;4361
	ld b,01eh		;4363
	ld hl,0d1a6h		;4365
	call L_4BFB		;4368
	call L_43C6		;436b
	xor a			;436e
L_436F:
	call L_45BE		;436f
	call L_43E8		;4372
L_4375:
	call L_419B		;4375
	call L_4DAE		;4378
	call 09946h		;437b
	ld a,(0de4ah)		;437e
	or a			;4381
	call nz,L_4212		;4382
	ld a,(0dab0h)		;4385
	or a			;4388
	jr nz,L_4392		;4389
	ld a,(0daaeh)		;438b
	or a			;438e
	jr z,L_4375		;438f
	ret			;4391
L_4392:
	ld a,(0dab1h)		;4392
	cp 007h		;4395
	call nz,065eeh		;4397
	ld hl,0e39ah		;439a
	ld bc,00030h		;439d
	call L_45B5		;43a0
	ld a,(0dab1h)		;43a3
	cp 007h		;43a6
	call z,0671dh		;43a8
	ld a,(0dab1h)		;43ab
	inc a			;43ae
	ld (0dab1h),a		;43af
	xor a			;43b2
	ld (0e1a1h),a		;43b3
	ld (0e1cdh),a		;43b6
	call L_4415		;43b9
L_43BC:
	ld hl,0e289h		;43bc
	ld bc,000ffh		;43bf
	call L_45B5		;43c2
	ret			;43c5
L_43C6:
	ld a,008h		;43c6
	ld b,00dh		;43c8
	ld hl,0cda6h		;43ca
	call L_4BFB		;43cd
	ret			;43d0
L_43D1:
	ld a,001h		;43d1
	ld b,015h		;43d3
	ld hl,0cda6h		;43d5
	call L_4BFB		;43d8
	ret			;43db
L_43DC:
	ld a,022h		;43dc
	ld h,000h		;43de
	ld ix,0c22ch		;43e0
	call L_4D36		;43e4
	ret			;43e7
L_43E8:
	ld a,080h		;43e8
	ld (0e1abh),a		;43ea
	xor a			;43ed
	ld (0e3d6h),a		;43ee
	ld (0c199h),a		;43f1
	ld (0c198h),a		;43f4
	ld (0e1cbh),a		;43f7
	ld (0dab0h),a		;43fa
	ld hl,0c192h		;43fd
	ld bc,00006h		;4400
	call L_45B5		;4403
	call L_4E1E		;4406
	ld a,004h		;4409
	ld bc,00000h		;440b
	ld de,00001h		;440e
	call L_4ABA		;4411
	ret			;4414
L_4415:
	xor a			;4415
	ld (0e1a1h),a		;4416
L_4419:
	xor a			;4419
	ld (0daaeh),a		;441a
	ld (0daafh),a		;441d
	ld (0e1a0h),a		;4420
	ld (0e1cch),a		;4423
	ld (0e1cbh),a		;4426
	ld (0e1c8h),a		;4429
	ld (0e1b2h),a		;442c
	ld (0e1b4h),a		;442f
	ld (0e1c0h),a		;4432
	ld (0e1c5h),a		;4435
	ld (0e1c9h),a		;4438
	ld (0e1b0h),a		;443b
	ld a,(0e1cah)		;443e
	cp 001h		;4441
	ret z			;4443
	xor a			;4444
	ld (0e1cah),a		;4445
	ret			;4448
L_4449:
	ld a,00fh		;4449
	call L_45DA		;444b
	ld hl,(0a014h)		;444e
L_4451:
	ld a,(hl)			;4451
	cp 0ffh		;4452
	jr z,L_445F		;4454
	ld c,a			;4456
	inc hl			;4457
	ld b,(hl)			;4458
	call 00047h		;4459   ; BIOS WRTVDP - Writes data in the VDP-register
	inc hl			;445c
	jr L_4451		;445d
L_445F:
	ld a,00fh		;445f
	call L_45DA		;4461
	ld hl,(0a012h)		;4464
	ld de,0c185h		;4467
	ld bc,0000ah		;446a
	ldir		;446d
	ld a,042h		;446f
	ld (0c180h),a		;4471
	ret			;4474
L_4475:
	ld ix,0014dh		;4475
	call L_4683		;4479
	ret			;447c
L_447D:
	di			;447d
	ex (sp),hl			;447e
	push af			;447f
	push de			;4480
	add a,a			;4481
	add a,l			;4482
	ld l,a			;4483
	jr nc,L_4487		;4484
	inc h			;4486
L_4487:
	ld e,(hl)			;4487
	inc hl			;4488
	ld d,(hl)			;4489
	ex de,hl			;448a
	pop de			;448b
	pop af			;448c
	ex (sp),hl			;448d
	ei			;448e
	ret			;448f
L_4490:
	push af			;4490
	and a			;4491
	call L_44A0		;4492
	pop af			;4495
	ei			;4496
	ret			;4497
L_4498:
	di			;4498
	push af			;4499
	scf			;449a
	call L_44A0		;449b
	pop af			;449e
	ret			;449f
L_44A0:
	push hl			;44a0
	push bc			;44a1
	ld hl,0c180h		;44a2
	set 5,(hl)		;44a5
	jr nc,L_44AB		;44a7
	res 5,(hl)		;44a9
L_44AB:
	ld b,(hl)			;44ab
	ld c,001h		;44ac
	call 00047h		;44ae   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;44b1
	pop hl			;44b2
	ret			;44b3
L_44B4:
	ld a,077h		;44b4
	push af			;44b6
	jr L_44C6		;44b7
L_44B9:
	xor a			;44b9
	push af			;44ba
	jr L_44C6		;44bb
L_44BD:
	call L_468F		;44bd
	xor a			;44c0
	ld bc,08000h		;44c1
	jr L_44CD		;44c4
L_44C6:
	call L_468F		;44c6
	pop af			;44c9
	ld bc,07400h		;44ca
L_44CD:
	ld hl,08000h		;44cd
	call 0016bh		;44d0   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call L_469B		;44d3
	ret			;44d6
L_44D7:
	push af			;44d7
	xor a			;44d8
	ld (0c50dh),a		;44d9
	pop af			;44dc
	push hl			;44dd
	ld hl,00000h		;44de
	call L_447D		;44e1

; ----------------------------------------------------------------------
; DATOS tabla_44E4: Tabla en linea de 3 saltos (call de p00:44E1): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x44e4..0x44ea  (6 bytes)
DATA_tabla_44E4:
	defb 0eah,044h,0feh,044h,012h,045h	; 44e4

; ======================================================================
; CODIGO 0x44ea..0x45cc  (226 bytes)
; ======================================================================


L_44EA:
	ld a,b			;44ea
	or a			;44eb
	jr z,L_44F4		;44ec
	ld de,00008h		;44ee
L_44F1:
	add hl,de			;44f1
	djnz L_44F1		;44f2
L_44F4:
	ld de,(0c189h)		;44f4
	add hl,de			;44f8
	ld b,020h		;44f9
	jp L_4523		;44fb
L_44FE:
	ld a,b			;44fe
	or a			;44ff
	jr z,L_4508		;4500
	ld de,00010h		;4502
L_4505:
	add hl,de			;4505
	djnz L_4505		;4506
L_4508:
	ld de,(0c18bh)		;4508
	add hl,de			;450c
	ld b,010h		;450d
	jp L_4523		;450f
L_4512:
	ld a,b			;4512
	or a			;4513
	jr z,L_451C		;4514
	ld de,00004h		;4516
L_4519:
	add hl,de			;4519
	djnz L_4519		;451a
L_451C:
	ld de,(0c187h)		;451c
	add hl,de			;4520
	ld b,004h		;4521
L_4523:
	ld a,c			;4523
	ld e,b			;4524
	ld b,a			;4525
	push hl			;4526
	ld hl,00000h		;4527
	ld d,000h		;452a
L_452C:
	add hl,de			;452c
	djnz L_452C		;452d
	ld b,h			;452f
	ld c,l			;4530
	pop hl			;4531
	pop de			;4532
	call 00171h		;4533   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld l,b			;4536
	ld h,c			;4537
	inc l			;4538
	ld a,(00007h)		;4539
	ld c,a			;453c
	ld a,l			;453d
	cp 002h		;453e
	jr z,L_4545		;4540
	ld b,h			;4542
	jr L_4547		;4543
L_4545:
	ld b,000h		;4545
L_4547:
	ld a,(de)			;4547
	inc de			;4548
	out (c),a		;4549
	djnz L_4547		;454b
	dec l			;454d
	jr z,L_4553		;454e
	ld b,h			;4550
	jr L_4547		;4551
L_4553:
	ld a,001h		;4553
	ld (0c50dh),a		;4555
	ret			;4558
L_4559:
	push bc			;4559
	push de			;455a
	push hl			;455b
	ld de,08000h		;455c
	add hl,de			;455f
	ld c,l			;4560
	ld b,h			;4561
	ld h,000h		;4562
	ld l,a			;4564
	add hl,hl			;4565
	add hl,hl			;4566
	add hl,hl			;4567
	add hl,hl			;4568
	add hl,hl			;4569
	ld de,(0dabch)		;456a
	add hl,de			;456e
	ld d,h			;456f
	ld e,l			;4570
	ld l,c			;4571
	ld h,b			;4572
	ld bc,00408h		;4573
L_4576:
	push bc			;4576
	di			;4577
	ld a,(00007h)		;4578
	ld c,a			;457b
	inc c			;457c
	push hl			;457d
	srl h		;457e
	srl h		;4580
	srl h		;4582
	srl h		;4584
	srl h		;4586
	srl h		;4588
	out (c),h		;458a
	ld a,08eh		;458c
	out (c),a		;458e
	out (c),l		;4590
	pop hl			;4592
	ld a,h			;4593
	and 03fh		;4594
	or 040h		;4596
	out (c),a		;4598
	ld a,(00007h)		;459a
	ld c,a			;459d
L_459E:
	ld a,(de)			;459e
	inc de			;459f
	out (c),a		;45a0
	djnz L_459E		;45a2
	ei			;45a4
	ld bc,00080h		;45a5
	add hl,bc			;45a8
	pop bc			;45a9
	dec c			;45aa
	jr nz,L_4576		;45ab
	pop hl			;45ad
	ld de,00004h		;45ae
	add hl,de			;45b1
	pop de			;45b2
	pop bc			;45b3
	ret			;45b4
L_45B5:
	xor a			;45b5
	ld (hl),a			;45b6
	dec bc			;45b7
	ld d,h			;45b8
	ld e,l			;45b9
	inc de			;45ba
	ldir		;45bb
	ret			;45bd
L_45BE:
	di			;45be
	push af			;45bf
	call L_45CF		;45c0
	pop af			;45c3
	call 09b87h		;45c4
	call L_45D3		;45c7
	ei			;45ca
	ret			;45cb

; ----------------------------------------------------------------------
; DATOS resto_45CC: `pop af / ei / ret` detras del `ret` de p00:45CB; sin
;   referencia: ningun operando del codigo apunta aqui y el trazado no tiene
;   puntos ciegos, asi que ningun camino llega
;   0x45cc..0x45cf  (3 bytes)
DATA_resto_45CC:
	defb 0f1h,0fbh,0c9h	; 45cc

; ======================================================================
; CODIGO 0x45cf..0x464d  (126 bytes)
; ======================================================================


L_45CF:
	ld a,00fh		;45cf
	jr L_45D6		;45d1
L_45D3:
	ld a,(0e1a4h)		;45d3
L_45D6:
	ld (0782fh),a		;45d6
	ret			;45d9
L_45DA:
	di			;45da
	ld (0e1a4h),a		;45db
	ld (0782fh),a		;45de
	ei			;45e1
	ret			;45e2
L_45E3:
	di			;45e3
	ld a,00dh		;45e4
	call L_45DA		;45e6
	ld hl,0b700h		;45e9
	ld de,0e480h		;45ec
	ld bc,00900h		;45ef
	ldir		;45f2
	ei			;45f4
	ret			;45f5
L_45F6:
	ld a,(0de4ch)		;45f6
	or a			;45f9
	ret nz			;45fa
	ld a,(0c192h)		;45fb
	cp 03bh		;45fe
	jp m,L_4609		;4600
	xor a			;4603
	ld (0c192h),a		;4604
	jr L_460E		;4607
L_4609:
	inc a			;4609
	ld (0c192h),a		;460a
	ret			;460d
L_460E:
	ld hl,0c193h		;460e
	ld b,005h		;4611
L_4613:
	ld a,(hl)			;4613
	cp 03bh		;4614
	jp m,L_461D		;4616
	xor a			;4619
	ld (hl),a			;461a
	jr L_461F		;461b
L_461D:
	inc a			;461d
	ld (hl),a			;461e
L_461F:
	inc hl			;461f
	djnz L_4613		;4620
	ret			;4622
L_4623:
	push de			;4623
	push hl			;4624
	push bc			;4625
	push af			;4626
	ld a,(ix+000h)		;4627
	cp 025h		;462a
	jr nc,L_4631		;462c
	xor a			;462e
	jr L_4633		;462f
L_4631:
	sub 024h		;4631
L_4633:
	ld b,a			;4633
	ld c,(ix+001h)		;4634
	srl b		;4637
	srl b		;4639
	srl b		;463b
	inc b			;463d
	srl c		;463e
	srl c		;4640
	srl c		;4642
	pop af			;4644
	bit 7,a		;4645
	jp nz,L_465C		;4647
	call L_447D		;464a

; ----------------------------------------------------------------------
; DATOS tabla_464D: Tabla en linea de 4 saltos (call de p00:464A): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x464d..0x4655  (8 bytes)
DATA_tabla_464D:
	defb 055h,046h,058h,046h,059h,046h,070h,046h	; 464d  UFXFYFpF

; ======================================================================
; CODIGO 0x4655..0x4661  (12 bytes)
; ======================================================================


L_4655:
	dec c			;4655
	jr $+26		;4656
L_4658:
	dec c			;4658
L_4659:
	inc b			;4659
	jr $+22		;465a
L_465C:
	and 07fh		;465c
	call L_447D		;465e

; ----------------------------------------------------------------------
; DATOS tabla_4661: Tabla en linea de 4 saltos (call de p00:465E): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x4661..0x4669  (8 bytes)
DATA_tabla_4661:
	defb 06ah,046h,069h,046h,06eh,046h,06fh,046h	; 4661  jFiFnFoF

; ======================================================================
; CODIGO 0x4669..0x4785  (284 bytes)
; ======================================================================


L_4669:
	inc b			;4669
L_466A:
	inc c			;466a
	inc c			;466b
	jr L_4670		;466c
L_466E:
	inc b			;466e
L_466F:
	inc c			;466f
L_4670:
	ld hl,0db42h		;4670
	ld de,00020h		;4673
L_4676:
	add hl,de			;4676
	djnz L_4676		;4677
	ld a,c			;4679
	ld e,a			;467a
	add hl,de			;467b
	ld a,(hl)			;467c
	cp 007h		;467d
	pop bc			;467f
	pop hl			;4680
	pop de			;4681
	ret			;4682
L_4683:
	push af			;4683
	push bc			;4684
	push de			;4685
	push hl			;4686
	call 0015fh		;4687   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop hl			;468a
	pop de			;468b
	pop bc			;468c
	pop af			;468d
	ret			;468e
L_468F:
	ld a,(0c180h)		;468f
	res 6,a		;4692
	ld (0c180h),a		;4694
	call 00041h		;4697   ; BIOS DISSCR - Inhibits the screen display
	ret			;469a
L_469B:
	ld a,(0c180h)		;469b
	set 6,a		;469e
	ld (0c180h),a		;46a0
	call 00044h		;46a3   ; BIOS ENASCR - Displays the screen
	ret			;46a6
L_46A7:
	xor a			;46a7
	ld (0e18eh),a		;46a8
	ld (0e18bh),a		;46ab
	ld a,002h		;46ae
	ld (0e171h),a		;46b0
	ld hl,00006h		;46b3
	ld (0e16fh),hl		;46b6
	call L_46DA		;46b9
	call L_59EA		;46bc
	jr L_46CD		;46bf
L_46C1:
	call L_46DA		;46c1
	call L_59D5		;46c4
	call L_5A26		;46c7
	call L_58FB		;46ca
L_46CD:
	call L_5957		;46cd
	call L_599F		;46d0
	call L_59B3		;46d3
	call L_5976		;46d6
	ret			;46d9
L_46DA:
	call L_468F		;46da
	call L_4721		;46dd
	call L_4718		;46e0
	ld de,0e8b0h		;46e3
	ld hl,00000h		;46e6
	ld bc,02004h		;46e9
L_46EC:
	ld a,(de)			;46ec
	inc de			;46ed
	call L_4559		;46ee
	djnz L_46EC		;46f1
	push de			;46f3
	ld de,00380h		;46f4
	add hl,de			;46f7
	pop de			;46f8
	dec c			;46f9
	jr z,L_4700		;46fa
	ld b,020h		;46fc
	jr L_46EC		;46fe
L_4700:
	ld bc,02001h		;4700
	xor a			;4703
L_4704:
	call L_4559		;4704
	djnz L_4704		;4707
	ld a,(0e1d4h)		;4709
	or a			;470c
	call nz,L_472E		;470d
	ld a,(0e1cah)		;4710
	or a			;4713
	call nz,L_473B		;4714
	ret			;4717
L_4718:
	ld a,003h		;4718
	call L_45DA		;471a
	call L_5998		;471d
	ret			;4720
L_4721:
	ld hl,080d9h		;4721
	ld (0e18fh),hl		;4724
	ld hl,084d9h		;4727
	ld (0e18ch),hl		;472a
	ret			;472d
L_472E:
	ld hl,00854h		;472e
	ld bc,04a4bh		;4731
	ld de,04c4dh		;4734
	call 09987h		;4737
	ret			;473a
L_473B:
	ld hl,0085ch		;473b
	ld bc,04e4fh		;473e
	ld de,05051h		;4741
	call 09987h		;4744
	ret			;4747
L_4748:
	di			;4748
	ld hl,L_4748		;4749
	call L_4A98		;474c
	ei			;474f
	ld a,(0e394h)		;4750
	or a			;4753
	jr z,L_477D		;4754
	inc a			;4756
	cp 004h		;4757
	jr c,L_4761		;4759
	xor a			;475b
	ld (0e394h),a		;475c
	jr L_477D		;475f
L_4761:
	ld (0e394h),a		;4761
	ld hl,0e3e2h		;4764
	ld de,0c2b1h		;4767
	ld b,008h		;476a
L_476C:
	ld a,(de)			;476c
	or a			;476d
	jr z,L_4773		;476e
	ld a,005h		;4770
	ld (hl),a			;4772
L_4773:
	inc hl			;4773
	inc de			;4774
	djnz L_476C		;4775
	ld b,001h		;4777
	push bc			;4779
	jp L_4820		;477a
L_477D:
	ld b,008h		;477d
L_477F:
	push bc			;477f
	ld a,b			;4780
	dec a			;4781
	call L_447D		;4782

; ----------------------------------------------------------------------
; DATOS tabla_4785: Tabla en linea de 8 saltos (call de p00:4782): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x4785..0x4795  (16 bytes)
DATA_tabla_4785:
	defb 095h,047h,0b5h,047h,0c8h,047h,0e8h,047h,0fbh,047h,00eh,048h,020h,048h,031h,048h	; 4785  .G.G.G.G.G.H H1H

; ======================================================================
; CODIGO 0x4795..0x499b  (518 bytes)
; ======================================================================


L_4795:
	ld a,(0c2b1h)		;4795
	or a			;4798
	jp z,L_4840		;4799
	ld b,003h		;479c
	ld hl,0c24ch		;479e
L_47A1:
	push bc			;47a1
	call L_4846		;47a2
	pop bc			;47a5
	or a			;47a6
	jr nz,L_47AF		;47a7
	ld de,00004h		;47a9
	add hl,de			;47ac
	djnz L_47A1		;47ad
L_47AF:
	ld (0e3e2h),a		;47af
	jp L_4840		;47b2
L_47B5:
	ld a,(0c2b2h)		;47b5
	or a			;47b8
	jp z,L_4840		;47b9
	ld hl,0c264h		;47bc
	call L_4846		;47bf
	ld (0e3e3h),a		;47c2
	jp L_4840		;47c5
L_47C8:
	ld a,(0c2b3h)		;47c8
	or a			;47cb
	jp z,L_4840		;47cc
	ld b,003h		;47cf
	ld hl,0c270h		;47d1
L_47D4:
	push bc			;47d4
	call L_4846		;47d5
	pop bc			;47d8
	or a			;47d9
	jr nz,L_47E2		;47da
	ld de,00004h		;47dc
	add hl,de			;47df
	djnz L_47D4		;47e0
L_47E2:
	ld (0e3e4h),a		;47e2
	jp L_4840		;47e5
L_47E8:
	ld a,(0c2b4h)		;47e8
	or a			;47eb
	jp z,L_4840		;47ec
	ld hl,0c284h		;47ef
	call L_4846		;47f2
	ld (0e3e5h),a		;47f5
	jp L_4840		;47f8
L_47FB:
	ld a,(0c2b5h)		;47fb
	or a			;47fe
	jp z,L_4840		;47ff
	ld hl,0c28ch		;4802
	call L_4846		;4805
	ld (0e3e6h),a		;4808
	jp L_4840		;480b
L_480E:
	ld a,(0c2b6h)		;480e
	or a			;4811
	jp z,L_4840		;4812
	ld hl,0c294h		;4815
	call L_4846		;4818
	ld (0e3e7h),a		;481b
	jr L_4840		;481e
L_4820:
	ld a,(0c2b7h)		;4820
	or a			;4823
	jr z,L_4840		;4824
	ld hl,0c29ch		;4826
	call L_4846		;4829
	ld (0e3e8h),a		;482c
	jr L_4840		;482f
L_4831:
	ld a,(0c2b8h)		;4831
	or a			;4834
	jr z,L_4840		;4835
	ld hl,0c2a4h		;4837
	call L_4846		;483a
	ld (0e3e9h),a		;483d
L_4840:
	pop bc			;4840
	dec b			;4841
	jp nz,L_477F		;4842
	ret			;4845
L_4846:
	ld de,0c22ch		;4846
	call L_489D		;4849
	or a			;484c
	jr z,L_4864		;484d
	ld a,(0e1c3h)		;484f
	or a			;4852
	jr z,L_486D		;4853
	ld a,(0e1c4h)		;4855
	or a			;4858
	jr nz,L_486D		;4859
	ld a,(0e1c7h)		;485b
	or a			;485e
	jr nz,L_486D		;485f
	ld a,002h		;4861
	ret			;4863
L_4864:
	ld de,0c234h		;4864
	call L_489D		;4867
	or a			;486a
	jr z,L_4870		;486b
L_486D:
	ld a,001h		;486d
	ret			;486f
L_4870:
	ld a,(0e1b4h)		;4870
	or a			;4873
	jr z,L_488A		;4874
	ld de,0c240h		;4876
	call L_489D		;4879
	or a			;487c
	jr z,L_488A		;487d
	ld a,(0e1c7h)		;487f
	cp 003h		;4882
	ret z			;4884
	ld b,a			;4885
	ld a,004h		;4886
	sub b			;4888
	ret			;4889
L_488A:
	ld a,(0e1b7h)		;488a
	or a			;488d
	ret z			;488e
	ld de,0c248h		;488f
	call L_489D		;4892
	or a			;4895
	ret z			;4896
	ld a,004h		;4897
	ld (0e1b9h),a		;4899
	ret			;489c
L_489D:
	push hl			;489d
	ld a,(de)			;489e
	ld b,(hl)			;489f
	push hl			;48a0
	push de			;48a1
	ld l,b			;48a2
	ld h,000h		;48a3
	ld e,a			;48a5
	ld d,000h		;48a6
	xor a			;48a8
	sbc hl,de		;48a9
	ld a,l			;48ab
	bit 7,h		;48ac
	jr z,L_48B2		;48ae
	cpl			;48b0
	inc a			;48b1
L_48B2:
	pop de			;48b2
	pop hl			;48b3
	cp 00ch		;48b4
	jr nc,L_48D8		;48b6
	inc hl			;48b8
	inc de			;48b9
	ld a,(de)			;48ba
	ld b,(hl)			;48bb
	push hl			;48bc
	push de			;48bd
	ld l,b			;48be
	ld h,000h		;48bf
	ld e,a			;48c1
	ld d,000h		;48c2
	xor a			;48c4
	sbc hl,de		;48c5
	ld a,l			;48c7
	bit 7,h		;48c8
	jr z,L_48CE		;48ca
	cpl			;48cc
	inc a			;48cd
L_48CE:
	pop de			;48ce
	pop hl			;48cf
	cp 00ch		;48d0
	jr nc,L_48D8		;48d2
	ld a,001h		;48d4
	pop hl			;48d6
	ret			;48d7
L_48D8:
	xor a			;48d8
	pop hl			;48d9
	ret			;48da
L_48DB:
	call L_4917		;48db
	ld a,022h		;48de
	push iy		;48e0
	call L_4D36		;48e2
	pop iy		;48e5
	ld a,004h		;48e7
	jp L_490B		;48e9
L_48EC:
	call L_4917		;48ec
	ld a,032h		;48ef
	push iy		;48f1
	call L_4D36		;48f3
	pop iy		;48f6
	ld a,005h		;48f8
	jp L_490B		;48fa
L_48FD:
	call L_4917		;48fd
	ld a,033h		;4900
	push iy		;4902
	call L_4D36		;4904
	pop iy		;4907
	ld a,006h		;4909
L_490B:
	ld bc,(0e193h)		;490b
	ld de,(0e191h)		;490f
	call L_4ABA		;4913
	ret			;4916
L_4917:
	ld (0e191h),de		;4917
	ld (0e193h),bc		;491b
	ld a,(iy+002h)		;491f
	ld c,a			;4922
	add a,010h		;4923
	ld e,a			;4925
	ld a,(iy+003h)		;4926
	ld b,a			;4929
	ld d,a			;492a
	ld a,(0e192h)		;492b
	ld h,a			;492e
	ret			;492f
L_4930:
	xor a			;4930
	ld (0c198h),a		;4931
	ld (0e1bfh),a		;4934
	ld (0e1c0h),a		;4937
L_493A:
	xor a			;493a
	ld (0c192h),a		;493b
L_493E:
	ld a,(0e1aah)		;493e
	cp 0ffh		;4941
	jr z,L_494C		;4943
	ld a,(0c198h)		;4945
	bit 0,a		;4948
	jr nz,L_4993		;494a
L_494C:
	ld a,(0c192h)		;494c
	cp 004h		;494f
	jr nz,L_493E		;4951
	ld a,(0e1c0h)		;4953
	or a			;4956
	jr nz,L_496E		;4957
	ld a,(0e1bfh)		;4959
	inc a			;495c
	ld (0e1bfh),a		;495d
	cp 028h		;4960
	jr nz,L_497A		;4962
	ld a,001h		;4964
	ld (0e1c0h),a		;4966
	ld a,(0e1c9h)		;4969
	or a			;496c
	ret nz			;496d
L_496E:
	ld a,(0e1bfh)		;496e
	dec a			;4971
	ld (0e1bfh),a		;4972
	jr nz,L_497A		;4975
	ld a,0ffh		;4977
	ret			;4979
L_497A:
	cp 018h		;497a
	jr c,L_4980		;497c
	ld a,018h		;497e
L_4980:
	dec a			;4980
	add a,a			;4981
	ld e,a			;4982
	ld d,000h		;4983
	ld hl,0e930h		;4985
	add hl,de			;4988
	ld a,(hl)			;4989
	inc hl			;498a
	ld e,(hl)			;498b
	ld d,00fh		;498c
	call L_4475		;498e
	jr L_493A		;4991
L_4993:
	xor a			;4993
	ld (0c198h),a		;4994
	ld (0c199h),a		;4997
	ret			;499a

; ----------------------------------------------------------------------
; DATOS texto_499B: Seis losetas del marcador que p01:64B9 pinta con p00:5874
;   en 6228h (b = 6)
;   0x499b..0x49a1  (6 bytes)
DATA_texto_499B:
	defb 00dh,009h,013h,013h,000h,057h	; 499b

; ----------------------------------------------------------------------
; DATOS cuadros_49A1: Cuatro numeros de sprite: p01:7D47 coge el (C28D>>2)&3
;   (p02:8450 le da esta tabla) y se lo pasa a p00:4ABA
;   0x49a1..0x49a5  (4 bytes)
DATA_cuadros_49A1:
	defb 002h,001h,002h,001h	; 49a1

; ----------------------------------------------------------------------
; DATOS cuadros_49A5: Numeros de sprite como los de 49A1, para p01:7D4D con el
;   contador C24D (p02:8B91 le da esta tabla); de los 14 bytes la rutina solo
;   puede leer los 4 primeros ((n>>2)&3)
;   0x49a5..0x49b3  (14 bytes)
DATA_cuadros_49A5:
	defb 014h,014h,00eh,008h,008h,000h,000h,088h,088h,08eh,094h,094h,098h,098h	; 49a5  ..............

; ======================================================================
; CODIGO 0x49b3..0x4a46  (147 bytes)
; ======================================================================


L_49B3:
	call L_49CF		;49b3
	ld b,a			;49b6
	ld c,a			;49b7
	ld a,b			;49b8
	and 00fh		;49b9
	jr z,L_49C0		;49bb
	ld (0c199h),a		;49bd
L_49C0:
	ld a,c			;49c0
	srl a		;49c1
	srl a		;49c3
	srl a		;49c5
	srl a		;49c7
	and 003h		;49c9
	ld (0c198h),a		;49cb
	ret			;49ce
L_49CF:
	ld e,0afh		;49cf
	call L_4A41		;49d1
	call L_4A35		;49d4
	call L_4A3A		;49d7
	and 03fh		;49da
	ret nz			;49dc
	call L_49E1		;49dd
	ret			;49e0
L_49E1:
	xor a			;49e1
	ld (0de4ah),a		;49e2
	ld a,006h		;49e5
	call L_4A30		;49e7
	cp 020h		;49ea
	jr nz,L_49F3		;49ec
	ld a,001h		;49ee
	ld (0de4ah),a		;49f0
L_49F3:
	ld e,000h		;49f3
	ld a,006h		;49f5
	call L_4A30		;49f7
	and 004h		;49fa
	srl a		;49fc
	ld e,a			;49fe
	ld a,008h		;49ff
	push de			;4a01
	call L_4A30		;4a02
	pop de			;4a05
	and 0f1h		;4a06
	push af			;4a08
	and 001h		;4a09
	or e			;4a0b
	sla a		;4a0c
	sla a		;4a0e
	sla a		;4a10
	sla a		;4a12
	ld e,a			;4a14
	pop af			;4a15
	ld c,a			;4a16
	and 0f0h		;4a17
	sra a		;4a19
	sra a		;4a1b
	sra a		;4a1d
	sra a		;4a1f
	sra a		;4a21
	and 00bh		;4a23
	or e			;4a25
	ld e,a			;4a26
	ld a,c			;4a27
	and 010h		;4a28
	srl a		;4a2a
	srl a		;4a2c
	or e			;4a2e
	ret			;4a2f
L_4A30:
	call 00141h		;4a30   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cpl			;4a33
	ret			;4a34
L_4A35:
	ld b,004h		;4a35
L_4A37:
	djnz L_4A37		;4a37
	ret			;4a39
L_4A3A:
	ld a,00eh		;4a3a
	call 00096h		;4a3c   ; BIOS RDPSG - Reads value from PSG-register
	cpl			;4a3f
	ret			;4a40
L_4A41:
	ld a,00fh		;4a41
	jp 00093h		;4a43   ; BIOS WRTPSG - Writes data to PSG-register

; ----------------------------------------------------------------------
; DATOS resto_4A46: Un `ret` detras del `jp 0093h` de p00:4A43; sin
;   referencia: ningun operando del codigo apunta aqui y el trazado no tiene
;   puntos ciegos, asi que ningun camino llega
;   0x4a46..0x4a47  (1 bytes)
DATA_resto_4A46:
	defb 0c9h	; 4a46

; ======================================================================
; CODIGO 0x4a47..0x4b02  (187 bytes)
; ======================================================================


L_4A47:
	di			;4a47
	xor a			;4a48
	ld (0c183h),a		;4a49
	ld de,L_4AB9		;4a4c
	ld (0df53h),de		;4a4f
	ld hl,0df53h		;4a53
	ld de,0df55h		;4a56
	ld bc,00200h		;4a59
	ldir		;4a5c
	ld hl,00000h		;4a5e
	ld (0da59h),hl		;4a61
	ld (0da5bh),hl		;4a64
	ld a,001h		;4a67
	ld (0c183h),a		;4a69
	ei			;4a6c
	ret			;4a6d
L_4A6E:
	ld ix,0df53h		;4a6e
	ld de,(0da59h)		;4a72
	add ix,de		;4a76
	ld l,(ix+000h)		;4a78
	ld h,(ix+001h)		;4a7b
	push hl			;4a7e
	ld de,L_4AB9		;4a7f
	ld (ix+000h),e		;4a82
	ld (ix+001h),d		;4a85
	ld hl,(0da59h)		;4a88
	ld de,00002h		;4a8b
	add hl,de			;4a8e
	ld a,h			;4a8f
	and 001h		;4a90
	ld h,a			;4a92
	ld (0da59h),hl		;4a93
	pop hl			;4a96
	ret			;4a97
L_4A98:
	push de			;4a98
	ld ix,0df53h		;4a99
	ld de,(0da5bh)		;4a9d
	add ix,de		;4aa1
	ld (ix+000h),l		;4aa3
	ld (ix+001h),h		;4aa6
	ld hl,(0da5bh)		;4aa9
	ld de,00002h		;4aac
	add hl,de			;4aaf
	ld a,h			;4ab0
	and 001h		;4ab1
	ld h,a			;4ab3
	ld (0da5bh),hl		;4ab4
	pop de			;4ab7
	ret			;4ab8
L_4AB9:
	ret			;4ab9
L_4ABA:
	ld (0c2b9h),a		;4aba
	ld (0c2bah),a		;4abd
	ld (0c2bbh),a		;4ac0
	ld (0c2bch),de		;4ac3
	ld (0c2beh),bc		;4ac7
	ld a,b			;4acb
	add a,a			;4acc
	add a,a			;4acd
	ld b,000h		;4ace
	ld c,a			;4ad0
	ld hl,0e6f0h		;4ad1
	add hl,bc			;4ad4
	ld a,(hl)			;4ad5
	call L_45DA		;4ad6
	inc hl			;4ad9
	ld a,(hl)			;4ada
	ld (0c505h),a		;4adb
	inc hl			;4ade
	ld c,(hl)			;4adf
	inc hl			;4ae0
	ld b,(hl)			;4ae1
	ld (0c506h),bc		;4ae2
	add a,a			;4ae6
	ld b,000h		;4ae7
	ld c,a			;4ae9
	ld hl,0a000h		;4aea
	add hl,bc			;4aed
	ld c,(hl)			;4aee
	inc hl			;4aef
	ld b,(hl)			;4af0
	ld (0c2c2h),bc		;4af1
	ld a,(0c2beh)		;4af5
	bit 7,a		;4af8
	jr z,$+52		;4afa
	ld a,(0c2bfh)		;4afc
	call L_447D		;4aff

; ----------------------------------------------------------------------
; DATOS tabla_4B02: Tabla en linea de 12 saltos (call de p00:4AFF): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x4b02..0x4b1a  (24 bytes)
DATA_tabla_4B02:
	defb 01ah,04bh,01fh,04bh,024h,04bh,029h,04bh,029h,04bh,01fh,04bh,01fh,04bh,024h,04bh	; 4b02  .K.K$K)K)K.K.K$K
	defb 01fh,04bh,024h,04bh,029h,04bh,024h,04bh	; 4b12  .K$K)K$K

; ======================================================================
; CODIGO 0x4b1a..0x4e55  (827 bytes)
; ======================================================================


L_4B1A:
	ld bc,0c50eh		;4b1a
	jr L_4B33		;4b1d
L_4B1F:
	ld bc,0cda6h		;4b1f
	jr L_4B33		;4b22
L_4B24:
	ld bc,0d1a6h		;4b24
	jr L_4B33		;4b27
L_4B29:
	ld bc,0d5f2h		;4b29
	jr L_4B33		;4b2c
L_4B2E:
	ld h,b			;4b2e
	ld l,c			;4b2f
	ld c,(hl)			;4b30
	inc hl			;4b31
	ld b,(hl)			;4b32
L_4B33:
	ld (0c50ah),bc		;4b33
	ld a,(0c2beh)		;4b37
	and 07fh		;4b3a
	inc a			;4b3c
	ld b,a			;4b3d
	ld d,000h		;4b3e
	ld a,(0c2b9h)		;4b40
	ld e,a			;4b43
	ld hl,(0c506h)		;4b44
L_4B47:
	add hl,de			;4b47
	djnz L_4B47		;4b48
	xor a			;4b4a
	sbc hl,de		;4b4b
	ld (0c506h),hl		;4b4d
	ld (0c508h),hl		;4b50
	ld de,0c2c4h		;4b53
	ld (0c2c0h),de		;4b56
	ld a,(0c2b9h)		;4b5a
	ld b,a			;4b5d
L_4B5E:
	ld hl,(0c506h)		;4b5e
	ld a,(hl)			;4b61
	cp 000h		;4b62
	jp z,L_4B8C		;4b64
	dec a			;4b67
	inc hl			;4b68
	ld (0c506h),hl		;4b69
	ld l,a			;4b6c
	ld h,000h		;4b6d
	add hl,hl			;4b6f
	add hl,hl			;4b70
	add hl,hl			;4b71
	add hl,hl			;4b72
	add hl,hl			;4b73
	ld de,(0c50ah)		;4b74
	add hl,de			;4b78
	ld de,(0c2c0h)		;4b79
	push bc			;4b7d
	ld bc,00020h		;4b7e
	ldir		;4b81
	ld (0c2c0h),de		;4b83
	pop bc			;4b87
	djnz L_4B5E		;4b88
	jr L_4B93		;4b8a
L_4B8C:
	ld a,(0c2b9h)		;4b8c
	sub b			;4b8f
	ld (0c2b9h),a		;4b90
L_4B93:
	ld a,(0c2bdh)		;4b93
	ld b,a			;4b96
	ld hl,0c2c4h		;4b97
	ld a,(0c2b9h)		;4b9a
	ld c,a			;4b9d
	xor a			;4b9e
	call L_44D7		;4b9f
	ld ix,0c444h		;4ba2
L_4BA6:
	ld hl,(0c508h)		;4ba6
	ld a,(hl)			;4ba9
	cp 000h		;4baa
	jp z,L_4BE9		;4bac
	dec a			;4baf
	inc hl			;4bb0
	ld (0c508h),hl		;4bb1
	add a,a			;4bb4
	ld e,a			;4bb5
	ld d,000h		;4bb6
	ld hl,(0c2c2h)		;4bb8
	inc hl			;4bbb
	inc hl			;4bbc
	add hl,de			;4bbd
	ld e,(hl)			;4bbe
	inc hl			;4bbf
	ld d,(hl)			;4bc0
	ld l,e			;4bc1
	ld h,d			;4bc2
	ld bc,00802h		;4bc3
L_4BC6:
	ld a,(hl)			;4bc6
	inc hl			;4bc7
L_4BC8:
	sla a		;4bc8
	jr nc,L_4BCE		;4bca
	ld d,(hl)			;4bcc
	inc hl			;4bcd
L_4BCE:
	ld (ix+000h),d		;4bce
	inc ix		;4bd1
	djnz L_4BC8		;4bd3
	ld b,008h		;4bd5
	dec c			;4bd7
	ld a,c			;4bd8
	cp 000h		;4bd9
	jr nz,L_4BC6		;4bdb
	ld a,(0c2bbh)		;4bdd
	dec a			;4be0
	ld (0c2bbh),a		;4be1
	cp 000h		;4be4
	jp nz,L_4BA6		;4be6
L_4BE9:
	ld a,(0c2bch)		;4be9
	ld b,a			;4bec
	dec b			;4bed
	ld hl,0c444h		;4bee
	ld a,(0c2b9h)		;4bf1
	ld c,a			;4bf4
	ld a,001h		;4bf5
	call L_44D7		;4bf7
	ret			;4bfa
L_4BFB:
	call L_4498		;4bfb
	ld (0c2bah),a		;4bfe
	ld a,b			;4c01
	ld (0c2bbh),a		;4c02
	ld (0c2bch),hl		;4c05
	ld a,(0c2bah)		;4c08
	add a,a			;4c0b
	add a,a			;4c0c
	ld b,000h		;4c0d
	ld c,a			;4c0f
	ld hl,0e6f0h		;4c10
	add hl,bc			;4c13
	ld a,(hl)			;4c14
	call L_45DA		;4c15
	inc hl			;4c18
	ld a,(hl)			;4c19
	add a,a			;4c1a
	ld c,a			;4c1b
	ld hl,0a000h		;4c1c
	add hl,bc			;4c1f
	ld e,(hl)			;4c20
	inc hl			;4c21
	ld d,(hl)			;4c22
	ld l,e			;4c23
	ld h,d			;4c24
	ld e,(hl)			;4c25
	inc hl			;4c26
	ld d,(hl)			;4c27
	ld (0c2beh),de		;4c28
	ld ix,(0c2bch)		;4c2c
	ld hl,(0c2beh)		;4c30
L_4C33:
	ld de,00010h		;4c33
	add hl,de			;4c36
	ld d,010h		;4c37
L_4C39:
	ld b,008h		;4c39
	ld c,(hl)			;4c3b
L_4C3C:
	rlc c		;4c3c
	rra			;4c3e
	djnz L_4C3C		;4c3f
	ld (ix+000h),a		;4c41
	inc ix		;4c44
	inc hl			;4c46
	dec d			;4c47
	jr nz,L_4C39		;4c48
	ld de,00020h		;4c4a
	xor a			;4c4d
	sbc hl,de		;4c4e
	ld d,010h		;4c50
L_4C52:
	ld b,008h		;4c52
	ld c,(hl)			;4c54
L_4C55:
	rlc c		;4c55
	rra			;4c57
	djnz L_4C55		;4c58
	ld (ix+000h),a		;4c5a
	inc ix		;4c5d
	inc hl			;4c5f
	dec d			;4c60
	jr nz,L_4C52		;4c61
	ld a,(0c2bbh)		;4c63
	dec a			;4c66
	ld (0c2bbh),a		;4c67
	jr z,L_4C73		;4c6a
	ld de,00010h		;4c6c
	add hl,de			;4c6f
	jp L_4C33		;4c70
L_4C73:
	call L_4490		;4c73
	ret			;4c76
L_4C77:
	push bc			;4c77
	push de			;4c78
	push hl			;4c79
	ld (0c2b9h),a		;4c7a
	ld (0c2bch),bc		;4c7d
	ld (0c2beh),hl		;4c81
	ld b,a			;4c84
	xor a			;4c85
	ld (0c50ch),a		;4c86
	ld a,c			;4c89
	cp 000h		;4c8a
	jp z,L_4CDA		;4c8c
	bit 7,a		;4c8f
	jr nz,L_4CB9		;4c91
	ld d,a			;4c93
	ld a,(0c2b9h)		;4c94
	ld b,a			;4c97
	ld a,(hl)			;4c98
	cp 0d8h		;4c99
	jp z,L_4D32		;4c9b
	bit 7,a		;4c9e
	jr z,L_4CAE		;4ca0
	and 07fh		;4ca2
	cp 030h		;4ca4
	jp c,L_4CAE		;4ca6
	ld a,002h		;4ca9
	ld (0c50ch),a		;4cab
L_4CAE:
	ld a,(hl)			;4cae
	add a,d			;4caf
	ld (hl),a			;4cb0
	inc hl			;4cb1
	inc hl			;4cb2
	inc hl			;4cb3
	inc hl			;4cb4
	djnz L_4CAE		;4cb5
	jr L_4CDA		;4cb7
L_4CB9:
	and 07fh		;4cb9
	ld d,a			;4cbb
	ld a,(0c2b9h)		;4cbc
	ld b,a			;4cbf
	ld a,(hl)			;4cc0
	bit 7,a		;4cc1
	jr nz,L_4CD1		;4cc3
	and 07fh		;4cc5
	cp 008h		;4cc7
	jp nc,L_4CD1		;4cc9
	ld a,001h		;4ccc
	ld (0c50ch),a		;4cce
L_4CD1:
	ld a,(hl)			;4cd1
	sub d			;4cd2
	ld (hl),a			;4cd3
	inc hl			;4cd4
	inc hl			;4cd5
	inc hl			;4cd6
	inc hl			;4cd7
	djnz L_4CD1		;4cd8
L_4CDA:
	ld bc,(0c2bch)		;4cda
	ld hl,(0c2beh)		;4cde
	inc hl			;4ce1
	ld a,b			;4ce2
	or a			;4ce3
	jp z,L_4D2A		;4ce4
	bit 7,a		;4ce7
	jr nz,L_4D0C		;4ce9
	ld d,a			;4ceb
	ld a,(0c2b9h)		;4cec
	ld b,a			;4cef
	ld a,(hl)			;4cf0
	bit 7,a		;4cf1
	jr z,L_4D01		;4cf3
	and 07fh		;4cf5
	cp 070h		;4cf7
	jp c,L_4D01		;4cf9
	ld a,004h		;4cfc
	ld (0c50ch),a		;4cfe
L_4D01:
	ld a,(hl)			;4d01
	add a,d			;4d02
	ld (hl),a			;4d03
	inc hl			;4d04
	inc hl			;4d05
	inc hl			;4d06
	inc hl			;4d07
	djnz L_4D01		;4d08
	jr L_4D2A		;4d0a
L_4D0C:
	and 07fh		;4d0c
	ld d,a			;4d0e
	ld a,(0c2b9h)		;4d0f
	ld b,a			;4d12
	ld a,(hl)			;4d13
	bit 7,a		;4d14
	jr nz,L_4D21		;4d16
	cp 004h		;4d18
	jr nc,L_4D21		;4d1a
	ld a,003h		;4d1c
	ld (0c50ch),a		;4d1e
L_4D21:
	ld a,(hl)			;4d21
	sub d			;4d22
	ld (hl),a			;4d23
	inc hl			;4d24
	inc hl			;4d25
	inc hl			;4d26
	inc hl			;4d27
	djnz L_4D21		;4d28
L_4D2A:
	ld a,(0c50ch)		;4d2a
	or a			;4d2d
	jr z,L_4D32		;4d2e
	ld a,0ffh		;4d30
L_4D32:
	pop hl			;4d32
	pop de			;4d33
	pop bc			;4d34
	ret			;4d35
L_4D36:
	push af			;4d36
	push de			;4d37
	srl a		;4d38
	srl a		;4d3a
	srl a		;4d3c
	srl a		;4d3e
	cp 000h		;4d40
	jr z,L_4D55		;4d42
	push bc			;4d44
	pop de			;4d45
	ld b,a			;4d46
L_4D47:
	ld (ix+000h),e		;4d47
	ld (ix+001h),d		;4d4a
	ld (ix+002h),h		;4d4d
	call L_4D6B		;4d50
	djnz L_4D47		;4d53
L_4D55:
	pop de			;4d55
	pop af			;4d56
	and 00fh		;4d57
	or a			;4d59
	ret z			;4d5a
	ld b,a			;4d5b
L_4D5C:
	ld (ix+000h),e		;4d5c
	ld (ix+001h),d		;4d5f
	ld (ix+002h),h		;4d62
	call L_4D6B		;4d65
	djnz L_4D5C		;4d68
	ret			;4d6a
L_4D6B:
	inc ix		;4d6b
	inc ix		;4d6d
	inc ix		;4d6f
	inc ix		;4d71
	inc h			;4d73
	inc h			;4d74
	inc h			;4d75
	inc h			;4d76
	ret			;4d77
L_4D78:
	call L_4498		;4d78
	ld a,0d8h		;4d7b
	ld b,020h		;4d7d
	ld de,00004h		;4d7f
	ld ix,0c22ch		;4d82
	ld iy,0c19ch		;4d86
	jr L_4D9E		;4d8a
L_4D8C:
	call L_4498		;4d8c
	ld a,0d8h		;4d8f
	ld b,01ch		;4d91
	ld de,00004h		;4d93
	ld ix,0c23ch		;4d96
	ld iy,0c1b0h		;4d9a
L_4D9E:
	ld (ix+000h),a		;4d9e
	ld (iy+000h),a		;4da1
	add iy,de		;4da4
	add ix,de		;4da6
	djnz L_4D9E		;4da8
	call L_4490		;4daa
	ret			;4dad
L_4DAE:
	ld a,(0c50dh)		;4dae
	or a			;4db1
	ret z			;4db2
L_4DB3:
	ld b,008h		;4db3
	ld ix,0c22ch		;4db5
	ld iy,0c19ch		;4db9
	ld a,(0e1cbh)		;4dbd
	or a			;4dc0
	jr nz,L_4DC9		;4dc1
	ld a,(0e1cch)		;4dc3
	or a			;4dc6
	jr z,L_4DD8		;4dc7
L_4DC9:
	ld a,(0c2afh)		;4dc9
	inc a			;4dcc
	and 007h		;4dcd
	ld (0c2afh),a		;4dcf
	and 004h		;4dd2
	srl a		;4dd4
	srl a		;4dd6
L_4DD8:
	ld c,a			;4dd8
	call L_4DF5		;4dd9
	ld b,018h		;4ddc
	ld c,000h		;4dde
	call L_4DF5		;4de0
	ld hl,(0c187h)		;4de3
	call 00171h		;4de6   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld hl,0c19ch		;4de9
	ld b,080h		;4dec
	ld a,(00007h)		;4dee
	ld c,a			;4df1
	otir		;4df2
	ret			;4df4
L_4DF5:
	ld de,00004h		;4df5
L_4DF8:
	ld a,(ix+000h)		;4df8
	cp 0d8h		;4dfb
	jr z,L_4E12		;4dfd
	ld (iy+000h),a		;4dff
	ld a,(ix+001h)		;4e02
	ld (iy+001h),a		;4e05
	ld a,(ix+002h)		;4e08
	ld (iy+002h),a		;4e0b
	ld a,c			;4e0e
	or a			;4e0f
	jr z,L_4E17		;4e10
L_4E12:
	ld a,0efh		;4e12
	ld (iy+000h),a		;4e14
L_4E17:
	add iy,de		;4e17
	add ix,de		;4e19
	djnz L_4DF8		;4e1b
	ret			;4e1d
L_4E1E:
	push af			;4e1e
	ld a,(0e1a3h)		;4e1f
	or a			;4e22
	jp nz,L_4F52		;4e23
	call L_4A47		;4e26
	di			;4e29
	ld hl,0674fh		;4e2a
	call L_4A98		;4e2d
	ld hl,04748h		;4e30
	call L_4A98		;4e33
	ei			;4e36
	xor a			;4e37
	ld de,00700h		;4e38
	call L_4475		;4e3b
	call L_4D8C		;4e3e
	ld a,0d8h		;4e41
	ld (0c2a4h),a		;4e43
	ld (0c2a8h),a		;4e46
	call L_4DB3		;4e49
	ld a,002h		;4e4c
	ld (0c183h),a		;4e4e
	pop af			;4e51
	call L_447D		;4e52

; ----------------------------------------------------------------------
; DATOS tabla_4E55: Tabla en linea de 7 saltos (call de p00:4E52): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x4e55..0x4e63  (14 bytes)
DATA_tabla_4E55:
	defb 063h,04eh,0d8h,04eh,0e4h,04eh,001h,04fh,00dh,04fh,027h,04fh,043h,04fh	; 4e55  cN.N.N.O.O'OCO

; ======================================================================
; CODIGO 0x4e63..0x51d2  (879 bytes)
; ======================================================================


L_4E63:
	call L_599F		;4e63
	ld a,(0dab1h)		;4e66
	ld hl,00000h		;4e69
	ld de,00020h		;4e6c
	ld b,a			;4e6f
L_4E70:
	add hl,de			;4e70
	djnz L_4E70		;4e71
	xor a			;4e73
	sbc hl,de		;4e74
	push hl			;4e76
	pop de			;4e77
	ld hl,0e590h		;4e78
	add hl,de			;4e7b
	ld b,010h		;4e7c
	ld d,000h		;4e7e
L_4E80:
	ld a,(hl)			;4e80
	inc hl			;4e81
	ld e,(hl)			;4e82
	inc hl			;4e83
	call L_4475		;4e84
	inc d			;4e87
	djnz L_4E80		;4e88
	ld a,(0dab1h)		;4e8a
	dec a			;4e8d
	add a,a			;4e8e
	ld b,000h		;4e8f
	ld c,a			;4e91
	ld hl,0e4e0h		;4e92
	add hl,bc			;4e95
	ld c,(hl)			;4e96
	inc hl			;4e97
	ld b,(hl)			;4e98
	ld h,b			;4e99
	ld l,c			;4e9a
	ld a,(hl)			;4e9b
	ld (0dab4h),a		;4e9c
	inc hl			;4e9f
	ld a,(hl)			;4ea0
	and 00fh		;4ea1
	ld (0dab6h),a		;4ea3
	ld a,(hl)			;4ea6
	srl a		;4ea7
	srl a		;4ea9
	srl a		;4eab
	srl a		;4ead
	cp 00fh		;4eaf
	jr nz,L_4EB5		;4eb1
	ld a,01dh		;4eb3
L_4EB5:
	ld (0dab5h),a		;4eb5
	inc hl			;4eb8
	ld a,(hl)			;4eb9
	and 00fh		;4eba
	ld (0dab8h),a		;4ebc
	ld (0dabbh),a		;4ebf
	ld a,(hl)			;4ec2
	srl a		;4ec3
	srl a		;4ec5
	srl a		;4ec7
	srl a		;4ec9
	ld (0dab7h),a		;4ecb
	ld (0dabah),a		;4ece
	inc hl			;4ed1
	ld (0dab2h),hl		;4ed2
	jp L_4F71		;4ed5
L_4ED8:
	call L_4FC0		;4ed8
	ld a,(0dab8h)		;4edb
	dec a			;4ede
	jp z,L_4FBD		;4edf
	jr L_4EFB		;4ee2
L_4EE4:
	ld a,(0dab7h)		;4ee4
	ld (0dabah),a		;4ee7
	ld a,(0dab6h)		;4eea
	ld b,a			;4eed
	ld a,(0dab8h)		;4eee
	ld (0dabbh),a		;4ef1
	inc a			;4ef4
	cp b			;4ef5
	jr z,L_4EFB		;4ef6
	jp nc,L_4FBD		;4ef8
L_4EFB:
	ld (0dab8h),a		;4efb
	jp L_4F71		;4efe
L_4F01:
	call L_4FC0		;4f01
	ld a,(0dab7h)		;4f04
	dec a			;4f07
	jp z,L_4FBD		;4f08
	jr L_4F21		;4f0b
L_4F0D:
	call L_4FC6		;4f0d
	ld a,(0dab5h)		;4f10
	ld b,a			;4f13
	ld a,(0dab7h)		;4f14
	ld (0dabah),a		;4f17
	inc a			;4f1a
	cp b			;4f1b
	jr z,L_4F21		;4f1c
	jp nc,L_4FBD		;4f1e
L_4F21:
	ld (0dab7h),a		;4f21
	jp L_4F71		;4f24
L_4F27:
	call 09b71h		;4f27
	ld a,004h		;4f2a
	call L_45BE		;4f2c
	ld a,(0e1a1h)		;4f2f
	or a			;4f32
	jr z,L_4F39		;4f33
	ld a,020h		;4f35
	jr L_4F4C		;4f37
L_4F39:
	ld b,01fh		;4f39
	ld a,(0e1cdh)		;4f3b
	and 001h		;4f3e
	add a,b			;4f40
	jr L_4F4C		;4f41
L_4F43:
	call 09b71h		;4f43
	xor a			;4f46
	call L_45BE		;4f47
	ld a,007h		;4f4a
L_4F4C:
	ld (0dab9h),a		;4f4c
	jp L_4FD4		;4f4f
L_4F52:
	pop af			;4f52
	ld a,001h		;4f53
	ld (0dab9h),a		;4f55
	ld a,006h		;4f58
	ld (0dab4h),a		;4f5a
	ld hl,0e590h		;4f5d
	ld b,010h		;4f60
	ld d,000h		;4f62
L_4F64:
	ld a,(hl)			;4f64
	inc hl			;4f65
	ld e,(hl)			;4f66
	inc hl			;4f67
	call L_4475		;4f68
	inc d			;4f6b
	djnz L_4F64		;4f6c
	jp L_4FD4		;4f6e
L_4F71:
	ld a,(0dab8h)		;4f71
	dec a			;4f74
	jr z,L_4F80		;4f75
	ld b,a			;4f77
	ld a,(0dab5h)		;4f78
	ld c,a			;4f7b
	xor a			;4f7c
L_4F7D:
	add a,c			;4f7d
	djnz L_4F7D		;4f7e
L_4F80:
	ld b,a			;4f80
	ld a,(0dab7h)		;4f81
	dec a			;4f84
	add a,b			;4f85
	ld b,000h		;4f86
	ld c,a			;4f88
	ld hl,(0dab2h)		;4f89
	add hl,bc			;4f8c
	ld a,(hl)			;4f8d
	cp 0ffh		;4f8e
	jr z,L_4FB1		;4f90
	bit 7,a		;4f92
	jr z,L_4FAC		;4f94
	and 001h		;4f96
	bit 0,a		;4f98
	jr nz,L_4FA5		;4f9a
	ld a,005h		;4f9c
	ld (0dab7h),a		;4f9e
	ld a,004h		;4fa1
	jr L_4FAC		;4fa3
L_4FA5:
	ld a,002h		;4fa5
	ld (0dab7h),a		;4fa7
	ld a,001h		;4faa
L_4FAC:
	ld (0dab9h),a		;4fac
	jr L_4FD4		;4faf
L_4FB1:
	ld a,(0dabbh)		;4fb1
	ld (0dab8h),a		;4fb4
	ld a,(0dabah)		;4fb7
	ld (0dab7h),a		;4fba
L_4FBD:
	ld a,001h		;4fbd
	ret			;4fbf
L_4FC0:
	ld a,(0dab7h)		;4fc0
	ld (0dabah),a		;4fc3
L_4FC6:
	ld a,(0dab8h)		;4fc6
	ld (0dabbh),a		;4fc9
	ret			;4fcc
L_4FCD:
	ld hl,(0a000h)		;4fcd
	ld (0dabch),hl		;4fd0
	ret			;4fd3
L_4FD4:
	ld a,(0dab9h)		;4fd4
	cp 01fh		;4fd7
	jr c,L_4FEA		;4fd9
	ld a,00bh		;4fdb
	call L_45DA		;4fdd
	call L_4FCD		;4fe0
	ld a,00ah		;4fe3
	call L_45DA		;4fe5
	jr L_4FF3		;4fe8
L_4FEA:
	ld a,(0dab4h)		;4fea
	call L_45DA		;4fed
	call L_4FCD		;4ff0
L_4FF3:
	ld hl,(0a002h)		;4ff3
	ld (0da5dh),hl		;4ff6
	ld a,(0dab9h)		;4ff9
	add a,a			;4ffc
	ld b,000h		;4ffd
	ld c,a			;4fff
	ld ix,0a004h		;5000
	add ix,bc		;5004
	ld l,(ix+000h)		;5006
	ld h,(ix+001h)		;5009
	ld (0dabeh),hl		;500c
	ld hl,0db42h		;500f
	ld ix,(0dabeh)		;5012
L_5016:
	ld a,(ix+000h)		;5016
	cp 0efh		;5019
	jp z,L_505E		;501b
	bit 7,a		;501e
	jr z,L_5037		;5020
	bit 6,a		;5022
	jr nz,L_503D		;5024
	and 03fh		;5026
	ld b,a			;5028
	inc b			;5029
	inc ix		;502a
	ld a,(ix+000h)		;502c
L_502F:
	ld (hl),a			;502f
	inc hl			;5030
	djnz L_502F		;5031
	inc ix		;5033
	jr L_5016		;5035
L_5037:
	ld (hl),a			;5037
	inc hl			;5038
	inc ix		;5039
	jr L_5016		;503b
L_503D:
	and 03fh		;503d
	ld b,a			;503f
	inc b			;5040
	inc ix		;5041
	push ix		;5043
L_5045:
	pop ix		;5045
	push ix		;5047
L_5049:
	ld a,(ix+000h)		;5049
	cp 0ffh		;504c
	jr z,L_5056		;504e
	ld (hl),a			;5050
	inc ix		;5051
	inc hl			;5053
	jr L_5049		;5054
L_5056:
	djnz L_5045		;5056
	pop bc			;5058
	inc ix		;5059
	jp L_5016		;505b
L_505E:
	ld a,(0dab9h)		;505e
	cp 01fh		;5061
	jr c,L_506A		;5063
	ld a,00bh		;5065
	call L_45DA		;5067
L_506A:
	ld bc,00a08h		;506a
	call 00047h		;506d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0e399h)		;5070
	or a			;5073
	jr z,L_507D		;5074
	xor a			;5076
	ld de,00700h		;5077
	call L_4475		;507a
L_507D:
	ld a,002h		;507d
	ld (0c183h),a		;507f
	call L_468F		;5082
	ld b,016h		;5085
	ld hl,01200h		;5087
	ld iy,0db42h		;508a
L_508E:
	ld c,020h		;508e
L_5090:
	ld a,(iy+000h)		;5090
	bit 7,a		;5093
	jr z,L_50C4		;5095
	bit 6,a		;5097
	jr z,L_50C4		;5099
	and 003h		;509b
	add a,033h		;509d
	push hl			;509f
	push af			;50a0
	ld a,003h		;50a1
	call L_45DA		;50a3
	pop af			;50a6
	ld hl,(0dabch)		;50a7
	ld (0df4fh),hl		;50aa
	call L_5998		;50ad
	pop hl			;50b0
	call L_4559		;50b1
	push hl			;50b4
	ld hl,(0df4fh)		;50b5
	ld (0dabch),hl		;50b8
	pop hl			;50bb
	ld a,(0dab4h)		;50bc
	call L_45DA		;50bf
	jr L_50C7		;50c2
L_50C4:
	call L_4559		;50c4
L_50C7:
	inc iy		;50c7
	dec c			;50c9
	jr nz,L_5090		;50ca
	ld de,00380h		;50cc
	add hl,de			;50cf
	djnz L_508E		;50d0
	ld a,(0e1a3h)		;50d2
	or a			;50d5
	ret nz			;50d6
	call L_469B		;50d7
	ld a,001h		;50da
	ld (0c183h),a		;50dc
	ld bc,00808h		;50df
	call 00047h		;50e2   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0dab9h)		;50e5
	cp 01fh		;50e8
	jr nc,L_50F1		;50ea
	ld a,(0dab4h)		;50ec
	jr L_50F3		;50ef
L_50F1:
	ld a,00ah		;50f1
L_50F3:
	call L_45DA		;50f3
	ld a,(0dab9h)		;50f6
	add a,a			;50f9
	ld e,a			;50fa
	ld d,000h		;50fb
	ld hl,(0a002h)		;50fd
	add hl,de			;5100
	ld e,(hl)			;5101
	inc hl			;5102
	ld d,(hl)			;5103
	ld a,(de)			;5104
	inc de			;5105
	ld h,d			;5106
	ld l,e			;5107
	ld (0da5fh),a		;5108
	call L_5115		;510b
	ld a,001h		;510e
	ld (0c183h),a		;5110
	xor a			;5113
	ret			;5114
L_5115:
	push hl			;5115
	push af			;5116
	ld c,a			;5117
	add a,a			;5118
	add a,c			;5119
	ld c,a			;511a
	ld b,000h		;511b
	ld de,0da61h		;511d
	ldir		;5120
	pop af			;5122
	pop hl			;5123
	ld e,a			;5124
	add a,a			;5125
	add a,e			;5126
	ld d,000h		;5127
	ld e,a			;5129
	add hl,de			;512a
	ld de,0db42h		;512b
L_512E:
	ld a,(hl)			;512e
	cp 0ffh		;512f
	jr z,L_5148		;5131
	bit 7,a		;5133
	jr nz,L_513C		;5135
	ld (de),a			;5137
	inc hl			;5138
	inc de			;5139
	jr L_512E		;513a
L_513C:
	and 07fh		;513c
	ld b,a			;513e
	inc hl			;513f
	ld a,(hl)			;5140
L_5141:
	ld (de),a			;5141
	inc de			;5142
	djnz L_5141		;5143
	inc hl			;5145
	jr L_512E		;5146
L_5148:
	ld hl,0da8eh		;5148
	ld bc,00020h		;514b
	call L_45B5		;514e
	ld hl,0e3e2h		;5151
	ld bc,00008h		;5154
	call L_45B5		;5157
	ld hl,0c2b1h		;515a
	ld bc,00008h		;515d
	call L_45B5		;5160
	xor a			;5163
	ld (0e198h),a		;5164
	ld (0e19ah),a		;5167
	ld (0e199h),a		;516a
	ld (0e252h),a		;516d
	ld (0e263h),a		;5170
	ld (0e269h),a		;5173
	ld (0e21fh),a		;5176
	ld (0e1d6h),a		;5179
	ld (0e1dch),a		;517c
	ld (0e1d5h),a		;517f
	ld (0e1c9h),a		;5182
	ld (0e1b7h),a		;5185
	ld (0e391h),a		;5188
	ld (0e395h),a		;518b
	ld (0e3ceh),a		;518e
	ld (0e20fh),a		;5191
	ld a,001h		;5194
	ld (0dabch),a		;5196
	ld a,(0da5fh)		;5199
	ld b,a			;519c
	ld hl,0da61h		;519d
L_51A0:
	ld a,(hl)			;51a0
	inc hl			;51a1
	ld d,(hl)			;51a2
	inc hl			;51a3
	ld e,(hl)			;51a4
	inc hl			;51a5
	push hl			;51a6
	push bc			;51a7
	call L_51CF		;51a8
	pop bc			;51ab
	pop hl			;51ac
	djnz L_51A0		;51ad
	ld a,(0dab9h)		;51af
	cp 01fh		;51b2
	jr nc,L_51C1		;51b4
	call L_5586		;51b6
	ld a,(hl)			;51b9
	cp 002h		;51ba
	jr nz,L_51C1		;51bc
	ld a,001h		;51be
	ld (hl),a			;51c0
L_51C1:
	ld a,(0dab9h)		;51c1
	cp 011h		;51c4
	jr nz,L_51CC		;51c6
	xor a			;51c8
	ld (0e312h),a		;51c9
L_51CC:
	jp L_5558		;51cc
L_51CF:
	call L_447D		;51cf

; ----------------------------------------------------------------------
; DATOS tabla_51D2: Tabla en linea de 30 saltos (call de p00:51CF): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x51d2..0x520e  (60 bytes)
DATA_tabla_51D2:
	defb 00eh,052h,01bh,052h,02dh,052h,04ah,052h,067h,052h,084h,052h,0a8h,052h,0c5h,052h	; 51d2  .R.R-RJRgR.R.R.R
	defb 0eeh,052h,00bh,053h,0eeh,052h,028h,053h,03ah,053h,051h,053h,05eh,053h,06ch,053h	; 51e2  .R.S.R(S:SQS^SlS
	defb 08dh,053h,09bh,053h,0c2h,053h,0e3h,053h,004h,054h,020h,054h,036h,054h,052h,054h	; 51f2  .S.S.S.S.T T6TRT
	defb 060h,054h,07ch,054h,08ah,054h,0c7h,054h,0e1h,054h,096h,052h	; 5202  `T|T.T.T.T.R

; ======================================================================
; CODIGO 0x520e..0x55af  (929 bytes)
; ======================================================================


L_520E:
	ld a,d			;520e
	ld (0e1a2h),a		;520f
	di			;5212
	ld hl,08e86h		;5213
	call L_4A98		;5216
	ei			;5219
	ret			;521a
L_521B:
	ld (0e1d8h),de		;521b
	di			;521f
	ld hl,07661h		;5220
	call L_4A98		;5223
	ei			;5226
	ld a,001h		;5227
	ld (0da8eh),a		;5229
	ret			;522c
L_522D:
	ld a,(0da90h)		;522d
	or a			;5230
	jr z,L_5238		;5231
	ld (0e1e9h),de		;5233
	ret			;5237
L_5238:
	ld (0e1e7h),de		;5238
	di			;523c
	ld hl,078ceh		;523d
	call L_4A98		;5240
	ei			;5243
	ld a,001h		;5244
	ld (0da90h),a		;5246
	ret			;5249
L_524A:
	ld a,(0da92h)		;524a
	or a			;524d
	jr z,L_5255		;524e
	ld (0e1f9h),de		;5250
	ret			;5254
L_5255:
	ld (0e1f7h),de		;5255
	di			;5259
	ld hl,07a86h		;525a
	call L_4A98		;525d
	ei			;5260
	ld a,001h		;5261
	ld (0da92h),a		;5263
	ret			;5266
L_5267:
	ld a,(0da94h)		;5267
	or a			;526a
	jr z,L_5272		;526b
	ld (0e224h),de		;526d
	ret			;5271
L_5272:
	ld (0e222h),de		;5272
	ld a,001h		;5276
	ld (0da94h),a		;5278
	di			;527b
	ld hl,07b98h		;527c
	call L_4A98		;527f
	ei			;5282
	ret			;5283
L_5284:
	ld (0e238h),de		;5284
	ld a,001h		;5288
	ld (0da96h),a		;528a
	di			;528d
	ld hl,07d67h		;528e
	call L_4A98		;5291
	ei			;5294
	ret			;5295
L_5296:
	ld (0e240h),de		;5296
	ld a,001h		;529a
	ld (0daa1h),a		;529c
	di			;529f
	ld hl,07ef2h		;52a0
	call L_4A98		;52a3
	ei			;52a6
	ret			;52a7
L_52A8:
	ld a,(0da98h)		;52a8
	or a			;52ab
	jr z,L_52B3		;52ac
	ld (0e1f9h),de		;52ae
	ret			;52b2
L_52B3:
	ld (0e1f7h),de		;52b3
	ld a,001h		;52b7
	ld (0da98h),a		;52b9
	di			;52bc
	ld hl,0810eh		;52bd
	call L_4A98		;52c0
	ei			;52c3
	ret			;52c4
L_52C5:
	ld a,(0c22dh)		;52c5
	bit 7,a		;52c8
	jr z,L_52D1		;52ca
	ld d,0e0h		;52cc
	xor a			;52ce
	jr L_52D5		;52cf
L_52D1:
	ld d,008h		;52d1
	ld a,001h		;52d3
L_52D5:
	ld (0e230h),a		;52d5
	ld (0e22eh),de		;52d8
	ld (0e234h),de		;52dc
	ld a,001h		;52e0
	ld (0da99h),a		;52e2
	di			;52e5
	ld hl,083afh		;52e6
	call L_4A98		;52e9
	ei			;52ec
	ret			;52ed
L_52EE:
	ld a,(0da9bh)		;52ee
	or a			;52f1
	jr z,L_52F9		;52f2
	ld (0e20dh),de		;52f4
	ret			;52f8
L_52F9:
	ld (0e20bh),de		;52f9
	ld a,001h		;52fd
	ld (0da9bh),a		;52ff
	di			;5302
	ld hl,0865ah		;5303
	call L_4A98		;5306
	ei			;5309
	ret			;530a
L_530B:
	ld a,(0da9dh)		;530b
	or a			;530e
	jr z,L_5316		;530f
	ld (0e21bh),de		;5311
	ret			;5315
L_5316:
	ld (0e219h),de		;5316
	ld a,001h		;531a
	ld (0da9dh),a		;531c
	di			;531f
	ld hl,0897bh		;5320
	call L_4A98		;5323
	ei			;5326
	ret			;5327
L_5328:
	ld a,001h		;5328
	ld (0daa1h),a		;532a
	xor a			;532d
	ld (0e393h),a		;532e
	di			;5331
	ld hl,08b26h		;5332
	call L_4A98		;5335
	ei			;5338
	ret			;5339
L_533A:
	ld a,001h		;533a
	ld (0da95h),a		;533c
	ld (0daa2h),a		;533f
	di			;5342
	ld hl,08bffh		;5343
	call L_4A98		;5346
	ld hl,0999ch		;5349
	call L_4A98		;534c
	ei			;534f
	ret			;5350
L_5351:
	ld (0e38dh),de		;5351
	di			;5355
	ld hl,0985ch		;5356
	call L_4A98		;5359
	ei			;535c
	ret			;535d
L_535E:
	ld a,001h		;535e
	ld (0daa7h),a		;5360
	di			;5363
	ld hl,09589h		;5364
	call L_4A98		;5367
	ei			;536a
	ret			;536b
L_536C:
	ld a,(0dab9h)		;536c
	ld c,a			;536f
	ld b,000h		;5370
	ld hl,0e3b4h		;5372
	add hl,bc			;5375
	ld a,(hl)			;5376
	or a			;5377
	jp nz,L_54FC		;5378
	ld (0e3b2h),de		;537b
	ld a,001h		;537f
	ld (0daach),a		;5381
	di			;5384
	ld hl,09204h		;5385
	call L_4A98		;5388
	ei			;538b
	ret			;538c
L_538D:
	ld a,001h		;538d
	ld (0daa6h),a		;538f
	di			;5392
	ld hl,093c7h		;5393
	call L_4A98		;5396
	ei			;5399
	ret			;539a
L_539B:
	ld a,(0daa7h)		;539b
	or a			;539e
	jr nz,L_53AE		;539f
	di			;53a1
	ld hl,08ebfh		;53a2
	call L_4A98		;53a5
	ei			;53a8
	ld a,001h		;53a9
	ld (0daa7h),a		;53ab
L_53AE:
	ld a,(0e252h)		;53ae
	inc a			;53b1
	ld (0e252h),a		;53b2
	add a,a			;53b5
	dec a			;53b6
	ld hl,0e252h		;53b7
	ld c,a			;53ba
	ld b,000h		;53bb
	add hl,bc			;53bd
	ld (hl),d			;53be
	inc hl			;53bf
	ld (hl),e			;53c0
	ret			;53c1
L_53C2:
	ld a,(0e1a1h)		;53c2
	or a			;53c5
	jp nz,L_54FC		;53c6
	ld a,(0e1cdh)		;53c9
	bit 0,a		;53cc
	jp nz,L_54FC		;53ce
	ld (0e389h),de		;53d1
	ld a,001h		;53d5
	ld (0daa8h),a		;53d7
	di			;53da
	ld hl,09143h		;53db
	call L_4A98		;53de
	ei			;53e1
	ret			;53e2
L_53E3:
	ld a,(0e1a1h)		;53e3
	or a			;53e6
	jp nz,L_54FC		;53e7
	ld a,(0e1cdh)		;53ea
	bit 1,a		;53ed
	jp nz,L_54FC		;53ef
	ld (0e38bh),de		;53f2
	ld a,001h		;53f6
	ld (0daa9h),a		;53f8
	di			;53fb
	ld hl,0916ch		;53fc
	call L_4A98		;53ff
	ei			;5402
	ret			;5403
L_5404:
	ld hl,0e39ch		;5404
	call L_54F3		;5407
	or a			;540a
	jp nz,L_54FC		;540b
	ld (0e39ah),de		;540e
	ld a,001h		;5412
	ld (0daaah),a		;5414
	di			;5417
	ld hl,091b9h		;5418
	call L_4A98		;541b
	ei			;541e
	ret			;541f
L_5420:
	ld (0e3cah),de		;5420
	ld (0e3cch),de		;5424
	ld a,001h		;5428
	ld (0daa7h),a		;542a
	di			;542d
	ld hl,0949ah		;542e
	call L_4A98		;5431
	ei			;5434
	ret			;5435
L_5436:
	ld hl,0e3a8h		;5436
	call L_54F3		;5439
	or a			;543c
	jp nz,L_54FC		;543d
	ld (0e3a6h),de		;5440
	ld a,001h		;5444
	ld (0daabh),a		;5446
	di			;5449
	ld hl,091deh		;544a
	call L_4A98		;544d
	ei			;5450
	ret			;5451
L_5452:
	ld a,001h		;5452
	ld (0daa5h),a		;5454
	di			;5457
	ld hl,097e8h		;5458
	call L_4A98		;545b
	ei			;545e
	ret			;545f
L_5460:
	ld hl,0e3c0h		;5460
	call L_54F3		;5463
	or a			;5466
	jp nz,L_54FC		;5467
	ld (0e3beh),de		;546a
	ld a,001h		;546e
	ld (0daadh),a		;5470
	di			;5473
	ld hl,0922ah		;5474
	call L_4A98		;5477
	ei			;547a
	ret			;547b
L_547C:
	ld a,001h		;547c
	ld (0daa4h),a		;547e
	di			;5481
	ld hl,09007h		;5482
	call L_4A98		;5485
	ei			;5488
	ret			;5489
L_548A:
	ld a,(0da97h)		;548a
	or a			;548d
	jr nz,L_549D		;548e
	di			;5490
	ld hl,090b5h		;5491
	call L_4A98		;5494
	ei			;5497
	ld a,001h		;5498
	ld (0da97h),a		;549a
L_549D:
	ld a,(0e269h)		;549d
	inc a			;54a0
	ld (0e269h),a		;54a1
	push af			;54a4
	add a,a			;54a5
	dec a			;54a6
	ld hl,0e269h		;54a7
	ld c,a			;54aa
	ld b,000h		;54ab
	add hl,bc			;54ad
	ld (hl),d			;54ae
	inc hl			;54af
	ld (hl),e			;54b0
	call L_5586		;54b1
	ld a,(hl)			;54b4
	cp 001h		;54b5
	jr z,L_54C5		;54b7
	ld a,002h		;54b9
	ld (hl),a			;54bb
	pop af			;54bc
	ld e,a			;54bd
	ld d,000h		;54be
	add hl,de			;54c0
	ld a,001h		;54c1
	ld (hl),a			;54c3
	ret			;54c4
L_54C5:
	pop af			;54c5
	ret			;54c6
L_54C7:
	ld a,001h		;54c7
	ld (0da9eh),a		;54c9
	ld a,(0e1a1h)		;54cc
	cp 003h		;54cf
	jr nz,L_54D8		;54d1
	ld a,002h		;54d3
	ld (0e1a1h),a		;54d5
L_54D8:
	di			;54d8
	ld hl,0925eh		;54d9
	call L_4A98		;54dc
	ei			;54df
	ret			;54e0
L_54E1:
	ld (0e250h),de		;54e1
	ld a,001h		;54e5
	ld (0daa6h),a		;54e7
	di			;54ea
	ld hl,08000h		;54eb
	call L_4A98		;54ee
	ei			;54f1
	ret			;54f2
L_54F3:
	ld a,(0dab9h)		;54f3
	ld c,a			;54f6
	ld b,000h		;54f7
	add hl,bc			;54f9
	ld a,(hl)			;54fa
	ret			;54fb
L_54FC:
	ld (0e267h),de		;54fc
L_5500:
	ld a,(0e267h)		;5500
	ld b,a			;5503
	ld de,00080h		;5504
	ld hl,00000h		;5507
L_550A:
	add hl,de			;550a
	djnz L_550A		;550b
	ld a,(0e268h)		;550d
	srl a		;5510
	ld e,a			;5512
	ld d,000h		;5513
	add hl,de			;5515
	push hl			;5516
	ld a,(0dab1h)		;5517
	cp 006h		;551a
	jp z,L_5538		;551c
L_551F:
	ld a,003h		;551f
	call L_45DA		;5521
	call L_5998		;5524
	pop hl			;5527
	push bc			;5528
	push de			;5529
	ld bc,03738h		;552a
	ld de,0393ah		;552d
	call 09987h		;5530
	pop de			;5533
	pop bc			;5534
	ld a,0ffh		;5535
	ret			;5537
L_5538:
	ld a,(0dab9h)		;5538
	cp 004h		;553b
	jr c,L_551F		;553d
	ld a,00ah		;553f
	call L_45DA		;5541
	call L_4FCD		;5544
	pop hl			;5547
	push bc			;5548
	push de			;5549
	ld bc,03e3eh		;554a
	ld de,06162h		;554d
	call 09987h		;5550
	pop de			;5553
	pop bc			;5554
	ld a,0ffh		;5555
	ret			;5557
L_5558:
	ld a,(0e269h)		;5558
	or a			;555b
	ret z			;555c
	ld b,a			;555d
L_555E:
	call L_5586		;555e
	ld e,b			;5561
	ld d,000h		;5562
	add hl,de			;5564
	ld (0e265h),hl		;5565
	ld a,(hl)			;5568
	or a			;5569
	jp nz,L_5583		;556a
	ld a,b			;556d
	add a,a			;556e
	dec a			;556f
	ld e,a			;5570
	ld d,000h		;5571
	ld hl,0e269h		;5573
	add hl,de			;5576
	ld d,(hl)			;5577
	inc hl			;5578
	ld e,(hl)			;5579
	ld (0e267h),de		;557a
	push bc			;557e
	call L_5500		;557f
	pop bc			;5582
L_5583:
	djnz L_555E		;5583
	ret			;5585
L_5586:
	ld hl,0e289h		;5586
	ld a,(0dab9h)		;5589
	add a,a			;558c
	add a,a			;558d
	add a,a			;558e
	ld e,a			;558f
	ld d,000h		;5590
	add hl,de			;5592
	ret			;5593
L_5594:
	ld (0df24h),de		;5594
	ld (0df2bh),a		;5598
	push hl			;559b
	push de			;559c
	ld b,000h		;559d
	ld c,017h		;559f
	call 00047h		;55a1   ; BIOS WRTVDP - Writes data in the VDP-register
	pop de			;55a4
	ld a,(0df2bh)		;55a5
	cp 003h		;55a8
	jr nc,$+26		;55aa
	call L_447D		;55ac

; ----------------------------------------------------------------------
; DATOS tabla_55AF: Tabla en linea de 3 saltos (call de p00:55AC): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x55af..0x55b5  (6 bytes)
DATA_tabla_55AF:
	defb 0b5h,055h,0bah,055h,0bfh,055h	; 55af

; ======================================================================
; CODIGO 0x55b5..0x55e5  (48 bytes)
; ======================================================================


L_55B5:
	ld hl,0e670h		;55b5
	jr L_55D5		;55b8
L_55BA:
	ld hl,0e690h		;55ba
	jr L_55D5		;55bd
L_55BF:
	ld hl,0e6d0h		;55bf
	jr L_55D5		;55c2
L_55C4:
	ld hl,0e6b0h		;55c4
	ld a,(0df2bh)		;55c7
	dec a			;55ca
	dec a			;55cb
	dec a			;55cc
	ld (0df2dh),a		;55cd
	ld a,001h		;55d0
	ld (0df2eh),a		;55d2
L_55D5:
	call L_5865		;55d5
	call L_468F		;55d8
	ld a,(0df2bh)		;55db
	cp 003h		;55de
	jr nc,$+31		;55e0
	call L_447D		;55e2

; ----------------------------------------------------------------------
; DATOS tabla_55E5: Tabla en linea de 3 saltos (call de p00:55E2): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x55e5..0x55eb  (6 bytes)
DATA_tabla_55E5:
	defb 0ebh,055h,0efh,055h,0fbh,055h	; 55e5

; ======================================================================
; CODIGO 0x55eb..0x5691  (166 bytes)
; ======================================================================


L_55EB:
	ld a,00ch		;55eb
	jr L_560B		;55ed
L_55EF:
	ld a,004h		;55ef
	call L_45DA		;55f1
	ld ix,(0a014h)		;55f4
	pop hl			;55f8
	jr L_5613		;55f9
L_55FB:
	ld a,005h		;55fb
	jr L_560B		;55fd
L_55FF:
	ld a,00dh		;55ff
	call L_45DA		;5601
	ld ix,(0a002h)		;5604
	pop hl			;5608
	jr L_5613		;5609
L_560B:
	call L_45DA		;560b
	ld ix,0a000h		;560e
	pop hl			;5612
L_5613:
	ld de,(0df24h)		;5613
	inc d			;5617
	ld a,d			;5618
	ld (0df26h),a		;5619
	call 00171h		;561c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
L_561F:
	ld b,001h		;561f
	ld a,(ix+000h)		;5621
	cp 0f0h		;5624
	jp z,L_5672		;5626
	cp 0e0h		;5629
	jp z,L_570B		;562b
	cp 0a0h		;562e
	jp z,L_570F		;5630
	cp 0b0h		;5633
	jp z,L_5713		;5635
	or a			;5638
	jr z,L_5642		;5639
	cp 010h		;563b
	jr nc,L_564C		;563d
	ld b,a			;563f
	jr L_5647		;5640
L_5642:
	inc ix		;5642
	ld b,(ix+000h)		;5644
L_5647:
	inc ix		;5647
	ld a,(ix+000h)		;5649
L_564C:
	inc ix		;564c
	push af			;564e
	ld a,(00007h)		;564f
	ld c,a			;5652
	pop af			;5653
L_5654:
	out (c),a		;5654
	dec d			;5656
	jr nz,L_566D		;5657
	push af			;5659
	ld a,(0df26h)		;565a
	ld d,a			;565d
	pop af			;565e
	dec e			;565f
	jr z,L_5672		;5660
	push de			;5662
	ld de,00080h		;5663
	add hl,de			;5666
	pop de			;5667
	push af			;5668
	call 00171h		;5669   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	pop af			;566c
L_566D:
	djnz L_5654		;566d
	jp L_561F		;566f
L_5672:
	ld a,(0df2bh)		;5672
	cp 003h		;5675
	jp c,L_56FD		;5677
	ld a,(0df2dh)		;567a
	ld b,a			;567d
	ld a,(0df2eh)		;567e
	dec a			;5681
	cp b			;5682
	jp z,L_56FD		;5683
	ld a,(0df2eh)		;5686
	inc a			;5689
	ld (0df2eh),a		;568a
	dec a			;568d
	call L_447D		;568e

; ----------------------------------------------------------------------
; DATOS tabla_5691: Tabla en linea de 6 saltos (call de p00:568E): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5691..0x569d  (12 bytes)
DATA_tabla_5691:
	defb 09dh,056h,0a0h,056h,0c8h,056h,0d8h,056h,0e8h,056h,0b7h,056h	; 5691  .V.V.V.V.V.V

; ======================================================================
; CODIGO 0x569d..0x5927  (650 bytes)
; ======================================================================


L_569D:
	jp L_56FD		;569d
L_56A0:
	ld a,00dh		;56a0
	call L_45DA		;56a2
	ld ix,(0a004h)		;56a5
	ld de,(0c185h)		;56a9
	ld hl,01631h		;56ad
	add hl,de			;56b0
	ld de,01390h		;56b1
	jp L_56F6		;56b4
L_56B7:
	call L_5701		;56b7
	ld ix,(0a002h)		;56ba
	ld hl,01557h		;56be
	add hl,de			;56c1
	ld de,02090h		;56c2
	jp L_56F6		;56c5
L_56C8:
	call L_5701		;56c8
	ld ix,(0a004h)		;56cb
	ld hl,01b42h		;56cf
	add hl,de			;56d2
	ld de,01790h		;56d3
	jr L_56F6		;56d6
L_56D8:
	call L_5701		;56d8
	ld ix,(0a006h)		;56db
	ld hl,0321bh		;56df
	add hl,de			;56e2
	ld de,01890h		;56e3
	jr L_56F6		;56e6
L_56E8:
	call L_5701		;56e8
	ld ix,(0a008h)		;56eb
	ld hl,01808h		;56ef
	add hl,de			;56f2
	ld de,01390h		;56f3
L_56F6:
	ld (0df24h),de		;56f6
	jp L_5613		;56fa
L_56FD:
	call L_469B		;56fd
	ret			;5700
L_5701:
	ld a,00eh		;5701
	call L_45DA		;5703
	ld de,(0c185h)		;5706
	ret			;570a
L_570B:
	ld a,00dh		;570b
	jr L_5715		;570d
L_570F:
	ld a,00fh		;570f
	jr L_5715		;5711
L_5713:
	ld a,00eh		;5713
L_5715:
	call L_45DA		;5715
	ld ix,(0a000h)		;5718
	jp L_561F		;571c
L_571F:
	ld (0df24h),de		;571f
	push hl			;5723
	ld hl,0e690h		;5724
	call L_5865		;5727
	ld a,004h		;572a
	call L_45DA		;572c
	ld ix,(0a014h)		;572f
	pop hl			;5733
	ld b,034h		;5734
	ld c,017h		;5736
	call 00047h		;5738   ; BIOS WRTVDP - Writes data in the VDP-register
	xor a			;573b
	ld (0df2ch),a		;573c
	ld a,034h		;573f
	ld (0df2dh),a		;5741
	ld de,(0df24h)		;5744
	ld a,d			;5748
	ld (0df26h),a		;5749
	call 00171h		;574c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
L_574F:
	ld b,001h		;574f
	ld a,(ix+000h)		;5751
	cp 0f0h		;5754
	jp z,L_579F		;5756
	or a			;5759
	jr z,L_5763		;575a
	cp 010h		;575c
	jr nc,L_576D		;575e
	ld b,a			;5760
	jr L_5768		;5761
L_5763:
	inc ix		;5763
	ld b,(ix+000h)		;5765
L_5768:
	inc ix		;5768
	ld a,(ix+000h)		;576a
L_576D:
	inc ix		;576d
	push af			;576f
	ld a,(00007h)		;5770
	ld c,a			;5773
	pop af			;5774
	ld de,(0df24h)		;5775
L_5779:
	out (c),a		;5779
	push af			;577b
	ld a,(0df2ch)		;577c
	inc a			;577f
	ld (0df2ch),a		;5780
	cp 080h		;5783
	call z,L_582B		;5785
	pop af			;5788
	dec d			;5789
	jr nz,L_5796		;578a
	push af			;578c
	ld a,(0df26h)		;578d
	ld d,a			;5790
	inc d			;5791
	pop af			;5792
	dec e			;5793
	jr z,L_579F		;5794
L_5796:
	djnz L_5779		;5796
	ld (0df24h),de		;5798
	jp L_574F		;579c
L_579F:
	ld a,03ah		;579f
L_57A1:
	ld c,003h		;57a1
L_57A3:
	ld b,0ffh		;57a3
L_57A5:
	djnz L_57A5		;57a5
	dec c			;57a7
	jr nz,L_57A3		;57a8
	push af			;57aa
	call L_582B		;57ab
	pop af			;57ae
	dec a			;57af
	jr nz,L_57A1		;57b0
	ld hl,03916h		;57b2
	ld de,0ec68h		;57b5
	ld b,014h		;57b8
	call L_5874		;57ba
	call 09b47h		;57bd
	push af			;57c0
	call L_57D6		;57c1
	pop af			;57c4
	cpl			;57c5
	ret			;57c6
L_57C7:
	ld hl,0e670h		;57c7
	jr L_57D9		;57ca
L_57CC:
	ld hl,0e6b0h		;57cc
	jr L_57D9		;57cf
L_57D1:
	ld hl,0ed28h		;57d1
	jr L_57D9		;57d4
L_57D6:
	ld hl,0e690h		;57d6
L_57D9:
	ld de,0df2eh		;57d9
	ld bc,00020h		;57dc
	ldir		;57df
	xor a			;57e1
	ld (0df4eh),a		;57e2
L_57E5:
	ld bc,01000h		;57e5
	ld hl,0df2eh		;57e8
L_57EB:
	ld a,(hl)			;57eb
	and 0f0h		;57ec
	jr z,L_57F2		;57ee
	sub 010h		;57f0
L_57F2:
	ld d,a			;57f2
	ld a,(hl)			;57f3
	and 00fh		;57f4
	jr z,L_57F9		;57f6
	dec a			;57f8
L_57F9:
	add a,d			;57f9
	ld d,a			;57fa
	ld (hl),a			;57fb
	inc hl			;57fc
	ld a,(hl)			;57fd
	or a			;57fe
	jr z,L_5802		;57ff
	dec a			;5801
L_5802:
	ld (hl),a			;5802
	ld e,a			;5803
	ld a,d			;5804
	ld d,c			;5805
	call L_4475		;5806
	inc c			;5809
	inc hl			;580a
	djnz L_57EB		;580b
	call L_581D		;580d
	ld a,(0df4eh)		;5810
	inc a			;5813
	ld (0df4eh),a		;5814
	cp 008h		;5817
	jr c,L_57E5		;5819
	xor a			;581b
	ret			;581c
L_581D:
	ld hl,010ffh		;581d
	jr L_5825		;5820
L_5822:
	ld hl,0ffffh		;5822
L_5825:
	dec hl			;5825
	ld a,h			;5826
	or a			;5827
	jr nz,L_5825		;5828
	ret			;582a
L_582B:
	push af			;582b
	push bc			;582c
	ld a,(0c198h)		;582d
	bit 0,a		;5830
	jr nz,L_5854		;5832
	ld a,(0df2dh)		;5834
	ld b,a			;5837
	ld c,017h		;5838
	call 00047h		;583a   ; BIOS WRTVDP - Writes data in the VDP-register
	xor a			;583d
	ld (0df2ch),a		;583e
	ld a,(0df2dh)		;5841
	inc a			;5844
	ld (0df2dh),a		;5845
	ld a,010h		;5848
L_584A:
	ld b,0ffh		;584a
L_584C:
	djnz L_584C		;584c
	dec a			;584e
	jr nz,L_584A		;584f
	pop bc			;5851
	pop af			;5852
	ret			;5853
L_5854:
	call L_57D6		;5854
	ld b,000h		;5857
	ld c,017h		;5859
	call 00047h		;585b   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,0ffh		;585e
	pop bc			;5860
	pop bc			;5861
	pop bc			;5862
	pop bc			;5863
	ret			;5864
L_5865:
	ld b,010h		;5865
	ld d,000h		;5867
L_5869:
	ld a,(hl)			;5869
	inc hl			;586a
	ld e,(hl)			;586b
	inc hl			;586c
	call L_4475		;586d
	inc d			;5870
	djnz L_5869		;5871
	ret			;5873
L_5874:
	push hl			;5874
	call L_4718		;5875
	pop hl			;5878
L_5879:
	ld a,(de)			;5879
	inc de			;587a
	call L_4559		;587b
	djnz L_5879		;587e
	ret			;5880
L_5881:
	ld a,096h		;5881
	jr L_5887		;5883
L_5885:
	ld a,046h		;5885
L_5887:
	ld (0e3e0h),a		;5887
	push hl			;588a
	call L_4718		;588b
	pop hl			;588e
L_588F:
	ld a,(de)			;588f
	inc de			;5890
	call L_4559		;5891
	ld a,(0e3e0h)		;5894
L_5897:
	ld c,000h		;5897
L_5899:
	dec c			;5899
	jr nz,L_5899		;589a
	dec a			;589c
	jr nz,L_5897		;589d
	djnz L_588F		;589f
	ret			;58a1
L_58A2:
	push bc			;58a2
	push de			;58a3
	push hl			;58a4
	push ix		;58a5
	push iy		;58a7
	ld iy,0e163h		;58a9
	ld l,(iy+002h)		;58ad
	ld h,(iy+003h)		;58b0
	ld b,a			;58b3
	ld ix,05925h		;58b4
L_58B8:
	inc ix		;58b8
	inc ix		;58ba
	djnz L_58B8		;58bc
	ld e,(ix+000h)		;58be
	ld d,(ix+001h)		;58c1
	add hl,de			;58c4
	ld d,h			;58c5
	ld e,l			;58c6
	ld bc,02710h		;58c7
	xor a			;58ca
	sbc hl,bc		;58cb
	jr c,L_58E4		;58cd
	ld (iy+002h),l		;58cf
	ld (iy+003h),h		;58d2
	ld l,(iy+000h)		;58d5
	ld h,(iy+001h)		;58d8
	inc hl			;58db
	ld (iy+000h),l		;58dc
	ld (iy+001h),h		;58df
	jr L_58EA		;58e2
L_58E4:
	ld (iy+002h),e		;58e4
	ld (iy+003h),d		;58e7
L_58EA:
	call L_5AAE		;58ea
	call L_5935		;58ed
	call L_58FB		;58f0
	pop iy		;58f3
	pop ix		;58f5
	pop hl			;58f7
	pop de			;58f8
	pop bc			;58f9
	ret			;58fa
L_58FB:
	ld ix,0e176h		;58fb
	ld hl,(0e165h)		;58ff
	call L_5AEA		;5902
	ld ix,0e172h		;5905
	ld hl,(0e163h)		;5909
	call L_5AEA		;590c
	ld a,003h		;590f
	call L_45DA		;5911
	ld b,008h		;5914
	call L_5998		;5916
	ld hl,00420h		;5919
	ld de,0e172h		;591c
L_591F:
	ld a,(de)			;591f
	inc de			;5920
	call L_4559		;5921
	djnz L_591F		;5924
	ret			;5926

; ----------------------------------------------------------------------
; DATOS tabla_5927: Palabras que p00:58B4 recorre con ix = 5925h + 2*b (b >=
;   1): se suman a HL
;   0x5927..0x5935  (14 bytes)
DATA_tabla_5927:
	defb 032h,000h,064h,000h,0c8h,000h,02ch,001h,0f4h,001h,088h,013h,028h,023h	; 5927  2.d...,.....(#

; ======================================================================
; CODIGO 0x5935..0x5aad  (376 bytes)
; ======================================================================


L_5935:
	ld hl,(0e163h)		;5935
	ld bc,(0e167h)		;5938
	xor a			;593c
	sbc hl,bc		;593d
	ret c			;593f
	inc bc			;5940
	inc bc			;5941
	inc bc			;5942
	inc bc			;5943
	ld (0e167h),bc		;5944
	ld a,011h		;5948
	call L_45BE		;594a
L_594D:
	ld a,(0e171h)		;594d
	inc a			;5950
	cp 00ah		;5951
	ret nc			;5953
	ld (0e171h),a		;5954
L_5957:
	ld a,003h		;5957
	call L_45DA		;5959
	call L_5998		;595c
	ld hl,00040h		;595f
	ld a,(0e171h)		;5962
	add a,01bh		;5965
	call L_4559		;5967
	ret			;596a
L_596B:
	ld hl,(0e16dh)		;596b
	inc hl			;596e
	inc hl			;596f
	inc hl			;5970
	inc hl			;5971
	inc hl			;5972
	ld (0e16dh),hl		;5973
L_5976:
	ld ix,0e182h		;5976
	ld hl,(0e16dh)		;597a
	call L_5AEA		;597d
	ld a,003h		;5980
	call L_45DA		;5982
	ld b,003h		;5985
	call L_5998		;5987
	ld hl,00c30h		;598a
	ld de,0e183h		;598d
L_5990:
	ld a,(de)			;5990
	inc de			;5991
	call L_4559		;5992
	djnz L_5990		;5995
	ret			;5997
L_5998:
	ld hl,(0a014h)		;5998
	ld (0dabch),hl		;599b
	ret			;599e
L_599F:
	ld a,003h		;599f
	call L_45DA		;59a1
	call L_5998		;59a4
	ld hl,00020h		;59a7
	ld a,(0dab1h)		;59aa
	add a,01bh		;59ad
	call L_4559		;59af
	ret			;59b2
L_59B3:
	ld ix,0e186h		;59b3
	ld hl,(0e16fh)		;59b7
	call L_5AEA		;59ba
	ld a,003h		;59bd
	call L_45DA		;59bf
	ld b,003h		;59c2
	call L_5998		;59c4
	ld hl,00c14h		;59c7
	ld de,0e187h		;59ca
L_59CD:
	ld a,(de)			;59cd
	inc de			;59ce
	call L_4559		;59cf
	djnz L_59CD		;59d2
	ret			;59d4
L_59D5:
	ld a,(0e18eh)		;59d5
	ld c,a			;59d8
	xor a			;59d9
	ld (0e18eh),a		;59da
	ld hl,000d9h		;59dd
	ld de,(0c185h)		;59e0
	add hl,de			;59e4
	ld (0e18fh),hl		;59e5
	jr L_59EC		;59e8
L_59EA:
	ld c,01eh		;59ea
L_59EC:
	ld hl,(0e18fh)		;59ec
	ld a,(0e18eh)		;59ef
	ld b,a			;59f2
	xor a			;59f3
	ld e,000h		;59f4
	call L_5B14		;59f6
	ld a,b			;59f9
	ld (0e18eh),a		;59fa
	ld (0e18fh),hl		;59fd
	dec c			;5a00
	jr nz,L_59EC		;5a01
	ret			;5a03
L_5A04:
	push af			;5a04
	ld hl,(0e18fh)		;5a05
	ld a,(0e18eh)		;5a08
	ld b,a			;5a0b
	pop af			;5a0c
	ld e,000h		;5a0d
	call L_5B14		;5a0f
	ld a,b			;5a12
	ld (0e18eh),a		;5a13
	ld (0e18fh),hl		;5a16
	bit 7,a		;5a19
	jr nz,L_5A20		;5a1b
	cp 000h		;5a1d
	ret nz			;5a1f
L_5A20:
	ld a,001h		;5a20
	ld (0daaeh),a		;5a22
	ret			;5a25
L_5A26:
	ld a,(0e18bh)		;5a26
	or a			;5a29
	ret z			;5a2a
	ld c,a			;5a2b
	xor a			;5a2c
	ld (0e18bh),a		;5a2d
	ld hl,004d9h		;5a30
	ld de,(0c185h)		;5a33
	add hl,de			;5a37
	ld (0e18ch),hl		;5a38
	jr L_5A41		;5a3b
L_5A3D:
	or a			;5a3d
	jr z,L_5A77		;5a3e
	ld c,a			;5a40
L_5A41:
	ld hl,(0e18ch)		;5a41
	ld a,(0e18bh)		;5a44
	ld b,a			;5a47
	xor a			;5a48
	ld e,001h		;5a49
	call L_5B14		;5a4b
	ld a,b			;5a4e
	ld (0e18bh),a		;5a4f
	ld (0e18ch),hl		;5a52
	dec c			;5a55
	jr nz,L_5A41		;5a56
	ret			;5a58
L_5A59:
	ld a,(0e18bh)		;5a59
	ld b,a			;5a5c
L_5A5D:
	push bc			;5a5d
	ld hl,(0e18ch)		;5a5e
	ld a,(0e18bh)		;5a61
	ld b,a			;5a64
	ld a,001h		;5a65
	ld e,001h		;5a67
	call L_5B14		;5a69
	ld a,b			;5a6c
	ld (0e18bh),a		;5a6d
	ld (0e18ch),hl		;5a70
	pop bc			;5a73
	djnz L_5A5D		;5a74
	ret			;5a76
L_5A77:
	ld a,(0e18bh)		;5a77
	or a			;5a7a
	ret z			;5a7b
L_5A7C:
	ld hl,(0e18fh)		;5a7c
	ld a,(0e18eh)		;5a7f
	ld b,a			;5a82
	xor a			;5a83
	ld e,000h		;5a84
	call L_5B14		;5a86
	ld a,b			;5a89
	ld (0e18eh),a		;5a8a
	ld (0e18fh),hl		;5a8d
	ld hl,(0e18ch)		;5a90
	ld a,(0e18bh)		;5a93
	ld b,a			;5a96
	ld a,001h		;5a97
	ld e,001h		;5a99
	call L_5B14		;5a9b
	ld a,b			;5a9e
	ld (0e18bh),a		;5a9f
	ld (0e18ch),hl		;5aa2
	or a			;5aa5
	ret z			;5aa6
	ld b,0ffh		;5aa7
L_5AA9:
	djnz L_5AA9		;5aa9
	jr L_5A7C		;5aab

; ----------------------------------------------------------------------
; DATOS resto_5AAD: Un `ret` detras del `jr` de p00:5AAB; sin referencia:
;   ningun operando del codigo apunta aqui y el trazado no tiene puntos
;   ciegos, asi que ningun camino llega
;   0x5aad..0x5aae  (1 bytes)
DATA_resto_5AAD:
	defb 0c9h	; 5aad

; ======================================================================
; CODIGO 0x5aae..0x5b17  (105 bytes)
; ======================================================================


L_5AAE:
	ld bc,(0e169h)		;5aae
	ld hl,(0e163h)		;5ab2
	xor a			;5ab5
	sbc hl,bc		;5ab6
	jr z,L_5ABD		;5ab8
	jr nc,L_5AC8		;5aba
	ret			;5abc
L_5ABD:
	ld bc,(0e16bh)		;5abd
	ld hl,(0e165h)		;5ac1
	xor a			;5ac4
	sbc hl,bc		;5ac5
	ret c			;5ac7
L_5AC8:
	ld hl,(0e163h)		;5ac8
	ld (0e169h),hl		;5acb
	ld hl,(0e165h)		;5ace
	ld (0e16bh),hl		;5ad1
	ret			;5ad4
L_5AD5:
	ld ix,0e17ah		;5ad5
	ld hl,(0e169h)		;5ad9
	call L_5AEA		;5adc
	ld ix,0e17eh		;5adf
	ld hl,(0e16bh)		;5ae3
	call L_5AEA		;5ae6
	ret			;5ae9
L_5AEA:
	ld bc,003e8h		;5aea
	call L_5B03		;5aed
	ld bc,00064h		;5af0
	call L_5B03		;5af3
	ld bc,0000ah		;5af6
	call L_5B03		;5af9
	ld a,l			;5afc
	add a,01bh		;5afd
	ld (ix+000h),a		;5aff
	ret			;5b02
L_5B03:
	xor a			;5b03
L_5B04:
	sbc hl,bc		;5b04
	jr c,L_5B0B		;5b06
	inc a			;5b08
	jr L_5B04		;5b09
L_5B0B:
	add hl,bc			;5b0b
	add a,01bh		;5b0c
	ld (ix+000h),a		;5b0e
	inc ix		;5b11
	ret			;5b13
L_5B14:
	call L_447D		;5b14

; ----------------------------------------------------------------------
; DATOS tabla_5B17: Tabla en linea de 2 saltos (call de p00:5B14): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5b17..0x5b1b  (4 bytes)
DATA_tabla_5B17:
	defb 01bh,05bh,04ah,05bh	; 5b17

; ======================================================================
; CODIGO 0x5b1b..0x5b8b  (112 bytes)
; ======================================================================


L_5B1B:
	ld a,b			;5b1b
	cp 01eh		;5b1c
	jp nc,L_5B6D		;5b1e
	inc a			;5b21
	ld b,a			;5b22
	push bc			;5b23
	push hl			;5b24
	call L_4498		;5b25
	ld b,006h		;5b28
L_5B2A:
	call 00171h		;5b2a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;5b2d
	ld c,a			;5b30
	ld a,e			;5b31
	or a			;5b32
	jr z,L_5B39		;5b33
	ld a,044h		;5b35
	jr L_5B3B		;5b37
L_5B39:
	ld a,033h		;5b39
L_5B3B:
	out (c),a		;5b3b
	push de			;5b3d
	ld de,00080h		;5b3e
	add hl,de			;5b41
	pop de			;5b42
	djnz L_5B2A		;5b43
	pop hl			;5b45
	inc hl			;5b46
	jp L_5B6D		;5b47
L_5B4A:
	ld a,b			;5b4a
	or a			;5b4b
	jp z,L_5B6D		;5b4c
	dec hl			;5b4f
	dec a			;5b50
	ld b,a			;5b51
	push bc			;5b52
	push de			;5b53
	push hl			;5b54
	call L_4498		;5b55
	ld b,006h		;5b58
L_5B5A:
	call 00171h		;5b5a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;5b5d
	ld c,a			;5b60
	ld a,077h		;5b61
	out (c),a		;5b63
	ld de,00080h		;5b65
	add hl,de			;5b68
	djnz L_5B5A		;5b69
	pop hl			;5b6b
	pop de			;5b6c
L_5B6D:
	call L_4490		;5b6d
	pop bc			;5b70
	ret			;5b71
L_5B72:
	push af			;5b72
	ld a,00fh		;5b73
	call L_45BE		;5b75
	xor a			;5b78
	ld (0c193h),a		;5b79
	ld (0e3d6h),a		;5b7c
	ld (0e19ah),a		;5b7f
	ld a,001h		;5b82
	ld (0e199h),a		;5b84
	pop af			;5b87
	call L_447D		;5b88

; ----------------------------------------------------------------------
; DATOS tabla_5B8B: Tabla en linea de 11 saltos (call de p00:5B88): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5b8b..0x5ba1  (22 bytes)
DATA_tabla_5B8B:
	defb 046h,05ch,021h,05ch,02dh,05ch,046h,05ch,021h,05ch,02dh,05ch,046h,05ch,02dh,05ch	; 5b8b  F\!\-\F\!\-\F\-\
	defb 054h,05ch,01ah,05ch,01dh,05ch	; 5b9b

; ======================================================================
; CODIGO 0x5ba1..0x5bc6  (37 bytes)
; ======================================================================


L_5BA1:
	ld a,023h		;5ba1
	call L_45BE		;5ba3
	xor a			;5ba6
	ld (0e3d6h),a		;5ba7
	ld (0c193h),a		;5baa
	ld a,001h		;5bad
	ld (0e199h),a		;5baf
	call L_418E		;5bb2
	and 001h		;5bb5
	jp z,L_5C08		;5bb7
	xor a			;5bba
	ld (0e19ah),a		;5bbb
	call L_418E		;5bbe
	and 01fh		;5bc1
	call L_447D		;5bc3

; ----------------------------------------------------------------------
; DATOS tabla_5BC6: Tabla en linea de 33 saltos (call de p00:5BC3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5bc6..0x5c08  (66 bytes)
DATA_tabla_5BC6:
	defb 008h,05ch,025h,05ch,01ah,05ch,029h,05ch,008h,05ch,025h,05ch,008h,05ch,025h,05ch	; 5bc6  .\%\.\)\.\%\.\%\
	defb 01dh,05ch,025h,05ch,008h,05ch,050h,05ch,035h,05ch,008h,05ch,01dh,05ch,031h,05ch	; 5bd6  .\%\.\P\5\.\.\1\
	defb 025h,05ch,025h,05ch,008h,05ch,025h,05ch,029h,05ch,029h,05ch,029h,05ch,029h,05ch	; 5be6  %\%\.\%\)\)\)\)\
	defb 008h,05ch,05eh,05ch,008h,05ch,046h,05ch,031h,05ch,050h,05ch,035h,05ch,046h,05ch	; 5bf6  .\^\.\F\1\P\5\F\
	defb 042h,05ch	; 5c06

; ======================================================================
; CODIGO 0x5c08..0x5d24  (284 bytes)
; ======================================================================


L_5C08:
	ld (0e3d8h),ix		;5c08
	ld a,001h		;5c0c
	ld (0e3d6h),a		;5c0e
	ld (0e19ah),a		;5c11
	ld bc,01108h		;5c14
	jp L_5C66		;5c17
L_5C1A:
	xor a			;5c1a
	jr L_5C60		;5c1b
L_5C1D:
	ld a,001h		;5c1d
	jr L_5C60		;5c1f
L_5C21:
	ld a,002h		;5c21
	jr L_5C60		;5c23
L_5C25:
	ld a,003h		;5c25
	jr L_5C60		;5c27
L_5C29:
	ld a,004h		;5c29
	jr L_5C60		;5c2b
L_5C2D:
	ld a,005h		;5c2d
	jr L_5C60		;5c2f
L_5C31:
	ld a,008h		;5c31
	jr L_5C60		;5c33
L_5C35:
	call L_418E		;5c35
	and 00fh		;5c38
	cp 003h		;5c3a
	jr nz,L_5C25		;5c3c
	ld a,009h		;5c3e
	jr L_5C60		;5c40
L_5C42:
	ld a,00ah		;5c42
	jr L_5C60		;5c44
L_5C46:
	ld a,(0e1cah)		;5c46
	or a			;5c49
	jr nz,L_5C50		;5c4a
	ld a,00bh		;5c4c
	jr L_5C60		;5c4e
L_5C50:
	ld a,00ch		;5c50
	jr L_5C60		;5c52
L_5C54:
	ld a,(0e1c2h)		;5c54
	or a			;5c57
	jr nz,L_5C50		;5c58
	ld a,00dh		;5c5a
	jr L_5C60		;5c5c
L_5C5E:
	ld a,010h		;5c5e
L_5C60:
	ld (0e19bh),a		;5c60
	ld c,a			;5c63
	ld b,010h		;5c64
L_5C66:
	ld a,(ix+000h)		;5c66
	dec a			;5c69
	ld (0c29ch),a		;5c6a
	ld (0c2a0h),a		;5c6d
	ld a,(ix+001h)		;5c70
	ld (0c29dh),a		;5c73
	ld (0c2a1h),a		;5c76
	ld a,0e0h		;5c79
	ld (0c29eh),a		;5c7b
	ld a,0e4h		;5c7e
	ld (0c2a2h),a		;5c80
	ld de,0e01dh		;5c83
	ld a,002h		;5c86
	call L_4ABA		;5c88
	ld a,001h		;5c8b
	ld (0c2b7h),a		;5c8d
L_5C90:
	ld a,(0e3d6h)		;5c90
	or a			;5c93
	jp nz,L_5CD3		;5c94
	ld a,(0e199h)		;5c97
	or a			;5c9a
	ret z			;5c9b
	ld a,(0e19ah)		;5c9c
	or a			;5c9f
	jr nz,L_5CD3		;5ca0
	ld a,(0e3e8h)		;5ca2
	cp 001h		;5ca5
	jr nz,L_5CD3		;5ca7
	ld a,00eh		;5ca9
	call L_45BE		;5cab
	ld a,00fh		;5cae
	ld (0c29ch),a		;5cb0
	ld (0c2a0h),a		;5cb3
	ld a,090h		;5cb6
	ld (0c29dh),a		;5cb8
	ld (0c2a1h),a		;5cbb
	xor a			;5cbe
	ld (0c193h),a		;5cbf
	ld a,001h		;5cc2
	ld (0e19ah),a		;5cc4
	call L_5D1E		;5cc7
L_5CCA:
	di			;5cca
	ld hl,L_5C90		;5ccb
	call L_4A98		;5cce
	ei			;5cd1
	ret			;5cd2
L_5CD3:
	ld b,004h		;5cd3
	ld a,(0e3d6h)		;5cd5
	or a			;5cd8
	jr z,L_5CF9		;5cd9
	call L_4498		;5cdb
	ld a,(0e3d7h)		;5cde
	inc a			;5ce1
	and 001h		;5ce2
	ld (0e3d7h),a		;5ce4
	add a,008h		;5ce7
	ld c,a			;5ce9
	ld b,011h		;5cea
	ld de,0e01dh		;5cec
	ld a,002h		;5cef
	call L_4ABA		;5cf1
	call L_4490		;5cf4
	ld b,001h		;5cf7
L_5CF9:
	ld a,(0c193h)		;5cf9
	cp b			;5cfc
	jr c,L_5CCA		;5cfd
	ld a,0d8h		;5cff
	ld (0c29ch),a		;5d01
	ld (0c2a0h),a		;5d04
	xor a			;5d07
	ld (0e3d6h),a		;5d08
	ld a,(0e198h)		;5d0b
	and 00fh		;5d0e
	bit 0,a		;5d10
	jr z,L_5D16		;5d12
	res 0,a		;5d14
L_5D16:
	ld (0e198h),a		;5d16
	xor a			;5d19
	ld (0c2b7h),a		;5d1a
	ret			;5d1d
L_5D1E:
	ld a,(0e19bh)		;5d1e
	call L_447D		;5d21

; ----------------------------------------------------------------------
; DATOS tabla_5D24: Tabla en linea de 17 saltos (call de p00:5D21): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5d24..0x5d46  (34 bytes)
DATA_tabla_5D24:
	defb 046h,05dh,04ah,05dh,050h,05dh,05ah,05dh,05eh,05dh,06dh,05dh,06dh,05dh,06dh,05dh	; 5d24  F]J]P]Z]^]m]m]m]
	defb 079h,05dh,088h,05dh,091h,05dh,09bh,05dh,0ach,05dh,0b8h,05dh,0c9h,05dh,0c9h,05dh	; 5d34  y].].].].].].].]
	defb 0c9h,05dh	; 5d44

; ======================================================================
; CODIGO 0x5d46..0x5ffd  (695 bytes)
; ======================================================================


L_5D46:
	ld a,002h		;5d46
	jr L_5D4C		;5d48
L_5D4A:
	ld a,001h		;5d4a
L_5D4C:
	call L_5A3D		;5d4c
	ret			;5d4f
L_5D50:
	ld a,013h		;5d50
	call L_45BE		;5d52
	xor a			;5d55
	call L_5A3D		;5d56
	ret			;5d59
L_5D5A:
	call L_596B		;5d5a
	ret			;5d5d
L_5D5E:
	ld a,014h		;5d5e
	call L_45BE		;5d60
	ld a,001h		;5d63
	ld (0e1c4h),a		;5d65
	xor a			;5d68
	ld (0c195h),a		;5d69
	ret			;5d6c
L_5D6D:
	ld a,(0e16fh)		;5d6d
	add a,006h		;5d70
	ld (0e16fh),a		;5d72
	call L_59B3		;5d75
	ret			;5d78
L_5D79:
	ld a,012h		;5d79
	call L_45BE		;5d7b
	ld a,001h		;5d7e
	ld (0e19fh),a		;5d80
	xor a			;5d83
	ld (0c196h),a		;5d84
	ret			;5d87
L_5D88:
	ld a,011h		;5d88
	call L_45BE		;5d8a
	call L_594D		;5d8d
	ret			;5d90
L_5D91:
	ld a,001h		;5d91
	ld (0e1cfh),a		;5d93
	xor a			;5d96
	ld (0c194h),a		;5d97
	ret			;5d9a
L_5D9B:
	ld a,001h		;5d9b
	ld (0e1cah),a		;5d9d
	ld a,005h		;5da0
	call L_58A2		;5da2
	call L_4718		;5da5
	call L_473B		;5da8
	ret			;5dab
L_5DAC:
	ld a,001h		;5dac
	ld (0e1d4h),a		;5dae
	call L_4718		;5db1
	call L_472E		;5db4
	ret			;5db7
L_5DB8:
	ld a,(0e1c2h)		;5db8
	or a			;5dbb
	jp nz,L_5D5A		;5dbc
	ld a,001h		;5dbf
	ld (0e1c7h),a		;5dc1
	xor a			;5dc4
	ld (0e1c8h),a		;5dc5
	ret			;5dc8
L_5DC9:
	ld a,001h		;5dc9
	ld (0e1cbh),a		;5dcb
	ld a,015h		;5dce
	call L_45BE		;5dd0
	xor a			;5dd3
	ld (0c194h),a		;5dd4
	ret			;5dd7
L_5DD8:
	call 09b71h		;5dd8
	ld bc,00a08h		;5ddb
	call 00047h		;5dde   ; BIOS WRTVDP - Writes data in the VDP-register
	call L_468F		;5de1
	ld hl,(0c185h)		;5de4
	ld bc,07fffh		;5de7
	xor a			;5dea
	call 0016bh		;5deb   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 06742h		;5dee
	call L_469B		;5df1
	xor a			;5df4
	ld de,00f00h		;5df5
	call L_4475		;5df8
	ld hl,02c0ch		;5dfb
	ld de,0eae0h		;5dfe
	ld b,01ah		;5e01
	call L_5874		;5e03
	ld hl,0332ch		;5e06
	ld de,0eb00h		;5e09
	ld b,008h		;5e0c
	call L_5874		;5e0e
	call L_4930		;5e11
	push af			;5e14
	ld a,077h		;5e15
	ld de,00f07h		;5e17
	call L_4475		;5e1a
	pop af			;5e1d
	or a			;5e1e
	jr z,L_5E51		;5e1f
	call L_44BD		;5e21
	ld hl,08000h		;5e24
	ld de,07fd4h		;5e27
	call L_571F		;5e2a
	or a			;5e2d
	jr nz,L_5E51		;5e2e
	call L_44B9		;5e30
	ld hl,08000h		;5e33
	ld de,07fd4h		;5e36
	xor a			;5e39
	call L_5594		;5e3a
	ld a,001h		;5e3d
	call L_45BE		;5e3f
	call 09b3fh		;5e42
	push af			;5e45
	call L_57C7		;5e46
	pop af			;5e49
	or a			;5e4a
	jp z,L_5E51		;5e4b
	jp L_5DD8		;5e4e
L_5E51:
	call 09b71h		;5e51
	call L_44B4		;5e54
	ld hl,08000h		;5e57
	ld de,01800h		;5e5a
	add hl,de			;5e5d
	ld de,07fd4h		;5e5e
	ld a,001h		;5e61
	call L_5594		;5e63
	ld bc,00808h		;5e66
	call 00047h		;5e69   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;5e6c
L_5E6D:
	call L_4718		;5e6d
	ld de,0eb18h		;5e70
	ld hl,05498h		;5e73
	ld b,012h		;5e76
	call L_5874		;5e78
	ld de,0eb30h		;5e7b
	ld hl,05920h		;5e7e
	ld b,00ah		;5e81
	call L_5874		;5e83
	ld de,0eb40h		;5e86
	ld hl,05e20h		;5e89
	ld b,00fh		;5e8c
	call L_5874		;5e8e
	call L_469B		;5e91
	call L_5EF2		;5e94
L_5E97:
	ld a,(0c199h)		;5e97
	push af			;5e9a
	xor a			;5e9b
	ld (0c199h),a		;5e9c
	pop af			;5e9f
	or a			;5ea0
	jr z,L_5ED1		;5ea1
	bit 0,a		;5ea3
	jr z,L_5EB2		;5ea5
	ld a,(0dedbh)		;5ea7
	or a			;5eaa
	jr z,L_5E97		;5eab
	call L_5EF2		;5ead
	jr L_5ED1		;5eb0
L_5EB2:
	bit 1,a		;5eb2
	jr z,L_5ED1		;5eb4
	ld a,(0dedbh)		;5eb6
	cp 001h		;5eb9
	jr z,L_5E97		;5ebb
	ld a,001h		;5ebd
	ld (0dedbh),a		;5ebf
	ld hl,0591bh		;5ec2
	xor a			;5ec5
	call L_4559		;5ec6
	ld hl,05e1bh		;5ec9
	ld a,032h		;5ecc
	call L_4559		;5ece
L_5ED1:
	ld a,(0c198h)		;5ed1
	push af			;5ed4
	xor a			;5ed5
	ld (0c198h),a		;5ed6
	pop af			;5ed9
	or a			;5eda
	jp z,L_5E97		;5edb
	bit 0,a		;5ede
	jr z,L_5E97		;5ee0
	ld a,(0dedbh)		;5ee2
	or a			;5ee5
	ret nz			;5ee6
	call L_57D6		;5ee7
	ld a,001h		;5eea
	ld (0dab1h),a		;5eec
	jp 0649bh		;5eef
L_5EF2:
	xor a			;5ef2
	ld (0dedbh),a		;5ef3
	ld hl,0591bh		;5ef6
	ld a,032h		;5ef9
	call L_4559		;5efb
	ld hl,05e1bh		;5efe
	xor a			;5f01
	call L_4559		;5f02
	ret			;5f05
L_5F06:
	call L_4D8C		;5f06
	call L_4DB3		;5f09
	call L_468F		;5f0c
	ld a,002h		;5f0f
	ld (0e1a3h),a		;5f11
	ld a,006h		;5f14
	call L_45DA		;5f16
	call L_4FCD		;5f19
	call L_4E1E		;5f1c
	ld a,00fh		;5f1f
	call L_45DA		;5f21
	ld hl,(0a002h)		;5f24
	ld (0dabch),hl		;5f27
	ld hl,04338h		;5f2a
	ld d,000h		;5f2d
	ld bc,00403h		;5f2f
L_5F32:
	push bc			;5f32
L_5F33:
	ld a,d			;5f33
	call L_4559		;5f34
	inc d			;5f37
	djnz L_5F33		;5f38
	push de			;5f3a
	ld de,003f0h		;5f3b
	add hl,de			;5f3e
	pop de			;5f3f
	pop bc			;5f40
	dec c			;5f41
	jr nz,L_5F32		;5f42
	ld a,006h		;5f44
	call L_45DA		;5f46
	ld hl,(0a000h)		;5f49
	ld (0dabch),hl		;5f4c
	ld hl,05e38h		;5f4f
	ld de,(0a014h)		;5f52
	ld bc,00403h		;5f56
L_5F59:
	push bc			;5f59
L_5F5A:
	ld a,(de)			;5f5a
	call L_4559		;5f5b
	inc de			;5f5e
	djnz L_5F5A		;5f5f
	push de			;5f61
	ld de,003f0h		;5f62
	add hl,de			;5f65
	pop de			;5f66
	pop bc			;5f67
	dec c			;5f68
	jr nz,L_5F59		;5f69
	ld bc,00808h		;5f6b
	call 00047h		;5f6e   ; BIOS WRTVDP - Writes data in the VDP-register
	call L_469B		;5f71
	ld a,022h		;5f74
	ld bc,090a4h		;5f76
	ld de,090b4h		;5f79
	ld h,000h		;5f7c
	ld ix,0c22ch		;5f7e
	call L_4D36		;5f82
	ld a,004h		;5f85
	ld bc,00080h		;5f87
	ld de,00001h		;5f8a
	call L_4ABA		;5f8d
	ld a,022h		;5f90
	ld bc,0d0a4h		;5f92
	ld de,0d0b4h		;5f95
	ld h,020h		;5f98
	ld ix,0c24ch		;5f9a
	call L_4D36		;5f9e
	ld a,004h		;5fa1
	ld bc,00d00h		;5fa3
	ld de,02009h		;5fa6
	call L_4ABA		;5fa9
	call L_4A47		;5fac
	xor a			;5faf
	ld (0e252h),a		;5fb0
	ld (0e263h),a		;5fb3
	ld (0c2b3h),a		;5fb6
	ld (0daa7h),a		;5fb9
	ld de,09678h		;5fbc
	call L_539B		;5fbf
	ld de,09678h		;5fc2
	call L_539B		;5fc5
	ld hl,00102h		;5fc8
	ld (0e3d2h),hl		;5fcb
	ld (0e3d4h),hl		;5fce
	di			;5fd1
	ld hl,060d7h		;5fd2
	call L_4A98		;5fd5
	ld hl,08e86h		;5fd8
	call L_4A98		;5fdb
	ei			;5fde
	ld a,003h		;5fdf
	ld (0e1a2h),a		;5fe1
	ld a,001h		;5fe4
	ld (0c183h),a		;5fe6
L_5FE9:
	call L_419B		;5fe9
	ld a,(0c24dh)		;5fec
	cp 0a8h		;5fef
	jr nc,L_5FE9		;5ff1
	call 09b71h		;5ff3
	ld a,020h		;5ff6
	ld bc,0900fh		;5ff8
	ld h,0e0h		;5ffb

; ----------------------------------------------------------------------
; DATOS ld_ix_partido: `ld ix,0C29Ch` que empieza aqui y acaba en p01:6000: el
;   codigo sigue de largo del banco 0 al 1 (es codigo; el trazado por bancos
;   no puede verla entera)
;   0x5ffd..0x6000  (3 bytes)
DATA_ld_ix_partido:
	defb 0ddh,021h,09ch	; 5ffd
