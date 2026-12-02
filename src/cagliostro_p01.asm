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



; ----------------------------------------------------------------------
; Sigue la escena de la Zantetsuken (p00:5F06; el `ld ix,0C29Ch` de p00:5FFD acaba en 6000):
; la espada aparece arriba (dos sprites, juego 16 cuadro 0Dh), suena 0Eh, 2 segundos, y luego el
; dialogo de Goemon en seis lineas (texto del banco 15 en EE00, posiciones en EF80) letra a letra.
; Al final, a la fase 3, habitacion 5, con E1C7 = 3 (la espada nueva).
; ----------------------------------------------------------------------
L_6001:
	call 04d36h		;6001   ; dos sprites en (Y 0Fh, X 90h), patrones E0h
	ld a,002h		;6004   ; su dibujo: juego 16, cuadro 0Dh
	ld bc,0100dh		;6006
	ld de,0e01dh		;6009
	call 04abah		;600c
	ld a,00eh		;600f   ; el sonido 0Eh
	call 045beh		;6011
	xor a			;6014
	ld (0c193h),a		;6015   ; C193 = 0...
L_6018:
	call 0419bh		;6018   ; ...corre las tareas 2 segundos
	ld a,(0c193h)		;601b
	cp 002h		;601e
	jr nz,L_6018		;6020
	ld a,0d8h		;6022   ; la espada fuera
	ld (0c29ch),a		;6024
	ld (0c2a0h),a		;6027
	ld a,001h		;602a   ; la paleta de la fase 1
	ld (0dab1h),a		;602c
	call paleta_de_fase		;602f
	call 04498h		;6032
	call 044b4h		;6035   ; borra la pagina con 77h
	call 04490h		;6038
	ld bc,00a08h		;603b   ; R10 = 8
	call 00047h		;603e   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,077h		;6041   ; el color 15 a 77h, 7
	ld de,00f07h		;6043
	call 04475h		;6046
	ld a,00fh		;6049
	call 045dah		;604b   ; el banco 15
	ld hl,(0a00eh)		;604e   ; el texto (A00E) de (A010) bytes a EE00
	ld de,0ee00h		;6051
	ld bc,(0a010h)		;6054
	ldir		;6058
	ld a,00fh		;605a
	call 045dah		;605c
	ld hl,(0a016h)		;605f   ; las 6 posiciones y largos (A016, 18 bytes) a EF80
	ld de,0ef80h		;6062
	ld bc,00012h		;6065
	ldir		;6068
	ld ix,0ef80h		;606a
	ld de,0ee00h		;606e   ; desde el principio del texto
	ld b,006h		;6071   ; 6 lineas
L_6073:
	push bc			;6073
	ld l,(ix+000h)		;6074   ; donde
	ld h,(ix+001h)		;6077
	ld b,(ix+002h)		;607a   ; cuantas letras
	inc ix		;607d
	inc ix		;607f
	inc ix		;6081
	call 05885h		;6083   ; letra a letra (p00:5885)
	call 05822h		;6086   ; una espera
	pop bc			;6089
	djnz L_6073		;608a
	ld a,001h		;608c   ; E1C0 = 1, E1AA = FFh, E1BF = 28h: el fundido desde arriba
	ld (0e1c0h),a		;608e
	ld a,0ffh		;6091
	ld (0e1aah),a		;6093
	ld a,028h		;6096
	ld (0e1bfh),a		;6098
	call 0493ah		;609b   ; baja el color 15
	call 05822h		;609e
	call 046c1h		;60a1   ; el marcador como estaba
	ld a,(0e1cdh)		;60a4   ; con el bit 0 de E1CD: p02:91A5
	bit 0,a		;60a7
	call nz,091a5h		;60a9
	ld a,(0e1cdh)		;60ac   ; con el bit 1: p02:9195
	bit 1,a		;60af
	call nz,09195h		;60b1
	xor a			;60b4
	ld (0e1a3h),a		;60b5   ; E1A3 = 0
	ld a,003h		;60b8   ; la fase 3...
	ld (0dab1h),a		;60ba
	ld (0e1c7h),a		;60bd   ; ...E1C7 = 3...
	ld a,005h		;60c0   ; ...habitacion 5 del banco 8
	ld (0dab9h),a		;60c2
	ld a,008h		;60c5
	ld (0dab4h),a		;60c7
	ld hl,0e5d0h		;60ca   ; la paleta de la fase 3 (E5D0)
	call 05865h		;60cd
	ld bc,00808h		;60d0   ; R8 = 8
	call 00047h		;60d3   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;60d6
tarea_escena:
	ld a,(0c24dh)		;60d7   ; hasta que el sprite de C24D pase de A4h
	cp 0a4h		;60da
	ret c			;60dc
	di			;60dd
	ld hl,tarea_escena		;60de   ; para el cuadro siguiente
	call 04a98h		;60e1
	ei			;60e4
	ld hl,(0e3d4h)		;60e5   ; cada (E3D2) llamadas...
	dec hl			;60e8
	ld (0e3d4h),hl		;60e9
	ld a,h			;60ec
	or a			;60ed
	ret nz			;60ee
	ld a,004h		;60ef   ; ...los 4 sprites de C24C 1 a la izquierda (B = 81h)
	ld bc,08100h		;60f1
	ld hl,0c24ch		;60f4
	call 04c77h		;60f7
	ld hl,(0e3d2h)		;60fa
	ld (0e3d4h),hl		;60fd
	ret			;6100

; ----------------------------------------------------------------------
; Lupin muere (p00:41D1): sin parpadeo, calla, el sonido 19h y su caida en tres cuadros del juego 4
; (0Eh, 0Fh y 10h), medio segundo cada uno, y otro segundo y medio de espera.
; ----------------------------------------------------------------------
muere_lupin:
	xor a			;6101   ; E1CB = E1CC = 0: sin parpadeo
	ld (0e1cbh),a		;6102
	ld (0e1cch),a		;6105
	call 09b71h		;6108   ; calla la musica
	call 04d8ch		;610b   ; fuera los sprites menos los de Lupin
	ld a,019h		;610e   ; el sonido 19h
	call 045beh		;6110
	ld bc,0000eh		;6113   ; el cuadro 0Eh...
	ld de,00001h		;6116   ; ...cuatro sprites del juego 0, al patron 0 (p01:6150)
	call dibujo_y_espera		;6119   ; cuadro 0Eh
	ld a,0efh		;611c   ; los dos sprites de Lupin...
	ld (0c22ch),a		;611e   ; (Y = EFh)
	ld (0c230h),a		;6121   ; ...ocultos
	call cuadro_0F		;6124   ; el cuadro 0Fh (p01:6146)
	ld bc,00010h		;6127   ; el 10h
	ld de,00803h		;612a   ; cuadro 10h del juego 0
	call dibujo_y_espera		;612d   ; cuadro 10h
	call cuadro_0F		;6130   ; cuadro 0Fh
	ld bc,00010h		;6133
	ld de,00803h		;6136
	call dibujo_y_espera		;6139   ; cuadro 10h
	call medio_segundo		;613c   ; tres esperas de medio segundo
	call medio_segundo		;613f
	call medio_segundo		;6142
	ret			;6145
cuadro_0F:
	ld bc,0000fh		;6146   ; el cuadro 0Fh
	ld de,00803h		;6149
	call dibujo_y_espera		;614c
	ret			;614f
dibujo_y_espera:
	ld a,004h		;6150   ; 4 sprites del juego... (p00:4ABA) y medio segundo
	call 04abah		;6152   ; juego... (B), cuadro C
medio_segundo:
	xor a			;6155
	ld (0c192h),a		;6156   ; C192 = 0...
L_6159:
	ld a,(0c192h)		;6159   ; ...hasta 30 cuadros
	cp 01eh		;615c   ; 30 cuadros
	jr nz,L_6159		;615e
	ret			;6160

; ----------------------------------------------------------------------
; GAME OVER: borra la pagina y los sprites y pinta "GAME OVER", "HI SCORE -" con el record y
; "SCORE -" con la puntuacion; la musica 7, 8 segundos (o espacio) y funde.
; ----------------------------------------------------------------------
pantalla_game_over:
	call 09b71h		;6161   ; calla
	call 0468fh		;6164   ; apaga, borra la pagina...
	call 04498h		;6167   ; sin interrupcion del VDP mientras
	call 044b9h		;616a
	call 04490h		;616d
	call 04d78h		;6170   ; ...y los sprites
	call 04db3h		;6173   ; la tabla de sprites a la VRAM
	ld hl,0202ch		;6176   ; "GAME OVER" en 202Ch
	ld de,0eb50h		;6179   ; "GAME OVER"
	ld b,009h		;617c
	call 05874h		;617e
	ld hl,03514h		;6181   ; "HI SCORE - " en 3514h
	ld de,0ec80h		;6184   ; "HI SCORE - "
	ld b,00bh		;6187
	call 05874h		;6189
	push hl			;618c
	call 05ad5h		;618d   ; el record a cifras
	pop hl			;6190
	ld de,0e17ah		;6191   ; sus 8 cifras detras
	ld b,008h		;6194
	call 05874h		;6196
	ld hl,03d20h		;6199   ; "SCORE - " en 3D20h (el mismo texto desde EC83)
	ld de,0ec83h		;619c   ; "SCORE - "
	ld b,008h		;619f
	call 05874h		;61a1
	ld de,0e172h		;61a4   ; las 8 cifras de la puntuacion
	ld b,008h		;61a7
	call 05874h		;61a9
	call 0469bh		;61ac   ; enciende
	ld a,007h		;61af   ; la musica 7
	call 045beh		;61b1
	call 09b43h		;61b4   ; 8 segundos o espacio
	ld a,028h		;61b7   ; E1BF = 28h, E1C0 = 1: el fundido desde arriba...
	ld (0e1bfh),a		;61b9
	ld a,001h		;61bc
	ld (0e1c0h),a		;61be
	call 0493ah		;61c1   ; ...bajando el color 15
	ret			;61c4

