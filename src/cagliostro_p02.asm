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



; ----------------------------------------------------------------------
; El objeto de tipo 28 (p00:54E1): estado DAA6. Cuando Lupin esta quieto en el suelo con la X entre
; 40h y AFh, sale por la derecha un personaje (juego 14, patrones 80h, 1 de 16 cuadros) que va hacia
; la izquierda; al tocarlo, si Lupin tiene 30 de dinero (E16D, la loseta 30h del marcador) se los
; quita (sonido 1Dh) y suelta un objeto (de las clases 0-3, o 0-7 una vez de cada 4); si no, le quita
; un punto de CUP (sonido 1Fh).
; ----------------------------------------------------------------------
tarea_tipo_28:
	ld a,(0daa6h)		;8000   ; DAA6: si no esta en marcha, se encola
	or a			;8003
	jr z,$+22		;8004   ; en marcha: sigue
	di			;8006
	ld hl,tarea_tipo_28		;8007   ; a la cola
	call 04a98h		;800a   ; a la cola
	ei			;800d
	ld a,(0daa6h)		;800e   ; por el estado (tabla de detras)
	call 0447dh		;8011   ; por el estado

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
	ld (0c2b1h),a		;801b   ; casilla 1 libre...
	ld hl,0c24ch		;801e   ; sus 6 sprites
	ld b,006h		;8021
	call 07a7ch		;8023   ; ...y sus 6 sprites fuera
	ret			;8026
L_8027:
	call 0418eh		;8027   ; 1 de 16
	and 00fh		;802a
	cp 004h		;802c   ; 1 de 16
	ret nz			;802e
	ld a,(0c2b1h)		;802f   ; casilla 1 ocupada
	or a			;8032
	ret nz			;8033
	ld a,(0e1b0h)		;8034   ; Lupin en la escalera
	or a			;8037
	ret nz			;8038
	ld a,(0e1c0h)		;8039   ; Lupin cayendo
	or a			;803c
	ret nz			;803d
	ld a,(0c22dh)		;803e   ; X de Lupin >= 40h...
	cp 040h		;8041
	ret c			;8043   ; X < 40h: no
	and 07fh		;8044   ; ...y menos de B0h
	cp 030h		;8046
	ret nc			;8048   ; X >= B0h: no
	ld de,(0e250h)		;8049   ; su sitio (E250)
	ld (0e24ah),de		;804d   ; E24A = su sitio
	xor a			;8051
	ld (0e248h),a		;8052   ; E248 = 0 (hacia la izquierda)
	ld (0e24fh),a		;8055   ; E24F = 0: aun no ha dado nada
	ld (0e3e2h),a		;8058   ; sin choque
	ld iy,0e248h		;805b   ; su ficha
	ld ix,0c24ch		;805f   ; sus sprites
	ld bc,00e00h		;8063   ; cuadro 0Eh
	ld de,08009h		;8066   ; desde el patron 80h
	call 048ech		;8069   ; sus sprites y dibujos (p00:48EC)
	ld a,002h		;806c   ; estado 2
	ld (0daa6h),a		;806e   ; estado 2
	ld a,001h		;8071   ; casilla viva
	ld (0c2b1h),a		;8073   ; casilla viva
	ret			;8076
L_8077:
	ld a,(0e3e2h)		;8077   ; el choque
	call 0447dh		;807a   ; por el choque (tabla de detras)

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
	ld a,005h		;8089   ; anda 6 a la izquierda (B = 86h)
	ld bc,08600h		;808b   ; 6 a la izquierda
	ld hl,0c24ch		;808e   ; sus sprites
	call 04c77h		;8091   ; mueve
	or a			;8094
	jr z,L_809C		;8095   ; dentro
L_8097:
	xor a			;8097
	ld (0daa6h),a		;8098   ; se fue: estado 1
	ret			;809b
L_809C:
	ld a,(0c24dh)		;809c   ; cerca del borde izquierdo...
	cp 00ah		;809f   ; X < 0Ah: se va
	jr c,L_8097		;80a1
	ld a,(0e24ch)		;80a3   ; E24C: el paso (0 o 1)
	inc a			;80a6
	and 001h		;80a7
	ld (0e24ch),a		;80a9   ; E24C: el paso
	ld c,a			;80ac
	ld b,00eh		;80ad   ; juego 14 (B = 0Eh), cuadro C
	ld a,005h		;80af
	ld de,08009h		;80b1
	call 04abah		;80b4   ; el dibujo
	ret			;80b7
L_80B8:
	ld a,(0e24fh)		;80b8   ; ya dio algo
	or a			;80bb
	jr nz,L_8089		;80bc   ; ya dio: sigue andando
	ld c,01eh		;80be   ; 30...
	ld b,000h		;80c0
	ld hl,(0e16dh)		;80c2   ; ...de dinero
	xor a			;80c5
	sbc hl,bc		;80c6   ; dinero - 30
	jr nc,L_80DB		;80c8   ; los tiene
	ld a,(0e18bh)		;80ca   ; sin dinero, la CUP
	cp 001h		;80cd   ; sin CUP: nada
	jr c,L_8100		;80cf
	ld a,01fh		;80d1   ; el sonido 1Fh...
	call 045beh		;80d3   ; el sonido 1Fh
	call 05a59h		;80d6   ; ...y un punto menos de CUP
	jr L_8100		;80d9
L_80DB:
	ld a,01dh		;80db   ; el sonido 1Dh
	call 045beh		;80dd   ; el sonido 1Dh
	ld (0e16dh),hl		;80e0   ; el dinero - 30
	call 05976h		;80e3   ; al marcador
	ld hl,(0c258h)		;80e6   ; el objeto, donde el personaje
	ld (0e24ah),hl		;80e9   ; el objeto donde el...
	ld ix,0e24ah		;80ec
	call 0418eh		;80f0   ; 3 de cada 4, de las clases 0-3...
	and 003h		;80f3   ; 3 de 4
	or a			;80f5
	jr z,L_80FD		;80f6
	call 0418eh		;80f8   ; ...si no, 0-7
	and 007h		;80fb   ; clases 0-7
L_80FD:
	call 05b72h		;80fd   ; suelta
L_8100:
	ld a,001h		;8100   ; E24F = 1: ya
	ld (0e24fh),a		;8102   ; E24F = 1
	ret			;8105
L_8106:
	xor a			;8106
	ld (0daa6h),a		;8107   ; estado 1
L_810A:
	call hiere_lupin_fuerte		;810a   ; el arma especial
	ret			;810d

; ----------------------------------------------------------------------
; El objeto de tipo 6 (p00:52A8): estado DA98. Anda por el suelo (p01:79B2, ficha E1EF, casilla 1,
; juego 6) y a veces dispara (p02:81CA, sprites C264 y C2A4); se vuelve hacia Lupin. Con 4 golpes
; muere: objeto al azar y 200 puntos.
; ----------------------------------------------------------------------
tarea_tipo_6:
	ld a,(0da98h)		;810e   ; estado
	cp 001h		;8111
	jp z,L_8178		;8113   ; esperando
	ld ix,0c24ch		;8116   ; sus sprites
	ld iy,0e1efh		;811a   ; su ficha
	ld de,02009h		;811e   ; desde el patron 20h
	ld a,(0e3e2h)		;8121   ; el choque de la casilla 1
	ld (0e1f6h),a		;8124   ; E1F6 = el choque
	ld bc,00606h		;8127   ; 6 sprites, de 6 en 6
	ld a,004h		;812a   ; anda 4
	call 079b2h		;812c   ; anda
	call 0418eh		;812f   ; 1 de 4: dispara
	and 003h		;8132   ; 1 de 4
	call z,dispara_tipo_6		;8134
	ld a,(0e1f5h)		;8137   ; se fue
	cp 0eeh		;813a   ; se fue
	jr z,L_814E		;813c
	cp 004h		;813e   ; 4 golpes
	jr c,L_8169		;8140   ; menos de 4 golpes
	ld ix,0c258h		;8142   ; donde
	call 05ba1h		;8146   ; objeto al azar
	ld a,003h		;8149   ; 200 puntos
	call 058a2h		;814b   ; 200 puntos
L_814E:
	xor a			;814e
	ld (0c2b1h),a		;814f   ; casilla libre
	ld (0e3e2h),a		;8152   ; sin choque
	ld (0e1f5h),a		;8155
	ld (0e1efh),a		;8158
	inc a			;815b
	ld (0da98h),a		;815c   ; estado 1
	ld hl,0c24ch		;815f   ; fuera sus 6 sprites
	ld b,006h		;8162
	call 07a7ch		;8164   ; fuera
	jr L_816F		;8167
L_8169:
	ld hl,0e1efh		;8169   ; hacia Lupin
	call 07b6bh		;816c   ; mira hacia Lupin
L_816F:
	di			;816f
	ld hl,tarea_tipo_6		;8170   ; a la cola
	call 04a98h		;8173   ; a la cola
	ei			;8176
	ret			;8177
L_8178:
	ld a,(0c2b1h)		;8178   ; casilla ocupada
	or a			;817b
	jr nz,L_816F		;817c
	ld a,(0e1efh)		;817e   ; E1EF: cuenta
	inc a			;8181
	ld (0e1efh),a		;8182
	cp 003h		;8185   ; 3 cuadros
	jr c,L_816F		;8187   ; 3 cuadros
	ld hl,0e1f7h		;8189
	ld ix,0e1f1h		;818c   ; un sitio
	call 07a55h		;8190   ; un sitio
	or a			;8193
	jr nz,L_816F		;8194
	ld a,(0e1f2h)		;8196   ; mirando...
	bit 7,a		;8199   ; de que lado
	jr z,L_81A0		;819b
	xor a			;819d
	jr L_81A2		;819e
L_81A0:
	ld a,080h		;81a0
L_81A2:
	ld (0e1efh),a		;81a2
	ld c,a			;81a5
	ld iy,0e1efh		;81a6   ; su ficha
	ld ix,0c24ch		;81aa   ; sus sprites
	ld b,006h		;81ae
	ld de,02009h		;81b0   ; desde el patron 20h, cuadro 9
	call 048fdh		;81b3   ; sus sprites (p00:48FD)
	xor a			;81b6
	ld (0e1f1h),a		;81b7   ; la ficha a 0
	ld (0e1f2h),a		;81ba
	ld (0e1f4h),a		;81bd
	inc a			;81c0
	ld (0c2b1h),a		;81c1   ; casilla viva
	inc a			;81c4
	ld (0da98h),a		;81c5   ; estado 2
	jr L_816F		;81c8
dispara_tipo_6:
	ld a,(0c2b2h)		;81ca   ; el primer disparo (casilla 2)
	or a			;81cd
	jp nz,segundo_disparo		;81ce   ; ya hay uno: el segundo (casilla 8)
	call dibujo_disparar		;81d1   ; el dibujo de disparar
	ld hl,0c264h		;81d4   ; el primer disparo
	ld a,001h		;81d7
	ld (0c2b2h),a		;81d9   ; casilla 2 viva
	call apunta_disparo		;81dc   ; la direccion del disparo hacia Lupin (p02:82B3)
	ld (0e1fbh),a		;81df   ; E1FB y E1FC: el paso
	xor a			;81e2
	ld (0e1fch),a		;81e3
	ld h,038h		;81e6   ; patron 38h
	ld ix,0c264h		;81e8   ; su sprite
	call en_la_mano		;81ec   ; en la mano (p02:82A5)
tarea_disparo_1:
	ld a,(0e3e3h)		;81ef   ; el choque
	cp 001h		;81f2   ; toca a Lupin: se acaba
	jr z,L_821B		;81f4   ; toca: fuera
	cp 005h		;81f6   ; 5: se acaba
	jr z,L_821E		;81f8   ; 5: fuera
	ld a,(0e1fch)		;81fa   ; el paso + 1
	ld b,a			;81fd   ; avanza (p02:82C8)
	inc a			;81fe
	ld (0e1fch),a		;81ff
	xor a			;8202
	ld (0e201h),a		;8203   ; E201 = 0: el primero
	ld a,(0e1fdh)		;8206   ; su recta
	ld hl,0c264h		;8209
	call avanza_disparo		;820c   ; avanza
	or a			;820f
	jr nz,L_821E		;8210   ; se sale: se acaba
	di			;8212
	ld hl,tarea_disparo_1		;8213   ; a la cola
	call 04a98h		;8216   ; a la cola
	ei			;8219
	ret			;821a
L_821B:
	call hiere_lupin		;821b   ; el arma especial
L_821E:
	xor a			;821e
	ld (0c2b2h),a		;821f   ; casilla libre
	ld (0e3e3h),a		;8222   ; sin choque
	ld a,0d8h		;8225   ; fuera
	ld (0c264h),a		;8227   ; fuera
	ld (0c268h),a		;822a
	ret			;822d
dibujo_disparar:
	ld a,(0e1efh)		;822e   ; dibujo 3 + direccion del juego 6
	add a,003h		;8231   ; dibujo 3 + direccion...
	ld c,a			;8233
	ld b,006h		;8234
	ld a,006h		;8236
	ld de,02009h		;8238   ; ...del juego 6, 6 sprites desde el patron 20h
	call 04abah		;823b
	ret			;823e
segundo_disparo:
	ld a,(0c2b8h)		;823f   ; la casilla 8
	or a			;8242
	ret nz			;8243   ; casilla 8 ocupada: no
	ld de,02009h		;8244
	call dibujo_disparar		;8247
	ld hl,0c2a4h		;824a
	ld a,001h		;824d   ; casilla 8 viva
	ld (0c2b8h),a		;824f   ; casilla viva
	call apunta_disparo		;8252   ; la direccion
	ld (0e1fdh),a		;8255   ; E1FD = la recta
	xor a			;8258
	ld (0e1feh),a		;8259
	ld h,0a0h		;825c   ; patron A0h
	ld ix,0c2a4h		;825e   ; su sprite
	call en_la_mano		;8262
tarea_disparo_2:
	ld a,(0e3e9h)		;8265   ; el choque
	cp 001h		;8268   ; toca: fuera
	jr z,L_8292		;826a
	cp 005h		;826c   ; 5: fuera
	jr z,L_8295		;826e
	ld a,(0e1feh)		;8270
	ld b,a			;8273
	inc a			;8274
	ld (0e1feh),a		;8275
	ld a,001h		;8278   ; E201 = 1: el segundo
	ld (0e201h),a		;827a
	ld a,(0e1fdh)		;827d
	ld hl,0c2a4h		;8280
	call avanza_disparo		;8283   ; avanza
	or a			;8286
	jr nz,L_8295		;8287
	di			;8289
	ld hl,tarea_disparo_2		;828a   ; a la cola
	call 04a98h		;828d   ; a la cola
	ei			;8290
	ret			;8291
L_8292:
	call hiere_lupin		;8292   ; el arma especial
L_8295:
	xor a			;8295
	ld (0c2b8h),a		;8296   ; casilla libre
	ld (0e3e9h),a		;8299   ; sin choque
	ld a,0d8h		;829c   ; fuera
	ld (0c2a4h),a		;829e   ; fuera
	ld (0c2a8h),a		;82a1
	ret			;82a4
en_la_mano:
	ld a,(0c24ch)		;82a5   ; un sprite donde el que dispara
	ld c,a			;82a8
	ld a,(0c24dh)		;82a9   ; la X del que dispara
	ld b,a			;82ac
	ld a,020h		;82ad   ; dos sprites
	call 04d36h		;82af
	ret			;82b2
apunta_disparo:
	call 0418eh		;82b3   ; al azar 0-3: la inclinacion (0 nada)
	and 003h		;82b6
	or a			;82b8
	ret z			;82b9   ; 0: recto
	ld b,a			;82ba
	ld a,(0e1efh)		;82bb   ; segun hacia donde mira, +3
	bit 7,a		;82be   ; mirando a la izquierda: 1-3
	jr nz,L_82C6		;82c0
	ld a,b			;82c2
	add a,003h		;82c3   ; a la derecha: 4-6
	ret			;82c5
L_82C6:
	ld b,a			;82c6
	ret			;82c7

; ----------------------------------------------------------------------
; Avanza el disparo de HL (sprite de 4 bytes) un paso de su recta (C = el tipo de recta, 0-3,
; por la tabla de detras; B = el paso): las X e Y se suman o restan de uno en uno; vuelve con
; A = FFh si se sale de la pantalla.
; ----------------------------------------------------------------------
avanza_disparo:
	ld c,a			;82c8
	ld a,(hl)			;82c9   ; la Y
	bit 7,a		;82ca   ; Y con el bit 7
	jr z,L_82D4		;82cc
	and 07fh		;82ce   ; por debajo de E0h: se sale
	cp 060h		;82d0   ; por debajo: fuera
	jr nc,$+27		;82d2
L_82D4:
	inc hl			;82d4
	ld a,(hl)			;82d5   ; la X
	dec hl			;82d6   ; la X
	cp 003h		;82d7   ; por la izquierda: se sale
	jr c,$+20		;82d9
	cp 0f8h		;82db   ; por la derecha: se sale
	jr nc,$+16		;82dd
	ld a,c			;82df
	and 003h		;82e0   ; la recta, por la tabla de detras
	call 0447dh		;82e2   ; por la recta (tabla de detras)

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
	ld a,0ffh		;82ed   ; fuera
	ret			;82ef
L_82F0:
	ld a,b			;82f0   ; el paso/2
	srl a		;82f1   ; el paso/2
	cp 00ah		;82f3   ; desde 10: X 10 a la derecha
	jp nc,L_8365		;82f5
	cp 008h		;82f8   ; desde 8: 7
	jp nc,L_8368		;82fa
L_82FD:
	call 0447dh		;82fd   ; por la tabla de detras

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
	cp 001h		;8311   ; recta 1: arriba
	jr nz,L_8318		;8313
	inc (hl)			;8315   ; Y + 1
	jr L_8319		;8316
L_8318:
	dec (hl)			;8318   ; Y - 1
L_8319:
	dec hl			;8319   ; la Y
	ld a,b			;831a
	srl a		;831b   ; el paso/2
	cp 00ah		;831d   ; desde 10: X 10
	jp nc,L_8365		;831f
	cp 007h		;8322   ; desde 7: X 7
	jp nc,L_8368		;8324
	inc a			;8327   ; si no, X + paso/2 + 1...
	jr $-43		;8328
L_832A:
	inc hl			;832a
	cp 002h		;832b   ; recta 2
	jr nz,L_8332		;832d
	inc (hl)			;832f
	jr L_8333		;8330
L_8332:
	dec (hl)			;8332
L_8333:
	dec hl			;8333
	ld a,b			;8334
	srl a		;8335   ; el paso/2
	cp 009h		;8337
	jp nc,L_8365		;8339
	cp 006h		;833c
	jp nc,L_8368		;833e
	inc a			;8341
	inc a			;8342
	jr $-70		;8343
L_8345:
	inc hl			;8345
	cp 003h		;8346   ; recta 3
	jr nz,L_834D		;8348
	inc (hl)			;834a
	jr L_834E		;834b
L_834D:
	dec (hl)			;834d
L_834E:
	dec hl			;834e   ; la Y
	ld a,b			;834f
	srl a		;8350   ; el paso/2
	cp 00ah		;8352   ; desde 10
	jr nc,L_8365		;8354
	cp 006h		;8356   ; desde 6
	jr nc,L_8368		;8358
	inc a			;835a
	inc a			;835b
	jr $-95		;835c
L_835E:
	dec (hl)			;835e   ; X - 5
L_835F:
	dec (hl)			;835f
L_8360:
	dec (hl)			;8360
L_8361:
	dec (hl)			;8361
	dec (hl)			;8362
	jr L_8370		;8363
L_8365:
	inc (hl)			;8365   ; X + 10
	inc (hl)			;8366
	inc (hl)			;8367
L_8368:
	inc (hl)			;8368   ; X + 7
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
	ld a,(0e201h)		;8370   ; E201: el primero o el segundo disparo
	or a			;8373
	jr nz,L_8383		;8374   ; el segundo
	ld ix,0c264h		;8376   ; el primero (C264)
	ld iy,0e1ffh		;837a   ; el primero: su ficha
	ld de,0380fh		;837e
	jr L_838E		;8381
L_8383:
	ld ix,0c2a4h		;8383   ; el segundo (C2A4)
	ld iy,0e200h		;8387
	ld de,0a01fh		;838b   ; el segundo: su ficha
L_838E:
	ld a,(ix+000h)		;838e   ; el sprite de detras sigue al de delante
	ld (ix+004h),a		;8391   ; el sprite de detras con la Y...
	ld a,(ix+001h)		;8394
	ld (ix+005h),a		;8397   ; ...y la X del de delante
	ld a,(iy+000h)		;839a   ; el dibujo alterna (0/1)...
	inc a			;839d
	and 001h		;839e
	ld (iy+000h),a		;83a0   ; alterna
	add a,005h		;83a3   ; ...cuadro 5 o 6 del juego 6
	ld c,a			;83a5
	ld b,006h		;83a6
	ld a,006h		;83a8
	call 04abah		;83aa   ; a la VRAM
	xor a			;83ad
	ret			;83ae

; ----------------------------------------------------------------------
; El objeto de tipo 7 (p00:52C5): estado DA99. Sale (casilla 5, C28C, juego 7 patrones D0h) en el
; lado de la pantalla contrario a Lupin y corre por el suelo y las paredes (p02:88C2) dando saltitos
; al azar; un golpe lo mata (100 puntos) y vuelve a salir de su sitio de E234.
; ----------------------------------------------------------------------
tarea_tipo_7:
	ld a,(0da99h)		;83af
	cp 001h		;83b2   ; esperando
	jp z,L_8471		;83b4   ; esperando
	ld a,(0e3e6h)		;83b7   ; el choque
	call choque_tipo_7		;83ba   ; el choque
	ld a,(0e231h)		;83bd   ; E231: muerto
	or a			;83c0
	jp nz,tipo_7_muere		;83c1   ; muerto
	ld a,(0e230h)		;83c4   ; E230: hacia donde
	or a			;83c7
	jr nz,L_840D		;83c8   ; hacia la derecha
	jr L_83E7		;83ca
