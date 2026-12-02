; ==========================================================================
; LUPIN III - CAGLIOSTRO NO SHIRO - Toho (1987) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 01 (en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS ld_ix_partido_fin: Ultimo byte del `ld ix,0C29Ch` de p00:5FFD
;   0x6000..0x6001  (1 bytes)
DATA_ld_ix_partido_fin:
	defb 0c2h	; 6000

; ======================================================================
; CODIGO 0x6001..0x643b  (1082 bytes)
; ======================================================================


L_6001:
	call 04d36h		;6001
	ld a,002h		;6004
	ld bc,0100dh		;6006
	ld de,0e01dh		;6009
	call 04abah		;600c
	ld a,00eh		;600f
	call 045beh		;6011
	xor a			;6014
	ld (0c193h),a		;6015
L_6018:
	call 0419bh		;6018
	ld a,(0c193h)		;601b
	cp 002h		;601e
	jr nz,L_6018		;6020
	ld a,0d8h		;6022
	ld (0c29ch),a		;6024
	ld (0c2a0h),a		;6027
	ld a,001h		;602a
	ld (0dab1h),a		;602c
	call L_671D		;602f
	call 04498h		;6032
	call 044b4h		;6035
	call 04490h		;6038
	ld bc,00a08h		;603b
	call 00047h		;603e   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,077h		;6041
	ld de,00f07h		;6043
	call 04475h		;6046
	ld a,00fh		;6049
	call 045dah		;604b
	ld hl,(0a00eh)		;604e
	ld de,0ee00h		;6051
	ld bc,(0a010h)		;6054
	ldir		;6058
	ld a,00fh		;605a
	call 045dah		;605c
	ld hl,(0a016h)		;605f
	ld de,0ef80h		;6062
	ld bc,00012h		;6065
	ldir		;6068
	ld ix,0ef80h		;606a
	ld de,0ee00h		;606e
	ld b,006h		;6071
L_6073:
	push bc			;6073
	ld l,(ix+000h)		;6074
	ld h,(ix+001h)		;6077
	ld b,(ix+002h)		;607a
	inc ix		;607d
	inc ix		;607f
	inc ix		;6081
	call 05885h		;6083
	call 05822h		;6086
	pop bc			;6089
	djnz L_6073		;608a
	ld a,001h		;608c
	ld (0e1c0h),a		;608e
	ld a,0ffh		;6091
	ld (0e1aah),a		;6093
	ld a,028h		;6096
	ld (0e1bfh),a		;6098
	call 0493ah		;609b
	call 05822h		;609e
	call 046c1h		;60a1
	ld a,(0e1cdh)		;60a4
	bit 0,a		;60a7
	call nz,091a5h		;60a9
	ld a,(0e1cdh)		;60ac
	bit 1,a		;60af
	call nz,09195h		;60b1
	xor a			;60b4
	ld (0e1a3h),a		;60b5
	ld a,003h		;60b8
	ld (0dab1h),a		;60ba
	ld (0e1c7h),a		;60bd
	ld a,005h		;60c0
	ld (0dab9h),a		;60c2
	ld a,008h		;60c5
	ld (0dab4h),a		;60c7
	ld hl,0e5d0h		;60ca
	call 05865h		;60cd
	ld bc,00808h		;60d0
	call 00047h		;60d3   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;60d6
L_60D7:
	ld a,(0c24dh)		;60d7
	cp 0a4h		;60da
	ret c			;60dc
	di			;60dd
	ld hl,L_60D7		;60de
	call 04a98h		;60e1
	ei			;60e4
	ld hl,(0e3d4h)		;60e5
	dec hl			;60e8
	ld (0e3d4h),hl		;60e9
	ld a,h			;60ec
	or a			;60ed
	ret nz			;60ee
	ld a,004h		;60ef
	ld bc,08100h		;60f1
	ld hl,0c24ch		;60f4
	call 04c77h		;60f7
	ld hl,(0e3d2h)		;60fa
	ld (0e3d4h),hl		;60fd
	ret			;6100
L_6101:
	xor a			;6101
	ld (0e1cbh),a		;6102
	ld (0e1cch),a		;6105
	call 09b71h		;6108
	call 04d8ch		;610b
	ld a,019h		;610e
	call 045beh		;6110
	ld bc,0000eh		;6113
	ld de,00001h		;6116
	call L_6150		;6119
	ld a,0efh		;611c
	ld (0c22ch),a		;611e
	ld (0c230h),a		;6121
	call L_6146		;6124
	ld bc,00010h		;6127
	ld de,00803h		;612a
	call L_6150		;612d
	call L_6146		;6130
	ld bc,00010h		;6133
	ld de,00803h		;6136
	call L_6150		;6139
	call L_6155		;613c
	call L_6155		;613f
	call L_6155		;6142
	ret			;6145
L_6146:
	ld bc,0000fh		;6146
	ld de,00803h		;6149
	call L_6150		;614c
	ret			;614f
L_6150:
	ld a,004h		;6150
	call 04abah		;6152
L_6155:
	xor a			;6155
	ld (0c192h),a		;6156
L_6159:
	ld a,(0c192h)		;6159
	cp 01eh		;615c
	jr nz,L_6159		;615e
	ret			;6160
L_6161:
	call 09b71h		;6161
	call 0468fh		;6164
	call 04498h		;6167
	call 044b9h		;616a
	call 04490h		;616d
	call 04d78h		;6170
	call 04db3h		;6173
	ld hl,0202ch		;6176
	ld de,0eb50h		;6179
	ld b,009h		;617c
	call 05874h		;617e
	ld hl,03514h		;6181
	ld de,0ec80h		;6184
	ld b,00bh		;6187
	call 05874h		;6189
	push hl			;618c
	call 05ad5h		;618d
	pop hl			;6190
	ld de,0e17ah		;6191
	ld b,008h		;6194
	call 05874h		;6196
	ld hl,03d20h		;6199
	ld de,0ec83h		;619c
	ld b,008h		;619f
	call 05874h		;61a1
	ld de,0e172h		;61a4
	ld b,008h		;61a7
	call 05874h		;61a9
	call 0469bh		;61ac
	ld a,007h		;61af
	call 045beh		;61b1
	call 09b43h		;61b4
	ld a,028h		;61b7
	ld (0e1bfh),a		;61b9
	ld a,001h		;61bc
	ld (0e1c0h),a		;61be
	call 0493ah		;61c1
	ret			;61c4
L_61C5:
	call 04d78h		;61c5
	call 04db3h		;61c8
	call 044b9h		;61cb
	ld a,00fh		;61ce
	call 045dah		;61d0
	ld hl,(0a004h)		;61d3
	ld de,0db42h		;61d6
	ld bc,(0a006h)		;61d9
	ldir		;61dd
	ld a,0ffh		;61df
	ld (0e1aah),a		;61e1
	ld hl,0240ch		;61e4
	ld de,0db42h		;61e7
	ld b,017h		;61ea
	call 05874h		;61ec
	ld a,001h		;61ef
	ld (0e1c9h),a		;61f1
	call 05822h		;61f4
	call 04930h		;61f7
	ld hl,0300ch		;61fa
	ld de,0db59h		;61fd
	ld b,011h		;6200
	call 05881h		;6202
	xor a			;6205
	ld (0e1c9h),a		;6206
	call 05822h		;6209
	call 0493ah		;620c
	call 044b9h		;620f
	ld hl,0240ch		;6212
	ld de,0db6ah		;6215
	ld b,00ch		;6218
	call 05874h		;621a
	ld hl,02c0ch		;621d
	ld b,01bh		;6220
	call 05874h		;6222
	ld hl,0340ch		;6225
	ld b,00bh		;6228
	call 05874h		;622a
	ld a,001h		;622d
	ld (0e1c9h),a		;622f
	call 05822h		;6232
	call 04930h		;6235
	ld hl,0440ch		;6238
	ld de,0db9ch		;623b
	ld b,010h		;623e
	call 05881h		;6240
	xor a			;6243
	ld (0e1c9h),a		;6244
	call 05822h		;6247
	call 0493ah		;624a
	call 0468fh		;624d
	call L_6742		;6250
	ld hl,(0c185h)		;6253
	ld de,07fd4h		;6256
	ld a,002h		;6259
	call 05594h		;625b
	call 0469bh		;625e
	ld a,005h		;6261
	call 045beh		;6263
	xor a			;6266
	ld (0c193h),a		;6267
	ld (0e1aah),a		;626a
L_626D:
	call L_62EC		;626d
	ld a,(0c193h)		;6270
	cp 00fh		;6273
	jr nz,L_626D		;6275
	ld a,0d8h		;6277
	ld (0c24ch),a		;6279
	ld (0c250h),a		;627c
	ld hl,0e970h		;627f
	ld b,014h		;6282
	xor a			;6284
	ld (0c192h),a		;6285
L_6288:
	call L_62DB		;6288
	xor a			;628b
	ld (0c193h),a		;628c
L_628F:
	call L_62EC		;628f
	ld a,(0c193h)		;6292
	cp 002h		;6295
	jr nz,L_628F		;6297
	djnz L_6288		;6299
	ld a,00fh		;629b
	call 045dah		;629d
	ld hl,(0a00ch)		;62a0
	ld de,0c26ch		;62a3
	ld bc,00018h		;62a6
	ldir		;62a9
	ld a,006h		;62ab
	ld bc,01200h		;62ad
	ld de,04011h		;62b0
	call 04abah		;62b3
	xor a			;62b6
	ld (0e1bbh),a		;62b7
	ld hl,00000h		;62ba
	ld (0df51h),a		;62bd
L_62C0:
	xor a			;62c0
	ld (0c198h),a		;62c1
L_62C4:
	call L_62EC		;62c4
	call L_6323		;62c7
	ld a,(0c198h)		;62ca
	or a			;62cd
	jr z,L_62C4		;62ce
	bit 0,a		;62d0
	jr z,L_62C0		;62d2
	call 09b71h		;62d4
	call 057d1h		;62d7
	ret			;62da
L_62DB:
	push bc			;62db
	ld b,009h		;62dc
	ld d,002h		;62de
L_62E0:
	ld a,(hl)			;62e0
	inc hl			;62e1
	ld e,(hl)			;62e2
	inc hl			;62e3
	call 04475h		;62e4
	inc d			;62e7
	djnz L_62E0		;62e8
	pop bc			;62ea
	ret			;62eb
L_62EC:
	ld a,(0c192h)		;62ec
	and 001h		;62ef
	or a			;62f1
	ret nz			;62f2
	push bc			;62f3
	push hl			;62f4
	ld a,r		;62f5
	and 00fh		;62f7
	add a,098h		;62f9
	ld c,a			;62fb
	ld a,r		;62fc
	and 07fh		;62fe
	add a,064h		;6300
	ld b,a			;6302
	ld a,020h		;6303
	ld h,020h		;6305
	ld ix,0c24ch		;6307
	call 04d36h		;630b
	call 0418eh		;630e
	and 001h		;6311
	add a,00dh		;6313
	ld c,a			;6315
	ld b,011h		;6316
	ld a,002h		;6318
	ld de,02009h		;631a
	call 04abah		;631d
	pop hl			;6320
	pop bc			;6321
	ret			;6322
L_6323:
	ld hl,(0df51h)		;6323
	inc hl			;6326
	ld (0df51h),hl		;6327
	bit 1,h		;632a
	ret z			;632c
	ld a,(0e1bbh)		;632d
	cp 074h		;6330
	ret z			;6332
	inc a			;6333
	ld (0e1bbh),a		;6334
	ld a,006h		;6337
	ld bc,00081h		;6339
	ld hl,0c26ch		;633c
	call 04c77h		;633f
	ld hl,00000h		;6342
	ld (0df51h),hl		;6345
	ret			;6348
L_6349:
	call 04718h		;6349
	ld hl,0d400h		;634c
	ld bc,00e00h		;634f
	xor a			;6352
	call 0016bh		;6353   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld de,0ebdeh		;6356
	ld hl,05a07h		;6359
	ld b,00bh		;635c
	call 05874h		;635e
	call 0469bh		;6361
	ld a,00ah		;6364
	ld (0def6h),a		;6366
	ld hl,0dab6h		;6369
	ld (0def7h),hl		;636c
	xor a			;636f
	ld (0dedch),a		;6370
	ld b,021h		;6373
	ld hl,0def9h		;6375
L_6378:
	ld (hl),a			;6378
	inc hl			;6379
	djnz L_6378		;637a
	ld a,001h		;637c
	ld (0def5h),a		;637e
L_6381:
	ld a,003h		;6381
L_6383:
	ld b,0ffh		;6383
L_6385:
	djnz L_6385		;6385
	dec a			;6387
	jr nz,L_6383		;6388
	ld hl,05ab6h		;638a
	ld a,(0def9h)		;638d
	cp 00ah		;6390
	jp z,L_63E6		;6392
	add a,a			;6395
	add a,a			;6396
	ld d,000h		;6397
	ld e,a			;6399
	add hl,de			;639a
	ld a,032h		;639b
	call 04559h		;639d
	call 09a01h		;63a0
	ld a,(0def5h)		;63a3
	or a			;63a6
	jp z,L_63D5		;63a7
	ld a,003h		;63aa
L_63AC:
	ld b,0ffh		;63ac
L_63AE:
	djnz L_63AE		;63ae
	dec a			;63b0
	jr nz,L_63AC		;63b1
	ld hl,05ab6h		;63b3
	ld a,(0def9h)		;63b6
	cp 00ah		;63b9
	jr z,L_63E6		;63bb
	add a,a			;63bd
	add a,a			;63be
	ld d,000h		;63bf
	ld e,a			;63c1
	add hl,de			;63c2
	xor a			;63c3
	call 04559h		;63c4
	xor a			;63c7
	call 04559h		;63c8
	call 09a01h		;63cb
	ld a,(0def5h)		;63ce
	or a			;63d1
	jp nz,L_6381		;63d2
L_63D5:
	ld a,(0def9h)		;63d5
	or a			;63d8
	jr nz,L_63E6		;63d9
	xor a			;63db
	ld (0dab1h),a		;63dc
	ld (0dedbh),a		;63df
	call 09b71h		;63e2
	ret			;63e5
L_63E6:
	ld hl,0eb70h		;63e6
	ld (0deddh),hl		;63e9
L_63EC:
	ld de,(0deddh)		;63ec
	ld hl,0defah		;63f0
	ld b,00ah		;63f3
L_63F5:
	ld a,(de)			;63f5
	or a			;63f6
	jr z,L_641D		;63f7
	ld c,a			;63f9
	ld a,(hl)			;63fa
	cp c			;63fb
	jr nz,L_6404		;63fc
	inc hl			;63fe
	inc de			;63ff
	djnz L_63F5		;6400
	jr L_642E		;6402
L_6404:
	ld a,(0dedch)		;6404
	inc a			;6407
	cp 00bh		;6408
	jp nc,L_6421		;640a
	ld (0dedch),a		;640d
	ld hl,(0deddh)		;6410
	ld de,0000ah		;6413
	add hl,de			;6416
	ld (0deddh),hl		;6417
	jp L_63EC		;641a
L_641D:
	ld a,(hl)			;641d
	or a			;641e
	jr z,L_642E		;641f
L_6421:
	call L_64CD		;6421
	or a			;6424
	jp z,L_6468		;6425
	call L_64B9		;6428
	jp L_6349		;642b
L_642E:
	ld a,(0dedch)		;642e
	cp 002h		;6431
	jr nc,$+11		;6433
	call 057d6h		;6435
	jp 00000h		;6438   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]

; ----------------------------------------------------------------------
; DATOS resto_643B: `jp 649Bh` detras del `jp 0000h` de p01:6438; sin
;   referencia: ningun operando del codigo apunta aqui y el trazado no tiene
;   puntos ciegos, asi que ningun camino llega
;   0x643b..0x643e  (3 bytes)
DATA_resto_643B:
	defb 0c3h,09bh,064h	; 643b

; ======================================================================
; CODIGO 0x643e..0x6503  (197 bytes)
; ======================================================================


L_643E:
	ld a,(0dedch)		;643e
	cp 004h		;6441
	jr nc,L_6463		;6443
	cp 002h		;6445
	jr nz,L_6450		;6447
	ld a,001h		;6449
	ld (0e1a7h),a		;644b
	jr L_6459		;644e
L_6450:
	cp 003h		;6450
	jr nz,L_645C		;6452
	ld a,001h		;6454
	ld (0e1a6h),a		;6456
L_6459:
	jp L_6349		;6459
L_645C:
	ld a,001h		;645c
	ld (0dab1h),a		;645e
	jr L_6465		;6461
L_6463:
	sub 003h		;6463
L_6465:
	ld (0dab1h),a		;6465
L_6468:
	call 057d6h		;6468
	ld a,(0dab1h)		;646b
	cp 001h		;646e
	jr z,L_6493		;6470
	call 044b9h		;6472
	ld a,(0dab1h)		;6475
	add a,001h		;6478
	ld hl,(0c185h)		;647a
	ld de,07fd4h		;647d
	call 05594h		;6480
	ld a,006h		;6483
	call 045beh		;6485
	ld a,001h		;6488
	ld (0c183h),a		;648a
	call 09b2ah		;648d
	call 057cch		;6490
L_6493:
	call 0468fh		;6493
	call 046a7h		;6496
	jr L_64AC		;6499
L_649B:
	call 0468fh		;649b
	ld hl,08000h		;649e
	ld bc,07fffh		;64a1
	ld a,077h		;64a4
	call 0016bh		;64a6   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 046a7h		;64a9