; ----------------------------------------------------------------------
; El final (la fase 8): los textos en frances del banco 15, uno a uno con fundido ("MERCI BEAUCOUP,
; LUPIN", "RIEN DE SERVICE", "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO", "M,M,M ..."); luego la
; imagen 2 (el lago) con la musica 5 y destellos 15 segundos, veinte paletas de 2 segundos (E970) y
; los seis sprites de AF03 subiendo despacio hasta que se pulsa espacio.
; ----------------------------------------------------------------------
final:
	call 04d78h		;61c5   ; sin sprites
	call 04db3h		;61c8
	call 044b9h		;61cb   ; borra la pagina
	ld a,00fh		;61ce   ; el banco 15
	call 045dah		;61d0   ; el banco 15
	ld hl,(0a004h)		;61d3   ; el texto del final (A004)...
	ld de,0db42h		;61d6   ; a DB42
	ld bc,(0a006h)		;61d9   ; ...de largo (A006) a DB42
	ldir		;61dd
	ld a,0ffh		;61df   ; E1AA = FFh: el fundido sin mirar el espacio
	ld (0e1aah),a		;61e1
	ld hl,0240ch		;61e4   ; 23 losetas en 240Ch: "MERCI BEAUCOUP, LUPIN"
	ld de,0db42h		;61e7
	ld b,017h		;61ea
	call 05874h		;61ec
	ld a,001h		;61ef   ; E1C9 = 1: el fundido para arriba
	ld (0e1c9h),a		;61f1
	call 05822h		;61f4
	call 04930h		;61f7   ; sube el color 15
	ld hl,0300ch		;61fa   ; 17 letras, una a una, en 300Ch: "RIEN DE SERVICE"
	ld de,0db59h		;61fd
	ld b,011h		;6200
	call 05881h		;6202
	xor a			;6205   ; E1C9 = 0: ahora baja
	ld (0e1c9h),a		;6206   ; E1C9 = 0
	call 05822h		;6209
	call 0493ah		;620c
	call 044b9h		;620f   ; borra
	ld hl,0240ch		;6212   ; 12 + 27 + 11 losetas en tres filas: "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO"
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
	ld (0e1c9h),a		;622f   ; otra vez arriba
	call 05822h		;6232
	call 04930h		;6235   ; sube el color
	ld hl,0440ch		;6238   ; 16 letras una a una en 440Ch: "M,M,M ..."
	ld de,0db9ch		;623b
	ld b,010h		;623e
	call 05881h		;6240
	xor a			;6243
	ld (0e1c9h),a		;6244   ; y abajo
	call 05822h		;6247
	call 0493ah		;624a
	call 0468fh		;624d   ; apaga
	call borde_negro		;6250   ; p01:6742
	ld hl,(0c185h)		;6253   ; la imagen 2 (el lago)
	ld de,07fd4h		;6256
	ld a,002h		;6259   ; la imagen 2
	call 05594h		;625b
	call 0469bh		;625e   ; enciende
	ld a,005h		;6261   ; la musica 5
	call 045beh		;6263   ; la musica 5
	xor a			;6266   ; C193 = 0 y E1AA = 0
	ld (0c193h),a		;6267
	ld (0e1aah),a		;626a
L_626D:
	call destello_al_azar		;626d   ; destellos...
	ld a,(0c193h)		;6270   ; ...15 segundos
	cp 00fh		;6273   ; 15 segundos
	jr nz,L_626D		;6275
	ld a,0d8h		;6277   ; fuera los dos sprites del destello
	ld (0c24ch),a		;6279   ; C24C y C250 fuera
	ld (0c250h),a		;627c
	ld hl,0e970h		;627f   ; las 20 paletas de E970...
	ld b,014h		;6282   ; 20 paletas
	xor a			;6284
	ld (0c192h),a		;6285   ; C192 = 0
L_6288:
	call pon_paleta_E970		;6288   ; ...una cada 2 segundos, con destellos
	xor a			;628b
	ld (0c193h),a		;628c
L_628F:
	call destello_al_azar		;628f
	ld a,(0c193h)		;6292
	cp 002h		;6295   ; 2 segundos
	jr nz,L_628F		;6297
	djnz L_6288		;6299
	ld a,00fh		;629b   ; el banco 15
	call 045dah		;629d   ; el banco 15
	ld hl,(0a00ch)		;62a0   ; los 6 sprites de AF03 (A00C) a C26C
	ld de,0c26ch		;62a3
	ld bc,00018h		;62a6   ; 24 bytes
	ldir		;62a9
	ld a,006h		;62ab   ; sus dibujos: 6 sprites del juego 18, cuadro 0
	ld bc,01200h		;62ad   ; juego 18 (B = 12h), cuadro 0
	ld de,04011h		;62b0
	call 04abah		;62b3
	xor a			;62b6   ; E1BB = 0: cuanto han subido
	ld (0e1bbh),a		;62b7
	ld hl,00000h		;62ba
	ld (0df51h),a		;62bd   ; DF51 = 0: la cuenta de la subida
L_62C0:
	xor a			;62c0   ; espacio para acabar
	ld (0c198h),a		;62c1
L_62C4:
	call destello_al_azar		;62c4   ; destellos y subida
	call suben_sprites_final		;62c7
	ld a,(0c198h)		;62ca   ; espacio?
	or a			;62cd
	jr z,L_62C4		;62ce
	bit 0,a		;62d0   ; espacio
	jr z,L_62C0		;62d2
	call 09b71h		;62d4   ; calla y funde (ED28)
	call 057d1h		;62d7   ; funde la paleta de ED28
	ret			;62da
pon_paleta_E970:
	push bc			;62db   ; 9 colores desde el 2 (RB, G)
	ld b,009h		;62dc
	ld d,002h		;62de   ; desde el color 2
L_62E0:
	ld a,(hl)			;62e0   ; RB
	inc hl			;62e1
	ld e,(hl)			;62e2   ; G
	inc hl			;62e3
	call 04475h		;62e4   ; SETPLT
	inc d			;62e7
	djnz L_62E0		;62e8
	pop bc			;62ea
	ret			;62eb
destello_al_azar:
	ld a,(0c192h)		;62ec   ; un cuadro de cada dos
	and 001h		;62ef
	or a			;62f1
	ret nz			;62f2
	push bc			;62f3
	push hl			;62f4
	ld a,r		;62f5   ; Y al azar (98h-A7h)
	and 00fh		;62f7
	add a,098h		;62f9
	ld c,a			;62fb
	ld a,r		;62fc   ; X al azar (64h-E3h)
	and 07fh		;62fe
	add a,064h		;6300
	ld b,a			;6302
	ld a,020h		;6303   ; dos sprites desde el patron 20h
	ld h,020h		;6305
	ld ix,0c24ch		;6307
	call 04d36h		;630b   ; dos sprites del destello
	call 0418eh		;630e   ; el cuadro 0Dh o 0Eh al azar...
	and 001h		;6311
	add a,00dh		;6313
	ld c,a			;6315
	ld b,011h		;6316   ; ...del juego 17
	ld a,002h		;6318
	ld de,02009h		;631a
	call 04abah		;631d   ; a la VRAM
	pop hl			;6320
	pop bc			;6321
	ret			;6322
suben_sprites_final:
	ld hl,(0df51h)		;6323   ; cada 200h llamadas...
	inc hl			;6326
	ld (0df51h),hl		;6327   ; DF51 + 1
	bit 1,h		;632a   ; hasta 200h
	ret z			;632c
	ld a,(0e1bbh)		;632d   ; ...hasta 74h veces...
	cp 074h		;6330   ; hasta 74h subidas
	ret z			;6332
	inc a			;6333
	ld (0e1bbh),a		;6334
	ld a,006h		;6337   ; ...los 6 sprites de C26C suben 1
	ld bc,00081h		;6339   ; suben 1 (C = 81h)
	ld hl,0c26ch		;633c
	call 04c77h		;633f
	ld hl,00000h		;6342
	ld (0df51h),hl		;6345   ; DF51 = 0
	ret			;6348

; ----------------------------------------------------------------------
; La pantalla de contrasena: "PASS WORD -" y 10 letras por el teclado (p02:9A01; RETURN acaba, BS
; borra); la flecha (loseta 32h) parpadea en la letra que toca. Con nada escrito, vuelve al titulo.
; Luego busca la contrasena entre las 11 fijas de EB70 (p01:63E6) y, si no esta, la descifra como
; contrasena generada (p01:64CD). Mal: "MISS !" un rato (p01:64B9) y otra vez.
; ----------------------------------------------------------------------
pantalla_contrasena:
	call 04718h		;6349   ; las losetas del marcador
	ld hl,0d400h		;634c   ; borra 0E00h bytes de la VRAM desde D400h
	ld bc,00e00h		;634f   ; 0E00h bytes
	xor a			;6352
	call 0016bh		;6353   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld de,0ebdeh		;6356   ; "PASS WORD -" en 5A07h
	ld hl,05a07h		;6359   ; en 5A07h
	ld b,00bh		;635c
	call 05874h		;635e   ; (11 losetas)
	call 0469bh		;6361   ; enciende
	ld a,00ah		;6364   ; DEF6 = 10 letras como mucho
	ld (0def6h),a		;6366
	ld hl,0dab6h		;6369   ; DEF7 = donde va la flecha
	ld (0def7h),hl		;636c
	xor a			;636f
	ld (0dedch),a		;6370   ; DEDC = 0: la contrasena fija que se mira
	ld b,021h		;6373   ; DEF9-DF19 a 0: lo escrito
	ld hl,0def9h		;6375   ; desde DEF9
L_6378:
	ld (hl),a			;6378   ; a 0, 33 bytes
	inc hl			;6379
	djnz L_6378		;637a
	ld a,001h		;637c
	ld (0def5h),a		;637e   ; DEF5 = 1: sigue escribiendo
L_6381:
	ld a,003h		;6381   ; una espera
L_6383:
	ld b,0ffh		;6383   ; espera
L_6385:
	djnz L_6385		;6385
	dec a			;6387
	jr nz,L_6383		;6388
	ld hl,05ab6h		;638a   ; la flecha, en 5AB6h + 4*letra
	ld a,(0def9h)		;638d   ; DEF9: letras escritas
	cp 00ah		;6390   ; 10 letras: a comprobar
	jp z,busca_contrasena		;6392
	add a,a			;6395   ; 4 bytes por letra
	add a,a			;6396
	ld d,000h		;6397
	ld e,a			;6399
	add hl,de			;639a
	ld a,032h		;639b   ; la flecha (loseta 32h)
	call 04559h		;639d   ; la flecha
	call 09a01h		;63a0   ; una tecla
	ld a,(0def5h)		;63a3   ; DEF5 = 0: RETURN
	or a			;63a6
	jp z,L_63D5		;63a7   ; RETURN: acaba
	ld a,003h		;63aa   ; otra espera
L_63AC:
	ld b,0ffh		;63ac   ; espera
L_63AE:
	djnz L_63AE		;63ae
	dec a			;63b0
	jr nz,L_63AC		;63b1
	ld hl,05ab6h		;63b3
	ld a,(0def9h)		;63b6   ; escritas
	cp 00ah		;63b9
	jr z,busca_contrasena		;63bb
	add a,a			;63bd
	add a,a			;63be
	ld d,000h		;63bf
	ld e,a			;63c1
	add hl,de			;63c2
	xor a			;63c3   ; la flecha borrada (dos losetas 0)
	call 04559h		;63c4   ; borra la flecha...
	xor a			;63c7
	call 04559h		;63c8   ; ...dos losetas
	call 09a01h		;63cb   ; otra tecla
	ld a,(0def5h)		;63ce   ; DEF5
	or a			;63d1
	jp nz,L_6381		;63d2   ; sigue
L_63D5:
	ld a,(0def9h)		;63d5   ; nada escrito...
	or a			;63d8
	jr nz,busca_contrasena		;63d9
	xor a			;63db   ; ...DAB1 = DEDB = 0: al titulo
	ld (0dab1h),a		;63dc   ; al titulo
	ld (0dedbh),a		;63df
	call 09b71h		;63e2   ; calla
	ret			;63e5
busca_contrasena:
	ld hl,0eb70h		;63e6   ; la primera contrasena fija
	ld (0deddh),hl		;63e9   ; DEDD = la fija que se mira
L_63EC:
	ld de,(0deddh)		;63ec
	ld hl,0defah		;63f0   ; lo escrito
	ld b,00ah		;63f3   ; 10 letras
L_63F5:
	ld a,(de)			;63f5   ; 0: la fija se acaba aqui
	or a			;63f6
	jr z,L_641D		;63f7
	ld c,a			;63f9
	ld a,(hl)			;63fa   ; la letra escrita
	cp c			;63fb   ; distinta: la siguiente
	jr nz,L_6404		;63fc
	inc hl			;63fe
	inc de			;63ff
	djnz L_63F5		;6400   ; todas iguales: encontrada
	jr contrasena_fija		;6402
L_6404:
	ld a,(0dedch)		;6404   ; la siguiente fija...
	inc a			;6407
	cp 00bh		;6408   ; ...hasta 11
	jp nc,L_6421		;640a
	ld (0dedch),a		;640d   ; DEDC = la siguiente
	ld hl,(0deddh)		;6410
	ld de,0000ah		;6413   ; 10 bytes cada una
	add hl,de			;6416
	ld (0deddh),hl		;6417   ; DEDD + 10
	jp L_63EC		;641a
L_641D:
	ld a,(hl)			;641d   ; la fija acabo: lo escrito tambien?
	or a			;641e
	jr z,contrasena_fija		;641f   ; las dos acaban: igual
L_6421:
	call descifra_contrasena		;6421   ; no es fija: generada (p01:64CD)
	or a			;6424
	jp z,empieza_desde_contrasena		;6425   ; buena
	call contrasena_mala		;6428   ; mala: "MISS !" y otra vez
	jp pantalla_contrasena		;642b   ; otra vez
contrasena_fija:
	ld a,(0dedch)		;642e   ; DEDC: cual
	cp 002h		;6431
	jr nc,$+11		;6433   ; 0 (AHO) y 1 (BAKA)...
	call 057d6h		;6435   ; ...funden y...
	jp 00000h		;6438   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | ...reinician el ordenador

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
	cp 004h		;6441   ; 4 y mas: fases
	jr nc,L_6463		;6443   ; 4 o mas
	cp 002h		;6445
	jr nz,L_6450		;6447   ; 2 (SQRAIQOMGO)...
	ld a,001h		;6449
	ld (0e1a7h),a		;644b   ; ...E1A7 = 1: las vidas no bajan
	jr L_6459		;644e
L_6450:
	cp 003h		;6450   ; 3 (YPJPMPPMR)...
	jr nz,L_645C		;6452   ; ni 2 ni 3: la fase 1 (no pasa)
	ld a,001h		;6454
	ld (0e1a6h),a		;6456   ; ...E1A6 = 1
L_6459:
	jp pantalla_contrasena		;6459   ; y a escribir otra
L_645C:
	ld a,001h		;645c
	ld (0dab1h),a		;645e
	jr L_6465		;6461
L_6463:
	sub 003h		;6463   ; 4-10: la fase 1-7
L_6465:
	ld (0dab1h),a		;6465   ; DAB1 = la fase
empieza_desde_contrasena:
	call 057d6h		;6468   ; funde
	ld a,(0dab1h)		;646b
	cp 001h		;646e   ; la fase 1: sin pantalla entre fases
	jr z,L_6493		;6470   ; la fase 1 va directa
	call 044b9h		;6472   ; si no, la pantalla de la fase (imagen DAB1+1: la terraza con los que ya han salido)
	ld a,(0dab1h)		;6475
	add a,001h		;6478   ; la imagen fase+1...
	ld hl,(0c185h)		;647a   ; ...en la pagina, entera
	ld de,07fd4h		;647d
	call 05594h		;6480
	ld a,006h		;6483   ; la musica 6
	call 045beh		;6485   ; la musica 6
	ld a,001h		;6488   ; C183 = 1
	ld (0c183h),a		;648a   ; C183 = 1
	call 09b2ah		;648d   ; 4 segundos o espacio
	call 057cch		;6490   ; funde
L_6493:
	call 0468fh		;6493   ; apaga
	call 046a7h		;6496   ; el marcador nuevo
	jr L_64AC		;6499
empieza_partida:
	call 0468fh		;649b   ; apaga y borra la pagina con 77h
	ld hl,08000h		;649e   ; 32 KB de 77h
	ld bc,07fffh		;64a1
	ld a,077h		;64a4
	call 0016bh		;64a6   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 046a7h		;64a9   ; el marcador nuevo
L_64AC:
	ld bc,07707h		;64ac   ; R7 = 77h (el borde) y R12 = 77h
	call 00047h		;64af   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0770ch		;64b2   ; R12 = 77h
	call 00047h		;64b5   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;64b8
contrasena_mala:
	ld b,006h		;64b9   ; "MISS !" (6 losetas de 499B) en 6228h y una espera
	ld de,0499bh		;64bb   ; "MISS !" (6 losetas de 499B)
	ld hl,06228h		;64be
	call 05874h		;64c1
	ld hl,07fffh		;64c4   ; espera
L_64C7:
	dec hl			;64c7
	ld a,h			;64c8
	or a			;64c9
	jr nz,L_64C7		;64ca
	ret			;64cc

; ----------------------------------------------------------------------
; Descifra una contrasena generada (las 10 letras de DEFA, ASCII): la letra 8 (I-O) es la clave
; k, que elige la permutacion EBF0 + 10*k; cada posicion dice que campo lleva (tabla de detras):
; la fase (P+fase), el contador E16D (A+nibble bajo, D+nibble alto), E16E (F+n), E1C7 (U+n) o
; relleno. La letra 3 es la comprobacion: I + la suma de los campos (mod 16). Vuelve 0 si vale.
; ----------------------------------------------------------------------
descifra_contrasena:
	call limpia_contrasena		;64cd   ; a 0 lo que se va a llenar
	ld a,(0def9h)		;64d0   ; 10 letras justas
	cp 00ah		;64d3
	jp nz,contrasena_no_vale		;64d5   ; menos de 10 letras: no
	ld b,a			;64d8
	ld a,(0df01h)		;64d9   ; la letra 8 (DF01)...
	cp 049h		;64dc   ; ...entre I...
	jp c,contrasena_no_vale		;64de   ; antes de I: no
	cp 051h		;64e1   ; ...y O
	jp nc,contrasena_no_vale		;64e3   ; despues de O: no
	sub 049h		;64e6   ; k = letra - I
	call permutacion		;64e8   ; la permutacion k
	call suma_contrasena		;64eb   ; la comprobacion (p01:6585)
	or a			;64ee
	jp nz,contrasena_no_vale		;64ef   ; la suma no cuadra: no
	push hl			;64f2
	pop ix		;64f3
	ld hl,0defah		;64f5   ; las 10 letras
	ld b,00ah		;64f8   ; 10 letras
	ld de,00000h		;64fa
L_64FD:
	ld a,(ix+000h)		;64fd   ; el campo de esta posicion, por la tabla
	call 0447dh		;6500   ; el campo de la posicion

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


campo_fase:
	ld a,(hl)			;6515   ; la fase: letra - 50h (1-7)
	sub 050h		;6516   ; letra - 50h
	or a			;6518
	jr z,contrasena_no_vale		;6519   ; 0: no
	cp 008h		;651b   ; mas de 7: no
	jr nc,contrasena_no_vale		;651d
	ld (0dab1h),a		;651f   ; DAB1 = la fase
	jr L_6578		;6522
campo_comprobacion:
	ld a,(0def9h)		;6524   ; letra = escritas + 43h
	add a,043h		;6527   ; 43h + escritas...
	ld c,(hl)			;6529
	sub c			;652a   ; ...= la letra?
	jr nz,contrasena_no_vale		;652b
	jr L_6578		;652d
campo_E16D_bajo:
	ld a,(hl)			;652f   ; letra - A al nibble bajo de E16D
	sub 041h		;6530   ; letra - A
	cp 010h		;6532   ; hasta P
	jr nc,contrasena_no_vale		;6534
	ld c,a			;6536
	ld a,(0e16dh)		;6537   ; al nibble bajo de E16D
	add a,c			;653a
	ld (0e16dh),a		;653b
	jr L_6578		;653e
campo_E16D_alto:
	ld a,(hl)			;6540   ; letra - D al nibble alto de E16D
	sub 044h		;6541   ; letra - D
	cp 010h		;6543
	jr nc,contrasena_no_vale		;6545
	ld c,a			;6547
	sla c		;6548   ; *16...
	sla c		;654a
	sla c		;654c
	sla c		;654e
	ld a,(0e16dh)		;6550   ; ...al nibble alto de E16D
	add a,c			;6553
	ld (0e16dh),a		;6554
	jr L_6578		;6557
campo_E16E:
	ld a,(hl)			;6559   ; letra - F a E16E
	sub 046h		;655a   ; letra - F
	cp 010h		;655c
	jr nc,contrasena_no_vale		;655e
	ld (0e16eh),a		;6560   ; E16E
	jr L_6578		;6563
campo_E1C7:
	ld a,(hl)			;6565   ; letra - U a E1C7 (0-3); con 3, E1C2 = 1
	sub 055h		;6566   ; letra - U
	cp 004h		;6568   ; 0-3
	jr nc,contrasena_no_vale		;656a
	ld (0e1c7h),a		;656c   ; E1C7
	cp 003h		;656f   ; 3: la Zantetsuken...
	jr nz,L_6578		;6571
	ld a,001h		;6573   ; ...E1C2 = 1 (ya dada)
	ld (0e1c2h),a		;6575
L_6578:
	inc ix		;6578   ; la siguiente posicion
	inc hl			;657a
	djnz $-126		;657b   ; la siguiente letra
	xor a			;657d   ; 0: valida
	ret			;657e
contrasena_no_vale:
	call limpia_contrasena		;657f   ; todo a 0 y FFh
	ld a,0ffh		;6582   ; FFh: no vale
	ret			;6584
suma_contrasena:
	push hl			;6585   ; suma (mod 16) de lo que vale cada letra segun su campo...
	push hl			;6586
	pop ix		;6587
	ld hl,0defah		;6589   ; las letras
	ld b,00ah		;658c
	ld c,000h		;658e   ; C = la suma
L_6590:
	ld a,(ix+000h)		;6590   ; el campo, por la tabla de detras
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
	ld d,050h		;65a8   ; fase: letra - P
	jr L_65CC		;65aa
L_65AC:
	ld a,(0def9h)		;65ac   ; comprobacion: lo escrito
	jr L_65CE		;65af
L_65B1:
	ld d,041h		;65b1   ; E16D bajo: letra - A
	jr L_65CC		;65b3
L_65B5:
	ld d,044h		;65b5   ; E16D alto: letra - D
	jr L_65CC		;65b7
L_65B9:
	ld d,046h		;65b9   ; E16E: letra - F
	jr L_65CC		;65bb
L_65BD:
	ld a,(hl)			;65bd   ; E1C7: letra - U
	sub 055h		;65be
	ld (0e1c7h),a		;65c0
	jr L_65CE		;65c3
L_65C5:
	ld d,049h		;65c5   ; clave: letra - I
	jr L_65CC		;65c7
L_65C9:
	xor a			;65c9   ; relleno: 0
	jr L_65CE		;65ca
L_65CC:
	ld a,(hl)			;65cc
	sub d			;65cd
L_65CE:
	add a,c			;65ce   ; suma (mod 16)
	and 00fh		;65cf
	ld c,a			;65d1
	inc ix		;65d2
	inc hl			;65d4
	djnz $-69		;65d5   ; la siguiente
	ld a,(0defch)		;65d7   ; ...menos (la letra 3 - I): 0 si cuadra
	sub 049h		;65da   ; la letra 3 - I...
	sub c			;65dc   ; ...- la suma
	pop hl			;65dd
	ret			;65de
limpia_contrasena:
	xor a			;65df   ; E16D, E16E y DAB1 a 0, E1C7 = 1
	ld (0e16dh),a		;65e0   ; E16D = E16E = DAB1 = 0
	ld (0e16eh),a		;65e3
	ld (0dab1h),a		;65e6
	inc a			;65e9
	ld (0e1c7h),a		;65ea   ; E1C7 = 1
	ret			;65ed

; ----------------------------------------------------------------------
; Al acabar una fase: pantalla de "PASS WORD -" con la contrasena para la siguiente (generada:
; clave al azar 1-7, campos permutados, comprobacion en la letra 3), el sonido 1Ah, 4 segundos y
; la paleta de la fase.
; ----------------------------------------------------------------------
pantalla_entre_fases:
	ld bc,00a08h		;65ee   ; R10 = 8
	call 00047h		;65f1   ; BIOS WRTVDP - Writes data in the VDP-register
	call 04d78h		;65f4   ; sin sprites
	call 04db3h		;65f7   ; la tabla de sprites
	call 09b71h		;65fa   ; calla
	call 0581dh		;65fd   ; espera
L_6600:
	call 0418eh		;6600   ; la clave al azar: 1-7...
	and 007h		;6603   ; 1-7
	or a			;6605
	jr z,L_6600		;6606
	dec a			;6608   ; ...DEDF = clave - 1
	ld (0dedfh),a		;6609   ; DEDF = clave - 1
	call permutacion		;660c   ; su permutacion
	push hl			;660f
	call 04498h		;6610
	ld hl,08000h		;6613   ; los 1200h bytes de arriba con CCh
	ld bc,01200h		;6616   ; 1200h bytes...
	ld a,0cch		;6619   ; ...de CCh
	call 0016bh		;661b   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld a,00dh		;661e   ; el banco 13
	call 045dah		;6620   ; el banco 13
	ld hl,(0a006h)		;6623   ; sus losetas (A006)
	ld (0dabch),hl		;6626   ; sus losetas
	ld de,0ec90h		;6629   ; la plantilla de EC90: 32x4 hasta FF
	ld hl,00000h		;662c   ; desde arriba
	ld bc,02004h		;662f   ; 32x4
L_6632:
	ld a,(de)			;6632
	cp 0ffh		;6633   ; FF: se acaba
	jr z,L_664A		;6635
	inc de			;6637
	call 04559h		;6638   ; una loseta
	djnz L_6632		;663b
	push de			;663d
	ld de,00380h		;663e   ; la fila siguiente
	add hl,de			;6641
	pop de			;6642
	dec c			;6643
	jr z,L_664A		;6644
	ld b,020h		;6646
	jr L_6632		;6648
L_664A:
	call 04490h		;664a   ; vuelve la interrupcion del VDP
	pop ix		;664d
	ld b,00ch		;664f   ; 12 losetas
	ld de,0ec38h		;6651   ; "PASS WORD - " en 0418h
	ld hl,00418h		;6654   ; en 0418h
	call 05874h		;6657
	ld a,00ah		;665a   ; 10 letras
	ld (0dee0h),a		;665c   ; DEE0 = 10
	ld b,a			;665f
	ld de,0dee1h		;6660   ; los valores a DEE1, las losetas a DEEB
	ld iy,0deebh		;6663   ; las losetas a DEEB
L_6667:
	ld a,(ix+000h)		;6667   ; el campo de la posicion, por la tabla
	call 0447dh		;666a   ; el campo, por la tabla de detras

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
	call 0418eh		;667f   ; relleno al azar: A-P
	and 00fh		;6682   ; al azar (0-15)
	ld c,a			;6684
	inc a			;6685
	jr L_66CE		;6686
L_6688:
	ld a,(0dab1h)		;6688   ; la fase siguiente: Q+fase (DAB1 aun es la que acaba)
	inc a			;668b
	ld c,a			;668c
	add a,010h		;668d   ; Q + fase
	jr L_66CE		;668f
L_6691:
	ld a,(0dee0h)		;6691   ; el 10 de DEE0: M (este lo pisa la comprobacion)
	ld c,a			;6694
	add a,003h		;6695   ; M (lo pisa la suma)
	jr L_66CE		;6697
L_6699:
	ld a,(0e16dh)		;6699   ; E16D bajo: A+n
	and 00fh		;669c   ; E16D bajo
	ld c,a			;669e
	inc a			;669f
	jr L_66CE		;66a0
L_66A2:
	ld a,(0e16dh)		;66a2   ; E16D alto: D+n
	srl a		;66a5   ; E16D alto
	srl a		;66a7
	srl a		;66a9
	srl a		;66ab
	ld c,a			;66ad
	add a,004h		;66ae
	jr L_66CE		;66b0
L_66B2:
	ld a,(0e16eh)		;66b2   ; E16E: F+n
	and 00fh		;66b5   ; E16E
	ld c,a			;66b7
	add a,006h		;66b8
	jr L_66CE		;66ba
L_66BC:
	ld a,(0e1c7h)		;66bc   ; E1C7: U+n
	ld c,a			;66bf
	add a,015h		;66c0   ; U + E1C7
	jr L_66CE		;66c2
L_66C4:
	ld a,(0dedfh)		;66c4   ; la clave: I+k
	ld c,a			;66c7
	add a,009h		;66c8   ; I + clave
	jr L_66CE		;66ca
L_66CC:
	xor a			;66cc   ; nada: 0
	ld c,a			;66cd
L_66CE:
	ld (iy+000h),a		;66ce   ; la loseta
	ld a,c			;66d1   ; el valor
	ld (de),a			;66d2   ; el valor a DEE1+
	inc de			;66d3
	inc ix		;66d4
	inc iy		;66d6
	djnz $-113		;66d8   ; la siguiente
	call 04718h		;66da   ; las losetas del marcador
	ld de,0dee1h		;66dd   ; la suma de los 10 valores...
	ld iy,0deebh		;66e0   ; la suma de los valores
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
	add a,009h		;66f1   ; ...+ I en la letra 3 (DEED)
	ld (0deedh),a		;66f3   ; a la letra 3
	ld hl,00448h		;66f6   ; las 10 letras en 0448h
	ld b,00ah		;66f9   ; las 10 letras
L_66FB:
	ld a,(iy+000h)		;66fb
	inc iy		;66fe
	call 04559h		;6700   ; a la VRAM
	djnz L_66FB		;6703
	ld a,01ah		;6705   ; el sonido 1Ah
	call 045beh		;6707   ; el sonido 1Ah
	call 0581dh		;670a   ; espera
	call 09b2ah		;670d   ; 4 segundos o espacio
	call paleta_de_fase		;6710   ; la paleta de la fase
	call 046c1h		;6713   ; el marcador como estaba
	ld bc,00808h		;6716   ; R8 = 8
	call 00047h		;6719   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;671c
paleta_de_fase:
	ld de,0e590h		;671d   ; E590 + 32*(fase-1)...
	ld a,(0dab1h)		;6720   ; fase-1...
	dec a			;6723
	ld l,a			;6724
	ld h,000h		;6725
	add hl,hl			;6727   ; ...*32
	add hl,hl			;6728
	add hl,hl			;6729
	add hl,hl			;672a
	add hl,hl			;672b
	add hl,de			;672c
	call 057d9h		;672d   ; ...fundida desde negro
	ret			;6730
permutacion:
	ld l,a			;6731   ; HL = EBF0 + 10*A
	ld h,000h		;6732
	push hl			;6734
	add hl,hl			;6735   ; A*10...
	add hl,hl			;6736
	add hl,hl			;6737
	ld b,h			;6738
	ld c,l			;6739
	pop hl			;673a
	add hl,hl			;673b
	add hl,bc			;673c
	ld bc,0ebf0h		;673d   ; ...+ EBF0
	add hl,bc			;6740
	ret			;6741
borde_negro:
	ld bc,00007h		;6742   ; R7 = 0 y R12 = 0
	call 00047h		;6745   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,0000ch		;6748   ; R12 = 0
	call 00047h		;674b   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;674e

; ----------------------------------------------------------------------
; La tarea de Lupin, cada cuadro (se vuelve a encolar): los botones (sin repetir el de antes),
; lo que este haciendo (p01:67FA, segun E1B0, E1C0, E1B2, E1CA...), y los relojes de los objetos:
; E19F dura 9 segundos (C196), el parpadeo E1CB 6 (C194), E1CC 3 (C197), E1CF 4 (C197) y E1C4 5 (C195).
; ----------------------------------------------------------------------
tarea_lupin:
	di			;674f   ; sin interrupciones mientras se toca la cola
	ld hl,tarea_lupin		;6750   ; para el cuadro siguiente
	call 04a98h		;6753   ; a la cola
	ei			;6756
	ld a,(0e1d5h)		;6757   ; E1D5: los botones del cuadro de antes
	ld b,a			;675a   ; B = los de antes
	ld a,(0c198h)		;675b   ; los de ahora
	cp b			;675e   ; los mismos: no cuentan otra vez
	jr nz,$+27		;675f
	call 0447dh		;6761   ; segun cuales (tabla de detras)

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
	res 0,b		;676c   ; sin el bit 0 (espacio)
	jr L_6774		;676e
L_6770:
	res 0,b		;6770   ; sin espacio...
L_6772:
	res 1,b		;6772   ; ...ni GRAPH
L_6774:
	ld a,b			;6774   ; sin los repetidos
	ld (0c198h),a		;6775   ; C198 = lo que queda
	jr L_677D		;6778
L_677A:
	ld (0e1d5h),a		;677a   ; E1D5 = los de ahora
L_677D:
	ld a,(0e1c0h)		;677d   ; si esta en E1C0, E1B0 o E1B2...
	or a			;6780
	jr nz,L_6799		;6781
	ld a,(0e1b0h)		;6783   ; en la escalera
	or a			;6786
	jr nz,L_6799		;6787
	ld a,(0e1b2h)		;6789   ; saltando
	or a			;678c
	jr nz,L_6799		;678d
	ld a,(0e1cch)		;678f   ; ...o E1CC llega a 12...
	or a			;6792
	jr z,L_6799		;6793
	cp 00ch		;6795   ; E1CC < 12...
	jr c,L_679F		;6797
L_6799:
	call que_hace_lupin		;6799   ; ...lo que hace (p01:67FA) y p01:732F
	call lupin_ataca		;679c   ; el ataque
L_679F:
	call 04993h		;679f   ; borra las teclas guardadas
	ld a,(0e19fh)		;67a2   ; E19F...
	or a			;67a5
	jr z,L_67B3		;67a6
	ld a,(0c196h)		;67a8   ; ...9 segundos y se acaba
	cp 009h		;67ab   ; 9 segundos
	jr c,L_67B3		;67ad
	xor a			;67af
	ld (0e19fh),a		;67b0   ; E19F = 0
L_67B3:
	ld a,(0e1cbh)		;67b3   ; el parpadeo...
	or a			;67b6
	jr z,L_67C4		;67b7
	ld a,(0c194h)		;67b9   ; ...6 segundos
	cp 006h		;67bc   ; 6 segundos
	jr c,L_67C4		;67be
	xor a			;67c0
	ld (0e1cbh),a		;67c1   ; E1CB = 0
L_67C4:
	ld a,(0e1cch)		;67c4   ; E1CC: cuenta...
	or a			;67c7
	jr z,L_67D9		;67c8
	inc a			;67ca
	ld (0e1cch),a		;67cb   ; E1CC + 1
	ld a,(0c197h)		;67ce   ; ...3 segundos
	cp 003h		;67d1   ; 3 segundos
	jr c,L_67D9		;67d3
	xor a			;67d5
	ld (0e1cch),a		;67d6   ; E1CC = 0
L_67D9:
	ld a,(0e1cfh)		;67d9   ; E1CF...
	or a			;67dc
	jr z,L_67EA		;67dd
	ld a,(0c197h)		;67df   ; ...4 segundos
	cp 004h		;67e2   ; 4 segundos
	jr c,L_67EA		;67e4
	xor a			;67e6
	ld (0e1cfh),a		;67e7   ; E1CF = 0
L_67EA:
	ld a,(0e1c4h)		;67ea   ; E1C4 (no se hiere)...
	or a			;67ed
	ret z			;67ee
	ld a,(0c195h)		;67ef   ; ...5 segundos
	cp 005h		;67f2   ; 5 segundos
	ret c			;67f4
	xor a			;67f5
	ld (0e1c4h),a		;67f6   ; E1C4 = 0
	ret			;67f9
que_hace_lupin:
	ld a,(0e1b0h)		;67fa   ; E1B0: p01:6840
	or a			;67fd
	jr z,L_6803		;67fe
	jp lupin_en_escalera		;6800   ; la escalera
L_6803:
	ld a,(0e1c0h)		;6803   ; E1C0: p01:6835
	or a			;6806
	jp nz,L_6835		;6807
	ld a,(0e1cah)		;680a   ; E1CA = 81h: p01:69F4
	cp 081h		;680d
	jp z,lupin_sube_cuerda		;680f   ; la cuerda
	ld a,(0e1b2h)		;6812   ; E1B2: p01:707A
	or a			;6815
	jr nz,L_682A		;6816
	ld a,(0e1b3h)		;6818   ; E1B3
	or a			;681b
	jr nz,L_682D		;681c
	ld a,(0c198h)		;681e   ; GRAPH (C198 bit 1)...
	bit 1,a		;6821   ; GRAPH: salta
	jr z,L_682D		;6823
	ld a,001h		;6825   ; ...E1B2 = 1
	ld (0e1b2h),a		;6827   ; E1B2 = 1
L_682A:
	jp lupin_salta		;682a   ; el salto
L_682D:
	ld a,(0e1b4h)		;682d   ; E1B4
	or a			;6830
	jp z,lupin_sube_cuerda		;6831   ; nada mas: p01:69F4
	ret			;6834
L_6835:
	ld a,(0e1abh)		;6835   ; E1AB bit 7 (mirando a la izquierda): p01:6C6F, si no p01:6C41
	bit 7,a		;6838
	jp nz,lupin_a_la_izquierda		;683a   ; mirando a la izquierda
	jp lupin_a_la_derecha		;683d   ; a la derecha
lupin_en_escalera:
	ld a,(0e1bah)		;6840   ; E1BA: el tipo de escalera (lo que hay en el mapa); 0 = ya fuera
	or a			;6843
	jp z,L_69DD		;6844   ; fuera de la escalera
	push af			;6847
	ld a,(0e1d1h)		;6848   ; E1D1: cuenta cuadros
	or a			;684b
	jr nz,L_684E		;684c
L_684E:
	ld a,(0e1d1h)		;684e   ; E1D1: cuadros en la escalera
	inc a			;6851
	ld (0e1d1h),a		;6852
	pop af			;6855
	sub 003h		;6856   ; E1BA-3 por la tabla de detras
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
	ld a,(0e1d1h)		;6863   ; los 5 primeros cuadros con E1D2, luego con la direccion (C199)
	cp 005h		;6866   ; 5 primeros...
	jr nc,L_686F		;6868
	ld a,(0e1d2h)		;686a   ; ...con la direccion de entrada
	jr L_6872		;686d
L_686F:
	ld a,(0c199h)		;686f   ; luego, la que se pulse
L_6872:
	cp 00bh		;6872   ; 0Bh o mas: p01:69F3
	jp nc,L_69F3		;6874   ; sin direccion: quieto
	call 0447dh		;6877   ; por la tabla de detras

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
	ld b,080h		;6890   ; mirando a la izquierda (B = 80h), cuadro 2, los dibujos de E480
	ld a,002h		;6892   ; cuadro 2
	ld hl,0e480h		;6894   ; los dibujos de E480
	jr $+71		;6897
L_6899:
	ld b,000h		;6899   ; a la derecha, cuadro 3, E482
	ld a,003h		;689b   ; cuadro 3
	ld hl,0e482h		;689d   ; E482
	jr $+62		;68a0
L_68A2:
	ld a,(0e1d1h)		;68a2   ; los 5 primeros cuadros con E1D2...
	cp 005h		;68a5
	jr nc,L_68AE		;68a7
	ld a,(0e1d2h)		;68a9
	jr L_68B1		;68ac
L_68AE:
	ld a,(0c199h)		;68ae   ; ...luego con la direccion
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
	ld b,080h		;68cf   ; izquierda, 0, E484
	xor a			;68d1
	ld hl,0e484h		;68d2   ; E484
	jr L_68DE		;68d5
L_68D7:
	ld b,000h		;68d7   ; derecha, 1, E486
	ld a,001h		;68d9   ; cuadro 1
	ld hl,0e486h		;68db   ; E486
L_68DE:
	ld (0e1bbh),a		;68de   ; E1BB = el cuadro
	ld a,b			;68e1
	ld (0e1abh),a		;68e2   ; E1AB = hacia donde mira
	ld a,(0e1ach)		;68e5   ; E1AC alterna 0 y 1...
	inc a			;68e8
	and 001h		;68e9   ; 0 o 1
	ld (0e1ach),a		;68eb
	ld b,000h		;68ee
	ld c,a			;68f0
	add hl,bc			;68f1   ; ...y el dibujo de la pareja a E1BF
	ld a,(hl)			;68f2
	ld (0e1bfh),a		;68f3   ; el dibujo
	ld a,(0e1bbh)		;68f6   ; segun E1BB, por la tabla de detras
	call 0447dh		;68f9   ; el paso, por la tabla de detras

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
	ld bc,00404h		;6904   ; cada cuadro de la tabla: cuanto se mueve (B en X, C en Y; bit 7 = hacia atras): 4,4
	jr L_6916		;6907
L_6909:
	ld bc,08484h		;6909   ; -4,-4
	jr L_6916		;690c
L_690E:
	ld bc,00484h		;690e   ; 4,-4 (en Y hacia arriba)
	jr L_6916		;6911
L_6913:
	ld bc,08404h		;6913   ; -4,4
L_6916:
	ld a,(0e1b1h)		;6916   ; E1B1: choco con algo (p01:69B7)
	or a			;6919
	jp nz,L_69B7		;691a   ; choco: p01:69B7
	ld a,(0e1bch)		;691d   ; E1BC: pasos dados; desde 4 mira mas
	cp 004h		;6920   ; 4 pasos o mas: mira los bordes
	jr c,$+99		;6922
	ld a,(0c238h)		;6924   ; la Y de C238 (el sprite de abajo de Lupin)
	bit 7,a		;6927   ; hacia arriba
	jr z,L_6960		;6929
	ld a,(0e1bbh)		;692b   ; cuadros 1 y 2
	cp 001h		;692e
	jr z,L_6936		;6930
	cp 002h		;6932
	jr nz,L_6945		;6934
L_6936:
	ld a,(0c238h)		;6936   ; hacia arriba: hasta Y 44h
	bit 7,a		;6939
	jr z,$+74		;693b
	and 07fh		;693d
	cp 044h		;693f   ; hasta 44h
	jr c,L_6960		;6941
	jr $+66		;6943
L_6945:
	ld a,(0dab9h)		;6945   ; en las habitaciones 0-3...
	cp 004h		;6948   ; habitaciones 0-3
	jr nc,L_6957		;694a
	ld a,(0c238h)		;694c   ; ...hasta Y 3Bh
	and 07fh		;694f
	cp 03bh		;6951   ; hasta 3Bh
	jr nc,$+50		;6953
	jr L_6960		;6955
L_6957:
	ld a,(0c238h)		;6957   ; en las demas, hasta 33h
	and 07fh		;695a
	cp 033h		;695c   ; hasta 33h
	jr nc,$+39		;695e
L_6960:
	ld a,(0e1bbh)		;6960   ; segun el cuadro, por la tabla
	call 0447dh		;6963   ; por el cuadro, tabla de detras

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
	ld a,(0e1abh)		;696e   ; lo que hay en el mapa delante (direccion + 2)...
	add a,002h		;6971   ; delante (+2)
	jr L_697A		;6973
L_6975:
	ld a,(0e1abh)		;6975   ; ...o (+ 3)
	add a,003h		;6978   ; delante (+3)
L_697A:
	ld ix,0c234h		;697a
	call 04623h		;697e   ; p00:4623 con el sprite de C234
	or a			;6981
	jp nz,L_69EE		;6982   ; algo duro: E1B1 = 1
L_6985:
	ld a,(0e1bch)		;6985   ; un paso mas
	inc a			;6988
	ld (0e1bch),a		;6989
	ld a,004h		;698c   ; mueve los 4 sprites de Lupin (BC)
	ld hl,0c22ch		;698e   ; mueve a Lupin
	call 04c77h		;6991
	ld b,000h		;6994
	ld a,(0e1bfh)		;6996   ; y su dibujo E1BF del juego 0 (4 sprites)
	ld c,a			;6999
	ld a,004h		;699a
	ld de,00001h		;699c
	call 04abah		;699f   ; el dibujo
	ld a,(0c22ch)		;69a2   ; la Y de Lupin...
	bit 7,a		;69a5
	jr nz,L_69AF		;69a7
	cp 018h		;69a9   ; ...por encima de 18h: sale por arriba (p01:729A)
	jp c,L_729A		;69ab   ; arriba del todo: sale
	ret			;69ae
L_69AF:
	and 07fh		;69af   ; ...por debajo de 43h? (con el bit 7) sale por abajo (p01:729E)
	cp 043h		;69b1
	ret c			;69b3   ; aun no
	jp L_729E		;69b4   ; sale por abajo
L_69B7:
	ld a,(0e1bbh)		;69b7   ; choco: segun el cuadro (tabla)
	call 0447dh		;69ba   ; por el cuadro, tabla de detras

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
	ld c,088h		;69c5   ; cae 8 (C = 88h)...
	ld a,004h		;69c7
	ld hl,0c22ch		;69c9
	call 04c77h		;69cc   ; ...los 4 sprites
L_69CF:
	ld b,000h		;69cf
	ld a,(0e1abh)		;69d1   ; y el dibujo mirando a donde mira (E1AB)
	ld c,a			;69d4
	ld a,004h		;69d5
	ld de,00001h		;69d7
	call 04abah		;69da   ; el dibujo
L_69DD:
	call lupin_al_suelo		;69dd   ; p01:7266 y todo a 0: E1B0, E1BC, E1D1, E1D2
	xor a			;69e0
	ld (0e1b0h),a		;69e1   ; E1B0 = 0: fuera de la escalera
	ld (0e1bch),a		;69e4
	ld (0e1d1h),a		;69e7
	ld (0e1d2h),a		;69ea
	ret			;69ed
L_69EE:
	ld a,001h		;69ee   ; E1B1 = 1
	ld (0e1b1h),a		;69f0   ; E1B1 = 1
L_69F3:
	ret			;69f3
lupin_sube_cuerda:
	ld a,(0e1cah)		;69f4   ; E1CA = 81h: subiendo por la cuerda
	cp 081h		;69f7
	jr nz,lupin_normal		;69f9   ; no: normal
	ld a,004h		;69fb   ; sube 4 (C = 84h: bit 7, arriba) los 4 sprites
	ld bc,00084h		;69fd
	ld hl,0c22ch		;6a00
	call 04c77h		;6a03   ; mueve
	ld a,(0e1abh)		;6a06   ; lo de delante arriba...
	add a,002h		;6a09
	ld ix,0c234h		;6a0b
	call 04623h		;6a0f   ; mapa
	or a			;6a12
	jr nz,L_6A23		;6a13
	ld a,(0e1abh)		;6a15   ; ...y lo de encima
	add a,082h		;6a18
	ld ix,0c234h		;6a1a
	call 04623h		;6a1e   ; mapa
	or a			;6a21
	ret z			;6a22   ; nada: sigue subiendo
L_6A23:
	ld a,001h		;6a23   ; toca algo: E1B2 = 1 y E1CA = 0 (se acabo la cuerda)
	ld (0e1b2h),a		;6a25   ; E1B2 = 1
	xor a			;6a28
	ld (0e1cah),a		;6a29   ; E1CA = 0
	ret			;6a2c
lupin_normal:
	xor a			;6a2d   ; E1D1 = E1D2 = 0
	ld (0e1d1h),a		;6a2e
	ld (0e1d2h),a		;6a31
	ld a,(0e1c0h)		;6a34   ; E1C0: no mira la direccion
	or a			;6a37
	jr nz,$+34		;6a38   ; cayendo: sin direccion
	ld a,(0c199h)		;6a3a   ; la direccion (C199): por la tabla de detras
	cp 00bh		;6a3d   ; sin direccion valida
	jr nc,$+27		;6a3f
	call 0447dh		;6a41   ; por la direccion (tabla de detras)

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
	ld a,(0e1c9h)		;6a5a   ; con E1C9 (el fundido del logo? no: aqui la marca de la habitacion)...
	or a			;6a5d
	jr z,L_6A76		;6a5e   ; sin E1C9
	ld a,(0e1abh)		;6a60   ; lo de delante abajo (direccion + 2)
	add a,002h		;6a63
	ld ix,0c234h		;6a65
	call 04623h		;6a69   ; mapa delante abajo
	cp 007h		;6a6c   ; 7: p01:6CD8
	jp z,L_6CD8		;6a6e   ; 7: p01:6CD8
	or a			;6a71
	jr z,L_6A8A		;6a72   ; nada: p01:6A8A
	jr L_6AA0		;6a74
L_6A76:
	ld a,(0e1abh)		;6a76   ; lo de delante abajo
	add a,002h		;6a79
	ld ix,0c234h		;6a7b
	call 04623h		;6a7f   ; mapa
	cp 009h		;6a82   ; 9: p01:705D
	jp z,lupin_empujado_2		;6a84   ; 9: empujado
	or a			;6a87
	jr nz,L_6AA0		;6a88
L_6A8A:
	ld a,(0e1abh)		;6a8a   ; y lo de debajo (+82h)
	add a,082h		;6a8d
	ld ix,0c234h		;6a8f
	call 04623h		;6a93   ; mapa debajo
	or a			;6a96
	jr nz,L_6AA0		;6a97
	ld a,(0e1b3h)		;6a99   ; nada debajo y sin E1B3: cae (p01:6CF3)
	or a			;6a9c
	jp z,lupin_cae		;6a9d   ; nada debajo: cae
L_6AA0:
	ld a,(0e1c5h)		;6aa0   ; E1C5: p01:6DB2
	or a			;6aa3
	jp nz,lupin_E1C5		;6aa4   ; E1C5
	xor a			;6aa7   ; E1BF = 0 y p01:7020
	ld (0e1bfh),a		;6aa8   ; E1BF = 0
	jp L_7020		;6aab
lupin_espacio:
	ld a,(0c198h)		;6aae   ; espacio (C198 bit 0)...
	bit 0,a		;6ab1   ; espacio
	jr z,L_6AC9		;6ab3
	ld a,(0dab1h)		;6ab5   ; en la fase 1 solo con E1CD = 3...
	cp 001h		;6ab8   ; fase 1...
	jr nz,L_6AC3		;6aba
	ld a,(0e1cdh)		;6abc   ; ...E1CD = 3
	cp 003h		;6abf
	jr nz,L_6AC9		;6ac1
L_6AC3:
	ld a,(0e1cah)		;6ac3   ; ...y sin E1CA: p01:6B09
	or a			;6ac6
	jr nz,lanza_cuerda		;6ac7   ; con la cuerda: lanzarla
L_6AC9:
	ld a,(0dab1h)		;6ac9   ; en la fase 7: p01:6BC8
	cp 007h		;6acc   ; fase 7: sus salidas
	call z,fase_7_salidas		;6ace
	ld a,(0dab1h)		;6ad1   ; fase 2, habitacion 5...
	cp 002h		;6ad4   ; fase 2
	jr nz,L_6AF5		;6ad6
	ld a,(0dab9h)		;6ad8
	cp 005h		;6adb   ; habitacion 5
	jr nz,L_6AF5		;6add
	ld ix,0c234h		;6adf   ; ...y delante un 7 en el mapa...
	ld a,(0e1abh)		;6ae3
	add a,002h		;6ae6
	call 04623h		;6ae8   ; mapa
	cp 007h		;6aeb   ; 7
	jr nz,L_6AF5		;6aed
	call 0468fh		;6aef   ; ...apaga la pantalla y cae (p01:6CF3)
	jp lupin_cae		;6af2   ; cae
L_6AF5:
	ld a,(0e1b3h)		;6af5   ; E1B3
	or a			;6af8
	jp z,L_6A5A		;6af9   ; no agachado
	ld a,003h		;6afc   ; E1BB = 3
	ld (0e1bbh),a		;6afe   ; E1BB = 3
	ld a,(0e1abh)		;6b01
	add a,002h		;6b04
	jp L_6C9E		;6b06   ; mapa

; ----------------------------------------------------------------------
; Con el gancho (E1CA, el objeto de la clase 11: su dibujo en el marcador es un gancho) y espacio, solo en la habitacion de E494 de cada fase
; y con la X de Lupin entre las dos de E49B (o en la fase 5, habitacion 6, X 08h-3Fh): suena 1Ch,
; E1CA = 81h, el dibujo de lanzarla y una linea blanca de la mano hasta arriba; la cuerda se gasta
; (sus losetas del marcador, tapadas con las 52h-55h).
; ----------------------------------------------------------------------
lanza_cuerda:
	ld a,(0e1b2h)		;6b09   ; E1B2: no
	or a			;6b0c
	jr nz,L_6AC9		;6b0d   ; saltando: no
	ld a,(0dab1h)		;6b0f   ; fase 5, habitacion 6...
	cp 005h		;6b12   ; fase 5
	jr nz,L_6B29		;6b14
	ld a,(0dab9h)		;6b16
	cp 006h		;6b19   ; habitacion 6
	jr nz,L_6B29		;6b1b
	ld a,(0c22dh)		;6b1d   ; ...X entre 08h y 3Fh
	cp 008h		;6b20   ; X >= 08h...
	jr c,L_6B29		;6b22
	cp 040h		;6b24   ; ...y < 40h
	jp c,L_6B55		;6b26
L_6B29:
	ld a,(0dab1h)		;6b29   ; la habitacion de la fase en E494
	dec a			;6b2c
	ld e,a			;6b2d
	ld d,000h		;6b2e
	ld hl,0e494h		;6b30   ; la habitacion
	add hl,de			;6b33
	ld b,(hl)			;6b34
	ld a,(0dab9h)		;6b35
	cp b			;6b38   ; la de la fase?
	jr nz,L_6AC9		;6b39
	ld a,(0dab1h)		;6b3b   ; la franja de X en E49B (dos bytes por fase)
	dec a			;6b3e
	add a,a			;6b3f
	ld e,a			;6b40
	ld d,000h		;6b41
	ld hl,0e49bh		;6b43   ; la franja
	add hl,de			;6b46
	ld a,(0c22dh)		;6b47
	ld b,(hl)			;6b4a
	cp b			;6b4b
	jp c,L_6AC9		;6b4c   ; antes: no
	inc hl			;6b4f
	ld b,(hl)			;6b50
	cp b			;6b51
	jp nc,L_6AC9		;6b52   ; despues: no
L_6B55:
	ld a,01ch		;6b55   ; el sonido 1Ch
	call 045beh		;6b57   ; el sonido 1Ch
	ld a,081h		;6b5a   ; E1CA = 81h
	ld (0e1cah),a		;6b5c   ; E1CA = 81h
	ld a,(0e1abh)		;6b5f   ; el dibujo 0Dh/0Eh (segun hacia donde mira) del juego 0
	add a,00dh		;6b62   ; dibujo 0Dh + direccion
	ld c,a			;6b64
	ld b,000h		;6b65
	ld de,00001h		;6b67
	ld a,004h		;6b6a
	call 04abah		;6b6c   ; a la VRAM
	ld a,(0c238h)		;6b6f   ; la Y de la mano (C238)...
	ld b,a			;6b72
	ld de,00080h		;6b73
	ld hl,(0c185h)		;6b76   ; la pagina
L_6B79:
	add hl,de			;6b79   ; ...*80h + la pagina...
	djnz L_6B79		;6b7a
	ld a,(0c239h)		;6b7c   ; ...+ X/2
	srl a		;6b7f   ; X/2
	ld e,a			;6b81
	ld d,000h		;6b82
	add hl,de			;6b84
	ld a,(0e1abh)		;6b85   ; mirando a la derecha, 2 bytes mas alla
	or a			;6b88
	jr z,L_6B8F		;6b89   ; a la izquierda
	inc hl			;6b8b
	inc hl			;6b8c
	inc hl			;6b8d
	inc hl			;6b8e
L_6B8F:
	inc hl			;6b8f
	inc hl			;6b90
	ld a,(0c22ch)		;6b91   ; hasta la linea 13h
	sub 013h		;6b94   ; hasta 13h
	ld b,a			;6b96
L_6B97:
	call 04498h		;6b97   ; sin interrupcion del VDP
	push bc			;6b9a
	push hl			;6b9b
	call 00171h		;6b9c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;6b9f
	ld c,a			;6ba2
	ld a,0ffh		;6ba3   ; FFh: dos puntos blancos
	out (c),a		;6ba5   ; dos puntos blancos
	ld b,00ah		;6ba7   ; una espera
L_6BA9:
	djnz L_6BA9		;6ba9   ; espera
	pop hl			;6bab
	pop bc			;6bac
	ld de,00080h		;6bad   ; la linea de arriba
	xor a			;6bb0
	sbc hl,de		;6bb1   ; la linea de arriba
	call 04490h		;6bb3   ; vuelve la interrupcion
	djnz L_6B97		;6bb6   ; siguiente
	call 04718h		;6bb8   ; las losetas 52h-55h donde estaba la cuerda (0085Ch)
	ld hl,0085ch		;6bbb
	ld bc,05253h		;6bbe
	ld de,05455h		;6bc1
	call 09987h		;6bc4   ; 2x2 losetas
	ret			;6bc7
fase_7_salidas:
	ld a,(0dab9h)		;6bc8   ; fase 7: en la habitacion 7...
	cp 007h		;6bcb   ; habitacion 7
	jp nz,L_6BFC		;6bcd
	ld a,(0c22dh)		;6bd0   ; ...X con el bit 7 y por encima de D4h (a la derecha)...
	bit 7,a		;6bd3   ; X >= 80h
	ret z			;6bd5
	and 07fh		;6bd6
	cp 054h		;6bd8   ; X & 7Fh >= 54h
	ret c			;6bda
	ld a,(0c22ch)		;6bdb   ; ...y Y en la mitad de arriba
	bit 7,a		;6bde   ; arriba
	ret nz			;6be0
	ld a,005h		;6be1   ; a la habitacion de la entrada 5 (p00:4F27: la 1Fh/20h)
	call 04e1eh		;6be3   ; la habitacion de la entrada 5
	xor a			;6be6
	ld (0e1b2h),a		;6be7   ; E1B2 = 0
	ld a,022h		;6bea   ; Lupin en X B8h, Y 84h
	ld bc,0b884h		;6bec
	ld de,0b894h		;6bef
	ld h,000h		;6bf2
	ld ix,0c22ch		;6bf4
	call 04d36h		;6bf8   ; Lupin ahi
	ret			;6bfb
L_6BFC:
	cp 01fh		;6bfc   ; en la 1Fh o 20h...
	jr z,L_6C03		;6bfe
	cp 020h		;6c00   ; o la 20h
	ret nz			;6c02
L_6C03:
	ld a,(0c22dh)		;6c03   ; ...X por encima de 34h
	bit 7,a		;6c06   ; a la izquierda
	ret z			;6c08
	and 07fh		;6c09
	cp 034h		;6c0b   ; X >= 34h
	ret c			;6c0d
	xor a			;6c0e
	ld (0e1b2h),a		;6c0f   ; E1B2 = 0
	ld a,006h		;6c12   ; a la habitacion 7 (entrada 6)
	call 04e1eh		;6c14   ; la habitacion 7
	ld a,022h		;6c17   ; Lupin en X D8h, Y 34h
	ld bc,0d834h		;6c19
	ld de,0d844h		;6c1c
	ld h,000h		;6c1f
	ld ix,0c22ch		;6c21
	call 04d36h		;6c25   ; Lupin ahi
	ret			;6c28
lupin_quieto:
	xor a			;6c29
	ld (0e1bbh),a		;6c2a   ; E1BB = 0
	ld a,(0e1b3h)		;6c2d   ; agachado?
	or a			;6c30
	jr nz,L_6C3A		;6c31
	ld a,(0e1abh)		;6c33   ; de pie: delante (+2)
	add a,002h		;6c36
	jr L_6C9E		;6c38
L_6C3A:
	ld a,(0e1abh)		;6c3a   ; agachado: (+3)
	add a,003h		;6c3d
	jr L_6C9E		;6c3f
lupin_a_la_derecha:
	ld a,(0e1b3h)		;6c41
	or a			;6c44
	jp nz,L_6A5A		;6c45   ; agachado: normal
	ld a,(0c239h)		;6c48   ; la X de C239 - 4...
	sub 004h		;6c4b
	bit 7,a		;6c4d
	jr nz,L_6C56		;6c4f   ; (la X ya negativa: no)
	cp 008h		;6c51   ; ...menos de 8: sale por la izquierda? (p01:72A2)
	jp c,L_72A2		;6c53   ; sale por la izquierda
L_6C56:
	xor a			;6c56   ; E1AB = 0: mira a la derecha
	ld (0e1abh),a		;6c57
	ld ix,0c234h		;6c5a
	call 04623h		;6c5e   ; lo de delante
	cp 002h		;6c61   ; 2: no se puede
	jp z,L_6A5A		;6c63   ; pared
	ld a,001h		;6c66   ; E1BB = 1
	ld (0e1bbh),a		;6c68   ; E1BB = 1
	ld a,002h		;6c6b
	jr L_6C9E		;6c6d
lupin_a_la_izquierda:
	ld a,(0e1b3h)		;6c6f
	or a			;6c72
	jp nz,L_6A5A		;6c73
	ld a,(0c239h)		;6c76   ; la X + 4...
	add a,004h		;6c79
	bit 7,a		;6c7b
	jr z,L_6C86		;6c7d
	and 07fh		;6c7f
	cp 070h		;6c81   ; ...F0h o mas: sale por la derecha (p01:7296)
	jp nc,L_7296		;6c83   ; sale por la derecha
L_6C86:
	ld a,080h		;6c86   ; E1AB = 80h: mira a la izquierda
	ld (0e1abh),a		;6c88
	ld ix,0c234h		;6c8b
	call 04623h		;6c8f
	cp 002h		;6c92
	jp z,L_6A5A		;6c94   ; pared
	ld a,002h		;6c97   ; E1BB = 2
	ld (0e1bbh),a		;6c99   ; E1BB = 2
	ld a,082h		;6c9c
L_6C9E:
	ld ix,0c234h		;6c9e   ; lo que hay en el mapa (A = direccion)...
	call 04623h		;6ca2   ; mapa
	ld (0e1bah),a		;6ca5   ; ...en E1BA
L_6CA8:
	cp 00ah		;6ca8   ; 10 o mas: normal
	jr nc,$+25		;6caa
	call 0447dh		;6cac   ; 0-9 por la tabla de detras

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
	xor a			;6cc3   ; E1B3 = 0, E1AC = 0
	ld (0e1b3h),a		;6cc4
	ld (0e1ach),a		;6cc7
	ld b,000h		;6cca
	ld c,a			;6ccc
	ld hl,0e488h		;6ccd   ; el primer dibujo de E488
	add hl,bc			;6cd0
	ld a,(hl)			;6cd1
	ld (0e1bfh),a		;6cd2
	jp L_703C		;6cd5   ; su dibujo
L_6CD8:
	xor a			;6cd8   ; 7 en el mapa: E1C9 = E1D6 = 0 y cae
	ld (0e1c9h),a		;6cd9   ; E1C9 = 0
	ld (0e1d6h),a		;6cdc   ; E1D6 = 0
	jr lupin_cae		;6cdf
L_6CE1:
	ld a,(0e1abh)		;6ce1   ; lo de debajo
	add a,082h		;6ce4
	ld ix,0c234h		;6ce6
	call 04623h		;6cea   ; mapa debajo
	ld (0e1bah),a		;6ced   ; E1BA
	or a			;6cf0
	jr nz,$-73		;6cf1   ; escalera

; ----------------------------------------------------------------------
; Lupin cae (E1C0): baja 8 por cuadro. Si sale por abajo: en las fases 2 y 4 sonido 1Dh y a la
; habitacion de abajo (entra arriba del todo); en la 7, habitacion 8, muere; en las demas p01:7291.
; En la fase 3 cae de otra manera (p01:6D82).
; ----------------------------------------------------------------------
lupin_cae:
	ld a,001h		;6cf3   ; E1C0 = 1: cayendo
	ld (0e1c0h),a		;6cf5
	xor a			;6cf8
	ld (0e1b4h),a		;6cf9   ; E1B4 = 0
	ld a,0d8h		;6cfc   ; los sprites de C240 fuera
	ld (0c240h),a		;6cfe   ; C240 fuera
	ld (0c244h),a		;6d01   ; C244 y C248 fuera tambien
	ld (0c248h),a		;6d04   ; C248 fuera
	ld a,(0dab1h)		;6d07   ; la fase 3: p01:6D82
	cp 003h		;6d0a   ; fase 3
	jr z,cae_fase_3		;6d0c
	ld a,004h		;6d0e
	ld bc,00008h		;6d10   ; baja 8 (C = 08h) los 4 sprites
	ld hl,0c22ch		;6d13
	call 04c77h		;6d16   ; mueve
	or a			;6d19
	jr z,cae_y_gira		;6d1a   ; sin salir: p01:6D6D
	ld a,(0dab1h)		;6d1c
	cp 002h		;6d1f   ; fase 2
	jr z,L_6D2B		;6d21
	cp 007h		;6d23   ; fase 7
	jr z,L_6D5D		;6d25
	cp 004h		;6d27   ; fase 4
	jr nz,L_6D6A		;6d29
L_6D2B:
	xor a			;6d2b   ; fases 2 y 4: E3DF = 0...
	ld (0e3dfh),a		;6d2c   ; E3DF = 0
	ld a,01dh		;6d2f   ; ...el sonido 1Dh...
	call 045beh		;6d31   ; sonido 1Dh
	ld a,001h		;6d34   ; ...E1C1 = 1...
	ld (0e1c1h),a		;6d36   ; E1C1 = 1
	ld a,002h		;6d39   ; ...a la habitacion de abajo
	call 04e1eh		;6d3b   ; abajo
	ld a,(0e1abh)		;6d3e   ; el dibujo mirando a donde mira
	ld c,a			;6d41
	ld b,000h		;6d42
	ld de,00001h		;6d44
	ld a,004h		;6d47
	call 04abah		;6d49   ; el dibujo
	ld a,020h		;6d4c   ; arriba del todo (Y 20h y 30h)
	ld (0c22ch),a		;6d4e   ; Y 20h
	ld (0c230h),a		;6d51
	ld a,030h		;6d54   ; Y 30h
	ld (0c234h),a		;6d56
	ld (0c238h),a		;6d59
	ret			;6d5c
L_6D5D:
	ld a,(0dab9h)		;6d5d   ; fase 7, habitacion 8: muerte
	cp 008h		;6d60   ; habitacion 8
	jr nz,L_6D6A		;6d62
	ld a,001h		;6d64
	ld (0daaeh),a		;6d66   ; muerte
	ret			;6d69
L_6D6A:
	jp sale_por_borde		;6d6a   ; las demas: p01:7291
cae_y_gira:
	ld a,(0c199h)		;6d6d   ; en el aire se puede girar: izquierda (bit 2)...
	bit 2,a		;6d70   ; izquierda
	jr nz,L_6D7D		;6d72
	bit 3,a		;6d74   ; ...o derecha (bit 3)
	ret z			;6d76
	ld a,080h		;6d77   ; E1AB = 80h: a la izquierda
	ld (0e1abh),a		;6d79   ; a la izquierda
	ret			;6d7c
L_6D7D:
	xor a			;6d7d   ; E1AB = 0: a la derecha
	ld (0e1abh),a		;6d7e   ; a la derecha
	ret			;6d81
cae_fase_3:
	ld a,(0e1c5h)		;6d82   ; E1C5: p01:6DB2
	or a			;6d85
	jr nz,lupin_E1C5		;6d86   ; E1C5
	ld a,004h		;6d88   ; baja 8
	ld bc,00008h		;6d8a
	ld hl,0c22ch		;6d8d
	call 04c77h		;6d90   ; cae 8
	or a			;6d93
	ret z			;6d94   ; aun dentro
	xor a			;6d95   ; sale por abajo: a la habitacion de salida de la fase (entrada 0)...
	call 04e1eh		;6d96   ; la salida de la fase
	ld a,022h		;6d99   ; ...con Lupin en X 10h, Y 54h (la salida de la fase 3)
	ld bc,01054h		;6d9b
	ld de,01064h		;6d9e
	ld h,000h		;6da1
	ld ix,0c22ch		;6da3
	call 04d36h		;6da7   ; Lupin ahi
	ld a,080h		;6daa
	ld (0e1abh),a		;6dac   ; mirando a la izquierda
	jp cae_y_gira		;6daf

; ----------------------------------------------------------------------
; Con E1C5: cuatro dibujos de E490 en vuelta (E1AC 0-3) y baja 1 por cuadro, de lado si se pulsa
; izquierda o derecha; al salir de la pantalla, segun la habitacion, a otra con Lupin en su sitio.
; ----------------------------------------------------------------------
lupin_E1C5:
	ld a,(0e1ach)		;6db2   ; E1AC: 0-3
	inc a			;6db5
	and 003h		;6db6   ; 0-3
	ld (0e1ach),a		;6db8
	ld c,a			;6dbb
	ld b,000h		;6dbc
	ld hl,0e490h		;6dbe   ; el dibujo de E490
	add hl,bc			;6dc1
	ld c,(hl)			;6dc2   ; su dibujo
	ld de,00001h		;6dc3
	ld a,004h		;6dc6
	call 04abah		;6dc8   ; a la VRAM
	ld bc,00001h		;6dcb   ; baja 1
	ld a,(0c199h)		;6dce   ; izquierda: B = 81h (1 a la izquierda)
	bit 2,a		;6dd1   ; izquierda
	jr nz,L_6DDD		;6dd3
	bit 3,a		;6dd5   ; derecha: B = 1
	jr z,L_6DDF		;6dd7
	ld b,001h		;6dd9   ; derecha 1
	jr L_6DDF		;6ddb
L_6DDD:
	ld b,081h		;6ddd   ; izquierda 1
L_6DDF:
	ld a,004h		;6ddf
	ld hl,0c22ch		;6de1   ; Lupin
	call 04c77h		;6de4   ; mueve
	or a			;6de7
	ret z			;6de8   ; sin salir: nada mas
	ld a,(0dab9h)		;6de9   ; por la habitacion (tabla de detras)
	dec a			;6dec
	call 0447dh		;6ded   ; por la habitacion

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
	ld a,003h		;6df8   ; a la de la izquierda (entrada 3)
	call 04e1eh		;6dfa   ; izquierda
	ld a,(0e1c6h)		;6dfd   ; segun E1C6, Lupin en (18h, 3Ch)...
	or a			;6e00
	jr nz,L_6E0C		;6e01   ; E1C6
	ld bc,0183ch		;6e03
	ld de,0184ch		;6e06
	jp L_6E6C		;6e09   ; Lupin ahi
L_6E0C:
	ld bc,0a86ch		;6e0c   ; ...o en (A8h, 6Ch)
	ld de,0a87ch		;6e0f
	jp L_6E6C		;6e12
L_6E15:
	ld a,(0e1c6h)		;6e15   ; E1C6
	or a			;6e18
	jr nz,L_6E23		;6e19
	ld bc,0888ch		;6e1b   ; (88h, 8Ch) o (28h, 34h)
	ld de,0889ch		;6e1e
	jr $+75		;6e21
L_6E23:
	ld bc,02834h		;6e23
	ld de,02844h		;6e26
	jr $+67		;6e29
L_6E2B:
	ld a,004h		;6e2b   ; a la de la derecha (entrada 4), Lupin en (88h, 44h)
	call 04e1eh		;6e2d   ; derecha
	ld bc,08844h		;6e30
	ld de,08854h		;6e33
	jr $+54		;6e36
L_6E38:
	ld a,(0e1c6h)		;6e38   ; segun E1C6, por la tabla de detras
	call 0447dh		;6e3b   ; por E1C6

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
	ld a,004h		;6e44   ; a la de la derecha, Lupin en (68h, 44h)
	call 04e1eh		;6e46   ; derecha
	ld bc,06844h		;6e49
	ld de,06854h		;6e4c
	jr L_6E6C		;6e4f
L_6E51:
	call quiza_zantetsuken		;6e51   ; p01:7637 y a la de la izquierda, Lupin en (C8h, 6Ch)
	ld a,003h		;6e54
	call 04e1eh		;6e56   ; izquierda
	ld bc,0c86ch		;6e59
	ld de,0c87ch		;6e5c
	jr L_6E6C		;6e5f
L_6E61:
	ld a,004h		;6e61   ; a la de la derecha, Lupin en (C8h, 74h)
	call 04e1eh		;6e63   ; derecha
	ld bc,0c874h		;6e66
	ld de,0c884h		;6e69
L_6E6C:
	ld a,022h		;6e6c   ; los sprites de Lupin en BC/DE
	ld h,000h		;6e6e
	ld ix,0c22ch		;6e70
	call 04d36h		;6e74   ; Lupin ahi
	xor a			;6e77
	ld (0e1c5h),a		;6e78   ; E1C5 = 0
	ret			;6e7b
escalera_tipo_3:
	ld a,(0c199h)		;6e7c   ; abajo (bit 1): E1BB = 1, sube o baja por ella
	bit 1,a		;6e7f   ; abajo?
	jr z,L_6E8B		;6e81
	ld a,001h		;6e83
	ld (0e1bbh),a		;6e85   ; E1BB = 1
	jp L_6F9C		;6e88
L_6E8B:
	bit 0,a		;6e8b   ; arriba (bit 0): se sube a la escalera
	jp z,L_6F9C		;6e8d
	ld a,003h		;6e90
	ld (0e1bbh),a		;6e92   ; E1BB = 3
	ld bc,(0c22ch)		;6e95   ; la posicion de Lupin...
	ld de,(0c234h)		;6e99
	ld a,(0e1abh)		;6e9d   ; ...ajustada a 8 segun hacia donde mira
	bit 7,a		;6ea0   ; a la izquierda...
	jr z,L_6EAE		;6ea2
	ld a,b			;6ea4
	and 0f8h		;6ea5   ; ...X a multiplo de 8
	ld b,a			;6ea7
	ld a,d			;6ea8
	and 0f8h		;6ea9
	ld d,a			;6eab
	jr L_6EBA		;6eac
L_6EAE:
	ld a,b			;6eae
	and 0f8h		;6eaf   ; a la derecha: multiplo de 8, -8
	sub 008h		;6eb1
	ld b,a			;6eb3
	ld a,d			;6eb4
	and 0f8h		;6eb5
	sub 008h		;6eb7
	ld d,a			;6eb9
L_6EBA:
	jp L_6F7D		;6eba
escalera_tipo_4:
	ld a,(0c199h)		;6ebd   ; abajo: E1BB = 2
	bit 1,a		;6ec0   ; abajo?
	jr z,L_6ECC		;6ec2
	ld a,002h		;6ec4
	ld (0e1bbh),a		;6ec6   ; E1BB = 2
	jp L_6F9C		;6ec9
L_6ECC:
	bit 0,a		;6ecc   ; arriba: E1BB = 3
	jp z,L_6F9C		;6ece
	ld a,003h		;6ed1
	ld (0e1bbh),a		;6ed3   ; E1BB = 3
	ld bc,(0c22ch)		;6ed6
	ld de,(0c234h)		;6eda
	ld a,(0e1abh)		;6ede
	bit 7,a		;6ee1   ; a la izquierda: multiplo de 8, +8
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
	ld a,b			;6ef3   ; a la derecha: multiplo de 8
	and 0f8h		;6ef4
	ld b,a			;6ef6
	ld a,d			;6ef7
	and 0f8h		;6ef8
	ld d,a			;6efa
L_6EFB:
	jp L_6F7D		;6efb
escalera_tipo_5:
	ld a,(0c199h)		;6efe   ; arriba: E1BB = 2
	bit 0,a		;6f01   ; arriba?
	jp z,L_6F0E		;6f03
	ld a,002h		;6f06
	ld (0e1bbh),a		;6f08   ; E1BB = 2
	jp L_6F9C		;6f0b
L_6F0E:
	bit 1,a		;6f0e   ; abajo: E1BB = 0
	jp z,L_6F9C		;6f10
	xor a			;6f13
	ld (0e1bbh),a		;6f14   ; E1BB = 0
	ld bc,(0c22ch)		;6f17   ; Lupin alineado a la escalera (multiplos de 8)
	ld de,(0c234h)		;6f1b
	ld a,(0e1abh)		;6f1f
	bit 7,a		;6f22
	jr z,L_6F34		;6f24
	ld a,b			;6f26   ; multiplo de 8, +8
	and 0f8h		;6f27
	add a,008h		;6f29
	ld b,a			;6f2b
	ld a,d			;6f2c
	and 0f8h		;6f2d
	add a,008h		;6f2f
	ld d,a			;6f31
	jr L_6F3C		;6f32
L_6F34:
	ld a,b			;6f34   ; multiplo de 8
	and 0f8h		;6f35
	ld b,a			;6f37
	ld a,d			;6f38
	and 0f8h		;6f39
	ld d,a			;6f3b
L_6F3C:
	jp L_6F7D		;6f3c
escalera_tipo_6:
	ld a,(0c199h)		;6f3f   ; arriba: E1BB = 1
	bit 0,a		;6f42   ; arriba?
	jp z,L_6F4F		;6f44
	ld a,001h		;6f47
	ld (0e1bbh),a		;6f49   ; E1BB = 1
	jp L_6F9C		;6f4c
L_6F4F:
	bit 1,a		;6f4f   ; abajo: E1BB = 0
	jp z,L_6F9C		;6f51
	xor a			;6f54
	ld (0e1bbh),a		;6f55   ; E1BB = 0
	ld bc,(0c22ch)		;6f58
	ld de,(0c234h)		;6f5c
	ld a,(0e1abh)		;6f60
	bit 7,a		;6f63
	jr z,L_6F71		;6f65
	ld a,b			;6f67   ; multiplo de 8
	and 0f8h		;6f68
	ld b,a			;6f6a
	ld a,d			;6f6b
	and 0f8h		;6f6c
	ld d,a			;6f6e
	jr L_6F7D		;6f6f
L_6F71:
	ld a,b			;6f71   ; multiplo de 8, -8
	and 0f8h		;6f72
	sub 008h		;6f74
	ld b,a			;6f76
	ld a,d			;6f77
	and 0f8h		;6f78
	sub 008h		;6f7a
	ld d,a			;6f7c
L_6F7D:
	ld h,000h		;6f7d   ; los sprites de Lupin en la posicion alineada
	ld a,022h		;6f7f
	ld ix,0c22ch		;6f81
	call 04d36h		;6f85   ; Lupin ahi
	ld a,001h		;6f88   ; E1B0 = 1: en la escalera
	ld (0e1b0h),a		;6f8a   ; E1B0 = 1
	ld a,(0c199h)		;6f8d   ; E1D2 = la direccion con la que entro
	ld (0e1d2h),a		;6f90   ; E1D2
	jr L_6F9C		;6f93
L_6F95:
	ld a,(0e1c9h)		;6f95   ; E1C9: cae
	or a			;6f98
	jp nz,lupin_cae		;6f99   ; E1C9: cae
L_6F9C:
	xor a			;6f9c   ; E1B1 = 0
	ld (0e1b1h),a		;6f9d   ; E1B1 = 0
	ld a,(0e1bbh)		;6fa0   ; segun E1BB (tabla de detras)
	call 0447dh		;6fa3   ; por E1BB

; ----------------------------------------------------------------------
; DATOS tabla_6FA6: Tabla en linea de 4 saltos (call de p01:6FA3): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x6fa6..0x6fae  (8 bytes)
DATA_tabla_6FA6:
	defb 0aeh,06fh,0d6h,06fh,0f0h,06fh,020h,070h	; 6fa6  .o.o.o p

; ======================================================================
; CODIGO 0x6fae..0x708a  (220 bytes)
; ======================================================================


lupin_agachado:
	ld a,(0e1b3h)		;6fae   ; E1B3 = 1: ya agachado
	cp 001h		;6fb1   ; ya agachado
	jp z,L_703C		;6fb3
	ld c,008h		;6fb6   ; baja 8 (C = 08h)
	ld a,(0e1abh)		;6fb8
	ld b,a			;6fbb
	ld a,004h		;6fbc
	ld hl,0c22ch		;6fbe
	call 04c77h		;6fc1   ; baja
	cp 0ffh		;6fc4
	call z,sale_por_borde		;6fc6   ; si se sale: p01:7291
	ld a,001h		;6fc9   ; E1B3 = 1 y el dibujo 4
	ld (0e1b3h),a		;6fcb   ; E1B3 = 1
	ld a,004h		;6fce
	ld (0e1bfh),a		;6fd0   ; dibujo 4
	jp L_703C		;6fd3
lupin_anda:
	xor a			;6fd6   ; E1B3 = 0
	ld (0e1b3h),a		;6fd7   ; E1B3 = 0
	ld a,(0e1ach)		;6fda   ; el paso siguiente (0-7) de E488
	inc a			;6fdd
	and 007h		;6fde   ; 0-7
	ld (0e1ach),a		;6fe0
	ld b,000h		;6fe3
	ld c,a			;6fe5
	ld hl,0e488h		;6fe6
	add hl,bc			;6fe9
	ld a,(hl)			;6fea
	ld (0e1bfh),a		;6feb   ; el dibujo
	jr L_7004		;6fee
lupin_anda_2:
	ld a,(0e1ach)		;6ff0   ; el paso siguiente (0-7)
	inc a			;6ff3
	and 007h		;6ff4   ; 0-7
	ld (0e1ach),a		;6ff6
	ld b,000h		;6ff9
	ld c,a			;6ffb
	ld hl,0e488h		;6ffc
	add hl,bc			;6fff
	ld a,(hl)			;7000
	ld (0e1bfh),a		;7001   ; el dibujo
L_7004:
	ld bc,08400h		;7004   ; 4 en X (B = 84h, mas la direccion)
	ld a,(0e1b3h)		;7007   ; agachado: no se mueve
	cp 001h		;700a   ; agachado
	jr z,L_703C		;700c
	ld a,(0e1abh)		;700e
	add a,b			;7011   ; X con la direccion
	ld b,a			;7012
	ld a,004h		;7013
	ld hl,0c22ch		;7015
	call 04c77h		;7018   ; mueve los 4 sprites
	cp 0ffh		;701b   ; sale
	jp z,sale_por_borde		;701d   ; si se sale: p01:7291
L_7020:
	ld a,(0e1b3h)		;7020   ; E1B3: se levanta
	or a			;7023
	jr z,L_703C		;7024   ; de pie
	ld c,088h		;7026   ; sube 8 (C = 88h)
	ld a,(0e1abh)		;7028
	ld b,a			;702b
	ld a,004h		;702c
	ld hl,0c22ch		;702e
	call 04c77h		;7031   ; sube 8
	or a			;7034
	jp nz,sale_por_borde		;7035   ; sale
	xor a			;7038
	ld (0e1b3h),a		;7039   ; E1B3 = 0
L_703C:
	ld a,(0e1bfh)		;703c   ; el dibujo E1BF mirando a donde mira (E1AB: +80h)
	ld c,a			;703f
	ld a,(0e1abh)		;7040
	add a,c			;7043   ; dibujo + direccion
	ld c,a			;7044
	ld a,004h		;7045
	ld b,000h		;7047
	ld de,00001h		;7049
	call 04abah		;704c   ; del juego 0, 4 sprites
	xor a			;704f   ; E1C0 = E1C5 = 0
	ld (0e1c0h),a		;7050   ; E1C0 = 0
	ld (0e1c5h),a		;7053   ; E1C5 = 0
	ret			;7056
lupin_empujado:
	call empujon		;7057
	jp L_6F9C		;705a
lupin_empujado_2:
	call empujon		;705d
	jp L_6AA0		;7060
empujon:
	ld a,(0e3d1h)		;7063   ; E3D1/2 en X (con el bit 7: hacia la izquierda)
	srl a		;7066   ; E3D1/2
	add a,080h		;7068   ; a la izquierda (bit 7)
	ld b,a			;706a
	ld c,000h		;706b
	ld a,004h		;706d
	ld hl,0c22ch		;706f
	call 04c77h		;7072   ; mueve los 4 sprites
	or a			;7075
	ret z			;7076   ; dentro
	jp sale_por_borde		;7077   ; si se sale: p01:7291

; ----------------------------------------------------------------------
; El salto (GRAPH, E1B2): el sonido 17h y doce pasos (E1AF) con su desplazamiento en X e Y de la
; tabla de detras (subiendo los primeros, bajando los ultimos); con la direccion pulsada avanza en X
; hacia donde mira. Si choca con algo, se acaba (p01:7266).
; ----------------------------------------------------------------------
lupin_salta:
	ld a,(0e1c0h)		;707a   ; cayendo: no salta
	or a			;707d
	ret nz			;707e   ; cayendo
	ld a,(0e1afh)		;707f   ; E1AF: el paso del salto
	cp 00ch		;7082   ; desde el 12, el ultimo
	jp nc,L_70F3		;7084   ; desde 12: los demas pasos
	call 0447dh		;7087   ; por la tabla de detras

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
	ld a,(0e1b4h)		;70a2   ; E1B4: sin el dibujo de saltar
	or a			;70a5
	jr nz,L_70B8		;70a6   ; con E1B4 no
	ld b,000h		;70a8   ; el dibujo 4 (+ la direccion) del juego 0
	ld a,(0e1abh)		;70aa
	add a,004h		;70ad   ; dibujo 4 + direccion
	ld c,a			;70af
	ld a,004h		;70b0
	ld de,00001h		;70b2
	call 04abah		;70b5   ; a la VRAM
L_70B8:
	ld a,017h		;70b8   ; el sonido 17h
	call 045beh		;70ba   ; sonido 17h
	ld a,001h		;70bd   ; E1AF = 1
	ld (0e1afh),a		;70bf   ; E1AF = 1
	ld bc,00000h		;70c2   ; E1BD = 0: el primer paso sin moverse
	ld (0e1bdh),bc		;70c5   ; E1BD = 0
	jr L_7110		;70c9
L_70CB:
	ld bc,08288h		;70cb   ; paso 1: X 2, Y arriba 8
	jr L_70F6		;70ce
L_70D0:
	ld bc,08388h		;70d0   ; paso 2: X 3, arriba 8
	jr L_70F6		;70d3
L_70D5:
	ld bc,08486h		;70d5   ; paso 3: X 4, arriba 6
	jr L_70F6		;70d8
L_70DA:
	ld bc,08282h		;70da   ; paso 4: X 2, arriba 2
	jr L_70F6		;70dd
L_70DF:
	ld bc,08380h		;70df   ; paso 5: X 3, Y 0
	jr L_70F6		;70e2
L_70E4:
	ld bc,08202h		;70e4   ; paso 6: X 2, abajo 2
	jr L_70F6		;70e7
L_70E9:
	ld bc,08406h		;70e9   ; paso 7: X 4, abajo 6
	jr L_70F6		;70ec
L_70EE:
	ld bc,08308h		;70ee   ; paso 8: X 3, abajo 8
	jr L_70F6		;70f1
L_70F3:
	ld bc,08208h		;70f3   ; los demas: X 2, abajo 8
L_70F6:
	ld a,(0c199h)		;70f6   ; sin direccion: no avanza en X
	or a			;70f9
	jr nz,L_7100		;70fa
	ld b,000h		;70fc   ; B = 0
	jr L_7105		;70fe
L_7100:
	ld a,(0e1abh)		;7100   ; la direccion: E1AB (80h a la izquierda) en el bit 7 de B
	add a,b			;7103   ; con la direccion
	ld b,a			;7104
L_7105:
	ld (0e1bdh),bc		;7105   ; E1BD = el paso
	ld a,(0e1afh)		;7109   ; el siguiente
	inc a			;710c
	ld (0e1afh),a		;710d   ; E1AF + 1
L_7110:
	ld a,(0c234h)		;7110   ; cerca de arriba (Y < 20h)...
	bit 7,a		;7113   ; Y negativa: mira
	jr nz,L_7123		;7115
	cp 020h		;7117   ; Y >= 20h: mira
	jr nc,L_7123		;7119
	xor a			;711b   ; ...sin mirar el mapa encima
	ld (0e1bfh),a		;711c   ; E1BF = 0 y B = 0
	ld b,000h		;711f
	jr L_713F		;7121
L_7123:
	ld a,(0e1abh)		;7123   ; lo de delante arriba (+2)...
	add a,002h		;7126
	ld ix,0c234h		;7128
	call 04623h		;712c   ; mapa
	ld (0e1bfh),a		;712f   ; ...a E1BF
	ld a,(0e1abh)		;7132   ; lo de encima (+82h) a B
	add a,082h		;7135
	ld ix,0c234h		;7137
	call 04623h		;713b   ; mapa
	ld b,a			;713e   ; B = lo de encima
L_713F:
	ld a,(0c234h)		;713f   ; lo de delante (+1, o la direccion tal cual)
	bit 7,a		;7142
	jr nz,L_7151		;7144
	cp 020h		;7146
	jr nc,L_7151		;7148
	ld a,(0e1abh)		;714a
	add a,001h		;714d   ; +1
	jr L_7154		;714f
L_7151:
	ld a,(0e1abh)		;7151
L_7154:
	ld ix,0c234h		;7154
	call 04623h		;7158   ; mapa
	cp 002h		;715b   ; 2: pared, no avanza en X (E1BD con D = 0)
	jr nz,L_7169		;715d   ; no es pared
	ld a,(0e1bdh)		;715f
	ld e,a			;7162
	ld d,000h		;7163
	ld (0e1bdh),de		;7165   ; E1BD sin X
L_7169:
	ld a,(0e1afh)		;7169   ; los 5 primeros pasos no miran
	cp 005h		;716c   ; pasos 0-4
	jp c,L_71A0		;716e
	ld a,(0e1bfh)		;7171   ; algo arriba o encima: se acaba el salto
	or a			;7174
	jr nz,L_717C		;7175   ; algo delante arriba
	ld a,b			;7177
	or a			;7178
	jp z,L_71A0		;7179   ; nada encima
L_717C:
	ld a,0d8h		;717c   ; los sprites de C240/C244 fuera
	ld (0c240h),a		;717e   ; arma fuera
	ld (0c244h),a		;7181
	ld b,000h		;7184   ; el dibujo de pie (0 + direccion)
	ld a,(0e1abh)		;7186
	ld c,a			;7189
	ld a,004h		;718a
	ld de,00001h		;718c
	call 04abah		;718f   ; el dibujo
	call lupin_al_suelo		;7192   ; bien plantado en la loseta (p01:7266)
	xor a			;7195   ; E1AF = E1B2 = E1B4 = 0
	ld (0e1afh),a		;7196   ; E1AF = 0
	ld (0e1b2h),a		;7199   ; E1B2 = 0
	ld (0e1b4h),a		;719c   ; E1B4 = 0
	ret			;719f
L_71A0:
	ld bc,(0e1bdh)		;71a0   ; el paso (BC)
	ld a,(0e1b4h)		;71a4   ; E1B4 y E1C3: mueve tambien C240 (1 sprite)
	or a			;71a7
	jr z,L_71B8		;71a8   ; sin ataque
	ld a,(0e1c3h)		;71aa   ; E1C3
	or a			;71ad
	jr z,L_71B8		;71ae
	ld a,001h		;71b0
	ld hl,0c240h		;71b2
	call 04c77h		;71b5   ; mueve el arma
L_71B8:
	ld a,(0e1ceh)		;71b8   ; E1CE (salvo en la fase 6): sin avanzar en X
	or a			;71bb
	jr z,L_71CD		;71bc   ; E1CE
	ld a,(0dab1h)		;71be
	cp 006h		;71c1   ; fase 6
	jr z,L_71CD		;71c3
	ld bc,(0e1bdh)		;71c5
	ld b,000h		;71c9   ; sin X
	jr L_71D1		;71cb
L_71CD:
	ld bc,(0e1bdh)		;71cd
L_71D1:
	xor a			;71d1   ; E1CE = 0
	ld (0e1ceh),a		;71d2   ; E1CE = 0
	ld a,004h		;71d5   ; mueve a Lupin
	ld hl,0c22ch		;71d7
	call 04c77h		;71da   ; mueve
	or a			;71dd
	jr z,L_71F2		;71de   ; sin salir de la pantalla: mira los lados
	ld a,(0dab1h)		;71e0   ; fase 3: cae como en el agua (p01:6D82)
	cp 003h		;71e3   ; fase 3
	jp z,cae_fase_3		;71e5
	ld a,(0c50ch)		;71e8   ; por abajo: p01:7291
	cp 002h		;71eb   ; por abajo
	jr nz,L_71FF		;71ed
	jp sale_por_borde		;71ef   ; sale
L_71F2:
	ld a,(0c22dh)		;71f2   ; X < 6: a la izquierda (p01:72A2)
	cp 006h		;71f5   ; X < 6
	jp c,L_72A2		;71f7
	cp 0ech		;71fa   ; X >= ECh: a la derecha (p01:7296)
	jp nc,L_7296		;71fc   ; X >= ECh
L_71FF:
	ld a,(0dab1h)		;71ff   ; fase 3: p01:725C
	cp 003h		;7202   ; fase 3
	jp z,L_725C		;7204
	cp 002h		;7207   ; fase 2 con E1C1...
	ret nz			;7209
	ld a,(0e1c1h)		;720a   ; E1C1
	or a			;720d
	ret z			;720e
	ld a,(0c22ch)		;720f   ; ...arriba del todo (Y < 22h)...
	bit 7,a		;7212   ; negativa
	ret nz			;7214
	cp 022h		;7215   ; Y < 22h
	ret nc			;7217
	ld a,(0dab9h)		;7218   ; ...habitacion 7, X >= 58h: Lupin a (68h, 9Ch)
	cp 007h		;721b   ; habitacion 7
	jr nz,L_7232		;721d
	ld a,(0c22dh)		;721f
	bit 7,a		;7222   ; a la izquierda: no
	ret nz			;7224
	cp 058h		;7225   ; X >= 58h
	ret c			;7227
	ld a,022h		;7228
	ld bc,0689ch		;722a
	ld de,068ach		;722d
	jr L_7246		;7230
L_7232:
	cp 009h		;7232   ; ...habitacion 9, X >= C0h: Lupin a (C8h, 9Ch)
	ret nz			;7234
	ld a,(0c22dh)		;7235   ; habitacion 9
	bit 7,a		;7238   ; a la derecha: no
	ret z			;723a
	cp 0c0h		;723b   ; X >= C0h
	ret c			;723d
	ld a,022h		;723e
	ld bc,0c89ch		;7240
	ld de,0c8ach		;7243
L_7246:
	ld h,000h		;7246
	ld ix,0c22ch		;7248
	call 04d36h		;724c   ; Lupin ahi
	xor a			;724f   ; E1C1 = 0, E1B2 = 1 y a la habitacion de arriba (A = 1)
	ld (0e1c1h),a		;7250   ; E1C1 = 0
	ld a,001h		;7253
	ld (0e1b2h),a		;7255   ; E1B2 = 1
	call 04e1eh		;7258   ; arriba
	ret			;725b
L_725C:
	ld a,(0e1c5h)		;725c   ; fase 3 con E1C5: E1B2 = 0
	or a			;725f
	ret z			;7260
	xor a			;7261
	ld (0e1b2h),a		;7262   ; E1B2 = 0
	ret			;7265
lupin_al_suelo:
	ld a,(0c22ch)		;7266   ; la Y de Lupin redondeada a la fila de losetas (desde 24h, de 8 en 8)
	sub 024h		;7269   ; Y - 24h...
	srl a		;726b   ; .../8...
	srl a		;726d
	srl a		;726f
	sla a		;7271   ; ...*8...
	sla a		;7273
	sla a		;7275
	add a,024h		;7277   ; ...+ 24h
	ld bc,(0c22ch)		;7279
	ld de,(0c234h)		;727d   ; los 4 sprites en esa Y
	ld c,a			;7281   ; la de arriba
	add a,010h		;7282   ; la de abajo (+16)
	ld e,a			;7284
	ld h,000h		;7285
	ld a,022h		;7287
	ld ix,0c22ch		;7289
	call 04d36h		;728d   ; Lupin ahi
	ret			;7290

; ----------------------------------------------------------------------
; Lupin sale por un borde (A = 1 arriba, 2 abajo, 3 izquierda, 4 derecha; p01:7291 coge el de
; C50C): a la habitacion de al lado (p00:4E1E). Si no la hay (pared en la rejilla), muere (p01:72C1).
; Entra por el borde contrario.
; ----------------------------------------------------------------------
sale_por_borde:
	ld a,(0c50ch)		;7291   ; el borde de C50C
	jr L_72A4		;7294
L_7296:
	ld a,004h		;7296   ; derecha
	jr L_72A4		;7298
L_729A:
	ld a,001h		;729a   ; arriba
	jr L_72A4		;729c
L_729E:
	ld a,002h		;729e   ; abajo
	jr L_72A4		;72a0
L_72A2:
	ld a,003h		;72a2   ; izquierda
L_72A4:
	ld (0e1d3h),a		;72a4   ; E1D3 = por donde
	call 04e1eh		;72a7   ; la habitacion de ese lado
	or a			;72aa
	jr nz,$+22		;72ab   ; pared (A distinto de 0): muerte (p01:72C1)
	ld a,(0e1d3h)		;72ad
	cp 004h		;72b0   ; por los lados
	jp nc,L_72F8		;72b2
	dec a			;72b5
	call 0447dh		;72b6   ; por donde, por la tabla de detras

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
	ld a,001h		;72c1   ; DAAE = 1: muerte
	ld (0daaeh),a		;72c3   ; muerte
	ret			;72c6
L_72C7:
	ld c,0c3h		;72c7   ; por arriba: entra abajo (Y C3h/D3h)
	ld e,0d3h		;72c9   ; Y C3h y D3h, X la misma
	ld a,(0c22dh)		;72cb
	ld b,a			;72ce
	ld a,(0c235h)		;72cf
	ld d,a			;72d2
	jp L_7323		;72d3
L_72D6:
	ld c,014h		;72d6   ; por abajo: entra arriba (Y 14h/24h)
	ld e,024h		;72d8   ; Y 14h y 24h, X la misma
	ld a,(0c22dh)		;72da
	ld b,a			;72dd
	ld a,(0c235h)		;72de
	ld d,a			;72e1
	jp L_7323		;72e2
L_72E5:
	xor a			;72e5   ; por la izquierda: entra por la derecha (X E6h), mirando a la derecha?
	ld (0e1abh),a		;72e6   ; mirando a la derecha
	ld a,(0c22ch)		;72e9
	ld c,a			;72ec
	ld b,0e6h		;72ed   ; X E6h
	ld a,(0c234h)		;72ef
	ld e,a			;72f2
	ld d,0e6h		;72f3
	jp L_7323		;72f5
L_72F8:
	ld a,(0dab1h)		;72f8   ; por la derecha: entra por la izquierda (X 06h; 08h en la fase 4)
	cp 004h		;72fb   ; fase 4
	jr z,L_7312		;72fd
	ld a,080h		;72ff   ; mirando a la izquierda
	ld (0e1abh),a		;7301
	ld a,(0c22ch)		;7304
	ld c,a			;7307
	ld b,006h		;7308   ; X 06h
	ld a,(0c234h)		;730a
	ld e,a			;730d
	ld d,006h		;730e
	jr L_7323		;7310
L_7312:
	ld a,080h		;7312
	ld (0e1abh),a		;7314
	ld a,(0c22ch)		;7317
	ld c,a			;731a
	ld b,008h		;731b   ; X 08h
	ld a,(0c234h)		;731d
	ld e,a			;7320
	ld d,008h		;7321
L_7323:
	ld a,022h		;7323   ; los sprites de Lupin ahi
	ld h,000h		;7325
	ld ix,0c22ch		;7327
	call 04d36h		;732b   ; Lupin ahi
	ret			;732e

; ----------------------------------------------------------------------
; El ataque (espacio, E1B4): segun E1B5 (0 de pie, 1 saltando o con GRAPH, 2 agachado) una
; animacion de E1B6 pasos; con E1C3 sale el arma (sprite C240; su dibujo segun E1C7). Con balas
; (E16F) dispara: el sonido 0Ch, una bala menos y su tarea (p02:85CB). Tambien la bomba (p01:7549).
; ----------------------------------------------------------------------
lupin_ataca:
	ld a,(0e1cah)		;732f   ; subiendo por la cuerda, con E1C5, E1C4 o E1C0: nada
	cp 081h		;7332
	ret z			;7334
	ld a,(0e1c5h)		;7335   ; E1C5
	or a			;7338
	ret nz			;7339
	ld a,(0e1c4h)		;733a   ; E1C4
	or a			;733d
	ret nz			;733e
	ld a,(0e1c0h)		;733f   ; E1C0
	or a			;7342
	ret nz			;7343
	ld a,(0e1d4h)		;7344   ; E1D4 (la bomba): p01:7549
	or a			;7347
	call nz,usa_bomba		;7348
	ld a,(0e1b4h)		;734b   ; ya atacando: sigue
	or a			;734e
	jp nz,L_7388		;734f
	ld a,(0e1b0h)		;7352   ; en la escalera no
	or a			;7355
	ret nz			;7356
	ld a,(0c198h)		;7357   ; espacio
	bit 0,a		;735a   ; espacio
	ret z			;735c
	ld a,001h		;735d   ; E1B4 = 1, E1B6 = 0 (paso)
	ld (0e1b4h),a		;735f   ; E1B4 = 1
	xor a			;7362
	ld (0e1b6h),a		;7363   ; E1B6 = 0
	ld a,(0e1b3h)		;7366   ; agachado: E1B5 = 2
	or a			;7369
	jr z,L_7370		;736a
	ld a,002h		;736c
	jr L_7385		;736e
L_7370:
	ld a,(0c198h)		;7370   ; GRAPH o saltando: E1B5 = 1
	bit 1,a		;7373   ; GRAPH
	jr nz,L_737D		;7375
	ld a,(0e1b2h)		;7377   ; saltando
	or a			;737a
	jr z,L_7384		;737b
L_737D:
	ld a,001h		;737d
	ld (0e1b5h),a		;737f
	jr L_7385		;7382
L_7384:
	xor a			;7384   ; de pie: E1B5 = 0
L_7385:
	ld (0e1b5h),a		;7385
L_7388:
	ld a,(0e1b5h)		;7388   ; segun como, por la tabla de detras
	call 0447dh		;738b   ; por E1B5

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
	ld a,(0e1b6h)		;7394   ; de pie: por el paso (tabla de detras)
	call 0447dh		;7397   ; por E1B6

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
	ld a,(0e1b6h)		;73aa   ; 4 pasos
	inc a			;73ad
	ld (0e1b6h),a		;73ae   ; E1B6 + 1
	cp 004h		;73b1   ; 4
	ret nz			;73b3
	jp L_73E8		;73b4
L_73B7:
	ld bc,00008h		;73b7   ; el dibujo 8 (+ direccion)
	ld a,(0e1abh)		;73ba
	add a,c			;73bd
	ld c,a			;73be
	ld a,004h		;73bf
	ld de,00001h		;73c1
	call 04abah		;73c4   ; a la VRAM
	ld a,(0e1c3h)		;73c7   ; con E1C3, el arma (p01:7576)
	or a			;73ca
	call nz,arma_de_pie		;73cb
	jp L_73E8		;73ce
L_73D1:
	ld bc,00009h		;73d1   ; el dibujo 9
	ld a,(0e1abh)		;73d4
	add a,c			;73d7
	ld c,a			;73d8
	ld a,004h		;73d9
	ld de,00001h		;73db
	call 04abah		;73de   ; a la VRAM
	ld a,(0e1c3h)		;73e1   ; con E1C3, el arma (p01:75C7)
	or a			;73e4
	call nz,arma_agachado		;73e5
L_73E8:
	ld a,(0e1b2h)		;73e8   ; saltando: E1B5 = 1, E1B6 = 0
	or a			;73eb
	jr z,L_73F7		;73ec   ; no saltando
	ld a,001h		;73ee
	ld (0e1b5h),a		;73f0
	xor a			;73f3
	ld (0e1b6h),a		;73f4   ; E1B6 = 0
L_73F7:
	ld a,(0e1abh)		;73f7   ; nada debajo: E1C0 = 1, cae
	add a,082h		;73fa
	ld ix,0c234h		;73fc
	call 04623h		;7400   ; mapa debajo
	or a			;7403
	jr nz,L_740B		;7404
	ld a,001h		;7406   ; E1C0 = 1
	ld (0e1c0h),a		;7408
L_740B:
	ld a,(0e1b6h)		;740b   ; el paso siguiente
	inc a			;740e
	ld (0e1b6h),a		;740f
	ret			;7412
L_7413:
	ld a,0d8h		;7413   ; se acabo: el arma (C240/C244) fuera...
	ld (0c240h),a		;7415
	ld (0c244h),a		;7418
	ld b,000h		;741b   ; ...el dibujo de pie...
	ld a,(0e1abh)		;741d
	ld c,a			;7420
	ld a,004h		;7421
	ld de,00001h		;7423
	call 04abah		;7426   ; el dibujo
L_7429:
	xor a			;7429   ; ...y E1B4 = E1B6 = 0
	ld (0e1b4h),a		;742a
	ld (0e1b6h),a		;742d
	ld (0e1b6h),a		;7430
	ret			;7433
ataque_en_el_aire:
	ld a,(0e1b6h)		;7434
	call 0447dh		;7437   ; por E1B6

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
	ld a,(0e1b2h)		;7442   ; si ya no salta, se acaba
	or a			;7445
	jp z,L_74A9		;7446
	ld a,(0e1afh)		;7449   ; desde el paso 6 del salto, el segundo golpe
	cp 006h		;744c   ; paso del salto 6
	jp c,L_7459		;744e
	ld a,002h		;7451
	ld (0e1b6h),a		;7453   ; E1B6 = 2
	jp L_7483		;7456
L_7459:
	ld bc,00008h		;7459   ; el dibujo 8
	ld a,(0e1abh)		;745c
	add a,c			;745f
	ld c,a			;7460
	ld a,004h		;7461
	ld de,00001h		;7463
	call 04abah		;7466   ; a la VRAM
	ld a,(0e1c3h)		;7469
	or a			;746c
	call nz,arma_de_pie		;746d
	jp L_740B		;7470
L_7473:
	ld a,(0e1b2h)		;7473   ; hasta el paso 7 del salto, nada
	or a			;7476
	jp z,L_74A9		;7477
	ld a,(0e1afh)		;747a
	cp 007h		;747d   ; paso 7
	ret c			;747f
	jp L_740B		;7480
L_7483:
	ld a,(0e1b2h)		;7483
	or a			;7486
	jp z,L_74A9		;7487
	ld bc,00009h		;748a   ; el dibujo 9
	ld a,(0e1abh)		;748d
	add a,c			;7490
	ld c,a			;7491
	ld a,004h		;7492
	ld de,00001h		;7494
	call 04abah		;7497   ; a la VRAM
	ld a,(0e1c3h)		;749a
	or a			;749d
	call nz,arma_agachado		;749e
	jp L_740B		;74a1
L_74A4:
	ld a,(0e1b2h)		;74a4
	or a			;74a7
	ret nz			;74a8   ; saltando: sigue
L_74A9:
	ld a,0d8h		;74a9   ; el arma fuera y se acaba
	ld (0c240h),a		;74ab
	ld (0c244h),a		;74ae
	jp L_7429		;74b1
dispara:
	ld a,(0e16fh)		;74b4   ; sin balas (E16F): nada
	or a			;74b7
	jp z,L_753C		;74b8   ; sin balas
	ld a,(0e1b7h)		;74bb   ; E1B7: ya hay una bala
	or a			;74be
	ret nz			;74bf   ; ya hay bala
	ld a,(0e1b6h)		;74c0   ; por el paso (tabla de detras)
	call 0447dh		;74c3   ; por E1B6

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
	ld (0e1b6h),a		;74cf   ; E1B6 = 0
	ld bc,00007h		;74d2   ; el dibujo 7 (sacar la pistola)...
	ld a,(0e1abh)		;74d5
	add a,c			;74d8
	ld c,a			;74d9
	ld a,004h		;74da
	ld de,00001h		;74dc
	call 04abah		;74df   ; dibujo 7
	ld bc,00013h		;74e2   ; ...y el 13h (el fogonazo) en el patron 18h
	ld a,(0e1abh)		;74e5
	add a,c			;74e8
	ld c,a			;74e9
	ld a,004h		;74ea
	ld de,01808h		;74ec
	call 04abah		;74ef   ; dibujo 13h
	ld de,(0c22ch)		;74f2   ; la bala delante de Lupin (X +3 o -3)
	ld a,(0e1abh)		;74f6
	bit 7,a		;74f9   ; a la izquierda
	jr z,L_7502		;74fb
	ld a,d			;74fd
	add a,003h		;74fe   ; X + 3
	jr L_7505		;7500
L_7502:
	ld a,d			;7502
	sub 003h		;7503   ; X - 3
L_7505:
	ld d,a			;7505
	ld (0c248h),de		;7506   ; en C248, patron 18h
	ld a,018h		;750a
	ld (0c24ah),a		;750c   ; patron 18h
	jp L_740B		;750f
L_7512:
	ld a,(0e1b6h)		;7512   ; una espera de 40 pasos
	inc a			;7515
	ld (0e1b6h),a		;7516
	cp 028h		;7519   ; 40 pasos
	ret nz			;751b
	jp L_740B		;751c
L_751F:
	ld a,(0e16fh)		;751f   ; una bala menos
	or a			;7522
	jr z,L_753C		;7523
	dec a			;7525
	ld (0e16fh),a		;7526   ; E16F - 1
	ld a,00ch		;7529   ; el sonido 0Ch
	call 045beh		;752b   ; sonido 0Ch
	di			;752e
	ld hl,085cbh		;752f   ; la tarea de la bala (p02:85CB)
	call 04a98h		;7532   ; la bala a la cola
	ei			;7535
	call 059b3h		;7536   ; el contador de balas
	jp L_740B		;7539
L_753C:
	xor a			;753c   ; sin balas: se acaba, sin sprite
	ld (0e1b4h),a		;753d   ; E1B4 = 0
	ld (0e1b6h),a		;7540
	ld a,0d8h		;7543   ; la bala fuera
	ld (0c248h),a		;7545
	ret			;7548
usa_bomba:
	ld a,(0c198h)		;7549   ; GRAPH...
	bit 1,a		;754c   ; GRAPH
	ret z			;754e
	ld a,(0c199h)		;754f   ; ...y abajo
	bit 1,a		;7552   ; abajo
	ret z			;7554
	xor a			;7555   ; E1D4 = 0: gastada
	ld (0e1d4h),a		;7556   ; E1D4 = 0
	call 04718h		;7559   ; tapada en el marcador (losetas 52h-55h)
	ld hl,00854h		;755c
	ld bc,05253h		;755f
	ld de,05455h		;7562
	call 09987h		;7565   ; tapa la bomba del marcador
	ld a,016h		;7568   ; el sonido 16h
	call 045beh		;756a   ; sonido 16h
	ld a,001h		;756d   ; E394 = 1: todos los enemigos vivos marcados (p00:4764) y DA9A = 1
	ld (0e394h),a		;756f   ; E394 = 1
	ld (0da9ah),a		;7572   ; DA9A = 1
	ret			;7575
arma_de_pie:
	call cuenta_golpes		;7576   ; p01:7621 y segun E1C7 (tabla de detras)
	ld a,(0e1c7h)		;7579   ; E1C7
	call 0447dh		;757c   ; por la tabla de detras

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
	ld bc,00011h		;7588   ; dibujo 11h
	jr L_7590		;758b
L_758D:
	ld bc,00018h		;758d   ; dibujo 18h
L_7590:
	ld a,(0e1abh)		;7590   ; (+ direccion) del juego 0, 6 sprites desde el patron 18h
	add a,c			;7593
	ld c,a			;7594
	ld a,004h		;7595
	ld de,01806h		;7597
	call 04abah		;759a   ; a la VRAM
	ld a,(0e1abh)		;759d   ; el arma junto a la mano: X -2 o +2...
	bit 7,a		;75a0   ; a la izquierda
	jr z,L_75AC		;75a2
	ld a,(0c22dh)		;75a4
	sub 002h		;75a7   ; X - 2
	ld b,a			;75a9
	jr L_75B2		;75aa
L_75AC:
	ld a,(0c22dh)		;75ac
	add a,002h		;75af   ; X + 2
	ld b,a			;75b1
L_75B2:
	ld a,(0c22ch)		;75b2   ; ...e Y - 0Dh
	sub 00dh		;75b5   ; Y - 0Dh
	ld c,a			;75b7
	ld a,010h		;75b8   ; un sprite en C240 con E800 (la lista de cuadros del juego 6) y el patron 18h
	ld ix,0c240h		;75ba
	ld de,0e800h		;75be
	ld h,018h		;75c1
	call 04d36h		;75c3   ; el arma ahi
	ret			;75c6
arma_agachado:
	call cuenta_golpes		;75c7   ; p01:7621 y segun E1C7 (tabla de detras)
	ld a,(0e1c7h)		;75ca   ; E1C7
	call 0447dh		;75cd   ; por la tabla de detras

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
	ld bc,00012h		;75d8   ; dibujo 12h y el sonido 0Ah
	ld a,00ah		;75db   ; sonido 0Ah
	call 045beh		;75dd
	jr L_75EA		;75e0
L_75E2:
	ld bc,00019h		;75e2   ; dibujo 19h y el sonido 0Bh
	ld a,00bh		;75e5   ; sonido 0Bh
	call 045beh		;75e7
L_75EA:
	ld a,(0e1abh)		;75ea   ; (+ direccion)
	add a,c			;75ed
	ld c,a			;75ee
	ld a,004h		;75ef
	ld de,01806h		;75f1
	call 04abah		;75f4   ; a la VRAM
	ld a,(0e1abh)		;75f7   ; X +0Fh o -0Fh...
	bit 7,a		;75fa   ; a la izquierda
	jr z,L_7606		;75fc
	ld a,(0c22dh)		;75fe
	add a,00fh		;7601   ; X + 0Fh
	ld b,a			;7603
	jr L_760C		;7604
L_7606:
	ld a,(0c22dh)		;7606
	sub 00fh		;7609   ; X - 0Fh
	ld b,a			;760b
L_760C:
	ld a,(0c22ch)		;760c   ; ...e Y + 3
	add a,003h		;760f   ; Y + 3
	ld c,a			;7611
	ld a,010h		;7612
	ld ix,0c240h		;7614
	ld de,0e800h		;7618
	ld h,018h		;761b
	call 04d36h		;761d   ; el arma ahi
L_7620:
	ret			;7620
cuenta_golpes:
	ld a,(0e1c7h)		;7621   ; con E1C7 < 2...
	cp 002h		;7624   ; E1C7 >= 2: no cuenta
	ret nc			;7626
	ld a,(0e1c8h)		;7627   ; ...cada golpe E1C8 + 1...
	inc a			;762a
	ld (0e1c8h),a		;762b   ; E1C8 + 1
	cp 03ch		;762e   ; ...y a los 60, E1C7 = 2
	ret c			;7630   ; menos de 60
	ld a,002h		;7631
	ld (0e1c7h),a		;7633   ; E1C7 = 2
	ret			;7636

; ----------------------------------------------------------------------
; Una vez de cada 4 al salir de la habitacion 04 de la fase 3 con la columna 1 del tipo 17 (p01:6E51), si aun no la tiene (E1C2): calla el PSG, E1C2 = 1
; y la escena de Goemon dandole la Zantetsuken (p00:5F06); despues la musica 2.
; ----------------------------------------------------------------------
quiza_zantetsuken:
	ld a,(0e1c2h)		;7637
	or a			;763a
	ret nz			;763b   ; ya la tiene
	call 0418eh		;763c   ; azar & 3 = 2: si
	and 003h		;763f
	cp 002h		;7641   ; 1 de 4
	ret nz			;7643
	ld a,007h		;7644   ; R7 del PSG: canales B y C sin tono
	call 00096h		;7646   ; BIOS RDPSG - Reads value from PSG-register
	set 1,a		;7649   ; sin tono B ni C
	set 2,a		;764b
	ld e,a			;764d
	ld a,007h		;764e
	call 00093h		;7650   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;7653
	ld (0e1c2h),a		;7655   ; E1C2 = 1: ya la tiene
	call 05f06h		;7658   ; la escena
	ld a,002h		;765b   ; la musica 2
	call 045beh		;765d   ; la musica 2
	ret			;7660

; ----------------------------------------------------------------------
; El objeto de tipo 1 (p00:521B): una tarea con estados en DA8E (1 aparece, 2 espera, 3 dispara,
; 4, 5 se mueve...) y sus sprites en C26C/C270/C27C; casilla de choque 3 (E3E4).
; ----------------------------------------------------------------------
tarea_tipo_1:
	ld a,(0da8eh)		;7661
	call 0447dh		;7664   ; por el estado DA8E (tabla de detras)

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
	ld ix,0c27ch		;7677   ; muerto: suelta algo al azar
	call 05ba1h		;767b   ; objeto al azar
	ld a,004h		;767e   ; 300 puntos
	call 058a2h		;7680   ; 300 puntos
L_7683:
	xor a			;7683   ; casilla 3 libre, E3E4 = 0
	ld (0c2b3h),a		;7684   ; casilla 3 libre
	ld (0e3e4h),a		;7687   ; sin choque
	ld (0e1ddh),a		;768a
	ld (0e1dch),a		;768d
	ld hl,0c270h		;7690   ; fuera los 5 sprites de C270 (p01:7A7C)
	ld b,005h		;7693
	call fuera_sprites		;7695   ; fuera
L_7698:
	ret			;7698
L_7699:
	ld iy,0e1d6h		;7699   ; estado 1: sus sprites (p00:48DB) del juego 1 en E1D6/E1D8
	ld ix,0c26ch		;769d
	ld bc,00100h		;76a1
	ld de,04011h		;76a4
	call 048dbh		;76a7   ; sus sprites
	xor a			;76aa   ; C193 = 0
	ld (0c193h),a		;76ab   ; C193 = 0
	ld a,001h		;76ae   ; C2B3 = 1: casilla 3 viva
	ld (0c2b3h),a		;76b0   ; casilla viva
	ld a,002h		;76b3   ; al estado 2
	ld (0da8eh),a		;76b5   ; estado 2
	jp L_789A		;76b8
L_76BB:
	ld b,009h		;76bb   ; estado 2: espera 9 segundos (1 con E1CD)
	ld a,(0e1cdh)		;76bd
	or a			;76c0
	jr z,L_76C5		;76c1
	ld b,001h		;76c3   ; 1 segundo con E1CD
L_76C5:
	ld a,(0c193h)		;76c5
	cp b			;76c8   ; aun no
	jp c,L_789A		;76c9
	xor a			;76cc   ; al estado 3
	ld (0e1dbh),a		;76cd
	ld (0c193h),a		;76d0
	ld a,003h		;76d3
	ld (0da8eh),a		;76d5   ; estado 3
	ld a,(0c26ch)		;76d8   ; un sprite en C23C donde el objeto
	ld (0c23ch),a		;76db   ; un sprite en C23C...
	ld a,(0c26dh)		;76de
	ld (0c23dh),a		;76e1
	ld a,010h		;76e4   ; ...patron 10h
	ld (0c23eh),a		;76e6
	ld a,005h		;76e9   ; su dibujo: cuadro 6 del juego 1, 5 sprites
	ld bc,00106h		;76eb
	ld de,01005h		;76ee
	call 04abah		;76f1   ; su dibujo
	jp L_789A		;76f4
L_76F7:
	ld a,(0c193h)		;76f7   ; estado 3: un segundo...
	cp 001h		;76fa   ; 1 segundo
	jp c,L_770A		;76fc
	ld a,004h		;76ff   ; ...y al 4
	ld (0da8eh),a		;7701   ; estado 4
	xor a			;7704
	ld (0e1dbh),a		;7705
	jr L_7715		;7708
L_770A:
	ld a,(0e1dbh)		;770a   ; parpadea (3 de cada 4)
	inc a			;770d
	ld (0e1dbh),a		;770e
	and 003h		;7711   ; 3 de cada 4 visible
	jr nz,L_771D		;7713
L_7715:
	ld a,0efh		;7715   ; oculto
	ld (0c23ch),a		;7717
	jp L_789A		;771a
L_771D:
	ld a,(0c26ch)		;771d   ; visible
	ld (0c23ch),a		;7720
	jp L_789A		;7723
L_7726:
	ld a,(0dab9h)		;7726   ; en la habitacion 2, al estado 5 ya
	cp 002h		;7729   ; habitacion 2
	jp z,L_7763		;772b
	ld a,(0e1dbh)		;772e   ; E1DB: 18 pasos
	inc a			;7731
	ld (0e1dbh),a		;7732
	cp 012h		;7735   ; 18 pasos
	jp nc,L_7763		;7737
	and 003h		;773a
	jr z,L_7745		;773c
	cp 001h		;773e
	jr z,L_774A		;7740
	jp L_789A		;7742
L_7745:
	ld bc,00101h		;7745   ; alterna dos dibujos (cuadros 1 y 0 del juego 1)...
	jr L_774D		;7748
L_774A:
	ld bc,00100h		;774a
L_774D:
	ld a,005h		;774d
	ld de,04011h		;774f
	call 04abah		;7752   ; a la VRAM
	ld hl,0c26ch		;7755   ; ...y sube 1
	ld a,004h		;7758
	ld bc,00001h		;775a
	call 04c77h		;775d   ; sube 1
	jp L_789A		;7760
L_7763:
	ld a,022h		;7763   ; los sprites en su sitio (patron 48h)
	ld bc,(0c26ch)		;7765
	ld de,(0c274h)		;7769
	ld h,048h		;776d
	ld ix,0c274h		;776f
	call 04d36h		;7773   ; sus sprites
	call 0418eh		;7776   ; hacia donde, al azar (E1D6 bit 7)
	and 001h		;7779
	rrc a		;777b
	ld (0e1d6h),a		;777d   ; E1D6
	ld bc,(0c27ch)		;7780   ; C270 a 16 de C27C, a un lado u otro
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
	ld (0c270h),bc		;7791   ; C270
	ld a,0d8h		;7795   ; C26C fuera
	ld (0c26ch),a		;7797   ; C26C fuera
	xor a			;779a
	ld (0e1dbh),a		;779b
	ld (0e1dah),a		;779e
	ld a,005h		;77a1   ; al estado 5
	ld (0da8eh),a		;77a3   ; estado 5
	jp L_7843		;77a6
L_77A9:
	ld a,(0e1dbh)		;77a9   ; cada 2 pasos...
	inc a			;77ac
	ld (0e1dbh),a		;77ad
	cp 002h		;77b0   ; cada 2
	jp z,L_77BE		;77b2
	ld a,(0e3e4h)		;77b5   ; E3E4: lo que le toca (choque)
	or a			;77b8
	jr nz,L_77C5		;77b9
	jp L_789A		;77bb
L_77BE:
	xor a			;77be
	ld (0e1dbh),a		;77bf
	ld a,(0e3e4h)		;77c2   ; el choque
L_77C5:
	call 0447dh		;77c5   ; segun el choque (tabla de detras)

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
	call 098d2h		;77d4   ; p02:98D2
	jr L_77E5		;77d7
L_77D9:
	ld a,010h		;77d9   ; el sonido 10h
	call 045beh		;77db   ; sonido 10h
L_77DE:
	ld a,(0e19fh)		;77de   ; E19F: no le pasa nada
	or a			;77e1
	jp nz,L_789A		;77e2   ; E19F: quieto
L_77E5:
	ld a,(0c27ch)		;77e5   ; C270 = C27C
	ld (0c270h),a		;77e8
	ld a,(0e1d6h)		;77eb   ; lo de delante en el mapa
	add a,083h		;77ee
	ld ix,0c270h		;77f0
	call 04623h		;77f4   ; mapa
	or a			;77f7
	jr z,L_77FF		;77f8
L_77FA:
	call da_la_vuelta		;77fa   ; algo: p01:78AC
	jr L_7843		;77fd
L_77FF:
	call 0418eh		;77ff   ; una vez de cada 16, se da la vuelta
	cp 00fh		;7802   ; 1 de 16
	jr z,L_77FA		;7804
	call 0418eh		;7806   ; otra de cada 16, un dibujo quieto
	and 00fh		;7809
	or a			;780b
	jr nz,L_782D		;780c
	call 04498h		;780e   ; sin interrupcion del VDP
	ld a,(0c274h)		;7811   ; C270 con la Y de C274
	ld (0c270h),a		;7814
	ld a,(0e1d6h)		;7817   ; el dibujo 85h + direccion del juego 1
	add a,085h		;781a
	ld c,a			;781c
	ld b,001h		;781d
	ld a,005h		;781f
	ld de,04412h		;7821
	call 04abah		;7824   ; a la VRAM
	call 04490h		;7827   ; vuelve la interrupcion
	jp L_789A		;782a
L_782D:
	ld a,(0e1d6h)		;782d   ; anda 4 hacia donde mira
	add a,004h		;7830   ; anda 4
	ld b,a			;7832
	ld c,000h		;7833
	ld a,005h		;7835
	ld hl,0c270h		;7837
	call 04c77h		;783a   ; mueve
	or a			;783d
	jr z,L_7843		;783e
	call da_la_vuelta		;7840   ; en el borde, se da la vuelta
L_7843:
	ld a,(0e1dah)		;7843   ; E1DA: el paso de andar (0-3)
	inc a			;7846
	and 003h		;7847   ; 0-3
	ld (0e1dah),a		;7849
	ld b,000h		;784c
	ld c,a			;784e
	ld hl,078cah		;784f   ; su dibujo de la tabla 78CA (+ direccion)
	add hl,bc			;7852
	ld b,001h		;7853
	ld c,(hl)			;7855   ; el dibujo
	ld a,(0e1d6h)		;7856
	add a,c			;7859
	add a,080h		;785a
	ld c,a			;785c
	ld a,005h		;785d
	ld de,04412h		;785f
	call 04abah		;7862   ; a la VRAM
	jp L_789A		;7865
tipo_1_herido:
	call sonido_10		;7868   ; el sonido 10h y 3 golpes mas en E1DC
	add a,003h		;786b
	jr L_7874		;786d
tipo_1_herido_4:
	call sonido_10		;786f   ; 4 golpes mas
	add a,004h		;7872
L_7874:
	ld (0e1dch),a		;7874   ; E1DC = golpes
	ld a,(0e1abh)		;7877   ; retrocede 4 hacia donde mira Lupin
	add a,084h		;787a   ; retrocede
	ld b,a			;787c
	ld c,000h		;787d
	ld a,005h		;787f
	ld hl,0c270h		;7881
	call 04c77h		;7884   ; mueve
	or a			;7887
	jr nz,L_7895		;7888
	ld a,(0e1dch)		;788a   ; 12 golpes: al estado 6 (muerto)
	cp 00ch		;788d   ; 12
	jr c,L_789A		;788f
L_7891:
	ld a,006h		;7891   ; estado 6
	jr L_7897		;7893
L_7895:
	ld a,007h		;7895   ; en el borde: al estado 7
L_7897:
	ld (0da8eh),a		;7897   ; estado 7
L_789A:
	di			;789a   ; la tarea al cuadro siguiente
	ld hl,07661h		;789b
	call 04a98h		;789e   ; a la cola
	ei			;78a1
	ret			;78a2
sonido_10:
	ld a,010h		;78a3
	call 045beh		;78a5
	ld a,(0e1dch)		;78a8
	ret			;78ab
da_la_vuelta:
	ld a,(0e1d6h)		;78ac   ; E1D6 cambia de lado (bit 7)
	add a,080h		;78af   ; da la vuelta
	ld (0e1d6h),a		;78b1
	bit 7,a		;78b4   ; C271 a 16 de C27D por el otro lado
	jr nz,L_78C1		;78b6
	ld a,(0c27dh)		;78b8
	add a,010h		;78bb   ; +16
	ld (0c271h),a		;78bd
	ret			;78c0
L_78C1:
	ld a,(0c27dh)		;78c1
	sub 010h		;78c4   ; -16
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



; ----------------------------------------------------------------------
; El objeto de tipo 2 (p00:522D): estado DA90 (1 esperando, 2 andando). Anda por el suelo con
; p01:79B2 (ficha en E1DF); con 4 golpes muere: suelta algo y 200 puntos. Esperando, cada 25
; cuadros sale por uno de sus dos sitios (E1E7/E1E9) si Lupin esta lejos.
; ----------------------------------------------------------------------
tarea_tipo_2:
	ld a,(0da90h)		;78ce
	cp 001h		;78d1
	jp z,L_7932		;78d3   ; esperando: p01:7932
	ld ix,0c26ch		;78d6   ; sus sprites
	ld iy,0e1dfh		;78da   ; su ficha
	ld de,04011h		;78de   ; juego 2, desde el patron 40h
	ld a,(0e3e4h)		;78e1   ; E1E6 = el choque de su casilla (3)
	ld (0e1e6h),a		;78e4   ; E1E6 = el choque
	ld a,006h		;78e7
	ld bc,00204h		;78e9   ; de 4 en 4, cuadros de 2
	call 04498h		;78ec   ; sin interrupcion del VDP
	call anda_enemigo		;78ef   ; anda
	call cabeza_tipo_2		;78f2   ; su cabeza (p01:7993)
	call 04490h		;78f5   ; vuelve
	ld a,(0e1e5h)		;78f8   ; E1E5: EEh se ha ido por un borde
	cp 0eeh		;78fb   ; se fue
	jr z,L_790F		;78fd
	cp 004h		;78ff   ; menos de 4 golpes: sigue
	jr c,L_7929		;7901
	ld ix,0c274h		;7903   ; suelta algo al azar...
	call 05ba1h		;7907   ; objeto al azar
	ld a,003h		;790a   ; ...y 200 puntos
	call 058a2h		;790c   ; 200 puntos
L_790F:
	xor a			;790f   ; casilla libre, todo a 0, a esperar
	ld (0c2b3h),a		;7910
	ld (0e3e4h),a		;7913
	ld (0e1e5h),a		;7916
	ld (0e1dfh),a		;7919
	ld a,001h		;791c
	ld (0da90h),a		;791e   ; estado 1
	ld hl,0c26ch		;7921   ; fuera sus 5 sprites
	ld b,005h		;7924
	call fuera_sprites		;7926   ; fuera
L_7929:
	di			;7929
	ld hl,tarea_tipo_2		;792a
	call 04a98h		;792d   ; a la cola
	ei			;7930
	ret			;7931
L_7932:
	ld a,(0c2b3h)		;7932   ; esperando: si la casilla 3 la usa otro, nada
	or a			;7935
	jr nz,L_7929		;7936
	ld a,(0e1dfh)		;7938   ; 25 cuadros
	inc a			;793b
	ld (0e1dfh),a		;793c
	cp 019h		;793f   ; 25 cuadros
	jr c,L_7929		;7941
	xor a			;7943
	ld (0e1dfh),a		;7944
	ld hl,0e1e7h		;7947   ; uno de sus dos sitios (p01:7A55)
	ld ix,0e1e1h		;794a
	call sitio_para_salir		;794e   ; un sitio
	or a			;7951
	jr nz,L_7929		;7952
	ld a,(0e1e2h)		;7954   ; mira hacia el otro lado del sitio
	bit 7,a		;7957   ; mirando...
	jr z,L_795E		;7959
	xor a			;795b
	jr L_7960		;795c
L_795E:
	ld a,080h		;795e
L_7960:
	ld (0e1dfh),a		;7960
	ld c,a			;7963
	ld iy,0e1dfh		;7964
	ld ix,0c26ch		;7968   ; sus sprites
	ld b,002h		;796c
	ld de,04011h		;796e
	call 048dbh		;7971   ; dos sprites en el sitio (p00:48DB)
	ld a,050h		;7974   ; C27E = 50h
	ld (0c27eh),a		;7976   ; C27E = 50h
	call cabeza_tipo_2		;7979
	xor a			;797c
	ld (0e1e1h),a		;797d
	ld (0e1e2h),a		;7980
	ld (0e1e4h),a		;7983
	ld a,002h		;7986   ; al estado 2, casilla viva
	ld (0da90h),a		;7988   ; estado 2
	ld a,001h		;798b
	ld (0c2b3h),a		;798d   ; casilla viva
	jp L_7929		;7990
cabeza_tipo_2:
	ld a,(0c26ch)		;7993   ; C27C 13 lineas por encima de C26C
	sub 00dh		;7996   ; Y - 0Dh
	ld (0c27ch),a		;7998
	ld a,(0c26dh)		;799b
	ld (0c27dh),a		;799e
	ld a,(0e1dfh)		;79a1   ; su dibujo (3 + direccion) del juego 2, desde el patron 50h
	add a,003h		;79a4
	ld c,a			;79a6
	ld b,002h		;79a7
	ld de,05015h		;79a9
	ld a,004h		;79ac
	call 04abah		;79ae   ; a la VRAM
	ret			;79b1

; ----------------------------------------------------------------------
; Lo comun de los que andan por el suelo (IY la ficha: +0 direccion, +4 paso, +5 cuenta, +6 golpes
; o EEh si se fue, +7 el choque): segun el choque (tabla de detras) suma golpes; cada 2 cuadros
; avanza A (E1ED) hacia donde mira y se da la vuelta en las paredes; su dibujo del paso (E4B0).
; ----------------------------------------------------------------------
anda_enemigo:
	ld (0e1ebh),bc		;79b2   ; E1EB = cuantos sprites y de 4 en 4..., E1ED = cuanto anda
	ld (0e1edh),a		;79b6
	ld a,(iy+007h)		;79b9   ; el choque (iy+7) por la tabla de detras
	call 0447dh		;79bc   ; por el choque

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
	call 098d2h		;79cb   ; tocado por el arma especial: p02:98D2
L_79CE:
	ld a,(0e19fh)		;79ce   ; con E19F, quieto
	or a			;79d1
	ret nz			;79d2
	ld a,(iy+005h)		;79d3   ; cada 2 cuadros
	inc a			;79d6
	ld (iy+005h),a		;79d7   ; la cuenta
	cp 002h		;79da
	jp nz,L_7A54		;79dc
	xor a			;79df
	ld (iy+005h),a		;79e0
	ld a,(iy+000h)		;79e3   ; lo de delante en el mapa
	inc a			;79e6
	push ix		;79e7
	call 04623h		;79e9   ; mapa
	pop ix		;79ec
	cp 002h		;79ee   ; pared: se da la vuelta
	jr nz,L_79FB		;79f0
	ld a,(iy+000h)		;79f2
	add a,080h		;79f5   ; da la vuelta
	ld (iy+000h),a		;79f7
	ret			;79fa
L_79FB:
	ld b,(iy+000h)		;79fb   ; avanza hacia donde mira
	ld a,(0e1edh)		;79fe
	add a,b			;7a01
	add a,080h		;7a02   ; hacia donde mira
	ld b,a			;7a04
	ld c,000h		;7a05
	ld a,(0e1ebh)		;7a07
	push ix		;7a0a
	pop hl			;7a0c
	call 04c77h		;7a0d   ; mueve
	or a			;7a10   ; se sale: (iy+6) = EEh
	jr z,L_7A19		;7a11
	ld a,0eeh		;7a13   ; se fue
	ld (iy+006h),a		;7a15
	ret			;7a18
L_7A19:
	ld a,(iy+004h)		;7a19   ; el paso siguiente (0-3)...
	inc a			;7a1c
	and 003h		;7a1d
	ld (iy+004h),a		;7a1f   ; el paso
	ld b,000h		;7a22
	ld c,a			;7a24
	ld hl,0e4b0h		;7a25   ; ...su dibujo de E4B0 (+ direccion)
	add hl,bc			;7a28
	ld a,(0e1ech)		;7a29
	ld b,a			;7a2c
	ld a,(hl)			;7a2d
	ld c,(iy+000h)		;7a2e
	add a,c			;7a31
	ld c,a			;7a32
	ld a,(0e1ebh)		;7a33
	call 04abah		;7a36   ; a la VRAM
	ret			;7a39
L_7A3A:
	ld a,(iy+006h)		;7a3a   ; herido con el arma: 2 golpes
	add a,002h		;7a3d
	jr L_7A51		;7a3f
L_7A41:
	ld a,(iy+006h)		;7a41   ; con la otra: 1
	add a,001h		;7a44
	jr L_7A51		;7a46
L_7A48:
	ld a,(iy+006h)		;7a48   ; con la mejor: 4
	add a,004h		;7a4b
	jr L_7A51		;7a4d
L_7A4F:
	ld a,00ah		;7a4f   ; la bomba: 10 (muere)
L_7A51:
	ld (iy+006h),a		;7a51   ; los golpes
L_7A54:
	ret			;7a54
sitio_para_salir:
	call 0418eh		;7a55   ; uno de los dos sitios de HL al azar
	and 001h		;7a58   ; 0 o 1
	add a,a			;7a5a
	ld e,a			;7a5b
	ld d,000h		;7a5c
	add hl,de			;7a5e
	ld e,(hl)			;7a5f   ; el sitio
	inc hl			;7a60
	ld d,(hl)			;7a61
	bit 7,d		;7a62   ; si sale a la derecha, Lupin tiene que estar a la izquierda de 30h...
	jr nz,L_7A6E		;7a64
	ld a,(0c22dh)		;7a66
	cp 030h		;7a69   ; Lupin...
	ret c			;7a6b
	jr L_7A74		;7a6c
L_7A6E:
	ld a,(0c22dh)		;7a6e   ; ...y si a la izquierda, a la derecha de C0h
	cp 0c0h		;7a71
	ret nc			;7a73
L_7A74:
	ld (ix+000h),e		;7a74   ; IX = el sitio; A = 0: vale
	ld (ix+001h),d		;7a77   ; IX = el sitio
	xor a			;7a7a
	ret			;7a7b
fuera_sprites:
	ld de,00004h		;7a7c   ; B sprites de HL fuera (Y = D8h)
	ld a,0d8h		;7a7f
L_7A81:
	ld (hl),a			;7a81   ; Y = D8h
	add hl,de			;7a82
	djnz L_7A81		;7a83
	ret			;7a85

; ----------------------------------------------------------------------
; El objeto de tipo 3 (p00:524A): estado DA92 (1 esperando, 2 andando). Anda como el de tipo 2
; (p01:79B2, ficha E1EF, casilla 1, juego 3 desde el patron 20h), se vuelve hacia Lupin a veces
; (p01:7B65) y no se cae de los bordes del suelo. Con 4 golpes, objeto al azar y 200 puntos.
; ----------------------------------------------------------------------
tarea_tipo_3:
	ld a,(0da92h)		;7a86
	cp 001h		;7a89
	jp z,L_7AF5		;7a8b   ; esperando: p01:7AF5
	ld ix,0c24ch		;7a8e   ; sus sprites
	ld iy,0e1efh		;7a92   ; su ficha
	ld de,02009h		;7a96
	ld a,(0e3e2h)		;7a99   ; E1F6 = el choque de la casilla 1
	ld (0e1f6h),a		;7a9c
	ld bc,00303h		;7a9f   ; 3 sprites de 3 en 3... anda 4
	ld a,004h		;7aa2
	call anda_hacia_lupin		;7aa4   ; anda
	ld a,(0e1efh)		;7aa7   ; lo de delante y abajo...
	add a,001h		;7aaa
	ld ix,0c254h		;7aac
	call 04623h		;7ab0   ; mapa
	or a			;7ab3   ; ...nada: se da la vuelta (no se cae)
	jr nz,L_7ABE		;7ab4
	ld a,(0e1efh)		;7ab6
	add a,080h		;7ab9   ; da la vuelta
	ld (0e1efh),a		;7abb
L_7ABE:
	ld a,(0e1f5h)		;7abe   ; E1F5: EEh se fue
	cp 0eeh		;7ac1   ; se fue
	jr z,L_7AD5		;7ac3
	cp 004h		;7ac5   ; menos de 4 golpes: sigue
	jr c,L_7AEC		;7ac7
	ld ix,0c254h		;7ac9   ; objeto al azar y 200 puntos
	call 05ba1h		;7acd   ; objeto al azar
	ld a,003h		;7ad0
	call 058a2h		;7ad2   ; 200 puntos
L_7AD5:
	xor a			;7ad5   ; casilla libre, a esperar
	ld (0c2b1h),a		;7ad6   ; casilla 1 libre
	ld (0e3e2h),a		;7ad9
	ld (0e1f5h),a		;7adc
	ld a,001h		;7adf
	ld (0da92h),a		;7ae1   ; estado 1
	ld hl,0c24ch		;7ae4   ; fuera sus 4 sprites
	ld b,004h		;7ae7
	call fuera_sprites		;7ae9   ; fuera
L_7AEC:
	di			;7aec
	ld hl,tarea_tipo_3		;7aed
	call 04a98h		;7af0   ; a la cola
	ei			;7af3
	ret			;7af4
L_7AF5:
	ld a,(0c2b1h)		;7af5   ; esperando: casilla 1 ocupada
	or a			;7af8
	jr nz,L_7AEC		;7af9
	ld a,(0e1efh)		;7afb   ; 10 cuadros
	inc a			;7afe
	ld (0e1efh),a		;7aff
	cp 00ah		;7b02   ; 10 cuadros
	jr c,L_7AEC		;7b04
	xor a			;7b06
	ld (0e1efh),a		;7b07
	ld hl,0e1f7h		;7b0a   ; uno de sus dos sitios (E1F7/E1F9)
	ld ix,0e1f1h		;7b0d
	call sitio_para_salir		;7b11   ; un sitio
	or a			;7b14
	jr nz,L_7AEC		;7b15
	ld a,(0e1f2h)		;7b17   ; mirando hacia el centro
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
	ld a,(0e1f1h)		;7b2e   ; dos filas de sprites en el sitio (21h)...
	ld c,a			;7b31
	add a,010h		;7b32
	ld e,a			;7b34
	ld a,(0e1f2h)		;7b35
	ld b,a			;7b38
	ld d,a			;7b39
	ld h,020h		;7b3a
	ld a,021h		;7b3c
	ld ix,0c24ch		;7b3e
	call 04d36h		;7b42   ; sus sprites
	ld a,003h		;7b45   ; ...con el dibujo del juego 3
	pop bc			;7b47
	ld de,02009h		;7b48
	call 04abah		;7b4b   ; a la VRAM
	xor a			;7b4e
	ld (0e1f1h),a		;7b4f
	ld (0e1f2h),a		;7b52
	ld (0e1f4h),a		;7b55
	ld a,002h		;7b58   ; al estado 2, casilla viva
	ld (0da92h),a		;7b5a   ; estado 2
	ld a,001h		;7b5d
	ld (0c2b1h),a		;7b5f   ; casilla viva
	jp L_7AEC		;7b62
anda_hacia_lupin:
	call anda_enemigo		;7b65   ; anda (p01:79B2)
	ld hl,0e1efh		;7b68
L_7B6B:
	ld a,(0c24dh)		;7b6b   ; en los bordes de la pantalla se da la vuelta
	cp 00ch		;7b6e   ; X < 0Ch
	jr c,L_7B94		;7b70
	bit 7,a		;7b72
	jr z,L_7B7C		;7b74
	and 07fh		;7b76
	cp 060h		;7b78   ; X >= E0h
	jr nc,L_7B91		;7b7a
L_7B7C:
	call 0418eh		;7b7c   ; una vez de cada 16...
	and 00fh		;7b7f   ; 1 de 16
	or a			;7b81
	ret nz			;7b82
	ld a,(0c22dh)		;7b83   ; ...mira hacia donde este Lupin (columnas de 16)
	and 0f0h		;7b86
	ld b,a			;7b88
	ld a,(0c24dh)		;7b89
	and 0f0h		;7b8c   ; la columna de Lupin
	cp b			;7b8e
	jr c,L_7B94		;7b8f
L_7B91:
	xor a			;7b91
	jr L_7B96		;7b92
L_7B94:
	ld a,080h		;7b94   ; a la izquierda
L_7B96:
	ld (hl),a			;7b96   ; su direccion
	ret			;7b97

; ----------------------------------------------------------------------
; El objeto de tipo 4 (p00:5267): estado DA94 (1 esperando, 2/3 en marcha). Espera 150 cuadros, sale
; por uno de sus sitios mirando a Lupin (juego 4, patrones 60h) y anda por el suelo y las paredes
; (p02:88C2). Con 5 golpes (E227) muere: objeto al azar y 200 puntos.
; ----------------------------------------------------------------------
tarea_tipo_4:
	ld a,(0da94h)		;7b98
	or a			;7b9b
	ret z			;7b9c   ; sin tarea: nada
	ld a,(0da94h)		;7b9d
	cp 001h		;7ba0   ; esperando
	jp z,L_7C6A		;7ba2   ; esperando: p01:7C6A
	ld a,(0e3e2h)		;7ba5   ; el choque de la casilla 1 (p01:7D21)
	call choque_tipo_4		;7ba8   ; el choque
	ld a,(0e227h)		;7bab   ; 5 golpes: muere
	cp 005h		;7bae
	jp z,tipo_4_muere		;7bb0   ; muerto
	ld a,(0e19fh)		;7bb3   ; E19F: quieto
	or a			;7bb6
	jp nz,L_7C5D		;7bb7
	ld a,(0c24dh)		;7bba   ; en X 80h y no a la altura de Lupin...
	cp 080h		;7bbd   ; en X 80h
	jr nz,L_7BF7		;7bbf
	ld a,(0c22ch)		;7bc1
	and 0fch		;7bc4   ; a la altura de Lupin
	ld b,a			;7bc6
	ld a,(0c24ch)		;7bc7
	and 0fch		;7bca
	cp b			;7bcc
	jr z,L_7BF7		;7bcd
	ld a,(0e228h)		;7bcf   ; ...se para 20 cuadros moviendo los brazos (dos dibujos)
	cp 014h		;7bd2   ; 20 cuadros
	jr z,L_7BF3		;7bd4
	inc a			;7bd6
	ld (0e228h),a		;7bd7
	and 002h		;7bda
	srl a		;7bdc
	ld b,a			;7bde
	ld a,(0e226h)		;7bdf
	rrc a		;7be2   ; la direccion
	or b			;7be4
	ld c,a			;7be5
	ld a,005h		;7be6
	ld b,004h		;7be8
	ld de,06009h		;7bea
	call 04abah		;7bed   ; a la VRAM
	jp L_7C5D		;7bf0
L_7BF3:
	xor a			;7bf3
	ld (0e228h),a		;7bf4   ; E228 = 0
L_7BF7:
	ld a,(0e226h)		;7bf7   ; hacia un lado o al otro
	or a			;7bfa
	jr nz,L_7C2F		;7bfb
	jr L_7C0E		;7bfd
L_7BFF:
	ld bc,00402h		;7bff
	ld de,06009h		;7c02
	ld a,005h		;7c05
	call 04abah		;7c07   ; a la VRAM
	xor a			;7c0a
	ld (0e226h),a		;7c0b   ; E226 = 0
L_7C0E:
	ld a,001h		;7c0e   ; lo de abajo delante (p02:88C2)
	ld ix,0c24ch		;7c10
	call 088c2h		;7c14   ; mapa
	cp 002h		;7c17   ; suelo: sigue
	jr z,L_7C1F		;7c19
	ld b,084h		;7c1b   ; sin suelo: anda 4 hacia...
	jr L_7C3E		;7c1d   ; anda
L_7C1F:
	ld bc,00482h		;7c1f   ; ...o da la vuelta
	ld de,06009h		;7c22
	ld a,005h		;7c25
	call 04abah		;7c27   ; a la VRAM
	ld a,001h		;7c2a
	ld (0e226h),a		;7c2c   ; E226 = 1
L_7C2F:
	ld a,083h		;7c2f   ; lo de delante
	ld ix,0c24ch		;7c31
	call 088c2h		;7c35   ; mapa
	cp 002h		;7c38
	jr z,L_7BFF		;7c3a   ; suelo
	ld b,004h		;7c3c
L_7C3E:
	ld a,005h		;7c3e   ; anda
	ld c,000h		;7c40
	ld hl,0c24ch		;7c42
	call 04c77h		;7c45   ; mueve
	or a			;7c48
	jp nz,L_7CFE		;7c49   ; se sale: desaparece
	ld de,06009h		;7c4c   ; su dibujo de la tabla 7C66 segun la X (p01:7D4D)
	ld hl,07c66h		;7c4f   ; la tabla de dibujos
	ld b,004h		;7c52
	ld a,(0e226h)		;7c54
	ld c,a			;7c57
	ld a,005h		;7c58
	call dibujo_por_x		;7c5a   ; el dibujo por la X
L_7C5D:
	di			;7c5d
	ld hl,tarea_tipo_4		;7c5e
	call 04a98h		;7c61   ; a la cola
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
	ld a,(0c2b1h)		;7c6a   ; esperando: casilla 1 libre...
	or a			;7c6d
	jr nz,$-17		;7c6e
	ld a,(0e227h)		;7c70   ; ...150 cuadros
	inc a			;7c73
	ld (0e227h),a		;7c74
	cp 096h		;7c77   ; 150
	jr nz,$-28		;7c79
	xor a			;7c7b
	ld (0e227h),a		;7c7c
	ld hl,0e222h		;7c7f   ; uno de sus sitios
	ld ix,0e220h		;7c82
	call sitio_para_salir		;7c86   ; un sitio
	or a			;7c89
	jr nz,$-45		;7c8a
	ld a,001h		;7c8c   ; casilla viva
	ld (0c2b1h),a		;7c8e   ; casilla viva
	ld a,(0e221h)		;7c91   ; mirando hacia el centro
	bit 7,a		;7c94   ; de que lado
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
	ld (0da94h),a		;7cab   ; estado 2 o 3
	ld a,005h		;7cae
	ld b,004h		;7cb0
	ld de,06009h		;7cb2
	call 04abah		;7cb5   ; a la VRAM
	ld a,(0c22dh)		;7cb8   ; y hacia Lupin
	ld b,a			;7cbb
	ld a,(0e221h)		;7cbc
	cp b			;7cbf   ; Lupin a un lado...
	jr nc,L_7CC8		;7cc0
	ld a,001h		;7cc2
	ld c,080h		;7cc4
	jr L_7CCB		;7cc6
L_7CC8:
	xor a			;7cc8
	ld c,000h		;7cc9
L_7CCB:
	ld (0e226h),a		;7ccb   ; E226
	ld a,(0e221h)		;7cce
	ld b,a			;7cd1
	ld d,a			;7cd2
	ld a,(0e220h)		;7cd3
	ld c,a			;7cd6
	add a,010h		;7cd7
	ld e,a			;7cd9
	ld a,032h		;7cda   ; sus sprites (32h) en el sitio
	ld ix,0c24ch		;7cdc
	ld h,060h		;7ce0
	call 04d36h		;7ce2   ; sus sprites
	ld a,002h		;7ce5   ; al estado 2
	ld (0da94h),a		;7ce7   ; estado 2
	ld a,001h		;7cea
	ld (0c2b1h),a		;7cec
	jp L_7C5D		;7cef
tipo_4_muere:
	ld ix,0c258h		;7cf2   ; objeto al azar y 200 puntos
	call 05ba1h		;7cf6   ; objeto al azar
	ld a,003h		;7cf9
	call 058a2h		;7cfb   ; 200 puntos
L_7CFE:
	xor a			;7cfe   ; todo a 0 y fuera sus 5 sprites
	ld (0e3e2h),a		;7cff
	ld (0c2b1h),a		;7d02   ; casilla libre
	ld (0e227h),a		;7d05
	ld a,0d8h		;7d08
	ld (0c24ch),a		;7d0a   ; fuera
	ld (0c250h),a		;7d0d
	ld (0c254h),a		;7d10
	ld (0c258h),a		;7d13
	ld (0c25ch),a		;7d16
	ld a,001h		;7d19   ; a esperar
	ld (0da94h),a		;7d1b   ; estado 1
	jp L_7C5D		;7d1e
choque_tipo_4:
	call 0447dh		;7d21   ; segun el choque (tabla de detras)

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
	call 098d2h		;7d30   ; el arma especial
L_7D33:
	ret			;7d33
tipo_4_herido:
	ld a,(0e227h)		;7d34   ; un golpe mas en E227...
	inc a			;7d37
	ld (0e227h),a		;7d38
L_7D3B:
	ld a,005h		;7d3b   ; ...(con algunos, 5 de golpe: muerto)
	ld (0e227h),a		;7d3d   ; E227 = 5: muerto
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


dibujo_por_x_C28D:
	push af			;7d47
	ld a,(0c28dh)		;7d48   ; el paso (X>>2 & 3) de C28D...
	jr L_7D51		;7d4b
dibujo_por_x:
	push af			;7d4d
	ld a,(0c24dh)		;7d4e   ; ...o de C24D
L_7D51:
	srl a		;7d51   ; X/4...
	srl a		;7d53
	and 003h		;7d55   ; ...& 3
	push de			;7d57
	ld e,a			;7d58
	ld d,000h		;7d59
	add hl,de			;7d5b
	pop de			;7d5c
	ld a,(hl)			;7d5d   ; el dibujo de la tabla HL...
	rrc c		;7d5e   ; ...con la direccion (bit 0 de C al bit 7)
	or c			;7d60
	ld c,a			;7d61
	pop af			;7d62
	call 04abah		;7d63   ; a la VRAM
	ret			;7d66

; ----------------------------------------------------------------------
; El objeto de tipo 5 (p00:5284): estado DA96. De vez en cuando (1 de 32 cuadros, casilla 6 libre)
; sale en E238 un bicho de dos sprites (juego 5, patrones D0h) que vuela en zigzag (tabla EC48 con
; algo de azar) hacia donde estaba Lupin; en la fase 3 abre antes un hueco en la pared (borra 2x3
; losetas y las vuelve a poner con la 34h). Un golpe lo mata: objeto al azar y 100 puntos.
; ----------------------------------------------------------------------
tarea_tipo_5:
	ld a,(0e19fh)		;7d67   ; E19F: quieto
	or a			;7d6a
	jp nz,L_7E8D		;7d6b
	ld a,(0da96h)		;7d6e   ; por el estado (tabla de detras)
	call 0447dh		;7d71   ; por el estado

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
	call 0418eh		;7d7c   ; 1 de cada 32...
	and 01fh		;7d7f
	cp 00fh		;7d81
	jp nz,L_7ECD		;7d83   ; no toca
	ld a,(0c2b6h)		;7d86   ; ...con la casilla 6 libre
	or a			;7d89
	jp nz,L_7ECD		;7d8a   ; casilla ocupada
	ld a,(0dab1h)		;7d8d   ; en la fase 3, el hueco en la pared:
	cp 003h		;7d90
	jp nz,L_7DC6		;7d92   ; no es la fase 3
	ld a,(0e238h)		;7d95   ; la posicion E238 en la VRAM
	ld b,a			;7d98
	ld de,00080h		;7d99
	ld hl,00000h		;7d9c
L_7D9F:
	add hl,de			;7d9f   ; fila * 80h
	djnz L_7D9F		;7da0
	ld a,(0e239h)		;7da2
	srl a		;7da5   ; X/2
	ld e,a			;7da7
	ld d,000h		;7da8
	add hl,de			;7daa
	ld (0e23dh),hl		;7dab   ; E23D = donde
	push hl			;7dae
	ld a,008h		;7daf   ; con las losetas de la fase 3 (banco 8)
	call 045dah		;7db1   ; el banco 8
	call 04fcdh		;7db4   ; sus losetas
	pop hl			;7db7
	call borra_dos		;7db8   ; seis losetas 0 (2x3)
	call tapa_dos_abajo		;7dbb   ; la fila de abajo
	call tapa_dos_abajo		;7dbe
	ld a,020h		;7dc1   ; el sonido 20h
	call 045beh		;7dc3   ; sonido 20h
L_7DC6:
	ld a,(0e238h)		;7dc6   ; dos sprites en E238 (patrones D0h)
	ld c,a			;7dc9
	ld a,(0e239h)		;7dca
	ld b,a			;7dcd
	ld a,002h		;7dce
	push bc			;7dd0
	pop de			;7dd1
	ld h,0d0h		;7dd2
	ld ix,0c294h		;7dd4
	call 04d36h		;7dd8   ; sus sprites
	ld a,002h		;7ddb   ; el dibujo 0 del juego 5
	ld bc,00500h		;7ddd
	ld de,0d01bh		;7de0
	call 04abah		;7de3   ; a la VRAM
	ld a,(0c22dh)		;7de6   ; hacia donde esta Lupin
	ld b,a			;7de9
	ld a,(0c295h)		;7dea
	cp b			;7ded   ; Lupin a un lado...
	jr nc,L_7DF3		;7dee
	xor a			;7df0
	jr L_7DF5		;7df1
L_7DF3:
	ld a,080h		;7df3
L_7DF5:
	ld (0e23bh),a		;7df5   ; E23B = la direccion
	xor a			;7df8
	ld (0e23ch),a		;7df9
	ld (0e23ah),a		;7dfc
	ld a,001h		;7dff   ; casilla 6 viva, al estado 2
	ld (0c2b6h),a		;7e01   ; casilla 6 viva
	ld a,002h		;7e04
	ld (0da96h),a		;7e06   ; estado 2
	jp L_7ECD		;7e09
L_7E0C:
	ld a,(0dab1h)		;7e0c   ; estado 2: en la fase 3, cada pocos cuadros...
	cp 003h		;7e0f
	jp nz,L_7E35		;7e11   ; no es la fase 3
	ld a,(0e23fh)		;7e14
	inc a			;7e17
	and 005h		;7e18   ; cada pocos cuadros
	ld (0e23fh),a		;7e1a
	or a			;7e1d
	jp nz,L_7ECD		;7e1e
	ld a,008h		;7e21   ; ...el hueco se tapa con la loseta 34h
	call 045dah		;7e23   ; el banco 8
	call 04fcdh		;7e26
	ld hl,(0e23dh)		;7e29
	call pon_34		;7e2c   ; la loseta 34h
	call pon_34_abajo		;7e2f
	call pon_34_abajo		;7e32
L_7E35:
	ld a,003h		;7e35   ; al estado 3
	ld (0da96h),a		;7e37   ; estado 3
	jp L_7ECD		;7e3a
L_7E3D:
	ld a,(0e23fh)		;7e3d   ; estado 3: cada 2 cuadros...
	inc a			;7e40
	ld (0e23fh),a		;7e41
	cp 002h		;7e44   ; cada 2
	jp nz,L_7E8D		;7e46
	xor a			;7e49
	ld (0e23fh),a		;7e4a
	ld a,(0e23ah)		;7e4d   ; ...aletea (dos dibujos)
	inc a			;7e50
	and 001h		;7e51
	ld (0e23ah),a		;7e53   ; E23A: aleteo
	ld c,a			;7e56
	ld b,005h		;7e57
	ld de,0d01bh		;7e59
	ld a,002h		;7e5c
	call 04abah		;7e5e   ; a la VRAM
	ld hl,0ec48h		;7e61   ; el paso del zigzag (EC48: X, Y)...
	ld a,(0e23ch)		;7e64
	inc a			;7e67
	and 00fh		;7e68
	ld (0e23ch),a		;7e6a   ; E23C: el paso del zigzag
	add a,a			;7e6d
	ld e,a			;7e6e
	ld d,000h		;7e6f
	add hl,de			;7e71
	ld b,(hl)			;7e72   ; X
	ld a,(0e23bh)		;7e73   ; ...hacia su lado
	add a,b			;7e76
	ld b,a			;7e77
	inc hl			;7e78
	ld c,(hl)			;7e79   ; Y
	call 0418eh		;7e7a   ; Y con un poco de azar
	and 007h		;7e7d   ; con azar
	add a,c			;7e7f
	ld c,a			;7e80
	ld a,002h		;7e81
	ld hl,0c294h		;7e83
	call 04c77h		;7e86   ; mueve los dos sprites
	or a			;7e89
	jp nz,L_7EB0		;7e8a   ; se sale: desaparece
L_7E8D:
	ld a,(0e3e7h)		;7e8d   ; el choque de la casilla 6 (tabla de detras)
	call 0447dh		;7e90   ; por el choque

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
	call 098d2h		;7e9f   ; el arma especial
	jr L_7ECD		;7ea2
L_7EA4:
	ld ix,0c294h		;7ea4   ; muerto: objeto al azar y 100 puntos
	call 05ba1h		;7ea8   ; objeto al azar
	ld a,002h		;7eab
	call 058a2h		;7ead   ; 100 puntos
L_7EB0:
	xor a			;7eb0   ; todo a 0, fuera, a esperar
	ld (0c2b6h),a		;7eb1   ; casilla libre
	ld (0e3e7h),a		;7eb4
	ld (0e23ch),a		;7eb7
	ld (0e23ah),a		;7eba
	ld (0e23fh),a		;7ebd
	ld a,0d8h		;7ec0
	ld (0c294h),a		;7ec2   ; fuera
	ld (0c298h),a		;7ec5
	ld a,001h		;7ec8
	ld (0da96h),a		;7eca   ; estado 1
L_7ECD:
	di			;7ecd
	ld hl,07d67h		;7ece
	call 04a98h		;7ed1   ; a la cola
	ei			;7ed4
L_7ED5:
	ret			;7ed5
tapa_dos_abajo:
	ld de,003f8h		;7ed6   ; la fila de abajo (+3F8h)...
	add hl,de			;7ed9
borra_dos:
	xor a			;7eda   ; ...dos losetas 0
	call 04559h		;7edb   ; loseta 0
	xor a			;7ede
	call 04559h		;7edf
	ret			;7ee2
pon_34_abajo:
	ld de,003f8h		;7ee3
	add hl,de			;7ee6
pon_34:
	ld a,034h		;7ee7   ; dos losetas 34h
	call 04559h		;7ee9   ; loseta 34h
	ld a,034h		;7eec
	call 04559h		;7eee
	ret			;7ef1

; ----------------------------------------------------------------------
; El objeto de tipo 29 (p00:5296): como el bicho del tipo 5 pero con E1CD, en la casilla 8 (C2A4,
; patrones D8h, juego 5 cuadro 0) y aleteando cada cuadro. Un golpe: objeto al azar y 100 puntos.
; ----------------------------------------------------------------------
tarea_tipo_29:
	ld a,(0e19fh)		;7ef2
	or a			;7ef5
	jp nz,L_7FB6		;7ef6
	ld a,(0daa1h)		;7ef9   ; por el estado DAA1
	call 0447dh		;7efc   ; por el estado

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
	ld a,(0e1cdh)		;7f05   ; solo con E1CD...
	or a			;7f08
	jp z,L_7FF7		;7f09   ; sin E1CD
	call 0418eh		;7f0c   ; ...1 de cada 32...
	and 01fh		;7f0f
	cp 011h		;7f11   ; 1 de 32
	jp nz,L_7FF7		;7f13
	ld a,(0c2b8h)		;7f16   ; ...con la casilla 8 libre
	or a			;7f19
	jp nz,L_7FF7		;7f1a   ; casilla 8 ocupada
	ld a,(0e240h)		;7f1d   ; dos sprites en E240
	ld c,a			;7f20
	ld a,(0e241h)		;7f21
	ld b,a			;7f24
	ld a,002h		;7f25
	push bc			;7f27
	pop de			;7f28
	ld h,0d8h		;7f29
	ld ix,0c2a4h		;7f2b
	call 04d36h		;7f2f   ; sus sprites
	ld a,002h		;7f32
	ld bc,00500h		;7f34
	ld de,0d81fh		;7f37
	call 04abah		;7f3a   ; a la VRAM
	ld a,(0c22dh)		;7f3d   ; hacia donde esta Lupin
	ld b,a			;7f40
	ld a,(0c2a5h)		;7f41
	cp b			;7f44   ; Lupin a un lado...
	jr nc,L_7F4A		;7f45
	xor a			;7f47
	jr L_7F4C		;7f48
L_7F4A:
	ld a,080h		;7f4a
L_7F4C:
	ld (0e243h),a		;7f4c   ; E243 = la direccion
	xor a			;7f4f
	ld (0e244h),a		;7f50
	ld (0e242h),a		;7f53
	ld a,001h		;7f56   ; casilla viva, estado 2
	ld (0c2b8h),a		;7f58   ; casilla viva
	ld a,002h		;7f5b
	ld (0daa1h),a		;7f5d   ; estado 2
	jp L_7FF7		;7f60
L_7F63:
	ld a,(0e247h)		;7f63   ; estado 2: cada cuadro
	inc a			;7f66
	ld (0e247h),a		;7f67
	cp 001h		;7f6a   ; cada cuadro
	jp nz,L_7FB6		;7f6c
	xor a			;7f6f
	ld (0e247h),a		;7f70
	ld a,(0e242h)		;7f73   ; aletea
	inc a			;7f76
	and 001h		;7f77
	ld (0e242h),a		;7f79   ; E242: aleteo
	ld c,a			;7f7c
	ld b,005h		;7f7d
	ld de,0d81fh		;7f7f
	ld a,002h		;7f82
	call 04abah		;7f84   ; a la VRAM
	ld hl,0ec48h		;7f87   ; el zigzag de EC48
	ld a,(0e244h)		;7f8a
	inc a			;7f8d
	and 00fh		;7f8e
	ld (0e244h),a		;7f90   ; E244: el paso del zigzag
	add a,a			;7f93
	ld e,a			;7f94
	ld d,000h		;7f95
	add hl,de			;7f97
	ld b,(hl)			;7f98   ; X
	ld a,(0e243h)		;7f99
	add a,b			;7f9c
	ld b,a			;7f9d
	inc hl			;7f9e
	ld c,(hl)			;7f9f   ; Y
	call 0418eh		;7fa0
	and 007h		;7fa3   ; con azar
	add a,c			;7fa5
	ld c,a			;7fa6
	ld a,002h		;7fa7
	ld hl,0c2a4h		;7fa9
	call 04c77h		;7fac   ; mueve
	or a			;7faf
	jp z,L_7FB6		;7fb0   ; se sale: desaparece
	jp L_7FDA		;7fb3
L_7FB6:
	ld a,(0e3e9h)		;7fb6   ; el choque de la casilla 8
	call 0447dh		;7fb9   ; por el choque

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
	call 098d2h		;7fc8   ; el arma especial
	jp L_7FF7		;7fcb
L_7FCE:
	ld ix,0c2a4h		;7fce   ; muerto: objeto al azar y 100 puntos
	call 05ba1h		;7fd2   ; objeto al azar
	ld a,002h		;7fd5
	call 058a2h		;7fd7   ; 100 puntos
L_7FDA:
	xor a			;7fda   ; todo a 0 y a esperar
	ld (0c2b8h),a		;7fdb   ; casilla libre
	ld (0e3e9h),a		;7fde
	ld (0e244h),a		;7fe1
	ld (0e242h),a		;7fe4
	ld (0e247h),a		;7fe7
	ld a,0d8h		;7fea
	ld (0c2a4h),a		;7fec   ; fuera
	ld (0c2a8h),a		;7fef
	ld a,001h		;7ff2
	ld (0daa1h),a		;7ff4   ; estado 1
L_7FF7:
	di			;7ff7
	ld hl,07ef2h		;7ff8
	call 04a98h		;7ffb   ; a la cola
	ei			;7ffe
L_7FFF:
	ret			;7fff