L_83CC:
	ld a,(0e19fh)		;83cc   ; E19F: quieto
	or a			;83cf
	jp nz,L_845E		;83d0
	ld a,(0e233h)		;83d3   ; su dibujo (E233 + 1)
	add a,001h		;83d6
	ld c,a			;83d8
	ld b,007h		;83d9
	ld de,0d019h		;83db
	ld a,002h		;83de
	call 04abah		;83e0   ; a la VRAM
	xor a			;83e3
	ld (0e230h),a		;83e4   ; E230 = 0
L_83E7:
	ld a,003h		;83e7
	ld ix,0c28ch		;83e9   ; lo de delante (p02:88C2)
	call mira_suelo		;83ed   ; mapa
	cp 002h		;83f0   ; suelo
	jr z,L_83F8		;83f2   ; suelo
	ld b,084h		;83f4   ; sin suelo: 4 a la izquierda
	jr L_841C		;83f6
L_83F8:
	ld a,(0e233h)		;83f8   ; da la vuelta
	add a,081h		;83fb
	ld c,a			;83fd
	ld b,007h		;83fe
	ld de,0d019h		;8400
	ld a,002h		;8403
	call 04abah		;8405   ; a la VRAM
	ld a,001h		;8408   ; E230 = 1
	ld (0e230h),a		;840a   ; E230 = 1
L_840D:
	ld a,083h		;840d
	ld ix,0c28ch		;840f
	call mira_suelo		;8413   ; lo de delante
	cp 002h		;8416   ; suelo
	jr z,L_83CC		;8418   ; suelo
	ld b,004h		;841a   ; 4 a la derecha
L_841C:
	ld a,(0e233h)		;841c   ; E233: el paso
	inc a			;841f
	and 001h		;8420
	ld (0e233h),a		;8422
	call 0418eh		;8425   ; a veces un salto (Y)
	and 001h		;8428   ; un salto al azar...
	add a,a			;842a
	add a,a			;842b
	or b			;842c   ; ...en Y
	ld b,a			;842d
	ld a,002h		;842e
	ld c,000h		;8430
	ld hl,0c28ch		;8432   ; sus 2 sprites
	call 04c77h		;8435   ; mueve
	ld a,(0c28dh)		;8438   ; su X
	bit 7,a		;843b   ; a la izquierda
	jr nz,L_8446		;843d
	cp 008h		;843f   ; por la izquierda...
	call c,vuelta_tipo_7		;8441   ; borde: vuelta
	jr L_844D		;8444
L_8446:
	and 07fh		;8446   ; ...o la derecha...
	cp 068h		;8448   ; borde derecho
	call nc,vuelta_tipo_7		;844a   ; ...da la vuelta
L_844D:
	ld de,0d019h		;844d   ; su dibujo por la X (p01:7D47, tabla 49A1)
	ld hl,049a1h		;8450   ; sus dibujos por la X
	ld b,007h		;8453
	ld a,(0e230h)		;8455
	ld c,a			;8458
	ld a,002h		;8459
	call 07d47h		;845b   ; a la VRAM
L_845E:
	di			;845e
	ld hl,tarea_tipo_7		;845f   ; a la cola
	call 04a98h		;8462   ; a la cola
	ei			;8465
	ret			;8466
vuelta_tipo_7:
	ld a,(0e230h)		;8467   ; E230 cambia de lado
	inc a			;846a
	and 001h		;846b
	ld (0e230h),a		;846d   ; E230 = 0/1
	ret			;8470
L_8471:
	ld a,(0c2b5h)		;8471   ; esperando: casilla 5 libre
	or a			;8474
	jp nz,L_845E		;8475   ; casilla ocupada
	ld a,001h		;8478   ; casilla viva
	ld (0c2b5h),a		;847a   ; casilla 5 viva
	ld a,(0e22fh)		;847d   ; su sitio (E22E)
	ld b,a			;8480
	ld a,(0e22eh)		;8481
	ld c,a			;8484
	ld de,00000h		;8485   ; la segunda fila en 0
	ld a,020h		;8488   ; dos sprites, patrones D0h
	ld ix,0c28ch		;848a
	ld h,0d0h		;848e
	call 04d36h		;8490   ; dos sprites (patrones D0h)
	ld a,002h		;8493   ; juego 7, cuadro 1
	ld bc,00701h		;8495
	ld de,0d019h		;8498
	call 04abah		;849b   ; a la VRAM
	ld a,002h		;849e   ; estado 2
	ld (0da99h),a		;84a0   ; estado 2
	xor a			;84a3
	ld (0e232h),a		;84a4
	ld (0e233h),a		;84a7
	jp L_845E		;84aa
tipo_7_muere:
	ld a,002h		;84ad   ; 100 puntos
	call 058a2h		;84af   ; 100 puntos
	xor a			;84b2
	ld (0e3e6h),a		;84b3   ; sin choque, casilla libre
	ld (0c2b5h),a		;84b6   ; casilla libre
	ld (0e231h),a		;84b9
	ld (0e232h),a		;84bc
	ld a,0d8h		;84bf   ; fuera
	ld (0c28ch),a		;84c1   ; fuera
	ld (0c290h),a		;84c4
	ld a,001h		;84c7   ; estado 1
	ld (0da99h),a		;84c9   ; estado 1
	ld de,(0e234h)		;84cc   ; sale otra vez desde E234
	ld (0e22eh),de		;84d0   ; E22E = su sitio
	jp L_845E		;84d4   ; a la cola
choque_tipo_7:
	call 0447dh		;84d7   ; por el choque (tabla de detras)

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
	call hiere_lupin		;84e6   ; el arma especial
L_84E9:
	ret			;84e9
L_84EA:
	ld a,001h		;84ea   ; E231 = 1: muerto
	ld (0e231h),a		;84ec   ; E231 = 1
	ret			;84ef

; ----------------------------------------------------------------------
; El disparo del tipo 12 (DA9C): sale hacia Lupin (p02:8566) y avanza 10 por cuadro por el
; suelo (p02:88C2) hasta chocar, salir o tocar.
; ----------------------------------------------------------------------
tarea_disparo_tipo_12:
	ld a,(0da9ch)		;84f0   ; DA9C: sin disparo
	or a			;84f3
	ret z			;84f4   ; sin disparo
	cp 001h		;84f5   ; 1: sale
	jp z,L_8566		;84f7   ; 1: sale
	cp 003h		;84fa   ; 3: a la izquierda
	jr z,L_850F		;84fc
	ld a,003h		;84fe   ; hacia la derecha: lo de delante
	ld ix,0c264h		;8500   ; lo de delante
	call mira_suelo		;8504
	cp 002h		;8507   ; pared
	jr z,$+63		;8509
	ld b,08ah		;850b   ; 10 a la izquierda
	jr L_851E		;850d
L_850F:
	ld a,083h		;850f   ; hacia la izquierda
	ld ix,0c264h		;8511   ; lo de delante
	call mira_suelo		;8515
	cp 002h		;8518   ; pared
	jr z,$+46		;851a
	ld b,00ah		;851c   ; 10 a la derecha
L_851E:
	ld a,002h		;851e
	ld c,000h		;8520
	ld hl,0c264h		;8522   ; su sprite
	call 04c77h		;8525   ; mueve
	or a			;8528
	jr nz,$+31		;8529   ; fuera de la pantalla
	ld a,(0c265h)		;852b   ; fuera de la pantalla: se acaba
	cp 002h		;852e   ; X < 2: fuera
	jr c,$+24		;8530
	cp 0ech		;8532   ; X >= ECh: fuera
	jr nc,$+20		;8534
	ld a,(0e3e3h)		;8536   ; por el choque (tabla de detras)
	call 0447dh		;8539   ; por el choque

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
	ld (0da9ch),a		;8549   ; DA9C = 0
	ld (0c2b2h),a		;854c   ; casilla 2 libre
	ld a,0d8h		;854f   ; fuera
	ld (0c264h),a		;8551   ; fuera
	ld (0c268h),a		;8554
	ret			;8557
L_8558:
	di			;8558
	ld hl,084f0h		;8559   ; a la cola
	call 04a98h		;855c   ; a la cola
	ei			;855f
	ret			;8560
L_8561:
	call hiere_lupin		;8561   ; el arma especial
	jr L_8548		;8564
L_8566:
	ld a,001h		;8566   ; sale: casilla 2 viva
	ld (0c2b2h),a		;8568   ; casilla 2 viva
	ld a,(0daa2h)		;856b   ; DAA2: desde el que lo lanza
	or a			;856e
	jr nz,L_8576		;856f
	ld a,(0c24dh)		;8571   ; desde C24D
	jr L_8579		;8574
L_8576:
	ld a,(0c26dh)		;8576   ; desde C26D
L_8579:
	ld b,a			;8579
	ld a,(0c22dh)		;857a   ; Lupin a un lado...
	cp b			;857d   ; Lupin a un lado...
	jr c,L_8586		;857e
	ld c,083h		;8580   ; ...a la izquierda: DA9C = 3
	ld a,003h		;8582
	jr L_858A		;8584
L_8586:
	ld c,003h		;8586   ; ...a la derecha: DA9C = 2
	ld a,002h		;8588
L_858A:
	ld (0da9ch),a		;858a
	ld a,004h		;858d   ; juego 8, cuadro (C)
	ld b,008h		;858f   ; juego 8
	ld de,0380fh		;8591
	call 04abah		;8594   ; a la VRAM
	ld hl,0c24ch		;8597   ; donde el que lo lanza (C24C o C27C)
	ld a,(0daa2h)		;859a
	or a			;859d
	jr z,L_85A3		;859e
	ld hl,0c27ch		;85a0   ; desde C27C
L_85A3:
	ld a,(hl)			;85a3   ; Y + 8
	add a,008h		;85a4   ; Y + 8
	ld (0c264h),a		;85a6
	ld (0c268h),a		;85a9
	inc hl			;85ac
	ld a,(hl)			;85ad
	ld (0c265h),a		;85ae   ; la X
	ld (0c269h),a		;85b1
	ld a,038h		;85b4   ; patrones 38h y 3Ch
	ld (0c266h),a		;85b6   ; patron 38h
	ld a,03ch		;85b9
	ld (0c26ah),a		;85bb   ; patron 3Ch
	ld a,(0daa2h)		;85be
	or a			;85c1
	jr z,L_85C9		;85c2
	ld a,0efh		;85c4   ; el segundo sprite oculto
	ld (0c268h),a		;85c6
L_85C9:
	jr L_8558		;85c9

; ----------------------------------------------------------------------
; La bala de Lupin (p01:752F): sale de la mano hacia donde mira y avanza hasta chocar con
; algo del mapa, con un enemigo o salirse (E1B7 = hay bala).
; ----------------------------------------------------------------------
tarea_bala:
	ld a,(0e1abh)		;85cb   ; E1B8 = hacia donde
	ld (0e1b8h),a		;85ce   ; E1B8 = hacia donde
	ld a,(0c22ch)		;85d1   ; a la altura de la mano
	sub 004h		;85d4   ; Y - 4
	ld (0c248h),a		;85d6
	ld a,(0c22dh)		;85d9
	ld (0c249h),a		;85dc   ; la X de Lupin
	ld a,014h		;85df   ; patron 14h
	ld (0c24ah),a		;85e1   ; patron 14h
	ld b,000h		;85e4
	ld a,(0e1b8h)		;85e6
	add a,014h		;85e9   ; 14h + direccion
	ld c,a			;85eb   ; juego 0, cuadro 14h + direccion
	ld a,004h		;85ec
	ld de,01408h		;85ee
	call 04abah		;85f1   ; a la VRAM
	ld a,001h		;85f4   ; DA9F = 1
	ld (0da9fh),a		;85f6   ; DA9F = 1
	ld (0e1b7h),a		;85f9   ; E1B7 = 1: hay bala
	xor a			;85fc
	ld (0e1b9h),a		;85fd   ; E1B9 = 1
avanza_bala:
	ld a,(0c249h)		;8600   ; la X de la bala
	bit 7,a		;8603   ; X con el bit 7
	jr z,L_860F		;8605
	and 07fh		;8607
	cp 067h		;8609   ; por la derecha: se acaba
	jr nc,L_864D		;860b   ; X >= E7h: fuera
	jr L_8613		;860d
L_860F:
	cp 006h		;860f   ; por la izquierda: se acaba
	jr c,L_864D		;8611   ; X < 6: fuera
L_8613:
	ld a,(0e1b8h)		;8613   ; 16 por cuadro hacia donde va
	add a,090h		;8616   ; 16 en X (90h + direccion)
	ld b,a			;8618
	ld c,000h		;8619
	ld a,001h		;861b
	ld hl,0c248h		;861d   ; la bala
	call 04c77h		;8620   ; mueve
	or a			;8623
	jr nz,L_864D		;8624   ; se sale
	ld a,(0dab1h)		;8626   ; en las fases 2 y 6 atraviesa las paredes
	cp 002h		;8629   ; fase 2
	jr z,L_863E		;862b
	cp 006h		;862d   ; fase 6
	jr z,L_863E		;862f
	ld ix,0c248h		;8631
	ld a,(0e1b8h)		;8635   ; delante
	call 04623h		;8638   ; el mapa: algo duro
	or a			;863b
	jr nz,L_864D		;863c   ; pared: fuera
L_863E:
	ld a,(0e1b9h)		;863e   ; E1B9 = 0: ha dado a alguien (p00:4897)
	or a			;8641
	jr nz,L_864D		;8642   ; dio a alguien: fuera
	di			;8644
	ld hl,avanza_bala		;8645   ; a la cola
	call 04a98h		;8648   ; a la cola
	ei			;864b
	ret			;864c
L_864D:
	ld a,0d8h		;864d   ; se acaba: fuera...
	ld (0c248h),a		;864f   ; fuera
	xor a			;8652
	ld (0e1b7h),a		;8653   ; ...E1B7 = 0, DA9F = 0
	ld (0da9fh),a		;8656   ; DA9F = 0
	ret			;8659

; ----------------------------------------------------------------------
; Los objetos de tipos 8 y 10 (p00:52EE): estado DA9B, casilla 1, juego 8 (patrones 20h).
; Sale de un sitio de E20B, anda hacia Lupin, salta (tabla 8972) y, en la fase 7, dispara (el
; disparo de p02:84F0) cuando esta a la altura de Lupin. Con E395 (el grande, tipo 10) aguanta mas:
; cuenta golpes en E209 hasta 8. Muerto: objeto al azar y 300 puntos.
; ----------------------------------------------------------------------
tarea_tipo_8:
	ld a,(0e19fh)		;865a   ; E19F: quieto
	or a			;865d
	jp nz,L_88B0		;865e   ; quieto
	ld a,(0dab1h)		;8661   ; fase 7...
	cp 007h		;8664   ; fase 7
	jr nz,L_8696		;8666
	ld a,(0e1cdh)		;8668   ; ...sin E1CD
	or a			;866b
	ret nz			;866c   ; con E1CD: no
	ld a,(0da9bh)		;866d   ; DA9B: el enemigo esta
	or a			;8670
	jr z,L_8696		;8671   ; el enemigo no esta
	ld a,(0da9ch)		;8673   ; sin disparo en marcha
	or a			;8676
	jp nz,L_8696		;8677   ; ya hay disparo
	ld a,(0c22ch)		;867a   ; a la altura de Lupin (filas de 8)...
	and 0f8h		;867d
	ld b,a			;867f
	ld a,(0c24ch)		;8680   ; la Y del enemigo
	and 0f8h		;8683
	cp b			;8685
	jp nz,L_8696		;8686   ; distinta: no
	ld a,001h		;8689   ; ...dispara
	ld (0da9ch),a		;868b   ; DA9C = 1: dispara
	di			;868e
	ld hl,084f0h		;868f   ; p02:84F0
	call 04a98h		;8692   ; a la cola
	ei			;8695
L_8696:
	ld a,(0da9bh)		;8696   ; por el estado (tabla de detras)
	call 0447dh		;8699   ; por el estado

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
	ld ix,0c254h		;86a8   ; muerto: objeto al azar...
	call 05ba1h		;86ac   ; objeto al azar
	ld a,004h		;86af   ; ...300 puntos
	call 058a2h		;86b1   ; 300 puntos
L_86B4:
	ld hl,0c24ch		;86b4   ; fuera sus 4 sprites
	ld b,004h		;86b7
	call 07a7ch		;86b9   ; fuera
	xor a			;86bc
	ld (0e3e2h),a		;86bd   ; sin choque, casilla libre
	ld (0e209h),a		;86c0   ; E209 = 0
	ld (0c2b1h),a		;86c3   ; casilla libre
	ld a,(0e395h)		;86c6   ; E395: el grande, no vuelve
	or a			;86c9
	jr nz,L_86DA		;86ca   ; el grande no vuelve
	ld a,001h		;86cc
	ld (0da9bh),a		;86ce   ; estado 1
L_86D1:
	di			;86d1
	ld hl,0865ah		;86d2   ; a la cola
	call 04a98h		;86d5   ; a la cola
	ei			;86d8
	ret			;86d9
L_86DA:
	ld a,002h		;86da
	ld (0e395h),a		;86dc   ; E395 = 2
	ret			;86df
L_86E0:
	ld a,(0e20fh)		;86e0   ; E20F: 18 cuadros
	inc a			;86e3
	ld (0e20fh),a		;86e4
	cp 012h		;86e7   ; 18 cuadros
	jr c,L_86D1		;86e9
	xor a			;86eb
	ld (0e20fh),a		;86ec
	ld a,(0c2b1h)		;86ef   ; casilla ocupada
	or a			;86f2
	jr nz,L_86D1		;86f3   ; casilla ocupada
	ld hl,0e20bh		;86f5   ; sus sitios
	ld ix,0e205h		;86f8
	call 07a55h		;86fc   ; un sitio
	ld a,(0c22dh)		;86ff   ; Lupin a un lado...
	ld b,a			;8702
	ld a,(0e206h)		;8703   ; Lupin a un lado...
	cp b			;8706
	jr c,L_870C		;8707
	xor a			;8709
	jr L_870E		;870a
L_870C:
	ld a,080h		;870c
L_870E:
	ld (0e203h),a		;870e   ; E203 = hacia donde
	ld c,a			;8711
	ld iy,0e203h		;8712   ; su ficha
	ld ix,0c24ch		;8716   ; sus sprites
	ld b,008h		;871a   ; cuadro 8, patron 20h
	ld de,02009h		;871c
	call 048dbh		;871f   ; sus sprites (p00:48DB)
	ld a,002h		;8722   ; estado 2
	ld (0da9bh),a		;8724   ; estado 2
	ld a,001h		;8727
	ld (0c2b1h),a		;8729   ; casilla viva
	xor a			;872c
	ld (0e204h),a		;872d   ; E204 = 1
	ld a,005h		;8730   ; E207 = 5 (el salto)
	ld (0e207h),a		;8732   ; E207 = 5
	ld a,(0e395h)		;8735
	or a			;8738
	jr nz,L_86D1		;8739   ; el grande, E207 = 0
	xor a			;873b
	ld (0e207h),a		;873c   ; E207 = 0 el grande
	jr L_86D1		;873f
L_8741:
	ld a,(0e395h)		;8741   ; cada 2 cuadros (o cada uno el grande)
	or a			;8744
	jr nz,L_8757		;8745   ; el grande
	ld a,(0e208h)		;8747
	inc a			;874a
	ld (0e208h),a		;874b
	cp 002h		;874e   ; cada 2 cuadros
	jp c,L_88B0		;8750
	xor a			;8753
	ld (0e208h),a		;8754
L_8757:
	call paso_de_salto		;8757   ; un paso del salto (p02:88CB)
	or a			;875a
	jr z,L_8764		;875b   ; un paso del salto
	ld a,(0e395h)		;875d   ; el grande sigue
	or a			;8760
	jp z,L_8827		;8761   ; el grande sigue
L_8764:
	ld a,(0e203h)		;8764
	add a,002h		;8767
	ld ix,0c254h		;8769   ; lo de delante
	call 04623h		;876d   ; lo de delante
	or a			;8770
	jp z,L_88B0		;8771   ; nada: se para
	ld a,(0c258h)		;8774   ; arriba del todo
	cp 030h		;8777   ; arriba
	jp c,L_88B0		;8779
	call al_suelo		;877c   ; al suelo (p02:8943)
	ld a,003h		;877f   ; estado 3
	ld (0da9bh),a		;8781   ; estado 3
	jp L_88B0		;8784
L_8787:
	ld b,002h		;8787   ; cada 2 cuadros (cada 1 el grande)
	ld a,(0e395h)		;8789   ; el grande, cada cuadro
	or a			;878c
	jr z,L_8791		;878d
	ld b,001h		;878f
L_8791:
	ld a,(0e208h)		;8791
	inc a			;8794
	ld (0e208h),a		;8795
	cp b			;8798   ; cada B cuadros
	jp c,L_88B0		;8799
	xor a			;879c
	ld (0e208h),a		;879d
	ld a,(0c22dh)		;87a0   ; hacia Lupin
	ld b,a			;87a3
	ld a,(0c24dh)		;87a4   ; la X del enemigo
	cp b			;87a7   ; Lupin a un lado...
	jr c,L_87AD		;87a8
	xor a			;87aa
	jr L_87AF		;87ab
L_87AD:
	ld a,080h		;87ad
L_87AF:
	ld (0e203h),a		;87af   ; E203 = hacia donde
	ld a,(0e3e2h)		;87b2   ; por el choque (tabla de detras)
	call 0447dh		;87b5   ; por el choque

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
	ld a,(0c22dh)		;87c4   ; a menos de 6 de Lupin en X: salta (p02:885A)
	ld b,a			;87c7
	ld a,(0c255h)		;87c8   ; la X del de abajo
	sub b			;87cb   ; menos la de Lupin...
	bit 7,a		;87cc
	jr z,L_87D1		;87ce
	cpl			;87d0   ; ...en valor absoluto