L_64AC:
	ld bc,07707h		;64ac
	call 00047h		;64af   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0770ch		;64b2
	call 00047h		;64b5   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;64b8
L_64B9:
	ld b,006h		;64b9
	ld de,0499bh		;64bb
	ld hl,06228h		;64be
	call 05874h		;64c1
	ld hl,07fffh		;64c4
L_64C7:
	dec hl			;64c7
	ld a,h			;64c8
	or a			;64c9
	jr nz,L_64C7		;64ca
	ret			;64cc
L_64CD:
	call L_65DF		;64cd
	ld a,(0def9h)		;64d0
	cp 00ah		;64d3
	jp nz,L_657F		;64d5
	ld b,a			;64d8
	ld a,(0df01h)		;64d9
	cp 049h		;64dc
	jp c,L_657F		;64de
	cp 051h		;64e1
	jp nc,L_657F		;64e3
	sub 049h		;64e6
	call L_6731		;64e8
	call L_6585		;64eb
	or a			;64ee
	jp nz,L_657F		;64ef
	push hl			;64f2
	pop ix		;64f3
	ld hl,0defah		;64f5
	ld b,00ah		;64f8
	ld de,00000h		;64fa
L_64FD:
	ld a,(ix+000h)		;64fd
	call 0447dh		;6500

; ----------------------------------------------------------------------
; DATOS tabla_6503: Tabla en linea de 9 saltos (call de p01:6500): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6503..0x6515  (18 bytes)
DATA_tabla_6503:
	defb 078h,065h,015h,065h,024h,065h,02fh,065h,040h,065h,059h,065h,065h,065h,078h,065h	; 6503  xe.e$e/e@eYeeexe
	defb 078h,065h	; 6513

; ======================================================================
; CODIGO 0x6515..0x6596  (129 bytes)
; ======================================================================


L_6515:
	ld a,(hl)			;6515
	sub 050h		;6516
	or a			;6518
	jr z,L_657F		;6519
	cp 008h		;651b
	jr nc,L_657F		;651d
	ld (0dab1h),a		;651f
	jr L_6578		;6522
L_6524:
	ld a,(0def9h)		;6524
	add a,043h		;6527
	ld c,(hl)			;6529
	sub c			;652a
	jr nz,L_657F		;652b
	jr L_6578		;652d
L_652F:
	ld a,(hl)			;652f
	sub 041h		;6530
	cp 010h		;6532
	jr nc,L_657F		;6534
	ld c,a			;6536
	ld a,(0e16dh)		;6537
	add a,c			;653a
	ld (0e16dh),a		;653b
	jr L_6578		;653e
L_6540:
	ld a,(hl)			;6540
	sub 044h		;6541
	cp 010h		;6543
	jr nc,L_657F		;6545
	ld c,a			;6547
	sla c		;6548
	sla c		;654a
	sla c		;654c
	sla c		;654e
	ld a,(0e16dh)		;6550
	add a,c			;6553
	ld (0e16dh),a		;6554
	jr L_6578		;6557
L_6559:
	ld a,(hl)			;6559
	sub 046h		;655a
	cp 010h		;655c
	jr nc,L_657F		;655e
	ld (0e16eh),a		;6560
	jr L_6578		;6563
L_6565:
	ld a,(hl)			;6565
	sub 055h		;6566
	cp 004h		;6568
	jr nc,L_657F		;656a
	ld (0e1c7h),a		;656c
	cp 003h		;656f
	jr nz,L_6578		;6571
	ld a,001h		;6573
	ld (0e1c2h),a		;6575
L_6578:
	inc ix		;6578
	inc hl			;657a
	djnz $-126		;657b
	xor a			;657d
	ret			;657e
L_657F:
	call L_65DF		;657f
	ld a,0ffh		;6582
	ret			;6584
L_6585:
	push hl			;6585
	push hl			;6586
	pop ix		;6587
	ld hl,0defah		;6589
	ld b,00ah		;658c
	ld c,000h		;658e
L_6590:
	ld a,(ix+000h)		;6590
	call 0447dh		;6593

; ----------------------------------------------------------------------
; DATOS tabla_6596: Tabla en linea de 9 saltos (call de p01:6593): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6596..0x65a8  (18 bytes)
DATA_tabla_6596:
	defb 0c5h,065h,0a8h,065h,0ach,065h,0b1h,065h,0b5h,065h,0b9h,065h,0bdh,065h,0c5h,065h	; 6596  .e.e.e.e.e.e.e.e
	defb 0c9h,065h	; 65a6

; ======================================================================
; CODIGO 0x65a8..0x666d  (197 bytes)
; ======================================================================


L_65A8:
	ld d,050h		;65a8
	jr L_65CC		;65aa
L_65AC:
	ld a,(0def9h)		;65ac
	jr L_65CE		;65af
L_65B1:
	ld d,041h		;65b1
	jr L_65CC		;65b3
L_65B5:
	ld d,044h		;65b5
	jr L_65CC		;65b7
L_65B9:
	ld d,046h		;65b9
	jr L_65CC		;65bb
L_65BD:
	ld a,(hl)			;65bd
	sub 055h		;65be
	ld (0e1c7h),a		;65c0
	jr L_65CE		;65c3
L_65C5:
	ld d,049h		;65c5
	jr L_65CC		;65c7
L_65C9:
	xor a			;65c9
	jr L_65CE		;65ca
L_65CC:
	ld a,(hl)			;65cc
	sub d			;65cd
L_65CE:
	add a,c			;65ce
	and 00fh		;65cf
	ld c,a			;65d1
	inc ix		;65d2
	inc hl			;65d4
	djnz $-69		;65d5
	ld a,(0defch)		;65d7
	sub 049h		;65da
	sub c			;65dc
	pop hl			;65dd
	ret			;65de
L_65DF:
	xor a			;65df
	ld (0e16dh),a		;65e0
	ld (0e16eh),a		;65e3
	ld (0dab1h),a		;65e6
	inc a			;65e9
	ld (0e1c7h),a		;65ea
	ret			;65ed
L_65EE:
	ld bc,00a08h		;65ee
	call 00047h		;65f1   ; BIOS WRTVDP - Writes data in the VDP-register
	call 04d78h		;65f4
	call 04db3h		;65f7
	call 09b71h		;65fa
	call 0581dh		;65fd
L_6600:
	call 0418eh		;6600
	and 007h		;6603
	or a			;6605
	jr z,L_6600		;6606
	dec a			;6608
	ld (0dedfh),a		;6609
	call L_6731		;660c
	push hl			;660f
	call 04498h		;6610
	ld hl,08000h		;6613
	ld bc,01200h		;6616
	ld a,0cch		;6619
	call 0016bh		;661b   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld a,00dh		;661e
	call 045dah		;6620
	ld hl,(0a006h)		;6623
	ld (0dabch),hl		;6626
	ld de,0ec90h		;6629
	ld hl,00000h		;662c
	ld bc,02004h		;662f
L_6632:
	ld a,(de)			;6632
	cp 0ffh		;6633
	jr z,L_664A		;6635
	inc de			;6637
	call 04559h		;6638
	djnz L_6632		;663b
	push de			;663d
	ld de,00380h		;663e
	add hl,de			;6641
	pop de			;6642
	dec c			;6643
	jr z,L_664A		;6644
	ld b,020h		;6646
	jr L_6632		;6648
L_664A:
	call 04490h		;664a
	pop ix		;664d
	ld b,00ch		;664f
	ld de,0ec38h		;6651
	ld hl,00418h		;6654
	call 05874h		;6657
	ld a,00ah		;665a
	ld (0dee0h),a		;665c
	ld b,a			;665f
	ld de,0dee1h		;6660
	ld iy,0deebh		;6663
L_6667:
	ld a,(ix+000h)		;6667
	call 0447dh		;666a

; ----------------------------------------------------------------------
; DATOS tabla_666D: Tabla en linea de 9 saltos (call de p01:666A): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x666d..0x667f  (18 bytes)
DATA_tabla_666D:
	defb 07fh,066h,088h,066h,091h,066h,099h,066h,0a2h,066h,0b2h,066h,0bch,066h,0c4h,066h	; 666d  .f.f.f.f.f.f.f.f
	defb 0cch,066h	; 667d

; ======================================================================
; CODIGO 0x667f..0x6764  (229 bytes)
; ======================================================================


L_667F:
	call 0418eh		;667f
	and 00fh		;6682
	ld c,a			;6684
	inc a			;6685
	jr L_66CE		;6686
L_6688:
	ld a,(0dab1h)		;6688
	inc a			;668b
	ld c,a			;668c
	add a,010h		;668d
	jr L_66CE		;668f
L_6691:
	ld a,(0dee0h)		;6691
	ld c,a			;6694
	add a,003h		;6695
	jr L_66CE		;6697
L_6699:
	ld a,(0e16dh)		;6699
	and 00fh		;669c
	ld c,a			;669e
	inc a			;669f
	jr L_66CE		;66a0
L_66A2:
	ld a,(0e16dh)		;66a2
	srl a		;66a5
	srl a		;66a7
	srl a		;66a9
	srl a		;66ab
	ld c,a			;66ad
	add a,004h		;66ae
	jr L_66CE		;66b0
L_66B2:
	ld a,(0e16eh)		;66b2
	and 00fh		;66b5
	ld c,a			;66b7
	add a,006h		;66b8
	jr L_66CE		;66ba
L_66BC:
	ld a,(0e1c7h)		;66bc
	ld c,a			;66bf
	add a,015h		;66c0
	jr L_66CE		;66c2
L_66C4:
	ld a,(0dedfh)		;66c4
	ld c,a			;66c7
	add a,009h		;66c8
	jr L_66CE		;66ca
L_66CC:
	xor a			;66cc
	ld c,a			;66cd
L_66CE:
	ld (iy+000h),a		;66ce
	ld a,c			;66d1
	ld (de),a			;66d2
	inc de			;66d3
	inc ix		;66d4
	inc iy		;66d6
	djnz $-113		;66d8
	call 04718h		;66da
	ld de,0dee1h		;66dd
	ld iy,0deebh		;66e0
	ld b,00ah		;66e4
	ld c,000h		;66e6
L_66E8:
	ld a,(de)			;66e8
	add a,c			;66e9
	and 00fh		;66ea
	ld c,a			;66ec
	inc de			;66ed
	djnz L_66E8		;66ee
	ld a,c			;66f0
	add a,009h		;66f1
	ld (0deedh),a		;66f3
	ld hl,00448h		;66f6
	ld b,00ah		;66f9
L_66FB:
	ld a,(iy+000h)		;66fb
	inc iy		;66fe
	call 04559h		;6700
	djnz L_66FB		;6703
	ld a,01ah		;6705
	call 045beh		;6707
	call 0581dh		;670a
	call 09b2ah		;670d
	call L_671D		;6710
	call 046c1h		;6713
	ld bc,00808h		;6716
	call 00047h		;6719   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;671c
L_671D:
	ld de,0e590h		;671d
	ld a,(0dab1h)		;6720
	dec a			;6723
	ld l,a			;6724
	ld h,000h		;6725
	add hl,hl			;6727
	add hl,hl			;6728
	add hl,hl			;6729
	add hl,hl			;672a
	add hl,hl			;672b
	add hl,de			;672c
	call 057d9h		;672d
	ret			;6730
L_6731:
	ld l,a			;6731
	ld h,000h		;6732
	push hl			;6734
	add hl,hl			;6735
	add hl,hl			;6736
	add hl,hl			;6737
	ld b,h			;6738
	ld c,l			;6739
	pop hl			;673a
	add hl,hl			;673b
	add hl,bc			;673c
	ld bc,0ebf0h		;673d
	add hl,bc			;6740
	ret			;6741
L_6742:
	ld bc,00007h		;6742
	call 00047h		;6745   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0000ch		;6748
	call 00047h		;674b   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;674e
L_674F:
	di			;674f
	ld hl,L_674F		;6750
	call 04a98h		;6753
	ei			;6756
	ld a,(0e1d5h)		;6757
	ld b,a			;675a
	ld a,(0c198h)		;675b
	cp b			;675e
	jr nz,$+27		;675f
	call 0447dh		;6761

; ----------------------------------------------------------------------
; DATOS tabla_6764: Tabla en linea de 4 saltos (call de p01:6761): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6764..0x676c  (8 bytes)
DATA_tabla_6764:
	defb 07dh,067h,06ch,067h,072h,067h,070h,067h	; 6764  }glgrgpg

; ======================================================================
; CODIGO 0x676c..0x685b  (239 bytes)
; ======================================================================


L_676C:
	res 0,b		;676c
	jr L_6774		;676e
L_6770:
	res 0,b		;6770
L_6772:
	res 1,b		;6772
L_6774:
	ld a,b			;6774
	ld (0c198h),a		;6775
	jr L_677D		;6778
L_677A:
	ld (0e1d5h),a		;677a
L_677D:
	ld a,(0e1c0h)		;677d
	or a			;6780
	jr nz,L_6799		;6781
	ld a,(0e1b0h)		;6783
	or a			;6786
	jr nz,L_6799		;6787
	ld a,(0e1b2h)		;6789
	or a			;678c
	jr nz,L_6799		;678d
	ld a,(0e1cch)		;678f
	or a			;6792
	jr z,L_6799		;6793
	cp 00ch		;6795
	jr c,L_679F		;6797
L_6799:
	call L_67FA		;6799
	call L_732F		;679c
L_679F:
	call 04993h		;679f
	ld a,(0e19fh)		;67a2
	or a			;67a5
	jr z,L_67B3		;67a6
	ld a,(0c196h)		;67a8
	cp 009h		;67ab
	jr c,L_67B3		;67ad
	xor a			;67af
	ld (0e19fh),a		;67b0
L_67B3:
	ld a,(0e1cbh)		;67b3
	or a			;67b6
	jr z,L_67C4		;67b7
	ld a,(0c194h)		;67b9
	cp 006h		;67bc
	jr c,L_67C4		;67be
	xor a			;67c0
	ld (0e1cbh),a		;67c1
L_67C4:
	ld a,(0e1cch)		;67c4
	or a			;67c7
	jr z,L_67D9		;67c8
	inc a			;67ca
	ld (0e1cch),a		;67cb
	ld a,(0c197h)		;67ce
	cp 003h		;67d1
	jr c,L_67D9		;67d3
	xor a			;67d5
	ld (0e1cch),a		;67d6
L_67D9:
	ld a,(0e1cfh)		;67d9
	or a			;67dc
	jr z,L_67EA		;67dd
	ld a,(0c197h)		;67df
	cp 004h		;67e2
	jr c,L_67EA		;67e4
	xor a			;67e6
	ld (0e1cfh),a		;67e7
L_67EA:
	ld a,(0e1c4h)		;67ea
	or a			;67ed
	ret z			;67ee
	ld a,(0c195h)		;67ef
	cp 005h		;67f2
	ret c			;67f4
	xor a			;67f5
	ld (0e1c4h),a		;67f6
	ret			;67f9
L_67FA:
	ld a,(0e1b0h)		;67fa
	or a			;67fd
	jr z,L_6803		;67fe
	jp L_6840		;6800
L_6803:
	ld a,(0e1c0h)		;6803
	or a			;6806
	jp nz,L_6835		;6807
	ld a,(0e1cah)		;680a
	cp 081h		;680d
	jp z,L_69F4		;680f
	ld a,(0e1b2h)		;6812
	or a			;6815
	jr nz,L_682A		;6816
	ld a,(0e1b3h)		;6818
	or a			;681b
	jr nz,L_682D		;681c
	ld a,(0c198h)		;681e
	bit 1,a		;6821
	jr z,L_682D		;6823
	ld a,001h		;6825
	ld (0e1b2h),a		;6827
L_682A:
	jp L_707A		;682a
L_682D:
	ld a,(0e1b4h)		;682d
	or a			;6830
	jp z,L_69F4		;6831
	ret			;6834
L_6835:
	ld a,(0e1abh)		;6835
	bit 7,a		;6838
	jp nz,L_6C6F		;683a
	jp L_6C41		;683d
L_6840:
	ld a,(0e1bah)		;6840
	or a			;6843
	jp z,L_69DD		;6844
	push af			;6847
	ld a,(0e1d1h)		;6848
	or a			;684b
	jr nz,L_684E		;684c
L_684E:
	ld a,(0e1d1h)		;684e
	inc a			;6851
	ld (0e1d1h),a		;6852
	pop af			;6855
	sub 003h		;6856
	call 0447dh		;6858

; ----------------------------------------------------------------------
; DATOS tabla_685B: Tabla en linea de 4 saltos (call de p01:6858): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x685b..0x6863  (8 bytes)
DATA_tabla_685B:
	defb 0a2h,068h,063h,068h,063h,068h,0a2h,068h	; 685b  .hchch.h

; ======================================================================
; CODIGO 0x6863..0x687a  (23 bytes)
; ======================================================================


L_6863:
	ld a,(0e1d1h)		;6863
	cp 005h		;6866
	jr nc,L_686F		;6868
	ld a,(0e1d2h)		;686a
	jr L_6872		;686d
L_686F:
	ld a,(0c199h)		;686f
L_6872:
	cp 00bh		;6872
	jp nc,L_69F3		;6874
	call 0447dh		;6877

