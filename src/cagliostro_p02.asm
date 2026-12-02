; ==========================================================================
; LUPIN III - CAGLIOSTRO NO SHIRO - Toho (1987) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 02 (en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8014  (20 bytes)
; ======================================================================


L_8000:
	ld a,(0daa6h)		;8000
	or a			;8003
	jr z,$+22		;8004
	di			;8006
	ld hl,L_8000		;8007
	call 04a98h		;800a
	ei			;800d
	ld a,(0daa6h)		;800e
	call 0447dh		;8011

; ----------------------------------------------------------------------
; DATOS tabla_8014: Tabla en linea de 3 saltos (call de p02:8011): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8014..0x801a  (6 bytes)
DATA_tabla_8014:
	defb 01ah,080h,027h,080h,077h,080h	; 8014

; ======================================================================
; CODIGO 0x801a..0x807d  (99 bytes)
; ======================================================================


L_801A:
	xor a			;801a
	ld (0c2b1h),a		;801b
	ld hl,0c24ch		;801e
	ld b,006h		;8021
	call 07a7ch		;8023
	ret			;8026
L_8027:
	call 0418eh		;8027
	and 00fh		;802a
	cp 004h		;802c
	ret nz			;802e
	ld a,(0c2b1h)		;802f
	or a			;8032
	ret nz			;8033
	ld a,(0e1b0h)		;8034
	or a			;8037
	ret nz			;8038
	ld a,(0e1c0h)		;8039
	or a			;803c
	ret nz			;803d
	ld a,(0c22dh)		;803e
	cp 040h		;8041
	ret c			;8043
	and 07fh		;8044
	cp 030h		;8046
	ret nc			;8048
	ld de,(0e250h)		;8049
	ld (0e24ah),de		;804d
	xor a			;8051
	ld (0e248h),a		;8052
	ld (0e24fh),a		;8055
	ld (0e3e2h),a		;8058
	ld iy,0e248h		;805b
	ld ix,0c24ch		;805f
	ld bc,00e00h		;8063
	ld de,08009h		;8066
	call 048ech		;8069
	ld a,002h		;806c
	ld (0daa6h),a		;806e
	ld a,001h		;8071
	ld (0c2b1h),a		;8073
	ret			;8076
L_8077:
	ld a,(0e3e2h)		;8077
	call 0447dh		;807a

; ----------------------------------------------------------------------
; DATOS tabla_807D: Tabla en linea de 6 saltos (call de p02:807A): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x807d..0x8089  (12 bytes)
DATA_tabla_807D:
	defb 089h,080h,0b8h,080h,00ah,081h,006h,081h,006h,081h,089h,080h	; 807d  ............

; ======================================================================
; CODIGO 0x8089..0x82e5  (604 bytes)
; ======================================================================


L_8089:
	ld a,005h		;8089
	ld bc,08600h		;808b
	ld hl,0c24ch		;808e
	call 04c77h		;8091
	or a			;8094
	jr z,L_809C		;8095
L_8097:
	xor a			;8097
	ld (0daa6h),a		;8098
	ret			;809b
L_809C:
	ld a,(0c24dh)		;809c
	cp 00ah		;809f
	jr c,L_8097		;80a1
	ld a,(0e24ch)		;80a3
	inc a			;80a6
	and 001h		;80a7
	ld (0e24ch),a		;80a9
	ld c,a			;80ac
	ld b,00eh		;80ad
	ld a,005h		;80af
	ld de,08009h		;80b1
	call 04abah		;80b4
	ret			;80b7
L_80B8:
	ld a,(0e24fh)		;80b8
	or a			;80bb
	jr nz,L_8089		;80bc
	ld c,01eh		;80be
	ld b,000h		;80c0
	ld hl,(0e16dh)		;80c2
	xor a			;80c5
	sbc hl,bc		;80c6
	jr nc,L_80DB		;80c8
	ld a,(0e18bh)		;80ca
	cp 001h		;80cd
	jr c,L_8100		;80cf
	ld a,01fh		;80d1
	call 045beh		;80d3
	call 05a59h		;80d6
	jr L_8100		;80d9
L_80DB:
	ld a,01dh		;80db
	call 045beh		;80dd
	ld (0e16dh),hl		;80e0
	call 05976h		;80e3
	ld hl,(0c258h)		;80e6
	ld (0e24ah),hl		;80e9
	ld ix,0e24ah		;80ec
	call 0418eh		;80f0
	and 003h		;80f3
	or a			;80f5
	jr z,L_80FD		;80f6
	call 0418eh		;80f8
	and 007h		;80fb
L_80FD:
	call 05b72h		;80fd
L_8100:
	ld a,001h		;8100
	ld (0e24fh),a		;8102
	ret			;8105
L_8106:
	xor a			;8106
	ld (0daa6h),a		;8107
L_810A:
	call L_98CF		;810a
	ret			;810d
L_810E:
	ld a,(0da98h)		;810e
	cp 001h		;8111
	jp z,L_8178		;8113
	ld ix,0c24ch		;8116
	ld iy,0e1efh		;811a
	ld de,02009h		;811e
	ld a,(0e3e2h)		;8121
	ld (0e1f6h),a		;8124
	ld bc,00606h		;8127
	ld a,004h		;812a
	call 079b2h		;812c
	call 0418eh		;812f
	and 003h		;8132
	call z,L_81CA		;8134
	ld a,(0e1f5h)		;8137
	cp 0eeh		;813a
	jr z,L_814E		;813c
	cp 004h		;813e
	jr c,L_8169		;8140
	ld ix,0c258h		;8142
	call 05ba1h		;8146
	ld a,003h		;8149
	call 058a2h		;814b
L_814E:
	xor a			;814e
	ld (0c2b1h),a		;814f
	ld (0e3e2h),a		;8152
	ld (0e1f5h),a		;8155
	ld (0e1efh),a		;8158
	inc a			;815b
	ld (0da98h),a		;815c
	ld hl,0c24ch		;815f
	ld b,006h		;8162
	call 07a7ch		;8164
	jr L_816F		;8167
L_8169:
	ld hl,0e1efh		;8169
	call 07b6bh		;816c
L_816F:
	di			;816f
	ld hl,L_810E		;8170
	call 04a98h		;8173
	ei			;8176
	ret			;8177
L_8178:
	ld a,(0c2b1h)		;8178
	or a			;817b
	jr nz,L_816F		;817c
	ld a,(0e1efh)		;817e
	inc a			;8181
	ld (0e1efh),a		;8182
	cp 003h		;8185
	jr c,L_816F		;8187
	ld hl,0e1f7h		;8189
	ld ix,0e1f1h		;818c
	call 07a55h		;8190
	or a			;8193
	jr nz,L_816F		;8194
	ld a,(0e1f2h)		;8196
	bit 7,a		;8199
	jr z,L_81A0		;819b
	xor a			;819d
	jr L_81A2		;819e
L_81A0:
	ld a,080h		;81a0
L_81A2:
	ld (0e1efh),a		;81a2
	ld c,a			;81a5
	ld iy,0e1efh		;81a6
	ld ix,0c24ch		;81aa
	ld b,006h		;81ae
	ld de,02009h		;81b0
	call 048fdh		;81b3
	xor a			;81b6
	ld (0e1f1h),a		;81b7
	ld (0e1f2h),a		;81ba
	ld (0e1f4h),a		;81bd
	inc a			;81c0
	ld (0c2b1h),a		;81c1
	inc a			;81c4
	ld (0da98h),a		;81c5
	jr L_816F		;81c8
L_81CA:
	ld a,(0c2b2h)		;81ca
	or a			;81cd
	jp nz,L_823F		;81ce
	call L_822E		;81d1
	ld hl,0c264h		;81d4
	ld a,001h		;81d7
	ld (0c2b2h),a		;81d9
	call L_82B3		;81dc
	ld (0e1fbh),a		;81df
	xor a			;81e2
	ld (0e1fch),a		;81e3
	ld h,038h		;81e6
	ld ix,0c264h		;81e8
	call L_82A5		;81ec
L_81EF:
	ld a,(0e3e3h)		;81ef
	cp 001h		;81f2
	jr z,L_821B		;81f4
	cp 005h		;81f6
	jr z,L_821E		;81f8
	ld a,(0e1fch)		;81fa
	ld b,a			;81fd
	inc a			;81fe
	ld (0e1fch),a		;81ff
	xor a			;8202
	ld (0e201h),a		;8203
	ld a,(0e1fdh)		;8206
	ld hl,0c264h		;8209
	call L_82C8		;820c
	or a			;820f
	jr nz,L_821E		;8210
	di			;8212
	ld hl,L_81EF		;8213
	call 04a98h		;8216
	ei			;8219
	ret			;821a
L_821B:
	call L_98D2		;821b
L_821E:
	xor a			;821e
	ld (0c2b2h),a		;821f
	ld (0e3e3h),a		;8222
	ld a,0d8h		;8225
	ld (0c264h),a		;8227
	ld (0c268h),a		;822a
	ret			;822d
L_822E:
	ld a,(0e1efh)		;822e
	add a,003h		;8231
	ld c,a			;8233
	ld b,006h		;8234
	ld a,006h		;8236
	ld de,02009h		;8238
	call 04abah		;823b
	ret			;823e
L_823F:
	ld a,(0c2b8h)		;823f
	or a			;8242
	ret nz			;8243
	ld de,02009h		;8244
	call L_822E		;8247
	ld hl,0c2a4h		;824a
	ld a,001h		;824d
	ld (0c2b8h),a		;824f
	call L_82B3		;8252
	ld (0e1fdh),a		;8255
	xor a			;8258
	ld (0e1feh),a		;8259
	ld h,0a0h		;825c
	ld ix,0c2a4h		;825e
	call L_82A5		;8262
L_8265:
	ld a,(0e3e9h)		;8265
	cp 001h		;8268
	jr z,L_8292		;826a
	cp 005h		;826c
	jr z,L_8295		;826e
	ld a,(0e1feh)		;8270
	ld b,a			;8273
	inc a			;8274
	ld (0e1feh),a		;8275
	ld a,001h		;8278
	ld (0e201h),a		;827a
	ld a,(0e1fdh)		;827d
	ld hl,0c2a4h		;8280
	call L_82C8		;8283
	or a			;8286
	jr nz,L_8295		;8287
	di			;8289
	ld hl,L_8265		;828a
	call 04a98h		;828d
	ei			;8290
	ret			;8291
L_8292:
	call L_98D2		;8292
L_8295:
	xor a			;8295
	ld (0c2b8h),a		;8296
	ld (0e3e9h),a		;8299
	ld a,0d8h		;829c
	ld (0c2a4h),a		;829e
	ld (0c2a8h),a		;82a1
	ret			;82a4
L_82A5:
	ld a,(0c24ch)		;82a5
	ld c,a			;82a8
	ld a,(0c24dh)		;82a9
	ld b,a			;82ac
	ld a,020h		;82ad
	call 04d36h		;82af
	ret			;82b2
L_82B3:
	call 0418eh		;82b3
	and 003h		;82b6
	or a			;82b8
	ret z			;82b9
	ld b,a			;82ba
	ld a,(0e1efh)		;82bb
	bit 7,a		;82be
	jr nz,L_82C6		;82c0
	ld a,b			;82c2
	add a,003h		;82c3
	ret			;82c5
L_82C6:
	ld b,a			;82c6
	ret			;82c7
L_82C8:
	ld c,a			;82c8
	ld a,(hl)			;82c9
	bit 7,a		;82ca
	jr z,L_82D4		;82cc
	and 07fh		;82ce
	cp 060h		;82d0
	jr nc,$+27		;82d2
L_82D4:
	inc hl			;82d4
	ld a,(hl)			;82d5
	dec hl			;82d6
	cp 003h		;82d7
	jr c,$+20		;82d9
	cp 0f8h		;82db
	jr nc,$+16		;82dd
	ld a,c			;82df
	and 003h		;82e0
	call 0447dh		;82e2

; ----------------------------------------------------------------------
; DATOS tabla_82E5: Tabla en linea de 4 saltos (call de p02:82E2): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x82e5..0x82ed  (8 bytes)
DATA_tabla_82E5:
	defb 0f0h,082h,010h,083h,02ah,083h,045h,083h	; 82e5  ....*.E.

; ======================================================================
; CODIGO 0x82ed..0x8300  (19 bytes)
; ======================================================================


L_82ED:
	ld a,0ffh		;82ed
	ret			;82ef
L_82F0:
	ld a,b			;82f0
	srl a		;82f1
	cp 00ah		;82f3
	jp nc,L_8365		;82f5
	cp 008h		;82f8
	jp nc,L_8368		;82fa
L_82FD:
	call 0447dh		;82fd

; ----------------------------------------------------------------------
; DATOS tabla_8300: Tabla en linea de 8 saltos (call de p02:82FD): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8300..0x8310  (16 bytes)
DATA_tabla_8300:
	defb 05eh,083h,05fh,083h,060h,083h,061h,083h,070h,083h,06eh,083h,06ch,083h,06ah,083h	; 8300  ^._.`.a.p.n.l.j.

; ======================================================================
; CODIGO 0x8310..0x84da  (458 bytes)
; ======================================================================


L_8310:
	inc hl			;8310
	cp 001h		;8311
	jr nz,L_8318		;8313
	inc (hl)			;8315
	jr L_8319		;8316
L_8318:
	dec (hl)			;8318
L_8319:
	dec hl			;8319
	ld a,b			;831a
	srl a		;831b
	cp 00ah		;831d
	jp nc,L_8365		;831f
	cp 007h		;8322
	jp nc,L_8368		;8324
	inc a			;8327
	jr $-43		;8328
L_832A:
	inc hl			;832a
	cp 002h		;832b
	jr nz,L_8332		;832d
	inc (hl)			;832f
	jr L_8333		;8330
L_8332:
	dec (hl)			;8332
L_8333:
	dec hl			;8333
	ld a,b			;8334
	srl a		;8335
	cp 009h		;8337
	jp nc,L_8365		;8339
	cp 006h		;833c
	jp nc,L_8368		;833e
	inc a			;8341
	inc a			;8342
	jr $-70		;8343
L_8345:
	inc hl			;8345
	cp 003h		;8346
	jr nz,L_834D		;8348
	inc (hl)			;834a
	jr L_834E		;834b
L_834D:
	dec (hl)			;834d
L_834E:
	dec hl			;834e
	ld a,b			;834f
	srl a		;8350
	cp 00ah		;8352
	jr nc,L_8365		;8354
	cp 006h		;8356
	jr nc,L_8368		;8358
	inc a			;835a
	inc a			;835b
	jr $-95		;835c
L_835E:
	dec (hl)			;835e
L_835F:
	dec (hl)			;835f
L_8360:
	dec (hl)			;8360
L_8361:
	dec (hl)			;8361
	dec (hl)			;8362
	jr L_8370		;8363
L_8365:
	inc (hl)			;8365
	inc (hl)			;8366
	inc (hl)			;8367
L_8368:
	inc (hl)			;8368
	inc (hl)			;8369
L_836A:
	inc (hl)			;836a
	inc (hl)			;836b
L_836C:
	inc (hl)			;836c
	inc (hl)			;836d
L_836E:
	inc (hl)			;836e
	inc (hl)			;836f
L_8370:
	ld a,(0e201h)		;8370
	or a			;8373
	jr nz,L_8383		;8374
	ld ix,0c264h		;8376
	ld iy,0e1ffh		;837a
	ld de,0380fh		;837e
	jr L_838E		;8381
L_8383:
	ld ix,0c2a4h		;8383
	ld iy,0e200h		;8387
	ld de,0a01fh		;838b
L_838E:
	ld a,(ix+000h)		;838e
	ld (ix+004h),a		;8391
	ld a,(ix+001h)		;8394
	ld (ix+005h),a		;8397
	ld a,(iy+000h)		;839a
	inc a			;839d
	and 001h		;839e
	ld (iy+000h),a		;83a0
	add a,005h		;83a3
	ld c,a			;83a5
	ld b,006h		;83a6
	ld a,006h		;83a8
	call 04abah		;83aa
	xor a			;83ad
	ret			;83ae
L_83AF:
	ld a,(0da99h)		;83af
	cp 001h		;83b2
	jp z,L_8471		;83b4
	ld a,(0e3e6h)		;83b7
	call L_84D7		;83ba
	ld a,(0e231h)		;83bd
	or a			;83c0
	jp nz,L_84AD		;83c1
	ld a,(0e230h)		;83c4
	or a			;83c7
	jr nz,L_840D		;83c8
	jr L_83E7		;83ca
L_83CC:
	ld a,(0e19fh)		;83cc
	or a			;83cf
	jp nz,L_845E		;83d0
	ld a,(0e233h)		;83d3
	add a,001h		;83d6
	ld c,a			;83d8
	ld b,007h		;83d9
	ld de,0d019h		;83db
	ld a,002h		;83de
	call 04abah		;83e0
	xor a			;83e3
	ld (0e230h),a		;83e4
L_83E7:
	ld a,003h		;83e7
	ld ix,0c28ch		;83e9
	call L_88C2		;83ed
	cp 002h		;83f0
	jr z,L_83F8		;83f2
	ld b,084h		;83f4
	jr L_841C		;83f6
L_83F8:
	ld a,(0e233h)		;83f8
	add a,081h		;83fb
	ld c,a			;83fd
	ld b,007h		;83fe
	ld de,0d019h		;8400
	ld a,002h		;8403
	call 04abah		;8405
	ld a,001h		;8408
	ld (0e230h),a		;840a
L_840D:
	ld a,083h		;840d
	ld ix,0c28ch		;840f
	call L_88C2		;8413
	cp 002h		;8416
	jr z,L_83CC		;8418
	ld b,004h		;841a
L_841C:
	ld a,(0e233h)		;841c
	inc a			;841f
	and 001h		;8420
	ld (0e233h),a		;8422
	call 0418eh		;8425
	and 001h		;8428
	add a,a			;842a
	add a,a			;842b
	or b			;842c
	ld b,a			;842d
	ld a,002h		;842e
	ld c,000h		;8430
	ld hl,0c28ch		;8432
	call 04c77h		;8435
	ld a,(0c28dh)		;8438
	bit 7,a		;843b
	jr nz,L_8446		;843d
	cp 008h		;843f
	call c,L_8467		;8441
	jr L_844D		;8444
L_8446:
	and 07fh		;8446
	cp 068h		;8448
	call nc,L_8467		;844a
L_844D:
	ld de,0d019h		;844d
	ld hl,049a1h		;8450
	ld b,007h		;8453
	ld a,(0e230h)		;8455
	ld c,a			;8458
	ld a,002h		;8459
	call 07d47h		;845b
L_845E:
	di			;845e
	ld hl,L_83AF		;845f
	call 04a98h		;8462
	ei			;8465
	ret			;8466
L_8467:
	ld a,(0e230h)		;8467
	inc a			;846a
	and 001h		;846b
	ld (0e230h),a		;846d
	ret			;8470
L_8471:
	ld a,(0c2b5h)		;8471
	or a			;8474
	jp nz,L_845E		;8475
	ld a,001h		;8478
	ld (0c2b5h),a		;847a
	ld a,(0e22fh)		;847d
	ld b,a			;8480
	ld a,(0e22eh)		;8481
	ld c,a			;8484
	ld de,00000h		;8485
	ld a,020h		;8488
	ld ix,0c28ch		;848a
	ld h,0d0h		;848e
	call 04d36h		;8490
	ld a,002h		;8493
	ld bc,00701h		;8495
	ld de,0d019h		;8498
	call 04abah		;849b
	ld a,002h		;849e
	ld (0da99h),a		;84a0
	xor a			;84a3
	ld (0e232h),a		;84a4
	ld (0e233h),a		;84a7
	jp L_845E		;84aa
L_84AD:
	ld a,002h		;84ad
	call 058a2h		;84af
	xor a			;84b2
	ld (0e3e6h),a		;84b3
	ld (0c2b5h),a		;84b6
	ld (0e231h),a		;84b9
	ld (0e232h),a		;84bc
	ld a,0d8h		;84bf
	ld (0c28ch),a		;84c1
	ld (0c290h),a		;84c4
	ld a,001h		;84c7
	ld (0da99h),a		;84c9
	ld de,(0e234h)		;84cc
	ld (0e22eh),de		;84d0
	jp L_845E		;84d4
L_84D7:
	call 0447dh		;84d7

; ----------------------------------------------------------------------
; DATOS tabla_84DA: Tabla en linea de 6 saltos (call de p02:84D7): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x84da..0x84e6  (12 bytes)
DATA_tabla_84DA:
	defb 0e9h,084h,0e6h,084h,0e9h,084h,0e9h,084h,0e9h,084h,0eah,084h	; 84da  ............

; ======================================================================
; CODIGO 0x84e6..0x853c  (86 bytes)
; ======================================================================


L_84E6:
	call L_98D2		;84e6
L_84E9:
	ret			;84e9
L_84EA:
	ld a,001h		;84ea
	ld (0e231h),a		;84ec
	ret			;84ef
L_84F0:
	ld a,(0da9ch)		;84f0
	or a			;84f3
	ret z			;84f4
	cp 001h		;84f5
	jp z,L_8566		;84f7
	cp 003h		;84fa
	jr z,L_850F		;84fc
	ld a,003h		;84fe
	ld ix,0c264h		;8500
	call L_88C2		;8504
	cp 002h		;8507
	jr z,$+63		;8509
	ld b,08ah		;850b
	jr L_851E		;850d
L_850F:
	ld a,083h		;850f
	ld ix,0c264h		;8511
	call L_88C2		;8515
	cp 002h		;8518
	jr z,$+46		;851a
	ld b,00ah		;851c
L_851E:
	ld a,002h		;851e
	ld c,000h		;8520
	ld hl,0c264h		;8522
	call 04c77h		;8525
	or a			;8528
	jr nz,$+31		;8529
	ld a,(0c265h)		;852b
	cp 002h		;852e
	jr c,$+24		;8530
	cp 0ech		;8532
	jr nc,$+20		;8534
	ld a,(0e3e3h)		;8536
	call 0447dh		;8539

; ----------------------------------------------------------------------
; DATOS tabla_853C: Tabla en linea de 6 saltos (call de p02:8539): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x853c..0x8548  (12 bytes)
DATA_tabla_853C:
	defb 058h,085h,061h,085h,048h,085h,048h,085h,048h,085h,048h,085h	; 853c  X.a.H.H.H.H.

; ======================================================================
; CODIGO 0x8548..0x869c  (340 bytes)
; ======================================================================


L_8548:
	xor a			;8548
	ld (0da9ch),a		;8549
	ld (0c2b2h),a		;854c
	ld a,0d8h		;854f
	ld (0c264h),a		;8551
	ld (0c268h),a		;8554
	ret			;8557
L_8558:
	di			;8558
	ld hl,084f0h		;8559
	call 04a98h		;855c
	ei			;855f
	ret			;8560
L_8561:
	call L_98D2		;8561
	jr L_8548		;8564
L_8566:
	ld a,001h		;8566
	ld (0c2b2h),a		;8568
	ld a,(0daa2h)		;856b
	or a			;856e
	jr nz,L_8576		;856f
	ld a,(0c24dh)		;8571
	jr L_8579		;8574
L_8576:
	ld a,(0c26dh)		;8576
L_8579:
	ld b,a			;8579
	ld a,(0c22dh)		;857a
	cp b			;857d
	jr c,L_8586		;857e
	ld c,083h		;8580
	ld a,003h		;8582
	jr L_858A		;8584
L_8586:
	ld c,003h		;8586
	ld a,002h		;8588
L_858A:
	ld (0da9ch),a		;858a
	ld a,004h		;858d
	ld b,008h		;858f
	ld de,0380fh		;8591
	call 04abah		;8594
	ld hl,0c24ch		;8597
	ld a,(0daa2h)		;859a
	or a			;859d
	jr z,L_85A3		;859e
	ld hl,0c27ch		;85a0
L_85A3:
	ld a,(hl)			;85a3
	add a,008h		;85a4
	ld (0c264h),a		;85a6
	ld (0c268h),a		;85a9
	inc hl			;85ac
	ld a,(hl)			;85ad
	ld (0c265h),a		;85ae
	ld (0c269h),a		;85b1
	ld a,038h		;85b4
	ld (0c266h),a		;85b6
	ld a,03ch		;85b9
	ld (0c26ah),a		;85bb
	ld a,(0daa2h)		;85be
	or a			;85c1
	jr z,L_85C9		;85c2
	ld a,0efh		;85c4
	ld (0c268h),a		;85c6
L_85C9:
	jr L_8558		;85c9
L_85CB:
	ld a,(0e1abh)		;85cb
	ld (0e1b8h),a		;85ce
	ld a,(0c22ch)		;85d1
	sub 004h		;85d4
	ld (0c248h),a		;85d6
	ld a,(0c22dh)		;85d9
	ld (0c249h),a		;85dc
	ld a,014h		;85df
	ld (0c24ah),a		;85e1
	ld b,000h		;85e4
	ld a,(0e1b8h)		;85e6
	add a,014h		;85e9
	ld c,a			;85eb
	ld a,004h		;85ec
	ld de,01408h		;85ee
	call 04abah		;85f1
	ld a,001h		;85f4
	ld (0da9fh),a		;85f6
	ld (0e1b7h),a		;85f9
	xor a			;85fc
	ld (0e1b9h),a		;85fd
L_8600:
	ld a,(0c249h)		;8600
	bit 7,a		;8603
	jr z,L_860F		;8605
	and 07fh		;8607
	cp 067h		;8609
	jr nc,L_864D		;860b
	jr L_8613		;860d
L_860F:
	cp 006h		;860f
	jr c,L_864D		;8611
L_8613:
	ld a,(0e1b8h)		;8613
	add a,090h		;8616
	ld b,a			;8618
	ld c,000h		;8619
	ld a,001h		;861b
	ld hl,0c248h		;861d
	call 04c77h		;8620
	or a			;8623
	jr nz,L_864D		;8624
	ld a,(0dab1h)		;8626
	cp 002h		;8629
	jr z,L_863E		;862b
	cp 006h		;862d
	jr z,L_863E		;862f
	ld ix,0c248h		;8631
	ld a,(0e1b8h)		;8635
	call 04623h		;8638
	or a			;863b
	jr nz,L_864D		;863c
L_863E:
	ld a,(0e1b9h)		;863e
	or a			;8641
	jr nz,L_864D		;8642
	di			;8644
	ld hl,L_8600		;8645
	call 04a98h		;8648
	ei			;864b
	ret			;864c
L_864D:
	ld a,0d8h		;864d
	ld (0c248h),a		;864f
	xor a			;8652
	ld (0e1b7h),a		;8653
	ld (0da9fh),a		;8656
	ret			;8659
L_865A:
	ld a,(0e19fh)		;865a
	or a			;865d
	jp nz,L_88B0		;865e
	ld a,(0dab1h)		;8661
	cp 007h		;8664
	jr nz,L_8696		;8666
	ld a,(0e1cdh)		;8668
	or a			;866b
	ret nz			;866c
	ld a,(0da9bh)		;866d
	or a			;8670
	jr z,L_8696		;8671
	ld a,(0da9ch)		;8673
	or a			;8676
	jp nz,L_8696		;8677
	ld a,(0c22ch)		;867a
	and 0f8h		;867d
	ld b,a			;867f
	ld a,(0c24ch)		;8680
	and 0f8h		;8683
	cp b			;8685
	jp nz,L_8696		;8686
	ld a,001h		;8689
	ld (0da9ch),a		;868b
	di			;868e
	ld hl,084f0h		;868f
	call 04a98h		;8692
	ei			;8695
L_8696:
	ld a,(0da9bh)		;8696
	call 0447dh		;8699

; ----------------------------------------------------------------------
; DATOS tabla_869C: Tabla en linea de 6 saltos (call de p02:8699): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x869c..0x86a8  (12 bytes)
DATA_tabla_869C:
	defb 0b4h,086h,0e0h,086h,041h,087h,087h,087h,06eh,088h,0a8h,086h	; 869c  ....A...n...

; ======================================================================
; CODIGO 0x86a8..0x87b8  (272 bytes)
; ======================================================================


L_86A8:
	ld ix,0c254h		;86a8
	call 05ba1h		;86ac
	ld a,004h		;86af
	call 058a2h		;86b1
L_86B4:
	ld hl,0c24ch		;86b4
	ld b,004h		;86b7
	call 07a7ch		;86b9
	xor a			;86bc
	ld (0e3e2h),a		;86bd
	ld (0e209h),a		;86c0
	ld (0c2b1h),a		;86c3
	ld a,(0e395h)		;86c6
	or a			;86c9
	jr nz,L_86DA		;86ca
	ld a,001h		;86cc
	ld (0da9bh),a		;86ce
L_86D1:
	di			;86d1
	ld hl,0865ah		;86d2
	call 04a98h		;86d5
	ei			;86d8
	ret			;86d9
L_86DA:
	ld a,002h		;86da
	ld (0e395h),a		;86dc
	ret			;86df
L_86E0:
	ld a,(0e20fh)		;86e0
	inc a			;86e3
	ld (0e20fh),a		;86e4
	cp 012h		;86e7
	jr c,L_86D1		;86e9
	xor a			;86eb
	ld (0e20fh),a		;86ec
	ld a,(0c2b1h)		;86ef
	or a			;86f2
	jr nz,L_86D1		;86f3
	ld hl,0e20bh		;86f5
	ld ix,0e205h		;86f8
	call 07a55h		;86fc
	ld a,(0c22dh)		;86ff
	ld b,a			;8702
	ld a,(0e206h)		;8703
	cp b			;8706
	jr c,L_870C		;8707
	xor a			;8709
	jr L_870E		;870a
L_870C:
	ld a,080h		;870c
L_870E:
	ld (0e203h),a		;870e
	ld c,a			;8711
	ld iy,0e203h		;8712
	ld ix,0c24ch		;8716
	ld b,008h		;871a
	ld de,02009h		;871c
	call 048dbh		;871f
	ld a,002h		;8722
	ld (0da9bh),a		;8724
	ld a,001h		;8727
	ld (0c2b1h),a		;8729
	xor a			;872c
	ld (0e204h),a		;872d
	ld a,005h		;8730
	ld (0e207h),a		;8732
	ld a,(0e395h)		;8735
	or a			;8738
	jr nz,L_86D1		;8739
	xor a			;873b
	ld (0e207h),a		;873c
	jr L_86D1		;873f
L_8741:
	ld a,(0e395h)		;8741
	or a			;8744
	jr nz,L_8757		;8745
	ld a,(0e208h)		;8747
	inc a			;874a
	ld (0e208h),a		;874b
	cp 002h		;874e
	jp c,L_88B0		;8750
	xor a			;8753
	ld (0e208h),a		;8754
L_8757:
	call L_88CB		;8757
	or a			;875a
	jr z,L_8764		;875b
	ld a,(0e395h)		;875d
	or a			;8760
	jp z,L_8827		;8761
L_8764:
	ld a,(0e203h)		;8764
	add a,002h		;8767
	ld ix,0c254h		;8769
	call 04623h		;876d
	or a			;8770
	jp z,L_88B0		;8771
	ld a,(0c258h)		;8774
	cp 030h		;8777
	jp c,L_88B0		;8779
	call L_8943		;877c
	ld a,003h		;877f
	ld (0da9bh),a		;8781
	jp L_88B0		;8784
L_8787:
	ld b,002h		;8787
	ld a,(0e395h)		;8789
	or a			;878c
	jr z,L_8791		;878d
	ld b,001h		;878f
L_8791:
	ld a,(0e208h)		;8791
	inc a			;8794
	ld (0e208h),a		;8795
	cp b			;8798
	jp c,L_88B0		;8799
	xor a			;879c
	ld (0e208h),a		;879d
	ld a,(0c22dh)		;87a0
	ld b,a			;87a3
	ld a,(0c24dh)		;87a4
	cp b			;87a7
	jr c,L_87AD		;87a8
	xor a			;87aa
	jr L_87AF		;87ab
L_87AD:
	ld a,080h		;87ad
L_87AF:
	ld (0e203h),a		;87af
	ld a,(0e3e2h)		;87b2
	call 0447dh		;87b5

; ----------------------------------------------------------------------
; DATOS tabla_87B8: Tabla en linea de 6 saltos (call de p02:87B5): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x87b8..0x87c4  (12 bytes)
DATA_tabla_87B8:
	defb 0c4h,087h,057h,088h,05ah,088h,037h,088h,03eh,088h,045h,088h	; 87b8  ..W.Z.7.>.E.

; ======================================================================
; CODIGO 0x87c4..0x88b6  (242 bytes)
; ======================================================================


L_87C4:
	ld a,(0c22dh)		;87c4
	ld b,a			;87c7
	ld a,(0c255h)		;87c8
	sub b			;87cb
	bit 7,a		;87cc
	jr z,L_87D1		;87ce
	cpl			;87d0
L_87D1:
	cp 006h		;87d1
	jp c,L_885A		;87d3
	ld a,(0e203h)		;87d6
	ld ix,0c258h		;87d9
	call 04623h		;87dd
	cp 002h		;87e0
	jr z,L_8862		;87e2
	ld a,(0e203h)		;87e4
	add a,002h		;87e7
	ld ix,0c258h		;87e9
	call 04623h		;87ed
	or a			;87f0
	jr z,L_8862		;87f1
	ld a,(0e207h)		;87f3
	inc a			;87f6
	and 003h		;87f7
	ld (0e207h),a		;87f9
	ld c,a			;87fc
	ld b,000h		;87fd
	ld hl,0896eh		;87ff
	add hl,bc			;8802
	ld c,(hl)			;8803
	ld a,(0e203h)		;8804
	add a,c			;8807
	ld c,a			;8808
	ld b,008h		;8809
	ld a,004h		;880b
	ld de,02009h		;880d
	call 04abah		;8810
	ld a,(0e203h)		;8813
	add a,086h		;8816
	ld b,a			;8818
	ld c,000h		;8819
	ld a,004h		;881b
	ld hl,0c24ch		;881d
	call 04c77h		;8820
	or a			;8823
	jp z,L_86D1		;8824
L_8827:
	ld a,000h		;8827
	ld (0da9bh),a		;8829
	ld a,(0e395h)		;882c
	cp 001h		;882f
	jp nz,L_86D1		;8831
	jp L_86B4		;8834
L_8837:
	ld a,(0e209h)		;8837
	add a,004h		;883a
	jr L_8847		;883c
L_883E:
	ld a,(0e209h)		;883e
	add a,008h		;8841
	jr L_8847		;8843
L_8845:
	ld a,008h		;8845
L_8847:
	ld (0e209h),a		;8847
	cp 008h		;884a
	jp c,L_86D1		;884c
	ld a,005h		;884f
	ld (0da9bh),a		;8851
	jp L_86D1		;8854
L_8857:
	call L_98D2		;8857
L_885A:
	ld a,(0e203h)		;885a
	add a,080h		;885d
	ld (0e203h),a		;885f
L_8862:
	xor a			;8862
	ld (0e207h),a		;8863
	ld a,004h		;8866
	ld (0da9bh),a		;8868
	jp L_86D1		;886b
L_886E:
	call L_88CB		;886e
	or a			;8871
	jr nz,L_88A4		;8872
	ld a,(0c24ch)		;8874
	cp 030h		;8877
	jp c,L_88B0		;8879
	ld a,(0e203h)		;887c
	add a,002h		;887f
	ld ix,0c258h		;8881
	call 04623h		;8885
	or a			;8888
	jp z,L_88B0		;8889
	ld a,(0e395h)		;888c
	cp 001h		;888f
	jp z,L_88B0		;8891
	call 0418eh		;8894
	and 001h		;8897
	add a,002h		;8899
	ld (0da9bh),a		;889b
	call L_8943		;889e
	jp L_88A8		;88a1
L_88A4:
	xor a			;88a4
	ld (0da9bh),a		;88a5
L_88A8:
	ld a,(0e395h)		;88a8
	cp 001h		;88ab
	jp z,L_86B4		;88ad
L_88B0:
	ld a,(0e3e2h)		;88b0
	call 0447dh		;88b3

; ----------------------------------------------------------------------
; DATOS tabla_88B6: Tabla en linea de 6 saltos (call de p02:88B3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x88b6..0x88c2  (12 bytes)
DATA_tabla_88B6:
	defb 0d1h,086h,057h,088h,0d1h,086h,037h,088h,03eh,088h,045h,088h	; 88b6  ..W...7.>.E.

; ======================================================================
; CODIGO 0x88c2..0x890a  (72 bytes)
; ======================================================================


L_88C2:
	call 04623h		;88c2
	cp 003h		;88c5
	ret c			;88c7
	ld a,001h		;88c8
	ret			;88ca
L_88CB:
	ld a,(0e207h)		;88cb
	cp 009h		;88ce
	jr nc,L_88D6		;88d0
	inc a			;88d2
	ld (0e207h),a		;88d3
L_88D6:
	dec a			;88d6
	ld e,a			;88d7
	ld d,000h		;88d8
	ld hl,08972h		;88da
	add hl,de			;88dd
	ld c,(hl)			;88de
	ld a,(0e395h)		;88df
	or a			;88e2
	jr nz,$+48		;88e3
	ld a,(0dab1h)		;88e5
	cp 007h		;88e8
	jr nz,L_88F2		;88ea
	ld a,(0dab9h)		;88ec
	or a			;88ef
	jr z,L_8903		;88f0
L_88F2:
	call 0418eh		;88f2
	and 003h		;88f5
	cp 001h		;88f7
	jr z,L_8903		;88f9
	ld a,(0e203h)		;88fb
	add a,084h		;88fe
	ld b,a			;8900
	jr $+34		;8901
L_8903:
	ld a,(0e203h)		;8903
	add a,088h		;8906
	jr $+16		;8908

; ----------------------------------------------------------------------
; DATOS resto_890A: `ld a,(0DA9Bh) / cp 4 / jr z / jr`; sin referencia: ningun
;   operando del codigo apunta aqui y el trazado no tiene puntos ciegos, asi
;   que ningun camino llega
;   0x890a..0x8913  (9 bytes)
DATA_resto_890A:
	defb 03ah,09bh,0dah,0feh,004h,028h,0e1h,018h,005h	; 890a  :....(...

; ======================================================================
; CODIGO 0x8913..0x896e  (91 bytes)
; ======================================================================


L_8913:
	ld a,(0e203h)		;8913
	add a,080h		;8916
L_8918:
	ld b,a			;8918
	srl c		;8919
	bit 6,c		;891b
	jr z,L_8923		;891d
	set 7,c		;891f
	res 6,c		;8921
L_8923:
	ld a,(0e207h)		;8923
	cp 007h		;8926
	jr c,L_893A		;8928
	ld a,(0e203h)		;892a
	ld ix,0c258h		;892d
	call 04623h		;8931
	cp 002h		;8934
	jr nz,L_893A		;8936
	ld b,000h		;8938
L_893A:
	ld a,004h		;893a
	ld hl,0c24ch		;893c
	call 04c77h		;893f
	ret			;8942
L_8943:
	ld a,(0c24ch)		;8943
	sub 024h		;8946
	srl a		;8948
	srl a		;894a
	srl a		;894c
	sla a		;894e
	sla a		;8950
	sla a		;8952
	add a,024h		;8954
	ld bc,(0c24ch)		;8956
	ld de,(0c254h)		;895a
	ld c,a			;895e
	add a,010h		;895f
	ld e,a			;8961
	ld h,020h		;8962
	ld a,022h		;8964
	ld ix,0c24ch		;8966
	call 04d36h		;896a
	ret			;896d

; ----------------------------------------------------------------------
; DATOS tabla_896E: Bytes que p02:87FF indexa con A y suma a E203 (p02:88DA
;   lee desde 8972h)
;   0x896e..0x897b  (13 bytes)
DATA_tabla_896E:
	defb 000h,001h,000h,002h,098h,08eh,086h,082h,000h,002h,006h,00eh,018h	; 896e  .............

; ======================================================================
; CODIGO 0x897b..0x898f  (20 bytes)
; ======================================================================


L_897B:
	ld a,(0da9dh)		;897b
	cp 002h		;897e
	jr c,L_8989		;8980
	ld a,(0e19fh)		;8982
	or a			;8985
	jp nz,L_8ABB		;8986
L_8989:
	ld a,(0da9dh)		;8989
	call 0447dh		;898c

; ----------------------------------------------------------------------
; DATOS tabla_898F: Tabla en linea de 6 saltos (call de p02:898C): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x898f..0x899b  (12 bytes)
DATA_tabla_898F:
	defb 0a7h,089h,0cah,089h,021h,08ah,059h,08ah,000h,08bh,09bh,089h	; 898f  ....!.Y.....

; ======================================================================
; CODIGO 0x899b..0x8a5f  (196 bytes)
; ======================================================================


L_899B:
	ld ix,0c274h		;899b
	call 05ba1h		;899f
	ld a,002h		;89a2
	call 058a2h		;89a4
L_89A7:
	ld hl,0c26ch		;89a7
	ld b,004h		;89aa
	call 07a7ch		;89ac
	xor a			;89af
	ld (0c2b3h),a		;89b0
	ld (0e3e4h),a		;89b3
	ld (0e217h),a		;89b6
	ld (0e211h),a		;89b9
	ld a,001h		;89bc
	ld (0da9dh),a		;89be
L_89C1:
	di			;89c1
	ld hl,0897bh		;89c2
	call 04a98h		;89c5
	ei			;89c8
	ret			;89c9
L_89CA:
	ld a,(0e211h)		;89ca
	inc a			;89cd
	ld (0e211h),a		;89ce
	cp 012h		;89d1
	jr c,L_89C1		;89d3
	ld a,(0c2b3h)		;89d5
	or a			;89d8
	jr nz,L_89C1		;89d9
	ld hl,0e219h		;89db
	ld ix,0e213h		;89de
	call 07a55h		;89e2
	ld a,(0c22dh)		;89e5
	ld b,a			;89e8
	ld a,(0e214h)		;89e9
	cp b			;89ec
	jr c,L_89F2		;89ed
	xor a			;89ef
	jr L_89F4		;89f0
L_89F2:
	ld a,080h		;89f2
L_89F4:
	ld (0e211h),a		;89f4
	ld c,a			;89f7
	ld iy,0e211h		;89f8
	ld ix,0c26ch		;89fc
	ld b,009h		;8a00
	ld de,04011h		;8a02
	call 048dbh		;8a05
	ld a,002h		;8a08
	ld (0da9dh),a		;8a0a
	ld a,001h		;8a0d
	ld (0c2b3h),a		;8a0f
	ld a,01bh		;8a12
	call 045beh		;8a14
	xor a			;8a17
	ld (0e215h),a		;8a18
	ld (0e21dh),a		;8a1b
	jp L_89C1		;8a1e
L_8A21:
	ld hl,0e4b4h		;8a21
	ld a,(0e215h)		;8a24
	cp 00fh		;8a27
	jp nc,L_8A3B		;8a29
	inc a			;8a2c
	ld (0e215h),a		;8a2d
	dec a			;8a30
	ld e,a			;8a31
	ld d,000h		;8a32
	add hl,de			;8a34
	ld b,000h		;8a35
	ld c,(hl)			;8a37
	jp L_8AB0		;8a38
L_8A3B:
	ld a,(0c22dh)		;8a3b
	ld b,a			;8a3e
	ld a,(0c26dh)		;8a3f
	cp b			;8a42
	jr nc,L_8A48		;8a43
	xor a			;8a45
	jr L_8A4A		;8a46
L_8A48:
	ld a,080h		;8a48
L_8A4A:
	ld (0e211h),a		;8a4a
	ld a,003h		;8a4d
	ld (0da9dh),a		;8a4f
	xor a			;8a52
	ld (0e215h),a		;8a53
	jp L_89C1		;8a56
L_8A59:
	ld a,(0e3e4h)		;8a59
	call 0447dh		;8a5c

; ----------------------------------------------------------------------
; DATOS tabla_8A5F: Tabla en linea de 6 saltos (call de p02:8A5C): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8a5f..0x8a6b  (12 bytes)
DATA_tabla_8A5F:
	defb 06bh,08ah,0f1h,08ah,0f4h,08ah,0d6h,08ah,0ddh,08ah,0ddh,08ah	; 8a5f  k...........

; ======================================================================
; CODIGO 0x8a6b..0x8ac1  (86 bytes)
; ======================================================================


L_8A6B:
	ld a,(0e21dh)		;8a6b
	inc a			;8a6e
	ld (0e21dh),a		;8a6f
	cp 00ah		;8a72
	jp nc,L_8AF4		;8a74
	ld a,(0e215h)		;8a77
	inc a			;8a7a
	and 003h		;8a7b
	ld (0e215h),a		;8a7d
	ld c,a			;8a80
	ld b,000h		;8a81
	ld hl,0e4b0h		;8a83
	add hl,bc			;8a86
	ld b,009h		;8a87
	ld a,(hl)			;8a89
	ld c,a			;8a8a
	ld a,(0e211h)		;8a8b
	add a,c			;8a8e
	add a,080h		;8a8f
	ld c,a			;8a91
	ld a,004h		;8a92
	ld de,04011h		;8a94
	call 04abah		;8a97
	ld a,(0e211h)		;8a9a
	add a,00ah		;8a9d
	ld b,a			;8a9f
	ld c,000h		;8aa0
	ld a,004h		;8aa2
	ld hl,0c26ch		;8aa4
	call 04c77h		;8aa7
	or a			;8aaa
	jr nz,$+40		;8aab
	jp L_89C1		;8aad
L_8AB0:
	ld a,004h		;8ab0
	ld hl,0c26ch		;8ab2
	call 04c77h		;8ab5
	or a			;8ab8
	jr nz,$+26		;8ab9
L_8ABB:
	ld a,(0e3e4h)		;8abb
	call 0447dh		;8abe

; ----------------------------------------------------------------------
; DATOS tabla_8AC1: Tabla en linea de 6 saltos (call de p02:8ABE): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8ac1..0x8acd  (12 bytes)
DATA_tabla_8AC1:
	defb 0c1h,089h,0cdh,08ah,0d6h,08ah,0ddh,08ah,0ddh,08ah,0ddh,08ah	; 8ac1  ............

; ======================================================================
; CODIGO 0x8acd..0x8b2c  (95 bytes)
; ======================================================================


L_8ACD:
	call L_98D2		;8acd
	jp L_89C1		;8ad0
L_8AD3:
	xor a			;8ad3
	jr L_8AFA		;8ad4
L_8AD6:
	ld a,(0e217h)		;8ad6
	add a,002h		;8ad9
	jr L_8AE2		;8adb
L_8ADD:
	ld a,(0e217h)		;8add
	add a,004h		;8ae0
L_8AE2:
	ld (0e217h),a		;8ae2
	cp 003h		;8ae5
	jp c,L_89C1		;8ae7
	ld a,005h		;8aea
	ld (0da9dh),a		;8aec
	jr L_8AFA		;8aef
L_8AF1:
	call L_98D2		;8af1
L_8AF4:
	xor a			;8af4
	ld (0e215h),a		;8af5
	ld a,004h		;8af8
L_8AFA:
	ld (0da9dh),a		;8afa
	jp L_89C1		;8afd
L_8B00:
	ld hl,0e4c4h		;8b00
	ld a,(0e215h)		;8b03
	inc a			;8b06
	ld (0e215h),a		;8b07
	cp 010h		;8b0a
	jp nc,L_8AD3		;8b0c
	dec a			;8b0f
	ld e,a			;8b10
	ld d,000h		;8b11
	add hl,de			;8b13
	ld a,(0e211h)		;8b14
	add a,002h		;8b17
	ld b,a			;8b19
	ld c,(hl)			;8b1a
	ld a,(0c278h)		;8b1b
	cp 0c8h		;8b1e
	jp nc,L_8AD3		;8b20
	jp L_8AB0		;8b23
L_8B26:
	ld a,(0daa1h)		;8b26
	call 0447dh		;8b29

; ----------------------------------------------------------------------
; DATOS tabla_8B2C: Tabla en linea de 4 saltos (call de p02:8B29): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8b2c..0x8b34  (8 bytes)
DATA_tabla_8B2C:
	defb 0feh,08bh,034h,08bh,072h,08bh,0d8h,08bh	; 8b2c  ..4.r...

; ======================================================================
; CODIGO 0x8b34..0x8c05  (209 bytes)
; ======================================================================


L_8B34:
	call 0418eh		;8b34
	and 007h		;8b37
	or a			;8b39
	jp nz,L_8BD8		;8b3a
	call 0418eh		;8b3d
	and 03fh		;8b40
	ld hl,000a0h		;8b42
	ld e,a			;8b45
	ld d,000h		;8b46
	add hl,de			;8b48
	ld b,l			;8b49
	ld de,00010h		;8b4a
	add hl,de			;8b4d
	ld d,l			;8b4e
	ld c,010h		;8b4f
	ld e,010h		;8b51
	ld a,022h		;8b53
	ld h,0a0h		;8b55
	ld ix,0c28ch		;8b57
	call 04d36h		;8b5b
	ld a,004h		;8b5e
	ld bc,00a00h		;8b60
	ld de,0a019h		;8b63
	call 04abah		;8b66
	ld a,002h		;8b69
	ld (0daa1h),a		;8b6b
	xor a			;8b6e
	ld (0e393h),a		;8b6f
L_8B72:
	ld a,(0e393h)		;8b72
	cp 00eh		;8b75
	jp nc,L_8BAD		;8b77
	inc a			;8b7a
	ld (0e393h),a		;8b7b
	cp 006h		;8b7e
	jr nz,L_8B90		;8b80
	ld a,004h		;8b82
	ld bc,00a01h		;8b84
	ld de,0a019h		;8b87
	call 04abah		;8b8a
	ld a,(0e393h)		;8b8d
L_8B90:
	dec a			;8b90
	ld hl,049a5h		;8b91
	ld e,a			;8b94
	ld d,000h		;8b95
	add hl,de			;8b97
	ld c,(hl)			;8b98
	ld b,08ch		;8b99
	ld a,004h		;8b9b
	ld hl,0c28ch		;8b9d
	call 04c77h		;8ba0
	ld a,(0e393h)		;8ba3
	cp 006h		;8ba6
	jr z,L_8BB4		;8ba8
	jp L_8BD8		;8baa
L_8BAD:
	ld a,003h		;8bad
	ld (0daa1h),a		;8baf
	jr L_8BD8		;8bb2
L_8BB4:
	ld a,001h		;8bb4
	ld (0e395h),a		;8bb6
	ld (0da9bh),a		;8bb9
	ld (0e396h),a		;8bbc
	ld e,0f0h		;8bbf
	ld a,r		;8bc1
	and 01fh		;8bc3
	add a,040h		;8bc5
	ld d,a			;8bc7
	ld (0e20bh),de		;8bc8
	ld (0e20dh),de		;8bcc
	di			;8bd0
	ld hl,0865ah		;8bd1
	call 04a98h		;8bd4
	ei			;8bd7
L_8BD8:
	ld a,(0e395h)		;8bd8
	cp 002h		;8bdb
	jr nz,L_8BF6		;8bdd
	ld a,(0e396h)		;8bdf
	inc a			;8be2
	ld (0e396h),a		;8be3
	cp 014h		;8be6
	jr nz,L_8BF6		;8be8
	ld a,001h		;8bea
	ld (0daa1h),a		;8bec
	xor a			;8bef
	ld (0e396h),a		;8bf0
	ld (0e393h),a		;8bf3
L_8BF6:
	di			;8bf6
	ld hl,08b26h		;8bf7
	call 04a98h		;8bfa
	ei			;8bfd
L_8BFE:
	ret			;8bfe
L_8BFF:
	ld a,(0daa2h)		;8bff
	call 0447dh		;8c02

; ----------------------------------------------------------------------
; DATOS tabla_8C05: Tabla en linea de 7 saltos (call de p02:8C02): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8c05..0x8c13  (14 bytes)
DATA_tabla_8C05:
	defb 013h,08ch,01fh,08ch,088h,08ch,07ch,08dh,0a7h,08dh,0ddh,08dh,0e9h,08dh	; 8c05  ......|.......

; ======================================================================
; CODIGO 0x8c13..0x8e8c  (633 bytes)
; ======================================================================


L_8C13:
	ld a,001h		;8c13
L_8C15:
	ld b,0ffh		;8c15
L_8C17:
	djnz L_8C17		;8c17
	dec a			;8c19
	jr nz,L_8C15		;8c1a
	jp L_8E3D		;8c1c
L_8C1F:
	ld a,(0e1a1h)		;8c1f
	or a			;8c22
	jp nz,L_8E3D		;8c23
	ld a,(0e1cdh)		;8c26
	or a			;8c29
	jp nz,L_8E3D		;8c2a
	ld a,022h		;8c2d
	ld bc,0c88ch		;8c2f
	ld de,0d88ch		;8c32
	ld h,040h		;8c35
	ld ix,0c26ch		;8c37
	call 04d36h		;8c3b
	ld a,022h		;8c3e
	ld bc,0c89ch		;8c40
	ld de,0d89ch		;8c43
	ld h,050h		;8c46
	ld ix,0c27ch		;8c48
	call 04d36h		;8c4c
	ld a,022h		;8c4f
	ld bc,0c8ach		;8c51
	ld de,0d8ach		;8c54
	ld h,060h		;8c57
	ld ix,0c28ch		;8c59
	call 04d36h		;8c5d
	ld a,00ch		;8c60
	ld bc,00b00h		;8c62
	ld de,04011h		;8c65
	call 04abah		;8c68
	xor a			;8c6b
	ld (0e22bh),a		;8c6c
	ld a,001h		;8c6f
	ld (0c2b3h),a		;8c71
	ld (0c2b4h),a		;8c74
	ld (0c2b5h),a		;8c77
	ld (0c2b6h),a		;8c7a
	ld (0e22ah),a		;8c7d
	ld a,002h		;8c80
	ld (0daa2h),a		;8c82
	jp L_8E3D		;8c85
L_8C88:
	ld a,(0e229h)		;8c88
	inc a			;8c8b
	and 007h		;8c8c
	ld (0e229h),a		;8c8e
	or a			;8c91
	jp nz,L_8D58		;8c92
	ld a,(0c22ch)		;8c95
	bit 7,a		;8c98
	jr nz,L_8CA4		;8c9a
L_8C9C:
	ld a,004h		;8c9c
	ld (0daa2h),a		;8c9e
	jp L_8E3D		;8ca1
L_8CA4:
	ld a,(0c22dh)		;8ca4
	and 0e0h		;8ca7
	ld b,a			;8ca9
	ld a,(0c26dh)		;8caa
	and 0e0h		;8cad
	cp b			;8caf
	jr c,L_8CB5		;8cb0
	xor a			;8cb2
	jr L_8CB7		;8cb3
L_8CB5:
	ld a,080h		;8cb5
L_8CB7:
	call 04498h		;8cb7
	call L_8E4F		;8cba
	call 04490h		;8cbd
	ld a,(0e22bh)		;8cc0
	ld c,a			;8cc3
	ld b,00bh		;8cc4
	ld a,00ch		;8cc6
	ld de,04011h		;8cc8
	call 04abah		;8ccb
	ld a,(0e22dh)		;8cce
	cp 00ah		;8cd1
	jr nc,L_8CDF		;8cd3
	ld a,(0c26dh)		;8cd5
	cp 070h		;8cd8
	jr nc,L_8CDF		;8cda
	jp L_8C9C		;8cdc
L_8CDF:
	ld b,084h		;8cdf
	ld a,(0e22bh)		;8ce1
	add a,b			;8ce4
	ld b,a			;8ce5
	ld c,000h		;8ce6
	call L_8E46		;8ce8
	ld a,(0e3e5h)		;8ceb
	ld b,a			;8cee
	ld a,(0e3e6h)		;8cef
	or b			;8cf2
	or a			;8cf3
	jr z,L_8D0E		;8cf4
	cp 001h		;8cf6
	jr nz,L_8CFF		;8cf8
	call L_98D2		;8cfa
	jr L_8D0B		;8cfd
L_8CFF:
	ld a,(0e22dh)		;8cff
	cp 024h		;8d02
	jp nc,L_8E3D		;8d04
	inc a			;8d07
	ld (0e22dh),a		;8d08
L_8D0B:
	jp L_8E3D		;8d0b
L_8D0E:
	ld a,(0c26dh)		;8d0e
	cp 028h		;8d11
	jr nc,L_8D1D		;8d13
	ld a,005h		;8d15
	ld (0daa2h),a		;8d17
	jp L_8E3D		;8d1a
L_8D1D:
	ld a,(0c26dh)		;8d1d
	cp 0c8h		;8d20
	jr c,L_8D2E		;8d22
	call 04498h		;8d24
	xor a			;8d27
	call L_8E4F		;8d28
	call 04490h		;8d2b
L_8D2E:
	ld a,(0e22ch)		;8d2e
	inc a			;8d31
	and 001h		;8d32
	ld (0e22ch),a		;8d34
	ld c,a			;8d37
	ld a,(0e22bh)		;8d38
	add a,c			;8d3b
	ld c,a			;8d3c
	ld b,00bh		;8d3d
	ld a,00ch		;8d3f
	ld de,04011h		;8d41
	call 04abah		;8d44
	call 0418eh		;8d47
	and 003h		;8d4a
	or a			;8d4c
	jp nz,L_8E3D		;8d4d
	ld a,003h		;8d50
	ld (0daa2h),a		;8d52
	jp L_8E3D		;8d55
L_8D58:
	ld a,(0e3e5h)		;8d58
	ld b,a			;8d5b
	ld a,(0e3e6h)		;8d5c
	or b			;8d5f
	or a			;8d60
	jp z,L_8E3D		;8d61
	cp 001h		;8d64
	jr nz,L_8D6D		;8d66
	call L_98D2		;8d68
	jr L_8D79		;8d6b
L_8D6D:
	ld a,(0e22dh)		;8d6d
	cp 023h		;8d70
	jp nc,L_8E3D		;8d72
	inc a			;8d75
	ld (0e22dh),a		;8d76
L_8D79:
	jp L_8E3D		;8d79
L_8D7C:
	ld a,(0e22bh)		;8d7c
	add a,002h		;8d7f
	ld c,a			;8d81
	ld b,00bh		;8d82
	ld a,00ch		;8d84
	ld de,04011h		;8d86
	call 04abah		;8d89
	ld a,(0da9ch)		;8d8c
	or a			;8d8f
	jr nz,L_8D9F		;8d90
	ld a,001h		;8d92
	ld (0da9ch),a		;8d94
	di			;8d97
	ld hl,084f0h		;8d98
	call 04a98h		;8d9b
	ei			;8d9e
L_8D9F:
	ld a,002h		;8d9f
	ld (0daa2h),a		;8da1
	jp L_8E3D		;8da4
L_8DA7:
	ld a,(0e229h)		;8da7
	inc a			;8daa
	and 003h		;8dab
	ld (0e229h),a		;8dad
	or a			;8db0
	jp nz,L_8E3D		;8db1
	ld a,(0c26dh)		;8db4
	cp 0c8h		;8db7
	jp c,L_8DC4		;8db9
	ld a,001h		;8dbc
	ld (0daa2h),a		;8dbe
	jp L_8E3D		;8dc1
L_8DC4:
	ld bc,00400h		;8dc4
	call L_8E46		;8dc7
	ld a,(0e22ah)		;8dca
	inc a			;8dcd
	ld (0e22ah),a		;8dce
	or a			;8dd1
	jp nz,L_8D2E		;8dd2
	ld a,002h		;8dd5
	ld (0daa2h),a		;8dd7
	jp L_8D2E		;8dda
L_8DDD:
	ld a,006h		;8ddd
	ld (0daa2h),a		;8ddf
	xor a			;8de2
	ld (0e22ah),a		;8de3
	jp L_8E3D		;8de6
L_8DE9:
	ld a,(0e22ah)		;8de9
	cp 00ch		;8dec
	jr nc,L_8E24		;8dee
	inc a			;8df0
	ld (0e22ah),a		;8df1
	call 04498h		;8df4
	ld a,(0e22ah)		;8df7
	bit 0,a		;8dfa
	jr z,L_8E14		;8dfc
	ld a,(0e22bh)		;8dfe
	add a,080h		;8e01
	call L_8E56		;8e03
	ld a,(0e22bh)		;8e06
	ld c,a			;8e09
	ld b,00bh		;8e0a
	ld a,00ch		;8e0c
	ld de,04011h		;8e0e
	call 04abah		;8e11
L_8E14:
	ld bc,00004h		;8e14
	ld hl,0c26ch		;8e17
	ld a,00ch		;8e1a
	call 04c77h		;8e1c
	call 04490h		;8e1f
	jr L_8E3D		;8e22
L_8E24:
	ld hl,0c26ch		;8e24
	ld b,00ch		;8e27
	call 07a7ch		;8e29
	call L_917B		;8e2c
	ld a,006h		;8e2f
	call 058a2h		;8e31
	ld a,001h		;8e34
	ld (0e1cdh),a		;8e36
	xor a			;8e39
	ld (0daa2h),a		;8e3a
L_8E3D:
	di			;8e3d
	ld hl,08bffh		;8e3e
	call 04a98h		;8e41
	ei			;8e44
	ret			;8e45
L_8E46:
	ld hl,0c26ch		;8e46
	ld a,00ch		;8e49
	call 04c77h		;8e4b
	ret			;8e4e
L_8E4F:
	ld b,a			;8e4f
	ld a,(0e22bh)		;8e50
	cp b			;8e53
	ret z			;8e54
	ld a,b			;8e55
L_8E56:
	ld (0e22bh),a		;8e56
	ld ix,0c26eh		;8e59
	ld iy,0c276h		;8e5d
	ld de,00004h		;8e61
	ld c,003h		;8e64
L_8E66:
	ld b,002h		;8e66
L_8E68:
	ld h,(ix+000h)		;8e68
	ld l,(iy+000h)		;8e6b
	ld (ix+000h),l		;8e6e
	ld (iy+000h),h		;8e71
	add ix,de		;8e74
	add iy,de		;8e76
	djnz L_8E68		;8e78
	add ix,de		;8e7a
	add ix,de		;8e7c
	add iy,de		;8e7e
	add iy,de		;8e80
	dec c			;8e82
	jr nz,L_8E66		;8e83
	ret			;8e85
L_8E86:
	ld a,(0e1a2h)		;8e86
	call 0447dh		;8e89

; ----------------------------------------------------------------------
; DATOS tabla_8E8C: Tabla en linea de 6 saltos (call de p02:8E89): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8e8c..0x8e98  (12 bytes)
DATA_tabla_8E8C:
	defb 098h,08eh,09ch,08eh,0a0h,08eh,0a4h,08eh,0a8h,08eh,0a8h,08eh	; 8e8c  ............

; ======================================================================
; CODIGO 0x8e98..0x8ec5  (45 bytes)
; ======================================================================


L_8E98:
	ld a,001h		;8e98
	jr L_8EAA		;8e9a
L_8E9C:
	ld a,002h		;8e9c
	jr L_8EAA		;8e9e
L_8EA0:
	ld a,004h		;8ea0
	jr L_8EAA		;8ea2
L_8EA4:
	ld a,006h		;8ea4
	jr L_8EAA		;8ea6
L_8EA8:
	ld a,008h		;8ea8
L_8EAA:
	ld c,007h		;8eaa
L_8EAC:
	ld b,078h		;8eac
L_8EAE:
	djnz L_8EAE		;8eae
	dec c			;8eb0
	jr nz,L_8EAC		;8eb1
	dec a			;8eb3
	jr nz,L_8EAA		;8eb4
	di			;8eb6
	ld hl,08e86h		;8eb7
	call 04a98h		;8eba
	ei			;8ebd
	ret			;8ebe
L_8EBF:
	ld a,(0daa7h)		;8ebf
	call 0447dh		;8ec2

; ----------------------------------------------------------------------
; DATOS tabla_8EC5: Tabla en linea de 3 saltos (call de p02:8EC2): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x8ec5..0x8ecb  (6 bytes)
DATA_tabla_8EC5:
	defb 0cbh,08eh,0d6h,08eh,078h,08fh	; 8ec5

; ======================================================================
; CODIGO 0x8ecb..0x900d  (322 bytes)
; ======================================================================


L_8ECB:
	xor a			;8ecb
	ld (0e252h),a		;8ecc
	ld (0e263h),a		;8ecf
	call L_8FF4		;8ed2
	ret			;8ed5
L_8ED6:
	ld a,(0e252h)		;8ed6
	ld b,a			;8ed9
	ld a,(0e263h)		;8eda
	inc a			;8edd
	cp b			;8ede
	jr nc,L_8EE7		;8edf
	ld (0e263h),a		;8ee1
	ld b,a			;8ee4
	jr L_8EEC		;8ee5
L_8EE7:
	xor a			;8ee7
	ld (0e263h),a		;8ee8
	ld b,a			;8eeb
L_8EEC:
	inc b			;8eec
	ld a,(0c2b3h)		;8eed
	or a			;8ef0
	jp nz,L_8FB0		;8ef1
	ld a,b			;8ef4
	ld hl,0e252h		;8ef5
	add a,a			;8ef8
	dec a			;8ef9
	ld c,a			;8efa
	ld b,000h		;8efb
	add hl,bc			;8efd
	ld c,(hl)			;8efe
	inc hl			;8eff
	ld b,(hl)			;8f00
	ld (0e259h),bc		;8f01
	ld (0c26ch),bc		;8f05
	ld (0c270h),bc		;8f09
	ld l,c			;8f0d
	ld h,b			;8f0e
	ld bc,0001bh		;8f0f
	add hl,bc			;8f12
	ld (0c274h),hl		;8f13
	ld (0c278h),hl		;8f16
	add hl,bc			;8f19
	ld (0c27ch),hl		;8f1a
	ld (0c280h),hl		;8f1d
	add hl,bc			;8f20
	ld a,l			;8f21
	cp 0d8h		;8f22
	jr c,L_8F29		;8f24
	ld hl,(0e259h)		;8f26
L_8F29:
	ld (0c284h),hl		;8f29
	ld (0c288h),hl		;8f2c
	add hl,bc			;8f2f
	ld a,l			;8f30
	cp 0d8h		;8f31
	jr c,L_8F38		;8f33
	ld hl,(0e259h)		;8f35
L_8F38:
	ld (0c28ch),hl		;8f38
	ld (0c290h),hl		;8f3b
	ld de,0c011h		;8f3e
	call L_8FFE		;8f41
	ld de,0c013h		;8f44
	call L_8FFE		;8f47
	ld de,0c015h		;8f4a
	call L_8FFE		;8f4d
	ld de,0c017h		;8f50
	call L_8FFE		;8f53
	ld de,0c019h		;8f56
	call L_8FFE		;8f59
	ld hl,0c26eh		;8f5c
	ld de,00004h		;8f5f
	ld b,005h		;8f62
L_8F64:
	ld a,0c0h		;8f64
	ld (hl),a			;8f66
	add hl,de			;8f67
	ld a,0c4h		;8f68
	ld (hl),a			;8f6a
	add hl,de			;8f6b
	djnz L_8F64		;8f6c
	ld a,002h		;8f6e
	ld (0daa7h),a		;8f70
	ld a,001h		;8f73
	call L_8FF4		;8f75
L_8F78:
	ld b,005h		;8f78
	ld ix,0c26ch		;8f7a
L_8F7E:
	ld a,(ix+000h)		;8f7e
	add a,010h		;8f81
	ld (ix+000h),a		;8f83
	add a,010h		;8f86
	ld (ix+004h),a		;8f88
	bit 7,a		;8f8b
	jp z,L_8FA9		;8f8d
	and 07fh		;8f90
	cp 060h		;8f92
	jr c,L_8FA9		;8f94
	ld de,(0e259h)		;8f96
	ld (ix+000h),e		;8f9a
	ld (ix+001h),d		;8f9d
	ld a,e			;8fa0
	add a,010h		;8fa1
	ld (ix+004h),a		;8fa3
	ld (ix+005h),d		;8fa6
L_8FA9:
	ld de,00008h		;8fa9
	add ix,de		;8fac
	djnz L_8F7E		;8fae
L_8FB0:
	ld a,(0e3e4h)		;8fb0
	ld b,a			;8fb3
	ld a,(0e3e5h)		;8fb4
	or b			;8fb7
	ld b,a			;8fb8
	ld a,(0e3e6h)		;8fb9
	or b			;8fbc
	cp 001h		;8fbd
	jr nz,L_8FD9		;8fbf
	ld a,(0e263h)		;8fc1
	ld (0e1c6h),a		;8fc4
	xor a			;8fc7
	ld (0e1b4h),a		;8fc8
	inc a			;8fcb
	ld (0e1c5h),a		;8fcc
	ld hl,0c23ch		;8fcf
	ld b,003h		;8fd2
	call 07a7ch		;8fd4
	jr L_8FEB		;8fd7
L_8FD9:
	call 0418eh		;8fd9
	and 07fh		;8fdc
	cp 00fh		;8fde
	jr nz,L_8FEB		;8fe0
	ld a,001h		;8fe2
	ld (0daa7h),a		;8fe4
	xor a			;8fe7
	call L_8FF4		;8fe8
L_8FEB:
	di			;8feb
	ld hl,08ebfh		;8fec
	call 04a98h		;8fef
	ei			;8ff2
	ret			;8ff3
L_8FF4:
	ld (0c2b3h),a		;8ff4
	ld (0c2b4h),a		;8ff7
	ld (0c2b5h),a		;8ffa
	ret			;8ffd
L_8FFE:
	ld a,002h		;8ffe
	ld bc,01100h		;9000
	call 04abah		;9003
	ret			;9006
L_9007:
	ld a,(0dab9h)		;9007
	call 0447dh		;900a

; ----------------------------------------------------------------------
; DATOS tabla_900D: Tabla en linea de 4 saltos (call de p02:900A): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x900d..0x9015  (8 bytes)
DATA_tabla_900D:
	defb 015h,090h,01ah,090h,026h,090h,026h,090h	; 900d  ....&.&.

; ======================================================================
; CODIGO 0x9015..0x9043  (46 bytes)
; ======================================================================


L_9015:
	ld hl,0b09ch		;9015
	jr L_9029		;9018
L_901A:
	ld a,(0c22dh)		;901a
	bit 7,a		;901d
	jr nz,L_9015		;901f
	ld hl,0289ch		;9021
	jr L_9029		;9024
L_9026:
	ld hl,0709ch		;9026
L_9029:
	ld (0e1d8h),hl		;9029
	ld hl,0c240h		;902c
	ld de,0e1d8h		;902f
	call L_911A		;9032
	or a			;9035
	jp z,L_90AC		;9036
	ld a,(0e3dfh)		;9039
	ld b,a			;903c
	ld a,(0dab9h)		;903d
	call 0447dh		;9040

; ----------------------------------------------------------------------
; DATOS tabla_9043: Tabla en linea de 4 saltos (call de p02:9040): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x9043..0x904b  (8 bytes)
DATA_tabla_9043:
	defb 04bh,090h,04fh,090h,05eh,090h,062h,090h	; 9043  K.O.^.b.

; ======================================================================
; CODIGO 0x904b..0x9082  (55 bytes)
; ======================================================================


L_904B:
	set 0,b		;904b
	jr L_9064		;904d
L_904F:
	ld a,(0c22dh)		;904f
	bit 7,a		;9052
	jr nz,L_905A		;9054
	set 1,b		;9056
	jr L_9064		;9058
L_905A:
	set 2,b		;905a
	jr L_9064		;905c
L_905E:
	set 3,b		;905e
	jr L_9064		;9060
L_9062:
	set 4,b		;9062
L_9064:
	ld a,b			;9064
	ld (0e3dfh),a		;9065
	cp 01fh		;9068
	jr nz,L_9074		;906a
	ld a,001h		;906c
	ld (0e1c9h),a		;906e
	ld (0e1d6h),a		;9071
L_9074:
	ld a,007h		;9074
	call 045dah		;9076
	call 04fcdh		;9079
	ld a,(0dab9h)		;907c
	call 0447dh		;907f

; ----------------------------------------------------------------------
; DATOS tabla_9082: Tabla en linea de 4 saltos (call de p02:907F): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x9082..0x908a  (8 bytes)
DATA_tabla_9082:
	defb 08ah,090h,08fh,090h,09bh,090h,09bh,090h	; 9082  ........

; ======================================================================
; CODIGO 0x908a..0x9264  (474 bytes)
; ======================================================================


L_908A:
	ld hl,04658h		;908a
	jr L_909E		;908d
L_908F:
	ld a,(0c22dh)		;908f
	bit 7,a		;9092
	jr nz,L_908A		;9094
	ld hl,04618h		;9096
	jr L_909E		;9099
L_909B:
	ld hl,04638h		;909b
L_909E:
	ld a,021h		;909e
	call 045beh		;90a0
	ld bc,0306ah		;90a3
	ld de,06b6ch		;90a6
	call L_9987		;90a9
L_90AC:
	di			;90ac
	ld hl,09007h		;90ad
	call 04a98h		;90b0
	ei			;90b3
	ret			;90b4
L_90B5:
	ld a,(0e269h)		;90b5
	ld b,a			;90b8
L_90B9:
	call 05586h		;90b9
	ld e,b			;90bc
	ld d,000h		;90bd
	add hl,de			;90bf
	ld (0e265h),hl		;90c0
	ld a,(hl)			;90c3
	or a			;90c4
	jp z,L_90FB		;90c5
	ld a,b			;90c8
	add a,a			;90c9
	dec a			;90ca
	ld e,a			;90cb
	ld d,000h		;90cc
	ld hl,0e269h		;90ce
	add hl,de			;90d1
	ld d,(hl)			;90d2
	inc hl			;90d3
	ld e,(hl)			;90d4
	ld (0e267h),de		;90d5
	call L_9106		;90d9
	or a			;90dc
	jp z,L_90FB		;90dd
	ld ix,0e267h		;90e0
	call 0418eh		;90e4
	and 003h		;90e7
	inc a			;90e9
	and 001h		;90ea
	add a,009h		;90ec
	call 05b72h		;90ee
	xor a			;90f1
	ld hl,(0e265h)		;90f2
	ld (hl),a			;90f5
	ld a,001h		;90f6
	call 058a2h		;90f8
L_90FB:
	djnz L_90B9		;90fb
	di			;90fd
	ld hl,L_90B5		;90fe
	call 04a98h		;9101
	ei			;9104
	ret			;9105
L_9106:
	push bc			;9106
	push de			;9107
	push hl			;9108
	ld hl,0c240h		;9109
	ld de,0e267h		;910c
	call L_911A		;910f
	or a			;9112
	call nz,05500h		;9113
	pop hl			;9116
	pop de			;9117
	pop bc			;9118
	ret			;9119
L_911A:
	ld a,(de)			;911a
	ld b,(hl)			;911b
	add a,00ch		;911c
	sub b			;911e
	jp m,L_9141		;911f
	ld a,(hl)			;9122
	add a,010h		;9123
	ld b,a			;9125
	ld a,(de)			;9126
	sub b			;9127
	jp p,L_9141		;9128
	inc hl			;912b
	inc de			;912c
	ld a,(de)			;912d
	ld b,(hl)			;912e
	add a,00ch		;912f
	sub b			;9131
	jp m,L_9141		;9132
	ld a,(hl)			;9135
	add a,010h		;9136
	ld b,a			;9138
	ld a,(de)			;9139
	sub b			;913a
	jp p,L_9141		;913b
	ld a,001h		;913e
	ret			;9140
L_9141:
	xor a			;9141
	ret			;9142
L_9143:
	ld de,(0e389h)		;9143
	ld (0e267h),de		;9147
	call L_9106		;914b
	or a			;914e
	jp z,L_9163		;914f
L_9152:
	call L_91A5		;9152
	ld a,(0e1cdh)		;9155
	set 0,a		;9158
	ld (0e1cdh),a		;915a
	ld a,010h		;915d
	call 045beh		;915f
	ret			;9162
L_9163:
	di			;9163
	ld hl,L_9143		;9164
	call 04a98h		;9167
	ei			;916a
	ret			;916b
L_916C:
	ld de,(0e38bh)		;916c
	ld (0e267h),de		;9170
	call L_9106		;9174
	or a			;9177
	jp z,L_918C		;9178
L_917B:
	call L_9195		;917b
	ld a,(0e1cdh)		;917e
	set 1,a		;9181
	ld (0e1cdh),a		;9183
	ld a,010h		;9186
	call 045beh		;9188
	ret			;918b
L_918C:
	di			;918c
	ld hl,L_916C		;918d
	call 04a98h		;9190
	ei			;9193
	ret			;9194
L_9195:
	call 04718h		;9195
	ld hl,00870h		;9198
	push bc			;919b
	push de			;919c
	ld bc,03f40h		;919d
	ld de,04142h		;91a0
	jr L_91B3		;91a3
L_91A5:
	call 04718h		;91a5
	ld hl,00868h		;91a8
	push bc			;91ab
	push de			;91ac
	ld bc,03b3ch		;91ad
	ld de,03d3eh		;91b0
L_91B3:
	call L_9987		;91b3
	pop de			;91b6
	pop bc			;91b7
	ret			;91b8
L_91B9:
	ld de,(0e39ah)		;91b9
	ld (0e267h),de		;91bd
	call L_9106		;91c1
	or a			;91c4
	jp z,L_91D5		;91c5
	xor a			;91c8
	ld ix,0e39ah		;91c9
	call 05b72h		;91cd
	ld hl,0e39ch		;91d0
	jr L_9245		;91d3
L_91D5:
	di			;91d5
	ld hl,L_91B9		;91d6
	call 04a98h		;91d9
	ei			;91dc
	ret			;91dd
L_91DE:
	ld de,(0e3a6h)		;91de
	ld (0e267h),de		;91e2
	call L_9106		;91e6
	or a			;91e9
	jp z,L_91FB		;91ea
	ld a,001h		;91ed
	ld ix,0e3a6h		;91ef
	call 05b72h		;91f3
	ld hl,0e3a8h		;91f6
	jr L_9245		;91f9
L_91FB:
	di			;91fb
	ld hl,L_91DE		;91fc
	call 04a98h		;91ff
	ei			;9202
	ret			;9203
L_9204:
	ld de,(0e3b2h)		;9204
	ld (0e267h),de		;9208
	call L_9106		;920c
	or a			;920f
	jp z,L_9221		;9210
	ld a,002h		;9213
	ld ix,0e3b2h		;9215
	call 05b72h		;9219
	ld hl,0e3b4h		;921c
	jr L_9245		;921f
L_9221:
	di			;9221
	ld hl,L_9204		;9222
	call 04a98h		;9225
	ei			;9228
	ret			;9229
L_922A:
	ld de,(0e3beh)		;922a
	ld (0e267h),de		;922e
	call L_9106		;9232
	or a			;9235
	jp z,L_9255		;9236
	ld a,008h		;9239
	ld ix,0e3beh		;923b
	call 05b72h		;923f
	ld hl,0e3c0h		;9242
L_9245:
	ld a,(0dab9h)		;9245
	ld c,a			;9248
	ld b,000h		;9249
	add hl,bc			;924b
	ld a,001h		;924c
	ld (hl),a			;924e
	ld a,001h		;924f
	call 058a2h		;9251
	ret			;9254
L_9255:
	di			;9255
	ld hl,L_922A		;9256
	call 04a98h		;9259
	ei			;925c
	ret			;925d
L_925E:
	ld a,(0e1a1h)		;925e
	call 0447dh		;9261

; ----------------------------------------------------------------------
; DATOS tabla_9264: Tabla en linea de 4 saltos (call de p02:9261): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x9264..0x926c  (8 bytes)
DATA_tabla_9264:
	defb 06ch,092h,0fah,092h,0b0h,092h,0dbh,092h	; 9264  l.......

; ======================================================================
; CODIGO 0x926c..0x93cd  (353 bytes)
; ======================================================================


L_926C:
	ld a,(0e1cdh)		;926c
	cp 003h		;926f
	jp nz,L_92FA		;9271
	ld a,00fh		;9274
	call 045dah		;9276
	ld de,(0a008h)		;9279
	call L_9323		;927d
	cp 0ffh		;9280
	jp z,L_92FA		;9282
	ld (0e3dah),hl		;9285
	ld a,020h		;9288
	call 045beh		;928a
	call 04718h		;928d
	ld hl,00868h		;9290
	call L_9319		;9293
	ld hl,00870h		;9296
	call L_9319		;9299
	ld a,001h		;929c
	ld (0e1a1h),a		;929e
	xor a			;92a1
	ld (0e1cdh),a		;92a2
	di			;92a5
	ld hl,L_935A		;92a6
	call 04a98h		;92a9
	ei			;92ac
	jp L_92FA		;92ad
L_92B0:
	call 04718h		;92b0
	ld hl,(0e3dah)		;92b3
	ld c,004h		;92b6
L_92B8:
	ld b,003h		;92b8
	push hl			;92ba
	push bc			;92bb
L_92BC:
	xor a			;92bc
	call 04559h		;92bd
	djnz L_92BC		;92c0
	pop bc			;92c2
	pop hl			;92c3
	ld de,00400h		;92c4
	xor a			;92c7
	sbc hl,de		;92c8
	dec c			;92ca
	jr nz,L_92B8		;92cb
	ld a,003h		;92cd
	ld (0e1a1h),a		;92cf
	ld a,(0dab1h)		;92d2
	cp 007h		;92d5
	jr z,L_92F5		;92d7
	jr L_92FA		;92d9
L_92DB:
	ld a,(0dab1h)		;92db
	cp 007h		;92de
	jr z,L_92F5		;92e0
	ld a,00fh		;92e2
	call 045dah		;92e4
	ld de,(0a00ah)		;92e7
	call L_9323		;92eb
	cp 0ffh		;92ee
	jr z,L_92FA		;92f0
	jp L_9303		;92f2
L_92F5:
	ld a,001h		;92f5
	ld (0e1d0h),a		;92f7
L_92FA:
	di			;92fa
	ld hl,0925eh		;92fb
	call 04a98h		;92fe
	ei			;9301
	ret			;9302
L_9303:
	ld a,01ah		;9303
	call 045beh		;9305
	ld a,001h		;9308
	ld (0dab0h),a		;930a
	ld a,005h		;930d
	ld bc,00000h		;930f
	ld de,00001h		;9312
	call 04d36h		;9315
	ret			;9318
L_9319:
	ld bc,02a2bh		;9319
	ld de,02c2dh		;931c
	call L_9987		;931f
	ret			;9322
L_9323:
	call L_934E		;9323
	ld a,(0c22dh)		;9326
	ld b,(hl)			;9329
	cp b			;932a
	jp c,L_934B		;932b
	inc hl			;932e
	ld b,(hl)			;932f
	cp b			;9330
	jp nc,L_934B		;9331
	inc hl			;9334
	ld a,(0c22ch)		;9335
	ld b,(hl)			;9338
	cp b			;9339
	jp c,L_934B		;933a
	inc hl			;933d
	ld b,(hl)			;933e
	cp b			;933f
	jp nc,L_934B		;9340
	inc hl			;9343
	ld d,(hl)			;9344
	inc hl			;9345
	ld e,(hl)			;9346
	ld h,d			;9347
	ld l,e			;9348
	xor a			;9349
	ret			;934a
L_934B:
	ld a,0ffh		;934b
	ret			;934d
L_934E:
	ld a,(0dab1h)		;934e
	dec a			;9351
	ld l,a			;9352
	ld h,000h		;9353
	add hl,hl			;9355
	add hl,hl			;9356
	add hl,hl			;9357
	add hl,de			;9358
	ret			;9359
L_935A:
	ld a,00fh		;935a
	call 045dah		;935c
	ld de,(0a008h)		;935f
	call L_934E		;9363
	ld de,00006h		;9366
	add hl,de			;9369
	ld a,010h		;936a
	ld b,(hl)			;936c
	inc hl			;936d
	ld c,(hl)			;936e
	ld h,0f0h		;936f
	ld ix,0c23ch		;9371
	call 04d36h		;9375
	ld a,002h		;9378
	ld bc,0110ch		;937a
	ld de,0f005h		;937d
	call 04abah		;9380
	xor a			;9383
	ld (0e3dch),a		;9384
	ld (0c193h),a		;9387
	ld a,(0c23ch)		;938a
	ld (0e3ddh),a		;938d
L_9390:
	ld a,(0c193h)		;9390
	cp 002h		;9393
	jp c,L_93A3		;9395
	ld a,0efh		;9398
	ld (0c23ch),a		;939a
	ld a,002h		;939d
	ld (0e1a1h),a		;939f
	ret			;93a2
L_93A3:
	ld a,(0e3dch)		;93a3
	inc a			;93a6
	ld (0e3dch),a		;93a7
	and 003h		;93aa
	jr nz,L_93B8		;93ac
	ld a,(0c23ch)		;93ae
	ld (0e3ddh),a		;93b1
	ld a,0efh		;93b4
	jr L_93BB		;93b6
L_93B8:
	ld a,(0e3ddh)		;93b8
L_93BB:
	ld (0c23ch),a		;93bb
	di			;93be
	ld hl,L_9390		;93bf
	call 04a98h		;93c2
	ei			;93c5
	ret			;93c6
L_93C7:
	ld a,(0daa6h)		;93c7
	call 0447dh		;93ca

; ----------------------------------------------------------------------
; DATOS tabla_93CD: Tabla en linea de 4 saltos (call de p02:93CA): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x93cd..0x93d5  (8 bytes)
DATA_tabla_93CD:
	defb 0d5h,093h,0dbh,093h,01ah,094h,078h,094h	; 93cd  ......x.

; ======================================================================
; CODIGO 0x93d5..0x93f2  (29 bytes)
; ======================================================================


L_93D5:
	ld a,0d8h		;93d5
	ld (0c294h),a		;93d7
	ret			;93da
L_93DB:
	ld a,004h		;93db
	ld (0e3d1h),a		;93dd
	ld a,0f8h		;93e0
	ld (0c296h),a		;93e2
	ld a,093h		;93e5
	ld (0c294h),a		;93e7
	ld a,(0dab9h)		;93ea
	sub 005h		;93ed
	call 0447dh		;93ef

; ----------------------------------------------------------------------
; DATOS tabla_93F2: Tabla en linea de 6 saltos (call de p02:93EF): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x93f2..0x93fe  (12 bytes)
DATA_tabla_93F2:
	defb 0feh,093h,0feh,093h,0feh,093h,0feh,093h,0feh,093h,002h,094h	; 93f2  ............

; ======================================================================
; CODIGO 0x93fe..0x944c  (78 bytes)
; ======================================================================


L_93FE:
	ld a,0fdh		;93fe
	jr L_9404		;9400
L_9402:
	ld a,020h		;9402
L_9404:
	ld (0c295h),a		;9404
	ld a,002h		;9407
	ld bc,01102h		;9409
	ld de,0f81ah		;940c
	call 04abah		;940f
	ld a,002h		;9412
	ld (0daa6h),a		;9414
	jp L_9491		;9417
L_941A:
	ld a,(0e390h)		;941a
	inc a			;941d
	ld (0e390h),a		;941e
	cp 002h		;9421
	jp c,L_9491		;9423
	xor a			;9426
	ld (0e390h),a		;9427
	ld a,r		;942a
	and 03fh		;942c
	cp 014h		;942e
	jr nz,L_9439		;9430
	ld a,r		;9432
	and 00eh		;9434
	ld (0e3d1h),a		;9436
L_9439:
	ld a,(0e3d1h)		;9439
	ld b,a			;943c
	ld a,(0c295h)		;943d
	sub b			;9440
	ld (0c295h),a		;9441
	ld a,(0dab9h)		;9444
	sub 005h		;9447
	call 0447dh		;9449

; ----------------------------------------------------------------------
; DATOS tabla_944C: Tabla en linea de 6 saltos (call de p02:9449): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x944c..0x9458  (12 bytes)
DATA_tabla_944C:
	defb 058h,094h,061h,094h,061h,094h,061h,094h,061h,094h,061h,094h	; 944c  X.a.a.a.a.a.

; ======================================================================
; CODIGO 0x9458..0x94a0  (72 bytes)
; ======================================================================


L_9458:
	ld a,(0c295h)		;9458
	and 07fh		;945b
	cp 038h		;945d
	jr L_946B		;945f
L_9461:
	ld a,(0c295h)		;9461
	bit 7,a		;9464
	jp nz,L_9491		;9466
	cp 006h		;9469
L_946B:
	jr nc,L_9491		;946b
	ld a,003h		;946d
	ld (0daa6h),a		;946f
	xor a			;9472
	ld (0e390h),a		;9473
	jr L_9491		;9476
L_9478:
	ld a,0d8h		;9478
	ld (0c294h),a		;947a
	ld a,(0e390h)		;947d
	inc a			;9480
	ld (0e390h),a		;9481
	cp 00ah		;9484
	jr c,L_9491		;9486
	xor a			;9488
	ld (0e390h),a		;9489
	ld a,001h		;948c
	ld (0daa6h),a		;948e
L_9491:
	di			;9491
	ld hl,093c7h		;9492
	call 04a98h		;9495
	ei			;9498
	ret			;9499
L_949A:
	ld a,(0daa7h)		;949a
	call 0447dh		;949d

; ----------------------------------------------------------------------
; DATOS tabla_94A0: Tabla en linea de 5 saltos (call de p02:949D): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x94a0..0x94aa  (10 bytes)
DATA_tabla_94A0:
	defb 0aah,094h,0b7h,094h,0e5h,094h,02dh,095h,05bh,095h	; 94a0  ......-.[.

; ======================================================================
; CODIGO 0x94aa..0x95ac  (258 bytes)
; ======================================================================


L_94AA:
	ld a,0d8h		;94aa
	ld (0c26ch),a		;94ac
	ld (0c270h),a		;94af
	xor a			;94b2
	ld (0c2b3h),a		;94b3
	ret			;94b6
L_94B7:
	ld de,(0e3cch)		;94b7
	ld (0c26ch),de		;94bb
	ld (0c270h),de		;94bf
	ld a,090h		;94c3
	ld (0c26eh),a		;94c5
	ld a,094h		;94c8
	ld (0c272h),a		;94ca
	ld a,002h		;94cd
	ld bc,01101h		;94cf
	ld de,09011h		;94d2
	call 04abah		;94d5
	ld a,002h		;94d8
	ld (0daa7h),a		;94da
	ld a,001h		;94dd
	ld (0c2b3h),a		;94df
	jp L_9578		;94e2
L_94E5:
	ld a,(0e3ceh)		;94e5
	inc a			;94e8
	ld (0e3ceh),a		;94e9
	cp 002h		;94ec
	jp nz,L_9578		;94ee
	xor a			;94f1
	ld (0e3ceh),a		;94f2
	ld a,082h		;94f5
	ld ix,0c26ch		;94f7
	call 04623h		;94fb
	or a			;94fe
	jp nz,L_950A		;94ff
	ld a,003h		;9502
	ld (0daa7h),a		;9504
	jp L_9578		;9507
L_950A:
	ld a,(0c26dh)		;950a
	cp 008h		;950d
	jr c,L_9525		;950f
	ld a,(0e3d1h)		;9511
	add a,080h		;9514
	ld b,a			;9516
	ld c,000h		;9517
	ld a,002h		;9519
	ld hl,0c26ch		;951b
	call 04c77h		;951e
	or a			;9521
	jp z,L_9578		;9522
L_9525:
	ld a,004h		;9525
	ld (0daa7h),a		;9527
	jp L_9574		;952a
L_952D:
	ld a,082h		;952d
	ld ix,0c26ch		;952f
	call 04623h		;9533
	or a			;9536
	jr z,L_9541		;9537
	ld a,002h		;9539
	ld (0daa7h),a		;953b
	jp L_9574		;953e
L_9541:
	ld a,002h		;9541
	ld bc,00008h		;9543
	ld hl,0c26ch		;9546
	call 04c77h		;9549
	ld a,(0c26ch)		;954c
	cp 0b0h		;954f
	jp c,L_9578		;9551
	ld a,004h		;9554
	ld (0daa7h),a		;9556
	jr L_9574		;9559
L_955B:
	ld a,0d8h		;955b
	ld (0c26ch),a		;955d
	ld (0c270h),a		;9560
	ld a,(0e3ceh)		;9563
	inc a			;9566
	ld (0e3ceh),a		;9567
	cp 00ah		;956a
	jp nz,L_9578		;956c
	ld a,001h		;956f
	ld (0daa7h),a		;9571
L_9574:
	xor a			;9574
	ld (0e3ceh),a		;9575
L_9578:
	ld a,(0e3e4h)		;9578
	cp 001h		;957b
	call z,L_98D2		;957d
	di			;9580
	ld hl,0949ah		;9581
	call 04a98h		;9584
	ei			;9587
	ret			;9588
L_9589:
	di			;9589
	ld hl,L_9589		;958a
	call 04a98h		;958d
	ei			;9590
	ld a,(0daa7h)		;9591
	cp 002h		;9594
	jp z,L_96B0		;9596
	cp 003h		;9599
	jp z,L_9707		;959b
	call 0418eh		;959e
	and 003h		;95a1
	cp 001h		;95a3
	ret nz			;95a5
	ld a,(0dab9h)		;95a6
	call 0447dh		;95a9

; ----------------------------------------------------------------------
; DATOS tabla_95AC: Tabla en linea de 6 saltos (call de p02:95A9): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x95ac..0x95b8  (12 bytes)
DATA_tabla_95AC:
	defb 0b8h,095h,0b8h,095h,0b8h,095h,0b8h,095h,01dh,096h,081h,096h	; 95ac  ............

; ======================================================================
; CODIGO 0x95b8..0x95c0  (8 bytes)
; ======================================================================


L_95B8:
	call 0418eh		;95b8
	and 003h		;95bb
	call 0447dh		;95bd

; ----------------------------------------------------------------------
; DATOS tabla_95C0: Tabla en linea de 4 saltos (call de p02:95BD): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x95c0..0x95c8  (8 bytes)
DATA_tabla_95C0:
	defb 0c8h,095h,0c9h,095h,0e5h,095h,001h,096h	; 95c0  ........

; ======================================================================
; CODIGO 0x95c8..0x9625  (93 bytes)
; ======================================================================


L_95C8:
	ret			;95c8
L_95C9:
	call L_97C9		;95c9
	or a			;95cc
	ret nz			;95cd
	ld a,(0e391h)		;95ce
	bit 0,a		;95d1
	ret nz			;95d3
	set 0,a		;95d4
	ld (0e391h),a		;95d6
	ld hl,01a10h		;95d9
	call L_96DB		;95dc
	ld bc,02034h		;95df
	jp L_968D		;95e2
L_95E5:
	call L_97CD		;95e5
	or a			;95e8
	ret nz			;95e9
	ld a,(0e391h)		;95ea
	bit 1,a		;95ed
	ret nz			;95ef
	set 1,a		;95f0
	ld (0e391h),a		;95f2
	ld hl,01a3ch		;95f5
	call L_96DB		;95f8
	ld bc,07834h		;95fb
	jp L_968D		;95fe
L_9601:
	call L_97D1		;9601
	or a			;9604
	ret nz			;9605
	ld a,(0e391h)		;9606
	bit 2,a		;9609
	ret nz			;960b
	set 2,a		;960c
	ld (0e391h),a		;960e
	ld hl,01a68h		;9611
	call L_96DB		;9614
	ld bc,0d034h		;9617
	jp L_968D		;961a
L_961D:
	call 0418eh		;961d
	and 003h		;9620
	call 0447dh		;9622

; ----------------------------------------------------------------------
; DATOS tabla_9625: Tabla en linea de 4 saltos (call de p02:9622): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x9625..0x962d  (8 bytes)
DATA_tabla_9625:
	defb 02dh,096h,02eh,096h,04ah,096h,066h,096h	; 9625  -...J.f.

; ======================================================================
; CODIGO 0x962d..0x9689  (92 bytes)
; ======================================================================


L_962D:
	ret			;962d
L_962E:
	call L_97C9		;962e
	or a			;9631
	ret nz			;9632
	ld a,(0e391h)		;9633
	bit 0,a		;9636
	ret nz			;9638
	set 0,a		;9639
	ld (0e391h),a		;963b
	ld hl,01a18h		;963e
	call L_96EF		;9641
	ld bc,03034h		;9644
	jp L_968D		;9647
L_964A:
	call L_97D5		;964a
	or a			;964d
	ret nz			;964e
	ld a,(0e391h)		;964f
	bit 1,a		;9652
	ret nz			;9654
	set 1,a		;9655
	ld (0e391h),a		;9657
	ld hl,01a38h		;965a
	call L_96EF		;965d
	ld bc,07034h		;9660
	jp L_968D		;9663
L_9666:
	call L_97D9		;9666
	or a			;9669
	ret nz			;966a
	ld a,(0e391h)		;966b
	bit 2,a		;966e
	ret nz			;9670
	set 2,a		;9671
	ld (0e391h),a		;9673
	ld hl,01a54h		;9676
	call L_96EF		;9679
	ld bc,0a834h		;967c
	jr $+14		;967f
L_9681:
	call 0418eh		;9681
	and 001h		;9684
	call 0447dh		;9686

; ----------------------------------------------------------------------
; DATOS tabla_9689: Tabla en linea de 2 saltos (call de p02:9686): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x9689..0x968d  (4 bytes)
DATA_tabla_9689:
	defb 02eh,096h,066h,096h	; 9689

; ======================================================================
; CODIGO 0x968d..0x970d  (128 bytes)
; ======================================================================


L_968D:
	ld a,001h		;968d
	ld (0c2b5h),a		;968f
	ld a,002h		;9692
	ld (0daa7h),a		;9694
	ld d,b			;9697
	ld e,c			;9698
	ld a,011h		;9699
	ld h,0c0h		;969b
	ld ix,0c28ch		;969d
	call 04d36h		;96a1
	ld a,002h		;96a4
	ld bc,01105h		;96a6
	ld de,0c019h		;96a9
	call 04abah		;96ac
	ret			;96af
L_96B0:
	ld a,(0e3e6h)		;96b0
	cp 001h		;96b3
	call z,L_98CF		;96b5
	ld a,(0c28ch)		;96b8
	cp 0a4h		;96bb
	jr nc,L_96CC		;96bd
	ld a,002h		;96bf
	ld bc,00012h		;96c1
	ld hl,0c28ch		;96c4
	call 04c77h		;96c7
	or a			;96ca
	ret z			;96cb
L_96CC:
	xor a			;96cc
	ld (0e392h),a		;96cd
	ld a,003h		;96d0
	ld (0daa7h),a		;96d2
	ld a,025h		;96d5
	call 045beh		;96d7
	ret			;96da
L_96DB:
	ld a,007h		;96db
	call 045dah		;96dd
	push hl			;96e0
	call 04fcdh		;96e1
	pop hl			;96e4
	push bc			;96e5
	push de			;96e6
	ld bc,00404h		;96e7
	ld de,00505h		;96ea
	jr L_9701		;96ed
L_96EF:
	ld a,007h		;96ef
	call 045dah		;96f1
	push hl			;96f4
	call 04fcdh		;96f5
	pop hl			;96f8
	push bc			;96f9
	push de			;96fa
	ld bc,03637h		;96fb
	ld de,03431h		;96fe
L_9701:
	call L_9987		;9701
	pop de			;9704
	pop bc			;9705
	ret			;9706
L_9707:
	ld a,(0e392h)		;9707
	call 0447dh		;970a

; ----------------------------------------------------------------------
; DATOS tabla_970D: Tabla en linea de 7 saltos (call de p02:970A): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x970d..0x971b  (14 bytes)
DATA_tabla_970D:
	defb 01bh,097h,028h,097h,028h,097h,030h,097h,035h,097h,035h,097h,03dh,097h	; 970d  ..(.(.0.5.5.=.

; ======================================================================
; CODIGO 0x971b..0x99aa  (655 bytes)
; ======================================================================


L_971B:
	ld a,002h		;971b
	ld bc,01106h		;971d
	ld de,0c019h		;9720
	call 04abah		;9723
	jr L_974F		;9726
L_9728:
	call L_9763		;9728
	call L_9785		;972b
	jr L_974F		;972e
L_9730:
	call L_9785		;9730
	jr L_974F		;9733
L_9735:
	call L_9774		;9735
	call L_9785		;9738
	jr L_974F		;973b
L_973D:
	ld a,0d8h		;973d
	ld (0c28ch),a		;973f
	ld (0c290h),a		;9742
	xor a			;9745
	ld (0c2b5h),a		;9746
	ld a,001h		;9749
	ld (0daa7h),a		;974b
	ret			;974e
L_974F:
	ld a,(0e392h)		;974f
	inc a			;9752
	ld (0e392h),a		;9753
	ld hl,0c28ch		;9756
	call L_9796		;9759
	ld hl,0c290h		;975c
	call L_9796		;975f
	ret			;9762
L_9763:
	ld a,(0c28ch)		;9763
	sub 006h		;9766
	ld (0c28ch),a		;9768
	ld a,(0c290h)		;976b
	sub 006h		;976e
	ld (0c290h),a		;9770
	ret			;9773
L_9774:
	ld a,(0c28ch)		;9774
	add a,006h		;9777
	ld (0c28ch),a		;9779
	ld a,(0c290h)		;977c
	add a,006h		;977f
	ld (0c290h),a		;9781
	ret			;9784
L_9785:
	ld a,(0c28dh)		;9785
	add a,006h		;9788
	ld (0c28dh),a		;978a
	ld a,(0c291h)		;978d
	sub 006h		;9790
	ld (0c291h),a		;9792
	ret			;9795
L_9796:
	push hl			;9796
	ld a,(0c22ch)		;9797
	ld b,(hl)			;979a
	ld l,a			;979b
	ld h,000h		;979c
	ld e,b			;979e
	ld d,000h		;979f
	xor a			;97a1
	sbc hl,de		;97a2
	ld a,l			;97a4
	bit 7,h		;97a5
	jr z,L_97AA		;97a7
	cpl			;97a9
L_97AA:
	pop hl			;97aa
	cp 00ch		;97ab
	ret nc			;97ad
	inc hl			;97ae
	ld a,(0c22dh)		;97af
	ld b,(hl)			;97b2
	ld l,a			;97b3
	ld h,000h		;97b4
	ld e,b			;97b6
	ld d,000h		;97b7
	xor a			;97b9
	sbc hl,de		;97ba
	ld a,l			;97bc
	bit 7,h		;97bd
	jr z,L_97C2		;97bf
	cpl			;97c1
L_97C2:
	cp 00ch		;97c2
	ret nc			;97c4
	call L_98CF		;97c5
	ret			;97c8
L_97C9:
	ld b,020h		;97c9
	jr L_97DB		;97cb
L_97CD:
	ld b,080h		;97cd
	jr L_97DB		;97cf
L_97D1:
	ld b,0d0h		;97d1
	jr L_97DB		;97d3
L_97D5:
	ld b,030h		;97d5
	jr L_97DB		;97d7
L_97D9:
	ld b,0b0h		;97d9
L_97DB:
	ld a,(0c22dh)		;97db
	and 0f0h		;97de
	cp b			;97e0
	jr z,L_97E6		;97e1
	ld a,001h		;97e3
	ret			;97e5
L_97E6:
	xor a			;97e6
	ret			;97e7
L_97E8:
	di			;97e8
	ld hl,L_97E8		;97e9
	call 04a98h		;97ec
	ei			;97ef
	ld a,(0daa5h)		;97f0
	cp 001h		;97f3
	jr z,L_9804		;97f5
	cp 003h		;97f7
	jp z,L_9831		;97f9
	call 0418eh		;97fc
	and 01fh		;97ff
	or a			;9801
	jr nz,L_9828		;9802
L_9804:
	ld a,001h		;9804
	ld (0c2b4h),a		;9806
	ld a,003h		;9809
	ld (0daa5h),a		;980b
	ld a,020h		;980e
	ld bc,0a679h		;9810
	ld h,0c0h		;9813
	ld ix,0c284h		;9815
	call 04d36h		;9819
	ld a,002h		;981c
	ld bc,01103h		;981e
	ld de,0c017h		;9821
	call 04abah		;9824
	ret			;9827
L_9828:
	ld a,(0e3e5h)		;9828
	cp 001h		;982b
	call z,L_98D2		;982d
	ret			;9830
L_9831:
	call 0418eh		;9831
	and 00fh		;9834
	or a			;9836
	ret nz			;9837
	ld a,001h		;9838
	ld (0c2b4h),a		;983a
	ld a,002h		;983d
	ld (0daa5h),a		;983f
	ld a,020h		;9842
	ld bc,0a586h		;9844
	ld h,0c0h		;9847
	ld ix,0c284h		;9849
	call 04d36h		;984d
	ld a,002h		;9850
	ld bc,01104h		;9852
	ld de,0c017h		;9855
	call 04abah		;9858
	ret			;985b
L_985C:
	ld bc,(0e38dh)		;985c
	ld de,(0e38dh)		;9860
	ld a,e			;9864
	add a,010h		;9865
	ld e,a			;9867
	ld a,032h		;9868
	ld h,020h		;986a
	ld ix,0c24ch		;986c
	call 04d36h		;9870
	ld a,005h		;9873
	ld bc,00c00h		;9875
	ld de,02009h		;9878
	call 04abah		;987b
	ld a,001h		;987e
	ld (0c2b1h),a		;9880
L_9883:
	ld a,(0e3e2h)		;9883
	cp 002h		;9886
	jr nc,L_98C6		;9888
	ld a,(0e1cdh)		;988a
	cp 003h		;988d
	jr z,L_98AB		;988f
	ld a,(0e3e2h)		;9891
	or a			;9894
	jr z,L_98BD		;9895
	cp 001h		;9897
	jr nz,L_98C6		;9899
	ld a,(0e1a1h)		;989b
	or a			;989e
	jr nz,L_98AB		;989f
	call L_9152		;98a1
	ld a,003h		;98a4
	ld (0e1cdh),a		;98a6
	jr L_98BD		;98a9
L_98AB:
	ld a,(0e3e2h)		;98ab
	cp 001h		;98ae
	jr nz,L_98BD		;98b0
	ld a,(0e1d0h)		;98b2
	or a			;98b5
	jr z,L_98BD		;98b6
	ld a,001h		;98b8
	ld (0dab0h),a		;98ba
L_98BD:
	di			;98bd
	ld hl,L_9883		;98be
	call 04a98h		;98c1
	ei			;98c4
	ret			;98c5
L_98C6:
	ld a,001h		;98c6
	ld (0daafh),a		;98c8
	ld (0daaeh),a		;98cb
	ret			;98ce
L_98CF:
	xor a			;98cf
	jr L_98D4		;98d0
L_98D2:
	ld a,001h		;98d2
L_98D4:
	ld (0e3deh),a		;98d4
	ld a,(0e1cch)		;98d7
	or a			;98da
	ret nz			;98db
	ld a,(0e1cbh)		;98dc
	or a			;98df
	ret nz			;98e0
	ld a,018h		;98e1
	call 045beh		;98e3
	ld a,001h		;98e6
	ld (0e1cch),a		;98e8
	ld a,(0e1b0h)		;98eb
	or a			;98ee
	jr nz,L_9916		;98ef
	push de			;98f1
	push ix		;98f2
	push iy		;98f4
	ld a,(0e1abh)		;98f6
	add a,01bh		;98f9
	ld c,a			;98fb
	ld b,000h		;98fc
	ld a,004h		;98fe
	ld de,00001h		;9900
	call 04abah		;9903
	ld hl,0c23ch		;9906
	ld b,004h		;9909
	call 07a7ch		;990b
	call 07429h		;990e
	pop iy		;9911
	pop ix		;9913
	pop de			;9915
L_9916:
	ld a,(0e1a6h)		;9916
	or a			;9919
	jr nz,L_9941		;991a
	ld a,001h		;991c
	call 05a04h		;991e
	ld a,(0e1cfh)		;9921
	or a			;9924
	jr nz,L_9941		;9925
	ld a,001h		;9927
	call 05a04h		;9929
	ld a,(0e3deh)		;992c
	or a			;992f
	jr nz,L_9941		;9930
	ld a,001h		;9932
	call 05a04h		;9934
	ld a,001h		;9937
	call 05a04h		;9939
	ld a,001h		;993c
	call 05a04h		;993e
L_9941:
	xor a			;9941
	ld (0c197h),a		;9942
	ret			;9945
L_9946:
	ld a,(0da9ah)		;9946
	or a			;9949
	ret z			;994a
	ld a,(0e398h)		;994b
	inc a			;994e
	and 003h		;994f
	ld (0e398h),a		;9951
	or a			;9954
	ret nz			;9955
	ld a,(0e397h)		;9956
	inc a			;9959
	ld (0e397h),a		;995a
	cp 010h		;995d
	jr z,L_997F		;995f
	and 001h		;9961
	jr z,L_9972		;9963
	xor a			;9965
	ld de,00700h		;9966
	call 04475h		;9969
	ld a,001h		;996c
	ld (0e399h),a		;996e
	ret			;9971
L_9972:
	ld a,077h		;9972
	ld de,00707h		;9974
	call 04475h		;9977
	xor a			;997a
	ld (0e399h),a		;997b
	ret			;997e
L_997F:
	xor a			;997f
	ld (0da9ah),a		;9980
	ld (0e397h),a		;9983
	ret			;9986
L_9987:
	ld a,b			;9987
	call 04559h		;9988
	ld a,c			;998b
	call 04559h		;998c
	ld bc,003f8h		;998f
	add hl,bc			;9992
	ld a,d			;9993
	call 04559h		;9994
	ld a,e			;9997
	call 04559h		;9998
	ret			;999b
L_999C:
	di			;999c
	ld hl,L_999C		;999d
	call 04a98h		;99a0
	ei			;99a3
	ld a,(0da95h)		;99a4
	call 0447dh		;99a7

; ----------------------------------------------------------------------
; DATOS tabla_99AA: Tabla en linea de 3 saltos (call de p02:99A7): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x99aa..0x99b0  (6 bytes)
DATA_tabla_99AA:
	defb 0b0h,099h,0b1h,099h,0dbh,099h	; 99aa

; ======================================================================
; CODIGO 0x99b0..0x9b22  (370 bytes)
; ======================================================================


L_99B0:
	ret			;99b0
L_99B1:
	xor a			;99b1
	ld (0e3d0h),a		;99b2
	ld de,000d2h		;99b5
	ld (0c24ch),de		;99b8
	ld (0c250h),de		;99bc
	ld a,090h		;99c0
	ld (0c24eh),a		;99c2
	ld a,094h		;99c5
	ld (0c252h),a		;99c7
	ld a,002h		;99ca
	ld bc,0110bh		;99cc
	ld de,09009h		;99cf
	call 04abah		;99d2
	ld a,002h		;99d5
	ld (0da95h),a		;99d7
	ret			;99da
L_99DB:
	ld hl,09b22h		;99db
	ld a,(0e3d0h)		;99de
	inc a			;99e1
	and 007h		;99e2
	ld (0e3d0h),a		;99e4
	or a			;99e7
	jr z,L_99FB		;99e8
	dec a			;99ea
	ld e,a			;99eb
	ld d,000h		;99ec
	add hl,de			;99ee
	ld b,008h		;99ef
	ld c,(hl)			;99f1
	ld a,002h		;99f2
	ld hl,0c24ch		;99f4
	call 04c77h		;99f7
	ret			;99fa
L_99FB:
	ld a,001h		;99fb
	ld (0da95h),a		;99fd
	ret			;9a00
L_9A01:
	ld iy,0def6h		;9a01
	ld a,(0def9h)		;9a05
	ld c,a			;9a08
	ld b,000h		;9a09
	ld ix,0defah		;9a0b
	add ix,bc		;9a0f
	ld a,007h		;9a11
	call 00141h		;9a13   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 7,a		;9a16
	jp z,L_9A97		;9a18
	bit 5,a		;9a1b
	jr nz,L_9A4B		;9a1d
	ld a,(0df1ah)		;9a1f
	or a			;9a22
	jr nz,L_9A4F		;9a23
	ld a,(0def9h)		;9a25
	or a			;9a28
	jr z,L_9A4B		;9a29
	dec a			;9a2b
	ld (0def9h),a		;9a2c
	inc a			;9a2f
	ld c,a			;9a30
	ld b,000h		;9a31
	ld hl,0def9h		;9a33
	add hl,bc			;9a36
	xor a			;9a37
	ld (hl),a			;9a38
	ld hl,(0def7h)		;9a39
	ld bc,00004h		;9a3c
	xor a			;9a3f
	sbc hl,bc		;9a40
	ld (0def7h),hl		;9a42
	ld a,001h		;9a45
	ld (0df1ah),a		;9a47
	ret			;9a4a
L_9A4B:
	xor a			;9a4b
	ld (0df1ah),a		;9a4c
L_9A4F:
	ld bc,03b02h		;9a4f
L_9A52:
	ld d,008h		;9a52
L_9A54:
	call L_9A9C		;9a54
	ld a,d			;9a57
	or a			;9a58
	jr z,L_9A89		;9a59
	ld a,b			;9a5b
	cp 041h		;9a5c
	jr c,L_9A85		;9a5e
	ld a,(0def9h)		;9a60
	or a			;9a63
	jr z,L_9A6C		;9a64
	ld a,(0df24h)		;9a66
	cp b			;9a69
	jr z,L_9A88		;9a6a
L_9A6C:
	call L_9AAF		;9a6c
	ld a,b			;9a6f
	ld (0df24h),a		;9a70
	ld (ix+000h),b		;9a73
	inc ix		;9a76
	ld a,(0def9h)		;9a78
	inc a			;9a7b
	ld (0def9h),a		;9a7c
	cp (iy+000h)		;9a7f
	jr nc,L_9A97		;9a82
	ret			;9a84
L_9A85:
	jp L_9A54		;9a85
L_9A88:
	ret			;9a88
L_9A89:
	inc c			;9a89
	ld a,006h		;9a8a
	cp c			;9a8c
	jp nz,L_9A52		;9a8d
	xor a			;9a90
	ld a,000h		;9a91
	ld (0df24h),a		;9a93
	ret			;9a96
L_9A97:
	xor a			;9a97
	ld (0def5h),a		;9a98
	ret			;9a9b
L_9A9C:
	ld a,d			;9a9c
	cp 008h		;9a9d
	jr nz,L_9AA9		;9a9f
	ld a,c			;9aa1
	call 00141h		;9aa2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
L_9AA5:
	rrca			;9aa5
	ld e,a			;9aa6
	jr nc,L_9AAE		;9aa7
L_9AA9:
	ld a,e			;9aa9
	inc b			;9aaa
	dec d			;9aab
	jr nz,L_9AA5		;9aac
L_9AAE:
	ret			;9aae
L_9AAF:
	push af			;9aaf
	push bc			;9ab0
	push de			;9ab1
	push hl			;9ab2
	push ix		;9ab3
	push iy		;9ab5
	ld e,b			;9ab7
	ld d,000h		;9ab8
	ld c,003h		;9aba
	call L_9B1A		;9abc
	ld hl,(0f920h)		;9abf
	add hl,de			;9ac2
	ld b,008h		;9ac3
	ld iy,0df1bh		;9ac5
L_9AC9:
	ld a,(0f91fh)		;9ac9
	push bc			;9acc
	call 0000ch		;9acd   ; BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;9ad0
	ld (iy+000h),a		;9ad1
	inc iy		;9ad4
	inc hl			;9ad6
	djnz L_9AC9		;9ad7
	ld hl,(0def7h)		;9ad9
	ld iy,0df1bh		;9adc
	ld b,008h		;9ae0
L_9AE2:
	push hl			;9ae2
	ld c,004h		;9ae3
L_9AE5:
	ld a,000h		;9ae5
	rlc (iy+000h)		;9ae7
	jr nc,L_9AEF		;9aeb
	or 0f0h		;9aed
L_9AEF:
	rlc (iy+000h)		;9aef
	jr nc,L_9AF7		;9af3
	or 00fh		;9af5
L_9AF7:
	call 00177h		;9af7   ; BIOS NWRVRM - Writes to VRAM like in WRTVRM (with 16-bit VRAM-address)
	inc hl			;9afa
	dec c			;9afb
	jr nz,L_9AE5		;9afc
	inc iy		;9afe
	pop hl			;9b00
	ld de,00080h		;9b01
	add hl,de			;9b04
	djnz L_9AE2		;9b05
	ld hl,(0def7h)		;9b07
	ld de,00004h		;9b0a
	add hl,de			;9b0d
	ld (0def7h),hl		;9b0e
	pop iy		;9b11
	pop ix		;9b13
	pop hl			;9b15
	pop de			;9b16
	pop bc			;9b17
	pop af			;9b18
	ret			;9b19
L_9B1A:
	dec c			;9b1a
	ret m			;9b1b
	sla e		;9b1c
	rl d		;9b1e
	jr L_9B1A		;9b20

; ----------------------------------------------------------------------
; DATOS tabla_9B22: Ocho bytes que p02:99DB recorre con el contador E3D0 (0-7)
;   0x9b22..0x9b2a  (8 bytes)
DATA_tabla_9B22:
	defb 084h,082h,081h,000h,001h,002h,004h,004h	; 9b22  ........

; ======================================================================
; CODIGO 0x9b2a..0x9b3b  (17 bytes)
; ======================================================================


L_9B2A:
	xor a			;9b2a
	ld (0c198h),a		;9b2b
L_9B2E:
	ld a,(0c198h)		;9b2e
	or a			;9b31
	jr z,L_9B2E		;9b32
	bit 0,a		;9b34
	jr z,L_9B2A		;9b36
	jp 04993h		;9b38

; ----------------------------------------------------------------------
; DATOS resto_9B3B: `ld b,5 / jr 9B49h`: otra espera de segundos como las de
;   p02:9B3F (50), 9B43 (8) y 9B47 (4); sin referencia: ningun operando del
;   codigo apunta aqui y el trazado no tiene puntos ciegos, asi que ningun
;   camino llega
;   0x9b3b..0x9b3f  (4 bytes)
DATA_resto_9B3B:
	defb 006h,005h,018h,00ah	; 9b3b

; ======================================================================
; CODIGO 0x9b3f..0x9b67  (40 bytes)
; ======================================================================


L_9B3F:
	ld b,032h		;9b3f
	jr L_9B49		;9b41
L_9B43:
	ld b,008h		;9b43
	jr L_9B49		;9b45
L_9B47:
	ld b,004h		;9b47
L_9B49:
	xor a			;9b49
	ld (0c193h),a		;9b4a
L_9B4D:
	xor a			;9b4d
	ld (0c198h),a		;9b4e
L_9B51:
	ld a,(0c193h)		;9b51
	cp b			;9b54
	jr z,L_9B64		;9b55
	ld a,(0c198h)		;9b57
	or a			;9b5a
	jr z,L_9B51		;9b5b
	bit 0,a		;9b5d
	jr z,L_9B4D		;9b5f
	jp 04993h		;9b61
L_9B64:
	ld a,0ffh		;9b64
	ret			;9b66

; ----------------------------------------------------------------------
; DATOS resto_9B67: Un byte (45h) entre el `ret` de p02:9B66 y la rutina de
;   p02:9B68; sin referencia: ningun operando del codigo apunta aqui y el
;   trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x9b67..0x9b68  (1 bytes)
DATA_resto_9B67:
	defb 045h	; 9b67

; ======================================================================
; CODIGO 0x9b68..0x9d59  (497 bytes)
; ======================================================================


L_9B68:
	ld de,0f200h		;9b68
	ld bc,00008h		;9b6b
	ldir		;9b6e
	ret			;9b70
L_9B71:
	xor a			;9b71
	ld (0f20bh),a		;9b72
	ld (0f20ah),a		;9b75
	ld (0f20ch),a		;9b78
	ld a,0ffh		;9b7b
	ld (0f20eh),a		;9b7d
	call L_9F00		;9b80
	call 00090h		;9b83   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement
	ret			;9b86
L_9B87:
	push af			;9b87
	push bc			;9b88
	push de			;9b89
	push hl			;9b8a
	push ix		;9b8b
	push iy		;9b8d
	ld l,a			;9b8f
	ld h,000h		;9b90
	add hl,hl			;9b92
	ex de,hl			;9b93
	ld ix,(0f200h)		;9b94
	add ix,de		;9b98
	ld l,(ix+000h)		;9b9a
	ld h,(ix+001h)		;9b9d
	push hl			;9ba0
	pop ix		;9ba1
	ld bc,00000h		;9ba3
	ld d,000h		;9ba6
L_9BA8:
	ld a,(hl)			;9ba8
	ld e,a			;9ba9
	and 00ch		;9baa
	jr nz,L_9BC4		;9bac
	ld a,e			;9bae
	call L_9F27		;9baf
	ld e,a			;9bb2
	ld iy,09ee0h		;9bb3
	add iy,de		;9bb7
	ld a,(iy+000h)		;9bb9
	or c			;9bbc
	ld c,a			;9bbd
	inc hl			;9bbe
	inc hl			;9bbf
	inc hl			;9bc0
	inc b			;9bc1
	jr nz,L_9BA8		;9bc2
L_9BC4:
	ld a,b			;9bc4
	or a			;9bc5
	jr z,L_9C0A		;9bc6
	ld a,c			;9bc8
	cpl			;9bc9
	ld e,a			;9bca
	ld a,(0f20bh)		;9bcb
	and e			;9bce
	ld (0f20bh),a		;9bcf
L_9BD2:
	ld a,(ix+000h)		;9bd2
	call L_9F27		;9bd5
	ld iy,0f20fh		;9bd8
	ld de,00022h		;9bdc
	or a			;9bdf
	jr z,L_9BE7		;9be0
L_9BE2:
	add iy,de		;9be2
	dec a			;9be4
	jr nz,L_9BE2		;9be5
L_9BE7:
	call L_9F11		;9be7
	ld a,(ix+001h)		;9bea
	ld (iy+008h),a		;9bed
	ld a,(ix+002h)		;9bf0
	ld (iy+009h),a		;9bf3
	ld a,0ffh		;9bf6
	ld (iy+000h),a		;9bf8
	inc ix		;9bfb
	inc ix		;9bfd
	inc ix		;9bff
	djnz L_9BD2		;9c01
	ld a,(0f20bh)		;9c03
	or c			;9c06
	ld (0f20bh),a		;9c07
L_9C0A:
	pop iy		;9c0a
	pop ix		;9c0c
	pop hl			;9c0e
	pop de			;9c0f
	pop bc			;9c10
	pop af			;9c11
	ret			;9c12
L_9C13:
	ld a,(0f20ch)		;9c13
	or a			;9c16
	jp nz,L_9D3F		;9c17
	ld a,(0f20bh)		;9c1a
	or a			;9c1d
	jp z,L_9D3F		;9c1e
	ld ix,0f20fh		;9c21
	ld e,001h		;9c25
	ld d,000h		;9c27
L_9C29:
	ld a,(0f20bh)		;9c29
	and e			;9c2c
	jp z,L_9D2C		;9c2d
	ld a,(ix+000h)		;9c30
	or a			;9c33
	jp z,L_9D2C		;9c34
L_9C37:
	ld a,(ix+001h)		;9c37
	or a			;9c3a
	jr nz,L_9C54		;9c3b
	ld h,(ix+009h)		;9c3d
	ld l,(ix+008h)		;9c40
	ld a,(hl)			;9c43
	and 0e0h		;9c44
	rrca			;9c46
	rrca			;9c47
	rrca			;9c48
	rrca			;9c49
	ld iy,09d59h		;9c4a
	call L_9F2D		;9c4e
	ld a,(hl)			;9c51
	jp (iy)		;9c52
L_9C54:
	ld a,(ix+013h)		;9c54
	or a			;9c57
	jr z,L_9C5F		;9c58
	call L_9F42		;9c5a
	jr L_9C6D		;9c5d
L_9C5F:
	ld a,(ix+005h)		;9c5f
	or a			;9c62
	call nz,L_9F84		;9c63
	ld a,(ix+004h)		;9c66
	or a			;9c69
	call nz,L_9F9F		;9c6a
L_9C6D:
	ld b,d			;9c6d
	srl b		;9c6e
	ld a,(0f20eh)		;9c70
	cp b			;9c73
	jp z,L_9CFB		;9c74
	ld a,b			;9c77
	ld (0f20eh),a		;9c78
	ld a,(ix+014h)		;9c7b
	or a			;9c7e
	jp nz,L_9CFB		;9c7f
	push de			;9c82
	ld e,000h		;9c83
	ld c,d			;9c85
	ld h,(ix+00fh)		;9c86
	ld l,(ix+00eh)		;9c89
	ld a,h			;9c8c
	or l			;9c8d
	jr z,L_9CE2		;9c8e
	ld a,(ix+010h)		;9c90
	call L_9FBA		;9c93
	add hl,bc			;9c96
	ld a,(ix+011h)		;9c97
	call L_9FBA		;9c9a
	add hl,bc			;9c9d
	ld c,d			;9c9e
	ld a,d			;9c9f
	and 006h		;9ca0
	ld e,l			;9ca2
	call 00093h		;9ca3   ; BIOS WRTPSG - Writes data to PSG-register
	cp 006h		;9ca6
	jr z,L_9CEC		;9ca8
	inc a			;9caa
	ld e,h			;9cab
	call 00093h		;9cac   ; BIOS WRTPSG - Writes data to PSG-register
	ld d,000h		;9caf
	ld a,(ix+017h)		;9cb1
	or a			;9cb4
	jr z,L_9CD1		;9cb5
	ld d,010h		;9cb7
	ld e,(ix+01ah)		;9cb9
	ld a,00dh		;9cbc
	call 00093h		;9cbe   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+018h)		;9cc1
	ld a,00bh		;9cc4
	call 00093h		;9cc6   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+019h)		;9cc9
	ld a,00ch		;9ccc
	call 00093h		;9cce   ; BIOS WRTPSG - Writes data to PSG-register
L_9CD1:
	ld a,(ix+015h)		;9cd1
	sub (ix+016h)		;9cd4
	jp p,L_9CDB		;9cd7
	xor a			;9cda
L_9CDB:
	and 00fh		;9cdb
	or d			;9cdd
	ld e,a			;9cde
	ld (ix+014h),d		;9cdf
L_9CE2:
	ld a,c			;9ce2
	srl a		;9ce3
	add a,008h		;9ce5
	call 00093h		;9ce7   ; BIOS WRTPSG - Writes data to PSG-register
	jr L_9CFA		;9cea
L_9CEC:
	ld e,09ch		;9cec
L_9CEE:
	ld a,007h		;9cee
	call 00093h		;9cf0   ; BIOS WRTPSG - Writes data to PSG-register
	ld c,004h		;9cf3
	ld d,000h		;9cf5
	jp L_9CD1		;9cf7
L_9CFA:
	pop de			;9cfa
L_9CFB:
	ld h,(ix+003h)		;9cfb
	ld l,(ix+002h)		;9cfe
	dec hl			;9d01
	ld a,h			;9d02
	or l			;9d03
	ld (ix+003h),h		;9d04
	ld (ix+002h),l		;9d07
	jp nz,L_9D2C		;9d0a
	ld a,(ix+005h)		;9d0d
	call L_9F56		;9d10
	ld a,(ix+004h)		;9d13
	call L_9F6D		;9d16
	ld a,(ix+021h)		;9d19
	ld (ix+003h),a		;9d1c
	ld a,(ix+020h)		;9d1f
	ld (ix+002h),a		;9d22
	xor a			;9d25
	ld (ix+001h),a		;9d26
	ld (ix+014h),a		;9d29
L_9D2C:
	ld bc,00022h		;9d2c
	add ix,bc		;9d2f
	sla e		;9d31
	inc d			;9d33
	ld a,d			;9d34
	cp 008h		;9d35
	jp nz,L_9C29		;9d37
	ld a,0ffh		;9d3a
	ld (0f20eh),a		;9d3c
L_9D3F:
	ret			;9d3f
L_9D40:
	ld a,0ffh		;9d40
	ld (0f20ch),a		;9d42
	ld e,0bfh		;9d45
	ld a,007h		;9d47
	call 00093h		;9d49   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9d4c
L_9D4D:
	ld e,0b8h		;9d4d
	ld a,007h		;9d4f
	call 00093h		;9d51   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;9d54
	ld (0f20ch),a		;9d55
	ret			;9d58

; ----------------------------------------------------------------------
; DATOS tabla_9D59: Tabla de 8 palabras que salta p02:9C52 (bytes de musica
;   por sus 3 bits altos): las palabras son destinos de salto (las sigue el
;   trazado)
;   0x9d59..0x9d69  (16 bytes)
DATA_tabla_9D59:
	defb 069h,09dh,069h,09dh,069h,09dh,069h,09dh,0adh,09dh,0adh,09dh,0adh,09dh,0eah,09dh	; 9d59  i.i.i.i.........

; ======================================================================
; CODIGO 0x9d69..0x9dca  (97 bytes)
; ======================================================================


L_9D69:
	ld b,000h		;9d69
	ld (ix+00eh),b		;9d6b
	ld (ix+00fh),b		;9d6e
	ld c,a			;9d71
	and 00ch		;9d72
	cp 00ch		;9d74
	jr z,L_9DA5		;9d76
	call L_9FC2		;9d78
	ld a,c			;9d7b
	ld b,c			;9d7c
	and 00fh		;9d7d
	add a,a			;9d7f
	ld c,a			;9d80
	ld a,b			;9d81
	ld b,000h		;9d82
	ld iy,09ee8h		;9d84
	add iy,bc		;9d88
	ld c,(iy+000h)		;9d8a
	ld b,(iy+001h)		;9d8d
	and 070h		;9d90
	jr z,L_9D9F		;9d92
	rrca			;9d94
	rrca			;9d95
	rrca			;9d96
	rrca			;9d97
L_9D98:
	srl b		;9d98
	rr c		;9d9a
	dec a			;9d9c
	jr nz,L_9D98		;9d9d
L_9D9F:
	ld (ix+00fh),b		;9d9f
	ld (ix+00eh),c		;9da2
L_9DA5:
	ld a,0ffh		;9da5
	ld (ix+001h),a		;9da7
	jp L_9ED6		;9daa
L_9DAD:
	sub 080h		;9dad
	ld c,a			;9daf
	ld b,000h		;9db0
	ld iy,(0f202h)		;9db2
	add iy,bc		;9db6
	ld a,(iy+000h)		;9db8
	ld (ix+002h),a		;9dbb
	ld (ix+003h),b		;9dbe
	ld (ix+020h),a		;9dc1
	ld (ix+021h),b		;9dc4
	jp L_9ED6		;9dc7

; ----------------------------------------------------------------------
; DATOS tabla_9DCA: Tabla de 16 palabras que salta p02:9DF6 (ordenes de musica
;   E0-FF): las palabras son destinos de salto (las sigue el trazado)
;   0x9dca..0x9dea  (32 bytes)
DATA_tabla_9DCA:
	defb 0f8h,09dh,006h,09eh,00fh,09eh,015h,09eh,02ah,09eh,031h,09eh,041h,09eh,052h,09eh	; 9dca  ........*.1.A.R.
	defb 076h,09eh,083h,09eh,095h,09eh,0a5h,09eh,0aeh,09eh,0b4h,09eh,0bah,09eh,0c0h,09eh	; 9dda  v...............

; ======================================================================
; CODIGO 0x9dea..0x9ee0  (246 bytes)
; ======================================================================


L_9DEA:
	and 00fh		;9dea
	add a,a			;9dec
	ld iy,09dcah		;9ded
	call L_9F2D		;9df1
	inc hl			;9df4
	ld a,(hl)			;9df5
	jp (iy)		;9df6
L_9DF8:
	ld (ix+005h),a		;9df8
	call L_9F56		;9dfb
	ld a,00fh		;9dfe
	ld (ix+015h),a		;9e00
	jp L_9ED6		;9e03
L_9E06:
	ld (ix+004h),a		;9e06
	call L_9F6D		;9e09
	jp L_9ED6		;9e0c
L_9E0F:
	ld (ix+016h),a		;9e0f
	jp L_9ED6		;9e12
L_9E15:
	ld (ix+01ah),a		;9e15
	inc hl			;9e18
	ld a,(hl)			;9e19
	ld (ix+019h),a		;9e1a
	inc hl			;9e1d
	ld a,(hl)			;9e1e
	ld (ix+018h),a		;9e1f
	ld a,010h		;9e22
	ld (ix+017h),a		;9e24
	jp L_9ED6		;9e27
L_9E2A:
	xor a			;9e2a
	ld (ix+017h),a		;9e2b
	jp L_9ED7		;9e2e
L_9E31:
	ld (ix+00fh),a		;9e31
	inc hl			;9e34
	ld a,(hl)			;9e35
	ld (ix+00eh),a		;9e36
	ld a,0ffh		;9e39
	ld (ix+001h),a		;9e3b
	jp L_9ED6		;9e3e
L_9E41:
	ld (ix+003h),a		;9e41
	ld (ix+021h),a		;9e44
	inc hl			;9e47
	ld a,(hl)			;9e48
	ld (ix+002h),a		;9e49
	ld (ix+020h),a		;9e4c
	jp L_9ED6		;9e4f
L_9E52:
	ld (ix+013h),a		;9e52
	inc hl			;9e55
	ld a,(hl)			;9e56
	ld (ix+002h),a		;9e57
	ld (ix+020h),a		;9e5a
	xor a			;9e5d
	ld (ix+003h),a		;9e5e
	ld (ix+021h),a		;9e61
	inc hl			;9e64
	ld a,(hl)			;9e65
	ld (ix+00fh),a		;9e66
	inc hl			;9e69
	ld a,(hl)			;9e6a
	ld (ix+00eh),a		;9e6b
	ld a,0ffh		;9e6e
	ld (ix+001h),a		;9e70
	jp L_9ED6		;9e73
L_9E76:
	ld (ix+01bh),a		;9e76
	inc hl			;9e79
	ld (ix+01dh),h		;9e7a
	ld (ix+01ch),l		;9e7d
	jp L_9ED7		;9e80
L_9E83:
	ld b,(ix+01bh)		;9e83
	dec b			;9e86
	jr z,L_9E8F		;9e87
	ld h,(ix+01dh)		;9e89
	ld l,(ix+01ch)		;9e8c
L_9E8F:
	ld (ix+01bh),b		;9e8f
	jp L_9ED7		;9e92
L_9E95:
	push hl			;9e95
	inc hl			;9e96
	inc hl			;9e97
	ld (ix+01fh),h		;9e98
	ld (ix+01eh),l		;9e9b
	pop hl			;9e9e
	call L_9F3C		;9e9f
	jp L_9ED7		;9ea2
L_9EA5:
	ld h,(ix+01fh)		;9ea5
	ld l,(ix+01eh)		;9ea8
	jp L_9ED7		;9eab
L_9EAE:
	call L_9F3C		;9eae
	jp L_9ED7		;9eb1
L_9EB4:
	ld (ix+010h),a		;9eb4
	jp L_9ED6		;9eb7
L_9EBA:
	ld (ix+012h),a		;9eba
	jp L_9ED6		;9ebd
L_9EC0:
	xor a			;9ec0
	ld (ix+000h),a		;9ec1
	ld (ix+001h),a		;9ec4
	ld (ix+015h),a		;9ec7
	ld a,e			;9eca
	and 0c0h		;9ecb
	jp z,L_9C6D		;9ecd
	push de			;9ed0
	ld e,0b8h		;9ed1
	jp L_9CEE		;9ed3
L_9ED6:
	inc hl			;9ed6
L_9ED7:
	ld (ix+009h),h		;9ed7
	ld (ix+008h),l		;9eda
	jp L_9C37		;9edd

; ----------------------------------------------------------------------
; DATOS musica_canales: Musica: el bit de cada canal (p02:9BB3, iy = 9EE0h +
;   canal)
;   0x9ee0..0x9ee8  (8 bytes)
DATA_musica_canales:
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; 9ee0  ..... @.

; ----------------------------------------------------------------------
; DATOS musica_notas: Musica: los periodos del PSG de las 12 notas de la
;   octava mas grave (p02:9D84; cada octava mas, un `srl b / rr c`)
;   0x9ee8..0x9f00  (24 bytes)
DATA_musica_notas:
	defb 05ch,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,002h,00ah,073h,009h,0ebh,008h	; 9ee8  \.....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h	; 9ef8  k.......

; ======================================================================
; CODIGO 0x9f00..0x9ffe  (254 bytes)
; ======================================================================


L_9F00:
	ld iy,0f20fh		;9f00
	ld de,00022h		;9f04
	ld b,008h		;9f07
L_9F09:
	call L_9F11		;9f09
	add iy,de		;9f0c
	djnz L_9F09		;9f0e
	ret			;9f10
L_9F11:
	push iy		;9f11
	push bc			;9f13
	xor a			;9f14
	ld b,022h		;9f15
L_9F17:
	ld (iy+000h),a		;9f17
	inc iy		;9f1a
	djnz L_9F17		;9f1c
	pop bc			;9f1e
	pop iy		;9f1f
	ld a,00fh		;9f21
	ld (iy+015h),a		;9f23
	ret			;9f26
L_9F27:
	and 083h		;9f27
	add a,a			;9f29
	ret nc			;9f2a
	inc a			;9f2b
	ret			;9f2c
L_9F2D:
	ld c,a			;9f2d
	ld b,000h		;9f2e
	add iy,bc		;9f30
	ld c,(iy+000h)		;9f32
	ld b,(iy+001h)		;9f35
	push bc			;9f38
	pop iy		;9f39
	ret			;9f3b
L_9F3C:
	ld c,(hl)			;9f3c
	inc hl			;9f3d
	ld b,(hl)			;9f3e
	inc hl			;9f3f
	add hl,bc			;9f40
	ret			;9f41
L_9F42:
	ld a,(ix+013h)		;9f42
	call L_9FBA		;9f45
	ld h,(ix+00fh)		;9f48
	ld l,(ix+00eh)		;9f4b
	add hl,bc			;9f4e
	ld (ix+00fh),h		;9f4f
	ld (ix+00eh),l		;9f52
	ret			;9f55
L_9F56:
	dec a			;9f56
	ret m			;9f57
	add a,a			;9f58
	ld iy,(0f206h)		;9f59
	call L_9F2D		;9f5d
	ld a,(iy+000h)		;9f60
	ld (ix+007h),a		;9f63
	ld (ix+00dh),b		;9f66
	ld (ix+00ch),c		;9f69
	ret			;9f6c
L_9F6D:
	dec a			;9f6d
	ret m			;9f6e
	add a,a			;9f6f
	ld iy,(0f204h)		;9f70
	call L_9F2D		;9f74
	ld a,(iy+000h)		;9f77
	ld (ix+006h),a		;9f7a
	ld (ix+00bh),b		;9f7d
	ld (ix+00ah),c		;9f80
	ret			;9f83
L_9F84:
	ld h,(ix+00dh)		;9f84
	ld l,(ix+00ch)		;9f87
	inc hl			;9f8a
	ld a,(hl)			;9f8b
	ld (ix+015h),a		;9f8c
	dec (ix+007h)		;9f8f
	ret nz			;9f92
	inc hl			;9f93
	ld a,(hl)			;9f94
	ld (ix+007h),a		;9f95
	ld (ix+00dh),h		;9f98
	ld (ix+00ch),l		;9f9b
	ret			;9f9e
L_9F9F:
	ld h,(ix+00bh)		;9f9f
	ld l,(ix+00ah)		;9fa2
	inc hl			;9fa5
	ld a,(hl)			;9fa6
	ld (ix+011h),a		;9fa7
	dec (ix+006h)		;9faa
	ret nz			;9fad
	inc hl			;9fae
	ld a,(hl)			;9faf
	ld (ix+006h),a		;9fb0
	ld (ix+00bh),h		;9fb3
	ld (ix+00ah),l		;9fb6
	ret			;9fb9
L_9FBA:
	ld c,a			;9fba
	ld b,0ffh		;9fbb
	and 080h		;9fbd
	ret nz			;9fbf
	ld b,a			;9fc0
	ret			;9fc1
L_9FC2:
	ld a,(ix+012h)		;9fc2
	or a			;9fc5
	ret z			;9fc6
	jp m,L_9FD8		;9fc7
	call L_9FF1		;9fca
L_9FCD:
	inc a			;9fcd
	cp 00ch		;9fce
	jr nz,L_9FD4		;9fd0
	inc c			;9fd2
	xor a			;9fd3
L_9FD4:
	djnz L_9FCD		;9fd4
	jr L_9FE6		;9fd6
L_9FD8:
	neg		;9fd8
	call L_9FF1		;9fda
L_9FDD:
	dec a			;9fdd
	jp p,L_9FE4		;9fde
	dec c			;9fe1
	ld a,00bh		;9fe2
L_9FE4:
	djnz L_9FDD		;9fe4
L_9FE6:
	sla c		;9fe6
	sla c		;9fe8
	sla c		;9fea
	sla c		;9fec
	or c			;9fee
	ld c,a			;9fef
	ret			;9ff0
L_9FF1:
	ld b,a			;9ff1
	ld a,c			;9ff2
	and 00fh		;9ff3
	srl c		;9ff5
	srl c		;9ff7
	srl c		;9ff9
	srl c		;9ffb
	ret			;9ffd

; ----------------------------------------------------------------------
; DATOS resto_9FFE: `3A FF`: el principio de un `ld a,(nnnn)` cortado por el
;   final del banco; sin referencia: ningun operando del codigo apunta aqui y
;   el trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x9ffe..0xa000  (2 bytes)
DATA_resto_9FFE:
	defb 03ah,0ffh	; 9ffe