L_87D1:
	cp 006h		;87d1
	jp c,tipo_8_salta		;87d3   ; cerca: salta
	ld a,(0e203h)		;87d6
	ld ix,0c258h		;87d9   ; lo de delante
	call 04623h		;87dd   ; delante
	cp 002h		;87e0   ; pared
	jr z,L_8862		;87e2   ; pared: da la vuelta
	ld a,(0e203h)		;87e4
	add a,002h		;87e7
	ld ix,0c258h		;87e9
	call 04623h		;87ed   ; lo de delante abajo
	or a			;87f0
	jr z,L_8862		;87f1   ; sin suelo: da la vuelta
	ld a,(0e207h)		;87f3   ; el paso de andar (0-3)...
	inc a			;87f6
	and 003h		;87f7
	ld (0e207h),a		;87f9   ; el paso
	ld c,a			;87fc
	ld b,000h		;87fd
	ld hl,0896eh		;87ff   ; ...su dibujo de la tabla 896E
	add hl,bc			;8802
	ld c,(hl)			;8803   ; el dibujo
	ld a,(0e203h)		;8804
	add a,c			;8807
	ld c,a			;8808
	ld b,008h		;8809
	ld a,004h		;880b
	ld de,02009h		;880d   ; juego 8, desde el patron 20h
	call 04abah		;8810   ; a la VRAM
	ld a,(0e203h)		;8813
	add a,086h		;8816   ; anda 6
	ld b,a			;8818   ; anda
	ld c,000h		;8819
	ld a,004h		;881b
	ld hl,0c24ch		;881d   ; sus sprites
	call 04c77h		;8820   ; mueve
	or a			;8823
	jp z,L_86D1		;8824   ; dentro
L_8827:
	ld a,000h		;8827   ; se fue: estado 0
	ld (0da9bh),a		;8829   ; estado 0
	ld a,(0e395h)		;882c   ; el grande: muerto
	cp 001h		;882f   ; el grande
	jp nz,L_86D1		;8831
	jp L_86B4		;8834   ; muerto
tipo_8_herido_4:
	ld a,(0e209h)		;8837   ; 4 golpes mas
	add a,004h		;883a
	jr L_8847		;883c
tipo_8_herido_8:
	ld a,(0e209h)		;883e   ; 8 mas
	add a,008h		;8841
	jr L_8847		;8843
tipo_8_bomba:
	ld a,008h		;8845   ; 8: muerto
L_8847:
	ld (0e209h),a		;8847   ; E209 = golpes
	cp 008h		;884a   ; 8 golpes
	jp c,L_86D1		;884c   ; menos de 8
	ld a,005h		;884f   ; estado 5
	ld (0da9bh),a		;8851   ; estado 5
	jp L_86D1		;8854
L_8857:
	call hiere_lupin		;8857   ; el arma especial
tipo_8_salta:
	ld a,(0e203h)		;885a
	add a,080h		;885d   ; da la vuelta
	ld (0e203h),a		;885f   ; da la vuelta
L_8862:
	xor a			;8862
	ld (0e207h),a		;8863   ; E207 = 0: empieza el salto
	ld a,004h		;8866   ; estado 4
	ld (0da9bh),a		;8868   ; estado 4
	jp L_86D1		;886b
L_886E:
	call paso_de_salto		;886e   ; un paso del salto
	or a			;8871
	jr nz,L_88A4		;8872   ; sigue saltando
	ld a,(0c24ch)		;8874   ; arriba del todo: no
	cp 030h		;8877   ; arriba
	jp c,L_88B0		;8879
	ld a,(0e203h)		;887c
	add a,002h		;887f
	ld ix,0c258h		;8881   ; lo de delante
	call 04623h		;8885   ; delante
	or a			;8888
	jp z,L_88B0		;8889   ; nada
	ld a,(0e395h)		;888c
	cp 001h		;888f   ; el grande
	jp z,L_88B0		;8891
	call 0418eh		;8894   ; al azar, estado 2 o 3
	and 001h		;8897   ; 2 o 3 al azar
	add a,002h		;8899
	ld (0da9bh),a		;889b
	call al_suelo		;889e   ; al suelo
	jp L_88A8		;88a1
L_88A4:
	xor a			;88a4
	ld (0da9bh),a		;88a5   ; estado
L_88A8:
	ld a,(0e395h)		;88a8
	cp 001h		;88ab   ; el grande
	jp z,L_86B4		;88ad
L_88B0:
	ld a,(0e3e2h)		;88b0   ; por el choque (tabla de detras)
	call 0447dh		;88b3   ; por el choque