; ----------------------------------------------------------------------
; DATOS tabla_687A: Tabla en linea de 11 saltos (call de p01:6877): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x687a..0x6890  (22 bytes)
DATA_tabla_687A:
	defb 0f3h,069h,090h,068h,099h,068h,0f3h,069h,099h,068h,090h,068h,099h,068h,0f3h,069h	; 687a  .i.h.h.i.h.h.h.i
	defb 090h,068h,090h,068h,099h,068h	; 688a

; ======================================================================
; CODIGO 0x6890..0x68b9  (41 bytes)
; ======================================================================


L_6890:
	ld b,080h		;6890
	ld a,002h		;6892
	ld hl,0e480h		;6894
	jr $+71		;6897
L_6899:
	ld b,000h		;6899
	ld a,003h		;689b
	ld hl,0e482h		;689d
	jr $+62		;68a0
L_68A2:
	ld a,(0e1d1h)		;68a2
	cp 005h		;68a5
	jr nc,L_68AE		;68a7
	ld a,(0e1d2h)		;68a9
	jr L_68B1		;68ac
L_68AE:
	ld a,(0c199h)		;68ae
L_68B1:
	cp 00bh		;68b1
	jp nc,L_69F3		;68b3
	call 0447dh		;68b6

; ----------------------------------------------------------------------
; DATOS tabla_68B9: Tabla en linea de 11 saltos (call de p01:68B6): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x68b9..0x68cf  (22 bytes)
DATA_tabla_68B9:
	defb 0f3h,069h,0d7h,068h,0cfh,068h,0f3h,069h,0d7h,068h,0d7h,068h,0cfh,068h,0f3h,069h	; 68b9  .i.h.h.i.h.h.h.i
	defb 0cfh,068h,0d7h,068h,0cfh,068h	; 68c9

; ======================================================================
; CODIGO 0x68cf..0x68fc  (45 bytes)
; ======================================================================


L_68CF:
	ld b,080h		;68cf
	xor a			;68d1
	ld hl,0e484h		;68d2
	jr L_68DE		;68d5
L_68D7:
	ld b,000h		;68d7
	ld a,001h		;68d9
	ld hl,0e486h		;68db
L_68DE:
	ld (0e1bbh),a		;68de
	ld a,b			;68e1
	ld (0e1abh),a		;68e2
	ld a,(0e1ach)		;68e5
	inc a			;68e8
	and 001h		;68e9
	ld (0e1ach),a		;68eb
	ld b,000h		;68ee
	ld c,a			;68f0
	add hl,bc			;68f1
	ld a,(hl)			;68f2
	ld (0e1bfh),a		;68f3
	ld a,(0e1bbh)		;68f6
	call 0447dh		;68f9

; ----------------------------------------------------------------------
; DATOS tabla_68FC: Tabla en linea de 4 saltos (call de p01:68F9): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x68fc..0x6904  (8 bytes)
DATA_tabla_68FC:
	defb 004h,069h,009h,069h,00eh,069h,013h,069h	; 68fc  .i.i.i.i

; ======================================================================
; CODIGO 0x6904..0x6966  (98 bytes)
; ======================================================================


L_6904:
	ld bc,00404h		;6904
	jr L_6916		;6907
L_6909:
	ld bc,08484h		;6909
	jr L_6916		;690c
L_690E:
	ld bc,00484h		;690e
	jr L_6916		;6911
L_6913:
	ld bc,08404h		;6913
L_6916:
	ld a,(0e1b1h)		;6916
	or a			;6919
	jp nz,L_69B7		;691a
	ld a,(0e1bch)		;691d
	cp 004h		;6920
	jr c,$+99		;6922
	ld a,(0c238h)		;6924
	bit 7,a		;6927
	jr z,L_6960		;6929
	ld a,(0e1bbh)		;692b
	cp 001h		;692e
	jr z,L_6936		;6930
	cp 002h		;6932
	jr nz,L_6945		;6934
L_6936:
	ld a,(0c238h)		;6936
	bit 7,a		;6939
	jr z,$+74		;693b
	and 07fh		;693d
	cp 044h		;693f
	jr c,L_6960		;6941
	jr $+66		;6943
L_6945:
	ld a,(0dab9h)		;6945
	cp 004h		;6948
	jr nc,L_6957		;694a
	ld a,(0c238h)		;694c
	and 07fh		;694f
	cp 03bh		;6951
	jr nc,$+50		;6953
	jr L_6960		;6955
L_6957:
	ld a,(0c238h)		;6957
	and 07fh		;695a
	cp 033h		;695c
	jr nc,$+39		;695e
L_6960:
	ld a,(0e1bbh)		;6960
	call 0447dh		;6963

; ----------------------------------------------------------------------
; DATOS tabla_6966: Tabla en linea de 4 saltos (call de p01:6963): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6966..0x696e  (8 bytes)
DATA_tabla_6966:
	defb 06eh,069h,075h,069h,075h,069h,06eh,069h	; 6966  niuiuini

; ======================================================================
; CODIGO 0x696e..0x69bd  (79 bytes)
; ======================================================================


L_696E:
	ld a,(0e1abh)		;696e
	add a,002h		;6971
	jr L_697A		;6973
L_6975:
	ld a,(0e1abh)		;6975
	add a,003h		;6978
L_697A:
	ld ix,0c234h		;697a
	call 04623h		;697e
	or a			;6981
	jp nz,L_69EE		;6982
L_6985:
	ld a,(0e1bch)		;6985
	inc a			;6988
	ld (0e1bch),a		;6989
	ld a,004h		;698c
	ld hl,0c22ch		;698e
	call 04c77h		;6991
	ld b,000h		;6994
	ld a,(0e1bfh)		;6996
	ld c,a			;6999
	ld a,004h		;699a
	ld de,00001h		;699c
	call 04abah		;699f
	ld a,(0c22ch)		;69a2
	bit 7,a		;69a5
	jr nz,L_69AF		;69a7
	cp 018h		;69a9
	jp c,L_729A		;69ab
	ret			;69ae
L_69AF:
	and 07fh		;69af
	cp 043h		;69b1
	ret c			;69b3
	jp L_729E		;69b4
L_69B7:
	ld a,(0e1bbh)		;69b7
	call 0447dh		;69ba

; ----------------------------------------------------------------------
; DATOS tabla_69BD: Tabla en linea de 4 saltos (call de p01:69BA): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x69bd..0x69c5  (8 bytes)
DATA_tabla_69BD:
	defb 0cfh,069h,0c5h,069h,0c5h,069h,0cfh,069h	; 69bd  .i.i.i.i

; ======================================================================
; CODIGO 0x69c5..0x6a44  (127 bytes)
; ======================================================================


L_69C5:
	ld c,088h		;69c5
	ld a,004h		;69c7
	ld hl,0c22ch		;69c9
	call 04c77h		;69cc
L_69CF:
	ld b,000h		;69cf
	ld a,(0e1abh)		;69d1
	ld c,a			;69d4
	ld a,004h		;69d5
	ld de,00001h		;69d7
	call 04abah		;69da
L_69DD:
	call L_7266		;69dd
	xor a			;69e0
	ld (0e1b0h),a		;69e1
	ld (0e1bch),a		;69e4
	ld (0e1d1h),a		;69e7
	ld (0e1d2h),a		;69ea
	ret			;69ed
L_69EE:
	ld a,001h		;69ee
	ld (0e1b1h),a		;69f0
L_69F3:
	ret			;69f3
L_69F4:
	ld a,(0e1cah)		;69f4
	cp 081h		;69f7
	jr nz,L_6A2D		;69f9
	ld a,004h		;69fb
	ld bc,00084h		;69fd
	ld hl,0c22ch		;6a00
	call 04c77h		;6a03
	ld a,(0e1abh)		;6a06
	add a,002h		;6a09
	ld ix,0c234h		;6a0b
	call 04623h		;6a0f
	or a			;6a12
	jr nz,L_6A23		;6a13
	ld a,(0e1abh)		;6a15
	add a,082h		;6a18
	ld ix,0c234h		;6a1a
	call 04623h		;6a1e
	or a			;6a21
	ret z			;6a22
L_6A23:
	ld a,001h		;6a23
	ld (0e1b2h),a		;6a25
	xor a			;6a28
	ld (0e1cah),a		;6a29
	ret			;6a2c
L_6A2D:
	xor a			;6a2d
	ld (0e1d1h),a		;6a2e
	ld (0e1d2h),a		;6a31
	ld a,(0e1c0h)		;6a34
	or a			;6a37
	jr nz,$+34		;6a38
	ld a,(0c199h)		;6a3a
	cp 00bh		;6a3d
	jr nc,$+27		;6a3f
	call 0447dh		;6a41

; ----------------------------------------------------------------------
; DATOS tabla_6A44: Tabla en linea de 11 saltos (call de p01:6A41): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6a44..0x6a5a  (22 bytes)
DATA_tabla_6A44:
	defb 05ah,06ah,0aeh,06ah,029h,06ch,05ah,06ah,041h,06ch,041h,06ch,041h,06ch,05ah,06ah	; 6a44  Zj.j)lZjAlAlAlZj
	defb 06fh,06ch,06fh,06ch,06fh,06ch	; 6a54

; ======================================================================
; CODIGO 0x6a5a..0x6caf  (597 bytes)
; ======================================================================


L_6A5A:
	ld a,(0e1c9h)		;6a5a
	or a			;6a5d
	jr z,L_6A76		;6a5e
	ld a,(0e1abh)		;6a60
	add a,002h		;6a63
	ld ix,0c234h		;6a65
	call 04623h		;6a69
	cp 007h		;6a6c
	jp z,L_6CD8		;6a6e
	or a			;6a71
	jr z,L_6A8A		;6a72
	jr L_6AA0		;6a74
L_6A76:
	ld a,(0e1abh)		;6a76
	add a,002h		;6a79
	ld ix,0c234h		;6a7b
	call 04623h		;6a7f
	cp 009h		;6a82
	jp z,L_705D		;6a84
	or a			;6a87
	jr nz,L_6AA0		;6a88
L_6A8A:
	ld a,(0e1abh)		;6a8a
	add a,082h		;6a8d
	ld ix,0c234h		;6a8f
	call 04623h		;6a93
	or a			;6a96
	jr nz,L_6AA0		;6a97
	ld a,(0e1b3h)		;6a99
	or a			;6a9c
	jp z,L_6CF3		;6a9d
L_6AA0:
	ld a,(0e1c5h)		;6aa0
	or a			;6aa3
	jp nz,L_6DB2		;6aa4
	xor a			;6aa7
	ld (0e1bfh),a		;6aa8
	jp L_7020		;6aab
L_6AAE:
	ld a,(0c198h)		;6aae
	bit 0,a		;6ab1
	jr z,L_6AC9		;6ab3
	ld a,(0dab1h)		;6ab5
	cp 001h		;6ab8
	jr nz,L_6AC3		;6aba
	ld a,(0e1cdh)		;6abc
	cp 003h		;6abf
	jr nz,L_6AC9		;6ac1
L_6AC3:
	ld a,(0e1cah)		;6ac3
	or a			;6ac6
	jr nz,L_6B09		;6ac7
L_6AC9:
	ld a,(0dab1h)		;6ac9
	cp 007h		;6acc
	call z,L_6BC8		;6ace
	ld a,(0dab1h)		;6ad1
	cp 002h		;6ad4
	jr nz,L_6AF5		;6ad6
	ld a,(0dab9h)		;6ad8
	cp 005h		;6adb
	jr nz,L_6AF5		;6add
	ld ix,0c234h		;6adf
	ld a,(0e1abh)		;6ae3
	add a,002h		;6ae6
	call 04623h		;6ae8
	cp 007h		;6aeb
	jr nz,L_6AF5		;6aed
	call 0468fh		;6aef
	jp L_6CF3		;6af2
L_6AF5:
	ld a,(0e1b3h)		;6af5
	or a			;6af8
	jp z,L_6A5A		;6af9
	ld a,003h		;6afc
	ld (0e1bbh),a		;6afe
	ld a,(0e1abh)		;6b01
	add a,002h		;6b04
	jp L_6C9E		;6b06
L_6B09:
	ld a,(0e1b2h)		;6b09
	or a			;6b0c
	jr nz,L_6AC9		;6b0d
	ld a,(0dab1h)		;6b0f
	cp 005h		;6b12
	jr nz,L_6B29		;6b14
	ld a,(0dab9h)		;6b16
	cp 006h		;6b19
	jr nz,L_6B29		;6b1b
	ld a,(0c22dh)		;6b1d
	cp 008h		;6b20
	jr c,L_6B29		;6b22
	cp 040h		;6b24
	jp c,L_6B55		;6b26
L_6B29:
	ld a,(0dab1h)		;6b29
	dec a			;6b2c
	ld e,a			;6b2d
	ld d,000h		;6b2e
	ld hl,0e494h		;6b30
	add hl,de			;6b33
	ld b,(hl)			;6b34
	ld a,(0dab9h)		;6b35
	cp b			;6b38
	jr nz,L_6AC9		;6b39
	ld a,(0dab1h)		;6b3b
	dec a			;6b3e
	add a,a			;6b3f
	ld e,a			;6b40
	ld d,000h		;6b41
	ld hl,0e49bh		;6b43
	add hl,de			;6b46
	ld a,(0c22dh)		;6b47
	ld b,(hl)			;6b4a
	cp b			;6b4b
	jp c,L_6AC9		;6b4c
	inc hl			;6b4f
	ld b,(hl)			;6b50
	cp b			;6b51
	jp nc,L_6AC9		;6b52
L_6B55:
	ld a,01ch		;6b55
	call 045beh		;6b57
	ld a,081h		;6b5a
	ld (0e1cah),a		;6b5c
	ld a,(0e1abh)		;6b5f
	add a,00dh		;6b62
	ld c,a			;6b64
	ld b,000h		;6b65
	ld de,00001h		;6b67
	ld a,004h		;6b6a
	call 04abah		;6b6c
	ld a,(0c238h)		;6b6f
	ld b,a			;6b72
	ld de,00080h		;6b73
	ld hl,(0c185h)		;6b76
L_6B79:
	add hl,de			;6b79
	djnz L_6B79		;6b7a
	ld a,(0c239h)		;6b7c
	srl a		;6b7f
	ld e,a			;6b81
	ld d,000h		;6b82
	add hl,de			;6b84
	ld a,(0e1abh)		;6b85
	or a			;6b88
	jr z,L_6B8F		;6b89
	inc hl			;6b8b
	inc hl			;6b8c
	inc hl			;6b8d
	inc hl			;6b8e
L_6B8F:
	inc hl			;6b8f
	inc hl			;6b90
	ld a,(0c22ch)		;6b91
	sub 013h		;6b94
	ld b,a			;6b96
L_6B97:
	call 04498h		;6b97
	push bc			;6b9a
	push hl			;6b9b
	call 00171h		;6b9c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;6b9f
	ld c,a			;6ba2
	ld a,0ffh		;6ba3
	out (c),a		;6ba5
	ld b,00ah		;6ba7
L_6BA9:
	djnz L_6BA9		;6ba9
	pop hl			;6bab
	pop bc			;6bac
	ld de,00080h		;6bad
	xor a			;6bb0
	sbc hl,de		;6bb1
	call 04490h		;6bb3
	djnz L_6B97		;6bb6
	call 04718h		;6bb8
	ld hl,0085ch		;6bbb
	ld bc,05253h		;6bbe
	ld de,05455h		;6bc1
	call 09987h		;6bc4
	ret			;6bc7
L_6BC8:
	ld a,(0dab9h)		;6bc8
	cp 007h		;6bcb
	jp nz,L_6BFC		;6bcd
	ld a,(0c22dh)		;6bd0
	bit 7,a		;6bd3
	ret z			;6bd5
	and 07fh		;6bd6
	cp 054h		;6bd8
	ret c			;6bda
	ld a,(0c22ch)		;6bdb
	bit 7,a		;6bde
	ret nz			;6be0
	ld a,005h		;6be1
	call 04e1eh		;6be3
	xor a			;6be6
	ld (0e1b2h),a		;6be7
	ld a,022h		;6bea
	ld bc,0b884h		;6bec
	ld de,0b894h		;6bef
	ld h,000h		;6bf2
	ld ix,0c22ch		;6bf4
	call 04d36h		;6bf8
	ret			;6bfb
L_6BFC:
	cp 01fh		;6bfc
	jr z,L_6C03		;6bfe
	cp 020h		;6c00
	ret nz			;6c02
L_6C03:
	ld a,(0c22dh)		;6c03
	bit 7,a		;6c06
	ret z			;6c08
	and 07fh		;6c09
	cp 034h		;6c0b
	ret c			;6c0d
	xor a			;6c0e
	ld (0e1b2h),a		;6c0f
	ld a,006h		;6c12
	call 04e1eh		;6c14
	ld a,022h		;6c17
	ld bc,0d834h		;6c19
	ld de,0d844h		;6c1c
	ld h,000h		;6c1f
	ld ix,0c22ch		;6c21
	call 04d36h		;6c25
	ret			;6c28
L_6C29:
	xor a			;6c29
	ld (0e1bbh),a		;6c2a
	ld a,(0e1b3h)		;6c2d
	or a			;6c30
	jr nz,L_6C3A		;6c31
	ld a,(0e1abh)		;6c33
	add a,002h		;6c36
	jr L_6C9E		;6c38
L_6C3A:
	ld a,(0e1abh)		;6c3a
	add a,003h		;6c3d
	jr L_6C9E		;6c3f
L_6C41:
	ld a,(0e1b3h)		;6c41
	or a			;6c44
	jp nz,L_6A5A		;6c45
	ld a,(0c239h)		;6c48
	sub 004h		;6c4b
	bit 7,a		;6c4d
	jr nz,L_6C56		;6c4f
	cp 008h		;6c51
	jp c,L_72A2		;6c53