; ----------------------------------------------------------------------
; DATOS tabla_88B6: Tabla en linea de 6 saltos (call de p02:88B3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x88b6..0x88c2  (12 bytes)
DATA_tabla_88B6:
	defb 0d1h,086h,057h,088h,0d1h,086h,037h,088h,03eh,088h,045h,088h	; 88b6  ..W...7.>.E.

; ======================================================================
; CODIGO 0x88c2..0x890a  (72 bytes)
; ======================================================================


mira_suelo:
	call 04623h		;88c2   ; lo que hay en el mapa (p00:4623) y A = 1 si es 3 o mas (pared o suelo)
	cp 003h		;88c5
	ret c			;88c7   ; 0-2: libre
	ld a,001h		;88c8   ; A = 1: pared o suelo
	ret			;88ca
paso_de_salto:
	ld a,(0e207h)		;88cb   ; E207: el paso (hasta 9)
	cp 009h		;88ce   ; el paso, hasta 9
	jr nc,L_88D6		;88d0
	inc a			;88d2
	ld (0e207h),a		;88d3
L_88D6:
	dec a			;88d6
	ld e,a			;88d7
	ld d,000h		;88d8
	ld hl,08972h		;88da   ; su Y de la tabla 8972
	add hl,de			;88dd
	ld c,(hl)			;88de   ; la Y del paso
	ld a,(0e395h)		;88df   ; el grande, siempre igual
	or a			;88e2
	jr nz,$+48		;88e3   ; el grande: igual
	ld a,(0dab1h)		;88e5   ; fase 7, habitacion 0...
	cp 007h		;88e8   ; fase 7
	jr nz,L_88F2		;88ea
	ld a,(0dab9h)		;88ec   ; habitacion 0
	or a			;88ef
	jr z,L_8903		;88f0
L_88F2:
	call 0418eh		;88f2   ; ...o 1 de 4: salta mas lejos
	and 003h		;88f5
	cp 001h		;88f7   ; 1 de 4
	jr z,L_8903		;88f9
	ld a,(0e203h)		;88fb   ; 4 en X
	add a,084h		;88fe   ; 4 en X
	ld b,a			;8900
	jr $+34		;8901
L_8903:
	ld a,(0e203h)		;8903   ; 8 en X
	add a,088h		;8906   ; 8 en X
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
	ld a,(0e203h)		;8913   ; sin avanzar
	add a,080h		;8916   ; 0 en X
L_8918:
	ld b,a			;8918
	srl c		;8919   ; la Y: bit 6 de la tabla = hacia arriba
	bit 6,c		;891b   ; bit 6: arriba
	jr z,L_8923		;891d
	set 7,c		;891f
	res 6,c		;8921
L_8923:
	ld a,(0e207h)		;8923   ; desde el paso 7, si hay pared, sin X
	cp 007h		;8926   ; desde el paso 7
	jr c,L_893A		;8928
	ld a,(0e203h)		;892a
	ld ix,0c258h		;892d
	call 04623h		;8931   ; delante
	cp 002h		;8934
	jr nz,L_893A		;8936
	ld b,000h		;8938   ; pared: sin X
L_893A:
	ld a,004h		;893a
	ld hl,0c24ch		;893c   ; sus sprites
	call 04c77h		;893f   ; mueve
	ret			;8942
al_suelo:
	ld a,(0c24ch)		;8943   ; la Y redondeada a la fila de losetas (como p01:7266)
	sub 024h		;8946   ; Y - 24h, a multiplo de 8, + 24h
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
	ld h,020h		;8962   ; sus sprites en esa Y
	ld a,022h		;8964
	ld ix,0c24ch		;8966
	call 04d36h		;896a   ; sus sprites ahi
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



; ----------------------------------------------------------------------
; El objeto de tipo 9 (p00:530B): estado DA9D, casilla 3 (C270), juego 9.
; ----------------------------------------------------------------------
tarea_tipo_9:
	ld a,(0da9dh)		;897b
	cp 002h		;897e   ; en marcha...
	jr c,L_8989		;8980   ; esperando
	ld a,(0e19fh)		;8982   ; ...con E19F, quieto
	or a			;8985
	jp nz,L_8ABB		;8986   ; quieto
L_8989:
	ld a,(0da9dh)		;8989
	call 0447dh		;898c   ; por el estado (tabla de detras)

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
	ld ix,0c274h		;899b   ; muerto: objeto al azar...
	call 05ba1h		;899f
	ld a,002h		;89a2
	call 058a2h		;89a4   ; 100 puntos (A = 2)
L_89A7:
	ld hl,0c26ch		;89a7
	ld b,004h		;89aa   ; fuera sus 4 sprites
	call 07a7ch		;89ac
	xor a			;89af
	ld (0c2b3h),a		;89b0   ; casilla libre
	ld (0e3e4h),a		;89b3
	ld (0e217h),a		;89b6
	ld (0e211h),a		;89b9
	ld a,001h		;89bc
	ld (0da9dh),a		;89be   ; estado 1
L_89C1:
	di			;89c1
	ld hl,0897bh		;89c2   ; a la cola
	call 04a98h		;89c5
	ei			;89c8
	ret			;89c9
L_89CA:
	ld a,(0e211h)		;89ca   ; E211: 18 cuadros
	inc a			;89cd
	ld (0e211h),a		;89ce
	cp 012h		;89d1
	jr c,L_89C1		;89d3
	ld a,(0c2b3h)		;89d5   ; casilla 3 ocupada
	or a			;89d8
	jr nz,L_89C1		;89d9
	ld hl,0e219h		;89db
	ld ix,0e213h		;89de
	call 07a55h		;89e2   ; un sitio de E219
	ld a,(0c22dh)		;89e5   ; Lupin a un lado...
	ld b,a			;89e8
	ld a,(0e214h)		;89e9
	cp b			;89ec
	jr c,L_89F2		;89ed
	xor a			;89ef
	jr L_89F4		;89f0
L_89F2:
	ld a,080h		;89f2
L_89F4:
	ld (0e211h),a		;89f4   ; E211 = hacia donde
	ld c,a			;89f7
	ld iy,0e211h		;89f8   ; su ficha
	ld ix,0c26ch		;89fc   ; sus sprites
	ld b,009h		;8a00   ; cuadro 9
	ld de,04011h		;8a02   ; juego 9, desde el patron 40h
	call 048dbh		;8a05   ; sus sprites (juego 9)
	ld a,002h		;8a08   ; estado 2
	ld (0da9dh),a		;8a0a   ; estado 2
	ld a,001h		;8a0d   ; casilla viva
	ld (0c2b3h),a		;8a0f   ; casilla viva
	ld a,01bh		;8a12   ; el sonido 1Bh
	call 045beh		;8a14   ; el sonido 1Bh
	xor a			;8a17
	ld (0e215h),a		;8a18   ; E215 = E21D = 0
	ld (0e21dh),a		;8a1b   ; E21D = 0
	jp L_89C1		;8a1e
tipo_9_sale:
	ld hl,0e4b4h		;8a21   ; sube por la tabla de E4B4 (15 pasos de E215)
	ld a,(0e215h)		;8a24
	cp 00fh		;8a27   ; 15 pasos
	jp nc,L_8A3B		;8a29
	inc a			;8a2c
	ld (0e215h),a		;8a2d   ; E215 + 1
	dec a			;8a30
	ld e,a			;8a31
	ld d,000h		;8a32
	add hl,de			;8a34
	ld b,000h		;8a35
	ld c,(hl)			;8a37   ; la Y del paso
	jp L_8AB0		;8a38   ; mueve
L_8A3B:
	ld a,(0c22dh)		;8a3b   ; luego mira hacia Lupin...
	ld b,a			;8a3e
	ld a,(0c26dh)		;8a3f   ; Lupin a un lado...
	cp b			;8a42
	jr nc,L_8A48		;8a43
	xor a			;8a45
	jr L_8A4A		;8a46
L_8A48:
	ld a,080h		;8a48
L_8A4A:
	ld (0e211h),a		;8a4a   ; E211 = hacia donde
	ld a,003h		;8a4d   ; ...y al estado 3
	ld (0da9dh),a		;8a4f   ; estado 3
	xor a			;8a52
	ld (0e215h),a		;8a53   ; E215 = 0
	jp L_89C1		;8a56
L_8A59:
	ld a,(0e3e4h)		;8a59   ; por el choque (tabla de detras)
	call 0447dh		;8a5c   ; por el choque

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
	ld a,(0e21dh)		;8a6b   ; E21D: 10 pasos
	inc a			;8a6e
	ld (0e21dh),a		;8a6f   ; E21D + 1
	cp 00ah		;8a72   ; 10: estado 4
	jp nc,L_8AF4		;8a74
	ld a,(0e215h)		;8a77   ; el paso de andar (0-3)...
	inc a			;8a7a
	and 003h		;8a7b
	ld (0e215h),a		;8a7d   ; E215: 0-3
	ld c,a			;8a80
	ld b,000h		;8a81
	ld hl,0e4b0h		;8a83   ; ...su dibujo de E4B0
	add hl,bc			;8a86
	ld b,009h		;8a87
	ld a,(hl)			;8a89   ; el dibujo
	ld c,a			;8a8a
	ld a,(0e211h)		;8a8b
	add a,c			;8a8e   ; + direccion
	add a,080h		;8a8f
	ld c,a			;8a91
	ld a,004h		;8a92   ; a la VRAM
	ld de,04011h		;8a94
	call 04abah		;8a97   ; a la VRAM
	ld a,(0e211h)		;8a9a   ; anda 10
	add a,00ah		;8a9d   ; anda 10
	ld b,a			;8a9f
	ld c,000h		;8aa0
	ld a,004h		;8aa2
	ld hl,0c26ch		;8aa4   ; sus sprites
	call 04c77h		;8aa7   ; mueve
	or a			;8aaa
	jr nz,$+40		;8aab   ; se sale
	jp L_89C1		;8aad
L_8AB0:
	ld a,004h		;8ab0
	ld hl,0c26ch		;8ab2   ; sus sprites
	call 04c77h		;8ab5   ; mueve
	or a			;8ab8
	jr nz,$+26		;8ab9   ; se sale
L_8ABB:
	ld a,(0e3e4h)		;8abb   ; el choque
	call 0447dh		;8abe   ; por el choque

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
	call hiere_lupin		;8acd   ; el arma especial
	jp L_89C1		;8ad0
L_8AD3:
	xor a			;8ad3
	jr L_8AFA		;8ad4
tipo_9_herido_2:
	ld a,(0e217h)		;8ad6   ; 2 golpes mas
	add a,002h		;8ad9
	jr L_8AE2		;8adb
tipo_9_herido_4:
	ld a,(0e217h)		;8add   ; 4 mas
	add a,004h		;8ae0
L_8AE2:
	ld (0e217h),a		;8ae2   ; E217 = golpes
	cp 003h		;8ae5   ; 3 golpes: estado 5 (muerto)
	jp c,L_89C1		;8ae7   ; menos de 3
	ld a,005h		;8aea
	ld (0da9dh),a		;8aec   ; estado 5
	jr L_8AFA		;8aef
L_8AF1:
	call hiere_lupin		;8af1   ; hiere a Lupin
L_8AF4:
	xor a			;8af4
	ld (0e215h),a		;8af5   ; E215 = 0
	ld a,004h		;8af8   ; estado 4
L_8AFA:
	ld (0da9dh),a		;8afa   ; estado
	jp L_89C1		;8afd
tipo_9_cae:
	ld hl,0e4c4h		;8b00   ; cae por la tabla de E4C4 (16 pasos)
	ld a,(0e215h)		;8b03
	inc a			;8b06
	ld (0e215h),a		;8b07   ; E215 + 1
	cp 010h		;8b0a   ; 16 pasos
	jp nc,L_8AD3		;8b0c
	dec a			;8b0f
	ld e,a			;8b10
	ld d,000h		;8b11
	add hl,de			;8b13
	ld a,(0e211h)		;8b14   ; hacia donde
	add a,002h		;8b17
	ld b,a			;8b19
	ld c,(hl)			;8b1a   ; la Y
	ld a,(0c278h)		;8b1b   ; por debajo de C8h: se acaba
	cp 0c8h		;8b1e   ; abajo del todo
	jp nc,L_8AD3		;8b20
	jp L_8AB0		;8b23

; ----------------------------------------------------------------------
; El objeto de tipo 11 (p00:5328): estado DAA1. Algo cae del techo (juego 10 cuadros 0 y 1,
; C28C) en una X al azar con la Y de la tabla 49A5; al llegar abajo (paso 6) sale el grande (el tipo 10,
; E395 = 1) en una X al azar. Cada 20 segundos (E396) vuelve a caer otro.
; ----------------------------------------------------------------------
tarea_tipo_11:
	ld a,(0daa1h)		;8b26
	call 0447dh		;8b29   ; por el estado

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
	call 0418eh		;8b34   ; 1 de 8
	and 007h		;8b37   ; 1 de 8
	or a			;8b39
	jp nz,L_8BD8		;8b3a
	call 0418eh		;8b3d   ; X al azar (A0h + 0-63)
	and 03fh		;8b40   ; 0-63
	ld hl,000a0h		;8b42   ; + A0h
	ld e,a			;8b45
	ld d,000h		;8b46
	add hl,de			;8b48
	ld b,l			;8b49   ; B = X
	ld de,00010h		;8b4a
	add hl,de			;8b4d
	ld d,l			;8b4e   ; D = X + 16
	ld c,010h		;8b4f   ; Y 10h
	ld e,010h		;8b51
	ld a,022h		;8b53
	ld h,0a0h		;8b55
	ld ix,0c28ch		;8b57   ; sus sprites
	call 04d36h		;8b5b   ; dos sprites (patrones A0h)
	ld a,004h		;8b5e
	ld bc,00a00h		;8b60   ; juego 10, cuadro 0
	ld de,0a019h		;8b63
	call 04abah		;8b66   ; a la VRAM
	ld a,002h		;8b69   ; estado 2
	ld (0daa1h),a		;8b6b   ; estado 2
	xor a			;8b6e
	ld (0e393h),a		;8b6f   ; E393 = 0: el paso
L_8B72:
	ld a,(0e393h)		;8b72   ; el paso
	cp 00eh		;8b75   ; 14 pasos
	jp nc,L_8BAD		;8b77   ; 14: estado 3
	inc a			;8b7a
	ld (0e393h),a		;8b7b   ; E393 + 1
	cp 006h		;8b7e   ; en el 6...
	jr nz,L_8B90		;8b80   ; en el 6, el otro dibujo
	ld a,004h		;8b82
	ld bc,00a01h		;8b84   ; juego 10, cuadro 1
	ld de,0a019h		;8b87
	call 04abah		;8b8a   ; ...el otro dibujo
	ld a,(0e393h)		;8b8d
L_8B90:
	dec a			;8b90
	ld hl,049a5h		;8b91   ; la Y de la tabla 49A5
	ld e,a			;8b94
	ld d,000h		;8b95
	add hl,de			;8b97
	ld c,(hl)			;8b98   ; la Y
	ld b,08ch		;8b99   ; baja (C) y a la izquierda 12 (B = 8Ch)
	ld a,004h		;8b9b
	ld hl,0c28ch		;8b9d   ; sus sprites
	call 04c77h		;8ba0   ; mueve
	ld a,(0e393h)		;8ba3
	cp 006h		;8ba6   ; paso 6: sale el grande
	jr z,L_8BB4		;8ba8   ; 6: sale el grande
	jp L_8BD8		;8baa
L_8BAD:
	ld a,003h		;8bad   ; estado 3
	ld (0daa1h),a		;8baf   ; estado 3
	jr L_8BD8		;8bb2
L_8BB4:
	ld a,001h		;8bb4   ; E395 = 1, DA9B = 1, E396 = 0
	ld (0e395h),a		;8bb6
	ld (0da9bh),a		;8bb9
	ld (0e396h),a		;8bbc
	ld e,0f0h		;8bbf   ; en (F0h, 40h-5Fh al azar)
	ld a,r		;8bc1   ; Y al azar 40h-5Fh
	and 01fh		;8bc3
	add a,040h		;8bc5
	ld d,a			;8bc7
	ld (0e20bh),de		;8bc8   ; en E20B y E20D
	ld (0e20dh),de		;8bcc
	di			;8bd0
	ld hl,0865ah		;8bd1   ; su tarea (p02:865A)
	call 04a98h		;8bd4   ; la tarea del grande
	ei			;8bd7
L_8BD8:
	ld a,(0e395h)		;8bd8   ; E395 = 2 (el grande en marcha)...
	cp 002h		;8bdb   ; el grande en marcha
	jr nz,L_8BF6		;8bdd
	ld a,(0e396h)		;8bdf   ; ...a los 20 segundos...
	inc a			;8be2
	ld (0e396h),a		;8be3
	cp 014h		;8be6   ; 20 segundos
	jr nz,L_8BF6		;8be8
	ld a,001h		;8bea   ; ...otro (estado 1)
	ld (0daa1h),a		;8bec   ; estado 1
	xor a			;8bef
	ld (0e396h),a		;8bf0
	ld (0e393h),a		;8bf3
L_8BF6:
	di			;8bf6
	ld hl,08b26h		;8bf7   ; a la cola
	call 04a98h		;8bfa   ; a la cola
	ei			;8bfd
L_8BFE:
	ret			;8bfe

; ----------------------------------------------------------------------
; El objeto de tipo 12 (p00:533A): el jefe de la fase 7 (juego 11, 30 patrones). Tres grupos de
; cuatro sprites (C26C, C27C, C28C; casillas 3-6) en (C8h, 8Ch)... Estado DAA2: entra, anda hacia
; Lupin, a veces se para, dispara (el disparo de p02:84F0 sale de C27C); aguanta 36 golpes (E22D)
; por las casillas 4 y 5.
; ----------------------------------------------------------------------
tarea_tipo_12:
	ld a,(0daa2h)		;8bff   ; por el estado
	call 0447dh		;8c02   ; por el estado (tabla de detras)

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
	ld a,001h		;8c13   ; una espera
L_8C15:
	ld b,0ffh		;8c15   ; una espera
L_8C17:
	djnz L_8C17		;8c17
	dec a			;8c19
	jr nz,L_8C15		;8c1a
	jp L_8E3D		;8c1c
L_8C1F:
	ld a,(0e1a1h)		;8c1f   ; con E1A1 o E1CD, no esta
	or a			;8c22
	jp nz,L_8E3D		;8c23   ; E1A1: no esta
	ld a,(0e1cdh)		;8c26
	or a			;8c29
	jp nz,L_8E3D		;8c2a   ; el jefe ya muerto
	ld a,022h		;8c2d   ; las tres columnas de sprites: patrones 40h...
	ld bc,0c88ch		;8c2f   ; columna 1
	ld de,0d88ch		;8c32
	ld h,040h		;8c35
	ld ix,0c26ch		;8c37
	call 04d36h		;8c3b
	ld a,022h		;8c3e   ; ...50h...
	ld bc,0c89ch		;8c40   ; columna 2
	ld de,0d89ch		;8c43
	ld h,050h		;8c46
	ld ix,0c27ch		;8c48
	call 04d36h		;8c4c
	ld a,022h		;8c4f   ; ...60h
	ld bc,0c8ach		;8c51   ; columna 3
	ld de,0d8ach		;8c54
	ld h,060h		;8c57
	ld ix,0c28ch		;8c59
	call 04d36h		;8c5d
	ld a,00ch		;8c60   ; sus dibujos: juego 11, cuadro 0
	ld bc,00b00h		;8c62   ; juego 11, cuadro 0
	ld de,04011h		;8c65
	call 04abah		;8c68   ; a la VRAM
	xor a			;8c6b
	ld (0e22bh),a		;8c6c   ; E22B = 0
	ld a,001h		;8c6f
	ld (0c2b3h),a		;8c71   ; casillas 3-6 vivas
	ld (0c2b4h),a		;8c74   ; casillas 4-6
	ld (0c2b5h),a		;8c77
	ld (0c2b6h),a		;8c7a
	ld (0e22ah),a		;8c7d   ; E22A = 0
	ld a,002h		;8c80   ; estado 2
	ld (0daa2h),a		;8c82   ; estado 2
	jp L_8E3D		;8c85
L_8C88:
	ld a,(0e229h)		;8c88   ; cada 8 cuadros
	inc a			;8c8b
	and 007h		;8c8c   ; cada 8
	ld (0e229h),a		;8c8e
	or a			;8c91
	jp nz,L_8D58		;8c92   ; el resto: choques
	ld a,(0c22ch)		;8c95   ; Lupin en la parte de arriba (Y negativa no)...
	bit 7,a		;8c98   ; Lupin abajo
	jr nz,L_8CA4		;8c9a
L_8C9C:
	ld a,004h		;8c9c   ; ...estado 4
	ld (0daa2h),a		;8c9e   ; estado 4
	jp L_8E3D		;8ca1
L_8CA4:
	ld a,(0c22dh)		;8ca4   ; hacia Lupin (columnas de 32)
	and 0e0h		;8ca7   ; la columna de Lupin
	ld b,a			;8ca9
	ld a,(0c26dh)		;8caa
	and 0e0h		;8cad   ; la del jefe
	cp b			;8caf
	jr c,L_8CB5		;8cb0
	xor a			;8cb2
	jr L_8CB7		;8cb3
L_8CB5:
	ld a,080h		;8cb5   ; hacia la izquierda
L_8CB7:
	call 04498h		;8cb7   ; sin interrupcion del VDP
	call gira_jefe		;8cba   ; se vuelve (p02:8E4F)
	call 04490h		;8cbd   ; vuelve
	ld a,(0e22bh)		;8cc0   ; su dibujo
	ld c,a			;8cc3
	ld b,00bh		;8cc4   ; juego 11
	ld a,00ch		;8cc6
	ld de,04011h		;8cc8
	call 04abah		;8ccb   ; a la VRAM
	ld a,(0e22dh)		;8cce   ; E22D: golpes; con menos de 10...
	cp 00ah		;8cd1   ; 10 golpes o mas: anda
	jr nc,L_8CDF		;8cd3
	ld a,(0c26dh)		;8cd5   ; ...y X < 70h, estado 4
	cp 070h		;8cd8   ; X >= 70h: anda
	jr nc,L_8CDF		;8cda
	jp L_8C9C		;8cdc
L_8CDF:
	ld b,084h		;8cdf   ; anda 4 hacia donde mira
	ld a,(0e22bh)		;8ce1   ; 4 hacia donde mira
	add a,b			;8ce4
	ld b,a			;8ce5
	ld c,000h		;8ce6
	call mueve_jefe		;8ce8   ; mueve los 12 (p02:8E46)
	ld a,(0e3e5h)		;8ceb   ; los choques de las casillas 4 y 5
	ld b,a			;8cee
	ld a,(0e3e6h)		;8cef   ; los choques de 4 y 5
	or b			;8cf2
	or a			;8cf3
	jr z,L_8D0E		;8cf4
	cp 001h		;8cf6   ; 1: hiere a Lupin
	jr nz,L_8CFF		;8cf8
	call hiere_lupin		;8cfa   ; el arma especial
	jr L_8D0B		;8cfd
L_8CFF:
	ld a,(0e22dh)		;8cff   ; un golpe mas, hasta 36
	cp 024h		;8d02   ; 36: no mas
	jp nc,L_8E3D		;8d04
	inc a			;8d07
	ld (0e22dh),a		;8d08   ; E22D + 1
L_8D0B:
	jp L_8E3D		;8d0b
L_8D0E:
	ld a,(0c26dh)		;8d0e   ; X < 28h: estado 5
	cp 028h		;8d11   ; X < 28h
	jr nc,L_8D1D		;8d13
	ld a,005h		;8d15   ; estado 5
	ld (0daa2h),a		;8d17
	jp L_8E3D		;8d1a
L_8D1D:
	ld a,(0c26dh)		;8d1d   ; X >= C8h: se vuelve
	cp 0c8h		;8d20   ; X >= C8h
	jr c,L_8D2E		;8d22
	call 04498h		;8d24
	xor a			;8d27
	call gira_jefe		;8d28   ; se vuelve
	call 04490h		;8d2b
L_8D2E:
	ld a,(0e22ch)		;8d2e   ; el paso (0/1)
	inc a			;8d31
	and 001h		;8d32
	ld (0e22ch),a		;8d34   ; E22C: el paso
	ld c,a			;8d37
	ld a,(0e22bh)		;8d38
	add a,c			;8d3b
	ld c,a			;8d3c
	ld b,00bh		;8d3d
	ld a,00ch		;8d3f
	ld de,04011h		;8d41
	call 04abah		;8d44   ; a la VRAM
	call 0418eh		;8d47   ; 1 de 4: estado 3
	and 003h		;8d4a   ; 1 de 4
	or a			;8d4c
	jp nz,L_8E3D		;8d4d
	ld a,003h		;8d50   ; estado 3
	ld (0daa2h),a		;8d52
	jp L_8E3D		;8d55
L_8D58:
	ld a,(0e3e5h)		;8d58   ; los choques
	ld b,a			;8d5b
	ld a,(0e3e6h)		;8d5c   ; los choques
	or b			;8d5f
	or a			;8d60
	jp z,L_8E3D		;8d61
	cp 001h		;8d64
	jr nz,L_8D6D		;8d66
	call hiere_lupin		;8d68   ; hiere a Lupin
	jr L_8D79		;8d6b
L_8D6D:
	ld a,(0e22dh)		;8d6d
	cp 023h		;8d70   ; hasta 35
	jp nc,L_8E3D		;8d72
	inc a			;8d75
	ld (0e22dh),a		;8d76
L_8D79:
	jp L_8E3D		;8d79
L_8D7C:
	ld a,(0e22bh)		;8d7c   ; el dibujo de disparar (+2)
	add a,002h		;8d7f
	ld c,a			;8d81
	ld b,00bh		;8d82
	ld a,00ch		;8d84
	ld de,04011h		;8d86
	call 04abah		;8d89   ; a la VRAM
	ld a,(0da9ch)		;8d8c   ; sin disparo en marcha...
	or a			;8d8f
	jr nz,L_8D9F		;8d90
	ld a,001h		;8d92
	ld (0da9ch),a		;8d94   ; ...dispara (p02:84F0)
	di			;8d97
	ld hl,084f0h		;8d98
	call 04a98h		;8d9b
	ei			;8d9e
L_8D9F:
	ld a,002h		;8d9f   ; estado 2
	ld (0daa2h),a		;8da1   ; estado 2
	jp L_8E3D		;8da4
L_8DA7:
	ld a,(0e229h)		;8da7   ; cada 4 cuadros
	inc a			;8daa
	and 003h		;8dab   ; cada 4
	ld (0e229h),a		;8dad
	or a			;8db0
	jp nz,L_8E3D		;8db1
	ld a,(0c26dh)		;8db4   ; X >= C8h: estado 1
	cp 0c8h		;8db7   ; X >= C8h
	jp c,L_8DC4		;8db9
	ld a,001h		;8dbc
	ld (0daa2h),a		;8dbe   ; estado 1
	jp L_8E3D		;8dc1
L_8DC4:
	ld bc,00400h		;8dc4   ; anda 4 a la derecha
	call mueve_jefe		;8dc7   ; 4 a la derecha
	ld a,(0e22ah)		;8dca   ; E22A: pasos
	inc a			;8dcd
	ld (0e22ah),a		;8dce   ; E22A
	or a			;8dd1
	jp nz,L_8D2E		;8dd2
	ld a,002h		;8dd5
	ld (0daa2h),a		;8dd7
	jp L_8D2E		;8dda
L_8DDD:
	ld a,006h		;8ddd   ; estado 6: muere
	ld (0daa2h),a		;8ddf   ; estado 6
	xor a			;8de2
	ld (0e22ah),a		;8de3
	jp L_8E3D		;8de6
L_8DE9:
	ld a,(0e22ah)		;8de9   ; 12 pasos de parpadeo
	cp 00ch		;8dec   ; 12 pasos
	jr nc,L_8E24		;8dee
	inc a			;8df0
	ld (0e22ah),a		;8df1
	call 04498h		;8df4   ; sin interrupcion del VDP
	ld a,(0e22ah)		;8df7
	bit 0,a		;8dfa   ; a la vez si, a la vez no...
	jr z,L_8E14		;8dfc   ; uno si, uno no
	ld a,(0e22bh)		;8dfe
	add a,080h		;8e01
	call cambia_lado_jefe		;8e03   ; ...cambia de lado
	ld a,(0e22bh)		;8e06
	ld c,a			;8e09
	ld b,00bh		;8e0a
	ld a,00ch		;8e0c
	ld de,04011h		;8e0e   ; a la VRAM
	call 04abah		;8e11
L_8E14:
	ld bc,00004h		;8e14   ; baja 4
	ld hl,0c26ch		;8e17   ; los 12
	ld a,00ch		;8e1a
	call 04c77h		;8e1c   ; bajan 4
	call 04490h		;8e1f   ; vuelve la interrupcion
	jr L_8E3D		;8e22
L_8E24:
	ld hl,0c26ch		;8e24   ; fuera los 12 sprites
	ld b,00ch		;8e27
	call 07a7ch		;8e29   ; fuera
	call L_917B		;8e2c   ; p02:917B
	ld a,006h		;8e2f   ; 5000 puntos
	call 058a2h		;8e31
	ld a,001h		;8e34   ; E1CD = 1: el jefe esta muerto
	ld (0e1cdh),a		;8e36
	xor a			;8e39
	ld (0daa2h),a		;8e3a   ; estado 1
L_8E3D:
	di			;8e3d
	ld hl,08bffh		;8e3e   ; a la cola
	call 04a98h		;8e41   ; a la cola
	ei			;8e44
	ret			;8e45
mueve_jefe:
	ld hl,0c26ch		;8e46   ; los 12 sprites
	ld a,00ch		;8e49
	call 04c77h		;8e4b   ; mueve
	ret			;8e4e
gira_jefe:
	ld b,a			;8e4f   ; si cambia de lado (A con el bit 7)...
	ld a,(0e22bh)		;8e50
	cp b			;8e53   ; el mismo lado: nada
	ret z			;8e54
	ld a,b			;8e55
cambia_lado_jefe:
	ld (0e22bh),a		;8e56   ; E22B = el lado
	ld ix,0c26eh		;8e59   ; cambia los patrones de las columnas 1 y 3 (espejo)
	ld iy,0c276h		;8e5d   ; columna 1 con columna 3
	ld de,00004h		;8e61
	ld c,003h		;8e64   ; 3 filas...
L_8E66:
	ld b,002h		;8e66   ; ...de 2 sprites
L_8E68:
	ld h,(ix+000h)		;8e68   ; H = el patron de la columna 1
	ld l,(iy+000h)		;8e6b   ; L = el de la 3
	ld (ix+000h),l		;8e6e   ; cambiados
	ld (iy+000h),h		;8e71
	add ix,de		;8e74
	add iy,de		;8e76
	djnz L_8E68		;8e78   ; los 2 sprites de la fila
	add ix,de		;8e7a   ; la fila siguiente
	add ix,de		;8e7c
	add iy,de		;8e7e
	add iy,de		;8e80
	dec c			;8e82
	jr nz,L_8E66		;8e83   ; 3 filas
	ret			;8e85

; ----------------------------------------------------------------------
; El objeto de tipo 0 (p00:520E): una espera en cada cuadro, mas larga cuanto mayor es E1A2 (la D
; de la lista): hace que la habitacion vaya mas despacio.
; ----------------------------------------------------------------------
tarea_tipo_0:
	ld a,(0e1a2h)		;8e86   ; por E1A2 (tabla de detras)
	call 0447dh		;8e89   ; por E1A2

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
	ld a,001h		;8e98   ; 1
	jr L_8EAA		;8e9a
L_8E9C:
	ld a,002h		;8e9c   ; 2
	jr L_8EAA		;8e9e
L_8EA0:
	ld a,004h		;8ea0   ; 4
	jr L_8EAA		;8ea2
L_8EA4:
	ld a,006h		;8ea4   ; 6
	jr L_8EAA		;8ea6
L_8EA8:
	ld a,008h		;8ea8   ; 8
L_8EAA:
	ld c,007h		;8eaa   ; A veces 7*120 vueltas
L_8EAC:
	ld b,078h		;8eac   ; 120 vueltas...
L_8EAE:
	djnz L_8EAE		;8eae
	dec c			;8eb0
	jr nz,L_8EAC		;8eb1   ; ...7 veces...
	dec a			;8eb3
	jr nz,L_8EAA		;8eb4   ; ...A veces
	di			;8eb6
	ld hl,08e86h		;8eb7   ; a la cola
	call 04a98h		;8eba   ; a la cola
	ei			;8ebd
	ret			;8ebe

; ----------------------------------------------------------------------
; El objeto de tipo 17 (p00:539B): estado DAA7. Una columna de 5 pares de sprites (patrones C0h/C4h,
; juego 17) en uno de los sitios de la lista E252, que sube 16 cada vez y vuelve abajo; si toca a
; Lupin (casillas 3-5), E1C5 = 1 (la caida de p01:6DB2). Cambia de sitio una vez de cada 128.
; ----------------------------------------------------------------------
tarea_tipo_17:
	ld a,(0daa7h)		;8ebf   ; por el estado
	call 0447dh		;8ec2   ; por el estado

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
	ld (0e252h),a		;8ecc   ; E252 = 0, E263 = 0
	ld (0e263h),a		;8ecf
	call casillas_3_5		;8ed2   ; casillas 3-5 libres
	ret			;8ed5
L_8ED6:
	ld a,(0e252h)		;8ed6   ; el sitio siguiente de la lista, en vuelta
	ld b,a			;8ed9   ; cuantos sitios
	ld a,(0e263h)		;8eda   ; el que toca
	inc a			;8edd
	cp b			;8ede
	jr nc,L_8EE7		;8edf   ; de vuelta al primero
	ld (0e263h),a		;8ee1
	ld b,a			;8ee4
	jr L_8EEC		;8ee5
L_8EE7:
	xor a			;8ee7
	ld (0e263h),a		;8ee8
	ld b,a			;8eeb
L_8EEC:
	inc b			;8eec
	ld a,(0c2b3h)		;8eed   ; casilla ocupada
	or a			;8ef0
	jp nz,L_8FB0		;8ef1   ; casilla ocupada
	ld a,b			;8ef4
	ld hl,0e252h		;8ef5   ; su posicion en la lista E252
	add a,a			;8ef8   ; 2 bytes por sitio
	dec a			;8ef9
	ld c,a			;8efa
	ld b,000h		;8efb
	add hl,bc			;8efd
	ld c,(hl)			;8efe   ; (alto, bajo)
	inc hl			;8eff
	ld b,(hl)			;8f00
	ld (0e259h),bc		;8f01   ; E259 = la base
	ld (0c26ch),bc		;8f05   ; los 5 pares, de 27 en 27 lineas...
	ld (0c270h),bc		;8f09   ; los dos primeros en la base
	ld l,c			;8f0d
	ld h,b			;8f0e
	ld bc,0001bh		;8f0f   ; de 27 en 27
	add hl,bc			;8f12
	ld (0c274h),hl		;8f13
	ld (0c278h),hl		;8f16
	add hl,bc			;8f19
	ld (0c27ch),hl		;8f1a
	ld (0c280h),hl		;8f1d
	add hl,bc			;8f20
	ld a,l			;8f21
	cp 0d8h		;8f22   ; ...volviendo a la base si pasan de D8h
	jr c,L_8F29		;8f24
	ld hl,(0e259h)		;8f26
L_8F29:
	ld (0c284h),hl		;8f29
	ld (0c288h),hl		;8f2c
	add hl,bc			;8f2f
	ld a,l			;8f30
	cp 0d8h		;8f31   ; pasa de D8h...
	jr c,L_8F38		;8f33
	ld hl,(0e259h)		;8f35   ; ...a la base
L_8F38:
	ld (0c28ch),hl		;8f38
	ld (0c290h),hl		;8f3b
	ld de,0c011h		;8f3e   ; sus dibujos: juego 17, cuadros 11h, 13h, 15h, 17h y 19h
	call dibujo_tipo_17		;8f41   ; cuadro 11h en C0h
	ld de,0c013h		;8f44
	call dibujo_tipo_17		;8f47   ; 13h
	ld de,0c015h		;8f4a
	call dibujo_tipo_17		;8f4d   ; 15h
	ld de,0c017h		;8f50
	call dibujo_tipo_17		;8f53   ; 17h
	ld de,0c019h		;8f56
	call dibujo_tipo_17		;8f59   ; 19h
	ld hl,0c26eh		;8f5c   ; patrones C0h y C4h
	ld de,00004h		;8f5f
	ld b,005h		;8f62   ; 5 pares
L_8F64:
	ld a,0c0h		;8f64
	ld (hl),a			;8f66   ; C0h
	add hl,de			;8f67
	ld a,0c4h		;8f68
	ld (hl),a			;8f6a   ; C4h
	add hl,de			;8f6b
	djnz L_8F64		;8f6c
	ld a,002h		;8f6e   ; estado 2
	ld (0daa7h),a		;8f70   ; estado 2
	ld a,001h		;8f73
	call casillas_3_5		;8f75   ; casillas vivas
L_8F78:
	ld b,005h		;8f78   ; 5 pares
	ld ix,0c26ch		;8f7a   ; sube 16 cada par...
L_8F7E:
	ld a,(ix+000h)		;8f7e
	add a,010h		;8f81   ; sube 16...
	ld (ix+000h),a		;8f83
	add a,010h		;8f86
	ld (ix+004h),a		;8f88   ; ...y el de abajo 16 mas
	bit 7,a		;8f8b
	jp z,L_8FA9		;8f8d
	and 07fh		;8f90
	cp 060h		;8f92   ; ...y al pasar de 60h (con el bit 7) vuelve a la base
	jr c,L_8FA9		;8f94   ; aun no arriba
	ld de,(0e259h)		;8f96
	ld (ix+000h),e		;8f9a   ; a la base
	ld (ix+001h),d		;8f9d
	ld a,e			;8fa0
	add a,010h		;8fa1
	ld (ix+004h),a		;8fa3
	ld (ix+005h),d		;8fa6
L_8FA9:
	ld de,00008h		;8fa9
	add ix,de		;8fac   ; el par siguiente
	djnz L_8F7E		;8fae
L_8FB0:
	ld a,(0e3e4h)		;8fb0   ; los choques de las casillas 3-5
	ld b,a			;8fb3
	ld a,(0e3e5h)		;8fb4
	or b			;8fb7
	ld b,a			;8fb8
	ld a,(0e3e6h)		;8fb9
	or b			;8fbc
	cp 001h		;8fbd   ; toca a Lupin
	jr nz,L_8FD9		;8fbf   ; toca a Lupin...
	ld a,(0e263h)		;8fc1   ; ...E1C6 = el sitio, E1B4 = 0, E1C5 = 1: se lo lleva
	ld (0e1c6h),a		;8fc4
	xor a			;8fc7
	ld (0e1b4h),a		;8fc8
	inc a			;8fcb
	ld (0e1c5h),a		;8fcc
	ld hl,0c23ch		;8fcf   ; fuera los sprites de C23C
	ld b,003h		;8fd2
	call 07a7ch		;8fd4   ; fuera C23C
	jr L_8FEB		;8fd7
L_8FD9:
	call 0418eh		;8fd9   ; 1 de 128: otro sitio
	and 07fh		;8fdc
	cp 00fh		;8fde   ; 1 de 128
	jr nz,L_8FEB		;8fe0
	ld a,001h		;8fe2
	ld (0daa7h),a		;8fe4   ; estado 1
	xor a			;8fe7
	call casillas_3_5		;8fe8
L_8FEB:
	di			;8feb
	ld hl,08ebfh		;8fec   ; a la cola
	call 04a98h		;8fef   ; a la cola
	ei			;8ff2
	ret			;8ff3
casillas_3_5:
	ld (0c2b3h),a		;8ff4   ; casillas 3, 4 y 5 = A
	ld (0c2b4h),a		;8ff7   ; casilla 4
	ld (0c2b5h),a		;8ffa   ; casilla 5
	ret			;8ffd
dibujo_tipo_17:
	ld a,002h		;8ffe   ; juego 17, cuadro E, desde el patron D
	ld bc,01100h		;9000   ; juego 17
	call 04abah		;9003   ; a la VRAM
	ret			;9006

; ----------------------------------------------------------------------
; El objeto de tipo 25 (p00:547C): en ciertas habitaciones (tabla de detras), si Lupin pasa por su
; sitio, marca un bit de E3DF (uno por habitacion); con los cinco (1Fh), E1C9 = E1D6 = 1. Ademas pinta
; en la VRAM una marca de 2x2 losetas y suena 21h.
; ----------------------------------------------------------------------
tarea_tipo_25:
	ld a,(0dab9h)		;9007   ; por la habitacion
	call 0447dh		;900a   ; por la habitacion (tabla de detras)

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
	ld hl,0b09ch		;9015   ; el sitio (B09Ch)
	jr L_9029		;9018
L_901A:
	ld a,(0c22dh)		;901a   ; segun hacia donde mire Lupin
	bit 7,a		;901d   ; Lupin a la izquierda
	jr nz,L_9015		;901f
	ld hl,0289ch		;9021   ; (289Ch)
	jr L_9029		;9024
L_9026:
	ld hl,0709ch		;9026   ; (709Ch)
L_9029:
	ld (0e1d8h),hl		;9029   ; E1D8 = el sitio
	ld hl,0c240h		;902c   ; el sprite de Lupin
	ld de,0e1d8h		;902f   ; contra el sitio
	call dentro_de		;9032   ; Lupin en el sitio? (p02:911A)
	or a			;9035
	jp z,L_90AC		;9036   ; no
	ld a,(0e3dfh)		;9039   ; E3DF: las marcas
	ld b,a			;903c
	ld a,(0dab9h)		;903d   ; por la habitacion
	call 0447dh		;9040   ; por la habitacion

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
	set 0,b		;904b   ; bit 0
	jr L_9064		;904d
L_904F:
	ld a,(0c22dh)		;904f   ; Lupin a un lado...
	bit 7,a		;9052
	jr nz,L_905A		;9054
	set 1,b		;9056   ; bit 1
	jr L_9064		;9058
L_905A:
	set 2,b		;905a   ; bit 2
	jr L_9064		;905c
L_905E:
	set 3,b		;905e   ; bit 3
	jr L_9064		;9060
L_9062:
	set 4,b		;9062   ; bit 4
L_9064:
	ld a,b			;9064
	ld (0e3dfh),a		;9065   ; E3DF = las marcas
	cp 01fh		;9068   ; los cinco...
	jr nz,L_9074		;906a   ; aun faltan
	ld a,001h		;906c   ; ...E1C9 = E1D6 = 1
	ld (0e1c9h),a		;906e   ; E1C9 = 1
	ld (0e1d6h),a		;9071   ; E1D6 = 1
L_9074:
	ld a,007h		;9074
	call 045dah		;9076   ; el banco 7
	call 04fcdh		;9079   ; sus losetas
	ld a,(0dab9h)		;907c   ; por la habitacion
	call 0447dh		;907f   ; por la habitacion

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
	ld hl,04658h		;908a   ; en 4658h
	jr L_909E		;908d
L_908F:
	ld a,(0c22dh)		;908f
	bit 7,a		;9092
	jr nz,L_908A		;9094
	ld hl,04618h		;9096   ; en 4618h
	jr L_909E		;9099
L_909B:
	ld hl,04638h		;909b   ; en 4638h
L_909E:
	ld a,021h		;909e
	call 045beh		;90a0   ; el sonido 21h
	ld bc,0306ah		;90a3   ; losetas 30h, 6Ah...
	ld de,06b6ch		;90a6   ; ...6Bh, 6Ch
	call pinta_2x2		;90a9   ; losetas 30h, 6Ah, 6Bh y 6Ch en 2x2
L_90AC:
	di			;90ac
	ld hl,09007h		;90ad   ; a la cola
	call 04a98h		;90b0   ; a la cola
	ei			;90b3
	ret			;90b4

; ----------------------------------------------------------------------
; El objeto de tipo 26 (p00:548A): los de la lista E269 de la habitacion, puestos sobre las losetas F0h del
; mapa (que se pintan con la 33h del banco 3: 72 de los 78 de las fases 1, 2, 5 y 7 caen justo encima). Si Lupin toca uno que aun no se ha cogido (su marca en E289+8*hab vale 1, p00:54C1),
; suelta un objeto (entrada 9 o 10 de p00:5B8B al azar: dos o un punto de CUP), su marca pasa a 0 (p00:5558
; lo tapa al volver) y da 50 puntos.
; ----------------------------------------------------------------------
tarea_tipo_26:
	ld a,(0e269h)		;90b5   ; los objetos de E269 (p00:548A): el de la habitacion
	ld b,a			;90b8
L_90B9:
	call 05586h		;90b9   ; las marcas de la habitacion
	ld e,b			;90bc
	ld d,000h		;90bd
	add hl,de			;90bf
	ld (0e265h),hl		;90c0   ; E265 = la del objeto
	ld a,(hl)			;90c3   ; la marca
	or a			;90c4
	jp z,L_90FB		;90c5   ; 0: ya cogido
	ld a,b			;90c8
	add a,a			;90c9   ; 2*n...
	dec a			;90ca
	ld e,a			;90cb
	ld d,000h		;90cc
	ld hl,0e269h		;90ce   ; ...en E269
	add hl,de			;90d1
	ld d,(hl)			;90d2   ; su posicion
	inc hl			;90d3
	ld e,(hl)			;90d4
	ld (0e267h),de		;90d5   ; E267 = donde
	call toca_lupin_E267		;90d9   ; Lupin lo toca? (p02:9106)
	or a			;90dc
	jp z,L_90FB		;90dd
	ld ix,0e267h		;90e0   ; alli
	call 0418eh		;90e4   ; entrada 9 o 10 al azar (CUP +2 o +1)
	and 003h		;90e7   ; al azar
	inc a			;90e9
	and 001h		;90ea
	add a,009h		;90ec
	call 05b72h		;90ee   ; suelta
	xor a			;90f1
	ld hl,(0e265h)		;90f2   ; la marca
	ld (hl),a			;90f5   ; su marca = A (0: cogido)
	ld a,001h		;90f6
	call 058a2h		;90f8   ; 50 puntos
L_90FB:
	djnz L_90B9		;90fb   ; el siguiente
	di			;90fd
	ld hl,tarea_tipo_26		;90fe   ; a la cola
	call 04a98h		;9101   ; a la cola
	ei			;9104
	ret			;9105
toca_lupin_E267:
	push bc			;9106
	push de			;9107
	push hl			;9108
	ld hl,0c240h		;9109   ; el sprite de Lupin (C240) y la posicion E267 (p02:911A); si toca, tapa el sitio
	ld de,0e267h		;910c
	call dentro_de		;910f   ; toca?
	or a			;9112
	call nz,05500h		;9113   ; si: tapa el sitio
	pop hl			;9116
	pop de			;9117
	pop bc			;9118
	ret			;9119
dentro_de:
	ld a,(de)			;911a   ; DE dentro del cuadrado de HL (Y: +0Ch / +10h)
	ld b,(hl)			;911b
	add a,00ch		;911c   ; Y + 0Ch...
	sub b			;911e   ; ...menos la de Lupin: por encima
	jp m,L_9141		;911f
	ld a,(hl)			;9122
	add a,010h		;9123   ; Y de Lupin + 10h
	ld b,a			;9125
	ld a,(de)			;9126
	sub b			;9127
	jp p,L_9141		;9128   ; por debajo
	inc hl			;912b
	inc de			;912c
	ld a,(de)			;912d   ; y en X
	ld b,(hl)			;912e
	add a,00ch		;912f   ; X + 0Ch
	sub b			;9131
	jp m,L_9141		;9132   ; a la izquierda
	ld a,(hl)			;9135
	add a,010h		;9136   ; X de Lupin + 10h
	ld b,a			;9138
	ld a,(de)			;9139
	sub b			;913a
	jp p,L_9141		;913b   ; a la derecha
	ld a,001h		;913e   ; A = 1: dentro
	ret			;9140
L_9141:
	xor a			;9141
	ret			;9142

; ----------------------------------------------------------------------
; El objeto de tipo 18 (p00:53C2): uno de los dos objetos de la fase. Al tocarlo, su dibujo en el
; marcador (losetas 3Bh-3Eh en 0868h), el bit 0 de E1CD y el sonido 10h.
; ----------------------------------------------------------------------
tarea_tipo_18:
	ld de,(0e389h)		;9143
	ld (0e267h),de		;9147   ; E267 = su sitio
	call toca_lupin_E267		;914b   ; toca?
	or a			;914e
	jp z,L_9163		;914f
L_9152:
	call marca_objeto_1		;9152   ; en el marcador
	ld a,(0e1cdh)		;9155   ; E1CD bit 0
	set 0,a		;9158   ; bit 0
	ld (0e1cdh),a		;915a
	ld a,010h		;915d   ; el sonido 10h
	call 045beh		;915f   ; el sonido 10h
	ret			;9162
L_9163:
	di			;9163
	ld hl,tarea_tipo_18		;9164   ; a la cola
	call 04a98h		;9167   ; a la cola
	ei			;916a
	ret			;916b

; ----------------------------------------------------------------------
; El objeto de tipo 19 (p00:53E3): el otro objeto de la fase; losetas 3Fh-42h en 0870h, bit 1 de
; E1CD y el sonido 10h.
; ----------------------------------------------------------------------
tarea_tipo_19:
	ld de,(0e38bh)		;916c
	ld (0e267h),de		;9170   ; E267 = su sitio
	call toca_lupin_E267		;9174   ; toca?
	or a			;9177
	jp z,L_918C		;9178
L_917B:
	call marca_objeto_2		;917b   ; en el marcador
	ld a,(0e1cdh)		;917e   ; E1CD bit 1
	set 1,a		;9181   ; bit 1
	ld (0e1cdh),a		;9183
	ld a,010h		;9186   ; el sonido 10h
	call 045beh		;9188   ; el sonido 10h
	ret			;918b
L_918C:
	di			;918c
	ld hl,tarea_tipo_19		;918d
	call 04a98h		;9190   ; a la cola
	ei			;9193
	ret			;9194
marca_objeto_2:
	call 04718h		;9195   ; losetas del banco 3
	ld hl,00870h		;9198   ; losetas 3Fh, 40h, 41h, 42h en 0870h
	push bc			;919b
	push de			;919c
	ld bc,03f40h		;919d
	ld de,04142h		;91a0
	jr L_91B3		;91a3
marca_objeto_1:
	call 04718h		;91a5   ; losetas del banco 3
	ld hl,00868h		;91a8   ; losetas 3Bh, 3Ch, 3Dh, 3Eh en 0868h
	push bc			;91ab
	push de			;91ac
	ld bc,03b3ch		;91ad   ; 3Bh, 3Ch...
	ld de,03d3eh		;91b0   ; ...3Dh, 3Eh en 0868h
L_91B3:
	call pinta_2x2		;91b3
	pop de			;91b6
	pop bc			;91b7
	ret			;91b8
tarea_tipo_20:
	ld de,(0e39ah)		;91b9   ; al tocarlo: la entrada 0 de p00:5B8B (la cuerda, o la bomba si ya se tiene) y marcado en E39C+hab
	ld (0e267h),de		;91bd   ; E267 = su sitio
	call toca_lupin_E267		;91c1   ; toca?
	or a			;91c4
	jp z,L_91D5		;91c5
	xor a			;91c8
	ld ix,0e39ah		;91c9   ; alli...
	call 05b72h		;91cd   ; ...la entrada 0 (cuerda o bomba)
	ld hl,0e39ch		;91d0   ; marcado en E39C
	jr L_9245		;91d3
L_91D5:
	di			;91d5
	ld hl,tarea_tipo_20		;91d6
	call 04a98h		;91d9   ; a la cola
	ei			;91dc
	ret			;91dd
tarea_tipo_22:
	ld de,(0e3a6h)		;91de   ; al tocarlo: la entrada 1 (clase 2, la CUP a la LIFE) y marcado en E3A8+hab
	ld (0e267h),de		;91e2
	call toca_lupin_E267		;91e6   ; toca?
	or a			;91e9
	jp z,L_91FB		;91ea
	ld a,001h		;91ed   ; entrada 1
	ld ix,0e3a6h		;91ef
	call 05b72h		;91f3   ; suelta
	ld hl,0e3a8h		;91f6
	jr L_9245		;91f9
L_91FB:
	di			;91fb
	ld hl,tarea_tipo_22		;91fc
	call 04a98h		;91ff   ; a la cola
	ei			;9202
	ret			;9203
tarea_tipo_15:
	ld de,(0e3b2h)		;9204   ; al tocarlo: la entrada 2 (clase 5, +6 balas) y marcado en E3B4+hab
	ld (0e267h),de		;9208
	call toca_lupin_E267		;920c   ; toca?
	or a			;920f
	jp z,L_9221		;9210
	ld a,002h		;9213   ; entrada 2
	ld ix,0e3b2h		;9215
	call 05b72h		;9219   ; suelta
	ld hl,0e3b4h		;921c
	jr L_9245		;921f
L_9221:
	di			;9221
	ld hl,tarea_tipo_15		;9222
	call 04a98h		;9225   ; a la cola
	ei			;9228
	ret			;9229
tarea_tipo_24:
	ld de,(0e3beh)		;922a   ; al tocarlo: la entrada 8 (clase 13, o la bomba con la Zantetsuken) y marcado en E3C0+hab
	ld (0e267h),de		;922e
	call toca_lupin_E267		;9232   ; toca?
	or a			;9235
	jp z,L_9255		;9236
	ld a,008h		;9239   ; entrada 8
	ld ix,0e3beh		;923b
	call 05b72h		;923f   ; suelta
	ld hl,0e3c0h		;9242
L_9245:
	ld a,(0dab9h)		;9245   ; la marca de la habitacion = 1...
	ld c,a			;9248   ; + habitacion
	ld b,000h		;9249
	add hl,bc			;924b
	ld a,001h		;924c   ; marcado
	ld (hl),a			;924e
	ld a,001h		;924f   ; ...y 50 puntos
	call 058a2h		;9251   ; 50 puntos
	ret			;9254
L_9255:
	di			;9255
	ld hl,tarea_tipo_24		;9256
	call 04a98h		;9259   ; a la cola
	ei			;925c
	ret			;925d

; ----------------------------------------------------------------------
; El objeto de tipo 27 (p00:54C7): la salida de la fase. Con los dos objetos (E1CD = 3) y Lupin en el
; rectangulo de la fase (tabla A008 del banco 15, 8 bytes por fase): el sonido 20h, la puerta en la
; VRAM (losetas 2Ah-2Dh) y E1A1 = 1; despues (E1A1 = 3), en el rectangulo de A00A: el sonido 1Ah y
; DAB0 = 1, la fase acabada. En la fase 7, E1D0 = 1.
; ----------------------------------------------------------------------
tarea_tipo_27:
	ld a,(0e1a1h)		;925e   ; por E1A1
	call 0447dh		;9261   ; por E1A1 (tabla de detras)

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
	ld a,(0e1cdh)		;926c   ; los dos objetos
	cp 003h		;926f   ; los dos?
	jp nz,L_92FA		;9271
	ld a,00fh		;9274   ; el banco 15
	call 045dah		;9276   ; el banco 15
	ld de,(0a008h)		;9279   ; el rectangulo de la fase (A008)
	call en_rectangulo		;927d   ; en el rectangulo?
	cp 0ffh		;9280   ; fuera
	jp z,L_92FA		;9282
	ld (0e3dah),hl		;9285   ; E3DA = donde
	ld a,020h		;9288   ; el sonido 20h
	call 045beh		;928a   ; el sonido 20h
	call 04718h		;928d   ; losetas del banco 3
	ld hl,00868h		;9290   ; tapa los dos objetos del marcador
	call tapa_marca		;9293   ; tapa el primero
	ld hl,00870h		;9296
	call tapa_marca		;9299   ; tapa el segundo
	ld a,001h		;929c   ; E1A1 = 1...
	ld (0e1a1h),a		;929e   ; E1A1 = 1
	xor a			;92a1
	ld (0e1cdh),a		;92a2   ; ...E1CD = 1
	di			;92a5
	ld hl,tarea_salida_abierta		;92a6   ; p02:935A a la cola
	call 04a98h		;92a9   ; a la cola
	ei			;92ac
	jp L_92FA		;92ad
abre_salida:
	call 04718h		;92b0   ; la puerta: 4 filas de 3 losetas desde E3DA (hacia arriba)
	ld hl,(0e3dah)		;92b3   ; donde
	ld c,004h		;92b6   ; 4 filas
L_92B8:
	ld b,003h		;92b8   ; de 3 losetas
	push hl			;92ba
	push bc			;92bb
L_92BC:
	xor a			;92bc
	call 04559h		;92bd
	djnz L_92BC		;92c0
	pop bc			;92c2
	pop hl			;92c3
	ld de,00400h		;92c4   ; la fila de arriba
	xor a			;92c7
	sbc hl,de		;92c8
	dec c			;92ca
	jr nz,L_92B8		;92cb
	ld a,003h		;92cd   ; E1A1 = 3
	ld (0e1a1h),a		;92cf   ; E1A1 = 3
	ld a,(0dab1h)		;92d2   ; fase 7
	cp 007h		;92d5   ; fase 7: E1D0
	jr z,L_92F5		;92d7
	jr L_92FA		;92d9
busca_salida:
	ld a,(0dab1h)		;92db
	cp 007h		;92de
	jr z,L_92F5		;92e0
	ld a,00fh		;92e2
	call 045dah		;92e4   ; el banco 15
	ld de,(0a00ah)		;92e7   ; el rectangulo de salida (A00A)
	call en_rectangulo		;92eb   ; en el rectangulo?
	cp 0ffh		;92ee
	jr z,L_92FA		;92f0   ; fuera
	jp fase_acabada		;92f2   ; si: acabada
L_92F5:
	ld a,001h		;92f5   ; E1D0 = 1
	ld (0e1d0h),a		;92f7   ; E1D0 = 1
L_92FA:
	di			;92fa
	ld hl,0925eh		;92fb   ; a la cola
	call 04a98h		;92fe   ; a la cola
	ei			;9301
	ret			;9302
fase_acabada:
	ld a,01ah		;9303   ; el sonido 1Ah
	call 045beh		;9305   ; el sonido 1Ah
	ld a,001h		;9308
	ld (0dab0h),a		;930a   ; DAB0 = 1
	ld a,005h		;930d   ; sus 5 sprites...
	ld bc,00000h		;930f
	ld de,00001h		;9312
	call 04d36h		;9315   ; ...a 0
	ret			;9318
tapa_marca:
	ld bc,02a2bh		;9319   ; losetas 2Ah-2Dh en 2x2
	ld de,02c2dh		;931c
	call pinta_2x2		;931f   ; 2Ah, 2Bh / 2Ch, 2Dh
	ret			;9322

; ----------------------------------------------------------------------
; Si Lupin esta en el rectangulo de la ficha de la fase (DE + 8*(fase-1)): X entre los bytes 0 y 1,
; Y entre 2 y 3; vuelve con HL = los bytes 4-5 (alto primero) y A = 0, o A = FFh.
; ----------------------------------------------------------------------
en_rectangulo:
	call ficha_de_fase		;9323   ; la ficha de la fase
	ld a,(0c22dh)		;9326   ; la X de Lupin
	ld b,(hl)			;9329   ; X minima
	cp b			;932a
	jp c,L_934B		;932b   ; menos: no
	inc hl			;932e
	ld b,(hl)			;932f   ; X maxima
	cp b			;9330
	jp nc,L_934B		;9331   ; mas: no
	inc hl			;9334
	ld a,(0c22ch)		;9335   ; la Y
	ld b,(hl)			;9338   ; Y minima
	cp b			;9339
	jp c,L_934B		;933a
	inc hl			;933d
	ld b,(hl)			;933e   ; Y maxima
	cp b			;933f
	jp nc,L_934B		;9340
	inc hl			;9343
	ld d,(hl)			;9344   ; HL = lo de detras
	inc hl			;9345
	ld e,(hl)			;9346   ; (alto y bajo)
	ld h,d			;9347
	ld l,e			;9348
	xor a			;9349
	ret			;934a
L_934B:
	ld a,0ffh		;934b   ; fuera: FFh
	ret			;934d
ficha_de_fase:
	ld a,(0dab1h)		;934e   ; DE + 8*(fase-1)
	dec a			;9351
	ld l,a			;9352
	ld h,000h		;9353
	add hl,hl			;9355   ; *8
	add hl,hl			;9356
	add hl,hl			;9357
	add hl,de			;9358
	ret			;9359
tarea_salida_abierta:
	ld a,00fh		;935a   ; el banco 15
	call 045dah		;935c   ; el banco 15
	ld de,(0a008h)		;935f
	call ficha_de_fase		;9363   ; los bytes 6-7 de la ficha: donde
	ld de,00006h		;9366
	add hl,de			;9369   ; los bytes 6-7
	ld a,010h		;936a
	ld b,(hl)			;936c   ; Y...
	inc hl			;936d
	ld c,(hl)			;936e   ; ...X
	ld h,0f0h		;936f
	ld ix,0c23ch		;9371   ; su sprite
	call 04d36h		;9375   ; un sprite ahi (patron F0h)
	ld a,002h		;9378
	ld bc,0110ch		;937a
	ld de,0f005h		;937d   ; juego 17, cuadro 0Ch
	call 04abah		;9380   ; a la VRAM
	xor a			;9383
	ld (0e3dch),a		;9384   ; E3DC = 0
	ld (0c193h),a		;9387   ; C193 = 0
	ld a,(0c23ch)		;938a   ; guarda la Y
	ld (0e3ddh),a		;938d
L_9390:
	ld a,(0c193h)		;9390   ; 2 segundos
	cp 002h		;9393   ; 2 segundos
	jp c,L_93A3		;9395
	ld a,0efh		;9398   ; oculto y E1A1 = 2
	ld (0c23ch),a		;939a   ; oculto
	ld a,002h		;939d
	ld (0e1a1h),a		;939f   ; E1A1 = 2
	ret			;93a2
L_93A3:
	ld a,(0e3dch)		;93a3   ; parpadea: 1 de cada 4 visible
	inc a			;93a6
	ld (0e3dch),a		;93a7
	and 003h		;93aa   ; 1 de 4
	jr nz,L_93B8		;93ac
	ld a,(0c23ch)		;93ae
	ld (0e3ddh),a		;93b1
	ld a,0efh		;93b4   ; oculto
	jr L_93BB		;93b6
L_93B8:
	ld a,(0e3ddh)		;93b8
L_93BB:
	ld (0c23ch),a		;93bb   ; visible o no
	di			;93be
	ld hl,L_9390		;93bf   ; a la cola
	call 04a98h		;93c2   ; a la cola
	ei			;93c5
	ret			;93c6
tarea_tipo_16:
	ld a,(0daa6h)		;93c7   ; por el estado DAA6
	call 0447dh		;93ca   ; por el estado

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
	ld a,0d8h		;93d5   ; un sprite en C294
	ld (0c294h),a		;93d7
	ret			;93da
L_93DB:
	ld a,004h		;93db   ; E3D1 = 4
	ld (0e3d1h),a		;93dd
	ld a,0f8h		;93e0   ; patron F8h
	ld (0c296h),a		;93e2   ; patron F8h
	ld a,093h		;93e5   ; Y 93h
	ld (0c294h),a		;93e7   ; Y 93h
	ld a,(0dab9h)		;93ea
	sub 005h		;93ed   ; habitacion - 5
	call 0447dh		;93ef   ; segun la habitacion (5...)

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
	ld a,0fdh		;93fe   ; X FDh
	jr L_9404		;9400
L_9402:
	ld a,020h		;9402   ; X 20h
L_9404:
	ld (0c295h),a		;9404   ; la X
	ld a,002h		;9407
	ld bc,01102h		;9409
	ld de,0f81ah		;940c   ; juego 17, cuadro 2
	call 04abah		;940f   ; juego 17, cuadro 2
	ld a,002h		;9412
	ld (0daa6h),a		;9414   ; estado 2
	jp L_9491		;9417   ; sigue
L_941A:
	ld a,(0e390h)		;941a   ; cada 2 cuadros
	inc a			;941d
	ld (0e390h),a		;941e
	cp 002h		;9421   ; cada 2 cuadros
	jp c,L_9491		;9423
	xor a			;9426
	ld (0e390h),a		;9427
	ld a,r		;942a   ; a veces cambia la velocidad (E3D1)
	and 03fh		;942c
	cp 014h		;942e   ; 1 de 64
	jr nz,L_9439		;9430
	ld a,r		;9432
	and 00eh		;9434
	ld (0e3d1h),a		;9436   ; velocidad al azar (par, 0-14)
L_9439:
	ld a,(0e3d1h)		;9439   ; se mueve E3D1 en X
	ld b,a			;943c
	ld a,(0c295h)		;943d   ; la X...
	sub b			;9440
	ld (0c295h),a		;9441   ; ...menos la velocidad
	ld a,(0dab9h)		;9444
	sub 005h		;9447
	call 0447dh		;9449   ; por la habitacion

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
	cp 038h		;945d   ; llega a 38h
	jr L_946B		;945f
L_9461:
	ld a,(0c295h)		;9461
	bit 7,a		;9464
	jp nz,L_9491		;9466
	cp 006h		;9469   ; llega a 6
L_946B:
	jr nc,L_9491		;946b
	ld a,003h		;946d   ; estado 3
	ld (0daa6h),a		;946f   ; estado 3
	xor a			;9472
	ld (0e390h),a		;9473
	jr L_9491		;9476
L_9478:
	ld a,0d8h		;9478   ; fuera
	ld (0c294h),a		;947a   ; fuera
	ld a,(0e390h)		;947d
	inc a			;9480
	ld (0e390h),a		;9481
	cp 00ah		;9484   ; 10 cuadros
	jr c,L_9491		;9486   ; 10 cuadros
	xor a			;9488
	ld (0e390h),a		;9489
	ld a,001h		;948c   ; estado 1
	ld (0daa6h),a		;948e   ; estado 1
L_9491:
	di			;9491
	ld hl,093c7h		;9492   ; a la cola
	call 04a98h		;9495   ; a la cola
	ei			;9498
	ret			;9499

; ----------------------------------------------------------------------
; El objeto de tipo 21 (p00:5420): estado DAA7, casilla 3, dos sprites (juego 17, patrones 90h/94h)
; en E3CC que andan por el suelo, caen al acabarse y vuelven a su sitio a los 10 cuadros.
; ----------------------------------------------------------------------
tarea_tipo_21:
	ld a,(0daa7h)		;949a
	call 0447dh		;949d   ; por el estado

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
	ld a,0d8h		;94aa   ; fuera
	ld (0c26ch),a		;94ac   ; fuera
	ld (0c270h),a		;94af
	xor a			;94b2
	ld (0c2b3h),a		;94b3   ; casilla libre
	ret			;94b6
L_94B7:
	ld de,(0e3cch)		;94b7   ; en su sitio
	ld (0c26ch),de		;94bb   ; en su sitio
	ld (0c270h),de		;94bf
	ld a,090h		;94c3   ; patrones 90h y 94h
	ld (0c26eh),a		;94c5
	ld a,094h		;94c8   ; patron 94h
	ld (0c272h),a		;94ca
	ld a,002h		;94cd
	ld bc,01101h		;94cf   ; juego 17, cuadro 1
	ld de,09011h		;94d2
	call 04abah		;94d5   ; juego 17, cuadro 1
	ld a,002h		;94d8   ; estado 2
	ld (0daa7h),a		;94da   ; estado 2
	ld a,001h		;94dd
	ld (0c2b3h),a		;94df   ; casilla viva
	jp L_9578		;94e2   ; sigue
L_94E5:
	ld a,(0e3ceh)		;94e5   ; cada 2 cuadros
	inc a			;94e8
	ld (0e3ceh),a		;94e9
	cp 002h		;94ec
	jp nz,L_9578		;94ee
	xor a			;94f1
	ld (0e3ceh),a		;94f2
	ld a,082h		;94f5
	ld ix,0c26ch		;94f7   ; sus sprites
	call 04623h		;94fb   ; lo de debajo
	or a			;94fe
	jp nz,L_950A		;94ff
	ld a,003h		;9502   ; nada: estado 3 (cae)
	ld (0daa7h),a		;9504   ; estado 3
	jp L_9578		;9507
L_950A:
	ld a,(0c26dh)		;950a   ; borde: estado 4
	cp 008h		;950d   ; X < 8
	jr c,L_9525		;950f
	ld a,(0e3d1h)		;9511   ; anda E3D1
	add a,080h		;9514   ; E3D1 en X
	ld b,a			;9516
	ld c,000h		;9517
	ld a,002h		;9519
	ld hl,0c26ch		;951b   ; sus sprites
	call 04c77h		;951e   ; mueve
	or a			;9521
	jp z,L_9578		;9522
L_9525:
	ld a,004h		;9525
	ld (0daa7h),a		;9527   ; estado 4
	jp L_9574		;952a
L_952D:
	ld a,082h		;952d   ; cae: lo de debajo
	ld ix,0c26ch		;952f
	call 04623h		;9533   ; mapa
	or a			;9536
	jr z,L_9541		;9537
	ld a,002h		;9539   ; suelo: estado 2
	ld (0daa7h),a		;953b   ; estado 2
	jp L_9574		;953e
L_9541:
	ld a,002h		;9541   ; baja 8
	ld bc,00008h		;9543
	ld hl,0c26ch		;9546   ; sus sprites
	call 04c77h		;9549   ; bajan 8
	ld a,(0c26ch)		;954c   ; su Y
	cp 0b0h		;954f   ; abajo del todo: estado 4
	jp c,L_9578		;9551
	ld a,004h		;9554
	ld (0daa7h),a		;9556   ; estado 4
	jr L_9574		;9559
L_955B:
	ld a,0d8h		;955b   ; fuera
	ld (0c26ch),a		;955d   ; fuera
	ld (0c270h),a		;9560
	ld a,(0e3ceh)		;9563
	inc a			;9566
	ld (0e3ceh),a		;9567
	cp 00ah		;956a   ; 10 cuadros: estado 1
	jp nz,L_9578		;956c
	ld a,001h		;956f
	ld (0daa7h),a		;9571   ; estado 1
L_9574:
	xor a			;9574
	ld (0e3ceh),a		;9575
L_9578:
	ld a,(0e3e4h)		;9578   ; el choque
	cp 001h		;957b
	call z,hiere_lupin		;957d   ; el arma especial
	di			;9580
	ld hl,0949ah		;9581   ; a la cola
	call 04a98h		;9584   ; a la cola
	ei			;9587
	ret			;9588

; ----------------------------------------------------------------------
; El objeto de tipo 14 (p00:535E): las trampas del techo. Cuando Lupin pasa por ciertas columnas (de 16
; en 16: 20h, 80h, D0h, 30h, 70h, B0h segun la habitacion), una vez cada una (E391), cae algo desde
; arriba (casilla 5, juego 17 patrones C0h), abre el techo (losetas) y al llegar abajo se parte en dos
; trozos (sonido 25h) que salen a los lados; tocarlos hiere.
; ----------------------------------------------------------------------
tarea_tipo_14:
	di			;9589
	ld hl,tarea_tipo_14		;958a   ; a la cola
	call 04a98h		;958d
	ei			;9590
	ld a,(0daa7h)		;9591   ; estado 2: cae
	cp 002h		;9594   ; cayendo
	jp z,L_96B0		;9596
	cp 003h		;9599   ; estado 3: los trozos
	jp z,L_9707		;959b   ; los trozos
	call 0418eh		;959e   ; 1 de 4 cuadros
	and 003h		;95a1
	cp 001h		;95a3
	ret nz			;95a5
	ld a,(0dab9h)		;95a6   ; por la habitacion (tabla de detras)
	call 0447dh		;95a9   ; por la habitacion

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
	call 0418eh		;95b8   ; una de las tres columnas al azar
	and 003h		;95bb
	call 0447dh		;95bd   ; al azar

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
	call lupin_en_columna_20		;95c9   ; Lupin en la columna 20h?
	or a			;95cc
	ret nz			;95cd
	ld a,(0e391h)		;95ce   ; ya cayo: no
	bit 0,a		;95d1
	ret nz			;95d3
	set 0,a		;95d4
	ld (0e391h),a		;95d6   ; marcada
	ld hl,01a10h		;95d9   ; el techo en 1A10h
	call techo_abierto_1		;95dc   ; el agujero
	ld bc,02034h		;95df   ; sale en (34h, 20h)
	jp L_968D		;95e2   ; sale
L_95E5:
	call lupin_en_columna_80		;95e5   ; Lupin en la columna 80h?
	or a			;95e8
	ret nz			;95e9
	ld a,(0e391h)		;95ea
	bit 1,a		;95ed
	ret nz			;95ef
	set 1,a		;95f0
	ld (0e391h),a		;95f2   ; marcada
	ld hl,01a3ch		;95f5   ; 1A3Ch
	call techo_abierto_1		;95f8
	ld bc,07834h		;95fb   ; (34h, 78h)
	jp L_968D		;95fe
L_9601:
	call lupin_en_columna_D0		;9601   ; la D0h?
	or a			;9604
	ret nz			;9605
	ld a,(0e391h)		;9606
	bit 2,a		;9609
	ret nz			;960b
	set 2,a		;960c
	ld (0e391h),a		;960e   ; marcada
	ld hl,01a68h		;9611   ; 1A68h
	call techo_abierto_1		;9614
	ld bc,0d034h		;9617   ; (34h, D0h)
	jp L_968D		;961a
L_961D:
	call 0418eh		;961d
	and 003h		;9620
	call 0447dh		;9622   ; al azar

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
	call lupin_en_columna_20		;962e   ; la 20h?
	or a			;9631
	ret nz			;9632
	ld a,(0e391h)		;9633
	bit 0,a		;9636
	ret nz			;9638
	set 0,a		;9639
	ld (0e391h),a		;963b   ; marcada
	ld hl,01a18h		;963e   ; 1A18h
	call techo_abierto_2		;9641
	ld bc,03034h		;9644   ; (34h, 30h)
	jp L_968D		;9647
L_964A:
	call lupin_en_columna_30		;964a   ; la 30h?
	or a			;964d
	ret nz			;964e
	ld a,(0e391h)		;964f
	bit 1,a		;9652
	ret nz			;9654
	set 1,a		;9655
	ld (0e391h),a		;9657   ; marcada
	ld hl,01a38h		;965a   ; 1A38h
	call techo_abierto_2		;965d
	ld bc,07034h		;9660   ; (34h, 70h)
	jp L_968D		;9663
L_9666:
	call lupin_en_columna_B0		;9666   ; la B0h?
	or a			;9669
	ret nz			;966a
	ld a,(0e391h)		;966b
	bit 2,a		;966e
	ret nz			;9670
	set 2,a		;9671
	ld (0e391h),a		;9673   ; marcada
	ld hl,01a54h		;9676   ; 1A54h
	call techo_abierto_2		;9679
	ld bc,0a834h		;967c   ; (34h, A8h)
	jr $+14		;967f
L_9681:
	call 0418eh		;9681
	and 001h		;9684
	call 0447dh		;9686   ; al azar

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
	ld a,001h		;968d   ; casilla 5 viva
	ld (0c2b5h),a		;968f
	ld a,002h		;9692
	ld (0daa7h),a		;9694   ; estado 2
	ld d,b			;9697   ; DE = BC
	ld e,c			;9698
	ld a,011h		;9699   ; un sprite (11h) en BC, patron C0h
	ld h,0c0h		;969b   ; patron C0h
	ld ix,0c28ch		;969d
	call 04d36h		;96a1   ; su sprite
	ld a,002h		;96a4
	ld bc,01105h		;96a6   ; juego 17, cuadro 5
	ld de,0c019h		;96a9
	call 04abah		;96ac   ; a la VRAM
	ret			;96af
L_96B0:
	ld a,(0e3e6h)		;96b0   ; el choque
	cp 001h		;96b3   ; toca
	call z,hiere_lupin_fuerte		;96b5   ; hiere
	ld a,(0c28ch)		;96b8   ; abajo (A4h)...
	cp 0a4h		;96bb
	jr nc,L_96CC		;96bd   ; abajo
	ld a,002h		;96bf   ; ...si no, baja 18
	ld bc,00012h		;96c1   ; baja 12h
	ld hl,0c28ch		;96c4
	call 04c77h		;96c7   ; mueve
	or a			;96ca
	ret z			;96cb
L_96CC:
	xor a			;96cc
	ld (0e392h),a		;96cd   ; E392 = 0
	ld a,003h		;96d0   ; estado 3
	ld (0daa7h),a		;96d2   ; estado 3
	ld a,025h		;96d5   ; el sonido 25h
	call 045beh		;96d7
	ret			;96da
techo_abierto_1:
	ld a,007h		;96db   ; las losetas del banco 7: 04, 04, 05, 05 en 2x2
	call 045dah		;96dd   ; el banco 7
	push hl			;96e0
	call 04fcdh		;96e1   ; sus losetas
	pop hl			;96e4
	push bc			;96e5
	push de			;96e6
	ld bc,00404h		;96e7
	ld de,00505h		;96ea
	jr L_9701		;96ed
techo_abierto_2:
	ld a,007h		;96ef   ; 36h, 37h, 34h, 31h en 2x2
	call 045dah		;96f1   ; el banco 7
	push hl			;96f4
	call 04fcdh		;96f5   ; sus losetas
	pop hl			;96f8
	push bc			;96f9
	push de			;96fa
	ld bc,03637h		;96fb
	ld de,03431h		;96fe
L_9701:
	call pinta_2x2		;9701
	pop de			;9704
	pop bc			;9705
	ret			;9706
L_9707:
	ld a,(0e392h)		;9707   ; E392: los pasos de los trozos (tabla de detras)
	call 0447dh		;970a   ; por el paso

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
	ld bc,01106h		;971d   ; juego 17, cuadro 6: dos trozos
	ld de,0c019h		;9720
	call 04abah		;9723   ; a la VRAM
	jr L_974F		;9726
L_9728:
	call trozos_suben		;9728
	call trozos_se_separan		;972b
	jr L_974F		;972e
L_9730:
	call trozos_se_separan		;9730
	jr L_974F		;9733
L_9735:
	call trozos_bajan		;9735
	call trozos_se_separan		;9738
	jr L_974F		;973b
L_973D:
	ld a,0d8h		;973d   ; se acabo: fuera
	ld (0c28ch),a		;973f
	ld (0c290h),a		;9742
	xor a			;9745
	ld (0c2b5h),a		;9746   ; casilla libre
	ld a,001h		;9749
	ld (0daa7h),a		;974b   ; estado 1
	ret			;974e
L_974F:
	ld a,(0e392h)		;974f   ; el paso siguiente
	inc a			;9752
	ld (0e392h),a		;9753
	ld hl,0c28ch		;9756   ; tocan a Lupin? (p02:9796)
	call toca_trozo		;9759
	ld hl,0c290h		;975c
	call toca_trozo		;975f
	ret			;9762
trozos_suben:
	ld a,(0c28ch)		;9763   ; los dos 6 hacia arriba
	sub 006h		;9766
	ld (0c28ch),a		;9768
	ld a,(0c290h)		;976b
	sub 006h		;976e
	ld (0c290h),a		;9770
	ret			;9773
trozos_bajan:
	ld a,(0c28ch)		;9774   ; los dos 6 hacia abajo
	add a,006h		;9777
	ld (0c28ch),a		;9779
	ld a,(0c290h)		;977c
	add a,006h		;977f
	ld (0c290h),a		;9781
	ret			;9784
trozos_se_separan:
	ld a,(0c28dh)		;9785   ; uno 6 a la derecha y el otro 6 a la izquierda
	add a,006h		;9788
	ld (0c28dh),a		;978a
	ld a,(0c291h)		;978d
	sub 006h		;9790
	ld (0c291h),a		;9792
	ret			;9795
toca_trozo:
	push hl			;9796
	ld a,(0c22ch)		;9797   ; a menos de 12 de Lupin en Y...
	ld b,(hl)			;979a   ; la Y del trozo
	ld l,a			;979b
	ld h,000h		;979c
	ld e,b			;979e
	ld d,000h		;979f
	xor a			;97a1
	sbc hl,de		;97a2   ; menos la de Lupin
	ld a,l			;97a4
	bit 7,h		;97a5   ; en valor absoluto
	jr z,L_97AA		;97a7
	cpl			;97a9
L_97AA:
	pop hl			;97aa
	cp 00ch		;97ab   ; 12 o mas: no
	ret nc			;97ad
	inc hl			;97ae
	ld a,(0c22dh)		;97af   ; ...y en X: hiere (p02:98CF)
	ld b,(hl)			;97b2   ; la X
	ld l,a			;97b3
	ld h,000h		;97b4
	ld e,b			;97b6
	ld d,000h		;97b7
	xor a			;97b9
	sbc hl,de		;97ba   ; menos la de Lupin
	ld a,l			;97bc
	bit 7,h		;97bd   ; en valor absoluto
	jr z,L_97C2		;97bf
	cpl			;97c1
L_97C2:
	cp 00ch		;97c2   ; 12 o mas: no
	ret nc			;97c4
	call hiere_lupin_fuerte		;97c5   ; hiere
	ret			;97c8
lupin_en_columna_20:
	ld b,020h		;97c9
	jr L_97DB		;97cb
lupin_en_columna_80:
	ld b,080h		;97cd
	jr L_97DB		;97cf
lupin_en_columna_D0:
	ld b,0d0h		;97d1
	jr L_97DB		;97d3
lupin_en_columna_30:
	ld b,030h		;97d5
	jr L_97DB		;97d7
lupin_en_columna_B0:
	ld b,0b0h		;97d9
L_97DB:
	ld a,(0c22dh)		;97db   ; A = 0 si la X de Lupin (de 16 en 16) es B
	and 0f0h		;97de
	cp b			;97e0
	jr z,L_97E6		;97e1
	ld a,001h		;97e3
	ret			;97e5
L_97E6:
	xor a			;97e6
	ret			;97e7

; ----------------------------------------------------------------------
; El objeto de tipo 23 (p00:5452): estado DAA5, casilla 4 (C284): algo que aparece a ratos en
; (79h, A6h) o (86h, A5h) con dos dibujos (juego 17 cuadros 3 y 4) y hiere al tocarlo.
; ----------------------------------------------------------------------
tarea_tipo_23:
	di			;97e8
	ld hl,tarea_tipo_23		;97e9
	call 04a98h		;97ec   ; a la cola
	ei			;97ef
	ld a,(0daa5h)		;97f0   ; por el estado
	cp 001h		;97f3
	jr z,L_9804		;97f5
	cp 003h		;97f7
	jp z,L_9831		;97f9
	call 0418eh		;97fc   ; 1 de 32
	and 01fh		;97ff
	or a			;9801
	jr nz,L_9828		;9802
L_9804:
	ld a,001h		;9804
	ld (0c2b4h),a		;9806   ; casilla viva
	ld a,003h		;9809
	ld (0daa5h),a		;980b   ; estado 3
	ld a,020h		;980e   ; un sprite en (79h, A6h), patron C0h
	ld bc,0a679h		;9810
	ld h,0c0h		;9813
	ld ix,0c284h		;9815
	call 04d36h		;9819
	ld a,002h		;981c
	ld bc,01103h		;981e   ; juego 17, cuadro 3
	ld de,0c017h		;9821
	call 04abah		;9824
	ret			;9827
L_9828:
	ld a,(0e3e5h)		;9828   ; el choque
	cp 001h		;982b
	call z,hiere_lupin		;982d   ; hiere
	ret			;9830
L_9831:
	call 0418eh		;9831   ; 1 de 16
	and 00fh		;9834
	or a			;9836
	ret nz			;9837
	ld a,001h		;9838
	ld (0c2b4h),a		;983a
	ld a,002h		;983d
	ld (0daa5h),a		;983f   ; estado 2
	ld a,020h		;9842   ; en (86h, A5h)
	ld bc,0a586h		;9844
	ld h,0c0h		;9847
	ld ix,0c284h		;9849
	call 04d36h		;984d
	ld a,002h		;9850
	ld bc,01104h		;9852   ; juego 17, cuadro 4
	ld de,0c017h		;9855
	call 04abah		;9858
	ret			;985b

; ----------------------------------------------------------------------
; El objeto de tipo 13 (p00:5351): Clarisse (juego 12, cuadro 0, patrones 20h) en E38D, casilla 1.
; Si Lupin lo toca sin los dos objetos de la fase (y sin la salida abierta), se los da (E1CD = 3);
; con la fase 7 acabada (E1D0), acaba la fase (DAB0). Si se le hiere (choque 2 o mas), GAME OVER en
; el acto (DAAF y DAAE).
; ----------------------------------------------------------------------
tarea_tipo_13:
	ld bc,(0e38dh)		;985c
	ld de,(0e38dh)		;9860   ; dos sprites en E38D
	ld a,e			;9864
	add a,010h		;9865
	ld e,a			;9867
	ld a,032h		;9868
	ld h,020h		;986a
	ld ix,0c24ch		;986c
	call 04d36h		;9870
	ld a,005h		;9873   ; su dibujo
	ld bc,00c00h		;9875
	ld de,02009h		;9878
	call 04abah		;987b
	ld a,001h		;987e
	ld (0c2b1h),a		;9880   ; casilla 1 viva
tarea_tipo_13_2:
	ld a,(0e3e2h)		;9883   ; el choque
	cp 002h		;9886
	jr nc,L_98C6		;9888   ; herido: GAME OVER
	ld a,(0e1cdh)		;988a   ; ya con los dos objetos
	cp 003h		;988d
	jr z,L_98AB		;988f
	ld a,(0e3e2h)		;9891   ; sin tocar: nada
	or a			;9894
	jr z,L_98BD		;9895
	cp 001h		;9897
	jr nz,L_98C6		;9899
	ld a,(0e1a1h)		;989b   ; la salida abierta: nada
	or a			;989e
	jr nz,L_98AB		;989f
	call L_9152		;98a1   ; los dos objetos al marcador...
	ld a,003h		;98a4
	ld (0e1cdh),a		;98a6   ; ...E1CD = 3
	jr L_98BD		;98a9
L_98AB:
	ld a,(0e3e2h)		;98ab
	cp 001h		;98ae
	jr nz,L_98BD		;98b0
	ld a,(0e1d0h)		;98b2   ; E1D0 (la fase 7)...
	or a			;98b5
	jr z,L_98BD		;98b6
	ld a,001h		;98b8
	ld (0dab0h),a		;98ba   ; ...DAB0 = 1: acabada
L_98BD:
	di			;98bd
	ld hl,tarea_tipo_13_2		;98be   ; a la cola
	call 04a98h		;98c1
	ei			;98c4
	ret			;98c5
L_98C6:
	ld a,001h		;98c6   ; DAAF = DAAE = 1: GAME OVER
	ld (0daafh),a		;98c8
	ld (0daaeh),a		;98cb
	ret			;98ce
hiere_lupin_fuerte:
	xor a			;98cf   ; E3DE = 0: hasta 5 puntos
	jr L_98D4		;98d0

; ----------------------------------------------------------------------
; Lupin herido: si no esta parpadeando ni herido hace poco (E1CC), el sonido 18h, E1CC = 1 (su
; reloj C197), el dibujo de herido (1Bh) si no esta en la escalera, y le quita LIFE: nada con la
; contrasena YPJPMPPMR (E1A6, invencible); si no 1 punto, y si no tiene el objeto de E1CF otro mas, y
; entrando por p02:98CF otros 3.
; ----------------------------------------------------------------------
hiere_lupin:
	ld a,001h		;98d2
L_98D4:
	ld (0e3deh),a		;98d4   ; E3DE = 1: como mucho 2 puntos
	ld a,(0e1cch)		;98d7   ; ya herido: nada
	or a			;98da
	ret nz			;98db
	ld a,(0e1cbh)		;98dc   ; parpadeando: nada
	or a			;98df
	ret nz			;98e0
	ld a,018h		;98e1   ; el sonido 18h
	call 045beh		;98e3
	ld a,001h		;98e6   ; E1CC = 1
	ld (0e1cch),a		;98e8
	ld a,(0e1b0h)		;98eb   ; en la escalera, sin dibujo
	or a			;98ee
	jr nz,L_9916		;98ef
	push de			;98f1
	push ix		;98f2
	push iy		;98f4
	ld a,(0e1abh)		;98f6   ; dibujo 1Bh + direccion
	add a,01bh		;98f9
	ld c,a			;98fb
	ld b,000h		;98fc
	ld a,004h		;98fe
	ld de,00001h		;9900
	call 04abah		;9903
	ld hl,0c23ch		;9906   ; el arma fuera
	ld b,004h		;9909
	call 07a7ch		;990b
	call 07429h		;990e   ; y deja de atacar
	pop iy		;9911
	pop ix		;9913
	pop de			;9915
L_9916:
	ld a,(0e1a6h)		;9916   ; E1A6: invencible
	or a			;9919
	jr nz,L_9941		;991a
	ld a,001h		;991c   ; un punto
	call 05a04h		;991e
	ld a,(0e1cfh)		;9921   ; E1CF: solo uno
	or a			;9924
	jr nz,L_9941		;9925
	ld a,001h		;9927   ; otro
	call 05a04h		;9929
	ld a,(0e3deh)		;992c   ; E3DE: solo dos
	or a			;992f
	jr nz,L_9941		;9930
	ld a,001h		;9932   ; tres mas
	call 05a04h		;9934
	ld a,001h		;9937
	call 05a04h		;9939
	ld a,001h		;993c
	call 05a04h		;993e
L_9941:
	xor a			;9941
	ld (0c197h),a		;9942   ; C197 = 0
	ret			;9945

; ----------------------------------------------------------------------
; La bomba (DA9A): la paleta del color 0 parpadea, verde y gris, cada 4 cuadros, 16 veces.
; ----------------------------------------------------------------------
destello_bomba:
	ld a,(0da9ah)		;9946
	or a			;9949
	ret z			;994a
	ld a,(0e398h)		;994b   ; cada 4 cuadros
	inc a			;994e
	and 003h		;994f
	ld (0e398h),a		;9951
	or a			;9954
	ret nz			;9955
	ld a,(0e397h)		;9956   ; E397: cuenta 16
	inc a			;9959
	ld (0e397h),a		;995a
	cp 010h		;995d
	jr z,L_997F		;995f
	and 001h		;9961   ; impar: verde (00h, 7)...
	jr z,L_9972		;9963
	xor a			;9965
	ld de,00700h		;9966
	call 04475h		;9969
	ld a,001h		;996c   ; ...E399 = 1
	ld (0e399h),a		;996e
	ret			;9971
L_9972:
	ld a,077h		;9972   ; par: 77h, 7
	ld de,00707h		;9974
	call 04475h		;9977
	xor a			;997a
	ld (0e399h),a		;997b
	ret			;997e
L_997F:
	xor a			;997f   ; se acabo: E399 = 0, DA9A = 0
	ld (0da9ah),a		;9980
	ld (0e397h),a		;9983
	ret			;9986
pinta_2x2:
	ld a,b			;9987   ; B y C arriba, D y E debajo, en HL
	call 04559h		;9988   ; B arriba a la izquierda...
	ld a,c			;998b
	call 04559h		;998c   ; ...C a la derecha
	ld bc,003f8h		;998f   ; la fila de abajo (+3F8h)
	add hl,bc			;9992
	ld a,d			;9993
	call 04559h		;9994   ; D...
	ld a,e			;9997
	call 04559h		;9998   ; ...y E
	ret			;999b

; ----------------------------------------------------------------------
; La segunda tarea del tipo 12 (DA95): dos sprites (patrones 90h/94h, juego 17 cuadro 0Bh) en
; (D2h, 00h) que se mueven 8 a la izquierda con la Y de la tabla 9B22.
; ----------------------------------------------------------------------
tarea_tipo_12_b:
	di			;999c
	ld hl,tarea_tipo_12_b		;999d   ; a la cola
	call 04a98h		;99a0
	ei			;99a3
	ld a,(0da95h)		;99a4   ; por el estado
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
	ld (0e3d0h),a		;99b2   ; E3D0 = 0
	ld de,000d2h		;99b5   ; en (D2h, 0)
	ld (0c24ch),de		;99b8
	ld (0c250h),de		;99bc
	ld a,090h		;99c0   ; patrones 90h y 94h
	ld (0c24eh),a		;99c2
	ld a,094h		;99c5
	ld (0c252h),a		;99c7
	ld a,002h		;99ca
	ld bc,0110bh		;99cc
	ld de,09009h		;99cf
	call 04abah		;99d2   ; a la VRAM
	ld a,002h		;99d5
	ld (0da95h),a		;99d7   ; estado 2
	ret			;99da
L_99DB:
	ld hl,09b22h		;99db   ; la tabla
	ld a,(0e3d0h)		;99de
	inc a			;99e1
	and 007h		;99e2   ; 0-7
	ld (0e3d0h),a		;99e4
	or a			;99e7
	jr z,L_99FB		;99e8
	dec a			;99ea
	ld e,a			;99eb
	ld d,000h		;99ec
	add hl,de			;99ee
	ld b,008h		;99ef   ; 8 a la izquierda
	ld c,(hl)			;99f1
	ld a,002h		;99f2
	ld hl,0c24ch		;99f4
	call 04c77h		;99f7   ; mueve
	ret			;99fa
L_99FB:
	ld a,001h		;99fb
	ld (0da95h),a		;99fd   ; estado 1
	ret			;9a00

; ----------------------------------------------------------------------
; Lee una tecla para la contrasena: RETURN (fila 7 bit 7) acaba, BS (bit 5) borra la ultima; si no,
; recorre las filas 2-5 de la matriz contando desde 3Bh (asi A = 41h, ASCII) y la letra nueva (no
; la misma que antes) se apunta en DEFA y se pinta con la fuente de la BIOS.
; ----------------------------------------------------------------------
tecla_contrasena:
	ld iy,0def6h		;9a01
	ld a,(0def9h)		;9a05
	ld c,a			;9a08
	ld b,000h		;9a09
	ld ix,0defah		;9a0b   ; donde va la letra
	add ix,bc		;9a0f
	ld a,007h		;9a11   ; fila 7
	call 00141h		;9a13   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 7,a		;9a16
	jp z,L_9A97		;9a18   ; RETURN: se acaba
	bit 5,a		;9a1b   ; BS
	jr nz,L_9A4B		;9a1d
	ld a,(0df1ah)		;9a1f   ; aun pulsada: nada
	or a			;9a22
	jr nz,L_9A4F		;9a23
	ld a,(0def9h)		;9a25   ; nada escrito
	or a			;9a28
	jr z,L_9A4B		;9a29
	dec a			;9a2b
	ld (0def9h),a		;9a2c   ; una letra menos...
	inc a			;9a2f
	ld c,a			;9a30
	ld b,000h		;9a31
	ld hl,0def9h		;9a33
	add hl,bc			;9a36
	xor a			;9a37
	ld (hl),a			;9a38   ; ...a 0
	ld hl,(0def7h)		;9a39   ; la flecha atras
	ld bc,00004h		;9a3c
	xor a			;9a3f
	sbc hl,bc		;9a40
	ld (0def7h),hl		;9a42
	ld a,001h		;9a45
	ld (0df1ah),a		;9a47   ; DF1A = 1: BS pulsada
	ret			;9a4a
L_9A4B:
	xor a			;9a4b
	ld (0df1ah),a		;9a4c
L_9A4F:
	ld bc,03b02h		;9a4f   ; filas 2-5 desde la tecla 3Bh
L_9A52:
	ld d,008h		;9a52
L_9A54:
	call tecla_siguiente		;9a54   ; la tecla siguiente (p02:9A9C)
	ld a,d			;9a57
	or a			;9a58
	jr z,L_9A89		;9a59
	ld a,b			;9a5b
	cp 041h		;9a5c   ; menos de A: no
	jr c,L_9A85		;9a5e
	ld a,(0def9h)		;9a60
	or a			;9a63
	jr z,L_9A6C		;9a64
	ld a,(0df24h)		;9a66   ; la misma de antes: no
	cp b			;9a69
	jr z,L_9A88		;9a6a
L_9A6C:
	call pinta_letra		;9a6c   ; se pinta (p02:9AAF)
	ld a,b			;9a6f
	ld (0df24h),a		;9a70
	ld (ix+000h),b		;9a73   ; en DEFA+n
	inc ix		;9a76
	ld a,(0def9h)		;9a78
	inc a			;9a7b
	ld (0def9h),a		;9a7c
	cp (iy+000h)		;9a7f   ; 10: se acaba
	jr nc,L_9A97		;9a82
	ret			;9a84
L_9A85:
	jp L_9A54		;9a85
L_9A88:
	ret			;9a88
L_9A89:
	inc c			;9a89   ; la fila siguiente
	ld a,006h		;9a8a
	cp c			;9a8c
	jp nz,L_9A52		;9a8d
	xor a			;9a90
	ld a,000h		;9a91   ; ninguna: DF24 = 0
	ld (0df24h),a		;9a93
	ret			;9a96
L_9A97:
	xor a			;9a97
	ld (0def5h),a		;9a98   ; DEF5 = 0: RETURN
	ret			;9a9b
tecla_siguiente:
	ld a,d			;9a9c   ; cada bit de la fila (B = el codigo)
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
pinta_letra:
	push af			;9aaf
	push bc			;9ab0
	push de			;9ab1
	push hl			;9ab2
	push ix		;9ab3
	push iy		;9ab5
	ld e,b			;9ab7   ; la letra *8...
	ld d,000h		;9ab8
	ld c,003h		;9aba
	call desplaza_e		;9abc
	ld hl,(0f920h)		;9abf   ; ...en la fuente de la BIOS (CGPNT, F920)
	add hl,de			;9ac2
	ld b,008h		;9ac3
	ld iy,0df1bh		;9ac5   ; sus 8 lineas a DF1B (RDSLT del slot de la BIOS, F91F)
L_9AC9:
	ld a,(0f91fh)		;9ac9
	push bc			;9acc
	call 0000ch		;9acd   ; BIOS RDSLT - Reads the value of an address in another slot
	pop bc			;9ad0
	ld (iy+000h),a		;9ad1
	inc iy		;9ad4
	inc hl			;9ad6
	djnz L_9AC9		;9ad7
	ld hl,(0def7h)		;9ad9   ; en la VRAM de la flecha
	ld iy,0df1bh		;9adc
	ld b,008h		;9ae0
L_9AE2:
	push hl			;9ae2
	ld c,004h		;9ae3
L_9AE5:
	ld a,000h		;9ae5
	rlc (iy+000h)		;9ae7   ; cada punto a color 15 (F0h o 0Fh)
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
	ld de,00080h		;9b01   ; la linea de abajo
	add hl,de			;9b04
	djnz L_9AE2		;9b05
	ld hl,(0def7h)		;9b07   ; la flecha 4 bytes a la derecha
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
desplaza_e:
	dec c			;9b1a
	ret m			;9b1b
	sla e		;9b1c   ; DE * 2^C
	rl d		;9b1e
	jr desplaza_e		;9b20

; ----------------------------------------------------------------------
; DATOS tabla_9B22: Ocho bytes que p02:99DB recorre con el contador E3D0 (0-7)
;   0x9b22..0x9b2a  (8 bytes)
DATA_tabla_9B22:
	defb 084h,082h,081h,000h,001h,002h,004h,004h	; 9b22  ........

; ======================================================================
; CODIGO 0x9b2a..0x9b3b  (17 bytes)
; ======================================================================


espera_espacio:
	xor a			;9b2a
	ld (0c198h),a		;9b2b
L_9B2E:
	ld a,(0c198h)		;9b2e   ; espera un boton...
	or a			;9b31
	jr z,L_9B2E		;9b32
	bit 0,a		;9b34   ; ...que sea espacio
	jr z,espera_espacio		;9b36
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


espera_50_segundos:
	ld b,032h		;9b3f
	jr espera_segundos		;9b41
espera_8_segundos:
	ld b,008h		;9b43
	jr espera_segundos		;9b45
espera_4_segundos:
	ld b,004h		;9b47

; ----------------------------------------------------------------------
; Espera B segundos (C193) o espacio; vuelve con A = FFh al acabar el tiempo o por p00:4993 con 0.
; ----------------------------------------------------------------------
espera_segundos:
	xor a			;9b49
	ld (0c193h),a		;9b4a   ; C193 = 0
L_9B4D:
	xor a			;9b4d
	ld (0c198h),a		;9b4e
L_9B51:
	ld a,(0c193h)		;9b51   ; los segundos
	cp b			;9b54
	jr z,L_9B64		;9b55
	ld a,(0c198h)		;9b57   ; un boton
	or a			;9b5a
	jr z,L_9B51		;9b5b
	bit 0,a		;9b5d   ; espacio
	jr z,L_9B4D		;9b5f
	jp 04993h		;9b61   ; espacio: A = 0
L_9B64:
	ld a,0ffh		;9b64   ; tiempo: FFh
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


directorio_musica:
	ld de,0f200h		;9b68   ; las 4 palabras de HL (B000 del banco 15) a F200
	ld bc,00008h		;9b6b
	ldir		;9b6e
	ret			;9b70
calla:
	xor a			;9b71
	ld (0f20bh),a		;9b72   ; sin canales en marcha
	ld (0f20ah),a		;9b75
	ld (0f20ch),a		;9b78
	ld a,0ffh		;9b7b   ; F20E = FFh
	ld (0f20eh),a		;9b7d
	call voces_a_cero		;9b80   ; las 8 voces a 0 y GICINI
	call 00090h		;9b83   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement
	ret			;9b86

; ----------------------------------------------------------------------
; Arranca la cancion o efecto A (0-37): su lista de fichas (canal, puntero) de la tabla (F200). El canal
; va a una de las 8 voces (p02:9F27: 80h-82h musica en las voces 1, 3 y 5; 0-3 efectos en las
; 0, 2, 4 y 6); cada voz son 22h bytes desde F20F. Las voces que entran se apagan en F20B mientras se
; preparan y luego se encienden juntas.
; ----------------------------------------------------------------------
arranca_cancion:
	push af			;9b87
	push bc			;9b88
	push de			;9b89
	push hl			;9b8a
	push ix		;9b8b
	push iy		;9b8d
	ld l,a			;9b8f   ; A*2...
	ld h,000h		;9b90
	add hl,hl			;9b92
	ex de,hl			;9b93
	ld ix,(0f200h)		;9b94   ; ...en la tabla de canciones (F200)
	add ix,de		;9b98
	ld l,(ix+000h)		;9b9a   ; HL = IX = la lista de la cancion
	ld h,(ix+001h)		;9b9d
	push hl			;9ba0
	pop ix		;9ba1
	ld bc,00000h		;9ba3   ; C = las voces que usa, B = cuantas
	ld d,000h		;9ba6
L_9BA8:
	ld a,(hl)			;9ba8   ; el canal
	ld e,a			;9ba9
	and 00ch		;9baa   ; con los bits 2-3: fin de la lista
	jr nz,L_9BC4		;9bac
	ld a,e			;9bae
	call canal_a_voz		;9baf   ; su voz...
	ld e,a			;9bb2
	ld iy,09ee0h		;9bb3   ; ...y su bit (tabla 9EE0)
	add iy,de		;9bb7
	ld a,(iy+000h)		;9bb9
	or c			;9bbc
	ld c,a			;9bbd
	inc hl			;9bbe   ; la ficha siguiente (3 bytes)
	inc hl			;9bbf
	inc hl			;9bc0
	inc b			;9bc1
	jr nz,L_9BA8		;9bc2
L_9BC4:
	ld a,b			;9bc4
	or a			;9bc5
	jr z,L_9C0A		;9bc6
	ld a,c			;9bc8   ; esas voces fuera de F20B mientras tanto
	cpl			;9bc9
	ld e,a			;9bca
	ld a,(0f20bh)		;9bcb
	and e			;9bce
	ld (0f20bh),a		;9bcf
L_9BD2:
	ld a,(ix+000h)		;9bd2   ; cada ficha: la voz...
	call canal_a_voz		;9bd5
	ld iy,0f20fh		;9bd8   ; ...IY = F20F + 22h*voz
	ld de,00022h		;9bdc
	or a			;9bdf
	jr z,L_9BE7		;9be0
L_9BE2:
	add iy,de		;9be2
	dec a			;9be4
	jr nz,L_9BE2		;9be5
L_9BE7:
	call voz_a_cero		;9be7   ; la voz a 0 (p02:9F11)
	ld a,(ix+001h)		;9bea   ; su puntero (+8/+9)
	ld (iy+008h),a		;9bed
	ld a,(ix+002h)		;9bf0
	ld (iy+009h),a		;9bf3
	ld a,0ffh		;9bf6   ; +0 = FFh: en marcha
	ld (iy+000h),a		;9bf8
	inc ix		;9bfb
	inc ix		;9bfd
	inc ix		;9bff
	djnz L_9BD2		;9c01
	ld a,(0f20bh)		;9c03   ; y todas a la vez en F20B
	or c			;9c06
	ld (0f20bh),a		;9c07
L_9C0A:
	pop iy		;9c0a   ; repone los registros
	pop ix		;9c0c
	pop hl			;9c0e
	pop de			;9c0f
	pop bc			;9c10
	pop af			;9c11
	ret			;9c12

; ----------------------------------------------------------------------
; Un cuadro del motor (lo llama la interrupcion con el banco 15 puesto): para cada una de las 8
; voces encendidas (F20B) lee sus bytes cuando la nota anterior acaba (+1 = 0), aplica las
; envolventes de volumen (+5) y de tono (+4) o el portamento (+13), y escribe el canal del PSG si no lo ha
; escrito ya otra voz este cuadro (F20E): los efectos (voces pares) van antes y tapan a la musica.
; ----------------------------------------------------------------------
paso_musica:
	ld a,(0f20ch)		;9c13   ; F20C: en pausa (p02:9D40)
	or a			;9c16
	jp nz,L_9D3F		;9c17
	ld a,(0f20bh)		;9c1a   ; F20B: ninguna voz
	or a			;9c1d
	jp z,L_9D3F		;9c1e
	ld ix,0f20fh		;9c21   ; la voz 0
	ld e,001h		;9c25   ; E = su bit, D = su numero
	ld d,000h		;9c27
L_9C29:
	ld a,(0f20bh)		;9c29   ; apagada
	and e			;9c2c
	jp z,L_9D2C		;9c2d
	ld a,(ix+000h)		;9c30   ; +0: sin nada
	or a			;9c33
	jp z,L_9D2C		;9c34
L_9C37:
	ld a,(ix+001h)		;9c37   ; +1: la nota sigue sonando
	or a			;9c3a
	jr nz,L_9C54		;9c3b
	ld h,(ix+009h)		;9c3d   ; +8/+9: el siguiente byte
	ld l,(ix+008h)		;9c40
	ld a,(hl)			;9c43
	and 0e0h		;9c44   ; sus 3 bits altos (x2)...
	rrca			;9c46
	rrca			;9c47
	rrca			;9c48
	rrca			;9c49
	ld iy,09d59h		;9c4a   ; ...en la tabla 9D59
	call salta_tabla_iy		;9c4e
	ld a,(hl)			;9c51   ; A = el byte
	jp (iy)		;9c52   ; nota, duracion u orden
L_9C54:
	ld a,(ix+013h)		;9c54   ; +13: portamento
	or a			;9c57
	jr z,L_9C5F		;9c58
	call portamento		;9c5a   ; el portamento (p02:9F42)
	jr L_9C6D		;9c5d
L_9C5F:
	ld a,(ix+005h)		;9c5f   ; +5: envolvente de volumen
	or a			;9c62
	call nz,paso_envolvente_volumen		;9c63
	ld a,(ix+004h)		;9c66   ; +4: envolvente de tono
	or a			;9c69
	call nz,paso_envolvente_tono		;9c6a
L_9C6D:
	ld b,d			;9c6d   ; B = el canal del PSG (voz/2)
	srl b		;9c6e
	ld a,(0f20eh)		;9c70   ; ya escrito este cuadro: no
	cp b			;9c73
	jp z,L_9CFB		;9c74
	ld a,b			;9c77
	ld (0f20eh),a		;9c78
	ld a,(ix+014h)		;9c7b   ; +14: el canal ocupado por otra
	or a			;9c7e
	jp nz,L_9CFB		;9c7f
	push de			;9c82
	ld e,000h		;9c83
	ld c,d			;9c85
	ld h,(ix+00fh)		;9c86   ; +0E/+0F: el periodo
	ld l,(ix+00eh)		;9c89
	ld a,h			;9c8c
	or l			;9c8d
	jr z,L_9CE2		;9c8e   ; 0: silencio
	ld a,(ix+010h)		;9c90   ; + la desafinacion (+10)...
	call con_signo		;9c93
	add hl,bc			;9c96
	ld a,(ix+011h)		;9c97   ; ...+ la envolvente de tono (+11)
	call con_signo		;9c9a
	add hl,bc			;9c9d
	ld c,d			;9c9e
	ld a,d			;9c9f   ; el canal 3 (voces 6 y 7) es el ruido
	and 006h		;9ca0
	ld e,l			;9ca2   ; R0/2/4: periodo bajo
	call 00093h		;9ca3   ; BIOS WRTPSG - Writes data to PSG-register
	cp 006h		;9ca6
	jr z,L_9CEC		;9ca8
	inc a			;9caa
	ld e,h			;9cab   ; R1/3/5: periodo alto
	call 00093h		;9cac   ; BIOS WRTPSG - Writes data to PSG-register
	ld d,000h		;9caf
	ld a,(ix+017h)		;9cb1   ; +17: envolvente del PSG
	or a			;9cb4
	jr z,L_9CD1		;9cb5
	ld d,010h		;9cb7
	ld e,(ix+01ah)		;9cb9   ; R13 = la forma (+1A)
	ld a,00dh		;9cbc
	call 00093h		;9cbe   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+018h)		;9cc1   ; R11 (+18)
	ld a,00bh		;9cc4
	call 00093h		;9cc6   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+019h)		;9cc9   ; R12 (+19)
	ld a,00ch		;9ccc
	call 00093h		;9cce   ; BIOS WRTPSG - Writes data to PSG-register
L_9CD1:
	ld a,(ix+015h)		;9cd1   ; volumen = +15 - +16 (sin bajar de 0)
	sub (ix+016h)		;9cd4
	jp p,L_9CDB		;9cd7
	xor a			;9cda
L_9CDB:
	and 00fh		;9cdb   ; | 10h si hay envolvente del PSG
	or d			;9cdd
	ld e,a			;9cde
	ld (ix+014h),d		;9cdf   ; +14 = ocupado
L_9CE2:
	ld a,c			;9ce2   ; R8/9/10: el volumen
	srl a		;9ce3
	add a,008h		;9ce5
	call 00093h		;9ce7   ; BIOS WRTPSG - Writes data to PSG-register
	jr L_9CFA		;9cea
L_9CEC:
	ld e,09ch		;9cec   ; el ruido: R6 = el periodo...
L_9CEE:
	ld a,007h		;9cee   ; ...y R7 = 9Ch: ruido en el canal C
	call 00093h		;9cf0   ; BIOS WRTPSG - Writes data to PSG-register
	ld c,004h		;9cf3   ; su volumen en R10
	ld d,000h		;9cf5
	jp L_9CD1		;9cf7
L_9CFA:
	pop de			;9cfa
L_9CFB:
	ld h,(ix+003h)		;9cfb   ; +2/+3: lo que queda de la nota
	ld l,(ix+002h)		;9cfe
	dec hl			;9d01
	ld a,h			;9d02
	or l			;9d03
	ld (ix+003h),h		;9d04
	ld (ix+002h),l		;9d07
	jp nz,L_9D2C		;9d0a   ; aun suena
	ld a,(ix+005h)		;9d0d   ; acabada: las envolventes desde el principio
	call envolvente_volumen		;9d10
	ld a,(ix+004h)		;9d13
	call envolvente_tono		;9d16
	ld a,(ix+021h)		;9d19   ; la duracion otra vez (+20/+21)
	ld (ix+003h),a		;9d1c
	ld a,(ix+020h)		;9d1f
	ld (ix+002h),a		;9d22
	xor a			;9d25   ; +1 = 0: a leer el siguiente byte
	ld (ix+001h),a		;9d26
	ld (ix+014h),a		;9d29