L_6C56:
	xor a			;6c56
	ld (0e1abh),a		;6c57
	ld ix,0c234h		;6c5a
	call 04623h		;6c5e
	cp 002h		;6c61
	jp z,L_6A5A		;6c63
	ld a,001h		;6c66
	ld (0e1bbh),a		;6c68
	ld a,002h		;6c6b
	jr L_6C9E		;6c6d
L_6C6F:
	ld a,(0e1b3h)		;6c6f
	or a			;6c72
	jp nz,L_6A5A		;6c73
	ld a,(0c239h)		;6c76
	add a,004h		;6c79
	bit 7,a		;6c7b
	jr z,L_6C86		;6c7d
	and 07fh		;6c7f
	cp 070h		;6c81
	jp nc,L_7296		;6c83
L_6C86:
	ld a,080h		;6c86
	ld (0e1abh),a		;6c88
	ld ix,0c234h		;6c8b
	call 04623h		;6c8f
	cp 002h		;6c92
	jp z,L_6A5A		;6c94
	ld a,002h		;6c97
	ld (0e1bbh),a		;6c99
	ld a,082h		;6c9c
L_6C9E:
	ld ix,0c234h		;6c9e
	call 04623h		;6ca2
	ld (0e1bah),a		;6ca5
L_6CA8:
	cp 00ah		;6ca8
	jr nc,$+25		;6caa
	call 0447dh		;6cac

; ----------------------------------------------------------------------
; DATOS tabla_6CAF: Tabla en linea de 10 saltos (call de p01:6CAC): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6caf..0x6cc3  (20 bytes)
DATA_tabla_6CAF:
	defb 0e1h,06ch,09ch,06fh,09ch,06fh,07ch,06eh,03fh,06fh,0bdh,06eh,0feh,06eh,095h,06fh	; 6caf  .l.o.o|n?o.n.n.o
	defb 09ch,06fh,057h,070h	; 6cbf

; ======================================================================
; CODIGO 0x6cc3..0x6df0  (301 bytes)
; ======================================================================


L_6CC3:
	xor a			;6cc3
	ld (0e1b3h),a		;6cc4
	ld (0e1ach),a		;6cc7
	ld b,000h		;6cca
	ld c,a			;6ccc
	ld hl,0e488h		;6ccd
	add hl,bc			;6cd0
	ld a,(hl)			;6cd1
	ld (0e1bfh),a		;6cd2
	jp L_703C		;6cd5
L_6CD8:
	xor a			;6cd8
	ld (0e1c9h),a		;6cd9
	ld (0e1d6h),a		;6cdc
	jr L_6CF3		;6cdf
L_6CE1:
	ld a,(0e1abh)		;6ce1
	add a,082h		;6ce4
	ld ix,0c234h		;6ce6
	call 04623h		;6cea
	ld (0e1bah),a		;6ced
	or a			;6cf0
	jr nz,$-73		;6cf1
L_6CF3:
	ld a,001h		;6cf3
	ld (0e1c0h),a		;6cf5
	xor a			;6cf8
	ld (0e1b4h),a		;6cf9
	ld a,0d8h		;6cfc
	ld (0c240h),a		;6cfe
	ld (0c244h),a		;6d01
	ld (0c248h),a		;6d04
	ld a,(0dab1h)		;6d07
	cp 003h		;6d0a
	jr z,L_6D82		;6d0c
	ld a,004h		;6d0e
	ld bc,00008h		;6d10
	ld hl,0c22ch		;6d13
	call 04c77h		;6d16
	or a			;6d19
	jr z,L_6D6D		;6d1a
	ld a,(0dab1h)		;6d1c
	cp 002h		;6d1f
	jr z,L_6D2B		;6d21
	cp 007h		;6d23
	jr z,L_6D5D		;6d25
	cp 004h		;6d27
	jr nz,L_6D6A		;6d29
L_6D2B:
	xor a			;6d2b
	ld (0e3dfh),a		;6d2c
	ld a,01dh		;6d2f
	call 045beh		;6d31
	ld a,001h		;6d34
	ld (0e1c1h),a		;6d36
	ld a,002h		;6d39
	call 04e1eh		;6d3b
	ld a,(0e1abh)		;6d3e
	ld c,a			;6d41
	ld b,000h		;6d42
	ld de,00001h		;6d44
	ld a,004h		;6d47
	call 04abah		;6d49
	ld a,020h		;6d4c
	ld (0c22ch),a		;6d4e
	ld (0c230h),a		;6d51
	ld a,030h		;6d54
	ld (0c234h),a		;6d56
	ld (0c238h),a		;6d59
	ret			;6d5c
L_6D5D:
	ld a,(0dab9h)		;6d5d
	cp 008h		;6d60
	jr nz,L_6D6A		;6d62
	ld a,001h		;6d64
	ld (0daaeh),a		;6d66
	ret			;6d69
L_6D6A:
	jp L_7291		;6d6a
L_6D6D:
	ld a,(0c199h)		;6d6d
	bit 2,a		;6d70
	jr nz,L_6D7D		;6d72
	bit 3,a		;6d74
	ret z			;6d76
	ld a,080h		;6d77
	ld (0e1abh),a		;6d79
	ret			;6d7c
L_6D7D:
	xor a			;6d7d
	ld (0e1abh),a		;6d7e
	ret			;6d81
L_6D82:
	ld a,(0e1c5h)		;6d82
	or a			;6d85
	jr nz,L_6DB2		;6d86
	ld a,004h		;6d88
	ld bc,00008h		;6d8a
	ld hl,0c22ch		;6d8d
	call 04c77h		;6d90
	or a			;6d93
	ret z			;6d94
	xor a			;6d95
	call 04e1eh		;6d96
	ld a,022h		;6d99
	ld bc,01054h		;6d9b
	ld de,01064h		;6d9e
	ld h,000h		;6da1
	ld ix,0c22ch		;6da3
	call 04d36h		;6da7
	ld a,080h		;6daa
	ld (0e1abh),a		;6dac
	jp L_6D6D		;6daf
L_6DB2:
	ld a,(0e1ach)		;6db2
	inc a			;6db5
	and 003h		;6db6
	ld (0e1ach),a		;6db8
	ld c,a			;6dbb
	ld b,000h		;6dbc
	ld hl,0e490h		;6dbe
	add hl,bc			;6dc1
	ld c,(hl)			;6dc2
	ld de,00001h		;6dc3
	ld a,004h		;6dc6
	call 04abah		;6dc8
	ld bc,00001h		;6dcb
	ld a,(0c199h)		;6dce
	bit 2,a		;6dd1
	jr nz,L_6DDD		;6dd3
	bit 3,a		;6dd5
	jr z,L_6DDF		;6dd7
	ld b,001h		;6dd9
	jr L_6DDF		;6ddb
L_6DDD:
	ld b,081h		;6ddd
L_6DDF:
	ld a,004h		;6ddf
	ld hl,0c22ch		;6de1
	call 04c77h		;6de4
	or a			;6de7
	ret z			;6de8
	ld a,(0dab9h)		;6de9
	dec a			;6dec
	call 0447dh		;6ded

; ----------------------------------------------------------------------
; DATOS tabla_6DF0: Tabla en linea de 4 saltos (call de p01:6DED): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6df0..0x6df8  (8 bytes)
DATA_tabla_6DF0:
	defb 0f8h,06dh,015h,06eh,02bh,06eh,038h,06eh	; 6df0  .m.n+n8n

; ======================================================================
; CODIGO 0x6df8..0x6e3e  (70 bytes)
; ======================================================================


L_6DF8:
	ld a,003h		;6df8
	call 04e1eh		;6dfa
	ld a,(0e1c6h)		;6dfd
	or a			;6e00
	jr nz,L_6E0C		;6e01
	ld bc,0183ch		;6e03
	ld de,0184ch		;6e06
	jp L_6E6C		;6e09
L_6E0C:
	ld bc,0a86ch		;6e0c
	ld de,0a87ch		;6e0f
	jp L_6E6C		;6e12
L_6E15:
	ld a,(0e1c6h)		;6e15
	or a			;6e18
	jr nz,L_6E23		;6e19
	ld bc,0888ch		;6e1b
	ld de,0889ch		;6e1e
	jr $+75		;6e21
L_6E23:
	ld bc,02834h		;6e23
	ld de,02844h		;6e26
	jr $+67		;6e29
L_6E2B:
	ld a,004h		;6e2b
	call 04e1eh		;6e2d
	ld bc,08844h		;6e30
	ld de,08854h		;6e33
	jr $+54		;6e36
L_6E38:
	ld a,(0e1c6h)		;6e38
	call 0447dh		;6e3b

; ----------------------------------------------------------------------
; DATOS tabla_6E3E: Tabla en linea de 3 saltos (call de p01:6E3B): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6e3e..0x6e44  (6 bytes)
DATA_tabla_6E3E:
	defb 044h,06eh,051h,06eh,061h,06eh	; 6e3e

; ======================================================================
; CODIGO 0x6e44..0x6fa6  (354 bytes)
; ======================================================================


L_6E44:
	ld a,004h		;6e44
	call 04e1eh		;6e46
	ld bc,06844h		;6e49
	ld de,06854h		;6e4c
	jr L_6E6C		;6e4f
L_6E51:
	call L_7637		;6e51
	ld a,003h		;6e54
	call 04e1eh		;6e56
	ld bc,0c86ch		;6e59
	ld de,0c87ch		;6e5c
	jr L_6E6C		;6e5f
L_6E61:
	ld a,004h		;6e61
	call 04e1eh		;6e63
	ld bc,0c874h		;6e66
	ld de,0c884h		;6e69
L_6E6C:
	ld a,022h		;6e6c
	ld h,000h		;6e6e
	ld ix,0c22ch		;6e70
	call 04d36h		;6e74
	xor a			;6e77
	ld (0e1c5h),a		;6e78
	ret			;6e7b
L_6E7C:
	ld a,(0c199h)		;6e7c
	bit 1,a		;6e7f
	jr z,L_6E8B		;6e81
	ld a,001h		;6e83
	ld (0e1bbh),a		;6e85
	jp L_6F9C		;6e88
L_6E8B:
	bit 0,a		;6e8b
	jp z,L_6F9C		;6e8d
	ld a,003h		;6e90
	ld (0e1bbh),a		;6e92
	ld bc,(0c22ch)		;6e95
	ld de,(0c234h)		;6e99
	ld a,(0e1abh)		;6e9d
	bit 7,a		;6ea0
	jr z,L_6EAE		;6ea2
	ld a,b			;6ea4
	and 0f8h		;6ea5
	ld b,a			;6ea7
	ld a,d			;6ea8
	and 0f8h		;6ea9
	ld d,a			;6eab
	jr L_6EBA		;6eac
L_6EAE:
	ld a,b			;6eae
	and 0f8h		;6eaf
	sub 008h		;6eb1
	ld b,a			;6eb3
	ld a,d			;6eb4
	and 0f8h		;6eb5
	sub 008h		;6eb7
	ld d,a			;6eb9
L_6EBA:
	jp L_6F7D		;6eba
L_6EBD:
	ld a,(0c199h)		;6ebd
	bit 1,a		;6ec0
	jr z,L_6ECC		;6ec2
	ld a,002h		;6ec4
	ld (0e1bbh),a		;6ec6
	jp L_6F9C		;6ec9
L_6ECC:
	bit 0,a		;6ecc
	jp z,L_6F9C		;6ece
	ld a,003h		;6ed1
	ld (0e1bbh),a		;6ed3
	ld bc,(0c22ch)		;6ed6
	ld de,(0c234h)		;6eda
	ld a,(0e1abh)		;6ede
	bit 7,a		;6ee1
	jr z,L_6EF3		;6ee3
	ld a,b			;6ee5
	and 0f8h		;6ee6
	add a,008h		;6ee8
	ld b,a			;6eea
	ld a,d			;6eeb
	and 0f8h		;6eec
	add a,008h		;6eee
	ld d,a			;6ef0
	jr L_6EFB		;6ef1
L_6EF3:
	ld a,b			;6ef3
	and 0f8h		;6ef4
	ld b,a			;6ef6
	ld a,d			;6ef7
	and 0f8h		;6ef8
	ld d,a			;6efa
L_6EFB:
	jp L_6F7D		;6efb
L_6EFE:
	ld a,(0c199h)		;6efe
	bit 0,a		;6f01
	jp z,L_6F0E		;6f03
	ld a,002h		;6f06
	ld (0e1bbh),a		;6f08
	jp L_6F9C		;6f0b
L_6F0E:
	bit 1,a		;6f0e
	jp z,L_6F9C		;6f10
	xor a			;6f13
	ld (0e1bbh),a		;6f14
	ld bc,(0c22ch)		;6f17
	ld de,(0c234h)		;6f1b
	ld a,(0e1abh)		;6f1f
	bit 7,a		;6f22
	jr z,L_6F34		;6f24
	ld a,b			;6f26
	and 0f8h		;6f27
	add a,008h		;6f29
	ld b,a			;6f2b
	ld a,d			;6f2c
	and 0f8h		;6f2d
	add a,008h		;6f2f
	ld d,a			;6f31
	jr L_6F3C		;6f32
L_6F34:
	ld a,b			;6f34
	and 0f8h		;6f35
	ld b,a			;6f37
	ld a,d			;6f38
	and 0f8h		;6f39
	ld d,a			;6f3b
L_6F3C:
	jp L_6F7D		;6f3c
L_6F3F:
	ld a,(0c199h)		;6f3f
	bit 0,a		;6f42
	jp z,L_6F4F		;6f44
	ld a,001h		;6f47
	ld (0e1bbh),a		;6f49
	jp L_6F9C		;6f4c
L_6F4F:
	bit 1,a		;6f4f
	jp z,L_6F9C		;6f51
	xor a			;6f54
	ld (0e1bbh),a		;6f55
	ld bc,(0c22ch)		;6f58
	ld de,(0c234h)		;6f5c
	ld a,(0e1abh)		;6f60
	bit 7,a		;6f63
	jr z,L_6F71		;6f65
	ld a,b			;6f67
	and 0f8h		;6f68
	ld b,a			;6f6a
	ld a,d			;6f6b
	and 0f8h		;6f6c
	ld d,a			;6f6e
	jr L_6F7D		;6f6f
L_6F71:
	ld a,b			;6f71
	and 0f8h		;6f72
	sub 008h		;6f74
	ld b,a			;6f76
	ld a,d			;6f77
	and 0f8h		;6f78
	sub 008h		;6f7a
	ld d,a			;6f7c
L_6F7D:
	ld h,000h		;6f7d
	ld a,022h		;6f7f
	ld ix,0c22ch		;6f81
	call 04d36h		;6f85
	ld a,001h		;6f88
	ld (0e1b0h),a		;6f8a
	ld a,(0c199h)		;6f8d
	ld (0e1d2h),a		;6f90
	jr L_6F9C		;6f93
L_6F95:
	ld a,(0e1c9h)		;6f95
	or a			;6f98
	jp nz,L_6CF3		;6f99
L_6F9C:
	xor a			;6f9c
	ld (0e1b1h),a		;6f9d
	ld a,(0e1bbh)		;6fa0
	call 0447dh		;6fa3

; ----------------------------------------------------------------------
; DATOS tabla_6FA6: Tabla en linea de 4 saltos (call de p01:6FA3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6fa6..0x6fae  (8 bytes)
DATA_tabla_6FA6:
	defb 0aeh,06fh,0d6h,06fh,0f0h,06fh,020h,070h	; 6fa6  .o.o.o p

; ======================================================================
; CODIGO 0x6fae..0x708a  (220 bytes)
; ======================================================================


L_6FAE:
	ld a,(0e1b3h)		;6fae
	cp 001h		;6fb1
	jp z,L_703C		;6fb3
	ld c,008h		;6fb6
	ld a,(0e1abh)		;6fb8
	ld b,a			;6fbb
	ld a,004h		;6fbc
	ld hl,0c22ch		;6fbe
	call 04c77h		;6fc1
	cp 0ffh		;6fc4
	call z,L_7291		;6fc6
	ld a,001h		;6fc9
	ld (0e1b3h),a		;6fcb
	ld a,004h		;6fce
	ld (0e1bfh),a		;6fd0
	jp L_703C		;6fd3
L_6FD6:
	xor a			;6fd6
	ld (0e1b3h),a		;6fd7
	ld a,(0e1ach)		;6fda
	inc a			;6fdd
	and 007h		;6fde
	ld (0e1ach),a		;6fe0
	ld b,000h		;6fe3
	ld c,a			;6fe5
	ld hl,0e488h		;6fe6
	add hl,bc			;6fe9
	ld a,(hl)			;6fea
	ld (0e1bfh),a		;6feb
	jr L_7004		;6fee
L_6FF0:
	ld a,(0e1ach)		;6ff0
	inc a			;6ff3
	and 007h		;6ff4
	ld (0e1ach),a		;6ff6
	ld b,000h		;6ff9
	ld c,a			;6ffb
	ld hl,0e488h		;6ffc
	add hl,bc			;6fff
	ld a,(hl)			;7000
	ld (0e1bfh),a		;7001
L_7004:
	ld bc,08400h		;7004
	ld a,(0e1b3h)		;7007
	cp 001h		;700a
	jr z,L_703C		;700c
	ld a,(0e1abh)		;700e
	add a,b			;7011
	ld b,a			;7012
	ld a,004h		;7013
	ld hl,0c22ch		;7015
	call 04c77h		;7018
	cp 0ffh		;701b
	jp z,L_7291		;701d
L_7020:
	ld a,(0e1b3h)		;7020
	or a			;7023
	jr z,L_703C		;7024
	ld c,088h		;7026
	ld a,(0e1abh)		;7028
	ld b,a			;702b
	ld a,004h		;702c
	ld hl,0c22ch		;702e
	call 04c77h		;7031
	or a			;7034
	jp nz,L_7291		;7035
	xor a			;7038
	ld (0e1b3h),a		;7039
L_703C:
	ld a,(0e1bfh)		;703c
	ld c,a			;703f
	ld a,(0e1abh)		;7040
	add a,c			;7043
	ld c,a			;7044
	ld a,004h		;7045
	ld b,000h		;7047
	ld de,00001h		;7049
	call 04abah		;704c
	xor a			;704f
	ld (0e1c0h),a		;7050
	ld (0e1c5h),a		;7053
	ret			;7056
L_7057:
	call L_7063		;7057
	jp L_6F9C		;705a
L_705D:
	call L_7063		;705d
	jp L_6AA0		;7060
L_7063:
	ld a,(0e3d1h)		;7063
	srl a		;7066
	add a,080h		;7068
	ld b,a			;706a
	ld c,000h		;706b
	ld a,004h		;706d
	ld hl,0c22ch		;706f
	call 04c77h		;7072
	or a			;7075
	ret z			;7076
	jp L_7291		;7077
L_707A:
	ld a,(0e1c0h)		;707a
	or a			;707d
	ret nz			;707e
	ld a,(0e1afh)		;707f
	cp 00ch		;7082
	jp nc,L_70F3		;7084
	call 0447dh		;7087

; ----------------------------------------------------------------------
; DATOS tabla_708A: Tabla en linea de 12 saltos (call de p01:7087): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x708a..0x70a2  (24 bytes)
DATA_tabla_708A:
	defb 0a2h,070h,0cbh,070h,0cbh,070h,0d0h,070h,0d5h,070h,0dah,070h,0dfh,070h,0dfh,070h	; 708a  .p.p.p.p.p.p.p.p
	defb 0e4h,070h,0e9h,070h,0eeh,070h,0f3h,070h	; 709a  .p.p.p.p

; ======================================================================
; CODIGO 0x70a2..0x72b9  (535 bytes)
; ======================================================================


L_70A2:
	ld a,(0e1b4h)		;70a2
	or a			;70a5
	jr nz,L_70B8		;70a6
	ld b,000h		;70a8
	ld a,(0e1abh)		;70aa
	add a,004h		;70ad
	ld c,a			;70af
	ld a,004h		;70b0
	ld de,00001h		;70b2
	call 04abah		;70b5
L_70B8:
	ld a,017h		;70b8
	call 045beh		;70ba
	ld a,001h		;70bd
	ld (0e1afh),a		;70bf
	ld bc,00000h		;70c2
	ld (0e1bdh),bc		;70c5
	jr L_7110		;70c9
L_70CB:
	ld bc,08288h		;70cb
	jr L_70F6		;70ce
L_70D0:
	ld bc,08388h		;70d0
	jr L_70F6		;70d3
L_70D5:
	ld bc,08486h		;70d5
	jr L_70F6		;70d8
L_70DA:
	ld bc,08282h		;70da
	jr L_70F6		;70dd
L_70DF:
	ld bc,08380h		;70df
	jr L_70F6		;70e2
L_70E4:
	ld bc,08202h		;70e4
	jr L_70F6		;70e7
L_70E9:
	ld bc,08406h		;70e9
	jr L_70F6		;70ec
L_70EE:
	ld bc,08308h		;70ee
	jr L_70F6		;70f1
L_70F3:
	ld bc,08208h		;70f3
L_70F6:
	ld a,(0c199h)		;70f6
	or a			;70f9
	jr nz,L_7100		;70fa
	ld b,000h		;70fc
	jr L_7105		;70fe
L_7100:
	ld a,(0e1abh)		;7100
	add a,b			;7103
	ld b,a			;7104
L_7105:
	ld (0e1bdh),bc		;7105
	ld a,(0e1afh)		;7109
	inc a			;710c
	ld (0e1afh),a		;710d
L_7110:
	ld a,(0c234h)		;7110
	bit 7,a		;7113
	jr nz,L_7123		;7115
	cp 020h		;7117
	jr nc,L_7123		;7119
	xor a			;711b
	ld (0e1bfh),a		;711c
	ld b,000h		;711f
	jr L_713F		;7121
L_7123:
	ld a,(0e1abh)		;7123
	add a,002h		;7126
	ld ix,0c234h		;7128
	call 04623h		;712c
	ld (0e1bfh),a		;712f
	ld a,(0e1abh)		;7132
	add a,082h		;7135
	ld ix,0c234h		;7137
	call 04623h		;713b
	ld b,a			;713e
L_713F:
	ld a,(0c234h)		;713f
	bit 7,a		;7142
	jr nz,L_7151		;7144
	cp 020h		;7146
	jr nc,L_7151		;7148
	ld a,(0e1abh)		;714a
	add a,001h		;714d
	jr L_7154		;714f
L_7151:
	ld a,(0e1abh)		;7151
L_7154:
	ld ix,0c234h		;7154
	call 04623h		;7158
	cp 002h		;715b
	jr nz,L_7169		;715d
	ld a,(0e1bdh)		;715f
	ld e,a			;7162
	ld d,000h		;7163
	ld (0e1bdh),de		;7165
L_7169:
	ld a,(0e1afh)		;7169
	cp 005h		;716c
	jp c,L_71A0		;716e
	ld a,(0e1bfh)		;7171
	or a			;7174
	jr nz,L_717C		;7175
	ld a,b			;7177
	or a			;7178
	jp z,L_71A0		;7179
L_717C:
	ld a,0d8h		;717c
	ld (0c240h),a		;717e
	ld (0c244h),a		;7181
	ld b,000h		;7184
	ld a,(0e1abh)		;7186
	ld c,a			;7189
	ld a,004h		;718a
	ld de,00001h		;718c
	call 04abah		;718f
	call L_7266		;7192
	xor a			;7195
	ld (0e1afh),a		;7196
	ld (0e1b2h),a		;7199
	ld (0e1b4h),a		;719c
	ret			;719f
L_71A0:
	ld bc,(0e1bdh)		;71a0
	ld a,(0e1b4h)		;71a4
	or a			;71a7
	jr z,L_71B8		;71a8
	ld a,(0e1c3h)		;71aa
	or a			;71ad
	jr z,L_71B8		;71ae
	ld a,001h		;71b0
	ld hl,0c240h		;71b2
	call 04c77h		;71b5
L_71B8:
	ld a,(0e1ceh)		;71b8
	or a			;71bb
	jr z,L_71CD		;71bc
	ld a,(0dab1h)		;71be
	cp 006h		;71c1
	jr z,L_71CD		;71c3
	ld bc,(0e1bdh)		;71c5
	ld b,000h		;71c9
	jr L_71D1		;71cb
L_71CD:
	ld bc,(0e1bdh)		;71cd
L_71D1:
	xor a			;71d1
	ld (0e1ceh),a		;71d2
	ld a,004h		;71d5
	ld hl,0c22ch		;71d7
	call 04c77h		;71da
	or a			;71dd
	jr z,L_71F2		;71de
	ld a,(0dab1h)		;71e0
	cp 003h		;71e3
	jp z,L_6D82		;71e5
	ld a,(0c50ch)		;71e8
	cp 002h		;71eb
	jr nz,L_71FF		;71ed
	jp L_7291		;71ef
L_71F2:
	ld a,(0c22dh)		;71f2
	cp 006h		;71f5
	jp c,L_72A2		;71f7
	cp 0ech		;71fa
	jp nc,L_7296		;71fc
L_71FF:
	ld a,(0dab1h)		;71ff
	cp 003h		;7202
	jp z,L_725C		;7204
	cp 002h		;7207
	ret nz			;7209
	ld a,(0e1c1h)		;720a
	or a			;720d
	ret z			;720e
	ld a,(0c22ch)		;720f
	bit 7,a		;7212
	ret nz			;7214
	cp 022h		;7215
	ret nc			;7217
	ld a,(0dab9h)		;7218
	cp 007h		;721b
	jr nz,L_7232		;721d
	ld a,(0c22dh)		;721f
	bit 7,a		;7222
	ret nz			;7224
	cp 058h		;7225
	ret c			;7227
	ld a,022h		;7228
	ld bc,0689ch		;722a
	ld de,068ach		;722d
	jr L_7246		;7230
L_7232:
	cp 009h		;7232
	ret nz			;7234
	ld a,(0c22dh)		;7235
	bit 7,a		;7238
	ret z			;723a
	cp 0c0h		;723b
	ret c			;723d
	ld a,022h		;723e
	ld bc,0c89ch		;7240
	ld de,0c8ach		;7243
L_7246:
	ld h,000h		;7246
	ld ix,0c22ch		;7248
	call 04d36h		;724c
	xor a			;724f
	ld (0e1c1h),a		;7250
	ld a,001h		;7253
	ld (0e1b2h),a		;7255
	call 04e1eh		;7258
	ret			;725b
L_725C:
	ld a,(0e1c5h)		;725c
	or a			;725f
	ret z			;7260
	xor a			;7261
	ld (0e1b2h),a		;7262
	ret			;7265
L_7266:
	ld a,(0c22ch)		;7266
	sub 024h		;7269
	srl a		;726b
	srl a		;726d
	srl a		;726f
	sla a		;7271
	sla a		;7273
	sla a		;7275
	add a,024h		;7277
	ld bc,(0c22ch)		;7279
	ld de,(0c234h)		;727d
	ld c,a			;7281
	add a,010h		;7282
	ld e,a			;7284
	ld h,000h		;7285
	ld a,022h		;7287
	ld ix,0c22ch		;7289
	call 04d36h		;728d
	ret			;7290
L_7291:
	ld a,(0c50ch)		;7291
	jr L_72A4		;7294
L_7296:
	ld a,004h		;7296
	jr L_72A4		;7298
L_729A:
	ld a,001h		;729a
	jr L_72A4		;729c
L_729E:
	ld a,002h		;729e
	jr L_72A4		;72a0
L_72A2:
	ld a,003h		;72a2
L_72A4:
	ld (0e1d3h),a		;72a4
	call 04e1eh		;72a7
	or a			;72aa
	jr nz,$+22		;72ab
	ld a,(0e1d3h)		;72ad
	cp 004h		;72b0
	jp nc,L_72F8		;72b2
	dec a			;72b5
	call 0447dh		;72b6

; ----------------------------------------------------------------------
; DATOS tabla_72B9: Tabla en linea de 4 saltos (call de p01:72B6): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x72b9..0x72c1  (8 bytes)
DATA_tabla_72B9:
	defb 0c7h,072h,0d6h,072h,0e5h,072h,0f8h,072h	; 72b9  .r.r.r.r

; ======================================================================
; CODIGO 0x72c1..0x738e  (205 bytes)
; ======================================================================


L_72C1:
	ld a,001h		;72c1
	ld (0daaeh),a		;72c3
	ret			;72c6
L_72C7:
	ld c,0c3h		;72c7
	ld e,0d3h		;72c9
	ld a,(0c22dh)		;72cb
	ld b,a			;72ce
	ld a,(0c235h)		;72cf
	ld d,a			;72d2
	jp L_7323		;72d3
L_72D6:
	ld c,014h		;72d6
	ld e,024h		;72d8
	ld a,(0c22dh)		;72da
	ld b,a			;72dd
	ld a,(0c235h)		;72de
	ld d,a			;72e1
	jp L_7323		;72e2
L_72E5:
	xor a			;72e5
	ld (0e1abh),a		;72e6
	ld a,(0c22ch)		;72e9
	ld c,a			;72ec
	ld b,0e6h		;72ed
	ld a,(0c234h)		;72ef
	ld e,a			;72f2
	ld d,0e6h		;72f3
	jp L_7323		;72f5
L_72F8:
	ld a,(0dab1h)		;72f8
	cp 004h		;72fb
	jr z,L_7312		;72fd
	ld a,080h		;72ff
	ld (0e1abh),a		;7301
	ld a,(0c22ch)		;7304
	ld c,a			;7307
	ld b,006h		;7308
	ld a,(0c234h)		;730a
	ld e,a			;730d
	ld d,006h		;730e
	jr L_7323		;7310
L_7312:
	ld a,080h		;7312
	ld (0e1abh),a		;7314
	ld a,(0c22ch)		;7317
	ld c,a			;731a
	ld b,008h		;731b
	ld a,(0c234h)		;731d
	ld e,a			;7320
	ld d,008h		;7321
L_7323:
	ld a,022h		;7323
	ld h,000h		;7325
	ld ix,0c22ch		;7327
	call 04d36h		;732b
	ret			;732e
L_732F:
	ld a,(0e1cah)		;732f
	cp 081h		;7332
	ret z			;7334
	ld a,(0e1c5h)		;7335
	or a			;7338
	ret nz			;7339
	ld a,(0e1c4h)		;733a
	or a			;733d
	ret nz			;733e
	ld a,(0e1c0h)		;733f
	or a			;7342
	ret nz			;7343
	ld a,(0e1d4h)		;7344
	or a			;7347
	call nz,L_7549		;7348
	ld a,(0e1b4h)		;734b
	or a			;734e
	jp nz,L_7388		;734f
	ld a,(0e1b0h)		;7352
	or a			;7355
	ret nz			;7356
	ld a,(0c198h)		;7357
	bit 0,a		;735a
	ret z			;735c
	ld a,001h		;735d
	ld (0e1b4h),a		;735f
	xor a			;7362
	ld (0e1b6h),a		;7363
	ld a,(0e1b3h)		;7366
	or a			;7369
	jr z,L_7370		;736a
	ld a,002h		;736c
	jr L_7385		;736e
L_7370:
	ld a,(0c198h)		;7370
	bit 1,a		;7373
	jr nz,L_737D		;7375
	ld a,(0e1b2h)		;7377
	or a			;737a
	jr z,L_7384		;737b
L_737D:
	ld a,001h		;737d
	ld (0e1b5h),a		;737f
	jr L_7385		;7382
L_7384:
	xor a			;7384
L_7385:
	ld (0e1b5h),a		;7385
L_7388:
	ld a,(0e1b5h)		;7388
	call 0447dh		;738b

; ----------------------------------------------------------------------
; DATOS tabla_738E: Tabla en linea de 3 saltos (call de p01:738B): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x738e..0x7394  (6 bytes)
DATA_tabla_738E:
	defb 094h,073h,034h,074h,0b4h,074h	; 738e

; ======================================================================
; CODIGO 0x7394..0x739a  (6 bytes)
; ======================================================================


L_7394:
	ld a,(0e1b6h)		;7394
	call 0447dh		;7397

; ----------------------------------------------------------------------
; DATOS tabla_739A: Tabla en linea de 8 saltos (call de p01:7397): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x739a..0x73aa  (16 bytes)
DATA_tabla_739A:
	defb 0e8h,073h,0aah,073h,0b7h,073h,0e8h,073h,0d1h,073h,0e8h,073h,0e8h,073h,013h,074h	; 739a  .s.s.s.s.s.s.s.t

; ======================================================================
; CODIGO 0x73aa..0x743a  (144 bytes)
; ======================================================================


L_73AA:
	ld a,(0e1b6h)		;73aa
	inc a			;73ad
	ld (0e1b6h),a		;73ae
	cp 004h		;73b1
	ret nz			;73b3
	jp L_73E8		;73b4
L_73B7:
	ld bc,00008h		;73b7
	ld a,(0e1abh)		;73ba
	add a,c			;73bd
	ld c,a			;73be
	ld a,004h		;73bf
	ld de,00001h		;73c1
	call 04abah		;73c4
	ld a,(0e1c3h)		;73c7
	or a			;73ca
	call nz,L_7576		;73cb
	jp L_73E8		;73ce
L_73D1:
	ld bc,00009h		;73d1
	ld a,(0e1abh)		;73d4
	add a,c			;73d7
	ld c,a			;73d8
	ld a,004h		;73d9
	ld de,00001h		;73db
	call 04abah		;73de
	ld a,(0e1c3h)		;73e1
	or a			;73e4
	call nz,L_75C7		;73e5
L_73E8:
	ld a,(0e1b2h)		;73e8
	or a			;73eb
	jr z,L_73F7		;73ec
	ld a,001h		;73ee
	ld (0e1b5h),a		;73f0
	xor a			;73f3
	ld (0e1b6h),a		;73f4
L_73F7:
	ld a,(0e1abh)		;73f7
	add a,082h		;73fa
	ld ix,0c234h		;73fc
	call 04623h		;7400
	or a			;7403
	jr nz,L_740B		;7404
	ld a,001h		;7406
	ld (0e1c0h),a		;7408
L_740B:
	ld a,(0e1b6h)		;740b
	inc a			;740e
	ld (0e1b6h),a		;740f
	ret			;7412
L_7413:
	ld a,0d8h		;7413
	ld (0c240h),a		;7415
	ld (0c244h),a		;7418
	ld b,000h		;741b
	ld a,(0e1abh)		;741d
	ld c,a			;7420
	ld a,004h		;7421
	ld de,00001h		;7423
	call 04abah		;7426
L_7429:
	xor a			;7429
	ld (0e1b4h),a		;742a
	ld (0e1b6h),a		;742d
	ld (0e1b6h),a		;7430
	ret			;7433
L_7434:
	ld a,(0e1b6h)		;7434
	call 0447dh		;7437

; ----------------------------------------------------------------------
; DATOS tabla_743A: Tabla en linea de 4 saltos (call de p01:7437): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x743a..0x7442  (8 bytes)
DATA_tabla_743A:
	defb 042h,074h,073h,074h,083h,074h,0a4h,074h	; 743a  Btst.t.t

; ======================================================================
; CODIGO 0x7442..0x74c6  (132 bytes)
; ======================================================================


L_7442:
	ld a,(0e1b2h)		;7442
	or a			;7445
	jp z,L_74A9		;7446
	ld a,(0e1afh)		;7449
	cp 006h		;744c
	jp c,L_7459		;744e
	ld a,002h		;7451
	ld (0e1b6h),a		;7453
	jp L_7483		;7456
L_7459:
	ld bc,00008h		;7459
	ld a,(0e1abh)		;745c
	add a,c			;745f
	ld c,a			;7460
	ld a,004h		;7461
	ld de,00001h		;7463
	call 04abah		;7466
	ld a,(0e1c3h)		;7469
	or a			;746c
	call nz,L_7576		;746d
	jp L_740B		;7470
L_7473:
	ld a,(0e1b2h)		;7473
	or a			;7476
	jp z,L_74A9		;7477
	ld a,(0e1afh)		;747a
	cp 007h		;747d
	ret c			;747f
	jp L_740B		;7480
L_7483:
	ld a,(0e1b2h)		;7483
	or a			;7486
	jp z,L_74A9		;7487
	ld bc,00009h		;748a
	ld a,(0e1abh)		;748d
	add a,c			;7490
	ld c,a			;7491
	ld a,004h		;7492
	ld de,00001h		;7494
	call 04abah		;7497
	ld a,(0e1c3h)		;749a
	or a			;749d
	call nz,L_75C7		;749e
	jp L_740B		;74a1
L_74A4:
	ld a,(0e1b2h)		;74a4
	or a			;74a7
	ret nz			;74a8
L_74A9:
	ld a,0d8h		;74a9
	ld (0c240h),a		;74ab
	ld (0c244h),a		;74ae
	jp L_7429		;74b1
L_74B4:
	ld a,(0e16fh)		;74b4
	or a			;74b7
	jp z,L_753C		;74b8
	ld a,(0e1b7h)		;74bb
	or a			;74be
	ret nz			;74bf
	ld a,(0e1b6h)		;74c0
	call 0447dh		;74c3

; ----------------------------------------------------------------------
; DATOS tabla_74C6: Tabla en linea de 4 saltos (call de p01:74C3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x74c6..0x74ce  (8 bytes)
DATA_tabla_74C6:
	defb 0ceh,074h,012h,075h,01fh,075h,03ch,075h	; 74c6  .t.u.u<u

; ======================================================================
; CODIGO 0x74ce..0x757f  (177 bytes)
; ======================================================================


L_74CE:
	xor a			;74ce
	ld (0e1b6h),a		;74cf
	ld bc,00007h		;74d2
	ld a,(0e1abh)		;74d5
	add a,c			;74d8
	ld c,a			;74d9
	ld a,004h		;74da
	ld de,00001h		;74dc
	call 04abah		;74df
	ld bc,00013h		;74e2
	ld a,(0e1abh)		;74e5
	add a,c			;74e8
	ld c,a			;74e9
	ld a,004h		;74ea
	ld de,01808h		;74ec
	call 04abah		;74ef
	ld de,(0c22ch)		;74f2
	ld a,(0e1abh)		;74f6
	bit 7,a		;74f9
	jr z,L_7502		;74fb
	ld a,d			;74fd
	add a,003h		;74fe
	jr L_7505		;7500
L_7502:
	ld a,d			;7502
	sub 003h		;7503
L_7505:
	ld d,a			;7505
	ld (0c248h),de		;7506
	ld a,018h		;750a
	ld (0c24ah),a		;750c
	jp L_740B		;750f
L_7512:
	ld a,(0e1b6h)		;7512
	inc a			;7515
	ld (0e1b6h),a		;7516
	cp 028h		;7519
	ret nz			;751b
	jp L_740B		;751c
L_751F:
	ld a,(0e16fh)		;751f
	or a			;7522
	jr z,L_753C		;7523
	dec a			;7525
	ld (0e16fh),a		;7526
	ld a,00ch		;7529
	call 045beh		;752b
	di			;752e
	ld hl,085cbh		;752f
	call 04a98h		;7532
	ei			;7535
	call 059b3h		;7536
	jp L_740B		;7539
L_753C:
	xor a			;753c
	ld (0e1b4h),a		;753d
	ld (0e1b6h),a		;7540
	ld a,0d8h		;7543
	ld (0c248h),a		;7545
	ret			;7548
L_7549:
	ld a,(0c198h)		;7549
	bit 1,a		;754c
	ret z			;754e
	ld a,(0c199h)		;754f
	bit 1,a		;7552
	ret z			;7554
	xor a			;7555
	ld (0e1d4h),a		;7556
	call 04718h		;7559
	ld hl,00854h		;755c
	ld bc,05253h		;755f
	ld de,05455h		;7562
	call 09987h		;7565
	ld a,016h		;7568
	call 045beh		;756a
	ld a,001h		;756d
	ld (0e394h),a		;756f
	ld (0da9ah),a		;7572
	ret			;7575
L_7576:
	call L_7621		;7576
	ld a,(0e1c7h)		;7579
	call 0447dh		;757c

; ----------------------------------------------------------------------
; DATOS tabla_757F: Tabla en linea de 4 saltos (call de p01:757C): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x757f..0x7587  (8 bytes)
DATA_tabla_757F:
	defb 087h,075h,088h,075h,08dh,075h,088h,075h	; 757f  .u.u.u.u

; ======================================================================
; CODIGO 0x7587..0x75d0  (73 bytes)
; ======================================================================


L_7587:
	ret			;7587
L_7588:
	ld bc,00011h		;7588
	jr L_7590		;758b
L_758D:
	ld bc,00018h		;758d
L_7590:
	ld a,(0e1abh)		;7590
	add a,c			;7593
	ld c,a			;7594
	ld a,004h		;7595
	ld de,01806h		;7597
	call 04abah		;759a
	ld a,(0e1abh)		;759d
	bit 7,a		;75a0
	jr z,L_75AC		;75a2
	ld a,(0c22dh)		;75a4
	sub 002h		;75a7
	ld b,a			;75a9
	jr L_75B2		;75aa
L_75AC:
	ld a,(0c22dh)		;75ac
	add a,002h		;75af
	ld b,a			;75b1
L_75B2:
	ld a,(0c22ch)		;75b2
	sub 00dh		;75b5
	ld c,a			;75b7
	ld a,010h		;75b8
	ld ix,0c240h		;75ba
	ld de,0e800h		;75be
	ld h,018h		;75c1
	call 04d36h		;75c3
	ret			;75c6
L_75C7:
	call L_7621		;75c7
	ld a,(0e1c7h)		;75ca
	call 0447dh		;75cd

; ----------------------------------------------------------------------
; DATOS tabla_75D0: Tabla en linea de 4 saltos (call de p01:75CD): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x75d0..0x75d8  (8 bytes)
DATA_tabla_75D0:
	defb 020h,076h,0d8h,075h,0e2h,075h,0d8h,075h	; 75d0   v.u.u.u

; ======================================================================
; CODIGO 0x75d8..0x7667  (143 bytes)
; ======================================================================


L_75D8:
	ld bc,00012h		;75d8
	ld a,00ah		;75db
	call 045beh		;75dd
	jr L_75EA		;75e0
L_75E2:
	ld bc,00019h		;75e2
	ld a,00bh		;75e5
	call 045beh		;75e7
L_75EA:
	ld a,(0e1abh)		;75ea
	add a,c			;75ed
	ld c,a			;75ee
	ld a,004h		;75ef
	ld de,01806h		;75f1
	call 04abah		;75f4
	ld a,(0e1abh)		;75f7
	bit 7,a		;75fa
	jr z,L_7606		;75fc
	ld a,(0c22dh)		;75fe
	add a,00fh		;7601
	ld b,a			;7603
	jr L_760C		;7604
L_7606:
	ld a,(0c22dh)		;7606
	sub 00fh		;7609
	ld b,a			;760b
L_760C:
	ld a,(0c22ch)		;760c
	add a,003h		;760f
	ld c,a			;7611
	ld a,010h		;7612
	ld ix,0c240h		;7614
	ld de,0e800h		;7618
	ld h,018h		;761b
	call 04d36h		;761d
L_7620:
	ret			;7620
L_7621:
	ld a,(0e1c7h)		;7621
	cp 002h		;7624
	ret nc			;7626
	ld a,(0e1c8h)		;7627
	inc a			;762a
	ld (0e1c8h),a		;762b
	cp 03ch		;762e
	ret c			;7630
	ld a,002h		;7631
	ld (0e1c7h),a		;7633
	ret			;7636
L_7637:
	ld a,(0e1c2h)		;7637
	or a			;763a
	ret nz			;763b
	call 0418eh		;763c
	and 003h		;763f
	cp 002h		;7641
	ret nz			;7643
	ld a,007h		;7644
	call 00096h		;7646   ; BIOS RDPSG - Reads value from PSG-register
	set 1,a		;7649
	set 2,a		;764b
	ld e,a			;764d
	ld a,007h		;764e
	call 00093h		;7650   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;7653
	ld (0e1c2h),a		;7655
	call 05f06h		;7658
	ld a,002h		;765b
	call 045beh		;765d
	ret			;7660
L_7661:
	ld a,(0da8eh)		;7661
	call 0447dh		;7664

; ----------------------------------------------------------------------
; DATOS tabla_7667: Tabla en linea de 8 saltos (call de p01:7664): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7667..0x7677  (16 bytes)
DATA_tabla_7667:
	defb 098h,076h,099h,076h,0bbh,076h,0f7h,076h,026h,077h,0a9h,077h,077h,076h,083h,076h	; 7667  .v.v.v.v&w.wwv.v

; ======================================================================
; CODIGO 0x7677..0x77c8  (337 bytes)
; ======================================================================


L_7677:
	ld ix,0c27ch		;7677
	call 05ba1h		;767b
	ld a,004h		;767e
	call 058a2h		;7680
L_7683:
	xor a			;7683
	ld (0c2b3h),a		;7684
	ld (0e3e4h),a		;7687
	ld (0e1ddh),a		;768a
	ld (0e1dch),a		;768d
	ld hl,0c270h		;7690
	ld b,005h		;7693
	call L_7A7C		;7695
L_7698:
	ret			;7698
L_7699:
	ld iy,0e1d6h		;7699
	ld ix,0c26ch		;769d
	ld bc,00100h		;76a1
	ld de,04011h		;76a4
	call 048dbh		;76a7
	xor a			;76aa
	ld (0c193h),a		;76ab
	ld a,001h		;76ae
	ld (0c2b3h),a		;76b0
	ld a,002h		;76b3
	ld (0da8eh),a		;76b5
	jp L_789A		;76b8
L_76BB:
	ld b,009h		;76bb
	ld a,(0e1cdh)		;76bd
	or a			;76c0
	jr z,L_76C5		;76c1
	ld b,001h		;76c3
L_76C5:
	ld a,(0c193h)		;76c5
	cp b			;76c8
	jp c,L_789A		;76c9
	xor a			;76cc
	ld (0e1dbh),a		;76cd
	ld (0c193h),a		;76d0
	ld a,003h		;76d3
	ld (0da8eh),a		;76d5
	ld a,(0c26ch)		;76d8
	ld (0c23ch),a		;76db
	ld a,(0c26dh)		;76de
	ld (0c23dh),a		;76e1
	ld a,010h		;76e4
	ld (0c23eh),a		;76e6
	ld a,005h		;76e9
	ld bc,00106h		;76eb
	ld de,01005h		;76ee
	call 04abah		;76f1
	jp L_789A		;76f4
L_76F7:
	ld a,(0c193h)		;76f7
	cp 001h		;76fa
	jp c,L_770A		;76fc
	ld a,004h		;76ff
	ld (0da8eh),a		;7701
	xor a			;7704
	ld (0e1dbh),a		;7705
	jr L_7715		;7708
L_770A:
	ld a,(0e1dbh)		;770a
	inc a			;770d
	ld (0e1dbh),a		;770e
	and 003h		;7711
	jr nz,L_771D		;7713
L_7715:
	ld a,0efh		;7715
	ld (0c23ch),a		;7717
	jp L_789A		;771a
L_771D:
	ld a,(0c26ch)		;771d
	ld (0c23ch),a		;7720
	jp L_789A		;7723
L_7726:
	ld a,(0dab9h)		;7726
	cp 002h		;7729
	jp z,L_7763		;772b
	ld a,(0e1dbh)		;772e
	inc a			;7731
	ld (0e1dbh),a		;7732
	cp 012h		;7735
	jp nc,L_7763		;7737
	and 003h		;773a
	jr z,L_7745		;773c
	cp 001h		;773e
	jr z,L_774A		;7740
	jp L_789A		;7742
L_7745:
	ld bc,00101h		;7745
	jr L_774D		;7748
L_774A:
	ld bc,00100h		;774a
L_774D:
	ld a,005h		;774d
	ld de,04011h		;774f
	call 04abah		;7752
	ld hl,0c26ch		;7755
	ld a,004h		;7758
	ld bc,00001h		;775a
	call 04c77h		;775d
	jp L_789A		;7760
L_7763:
	ld a,022h		;7763
	ld bc,(0c26ch)		;7765
	ld de,(0c274h)		;7769
	ld h,048h		;776d
	ld ix,0c274h		;776f
	call 04d36h		;7773
	call 0418eh		;7776
	and 001h		;7779
	rrc a		;777b
	ld (0e1d6h),a		;777d
	ld bc,(0c27ch)		;7780
	bit 7,a		;7784
	jr nz,L_778D		;7786
	ld a,b			;7788
	add a,010h		;7789
	jr L_7790		;778b
L_778D:
	ld a,b			;778d
	sub 010h		;778e
L_7790:
	ld b,a			;7790
	ld (0c270h),bc		;7791
	ld a,0d8h		;7795
	ld (0c26ch),a		;7797
	xor a			;779a
	ld (0e1dbh),a		;779b
	ld (0e1dah),a		;779e
	ld a,005h		;77a1
	ld (0da8eh),a		;77a3
	jp L_7843		;77a6
L_77A9:
	ld a,(0e1dbh)		;77a9
	inc a			;77ac
	ld (0e1dbh),a		;77ad
	cp 002h		;77b0
	jp z,L_77BE		;77b2
	ld a,(0e3e4h)		;77b5
	or a			;77b8
	jr nz,L_77C5		;77b9
	jp L_789A		;77bb
L_77BE:
	xor a			;77be
	ld (0e1dbh),a		;77bf
	ld a,(0e3e4h)		;77c2
L_77C5:
	call 0447dh		;77c5

; ----------------------------------------------------------------------
; DATOS tabla_77C8: Tabla en linea de 6 saltos (call de p01:77C5): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x77c8..0x77d4  (12 bytes)
DATA_tabla_77C8:
	defb 0deh,077h,0d4h,077h,0d9h,077h,068h,078h,06fh,078h,091h,078h	; 77c8  .w.w.whxox.x

; ======================================================================
; CODIGO 0x77d4..0x78ca  (246 bytes)
; ======================================================================


L_77D4:
	call 098d2h		;77d4
	jr L_77E5		;77d7
L_77D9:
	ld a,010h		;77d9
	call 045beh		;77db
L_77DE:
	ld a,(0e19fh)		;77de
	or a			;77e1
	jp nz,L_789A		;77e2
L_77E5:
	ld a,(0c27ch)		;77e5
	ld (0c270h),a		;77e8
	ld a,(0e1d6h)		;77eb
	add a,083h		;77ee
	ld ix,0c270h		;77f0
	call 04623h		;77f4
	or a			;77f7
	jr z,L_77FF		;77f8
L_77FA:
	call L_78AC		;77fa
	jr L_7843		;77fd
L_77FF:
	call 0418eh		;77ff
	cp 00fh		;7802
	jr z,L_77FA		;7804
	call 0418eh		;7806
	and 00fh		;7809
	or a			;780b
	jr nz,L_782D		;780c
	call 04498h		;780e
	ld a,(0c274h)		;7811
	ld (0c270h),a		;7814
	ld a,(0e1d6h)		;7817
	add a,085h		;781a
	ld c,a			;781c
	ld b,001h		;781d
	ld a,005h		;781f
	ld de,04412h		;7821
	call 04abah		;7824
	call 04490h		;7827
	jp L_789A		;782a
L_782D:
	ld a,(0e1d6h)		;782d
	add a,004h		;7830
	ld b,a			;7832
	ld c,000h		;7833
	ld a,005h		;7835
	ld hl,0c270h		;7837
	call 04c77h		;783a
	or a			;783d
	jr z,L_7843		;783e
	call L_78AC		;7840
L_7843:
	ld a,(0e1dah)		;7843
	inc a			;7846
	and 003h		;7847
	ld (0e1dah),a		;7849
	ld b,000h		;784c
	ld c,a			;784e
	ld hl,078cah		;784f
	add hl,bc			;7852
	ld b,001h		;7853
	ld c,(hl)			;7855
	ld a,(0e1d6h)		;7856
	add a,c			;7859
	add a,080h		;785a
	ld c,a			;785c
	ld a,005h		;785d
	ld de,04412h		;785f
	call 04abah		;7862
	jp L_789A		;7865
L_7868:
	call L_78A3		;7868
	add a,003h		;786b
	jr L_7874		;786d
L_786F:
	call L_78A3		;786f
	add a,004h		;7872
L_7874:
	ld (0e1dch),a		;7874
	ld a,(0e1abh)		;7877
	add a,084h		;787a
	ld b,a			;787c
	ld c,000h		;787d
	ld a,005h		;787f
	ld hl,0c270h		;7881
	call 04c77h		;7884
	or a			;7887
	jr nz,L_7895		;7888
	ld a,(0e1dch)		;788a
	cp 00ch		;788d
	jr c,L_789A		;788f
L_7891:
	ld a,006h		;7891
	jr L_7897		;7893
L_7895:
	ld a,007h		;7895
L_7897:
	ld (0da8eh),a		;7897
L_789A:
	di			;789a
	ld hl,07661h		;789b
	call 04a98h		;789e
	ei			;78a1
	ret			;78a2
L_78A3:
	ld a,010h		;78a3
	call 045beh		;78a5
	ld a,(0e1dch)		;78a8
	ret			;78ab
L_78AC:
	ld a,(0e1d6h)		;78ac
	add a,080h		;78af
	ld (0e1d6h),a		;78b1
	bit 7,a		;78b4
	jr nz,L_78C1		;78b6
	ld a,(0c27dh)		;78b8
	add a,010h		;78bb
	ld (0c271h),a		;78bd
	ret			;78c0
L_78C1:
	ld a,(0c27dh)		;78c1
	sub 010h		;78c4
	ld (0c271h),a		;78c6
	ret			;78c9

; ----------------------------------------------------------------------
; DATOS tabla_78CA: Cuatro bytes que p01:784F indexa con A
;   0x78ca..0x78ce  (4 bytes)
DATA_tabla_78CA:
	defb 003h,002h,003h,004h	; 78ca

; ======================================================================
; CODIGO 0x78ce..0x79bf  (241 bytes)
; ======================================================================


L_78CE:
	ld a,(0da90h)		;78ce
	cp 001h		;78d1
	jp z,L_7932		;78d3
	ld ix,0c26ch		;78d6
	ld iy,0e1dfh		;78da
	ld de,04011h		;78de
	ld a,(0e3e4h)		;78e1
	ld (0e1e6h),a		;78e4
	ld a,006h		;78e7
	ld bc,00204h		;78e9
	call 04498h		;78ec
	call L_79B2		;78ef
	call L_7993		;78f2
	call 04490h		;78f5
	ld a,(0e1e5h)		;78f8
	cp 0eeh		;78fb
	jr z,L_790F		;78fd
	cp 004h		;78ff
	jr c,L_7929		;7901
	ld ix,0c274h		;7903
	call 05ba1h		;7907
	ld a,003h		;790a
	call 058a2h		;790c
L_790F:
	xor a			;790f
	ld (0c2b3h),a		;7910
	ld (0e3e4h),a		;7913
	ld (0e1e5h),a		;7916
	ld (0e1dfh),a		;7919
	ld a,001h		;791c
	ld (0da90h),a		;791e
	ld hl,0c26ch		;7921
	ld b,005h		;7924
	call L_7A7C		;7926
L_7929:
	di			;7929
	ld hl,L_78CE		;792a
	call 04a98h		;792d
	ei			;7930
	ret			;7931
L_7932:
	ld a,(0c2b3h)		;7932
	or a			;7935
	jr nz,L_7929		;7936
	ld a,(0e1dfh)		;7938
	inc a			;793b
	ld (0e1dfh),a		;793c
	cp 019h		;793f
	jr c,L_7929		;7941
	xor a			;7943
	ld (0e1dfh),a		;7944
	ld hl,0e1e7h		;7947
	ld ix,0e1e1h		;794a
	call L_7A55		;794e
	or a			;7951
	jr nz,L_7929		;7952
	ld a,(0e1e2h)		;7954
	bit 7,a		;7957
	jr z,L_795E		;7959
	xor a			;795b
	jr L_7960		;795c
L_795E:
	ld a,080h		;795e
L_7960:
	ld (0e1dfh),a		;7960
	ld c,a			;7963
	ld iy,0e1dfh		;7964
	ld ix,0c26ch		;7968
	ld b,002h		;796c
	ld de,04011h		;796e
	call 048dbh		;7971
	ld a,050h		;7974
	ld (0c27eh),a		;7976
	call L_7993		;7979
	xor a			;797c
	ld (0e1e1h),a		;797d
	ld (0e1e2h),a		;7980
	ld (0e1e4h),a		;7983
	ld a,002h		;7986
	ld (0da90h),a		;7988
	ld a,001h		;798b
	ld (0c2b3h),a		;798d
	jp L_7929		;7990
L_7993:
	ld a,(0c26ch)		;7993
	sub 00dh		;7996
	ld (0c27ch),a		;7998
	ld a,(0c26dh)		;799b
	ld (0c27dh),a		;799e
	ld a,(0e1dfh)		;79a1
	add a,003h		;79a4
	ld c,a			;79a6
	ld b,002h		;79a7
	ld de,05015h		;79a9
	ld a,004h		;79ac
	call 04abah		;79ae
	ret			;79b1
L_79B2:
	ld (0e1ebh),bc		;79b2
	ld (0e1edh),a		;79b6
	ld a,(iy+007h)		;79b9
	call 0447dh		;79bc

; ----------------------------------------------------------------------
; DATOS tabla_79BF: Tabla en linea de 6 saltos (call de p01:79BC): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x79bf..0x79cb  (12 bytes)
DATA_tabla_79BF:
	defb 0ceh,079h,0cbh,079h,041h,07ah,03ah,07ah,048h,07ah,04fh,07ah	; 79bf  .y.yAz:zHzOz

; ======================================================================
; CODIGO 0x79cb..0x7c66  (667 bytes)
; ======================================================================


L_79CB:
	call 098d2h		;79cb
L_79CE:
	ld a,(0e19fh)		;79ce
	or a			;79d1
	ret nz			;79d2
	ld a,(iy+005h)		;79d3
	inc a			;79d6
	ld (iy+005h),a		;79d7
	cp 002h		;79da
	jp nz,L_7A54		;79dc
	xor a			;79df
	ld (iy+005h),a		;79e0
	ld a,(iy+000h)		;79e3
	inc a			;79e6
	push ix		;79e7
	call 04623h		;79e9
	pop ix		;79ec
	cp 002h		;79ee
	jr nz,L_79FB		;79f0
	ld a,(iy+000h)		;79f2
	add a,080h		;79f5
	ld (iy+000h),a		;79f7
	ret			;79fa
L_79FB:
	ld b,(iy+000h)		;79fb
	ld a,(0e1edh)		;79fe
	add a,b			;7a01
	add a,080h		;7a02
	ld b,a			;7a04
	ld c,000h		;7a05
	ld a,(0e1ebh)		;7a07
	push ix		;7a0a
	pop hl			;7a0c
	call 04c77h		;7a0d
	or a			;7a10
	jr z,L_7A19		;7a11
	ld a,0eeh		;7a13
	ld (iy+006h),a		;7a15
	ret			;7a18
L_7A19:
	ld a,(iy+004h)		;7a19
	inc a			;7a1c
	and 003h		;7a1d
	ld (iy+004h),a		;7a1f
	ld b,000h		;7a22
	ld c,a			;7a24
	ld hl,0e4b0h		;7a25
	add hl,bc			;7a28
	ld a,(0e1ech)		;7a29
	ld b,a			;7a2c
	ld a,(hl)			;7a2d
	ld c,(iy+000h)		;7a2e
	add a,c			;7a31
	ld c,a			;7a32
	ld a,(0e1ebh)		;7a33
	call 04abah		;7a36
	ret			;7a39
L_7A3A:
	ld a,(iy+006h)		;7a3a
	add a,002h		;7a3d
	jr L_7A51		;7a3f
L_7A41:
	ld a,(iy+006h)		;7a41
	add a,001h		;7a44
	jr L_7A51		;7a46
L_7A48:
	ld a,(iy+006h)		;7a48
	add a,004h		;7a4b
	jr L_7A51		;7a4d
L_7A4F:
	ld a,00ah		;7a4f
L_7A51:
	ld (iy+006h),a		;7a51
L_7A54:
	ret			;7a54
L_7A55:
	call 0418eh		;7a55
	and 001h		;7a58
	add a,a			;7a5a
	ld e,a			;7a5b
	ld d,000h		;7a5c
	add hl,de			;7a5e
	ld e,(hl)			;7a5f
	inc hl			;7a60
	ld d,(hl)			;7a61
	bit 7,d		;7a62
	jr nz,L_7A6E		;7a64
	ld a,(0c22dh)		;7a66
	cp 030h		;7a69
	ret c			;7a6b
	jr L_7A74		;7a6c
L_7A6E:
	ld a,(0c22dh)		;7a6e
	cp 0c0h		;7a71
	ret nc			;7a73
L_7A74:
	ld (ix+000h),e		;7a74
	ld (ix+001h),d		;7a77
	xor a			;7a7a
	ret			;7a7b
L_7A7C:
	ld de,00004h		;7a7c
	ld a,0d8h		;7a7f
L_7A81:
	ld (hl),a			;7a81
	add hl,de			;7a82
	djnz L_7A81		;7a83
	ret			;7a85
L_7A86:
	ld a,(0da92h)		;7a86
	cp 001h		;7a89
	jp z,L_7AF5		;7a8b
	ld ix,0c24ch		;7a8e
	ld iy,0e1efh		;7a92
	ld de,02009h		;7a96
	ld a,(0e3e2h)		;7a99
	ld (0e1f6h),a		;7a9c
	ld bc,00303h		;7a9f
	ld a,004h		;7aa2
	call L_7B65		;7aa4
	ld a,(0e1efh)		;7aa7
	add a,001h		;7aaa
	ld ix,0c254h		;7aac
	call 04623h		;7ab0
	or a			;7ab3
	jr nz,L_7ABE		;7ab4
	ld a,(0e1efh)		;7ab6
	add a,080h		;7ab9
	ld (0e1efh),a		;7abb
L_7ABE:
	ld a,(0e1f5h)		;7abe
	cp 0eeh		;7ac1
	jr z,L_7AD5		;7ac3
	cp 004h		;7ac5
	jr c,L_7AEC		;7ac7
	ld ix,0c254h		;7ac9
	call 05ba1h		;7acd
	ld a,003h		;7ad0
	call 058a2h		;7ad2
L_7AD5:
	xor a			;7ad5
	ld (0c2b1h),a		;7ad6
	ld (0e3e2h),a		;7ad9
	ld (0e1f5h),a		;7adc
	ld a,001h		;7adf
	ld (0da92h),a		;7ae1
	ld hl,0c24ch		;7ae4
	ld b,004h		;7ae7
	call L_7A7C		;7ae9
L_7AEC:
	di			;7aec
	ld hl,L_7A86		;7aed
	call 04a98h		;7af0
	ei			;7af3
	ret			;7af4
L_7AF5:
	ld a,(0c2b1h)		;7af5
	or a			;7af8
	jr nz,L_7AEC		;7af9
	ld a,(0e1efh)		;7afb
	inc a			;7afe
	ld (0e1efh),a		;7aff
	cp 00ah		;7b02
	jr c,L_7AEC		;7b04
	xor a			;7b06
	ld (0e1efh),a		;7b07
	ld hl,0e1f7h		;7b0a
	ld ix,0e1f1h		;7b0d
	call L_7A55		;7b11
	or a			;7b14
	jr nz,L_7AEC		;7b15
	ld a,(0e1f2h)		;7b17
	bit 7,a		;7b1a
	jr z,L_7B21		;7b1c
	xor a			;7b1e
	jr L_7B23		;7b1f
L_7B21:
	ld a,080h		;7b21
L_7B23:
	ld (0e1efh),a		;7b23
	ld c,a			;7b26
	ld iy,0e1efh		;7b27
	ld b,003h		;7b2b
	push bc			;7b2d
	ld a,(0e1f1h)		;7b2e
	ld c,a			;7b31
	add a,010h		;7b32
	ld e,a			;7b34
	ld a,(0e1f2h)		;7b35
	ld b,a			;7b38
	ld d,a			;7b39
	ld h,020h		;7b3a
	ld a,021h		;7b3c
	ld ix,0c24ch		;7b3e
	call 04d36h		;7b42
	ld a,003h		;7b45
	pop bc			;7b47
	ld de,02009h		;7b48
	call 04abah		;7b4b
	xor a			;7b4e
	ld (0e1f1h),a		;7b4f
	ld (0e1f2h),a		;7b52
	ld (0e1f4h),a		;7b55
	ld a,002h		;7b58
	ld (0da92h),a		;7b5a
	ld a,001h		;7b5d
	ld (0c2b1h),a		;7b5f
	jp L_7AEC		;7b62
L_7B65:
	call L_79B2		;7b65
	ld hl,0e1efh		;7b68
L_7B6B:
	ld a,(0c24dh)		;7b6b
	cp 00ch		;7b6e
	jr c,L_7B94		;7b70
	bit 7,a		;7b72
	jr z,L_7B7C		;7b74
	and 07fh		;7b76
	cp 060h		;7b78
	jr nc,L_7B91		;7b7a
L_7B7C:
	call 0418eh		;7b7c
	and 00fh		;7b7f
	or a			;7b81
	ret nz			;7b82
	ld a,(0c22dh)		;7b83
	and 0f0h		;7b86
	ld b,a			;7b88
	ld a,(0c24dh)		;7b89
	and 0f0h		;7b8c
	cp b			;7b8e
	jr c,L_7B94		;7b8f
L_7B91:
	xor a			;7b91
	jr L_7B96		;7b92
L_7B94:
	ld a,080h		;7b94
L_7B96:
	ld (hl),a			;7b96
	ret			;7b97
L_7B98:
	ld a,(0da94h)		;7b98
	or a			;7b9b
	ret z			;7b9c
	ld a,(0da94h)		;7b9d
	cp 001h		;7ba0
	jp z,L_7C6A		;7ba2
	ld a,(0e3e2h)		;7ba5
	call L_7D21		;7ba8
	ld a,(0e227h)		;7bab
	cp 005h		;7bae
	jp z,L_7CF2		;7bb0
	ld a,(0e19fh)		;7bb3
	or a			;7bb6
	jp nz,L_7C5D		;7bb7
	ld a,(0c24dh)		;7bba
	cp 080h		;7bbd
	jr nz,L_7BF7		;7bbf
	ld a,(0c22ch)		;7bc1
	and 0fch		;7bc4
	ld b,a			;7bc6
	ld a,(0c24ch)		;7bc7
	and 0fch		;7bca
	cp b			;7bcc
	jr z,L_7BF7		;7bcd
	ld a,(0e228h)		;7bcf
	cp 014h		;7bd2
	jr z,L_7BF3		;7bd4
	inc a			;7bd6
	ld (0e228h),a		;7bd7
	and 002h		;7bda
	srl a		;7bdc
	ld b,a			;7bde
	ld a,(0e226h)		;7bdf
	rrc a		;7be2
	or b			;7be4
	ld c,a			;7be5
	ld a,005h		;7be6
	ld b,004h		;7be8
	ld de,06009h		;7bea
	call 04abah		;7bed
	jp L_7C5D		;7bf0
L_7BF3:
	xor a			;7bf3
	ld (0e228h),a		;7bf4
L_7BF7:
	ld a,(0e226h)		;7bf7
	or a			;7bfa
	jr nz,L_7C2F		;7bfb
	jr L_7C0E		;7bfd
L_7BFF:
	ld bc,00402h		;7bff
	ld de,06009h		;7c02
	ld a,005h		;7c05
	call 04abah		;7c07
	xor a			;7c0a
	ld (0e226h),a		;7c0b
L_7C0E:
	ld a,001h		;7c0e
	ld ix,0c24ch		;7c10
	call 088c2h		;7c14
	cp 002h		;7c17
	jr z,L_7C1F		;7c19
	ld b,084h		;7c1b
	jr L_7C3E		;7c1d
L_7C1F:
	ld bc,00482h		;7c1f
	ld de,06009h		;7c22
	ld a,005h		;7c25
	call 04abah		;7c27
	ld a,001h		;7c2a
	ld (0e226h),a		;7c2c
L_7C2F:
	ld a,083h		;7c2f
	ld ix,0c24ch		;7c31
	call 088c2h		;7c35
	cp 002h		;7c38
	jr z,L_7BFF		;7c3a
	ld b,004h		;7c3c
L_7C3E:
	ld a,005h		;7c3e
	ld c,000h		;7c40
	ld hl,0c24ch		;7c42
	call 04c77h		;7c45
	or a			;7c48
	jp nz,L_7CFE		;7c49
	ld de,06009h		;7c4c
	ld hl,07c66h		;7c4f
	ld b,004h		;7c52
	ld a,(0e226h)		;7c54
	ld c,a			;7c57
	ld a,005h		;7c58
	call L_7D4D		;7c5a
L_7C5D:
	di			;7c5d
	ld hl,L_7B98		;7c5e
	call 04a98h		;7c61
	ei			;7c64
	ret			;7c65

; ----------------------------------------------------------------------
; DATOS tabla_7C66: Cuatro bytes que p01:7C4F pasa a p00:4ABA (b = 4)
;   0x7c66..0x7c6a  (4 bytes)
DATA_tabla_7C66:
	defb 002h,003h,002h,004h	; 7c66

; ======================================================================
; CODIGO 0x7c6a..0x7d24  (186 bytes)
; ======================================================================


L_7C6A:
	ld a,(0c2b1h)		;7c6a
	or a			;7c6d
	jr nz,$-17		;7c6e
	ld a,(0e227h)		;7c70
	inc a			;7c73
	ld (0e227h),a		;7c74
	cp 096h		;7c77
	jr nz,$-28		;7c79
	xor a			;7c7b
	ld (0e227h),a		;7c7c
	ld hl,0e222h		;7c7f
	ld ix,0e220h		;7c82
	call L_7A55		;7c86
	or a			;7c89
	jr nz,$-45		;7c8a
	ld a,001h		;7c8c
	ld (0c2b1h),a		;7c8e
	ld a,(0e221h)		;7c91
	bit 7,a		;7c94
	jr z,L_7CA2		;7c96
	xor a			;7c98
	ld (0e226h),a		;7c99
	ld c,002h		;7c9c
	ld a,002h		;7c9e
	jr L_7CAB		;7ca0
L_7CA2:
	ld a,001h		;7ca2
	ld (0e226h),a		;7ca4
	ld c,082h		;7ca7
	ld a,003h		;7ca9
L_7CAB:
	ld (0da94h),a		;7cab
	ld a,005h		;7cae
	ld b,004h		;7cb0
	ld de,06009h		;7cb2
	call 04abah		;7cb5
	ld a,(0c22dh)		;7cb8
	ld b,a			;7cbb
	ld a,(0e221h)		;7cbc
	cp b			;7cbf
	jr nc,L_7CC8		;7cc0
	ld a,001h		;7cc2
	ld c,080h		;7cc4
	jr L_7CCB		;7cc6
L_7CC8:
	xor a			;7cc8
	ld c,000h		;7cc9
L_7CCB:
	ld (0e226h),a		;7ccb
	ld a,(0e221h)		;7cce
	ld b,a			;7cd1
	ld d,a			;7cd2
	ld a,(0e220h)		;7cd3
	ld c,a			;7cd6
	add a,010h		;7cd7
	ld e,a			;7cd9
	ld a,032h		;7cda
	ld ix,0c24ch		;7cdc
	ld h,060h		;7ce0
	call 04d36h		;7ce2
	ld a,002h		;7ce5
	ld (0da94h),a		;7ce7
	ld a,001h		;7cea
	ld (0c2b1h),a		;7cec
	jp L_7C5D		;7cef
L_7CF2:
	ld ix,0c258h		;7cf2
	call 05ba1h		;7cf6
	ld a,003h		;7cf9
	call 058a2h		;7cfb
L_7CFE:
	xor a			;7cfe
	ld (0e3e2h),a		;7cff
	ld (0c2b1h),a		;7d02
	ld (0e227h),a		;7d05
	ld a,0d8h		;7d08
	ld (0c24ch),a		;7d0a
	ld (0c250h),a		;7d0d
	ld (0c254h),a		;7d10
	ld (0c258h),a		;7d13
	ld (0c25ch),a		;7d16
	ld a,001h		;7d19
	ld (0da94h),a		;7d1b
	jp L_7C5D		;7d1e
L_7D21:
	call 0447dh		;7d21

; ----------------------------------------------------------------------
; DATOS tabla_7D24: Tabla en linea de 6 saltos (call de p01:7D21): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7d24..0x7d30  (12 bytes)
DATA_tabla_7D24:
	defb 033h,07dh,030h,07dh,034h,07dh,03bh,07dh,03bh,07dh,03bh,07dh	; 7d24  3}0}4};};};}