L_9D2C:
	ld bc,00022h		;9d2c   ; la voz siguiente
	add ix,bc		;9d2f
	sla e		;9d31
	inc d			;9d33
	ld a,d			;9d34
	cp 008h		;9d35
	jp nz,L_9C29		;9d37
	ld a,0ffh		;9d3a   ; F20E = FFh
	ld (0f20eh),a		;9d3c
L_9D3F:
	ret			;9d3f
pausa_psg:
	ld a,0ffh		;9d40   ; F20C = FFh y R7 = BFh: todo callado
	ld (0f20ch),a		;9d42
	ld e,0bfh		;9d45
	ld a,007h		;9d47
	call 00093h		;9d49   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9d4c
sigue_psg:
	ld e,0b8h		;9d4d   ; R7 = B8h (tono en A, B y C) y F20C = 0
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



; ----------------------------------------------------------------------
; Los bytes 00-7F: una nota. El nibble bajo: 0-11 la nota (periodos de 9EE8), 12-15 silencio; los
; bits 4-6 la octava (el periodo /2 cada una).
; ----------------------------------------------------------------------
byte_nota:
	ld b,000h		;9d69
	ld (ix+00eh),b		;9d6b   ; el periodo a 0
	ld (ix+00fh),b		;9d6e
	ld c,a			;9d71   ; nibble 12-15: silencio
	and 00ch		;9d72
	cp 00ch		;9d74
	jr z,L_9DA5		;9d76
	call transpone		;9d78   ; la nota transpuesta (p02:9FC2, los semitonos de +12)
	ld a,c			;9d7b
	ld b,c			;9d7c
	and 00fh		;9d7d   ; la nota...
	add a,a			;9d7f
	ld c,a			;9d80
	ld a,b			;9d81
	ld b,000h		;9d82
	ld iy,09ee8h		;9d84   ; ...su periodo en la tabla 9EE8
	add iy,bc		;9d88
	ld c,(iy+000h)		;9d8a
	ld b,(iy+001h)		;9d8d
	and 070h		;9d90   ; la octava
	jr z,L_9D9F		;9d92
	rrca			;9d94
	rrca			;9d95
	rrca			;9d96
	rrca			;9d97