; ======================================================================
; CODIGO 0x7d30..0x7d41  (17 bytes)
; ======================================================================


L_7D30:
	call 098d2h		;7d30
L_7D33:
	ret			;7d33
L_7D34:
	ld a,(0e227h)		;7d34
	inc a			;7d37
	ld (0e227h),a		;7d38
L_7D3B:
	ld a,005h		;7d3b
	ld (0e227h),a		;7d3d
	ret			;7d40

; ----------------------------------------------------------------------
; DATOS resto_7D41: `push af / ld a,(0C26Dh) / jr 7D51h`: otra entrada como
;   las de p01:7D47 y p01:7D4D, con el contador de animacion de C26D; sin
;   referencia: ningun operando del codigo apunta aqui y el trazado no tiene
;   puntos ciegos, asi que ningun camino llega
;   0x7d41..0x7d47  (6 bytes)
DATA_resto_7D41:
	defb 0f5h,03ah,06dh,0c2h,018h,00ah	; 7d41

; ======================================================================
; CODIGO 0x7d47..0x7d74  (45 bytes)
; ======================================================================


L_7D47:
	push af			;7d47
	ld a,(0c28dh)		;7d48
	jr L_7D51		;7d4b
L_7D4D:
	push af			;7d4d
	ld a,(0c24dh)		;7d4e