L_9D98:
	srl b		;9d98   ; /2 por cada una
	rr c		;9d9a
	dec a			;9d9c
	jr nz,L_9D98		;9d9d
L_9D9F:
	ld (ix+00fh),b		;9d9f   ; +0E/+0F = el periodo
	ld (ix+00eh),c		;9da2
L_9DA5:
	ld a,0ffh		;9da5   ; +1 = FFh: sonando
	ld (ix+001h),a		;9da7
	jp siguiente_byte		;9daa
byte_duracion:
	sub 080h		;9dad   ; 80h-DFh: la duracion n-80h de la tabla (F202)
	ld c,a			;9daf
	ld b,000h		;9db0
	ld iy,(0f202h)		;9db2
	add iy,bc		;9db6
	ld a,(iy+000h)		;9db8   ; en +2 (lo que queda) y +20 (para la siguiente)
	ld (ix+002h),a		;9dbb
	ld (ix+003h),b		;9dbe
	ld (ix+020h),a		;9dc1
	ld (ix+021h),b		;9dc4
	jp siguiente_byte		;9dc7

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


byte_orden:
	and 00fh		;9dea   ; E0h-FFh: una orden, por el nibble bajo (tabla 9DCA); A = su primer parametro
	add a,a			;9dec
	ld iy,09dcah		;9ded
	call salta_tabla_iy		;9df1
	inc hl			;9df4
	ld a,(hl)			;9df5
	jp (iy)		;9df6