L_7D51:
	srl a		;7d51
	srl a		;7d53
	and 003h		;7d55
	push de			;7d57
	ld e,a			;7d58
	ld d,000h		;7d59
	add hl,de			;7d5b
	pop de			;7d5c
	ld a,(hl)			;7d5d
	rrc c		;7d5e
	or c			;7d60
	ld c,a			;7d61
	pop af			;7d62
	call 04abah		;7d63
	ret			;7d66
L_7D67:
	ld a,(0e19fh)		;7d67
	or a			;7d6a
	jp nz,L_7E8D		;7d6b
	ld a,(0da96h)		;7d6e
	call 0447dh		;7d71

; ----------------------------------------------------------------------
; DATOS tabla_7D74: Tabla en linea de 4 saltos (call de p01:7D71): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7d74..0x7d7c  (8 bytes)
DATA_tabla_7D74:
	defb 0d5h,07eh,07ch,07dh,00ch,07eh,03dh,07eh	; 7d74  .~|}.~=~

; ======================================================================
; CODIGO 0x7d7c..0x7e93  (279 bytes)
; ======================================================================


L_7D7C:
	call 0418eh		;7d7c
	and 01fh		;7d7f
	cp 00fh		;7d81
	jp nz,L_7ECD		;7d83
	ld a,(0c2b6h)		;7d86
	or a			;7d89
	jp nz,L_7ECD		;7d8a
	ld a,(0dab1h)		;7d8d
	cp 003h		;7d90
	jp nz,L_7DC6		;7d92
	ld a,(0e238h)		;7d95
	ld b,a			;7d98
	ld de,00080h		;7d99
	ld hl,00000h		;7d9c