orden_E0:
	ld (ix+005h),a		;9df8   ; E0 n: la envolvente de volumen n (+5) y el volumen al maximo (+15 = 15)
	call envolvente_volumen		;9dfb
	ld a,00fh		;9dfe
	ld (ix+015h),a		;9e00
	jp siguiente_byte		;9e03
orden_E1:
	ld (ix+004h),a		;9e06   ; E1 n: la envolvente de tono n (+4)
	call envolvente_tono		;9e09
	jp siguiente_byte		;9e0c
orden_E2:
	ld (ix+016h),a		;9e0f   ; E2 n: bajar el volumen n (+16)
	jp siguiente_byte		;9e12
orden_E3:
	ld (ix+01ah),a		;9e15   ; E3 a b c: la envolvente del PSG: forma a (R13), periodo b, c (R11, R12) y +17 = 10h
	inc hl			;9e18
	ld a,(hl)			;9e19
	ld (ix+019h),a		;9e1a
	inc hl			;9e1d
	ld a,(hl)			;9e1e
	ld (ix+018h),a		;9e1f
	ld a,010h		;9e22
	ld (ix+017h),a		;9e24
	jp siguiente_byte		;9e27
orden_E4:
	xor a			;9e2a   ; E4: sin la envolvente del PSG
	ld (ix+017h),a		;9e2b
	jp L_9ED7		;9e2e
orden_E5:
	ld (ix+00fh),a		;9e31   ; E5 a b: el periodo a mano (alto, bajo) y suena
	inc hl			;9e34
	ld a,(hl)			;9e35
	ld (ix+00eh),a		;9e36
	ld a,0ffh		;9e39
	ld (ix+001h),a		;9e3b
	jp siguiente_byte		;9e3e
orden_E6:
	ld (ix+003h),a		;9e41   ; E6 a b: la duracion a mano (alto, bajo)
	ld (ix+021h),a		;9e44
	inc hl			;9e47
	ld a,(hl)			;9e48
	ld (ix+002h),a		;9e49
	ld (ix+020h),a		;9e4c
	jp siguiente_byte		;9e4f
orden_E7:
	ld (ix+013h),a		;9e52   ; E7 a b c d: portamento: paso a (+13), duracion b, periodo c d
	inc hl			;9e55   ; E7 a: el paso (+13)...
	ld a,(hl)			;9e56
	ld (ix+002h),a		;9e57   ; b: la duracion (+2, +20)
	ld (ix+020h),a		;9e5a
	xor a			;9e5d   ; (+3 = +21 = 0)
	ld (ix+003h),a		;9e5e
	ld (ix+021h),a		;9e61
	inc hl			;9e64
	ld a,(hl)			;9e65
	ld (ix+00fh),a		;9e66   ; c d: el periodo (+0F, +0E)
	inc hl			;9e69
	ld a,(hl)			;9e6a
	ld (ix+00eh),a		;9e6b
	ld a,0ffh		;9e6e   ; y suena
	ld (ix+001h),a		;9e70
	jp siguiente_byte		;9e73
orden_E8:
	ld (ix+01bh),a		;9e76   ; E8 n: abre un bucle de n vueltas (+1B) y apunta donde empieza (+1C/+1D)
	inc hl			;9e79
	ld (ix+01dh),h		;9e7a
	ld (ix+01ch),l		;9e7d
	jp L_9ED7		;9e80
orden_E9:
	ld b,(ix+01bh)		;9e83   ; E9: cierra el bucle: otra vuelta si quedan
	dec b			;9e86
	jr z,L_9E8F		;9e87
	ld h,(ix+01dh)		;9e89
	ld l,(ix+01ch)		;9e8c
L_9E8F:
	ld (ix+01bh),b		;9e8f
	jp L_9ED7		;9e92
orden_EA:
	push hl			;9e95   ; EA d: llamada: guarda la vuelta (+1E/+1F) y salta a la direccion + d (p02:9F3C)
	inc hl			;9e96
	inc hl			;9e97
	ld (ix+01fh),h		;9e98
	ld (ix+01eh),l		;9e9b
	pop hl			;9e9e
	call salto_relativo		;9e9f
	jp L_9ED7		;9ea2
orden_EB:
	ld h,(ix+01fh)		;9ea5   ; EB: vuelve de la llamada
	ld l,(ix+01eh)		;9ea8
	jp L_9ED7		;9eab
orden_EC:
	call salto_relativo		;9eae   ; EC d: salta a la direccion + d (la cancion se repite)
	jp L_9ED7		;9eb1
orden_ED:
	ld (ix+010h),a		;9eb4   ; ED n: desafinacion (+10)
	jp siguiente_byte		;9eb7
orden_EE:
	ld (ix+012h),a		;9eba   ; EE n: transpone n semitonos (+12, con signo)
	jp siguiente_byte		;9ebd
orden_EF:
	xor a			;9ec0   ; EF: se acabo la voz: +0, +1 y el volumen a 0
	ld (ix+000h),a		;9ec1
	ld (ix+001h),a		;9ec4
	ld (ix+015h),a		;9ec7
	ld a,e			;9eca   ; si es de las de ruido, el mezclador como antes
	and 0c0h		;9ecb
	jp z,L_9C6D		;9ecd
	push de			;9ed0
	ld e,0b8h		;9ed1
	jp L_9CEE		;9ed3
siguiente_byte:
	inc hl			;9ed6   ; detras del parametro
L_9ED7:
	ld (ix+009h),h		;9ed7   ; +8/+9 = el puntero, y otro byte de la voz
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


voces_a_cero:
	ld iy,0f20fh		;9f00   ; las 8 voces a 0
	ld de,00022h		;9f04
	ld b,008h		;9f07
L_9F09:
	call voz_a_cero		;9f09
	add iy,de		;9f0c
	djnz L_9F09		;9f0e
	ret			;9f10
voz_a_cero:
	push iy		;9f11   ; los 22h bytes de la voz IY a 0 y +15 = 15
	push bc			;9f13
	xor a			;9f14
	ld b,022h		;9f15
L_9F17:
	ld (iy+000h),a		;9f17   ; a 0
	inc iy		;9f1a   ; los 22h bytes
	djnz L_9F17		;9f1c
	pop bc			;9f1e
	pop iy		;9f1f
	ld a,00fh		;9f21   ; +15 = 15: el volumen al maximo
	ld (iy+015h),a		;9f23
	ret			;9f26
canal_a_voz:
	and 083h		;9f27   ; (canal & 3) * 2, +1 con el bit 7 (la musica)
	add a,a			;9f29
	ret nc			;9f2a
	inc a			;9f2b
	ret			;9f2c
salta_tabla_iy:
	ld c,a			;9f2d   ; IY = la palabra A de la tabla IY
	ld b,000h		;9f2e
	add iy,bc		;9f30
	ld c,(iy+000h)		;9f32
	ld b,(iy+001h)		;9f35
	push bc			;9f38
	pop iy		;9f39
	ret			;9f3b
salto_relativo:
	ld c,(hl)			;9f3c   ; HL = HL + 2 + la palabra de HL
	inc hl			;9f3d
	ld b,(hl)			;9f3e
	inc hl			;9f3f
	add hl,bc			;9f40
	ret			;9f41
portamento:
	ld a,(ix+013h)		;9f42   ; el paso con signo (+13)...
	call con_signo		;9f45
	ld h,(ix+00fh)		;9f48   ; ...sumado al periodo
	ld l,(ix+00eh)		;9f4b
	add hl,bc			;9f4e
	ld (ix+00fh),h		;9f4f
	ld (ix+00eh),l		;9f52
	ret			;9f55
envolvente_volumen:
	dec a			;9f56   ; la envolvente A-1 de (F206): su cuenta (+7) y su puntero (+0C/+0D)
	ret m			;9f57
	add a,a			;9f58
	ld iy,(0f206h)		;9f59
	call salta_tabla_iy		;9f5d
	ld a,(iy+000h)		;9f60
	ld (ix+007h),a		;9f63
	ld (ix+00dh),b		;9f66
	ld (ix+00ch),c		;9f69
	ret			;9f6c
envolvente_tono:
	dec a			;9f6d   ; la envolvente A-1 de (F204): su cuenta (+6) y su puntero (+0A/+0B)
	ret m			;9f6e
	add a,a			;9f6f
	ld iy,(0f204h)		;9f70
	call salta_tabla_iy		;9f74
	ld a,(iy+000h)		;9f77
	ld (ix+006h),a		;9f7a
	ld (ix+00bh),b		;9f7d
	ld (ix+00ah),c		;9f80
	ret			;9f83
paso_envolvente_volumen:
	ld h,(ix+00dh)		;9f84   ; el valor siguiente al volumen (+15); al acabar su cuenta, la pareja siguiente
	ld l,(ix+00ch)		;9f87
	inc hl			;9f8a
	ld a,(hl)			;9f8b   ; el valor
	ld (ix+015h),a		;9f8c   ; al volumen (+15)
	dec (ix+007h)		;9f8f   ; la cuenta...
	ret nz			;9f92   ; ...sigue
	inc hl			;9f93
	ld a,(hl)			;9f94   ; la cuenta siguiente
	ld (ix+007h),a		;9f95
	ld (ix+00dh),h		;9f98   ; el puntero guardado
	ld (ix+00ch),l		;9f9b
	ret			;9f9e
paso_envolvente_tono:
	ld h,(ix+00bh)		;9f9f   ; el valor siguiente al tono (+11); al acabar su cuenta, la pareja siguiente
	ld l,(ix+00ah)		;9fa2   ; HL = el puntero
	inc hl			;9fa5
	ld a,(hl)			;9fa6   ; el valor
	ld (ix+011h),a		;9fa7   ; al tono (+11)
	dec (ix+006h)		;9faa   ; la cuenta
	ret nz			;9fad
	inc hl			;9fae
	ld a,(hl)			;9faf   ; la siguiente
	ld (ix+006h),a		;9fb0
	ld (ix+00bh),h		;9fb3   ; el puntero guardado
	ld (ix+00ah),l		;9fb6
	ret			;9fb9
con_signo:
	ld c,a			;9fba   ; BC = A con signo (bit 7: negativo)
	ld b,0ffh		;9fbb
	and 080h		;9fbd
	ret nz			;9fbf
	ld b,a			;9fc0
	ret			;9fc1

; ----------------------------------------------------------------------
; Transpone la nota C (octava en el nibble alto, nota 0-11 en el bajo) los semitonos de +12: hacia
; arriba con el bit 7 a 0, hacia abajo con el 7 a 1 (en complemento a dos), pasando de octava al
; cruzar 12.
; ----------------------------------------------------------------------
transpone:
	ld a,(ix+012h)		;9fc2
	or a			;9fc5
	ret z			;9fc6   ; 0: nada
	jp m,L_9FD8		;9fc7   ; negativo: hacia abajo
	call separa_nota		;9fca   ; separa octava (C) y nota (A); B = los semitonos
L_9FCD:
	inc a			;9fcd   ; un semitono arriba...
	cp 00ch		;9fce
	jr nz,L_9FD4		;9fd0   ; ...en 12, octava + 1
	inc c			;9fd2
	xor a			;9fd3
L_9FD4:
	djnz L_9FCD		;9fd4   ; B veces
	jr L_9FE6		;9fd6
L_9FD8:
	neg		;9fd8   ; los semitonos en positivo
	call separa_nota		;9fda
L_9FDD:
	dec a			;9fdd   ; un semitono abajo...
	jp p,L_9FE4		;9fde   ; ...bajo 0, octava - 1 y nota 11
	dec c			;9fe1
	ld a,00bh		;9fe2
L_9FE4:
	djnz L_9FDD		;9fe4
L_9FE6:
	sla c		;9fe6   ; octava al nibble alto...
	sla c		;9fe8
	sla c		;9fea
	sla c		;9fec
	or c			;9fee   ; ...con la nota
	ld c,a			;9fef
	ret			;9ff0
separa_nota:
	ld b,a			;9ff1   ; B = los semitonos, A = la nota, C = la octava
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