L_7D9F:
	add hl,de			;7d9f
	djnz L_7D9F		;7da0
	ld a,(0e239h)		;7da2
	srl a		;7da5
	ld e,a			;7da7
	ld d,000h		;7da8
	add hl,de			;7daa
	ld (0e23dh),hl		;7dab
	push hl			;7dae
	ld a,008h		;7daf
	call 045dah		;7db1
	call 04fcdh		;7db4
	pop hl			;7db7
	call L_7EDA		;7db8
	call L_7ED6		;7dbb
	call L_7ED6		;7dbe
	ld a,020h		;7dc1
	call 045beh		;7dc3
L_7DC6:
	ld a,(0e238h)		;7dc6
	ld c,a			;7dc9
	ld a,(0e239h)		;7dca
	ld b,a			;7dcd
	ld a,002h		;7dce
	push bc			;7dd0
	pop de			;7dd1
	ld h,0d0h		;7dd2
	ld ix,0c294h		;7dd4
	call 04d36h		;7dd8
	ld a,002h		;7ddb
	ld bc,00500h		;7ddd
	ld de,0d01bh		;7de0
	call 04abah		;7de3
	ld a,(0c22dh)		;7de6
	ld b,a			;7de9
	ld a,(0c295h)		;7dea
	cp b			;7ded
	jr nc,L_7DF3		;7dee
	xor a			;7df0
	jr L_7DF5		;7df1
L_7DF3:
	ld a,080h		;7df3
L_7DF5:
	ld (0e23bh),a		;7df5
	xor a			;7df8
	ld (0e23ch),a		;7df9
	ld (0e23ah),a		;7dfc
	ld a,001h		;7dff
	ld (0c2b6h),a		;7e01
	ld a,002h		;7e04
	ld (0da96h),a		;7e06
	jp L_7ECD		;7e09
L_7E0C:
	ld a,(0dab1h)		;7e0c
	cp 003h		;7e0f
	jp nz,L_7E35		;7e11
	ld a,(0e23fh)		;7e14
	inc a			;7e17
	and 005h		;7e18
	ld (0e23fh),a		;7e1a
	or a			;7e1d
	jp nz,L_7ECD		;7e1e
	ld a,008h		;7e21
	call 045dah		;7e23
	call 04fcdh		;7e26
	ld hl,(0e23dh)		;7e29
	call L_7EE7		;7e2c
	call L_7EE3		;7e2f
	call L_7EE3		;7e32
L_7E35:
	ld a,003h		;7e35
	ld (0da96h),a		;7e37
	jp L_7ECD		;7e3a
L_7E3D:
	ld a,(0e23fh)		;7e3d
	inc a			;7e40
	ld (0e23fh),a		;7e41
	cp 002h		;7e44
	jp nz,L_7E8D		;7e46
	xor a			;7e49
	ld (0e23fh),a		;7e4a
	ld a,(0e23ah)		;7e4d
	inc a			;7e50
	and 001h		;7e51
	ld (0e23ah),a		;7e53
	ld c,a			;7e56
	ld b,005h		;7e57
	ld de,0d01bh		;7e59
	ld a,002h		;7e5c
	call 04abah		;7e5e
	ld hl,0ec48h		;7e61
	ld a,(0e23ch)		;7e64
	inc a			;7e67
	and 00fh		;7e68
	ld (0e23ch),a		;7e6a
	add a,a			;7e6d
	ld e,a			;7e6e
	ld d,000h		;7e6f
	add hl,de			;7e71
	ld b,(hl)			;7e72
	ld a,(0e23bh)		;7e73
	add a,b			;7e76
	ld b,a			;7e77
	inc hl			;7e78
	ld c,(hl)			;7e79
	call 0418eh		;7e7a
	and 007h		;7e7d
	add a,c			;7e7f
	ld c,a			;7e80
	ld a,002h		;7e81
	ld hl,0c294h		;7e83
	call 04c77h		;7e86
	or a			;7e89
	jp nz,L_7EB0		;7e8a
L_7E8D:
	ld a,(0e3e7h)		;7e8d
	call 0447dh		;7e90

; ----------------------------------------------------------------------
; DATOS tabla_7E93: Tabla en linea de 6 saltos (call de p01:7E90): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7e93..0x7e9f  (12 bytes)
DATA_tabla_7E93:
	defb 0cdh,07eh,09fh,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh,0a4h,07eh	; 7e93  .~.~.~.~.~.~

; ======================================================================
; CODIGO 0x7e9f..0x7eff  (96 bytes)
; ======================================================================


L_7E9F:
	call 098d2h		;7e9f
	jr L_7ECD		;7ea2
L_7EA4:
	ld ix,0c294h		;7ea4
	call 05ba1h		;7ea8
	ld a,002h		;7eab
	call 058a2h		;7ead
L_7EB0:
	xor a			;7eb0
	ld (0c2b6h),a		;7eb1
	ld (0e3e7h),a		;7eb4
	ld (0e23ch),a		;7eb7
	ld (0e23ah),a		;7eba
	ld (0e23fh),a		;7ebd
	ld a,0d8h		;7ec0
	ld (0c294h),a		;7ec2
	ld (0c298h),a		;7ec5
	ld a,001h		;7ec8
	ld (0da96h),a		;7eca
L_7ECD:
	di			;7ecd
	ld hl,07d67h		;7ece
	call 04a98h		;7ed1
	ei			;7ed4
L_7ED5:
	ret			;7ed5
L_7ED6:
	ld de,003f8h		;7ed6
	add hl,de			;7ed9
L_7EDA:
	xor a			;7eda
	call 04559h		;7edb
	xor a			;7ede
	call 04559h		;7edf
	ret			;7ee2
L_7EE3:
	ld de,003f8h		;7ee3
	add hl,de			;7ee6
L_7EE7:
	ld a,034h		;7ee7
	call 04559h		;7ee9
	ld a,034h		;7eec
	call 04559h		;7eee
	ret			;7ef1
L_7EF2:
	ld a,(0e19fh)		;7ef2
	or a			;7ef5
	jp nz,L_7FB6		;7ef6
	ld a,(0daa1h)		;7ef9
	call 0447dh		;7efc

; ----------------------------------------------------------------------
; DATOS tabla_7EFF: Tabla en linea de 3 saltos (call de p01:7EFC): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7eff..0x7f05  (6 bytes)
DATA_tabla_7EFF:
	defb 0ffh,07fh,005h,07fh,063h,07fh	; 7eff

; ======================================================================
; CODIGO 0x7f05..0x7fbc  (183 bytes)
; ======================================================================


L_7F05:
	ld a,(0e1cdh)		;7f05
	or a			;7f08
	jp z,L_7FF7		;7f09
	call 0418eh		;7f0c
	and 01fh		;7f0f
	cp 011h		;7f11
	jp nz,L_7FF7		;7f13
	ld a,(0c2b8h)		;7f16
	or a			;7f19
	jp nz,L_7FF7		;7f1a
	ld a,(0e240h)		;7f1d
	ld c,a			;7f20
	ld a,(0e241h)		;7f21
	ld b,a			;7f24
	ld a,002h		;7f25
	push bc			;7f27
	pop de			;7f28
	ld h,0d8h		;7f29
	ld ix,0c2a4h		;7f2b
	call 04d36h		;7f2f
	ld a,002h		;7f32
	ld bc,00500h		;7f34
	ld de,0d81fh		;7f37
	call 04abah		;7f3a
	ld a,(0c22dh)		;7f3d
	ld b,a			;7f40
	ld a,(0c2a5h)		;7f41
	cp b			;7f44
	jr nc,L_7F4A		;7f45
	xor a			;7f47
	jr L_7F4C		;7f48
L_7F4A:
	ld a,080h		;7f4a
L_7F4C:
	ld (0e243h),a		;7f4c
	xor a			;7f4f
	ld (0e244h),a		;7f50
	ld (0e242h),a		;7f53
	ld a,001h		;7f56
	ld (0c2b8h),a		;7f58
	ld a,002h		;7f5b
	ld (0daa1h),a		;7f5d
	jp L_7FF7		;7f60
L_7F63:
	ld a,(0e247h)		;7f63
	inc a			;7f66
	ld (0e247h),a		;7f67
	cp 001h		;7f6a
	jp nz,L_7FB6		;7f6c
	xor a			;7f6f
	ld (0e247h),a		;7f70
	ld a,(0e242h)		;7f73
	inc a			;7f76
	and 001h		;7f77
	ld (0e242h),a		;7f79
	ld c,a			;7f7c
	ld b,005h		;7f7d
	ld de,0d81fh		;7f7f
	ld a,002h		;7f82
	call 04abah		;7f84
	ld hl,0ec48h		;7f87
	ld a,(0e244h)		;7f8a
	inc a			;7f8d
	and 00fh		;7f8e
	ld (0e244h),a		;7f90
	add a,a			;7f93
	ld e,a			;7f94
	ld d,000h		;7f95
	add hl,de			;7f97
	ld b,(hl)			;7f98
	ld a,(0e243h)		;7f99
	add a,b			;7f9c
	ld b,a			;7f9d
	inc hl			;7f9e
	ld c,(hl)			;7f9f
	call 0418eh		;7fa0
	and 007h		;7fa3
	add a,c			;7fa5
	ld c,a			;7fa6
	ld a,002h		;7fa7
	ld hl,0c2a4h		;7fa9
	call 04c77h		;7fac
	or a			;7faf
	jp z,L_7FB6		;7fb0
	jp L_7FDA		;7fb3
L_7FB6:
	ld a,(0e3e9h)		;7fb6
	call 0447dh		;7fb9

; ----------------------------------------------------------------------
; DATOS tabla_7FBC: Tabla en linea de 6 saltos (call de p01:7FB9): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x7fbc..0x7fc8  (12 bytes)
DATA_tabla_7FBC:
	defb 0f7h,07fh,0c8h,07fh,0ceh,07fh,0ceh,07fh,0ceh,07fh,0ceh,07fh	; 7fbc  ............

; ======================================================================
; CODIGO 0x7fc8..0x8000  (56 bytes)
; ======================================================================


L_7FC8:
	call 098d2h		;7fc8
	jp L_7FF7		;7fcb
L_7FCE:
	ld ix,0c2a4h		;7fce
	call 05ba1h		;7fd2
	ld a,002h		;7fd5
	call 058a2h		;7fd7
L_7FDA:
	xor a			;7fda
	ld (0c2b8h),a		;7fdb
	ld (0e3e9h),a		;7fde
	ld (0e244h),a		;7fe1
	ld (0e242h),a		;7fe4
	ld (0e247h),a		;7fe7
	ld a,0d8h		;7fea
	ld (0c2a4h),a		;7fec
	ld (0c2a8h),a		;7fef
	ld a,001h		;7ff2
	ld (0daa1h),a		;7ff4
L_7FF7:
	di			;7ff7
	ld hl,07ef2h		;7ff8
	call 04a98h		;7ffb
	ei			;7ffe
L_7FFF:
	ret			;7fff
