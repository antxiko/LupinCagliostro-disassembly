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



; ----------------------------------------------------------------------
; La interrupcion de cada cuadro (INIT la engancha en H.TIMI). C183 manda: 0 no hace nada, 1 todo
; (musica, reloj, teclas y sprites) y 2 solo la musica. Mientras trabaja deja C183 a 0, asi que
; si llega otra interrupcion a medias no entra dos veces.
; ----------------------------------------------------------------------
interrupcion:
	di			;4010   ; sin interrupciones mientras trabaja
	ld a,(0c183h)		;4011   ; C183: que hace la interrupcion (0 nada, 1 todo, 2 solo musica)
	or a			;4014
	jr z,L_4043		;4015   ; con 0, nada
	ld (0c184h),a		;4017   ; se guarda en C184 para reponerlo al final
	xor a			;401a
	ld (0c183h),a		;401b   ; C183 = 0 mientras trabaja: que no entre otra encima
	call pon_banco_15		;401e   ; el banco 15 (la musica) en 0xA000
	call 09c13h		;4021   ; un paso del motor de musica
	call repone_banco		;4024   ; repone el banco que hubiera en 0xA000 (la copia de E1A4)
	ld a,(0c184h)		;4027   ; C183 como estaba
	ld (0c183h),a		;402a
	cp 002h		;402d   ; con 2, solo la musica
	jr z,L_4043		;402f
	xor a			;4031
	ld (0c183h),a		;4032   ; C183 = 0 durante el reloj, las teclas y los sprites
	call reloj		;4035   ; el reloj: cuadros y segundos (C192/C193)
	call lee_mandos		;4038   ; lee el mando o el teclado a C198/C199
	call copia_sprites		;403b   ; los sprites: si C50D, copia su tabla a la VRAM (p00:4DB3)
	ld a,001h		;403e   ; C183 = 1 otra vez
	ld (0c183h),a		;4040
L_4043:
	call azar		;4043   ; mezcla el registro R en C191 (numeros al azar)
	ei			;4046   ; vuelve (la BIOS repone los registros)
	ret			;4047

; ----------------------------------------------------------------------
; INIT (la cabecera apunta aqui). Pone la paleta a negro, engancha la interrupcion en H.TIMI,
; pone la RAM de la pagina 2, los bancos 1 y 2 del mapper, limpia la RAM del juego, copia la tabla
; de RAM del banco 13 (E480), pone el VDP del banco 15, la musica y se queda en el bucle principal.
; ----------------------------------------------------------------------
init:
	ld sp,0c140h		;4048   ; la pila bajo C140
	ld b,010h		;404b   ; los 16 colores de la paleta...
	xor a			;404d
	ld de,00000h		;404e   ; ...a negro (D = color, A y E = 0)
L_4051:
	call pon_color		;4051   ; SETPLT del color D (A y E a 0: negro)
	inc d			;4054   ; el color siguiente
	djnz L_4051		;4055
	xor a			;4057
	ld (0c183h),a		;4058   ; C183 = 0: la interrupcion aun no hace nada
	ld (0f3dbh),a		;405b   ; F3DB (CLIKSW) = 0: sin clic de teclas
	ld a,0c3h		;405e   ; `jp 4010h` en H.TIMI (FD9F)
	ld (0fd9fh),a		;4060   ; (el `jp` y...)
	ld hl,interrupcion		;4063   ; ...la direccion de la interrupcion
	ld (0fda0h),hl		;4066
	ld a,005h		;4069   ; FCAF (SCRMOD) = 5
	ld (0fcafh),a		;406b
	call apaga_pantalla		;406e   ; apaga la pantalla
	call 00138h		;4071   ; BIOS RSLREG - Reads the primary slot register | RSLREG: los slots de las paginas
	rrca			;4074   ; el slot de la pagina 1 (la del cartucho)...
	rrca			;4075   ; bits 2-3: el slot primario de la pagina 1
	and 003h		;4076
	ld c,a			;4078   ; C = slot primario
	ld b,000h		;4079
	ld hl,0fcc1h		;407b   ; ...y si esta expandido (EXPTBL, FCC1+slot)
	add hl,bc			;407e   ; HL = FCC1 + slot: EXPTBL
	ld c,a			;407f
	ld a,(hl)			;4080   ; bit 7: el slot esta expandido
	and 080h		;4081
	or c			;4083   ; C = slot | expandido
	ld c,a			;4084
	inc hl			;4085   ; el subslot de la pagina 2 en SLTTBL (FCC5+slot)...
	inc hl			;4086   ; +4: SLTTBL (FCC5 + slot), los subslots
	inc hl			;4087
	inc hl			;4088
	ld a,(hl)			;4089
	and 00ch		;408a   ; bits 2-3: el subslot de la pagina 1
	or c			;408c   ; A = slot completo (F000SSPP)
	ld hl,08000h		;408d   ; ...para ENASLT con HL = 8000h: la pagina 2 del mismo slot que el cartucho, sus bancos
	call 00024h		;4090   ; BIOS ENASLT - Switches to specified slot and page definitively
	ei			;4093   ; ya se puede interrumpir
	ld a,001h		;4094   ; el banco 1 en 0x6000 (registro 6800-6FFF del ASCII8)
	ld (0687fh),a		;4096
	ld a,002h		;4099   ; el banco 2 en 0x8000 (registro 7000-77FF); no se cambian nunca mas
	ld (0707fh),a		;409b
	ld hl,0c180h		;409e   ; limpia C180-EFFF (2E80h bytes)
	ld bc,02e80h		;40a1
	call limpia		;40a4   ; a 0 (p00:45B5)
	call copia_tablas_ram		;40a7   ; la tabla de RAM: banco 13 B700-BFFF a E480
	call pon_vdp		;40aa   ; los registros del VDP y las direcciones de VRAM del banco 15
	call 09b71h		;40ad   ; silencia la musica
	call pon_banco_15		;40b0   ; el banco 15 en 0xA000...
	ld hl,0b000h		;40b3   ; ...y su directorio de musica (B000) a F200
	call 09b68h		;40b6   ; F200-F207 = las 4 palabras de B000 (p02:9B68)
	call sin_sprites		;40b9   ; los 32 sprites fuera
	ld a,001h		;40bc   ; la interrupcion ya trabaja
	ld (0c183h),a		;40be
	ei			;40c1
	ld hl,00000h		;40c2   ; E16B = 0 y E169 = 2
	ld (0e16bh),hl		;40c5   ; E16B = 0 (record bajo)
	ld l,002h		;40c8
	ld (0e169h),hl		;40ca   ; E169 = 2 (record alto: 20000 puntos)

; ----------------------------------------------------------------------
; Empieza una partida (y vuelve aqui tras GAME OVER, p00:41CE y p00:420F): limpia las variables,
; dos vidas, la fase 0 (DAB1, el titulo) y entra en el bucle principal.
; ----------------------------------------------------------------------
partida_nueva:
	ld hl,0e1a9h		;40cd   ; limpia E1A9-E1D6
	ld bc,0002eh		;40d0
	call limpia		;40d3
	ld a,002h		;40d6   ; E171 = 2: las vidas (p00:41DA las descuenta)
	ld (0e171h),a		;40d8   ; E171 = 2 vidas
	ld (0e167h),a		;40db   ; E167 = 2: la primera vida extra a las 2 decenas de mil
	ld a,001h		;40de   ; E1C3 = E1C7 = 1
	ld (0e1c3h),a		;40e0
	ld (0e1c7h),a		;40e3   ; E1C7 = 1
	call limpia_E289		;40e6   ; limpia las marcas de las habitaciones (E289)
	ld hl,0e39ah		;40e9   ; limpia E39A-E3C9
	ld bc,00030h		;40ec
	call limpia		;40ef
	ld hl,00000h		;40f2   ; la puntuacion E163-E166 y E16D a 0
	ld (0e163h),hl		;40f5   ; E163 = 0 (decenas de mil)
	ld (0e165h),hl		;40f8   ; E165 = 0 (puntos)
	ld (0e16dh),hl		;40fb   ; E16D = 0 (el contador de la loseta 30h del marcador)
	ld hl,00006h		;40fe   ; E16F = 6
	ld (0e16fh),hl		;4101   ; E16F = 6 (el de la loseta 2Eh)
	call pon_E18F		;4104   ; E18F/E18C: donde van las barras LIFE y CUP
	xor a			;4107   ; a 0: DAB1 (fase: 0 es el titulo), DEDB (opcion del menu), E1A6 y E1A7 (los trucos de las contrasenas)
	ld (0e3d6h),a		;4108   ; E3D6 = 0 (sin destello de objeto)
	ld (0e168h),a		;410b
	ld (0e18bh),a		;410e   ; E18B = 0: la barra CUP vacia
	ld (0e18eh),a		;4111   ; E18E = 0: la barra LIFE vacia
	ld (0dab1h),a		;4114
	ld (0dedbh),a		;4117
	ld (0e1a6h),a		;411a
	ld (0e1a7h),a		;411d
	ld (0e22dh),a		;4120   ; E22D = 0
	call limpia_estado		;4123   ; las marcas de muerte, GAME OVER y demas a 0

; ----------------------------------------------------------------------
; El bucle principal: limpia la cola de tareas y, segun DAB1 (la fase) y DEDB (la opcion del menu),
; va al titulo, a la pantalla de contrasena o a la fase; en la fase corre las tareas encoladas.
; ----------------------------------------------------------------------
bucle_principal:
	call vacia_cola		;4126   ; vacia la cola de tareas (todas a `ret`)
	ld a,(0dab1h)		;4129   ; DAB1: la fase (0 = todavia en el titulo)
	or a			;412c
	jr nz,L_413F		;412d
	ld a,(0dedbh)		;412f   ; DEDB: 0 GAME START, 1 PASS WORD START
	or a			;4132
	jr nz,L_413A		;4133   ; DEDB = 1: la pantalla de contrasena
	call titulo_y_menu		;4135   ; DEDB = 0: el titulo y el menu (p00:41A1)
	jr bucle_principal		;4138
L_413A:
	call pantalla_contrasena		;413a
	jr bucle_principal		;413d
L_413F:
	ld a,(0daafh)		;413f   ; DAAF: se acabaron las vidas
	or a			;4142
	jp nz,game_over		;4143   ; GAME OVER y partida nueva
	ld a,(0daaeh)		;4146   ; DAAE: Lupin ha muerto
	or a			;4149
	jr z,L_4151		;414a
	call muerte		;414c   ; resta una vida y repite la habitacion (p00:41D1)
	jr bucle_principal		;414f
L_4151:
	call 09b71h		;4151   ; calla la musica
	ld a,(0dab1h)		;4154   ; la fase (1-7; la 8 es el final)...
	dec a			;4157
	call salta_por_tabla		;4158   ; ...por la tabla de detras: cada fase carga sus sprites y su musica y corre (p00:436F)

; ----------------------------------------------------------------------
; DATOS tabla_415B: Tabla en linea de 8 saltos (call de p00:4158): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x415b..0x416b  (16 bytes)
DATA_tabla_415B:
	defb 06bh,041h,070h,041h,075h,041h,07ah,041h,07fh,041h,084h,041h,089h,041h,008h,042h	; 415b  kApAuAzA.A.A.A.B

; ======================================================================
; CODIGO 0x416b..0x44e4  (889 bytes)
; ======================================================================


fase_1:
	call L_42AF		;416b
	jr $-72		;416e
fase_2:
	call L_42CF		;4170
	jr $-77		;4173
fase_3:
	call L_42DB		;4175
	jr $-82		;4178
fase_4:
	call L_42EC		;417a
	jr $-87		;417d
fase_5:
	call L_430E		;417f
	jr $-92		;4182
fase_6:
	call L_4333		;4184
	jr $-97		;4187
fase_7:
	call L_4358		;4189
	jr $-102		;418c
azar:
	push bc			;418e   ; C191 += R: el numero al azar se remueve cada cuadro y en cada consulta
	ld a,(0c191h)		;418f
	ld b,a			;4192   ; B = el azar de antes
	ld a,r		;4193   ; R: el contador de refresco del Z80
	add a,b			;4195
	ld (0c191h),a		;4196   ; C191 = azar + R
	pop bc			;4199
	ret			;419a
siguiente_tarea:
	di			;419b   ; sin interrupciones mientras se toca la cola
	call saca_tarea		;419c   ; saca la siguiente tarea de la cola (p00:4A6E)...
	ei			;419f   ; (la tarea corre con ellas)
	jp (hl)			;41a0   ; ...y salta a ella
titulo_y_menu:
	xor a			;41a1   ; C50D = 0: la interrupcion no copia sprites
	ld (0c50dh),a		;41a2
	call titulo		;41a5   ; el titulo (logo, Clarisse) hasta que se pulsa espacio
	call menu		;41a8   ; el menu: GAME START o PASS WORD START
	xor a			;41ab   ; los 43h patrones del juego 0 (Lupin) a C50E
	ld b,043h		;41ac   ; 43h patrones...
	ld hl,0c50eh		;41ae   ; ...a C50E (el buffer de Lupin)
	call carga_patrones		;41b1
	ld a,001h		;41b4   ; A = 1: C50D = 1 (p00:41C7)
	jr L_41C7		;41b6
pantalla_contrasena:
	xor a			;41b8
	ld (0c50dh),a		;41b9
	ld (0c183h),a		;41bc
	call 06349h		;41bf   ; la pantalla de contrasena con la interrupcion parada (C183 = 0)
	ld a,001h		;41c2   ; C183 = 1: la interrupcion vuelve a trabajar
	ld (0c183h),a		;41c4
L_41C7:
	ld (0c50dh),a		;41c7   ; C50D: A = 1 vuelve a copiar sprites
	ret			;41ca
game_over:
	call 06161h		;41cb   ; la pantalla de GAME OVER (p01:6161) y vuelta a empezar
	jp partida_nueva		;41ce

; ----------------------------------------------------------------------
; Lupin ha muerto (DAAE): resta una vida, salvo con el truco de la contrasena SQRAIQOMGO (E1A7);
; sin vidas marca DAAF (GAME OVER). Si quedan, repinta la habitacion y sigue.
; ----------------------------------------------------------------------
muerte:
	call 06101h		;41d1   ; lo que se ve al morir (p01:6101)
	ld a,(0e1a7h)		;41d4   ; E1A7: el truco de las vidas sin fin
	or a			;41d7
	jr nz,L_41E4		;41d8
	ld a,(0e171h)		;41da   ; E171: las vidas
	or a			;41dd
	jr z,L_4202		;41de   ; sin vidas, GAME OVER
	dec a			;41e0
	ld (0e171h),a		;41e1   ; una vida menos
L_41E4:
	call apaga_pantalla		;41e4   ; apaga la pantalla
	call pinta_vidas		;41e7   ; la cifra de vidas
	ld hl,080d9h		;41ea   ; E18F: el principio de la barra LIFE
	ld (0e18fh),hl		;41ed
	xor a			;41f0   ; E18E = 0 puntos...
	ld (0e18eh),a		;41f1
	call barra_life_llena		;41f4   ; ...y la barra LIFE llena otra vez (30 puntos)
	ld a,(0e1a1h)		;41f7   ; E1A1 = 3 conserva el estado de los objetos de la habitacion (entra por p00:4419)
	cp 003h		;41fa
	jp nz,limpia_estado		;41fc   ; entra en la habitacion como al empezarla
	jp L_4419		;41ff   ; o conservando E1A1 (= 3)
L_4202:
	ld a,001h		;4202   ; DAAF = 1: el bucle principal hara el GAME OVER
	ld (0daafh),a		;4204
	ret			;4207
final_del_juego:
	xor a			;4208
	ld (0c50dh),a		;4209   ; C50D = 0
	call 061c5h		;420c   ; la fase 8: el final (p01:61C5) y partida nueva
	jp partida_nueva		;420f

; ----------------------------------------------------------------------
; La pausa (F1, p00:4382): para el reloj (DE4C), guarda la tabla de sprites y 512 bytes de la
; VRAM, pinta el cartel con sprites, calla el PSG y espera a que se pulse F1 otra vez; luego repone
; todo y deja sonar la musica.
; ----------------------------------------------------------------------
pausa:
	ld a,001h		;4212   ; DE4C = 1: el reloj de la interrupcion se para (p00:45F6)
	ld (0de4ch),a		;4214
	call con_interrupcion_vdp		;4217
	ld hl,0c264h		;421a   ; guarda la tabla de sprites C264-C2DF en DE4D
	ld de,0de4dh		;421d   ; DE4D: 7Ch bytes (31 sprites)
	ld bc,0007ch		;4220
	ldir		;4223
	ld hl,(0c18bh)		;4225   ; y 512 bytes de la VRAM de sprites (C18B) en EE00
	ld de,0ee00h		;4228   ; EE00: 512 bytes
	ld bc,00200h		;422b
	call 00059h		;422e   ; BIOS LDIRMV - Block transfers to memory from VRAM | LDIRMV de la VRAM (C18B, los colores de sprites) a RAM
	call sin_interrupcion_vdp		;4231
	ld a,020h		;4234   ; dos filas de sprites del cartel (p00:4D36)
	ld bc,07030h		;4236   ; dos sprites desde (Y 30h, X 70h) con los patrones B0h...
	ld h,0b0h		;4239
	ld ix,0c29ch		;423b
	call coloca_sprites		;423f
	ld a,020h		;4242
	ld bc,08030h		;4244   ; ...y dos desde (Y 30h, X 80h) con B8h
	ld h,0b8h		;4247
	ld ix,0c264h		;4249
	call coloca_sprites		;424d
	ld a,002h		;4250   ; y sus dibujos (dos sprites del juego 16, p00:4ABA)
	ld bc,0100eh		;4252   ; cuadro 0Eh del juego 16, desde el patron B0h
	ld de,0b01dh		;4255
	call pon_dibujos		;4258
	ld a,002h		;425b
	ld bc,0100fh		;425d   ; y el cuadro 0Fh, desde el patron B8h
	ld de,0b80fh		;4260
	call pon_dibujos		;4263
	ld a,00eh		;4266   ; el sonido 0Eh
	call suena		;4268
	xor a			;426b   ; una espera...
L_426C:
	ld b,000h		;426c   ; espera de 256 x 256 vueltas
L_426E:
	djnz L_426E		;426e
	dec a			;4270
	jr nz,L_426C		;4271
	xor a			;4273   ; DE4A = 0 y...
	ld (0de4ah),a		;4274
	call 09d40h		;4277   ; ...calla el PSG (R7 = BFh)
L_427A:
	ld a,(0de4ah)		;427a   ; hasta otro F1 (p00:49E7 pone DE4A)
	or a			;427d
	jr z,L_427A		;427e
	call con_interrupcion_vdp		;4280   ; sin interrupcion del VDP mientras repone
	ld hl,0de4dh		;4283   ; repone los sprites...
	ld de,0c264h		;4286
	ld bc,0007ch		;4289
	ldir		;428c
	ld hl,0ee00h		;428e   ; ...y la VRAM
	ld de,(0c18bh)		;4291   ; LDIRVM a (C18B): los colores de sprites
	ld bc,00200h		;4295
	call 0005ch		;4298   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call sin_interrupcion_vdp		;429b
	ld a,0dch		;429e   ; espera
L_42A0:
	ld b,0ffh		;42a0
L_42A2:
	djnz L_42A2		;42a2
	dec a			;42a4
	jr nz,L_42A0		;42a5
	xor a			;42a7   ; el reloj sigue
	ld (0de4ch),a		;42a8
	call 09d4dh		;42ab   ; y el PSG (R7 = B8h)
	ret			;42ae

; ----------------------------------------------------------------------
; Las siete fases: cada una pone los sprites de Lupin (p00:43DC), carga a RAM los patrones de los
; juegos de sus enemigos (p00:4BFB: juego, cuantos, donde) y entra en p00:436F con su musica.
; ----------------------------------------------------------------------
L_42AF:
	ld bc,080a4h		;42af   ; fase 1: Lupin en X 80h, Y A4h
	ld de,080b4h		;42b2
	call pon_lupin		;42b5
	call carga_juego_1		;42b8   ; juego 1 a CDA6
	ld a,004h		;42bb   ; juego 4, 17 patrones, a D5F2
	ld b,011h		;42bd
	ld hl,0d5f2h		;42bf
	call carga_patrones		;42c2
	ld a,001h		;42c5   ; E1C3 = 1
	ld (0e1c3h),a		;42c7
	ld a,003h		;42ca   ; la musica 3
	jp corre_fase		;42cc
L_42CF:
	ld bc,0109ch		;42cf   ; fase 2: Lupin en X 10h, Y 9Ch
	ld de,010ach		;42d2
	call pon_lupin		;42d5
	jp L_431A		;42d8
L_42DB:
	ld bc,01054h		;42db   ; fase 3: Lupin en X 10h, Y 54h
	ld de,01064h		;42de
	call pon_lupin		;42e1
	call carga_juego_8		;42e4   ; juego 8 a CDA6
	ld a,002h		;42e7   ; la musica 2
	jp corre_fase		;42e9
L_42EC:
	ld bc,0182ch		;42ec   ; fase 4: Lupin en X 18h, Y 2Ch
	ld de,0183ch		;42ef
	call pon_lupin		;42f2
	ld a,006h		;42f5   ; juego 6, 17 patrones, a CDA6
	ld b,011h		;42f7
	ld hl,0cda6h		;42f9
	call carga_patrones		;42fc
	ld a,007h		;42ff   ; juego 7, 6 patrones, a D1A6
	ld b,006h		;4301
	ld hl,0d1a6h		;4303
	call carga_patrones		;4306
	ld a,002h		;4309
	jp corre_fase		;430b
L_430E:
	ld bc,010a4h		;430e   ; fase 5: Lupin en X 10h, Y A4h
	ld de,010b4h		;4311
	call pon_lupin		;4314
	call carga_juego_1		;4317   ; juego 1 a CDA6
L_431A:
	ld a,002h		;431a   ; juego 2, 11 patrones, a D1A6
	ld b,00bh		;431c
	ld hl,0d1a6h		;431e
	call carga_patrones		;4321
	ld a,003h		;4324   ; juego 3, 5 patrones, a D5F2
	ld b,005h		;4326
	ld hl,0d5f2h		;4328
	call carga_patrones		;432b
	ld a,003h		;432e
	jp corre_fase		;4330
L_4333:
	ld bc,00844h		;4333   ; fase 6: Lupin en X 08h, Y 44h
	ld de,00854h		;4336
	call pon_lupin		;4339
	call carga_juego_8		;433c   ; juego 8 a CDA6
	ld a,009h		;433f   ; juego 9, 8 patrones, a D1A6
	ld b,008h		;4341
	ld hl,0d1a6h		;4343
	call carga_patrones		;4346
	ld a,00bh		;4349   ; juego 11, 8 patrones, a D5F2
	ld b,008h		;434b
	ld hl,0d5f2h		;434d
	call carga_patrones		;4350
	ld a,003h		;4353
	jp corre_fase		;4355
L_4358:
	ld bc,040a4h		;4358   ; fase 7: Lupin en X 40h, Y A4h
	ld de,040b4h		;435b
	call pon_lupin		;435e
	ld a,00bh		;4361   ; juego 11, 30 patrones, a D1A6
	ld b,01eh		;4363
	ld hl,0d1a6h		;4365
	call carga_patrones		;4368
	call carga_juego_8		;436b   ; juego 8 a CDA6
	xor a			;436e   ; la musica 0

; ----------------------------------------------------------------------
; Suena la musica A, prepara la fase y corre las tareas cuadro a cuadro: sprites, F1 (pausa), DAB0
; (fase acabada: a la siguiente) y DAAE (muerte: vuelve al bucle principal).
; ----------------------------------------------------------------------
corre_fase:
	call suena		;436f   ; la musica de la fase
	call prepara_fase		;4372   ; prepara la fase (p00:43E8)
L_4375:
	call siguiente_tarea		;4375   ; una tarea de la cola
	call copia_sprites		;4378   ; los sprites
	call 09946h		;437b   ; p02:9946
	ld a,(0de4ah)		;437e   ; DE4A: F1
	or a			;4381
	call nz,pausa		;4382   ; la pausa
	ld a,(0dab0h)		;4385   ; DAB0: la fase acabada
	or a			;4388
	jr nz,L_4392		;4389   ; fase acabada
	ld a,(0daaeh)		;438b   ; DAAE: muerte, vuelta al bucle principal
	or a			;438e
	jr z,L_4375		;438f   ; ni una cosa ni otra: siguiente tarea
	ret			;4391   ; muerte: al bucle principal
L_4392:
	ld a,(0dab1h)		;4392   ; al acabar una fase (no la 7): p01:65EE
	cp 007h		;4395
	call nz,065eeh		;4397   ; lo de acabar la fase (p01:65EE), salvo en la 7
	ld hl,0e39ah		;439a   ; limpia E39A-E3C9
	ld bc,00030h		;439d
	call limpia		;43a0   ; E39A-E3C9 a 0: los objetos cogidos de la fase
	ld a,(0dab1h)		;43a3
	cp 007h		;43a6   ; al acabar la 7, la paleta de la fase 7 (p01:671D)
	call z,0671dh		;43a8   ; en la 7, su paleta (p01:671D)
	ld a,(0dab1h)		;43ab   ; la fase siguiente
	inc a			;43ae
	ld (0dab1h),a		;43af   ; DAB1 = fase + 1
	xor a			;43b2
	ld (0e1a1h),a		;43b3   ; E1A1 = 0
	ld (0e1cdh),a		;43b6   ; E1CD = 0
	call limpia_estado		;43b9   ; las marcas a 0 (y sigue en p00:43BC)
limpia_E289:
	ld hl,0e289h		;43bc   ; limpia E289-E387
	ld bc,000ffh		;43bf   ; 255 bytes: 8 por habitacion
	call limpia		;43c2
	ret			;43c5
carga_juego_8:
	ld a,008h		;43c6   ; juego 8, 13 patrones, a CDA6
	ld b,00dh		;43c8   ; 13 patrones...
	ld hl,0cda6h		;43ca   ; ...a CDA6
	call carga_patrones		;43cd
	ret			;43d0
carga_juego_1:
	ld a,001h		;43d1   ; juego 1, 21 patrones, a CDA6
	ld b,015h		;43d3   ; 21 patrones...
	ld hl,0cda6h		;43d5   ; ...a CDA6
	call carga_patrones		;43d8
	ret			;43db
pon_lupin:
	ld a,022h		;43dc   ; los sprites de Lupin (22h) en C22C con las posiciones de BC/DE (p00:4D36)
	ld h,000h		;43de   ; patrones desde 0
	ld ix,0c22ch		;43e0   ; la tabla de sprites de Lupin
	call coloca_sprites		;43e4
	ret			;43e7
prepara_fase:
	ld a,080h		;43e8   ; E1AB = 80h
	ld (0e1abh),a		;43ea   ; E1AB = 80h
	xor a			;43ed   ; a 0: E3D6, las teclas (C198/C199), E1CB y DAB0
	ld (0e3d6h),a		;43ee
	ld (0c199h),a		;43f1   ; sin direccion...
	ld (0c198h),a		;43f4   ; ...ni botones guardados
	ld (0e1cbh),a		;43f7   ; sin parpadeo
	ld (0dab0h),a		;43fa   ; DAB0 = 0: la fase sin acabar
	ld hl,0c192h		;43fd   ; el reloj C192-C197 a 0
	ld bc,00006h		;4400
	call limpia		;4403   ; C192-C197 a 0
	call entra_en_habitacion		;4406   ; p00:4E1E: la habitacion de salida
	ld a,004h		;4409   ; cuatro sprites del juego 0 (Lupin), cuadro 0...
	ld bc,00000h		;440b   ; el cuadro 0 del juego 0 (Lupin)...
	ld de,00001h		;440e   ; ...un sprite, al patron 0: el primer dibujo de Lupin
	call pon_dibujos		;4411
	ret			;4414
limpia_estado:
	xor a			;4415   ; E1A1 = 0 (p00:4419 lo deja como este)
	ld (0e1a1h),a		;4416
L_4419:
	xor a			;4419   ; a 0 las marcas de la partida: muerte, GAME OVER, E1A0, E1CB/E1CC (parpadeo) y demas
	ld (0daaeh),a		;441a   ; DAAE = 0 (sin muerte)
	ld (0daafh),a		;441d   ; DAAF = 0 (sin GAME OVER)
	ld (0e1a0h),a		;4420
	ld (0e1cch),a		;4423   ; E1CC = 0
	ld (0e1cbh),a		;4426   ; E1CB = 0 (sin parpadeo)
	ld (0e1c8h),a		;4429
	ld (0e1b2h),a		;442c
	ld (0e1b4h),a		;442f
	ld (0e1c0h),a		;4432
	ld (0e1c5h),a		;4435
	ld (0e1c9h),a		;4438
	ld (0e1b0h),a		;443b
	ld a,(0e1cah)		;443e   ; E1CA se queda solo si vale 1
	cp 001h		;4441   ; E1CA: si es 1 se queda
	ret z			;4443
	xor a			;4444
	ld (0e1cah),a		;4445   ; si no, a 0
	ret			;4448

; ----------------------------------------------------------------------
; Los registros del VDP del arranque y las direcciones de las tablas de la VRAM, del banco 15.
; ----------------------------------------------------------------------
pon_vdp:
	ld a,00fh		;4449   ; el banco 15 en 0xA000
	call cambia_banco		;444b
	ld hl,(0a014h)		;444e   ; (A014): parejas registro, valor hasta FF
L_4451:
	ld a,(hl)			;4451   ; el registro
	cp 0ffh		;4452   ; FF: fin de la lista
	jr z,L_445F		;4454
	ld c,a			;4456   ; C = registro...
	inc hl			;4457   ; el valor
	ld b,(hl)			;4458   ; ...B = valor
	call 00047h		;4459   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	inc hl			;445c   ; el siguiente
	jr L_4451		;445d
L_445F:
	ld a,00fh		;445f   ; otra vez el banco 15 (WRTVDP no lo cambia, pero por si acaso)
	call cambia_banco		;4461
	ld hl,(0a012h)		;4464   ; (A012): las cinco direcciones de VRAM (pagina, atributos, patrones y colores de sprites...) a C185
	ld de,0c185h		;4467   ; a C185: pagina (C185), atributos (C187), patrones (C189), colores (C18B) de sprites y C18D
	ld bc,0000ah		;446a
	ldir		;446d
	ld a,042h		;446f   ; C180 = 42h: la copia de R1 (pantalla apagada, interrupcion de cuadro)
	ld (0c180h),a		;4471
	ret			;4474
pon_color:
	ld ix,0014dh		;4475   ; SETPLT de la SUB-ROM (014Dh): el color D con A = rojo/azul y E = verde
	call llama_subrom		;4479
	ret			;447c

; ----------------------------------------------------------------------
; Salta por la tabla de palabras que va detras del call: coge la palabra A y la deja como
; direccion de vuelta, asi que el `ret` va ahi. No vuelve detras del call.
; ----------------------------------------------------------------------
salta_por_tabla:
	di			;447d   ; sin interrupciones mientras se toca la pila
	ex (sp),hl			;447e   ; HL = direccion de vuelta (la tabla), y la HL de antes a la pila
	push af			;447f
	push de			;4480
	add a,a			;4481   ; HL += 2*A
	add a,l			;4482   ; (con acarreo a H)
	ld l,a			;4483
	jr nc,L_4487		;4484
	inc h			;4486
L_4487:
	ld e,(hl)			;4487   ; DE = la palabra A de la tabla
	inc hl			;4488   ; D = el byte alto
	ld d,(hl)			;4489
	ex de,hl			;448a   ; HL = destino
	pop de			;448b
	pop af			;448c
	ex (sp),hl			;448d   ; el destino a la pila (como vuelta) y la HL de antes otra vez a HL
	ei			;448e   ; con interrupciones otra vez
	ret			;448f   ; `ret` salta al destino
sin_interrupcion_vdp:
	push af			;4490   ; bit 5 de R1 a 1: vuelve la interrupcion del VDP
	and a			;4491   ; acarreo a 0: IE0 a 1
	call pon_ie0		;4492
	pop af			;4495
	ei			;4496
	ret			;4497
con_interrupcion_vdp:
	di			;4498   ; bit 5 de R1 a 0: el VDP no interrumpe (con `di`)
	push af			;4499
	scf			;449a   ; acarreo a 1: IE0 a 0
	call pon_ie0		;449b
	pop af			;449e
	ret			;449f
pon_ie0:
	push hl			;44a0
	push bc			;44a1
	ld hl,0c180h		;44a2   ; la copia de R1 en C180: IE0 (bit 5) segun el acarreo
	set 5,(hl)		;44a5   ; IE0 a 1...
	jr nc,L_44AB		;44a7
	res 5,(hl)		;44a9   ; ...o a 0 con acarreo
L_44AB:
	ld b,(hl)			;44ab   ; R1 = la copia
	ld c,001h		;44ac   ; R1
	call 00047h		;44ae   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;44b1
	pop hl			;44b2
	ret			;44b3
borra_pagina_77:
	ld a,077h		;44b4   ; rellena la pagina con 77h (dos puntos del color 7)
	push af			;44b6
	jr L_44C6		;44b7
borra_pagina:
	xor a			;44b9   ; rellena la pagina con 0
	push af			;44ba
	jr L_44C6		;44bb
borra_32k:
	call apaga_pantalla		;44bd   ; apaga la pantalla y rellena 8000h bytes de VRAM desde 8000h con 0
	xor a			;44c0
	ld bc,08000h		;44c1   ; 32 KB
	jr L_44CD		;44c4
L_44C6:
	call apaga_pantalla		;44c6   ; apaga mientras rellena
	pop af			;44c9   ; A = el byte de relleno
	ld bc,07400h		;44ca   ; 7400h bytes (sin tocar las tablas de sprites de detras)
L_44CD:
	ld hl,08000h		;44cd   ; BIGFIL desde 8000h, y vuelve a encender
	call 0016bh		;44d0   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call enciende_pantalla		;44d3   ; y enciende
	ret			;44d6

; ----------------------------------------------------------------------
; Copia a la VRAM C objetos de las tablas de sprites desde HL (RAM): A = 0 patrones (32 bytes,
; en C189 + B*8), 1 colores (16 bytes, en C18B + B*16), 2 atributos (4 bytes, en C187 + B*4).
; ----------------------------------------------------------------------
copia_sprites_vram:
	push af			;44d7
	xor a			;44d8   ; C50D = 0: la interrupcion no copia sprites mientras tanto
	ld (0c50dh),a		;44d9
	pop af			;44dc
	push hl			;44dd
	ld hl,00000h		;44de   ; HL = 0: desde el principio de la tabla
	call salta_por_tabla		;44e1   ; segun A, por la tabla de detras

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
	ld a,b			;44ea   ; B*8: el primer patron (de 8 bytes) a escribir
	or a			;44eb
	jr z,L_44F4		;44ec   ; B = 0: el primero
	ld de,00008h		;44ee   ; de 8 en 8 bytes, B veces
L_44F1:
	add hl,de			;44f1
	djnz L_44F1		;44f2
L_44F4:
	ld de,(0c189h)		;44f4   ; + (C189): la tabla de patrones de sprites
	add hl,de			;44f8
	ld b,020h		;44f9   ; 32 bytes cada uno
	jp copia_vram		;44fb
L_44FE:
	ld a,b			;44fe   ; B*16 sobre (C18B): la tabla de colores de sprites
	or a			;44ff
	jr z,L_4508		;4500
	ld de,00010h		;4502
L_4505:
	add hl,de			;4505
	djnz L_4505		;4506
L_4508:
	ld de,(0c18bh)		;4508   ; la tabla de colores de sprites
	add hl,de			;450c
	ld b,010h		;450d   ; 16 bytes cada uno
	jp copia_vram		;450f
L_4512:
	ld a,b			;4512   ; B*4 sobre (C187): la tabla de atributos
	or a			;4513   ; B = 0: el primero
	jr z,L_451C		;4514
	ld de,00004h		;4516   ; de 4 en 4 bytes, B veces
L_4519:
	add hl,de			;4519
	djnz L_4519		;451a
L_451C:
	ld de,(0c187h)		;451c
	add hl,de			;4520
	ld b,004h		;4521   ; 4 bytes cada uno
copia_vram:
	ld a,c			;4523   ; bytes = C objetos * B bytes...
	ld e,b			;4524   ; E = bytes de cada objeto, B = cuantos
	ld b,a			;4525
	push hl			;4526
	ld hl,00000h		;4527
	ld d,000h		;452a
L_452C:
	add hl,de			;452c   ; HL = cuantos * bytes
	djnz L_452C		;452d
	ld b,h			;452f   ; ...en BC
	ld c,l			;4530
	pop hl			;4531
	pop de			;4532   ; DE = origen (lo que estaba en la pila: HL de la llamada)
	call 00171h		;4533   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT: la direccion de VRAM
	ld l,b			;4536   ; L = vueltas de 256 + 1, H = el resto
	ld h,c			;4537
	inc l			;4538
	ld a,(00007h)		;4539   ; el puerto de datos del VDP (de 0007h)
	ld c,a			;453c
	ld a,l			;453d
	cp 002h		;453e   ; menos de 256 bytes: B = H (el resto)
	jr z,L_4545		;4540
	ld b,h			;4542
	jr L_4547		;4543
L_4545:
	ld b,000h		;4545   ; si no, vueltas de 256
L_4547:
	ld a,(de)			;4547   ; los bytes al VDP
	inc de			;4548
	out (c),a		;4549   ; un byte al VDP
	djnz L_4547		;454b
	dec l			;454d   ; otra vuelta de 256
	jr z,L_4553		;454e
	ld b,h			;4550
	jr L_4547		;4551
L_4553:
	ld a,001h		;4553   ; C50D = 1: la interrupcion vuelve a copiar sprites
	ld (0c50dh),a		;4555   ; C50D = 1
	ret			;4558

; ----------------------------------------------------------------------
; Pinta la loseta A (8x8, 32 bytes desde (DABC)) en la VRAM de la pagina 1 (8000h + HL),
; 4 bytes por linea y 8 lineas; vuelve con HL en la loseta de la derecha.
; ----------------------------------------------------------------------
pinta_loseta:
	push bc			;4559
	push de			;455a
	push hl			;455b
	ld de,08000h		;455c   ; HL += 8000h: la pagina de pintar
	add hl,de			;455f
	ld c,l			;4560
	ld b,h			;4561
	ld h,000h		;4562   ; DE = (DABC) + A*32
	ld l,a			;4564
	add hl,hl			;4565
	add hl,hl			;4566
	add hl,hl			;4567
	add hl,hl			;4568
	add hl,hl			;4569
	ld de,(0dabch)		;456a   ; la loseta A, de 32 en 32 bytes, desde (DABC)
	add hl,de			;456e
	ld d,h			;456f
	ld e,l			;4570
	ld l,c			;4571   ; HL = el sitio en la VRAM
	ld h,b			;4572
	ld bc,00408h		;4573   ; 8 lineas de 4 bytes
L_4576:
	push bc			;4576
	di			;4577   ; sin interrupciones mientras se escribe en los puertos
	ld a,(00007h)		;4578   ; C = puerto 99h (el de control)
	ld c,a			;457b
	inc c			;457c
	push hl			;457d
	srl h		;457e   ; R14 = los 3 bits altos de la direccion...
	srl h		;4580
	srl h		;4582
	srl h		;4584
	srl h		;4586
	srl h		;4588
	out (c),h		;458a
	ld a,08eh		;458c   ; ...(out a 8Eh: R14)
	out (c),a		;458e
	out (c),l		;4590   ; y la direccion baja, para escribir
	pop hl			;4592
	ld a,h			;4593
	and 03fh		;4594   ; bits 8-13 con el bit 6 (escritura)
	or 040h		;4596
	out (c),a		;4598
	ld a,(00007h)		;459a
	ld c,a			;459d
L_459E:
	ld a,(de)			;459e
	inc de			;459f
	out (c),a		;45a0   ; los 4 bytes de la linea
	djnz L_459E		;45a2
	ei			;45a4
	ld bc,00080h		;45a5   ; una linea mas abajo (80h bytes)
	add hl,bc			;45a8
	pop bc			;45a9
	dec c			;45aa
	jr nz,L_4576		;45ab
	pop hl			;45ad
	ld de,00004h		;45ae   ; HL de la llamada + 4: la loseta siguiente
	add hl,de			;45b1
	pop de			;45b2
	pop bc			;45b3
	ret			;45b4
limpia:
	xor a			;45b5   ; BC bytes a 0 desde HL (el primero a mano y el resto con ldir)
	ld (hl),a			;45b6   ; el primero a 0...
	dec bc			;45b7
	ld d,h			;45b8   ; ...y ldir lo copia en los BC-1 siguientes
	ld e,l			;45b9
	inc de			;45ba
	ldir		;45bb
	ret			;45bd

; ----------------------------------------------------------------------
; Hace sonar la cancion o el efecto A (0-37): pone el banco 15 (el de la musica), la arranca
; en el motor (p02:9B87) y repone el banco de 0xA000.
; ----------------------------------------------------------------------
suena:
	di			;45be   ; sin interrupciones: la musica la toca tambien la interrupcion
	push af			;45bf
	call pon_banco_15		;45c0   ; el banco 15
	pop af			;45c3
	call 09b87h		;45c4   ; la cancion A en el motor
	call repone_banco		;45c7   ; el banco de antes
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


pon_banco_15:
	ld a,00fh		;45cf   ; el banco 15 en 0xA000, sin tocar la copia E1A4
	jr L_45D6		;45d1
repone_banco:
	ld a,(0e1a4h)		;45d3   ; el banco de la copia E1A4
L_45D6:
	ld (0782fh),a		;45d6   ; registro 7800-7FFF del ASCII8: el banco de 0xA000
	ret			;45d9
cambia_banco:
	di			;45da   ; el banco A en 0xA000 y en su copia E1A4
	ld (0e1a4h),a		;45db   ; la copia...
	ld (0782fh),a		;45de   ; ...y el registro
	ei			;45e1
	ret			;45e2
copia_tablas_ram:
	di			;45e3   ; el banco 13...
	ld a,00dh		;45e4
	call cambia_banco		;45e6   ; el banco 13
	ld hl,0b700h		;45e9   ; ...B700-BFFF a E480-ED7F: paletas, fases, sprites, textos, contrasenas (tools/zonas.py)
	ld de,0e480h		;45ec   ; E480-ED7F (900h bytes)
	ld bc,00900h		;45ef
	ldir		;45f2
	ei			;45f4
	ret			;45f5

; ----------------------------------------------------------------------
; El reloj (lo llama la interrupcion): C192 cuenta cuadros de 0 a 59 y, al pasar, los cinco
; contadores de segundos C193-C197 suben a la vez (cada uno de 0 a 59). Cada rutina pone a 0 el
; suyo y lo mira. Parado con DE4C (la pausa).
; ----------------------------------------------------------------------
reloj:
	ld a,(0de4ch)		;45f6   ; DE4C: la pausa para el reloj
	or a			;45f9
	ret nz			;45fa   ; en pausa, nada
	ld a,(0c192h)		;45fb   ; C192: cuadros
	cp 03bh		;45fe   ; menos de 59...
	jp m,L_4609		;4600
	xor a			;4603   ; a los 60 cuadros, 0...
	ld (0c192h),a		;4604   ; C192 = 0
	jr L_460E		;4607
L_4609:
	inc a			;4609   ; si no, un cuadro mas
	ld (0c192h),a		;460a   ; C192 = cuadro + 1
	ret			;460d
L_460E:
	ld hl,0c193h		;460e   ; ...y un segundo mas en cada uno de los cinco contadores C193-C197
	ld b,005h		;4611   ; los cinco contadores
L_4613:
	ld a,(hl)			;4613
	cp 03bh		;4614   ; cada uno vuelve a 0 tras 59
	jp m,L_461D		;4616   ; menos de 59: uno mas
	xor a			;4619
	ld (hl),a			;461a   ; 59: vuelve a 0
	jr L_461F		;461b
L_461D:
	inc a			;461d
	ld (hl),a			;461e
L_461F:
	inc hl			;461f
	djnz L_4613		;4620   ; el siguiente
	ret			;4622

; ----------------------------------------------------------------------
; Lo que hay en el mapa de la habitacion (DB42, 32 losetas por fila) junto al objeto IX (Y en
; +0, X en +1): pasa la posicion a fila y columna y la corre segun A (las dos tablas de detras:
; A 0-3, o A con el bit 7). Vuelve con A = el valor del mapa y el acarreo si es menor que 7.
; ----------------------------------------------------------------------
mira_mapa:
	push de			;4623
	push hl			;4624
	push bc			;4625
	push af			;4626
	ld a,(ix+000h)		;4627   ; la Y...
	cp 025h		;462a   ; ...menos 24h (la fila 0 del mapa empieza en la linea 36), sin bajar de 0
	jr nc,L_4631		;462c   ; por debajo de 25h: fila 0
	xor a			;462e
	jr L_4633		;462f
L_4631:
	sub 024h		;4631   ; A = Y - 24h
L_4633:
	ld b,a			;4633
	ld c,(ix+001h)		;4634   ; la X
	srl b		;4637   ; fila = Y/8 + 1
	srl b		;4639   ; B = Y/8
	srl b		;463b
	inc b			;463d   ; (+1: la fila de debajo)
	srl c		;463e   ; columna = X/8
	srl c		;4640   ; C = X/8
	srl c		;4642
	pop af			;4644
	bit 7,a		;4645   ; A con el bit 7: la otra tabla
	jp nz,L_465C		;4647   ; el bit 7 de A: la segunda tabla
	call salta_por_tabla		;464a   ; segun A (0-3)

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
	dec c			;4655   ; la columna de la izquierda...
	jr $+26		;4656
L_4658:
	dec c			;4658   ; la de la izquierda y la fila de abajo...
L_4659:
	inc b			;4659
	jr $+22		;465a
L_465C:
	and 07fh		;465c
	call salta_por_tabla		;465e   ; con el bit 7, por la segunda tabla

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
	inc b			;4669   ; la fila de abajo y dos columnas a la derecha
L_466A:
	inc c			;466a
	inc c			;466b
	jr L_4670		;466c
L_466E:
	inc b			;466e   ; la fila de abajo y una columna a la derecha
L_466F:
	inc c			;466f
L_4670:
	ld hl,0db42h		;4670   ; HL = DB42 + fila*32...
	ld de,00020h		;4673   ; 32 losetas por fila, B filas
L_4676:
	add hl,de			;4676
	djnz L_4676		;4677
	ld a,c			;4679   ; ...+ columna
	ld e,a			;467a
	add hl,de			;467b   ; + columna
	ld a,(hl)			;467c   ; A = lo que hay en el mapa; acarreo si es < 7
	cp 007h		;467d   ; acarreo si < 7
	pop bc			;467f
	pop hl			;4680
	pop de			;4681
	ret			;4682
llama_subrom:
	push af			;4683   ; EXTROM (015Fh): la rutina IX de la SUB-ROM, guardando los registros
	push bc			;4684
	push de			;4685
	push hl			;4686
	call 0015fh		;4687   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop hl			;468a
	pop de			;468b
	pop bc			;468c
	pop af			;468d
	ret			;468e
apaga_pantalla:
	ld a,(0c180h)		;468f   ; bit 6 de la copia de R1 a 0 y DISSCR
	res 6,a		;4692   ; bit 6 de R1 (BL) a 0
	ld (0c180h),a		;4694
	call 00041h		;4697   ; BIOS DISSCR - Inhibits the screen display
	ret			;469a
enciende_pantalla:
	ld a,(0c180h)		;469b   ; bit 6 de la copia de R1 a 1 y ENASCR
	set 6,a		;469e   ; bit 6 de R1 a 1
	ld (0c180h),a		;46a0
	call 00044h		;46a3   ; BIOS ENASCR - Displays the screen
	ret			;46a6
marcador_nuevo:
	xor a			;46a7   ; E18E = E18B = 0, dos vidas y E16F = 6
	ld (0e18eh),a		;46a8   ; E18E = 0
	ld (0e18bh),a		;46ab   ; E18B = 0
	ld a,002h		;46ae
	ld (0e171h),a		;46b0   ; E171 = 2 vidas
	ld hl,00006h		;46b3
	ld (0e16fh),hl		;46b6   ; E16F = 6
	call pinta_marcador		;46b9   ; el marcador
	call barra_life_llena		;46bc   ; la LIFE llena
	jr L_46CD		;46bf
marcador_repinta:
	call pinta_marcador		;46c1   ; el marcador...
	call barra_life_nueva		;46c4   ; ...con las barras como estaban...
	call barra_cup_nueva		;46c7
	call pinta_puntos		;46ca   ; ...y la puntuacion
L_46CD:
	call pinta_vidas		;46cd   ; las vidas, la fase y los dos contadores
	call pinta_fase		;46d0
	call pinta_E16F		;46d3
	call pinta_E16D		;46d6
	ret			;46d9

; ----------------------------------------------------------------------
; Pinta el marcador (las 32x4 losetas de E8B0: STAGE, LUPIN, LIFE, SCORE, CUP...) arriba de la
; pagina, con las losetas del banco 3, y una fila de losetas 0 debajo.
; ----------------------------------------------------------------------
pinta_marcador:
	call apaga_pantalla		;46da
	call pon_E18F		;46dd   ; donde van las barras
	call losetas_marcador		;46e0   ; con las losetas del banco 3
	ld de,0e8b0h		;46e3   ; la plantilla del marcador (copia del banco 13)
	ld hl,00000h		;46e6   ; desde arriba del todo
	ld bc,02004h		;46e9   ; 32 losetas por fila, 4 filas
L_46EC:
	ld a,(de)			;46ec   ; la loseta de la plantilla
	inc de			;46ed
	call pinta_loseta		;46ee
	djnz L_46EC		;46f1   ; 32 por fila
	push de			;46f3
	ld de,00380h		;46f4   ; siguiente fila: 380h + los 80h que ya ha avanzado = 8 lineas
	add hl,de			;46f7
	pop de			;46f8
	dec c			;46f9   ; 4 filas
	jr z,L_4700		;46fa
	ld b,020h		;46fc   ; 32 mas
	jr L_46EC		;46fe
L_4700:
	ld bc,02001h		;4700   ; una fila de 32 losetas 0 (en blanco)
	xor a			;4703
L_4704:
	call pinta_loseta		;4704   ; losetas en blanco
	djnz L_4704		;4707
	ld a,(0e1d4h)		;4709   ; E1D4: p00:472E
	or a			;470c
	call nz,pinta_E1D4		;470d   ; la pieza de E1D4 si se tiene
	ld a,(0e1cah)		;4710   ; E1CA: p00:473B
	or a			;4713
	call nz,pinta_E1CA		;4714   ; la pieza de E1CA si se tiene
	ret			;4717
losetas_marcador:
	ld a,003h		;4718   ; el banco 3 y sus losetas del marcador en DABC (p00:5998)
	call cambia_banco		;471a
	call losetas_banco_3		;471d
	ret			;4720
pon_E18F:
	ld hl,080d9h		;4721   ; E18F = 80D9h, E18C = 84D9h
	ld (0e18fh),hl		;4724   ; E18F = 80D9h: la barra LIFE
	ld hl,084d9h		;4727
	ld (0e18ch),hl		;472a   ; E18C = 84D9h: la barra CUP
	ret			;472d
pinta_E1D4:
	ld hl,00854h		;472e   ; cuatro losetas (4A-4D) en 0854h (p02:9987)
	ld bc,04a4bh		;4731
	ld de,04c4dh		;4734
	call 09987h		;4737   ; un dibujo de 2x2 losetas (p02:9987)
	ret			;473a
pinta_E1CA:
	ld hl,0085ch		;473b   ; cuatro losetas (4E-51) en 085Ch (p02:9987)
	ld bc,04e4fh		;473e
	ld de,05051h		;4741
	call 09987h		;4744   ; un dibujo de 2x2 losetas (p02:9987)
	ret			;4747

; ----------------------------------------------------------------------
; Tarea de cada cuadro (se vuelve a encolar ella misma): para cada una de las 8 casillas de
; enemigos que esten vivas (C2B1-C2B8) mira si sus sprites tocan a Lupin y deja el resultado en
; E3E2-E3E9 (p00:4846). Con E394 en marcha, 3 cuadros de cada 4 marca 5 en todas las vivas.
; ----------------------------------------------------------------------
tarea_choques:
	di			;4748
	ld hl,tarea_choques		;4749   ; se encola otra vez para el cuadro siguiente
	call encola_tarea		;474c   ; para el cuadro siguiente
	ei			;474f
	ld a,(0e394h)		;4750   ; E394: el contador de 4 cuadros
	or a			;4753
	jr z,L_477D		;4754   ; parado: a mirar las 8 casillas
	inc a			;4756
	cp 004h		;4757   ; cuenta 1, 2, 3...
	jr c,L_4761		;4759
	xor a			;475b
	ld (0e394h),a		;475c   ; ...y al 4 se para (E394 = 0)
	jr L_477D		;475f
L_4761:
	ld (0e394h),a		;4761
	ld hl,0e3e2h		;4764   ; E3E2+i = 5 en cada casilla viva (C2B1+i)
	ld de,0c2b1h		;4767   ; las 8 casillas: C2B1-C2B8
	ld b,008h		;476a
L_476C:
	ld a,(de)			;476c
	or a			;476d
	jr z,L_4773		;476e
	ld a,005h		;4770   ; viva: 5 en su E3E2+i
	ld (hl),a			;4772
L_4773:
	inc hl			;4773
	inc de			;4774
	djnz L_476C		;4775
	ld b,001h		;4777   ; y solo mira la ultima (p00:4820)
	push bc			;4779
	jp L_4820		;477a   ; solo la casilla 7 (el objeto suelto)
L_477D:
	ld b,008h		;477d   ; las 8 casillas, de la 8 a la 1, por la tabla de detras
L_477F:
	push bc			;477f
	ld a,b			;4780   ; casilla B-1 (de 7 a 0)
	dec a			;4781
	call salta_por_tabla		;4782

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
	ld a,(0c2b1h)		;4795   ; casilla 1 (C2B1): tres sprites en C24C
	or a			;4798
	jp z,L_4840		;4799   ; sin enemigo, nada
	ld b,003h		;479c   ; tres sprites
	ld hl,0c24ch		;479e
L_47A1:
	push bc			;47a1
	call toca_a_lupin		;47a2   ; toca?
	pop bc			;47a5
	or a			;47a6
	jr nz,L_47AF		;47a7   ; el primero que toque
	ld de,00004h		;47a9   ; el siguiente sprite
	add hl,de			;47ac
	djnz L_47A1		;47ad
L_47AF:
	ld (0e3e2h),a		;47af   ; E3E2: lo que ha tocado
	jp L_4840		;47b2
L_47B5:
	ld a,(0c2b2h)		;47b5   ; casilla 2 (C2B2): el sprite de C264
	or a			;47b8
	jp z,L_4840		;47b9
	ld hl,0c264h		;47bc
	call toca_a_lupin		;47bf   ; toca?
	ld (0e3e3h),a		;47c2
	jp L_4840		;47c5
L_47C8:
	ld a,(0c2b3h)		;47c8   ; casilla 3: tres sprites desde C270
	or a			;47cb
	jp z,L_4840		;47cc
	ld b,003h		;47cf   ; tres sprites
	ld hl,0c270h		;47d1
L_47D4:
	push bc			;47d4
	call toca_a_lupin		;47d5   ; toca?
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
	ld a,(0c2b4h)		;47e8   ; casilla 4: C284
	or a			;47eb
	jp z,L_4840		;47ec
	ld hl,0c284h		;47ef
	call toca_a_lupin		;47f2   ; toca?
	ld (0e3e5h),a		;47f5
	jp L_4840		;47f8
L_47FB:
	ld a,(0c2b5h)		;47fb   ; casilla 5: C28C
	or a			;47fe
	jp z,L_4840		;47ff
	ld hl,0c28ch		;4802
	call toca_a_lupin		;4805   ; toca?
	ld (0e3e6h),a		;4808
	jp L_4840		;480b
L_480E:
	ld a,(0c2b6h)		;480e   ; casilla 6: C294
	or a			;4811
	jp z,L_4840		;4812
	ld hl,0c294h		;4815
	call toca_a_lupin		;4818   ; toca?
	ld (0e3e7h),a		;481b
	jr L_4840		;481e
L_4820:
	ld a,(0c2b7h)		;4820   ; casilla 7: C29C
	or a			;4823
	jr z,L_4840		;4824
	ld hl,0c29ch		;4826
	call toca_a_lupin		;4829   ; toca? (el objeto suelto: p00:5CA2)
	ld (0e3e8h),a		;482c
	jr L_4840		;482f
L_4831:
	ld a,(0c2b8h)		;4831   ; casilla 8: C2A4
	or a			;4834
	jr z,L_4840		;4835
	ld hl,0c2a4h		;4837
	call toca_a_lupin		;483a   ; toca?
	ld (0e3e9h),a		;483d
L_4840:
	pop bc			;4840
	dec b			;4841   ; la casilla siguiente
	jp nz,L_477F		;4842
	ret			;4845

; ----------------------------------------------------------------------
; Que toca el sprite HL: 2 si toca a Lupin (C22C) y se le puede herir (E1C3 = 1, E1C4 = 0,
; E1C7 = 0); 1 si toca C22C cuando no se le puede herir, o C234; con E1B4, si toca C240, 4 - E1C7
; (0 si E1C7 = 3); con E1B7, si toca C248, E1B9 = 4. 0 si nada.
; ----------------------------------------------------------------------
toca_a_lupin:
	ld de,0c22ch		;4846   ; Lupin
	call cerca		;4849   ; toca a Lupin?
	or a			;484c
	jr z,L_4864		;484d
	ld a,(0e1c3h)		;484f   ; E1C3, E1C4 y E1C7 deciden si hiere
	or a			;4852
	jr z,L_486D		;4853
	ld a,(0e1c4h)		;4855   ; E1C4: el objeto de la clase 4 (no se hiere)
	or a			;4858
	jr nz,L_486D		;4859
	ld a,(0e1c7h)		;485b   ; E1C7
	or a			;485e
	jr nz,L_486D		;485f
	ld a,002h		;4861   ; 2: hiere a Lupin
	ret			;4863
L_4864:
	ld de,0c234h		;4864   ; C234
	call cerca		;4867   ; toca C234?
	or a			;486a
	jr z,L_4870		;486b
L_486D:
	ld a,001h		;486d   ; 1: toca, pero no hiere
	ret			;486f
L_4870:
	ld a,(0e1b4h)		;4870   ; E1B4: C240
	or a			;4873
	jr z,L_488A		;4874
	ld de,0c240h		;4876   ; toca C240?
	call cerca		;4879
	or a			;487c
	jr z,L_488A		;487d
	ld a,(0e1c7h)		;487f   ; 4 - E1C7 (0 si E1C7 = 3)
	cp 003h		;4882
	ret z			;4884
	ld b,a			;4885
	ld a,004h		;4886
	sub b			;4888
	ret			;4889
L_488A:
	ld a,(0e1b7h)		;488a   ; E1B7: C248
	or a			;488d
	ret z			;488e
	ld de,0c248h		;488f   ; toca C248?
	call cerca		;4892
	or a			;4895
	ret z			;4896
	ld a,004h		;4897   ; E1B9 = 4
	ld (0e1b9h),a		;4899
	ret			;489c
cerca:
	push hl			;489d   ; A = 1 si los sprites HL y DE estan a menos de 12 puntos en Y y en X; si no, 0
	ld a,(de)			;489e   ; Y del uno y del otro
	ld b,(hl)			;489f
	push hl			;48a0
	push de			;48a1
	ld l,b			;48a2
	ld h,000h		;48a3
	ld e,a			;48a5
	ld d,000h		;48a6
	xor a			;48a8
	sbc hl,de		;48a9   ; la diferencia...
	ld a,l			;48ab
	bit 7,h		;48ac
	jr z,L_48B2		;48ae   ; ...en valor absoluto
	cpl			;48b0
	inc a			;48b1
L_48B2:
	pop de			;48b2
	pop hl			;48b3
	cp 00ch		;48b4   ; |dY| >= 12: no
	jr nc,L_48D8		;48b6
	inc hl			;48b8   ; ahora la X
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
	sbc hl,de		;48c5   ; la diferencia...
	ld a,l			;48c7
	bit 7,h		;48c8
	jr z,L_48CE		;48ca   ; ...en valor absoluto
	cpl			;48cc
	inc a			;48cd
L_48CE:
	pop de			;48ce
	pop hl			;48cf
	cp 00ch		;48d0   ; |dX| >= 12: no
	jr nc,L_48D8		;48d2
	ld a,001h		;48d4   ; 1: estan cerca
	pop hl			;48d6
	ret			;48d7
L_48D8:
	xor a			;48d8   ; 0: no
	pop hl			;48d9
	ret			;48da
sprite_22:
	call guarda_posicion		;48db
	ld a,022h		;48de   ; dos sprites (22h) desde el patron 0
	push iy		;48e0
	call coloca_sprites		;48e2
	pop iy		;48e5
	ld a,004h		;48e7   ; 4 sprites
	jp L_490B		;48e9
sprite_32:
	call guarda_posicion		;48ec
	ld a,032h		;48ef   ; tres y dos sprites (32h)
	push iy		;48f1
	call coloca_sprites		;48f3
	pop iy		;48f6
	ld a,005h		;48f8   ; 5 sprites
	jp L_490B		;48fa
sprite_33:
	call guarda_posicion		;48fd
	ld a,033h		;4900   ; tres y tres (33h)
	push iy		;4902
	call coloca_sprites		;4904
	pop iy		;4907
	ld a,006h		;4909   ; 6 sprites
L_490B:
	ld bc,(0e193h)		;490b   ; el juego (B) y el cuadro (C) de E193, el primer patron de E192
	ld de,(0e191h)		;490f   ; el primer patron (D) y el cuadro de E191/E193
	call pon_dibujos		;4913
	ret			;4916
guarda_posicion:
	ld (0e191h),de		;4917   ; guarda DE en E191 y BC en E193; C = (iy+2) y E = C + 10h, B = D = (iy+3), H = (E192)
	ld (0e193h),bc		;491b
	ld a,(iy+002h)		;491f   ; C = la Y (iy+2)...
	ld c,a			;4922
	add a,010h		;4923   ; ...E = Y + 16
	ld e,a			;4925
	ld a,(iy+003h)		;4926   ; B = D = la X (iy+3)
	ld b,a			;4929
	ld d,a			;492a
	ld a,(0e192h)		;492b   ; H = (E192)
	ld h,a			;492e
	ret			;492f

; ----------------------------------------------------------------------
; El logo del titulo: sube el color 15 por la tabla de E930 (un paso cada 4 cuadros, 28h pasos)
; y lo vuelve a bajar. Espacio en cualquier momento (si E1AA no es FF) sale con A = 0; al acabar
; de bajar, A = FFh. Con E1C9, sale al llegar arriba con A distinto de 0.
; ----------------------------------------------------------------------
fundido_logo:
	xor a			;4930
	ld (0c198h),a		;4931   ; sin teclas guardadas y E1BF (el paso) = E1C0 (bajando) = 0
	ld (0e1bfh),a		;4934   ; E1BF = 0 (paso)
	ld (0e1c0h),a		;4937   ; E1C0 = 0 (subiendo)
L_493A:
	xor a			;493a   ; C192 = 0: cuenta 4 cuadros
	ld (0c192h),a		;493b
L_493E:
	ld a,(0e1aah)		;493e   ; E1AA = FF: sin mirar el espacio
	cp 0ffh		;4941   ; FF: no se mira
	jr z,L_494C		;4943
	ld a,(0c198h)		;4945   ; C198 bit 0: espacio, se acaba
	bit 0,a		;4948
	jr nz,tecla_vista		;494a   ; espacio
L_494C:
	ld a,(0c192h)		;494c   ; cada 4 cuadros...
	cp 004h		;494f   ; 4 cuadros
	jr nz,L_493E		;4951
	ld a,(0e1c0h)		;4953   ; E1C0: subiendo o bajando
	or a			;4956
	jr nz,L_496E		;4957   ; bajando
	ld a,(0e1bfh)		;4959   ; subiendo: un paso mas
	inc a			;495c
	ld (0e1bfh),a		;495d   ; un paso mas
	cp 028h		;4960   ; a los 28h pasos, a bajar...
	jr nz,L_497A		;4962   ; aun no arriba
	ld a,001h		;4964
	ld (0e1c0h),a		;4966   ; arriba: E1C0 = 1, a bajar
	ld a,(0e1c9h)		;4969   ; ...o, con E1C9, se acaba aqui
	or a			;496c
	ret nz			;496d   ; con E1C9, se acaba arriba
L_496E:
	ld a,(0e1bfh)		;496e   ; bajando: un paso menos; en 0, A = FFh y se acaba
	dec a			;4971
	ld (0e1bfh),a		;4972   ; un paso menos
	jr nz,L_497A		;4975
	ld a,0ffh		;4977   ; abajo del todo: FFh
	ret			;4979
L_497A:
	cp 018h		;497a   ; pasos de mas de 18h se quedan en 18h
	jr c,L_4980		;497c
	ld a,018h		;497e
L_4980:
	dec a			;4980   ; el color del paso, de la tabla de E930 (RB, G)
	add a,a			;4981   ; 2 bytes por color
	ld e,a			;4982
	ld d,000h		;4983
	ld hl,0e930h		;4985   ; la tabla de E930
	add hl,de			;4988
	ld a,(hl)			;4989
	inc hl			;498a
	ld e,(hl)			;498b
	ld d,00fh		;498c   ; al color 15
	call pon_color		;498e   ; SETPLT
	jr L_493A		;4991   ; otros 4 cuadros
tecla_vista:
	xor a			;4993   ; borra las teclas guardadas y vuelve con A = 0
	ld (0c198h),a		;4994   ; C198 = 0
	ld (0c199h),a		;4997   ; C199 = 0
	ret			;499a

; ----------------------------------------------------------------------
; DATOS texto_499B: El texto "MISS !" (seis losetas del marcador) que p01:64B9
;   pinta con p00:5874 en 6228h (b = 6)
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



; ----------------------------------------------------------------------
; Lee el mando (puerto 1) o, si no se toca, el teclado: C199 = la direccion (bits 0-3: arriba,
; abajo, izquierda, derecha; solo si hay alguna) y C198 = los botones (bit 0 espacio o boton A, bit 1
; GRAPH o boton B). DE4A = 1 si se pulsa F1 (la pausa).
; ----------------------------------------------------------------------
lee_mandos:
	call lee_mando_o_teclado		;49b3   ; lo leido, en A
	ld b,a			;49b6   ; B = C = lo leido
	ld c,a			;49b7   ; C = lo leido
	ld a,b			;49b8
	and 00fh		;49b9   ; la direccion, si hay
	jr z,L_49C0		;49bb   ; sin direccion, C199 se queda como estaba
	ld (0c199h),a		;49bd
L_49C0:
	ld a,c			;49c0   ; los botones (bits 4-5) a los bits 0-1
	srl a		;49c1   ; los bits 4-5...
	srl a		;49c3
	srl a		;49c5
	srl a		;49c7
	and 003h		;49c9   ; ...a los bits 0-1
	ld (0c198h),a		;49cb
	ret			;49ce
lee_mando_o_teclado:
	ld e,0afh		;49cf   ; R15 del PSG = AFh: el puerto de mando 1
	call pon_psg_15		;49d1
	call espera_corta		;49d4   ; una espera corta
	call lee_psg_14		;49d7   ; R14: el mando (invertido: 1 = pulsado)
	and 03fh		;49da   ; si se toca algo, eso
	ret nz			;49dc   ; del mando, si hay algo
	call lee_teclado		;49dd   ; si no, del teclado
	ret			;49e0
lee_teclado:
	xor a			;49e1
	ld (0de4ah),a		;49e2   ; DE4A = 0...
	ld a,006h		;49e5   ; ...fila 6 del teclado
	call fila_teclado		;49e7
	cp 020h		;49ea   ; solo F1 (bit 5): DE4A = 1, la pausa
	jr nz,L_49F3		;49ec
	ld a,001h		;49ee   ; F1 solo: DE4A = 1
	ld (0de4ah),a		;49f0
L_49F3:
	ld e,000h		;49f3   ; E = 0
	ld a,006h		;49f5   ; fila 6: GRAPH (bit 2)...
	call fila_teclado		;49f7
	and 004h		;49fa   ; ...al bit 1 de E
	srl a		;49fc
	ld e,a			;49fe   ; E bit 1 = GRAPH
	ld a,008h		;49ff   ; fila 8: espacio y cursores
	push de			;4a01
	call fila_teclado		;4a02
	pop de			;4a05
	and 0f1h		;4a06   ; los cursores (bits 4-7) y el espacio (bit 0)
	push af			;4a08
	and 001h		;4a09   ; espacio (bit 0) y GRAPH, a los bits 4-5
	or e			;4a0b   ; espacio al bit 0 de...
	sla a		;4a0c   ; ...y todo cuatro bits arriba: bits 4-5
	sla a		;4a0e
	sla a		;4a10
	sla a		;4a12
	ld e,a			;4a14
	pop af			;4a15   ; cursores: arriba (5) al bit 0, abajo (6) al 1, derecha (7) al 3...
	ld c,a			;4a16
	and 0f0h		;4a17   ; los cursores...
	sra a		;4a19   ; ...corridos 5 (con el signo: la derecha cae en el bit 3)
	sra a		;4a1b
	sra a		;4a1d
	sra a		;4a1f
	sra a		;4a21
	and 00bh		;4a23   ; arriba (0), abajo (1) y derecha (3)
	or e			;4a25
	ld e,a			;4a26
	ld a,c			;4a27   ; ...e izquierda (4) al bit 2
	and 010h		;4a28   ; izquierda...
	srl a		;4a2a   ; ...al bit 2
	srl a		;4a2c
	or e			;4a2e
	ret			;4a2f
fila_teclado:
	call 00141h		;4a30   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT de la fila A, invertida (1 = pulsada)
	cpl			;4a33   ; 1 = pulsada
	ret			;4a34
espera_corta:
	ld b,004h		;4a35
L_4A37:
	djnz L_4A37		;4a37   ; unas vueltas
	ret			;4a39
lee_psg_14:
	ld a,00eh		;4a3a   ; RDPSG 14 (el mando), invertido
	call 00096h		;4a3c   ; BIOS RDPSG - Reads value from PSG-register
	cpl			;4a3f
	ret			;4a40
pon_psg_15:
	ld a,00fh		;4a41   ; WRTPSG 15 con E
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



; ----------------------------------------------------------------------
; La cola de tareas: 256 palabras en DF53 con un puntero de lectura (DA59) y otro de escritura
; (DA5B), las dos de 2 en 2 y dando la vuelta a los 512 bytes. Una casilla vacia vale 4AB9, un `ret`.
; ----------------------------------------------------------------------
vacia_cola:
	di			;4a47
	xor a			;4a48
	ld (0c183h),a		;4a49   ; C183 = 0: la interrupcion no toca nada mientras tanto
	ld de,tarea_vacia		;4a4c   ; la primera a `ret`...
	ld (0df53h),de		;4a4f   ; 4AB9 (`ret`) en la primera casilla
	ld hl,0df53h		;4a53   ; ...y por copia, las 256
	ld de,0df55h		;4a56   ; y en las 256 por copia
	ld bc,00200h		;4a59
	ldir		;4a5c
	ld hl,00000h		;4a5e   ; los dos punteros a 0
	ld (0da59h),hl		;4a61   ; lectura = 0
	ld (0da5bh),hl		;4a64   ; escritura = 0
	ld a,001h		;4a67
	ld (0c183h),a		;4a69   ; C183 = 1
	ei			;4a6c
	ret			;4a6d
saca_tarea:
	ld ix,0df53h		;4a6e   ; la casilla del puntero de lectura...
	ld de,(0da59h)		;4a72   ; + el puntero de lectura
	add ix,de		;4a76
	ld l,(ix+000h)		;4a78   ; ...su direccion a HL
	ld h,(ix+001h)		;4a7b
	push hl			;4a7e   ; la tarea a la pila
	ld de,tarea_vacia		;4a7f   ; la casilla vuelve a `ret`
	ld (ix+000h),e		;4a82   ; la casilla vuelve a `ret`
	ld (ix+001h),d		;4a85
	ld hl,(0da59h)		;4a88   ; el puntero avanza 2 (y da la vuelta en 200h)
	ld de,00002h		;4a8b
	add hl,de			;4a8e   ; +2...
	ld a,h			;4a8f
	and 001h		;4a90   ; ...dando la vuelta a 0 en 200h
	ld h,a			;4a92
	ld (0da59h),hl		;4a93
	pop hl			;4a96   ; HL = la tarea
	ret			;4a97
encola_tarea:
	push de			;4a98   ; HL a la casilla del puntero de escritura...
	ld ix,0df53h		;4a99   ; la cola
	ld de,(0da5bh)		;4a9d   ; + el puntero de escritura
	add ix,de		;4aa1
	ld (ix+000h),l		;4aa3   ; la tarea HL en la casilla
	ld (ix+001h),h		;4aa6
	ld hl,(0da5bh)		;4aa9   ; ...y el puntero avanza 2 (y da la vuelta en 200h)
	ld de,00002h		;4aac
	add hl,de			;4aaf   ; +2...
	ld a,h			;4ab0
	and 001h		;4ab1   ; ...dando la vuelta a 0 en 200h
	ld h,a			;4ab3
	ld (0da5bh),hl		;4ab4
	pop de			;4ab7
	ret			;4ab8
tarea_vacia:
	ret			;4ab9   ; `ret`: lo que hay en las casillas vacias

; ----------------------------------------------------------------------
; Monta los dibujos de A sprites del juego B (tabla E6F0) en la VRAM: los patrones del cuadro
; (de la lista de cuadros del juego, C = el cuadro, con el bit 7 del byte de C los toma de otro
; buffer de RAM, tabla de detras) y sus colores (RLE de banderas de la ficha), y los escribe en
; la VRAM desde el patron D (p00:44D7).
; Monta los dibujos de A sprites del juego B (tabla E6F0) en la VRAM desde el patron D: los patrones
; del cuadro C (de la lista de cuadros del juego) y sus colores (RLE de banderas de la ficha). Con el
; bit 7 de C el cuadro mira al otro lado y los patrones salen del buffer de RAM donde p00:4BFB los
; dejo espejados (tabla de detras, por juego); sin el, de la ROM.
; ----------------------------------------------------------------------
pon_dibujos:
	ld (0c2b9h),a		;4aba   ; C2B9 = cuantos sprites; C2BC = DE (D el primer patron de la VRAM)
	ld (0c2bah),a		;4abd   ; C2BA = C2BB = A: cuantos quedan
	ld (0c2bbh),a		;4ac0
	ld (0c2bch),de		;4ac3
	ld (0c2beh),bc		;4ac7   ; C2BE = C (el cuadro, bit 7: de que buffer), C2BF = B (el juego)
	ld a,b			;4acb   ; la entrada B de E6F0 (4 bytes)
	add a,a			;4acc   ; 4 bytes por juego
	add a,a			;4acd
	ld b,000h		;4ace
	ld c,a			;4ad0
	ld hl,0e6f0h		;4ad1
	add hl,bc			;4ad4
	ld a,(hl)			;4ad5   ; su banco en 0xA000
	call cambia_banco		;4ad6   ; el banco del juego en 0xA000
	inc hl			;4ad9
	ld a,(hl)			;4ada   ; C505 = el indice de su ficha en el directorio
	ld (0c505h),a		;4adb
	inc hl			;4ade
	ld c,(hl)			;4adf   ; C506 = la lista de cuadros del juego
	inc hl			;4ae0
	ld b,(hl)			;4ae1
	ld (0c506h),bc		;4ae2
	add a,a			;4ae6   ; la palabra (indice) del directorio
	ld b,000h		;4ae7
	ld c,a			;4ae9
	ld hl,0a000h		;4aea   ; C2C2 = la ficha (palabra del directorio del banco)
	add hl,bc			;4aed
	ld c,(hl)			;4aee
	inc hl			;4aef
	ld b,(hl)			;4af0
	ld (0c2c2h),bc		;4af1   ; C2C2 = la ficha
	ld a,(0c2beh)		;4af5   ; bit 7 del cuadro (C2BE): mirando al otro lado...
	bit 7,a		;4af8
	jr z,$+52		;4afa
	ld a,(0c2bfh)		;4afc   ; ...los patrones espejados del buffer de RAM de ese juego (tabla de detras)
	call salta_por_tabla		;4aff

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


buffer_C50E:
	ld bc,0c50eh		;4b1a   ; patrones de Lupin (p00:41B1)
	jr L_4B33		;4b1d   ; (C50A = buffer) y sigue
buffer_CDA6:
	ld bc,0cda6h		;4b1f
	jr L_4B33		;4b22
buffer_D1A6:
	ld bc,0d1a6h		;4b24
	jr L_4B33		;4b27
buffer_D5F2:
	ld bc,0d5f2h		;4b29
	jr L_4B33		;4b2c
patrones_de_la_rom:
	ld h,b			;4b2e   ; sin el bit 7: los patrones tal cual, de la palabra 0 de la ficha
	ld l,c			;4b2f
	ld c,(hl)			;4b30
	inc hl			;4b31
	ld b,(hl)			;4b32
L_4B33:
	ld (0c50ah),bc		;4b33   ; C50A = de donde se copian los patrones
	ld a,(0c2beh)		;4b37   ; la lista del cuadro (C2BE & 7Fh) dentro de la lista de cuadros: (cuadro+1) * cuantos...
	and 07fh		;4b3a   ; el cuadro sin el bit 7...
	inc a			;4b3c   ; ...+1 veces...
	ld b,a			;4b3d
	ld d,000h		;4b3e
	ld a,(0c2b9h)		;4b40   ; ...el numero de sprites (cada cuadro tiene uno por sprite)
	ld e,a			;4b43
	ld hl,(0c506h)		;4b44
L_4B47:
	add hl,de			;4b47
	djnz L_4B47		;4b48   ; (cuadro+1) * sprites...
	xor a			;4b4a   ; ...menos uno: el principio de ese cuadro
	sbc hl,de		;4b4b   ; ...menos uno: donde empieza el cuadro
	ld (0c506h),hl		;4b4d   ; C506 y C508: la lista del cuadro
	ld (0c508h),hl		;4b50
	ld de,0c2c4h		;4b53   ; los patrones van a C2C4
	ld (0c2c0h),de		;4b56   ; C2C0: donde se copian los patrones
	ld a,(0c2b9h)		;4b5a   ; tantos como sprites
	ld b,a			;4b5d
L_4B5E:
	ld hl,(0c506h)		;4b5e   ; cada numero de patron del cuadro (0 = no hay mas)
	ld a,(hl)			;4b61   ; el numero de patron
	cp 000h		;4b62
	jp z,L_4B8C		;4b64   ; 0: no hay mas
	dec a			;4b67   ; n-1
	inc hl			;4b68
	ld (0c506h),hl		;4b69   ; el siguiente numero
	ld l,a			;4b6c   ; patron n-1, 32 bytes, de C50A + 32*(n-1)
	ld h,000h		;4b6d   ; *32
	add hl,hl			;4b6f
	add hl,hl			;4b70
	add hl,hl			;4b71
	add hl,hl			;4b72
	add hl,hl			;4b73
	ld de,(0c50ah)		;4b74
	add hl,de			;4b78   ; + el buffer
	ld de,(0c2c0h)		;4b79
	push bc			;4b7d
	ld bc,00020h		;4b7e   ; 32 bytes
	ldir		;4b81
	ld (0c2c0h),de		;4b83   ; C2C0 avanza
	pop bc			;4b87
	djnz L_4B5E		;4b88   ; el siguiente
	jr L_4B93		;4b8a
L_4B8C:
	ld a,(0c2b9h)		;4b8c   ; si se acaba antes, C2B9 = los que hay
	sub b			;4b8f   ; C2B9 = los que habia
	ld (0c2b9h),a		;4b90
L_4B93:
	ld a,(0c2bdh)		;4b93   ; los patrones a la VRAM desde el patron (C2BD) (p00:44D7, A = 0)
	ld b,a			;4b96   ; B = el primer patron de la VRAM
	ld hl,0c2c4h		;4b97   ; desde C2C4...
	ld a,(0c2b9h)		;4b9a
	ld c,a			;4b9d
	xor a			;4b9e
	call copia_sprites_vram		;4b9f   ; ...a la tabla de patrones (A = 0)
	ld ix,0c444h		;4ba2   ; los colores a C444
colores_del_cuadro:
	ld hl,(0c508h)		;4ba6   ; cada patron del cuadro otra vez...
	ld a,(hl)			;4ba9   ; el numero de patron otra vez
	cp 000h		;4baa
	jp z,L_4BE9		;4bac   ; 0: se acabo
	dec a			;4baf
	inc hl			;4bb0
	ld (0c508h),hl		;4bb1
	add a,a			;4bb4   ; *2: su palabra en la ficha
	ld e,a			;4bb5
	ld d,000h		;4bb6
	ld hl,(0c2c2h)		;4bb8   ; ...su palabra en la ficha: ficha + 2 + 2*(n-1)
	inc hl			;4bbb   ; (+2: detras de la palabra 0)
	inc hl			;4bbc
	add hl,de			;4bbd
	ld e,(hl)			;4bbe   ; la direccion de sus colores
	inc hl			;4bbf
	ld d,(hl)			;4bc0
	ld l,e			;4bc1
	ld h,d			;4bc2
	ld bc,00802h		;4bc3   ; 16 bytes de color: dos grupos de 8 con su byte de banderas
L_4BC6:
	ld a,(hl)			;4bc6   ; el byte de banderas
	inc hl			;4bc7
L_4BC8:
	sla a		;4bc8   ; bandera a 1: un byte nuevo; a 0, se repite el anterior
	jr nc,L_4BCE		;4bca
	ld d,(hl)			;4bcc   ; bandera a 1: color nuevo
	inc hl			;4bcd
L_4BCE:
	ld (ix+000h),d		;4bce   ; el color de la linea
	inc ix		;4bd1
	djnz L_4BC8		;4bd3   ; 8 lineas por byte de banderas
	ld b,008h		;4bd5
	dec c			;4bd7   ; dos grupos (16 lineas)
	ld a,c			;4bd8
	cp 000h		;4bd9
	jr nz,L_4BC6		;4bdb
	ld a,(0c2bbh)		;4bdd   ; el siguiente sprite
	dec a			;4be0
	ld (0c2bbh),a		;4be1
	cp 000h		;4be4
	jp nz,colores_del_cuadro		;4be6
L_4BE9:
	ld a,(0c2bch)		;4be9   ; los colores a la VRAM (p00:44D7, A = 1)
	ld b,a			;4bec   ; el primer patron...
	dec b			;4bed   ; ...es el primer color (B-1)
	ld hl,0c444h		;4bee   ; desde C444
	ld a,(0c2b9h)		;4bf1
	ld c,a			;4bf4
	ld a,001h		;4bf5   ; a la tabla de colores (A = 1)
	call copia_sprites_vram		;4bf7
	ret			;4bfa

; ----------------------------------------------------------------------
; Copia a RAM (HL) B patrones de 16x16 del juego A, ESPEJADOS de izquierda a derecha (para
; mirar al otro lado): por patron, primero la columna derecha y luego la izquierda, cada byte al reves.
; ----------------------------------------------------------------------
carga_patrones:
	call con_interrupcion_vdp		;4bfb   ; el VDP sin interrupcion mientras tanto
	ld (0c2bah),a		;4bfe   ; C2BA = el juego
	ld a,b			;4c01
	ld (0c2bbh),a		;4c02   ; C2BB = cuantos patrones
	ld (0c2bch),hl		;4c05   ; C2BC = donde, en RAM
	ld a,(0c2bah)		;4c08   ; la entrada A de E6F0: banco...
	add a,a			;4c0b   ; 4 bytes por juego
	add a,a			;4c0c
	ld b,000h		;4c0d
	ld c,a			;4c0f
	ld hl,0e6f0h		;4c10
	add hl,bc			;4c13
	ld a,(hl)			;4c14
	call cambia_banco		;4c15   ; su banco
	inc hl			;4c18
	ld a,(hl)			;4c19   ; ...y la ficha
	add a,a			;4c1a   ; su indice *2...
	ld c,a			;4c1b
	ld hl,0a000h		;4c1c   ; ...en el directorio
	add hl,bc			;4c1f
	ld e,(hl)			;4c20   ; la ficha
	inc hl			;4c21
	ld d,(hl)			;4c22
	ld l,e			;4c23
	ld h,d			;4c24
	ld e,(hl)			;4c25   ; la palabra 0 de la ficha: los patrones (C2BE)
	inc hl			;4c26   ; su palabra 0: los patrones
	ld d,(hl)			;4c27
	ld (0c2beh),de		;4c28
	ld ix,(0c2bch)		;4c2c   ; IX = donde se copian
	ld hl,(0c2beh)		;4c30
L_4C33:
	ld de,00010h		;4c33   ; la columna derecha (+16)...
	add hl,de			;4c36   ; +16: la columna derecha primero
	ld d,010h		;4c37   ; 16 bytes
L_4C39:
	ld b,008h		;4c39   ; ...cada byte con sus bits al reves (8 x `rlc c / rra`)
	ld c,(hl)			;4c3b   ; un byte...
L_4C3C:
	rlc c		;4c3c   ; ...al reves
	rra			;4c3e
	djnz L_4C3C		;4c3f
	ld (ix+000h),a		;4c41   ; a RAM
	inc ix		;4c44
	inc hl			;4c46
	dec d			;4c47
	jr nz,L_4C39		;4c48
	ld de,00020h		;4c4a   ; la columna izquierda
	xor a			;4c4d
	sbc hl,de		;4c4e   ; -32: a la columna izquierda
	ld d,010h		;4c50   ; 16 bytes
L_4C52:
	ld b,008h		;4c52
	ld c,(hl)			;4c54   ; un byte...
L_4C55:
	rlc c		;4c55   ; ...al reves
	rra			;4c57
	djnz L_4C55		;4c58
	ld (ix+000h),a		;4c5a   ; a RAM
	inc ix		;4c5d
	inc hl			;4c5f
	dec d			;4c60
	jr nz,L_4C52		;4c61
	ld a,(0c2bbh)		;4c63   ; el patron siguiente
	dec a			;4c66   ; un patron menos
	ld (0c2bbh),a		;4c67
	jr z,L_4C73		;4c6a
	ld de,00010h		;4c6c   ; +16: al patron siguiente
	add hl,de			;4c6f
	jp L_4C33		;4c70
L_4C73:
	call sin_interrupcion_vdp		;4c73   ; vuelve la interrupcion del VDP
	ret			;4c76

; ----------------------------------------------------------------------
; Mueve A sprites de la tabla HL (4 bytes cada uno): C = cuanto en Y (bit 7: hacia arriba) y B
; en X (bit 7: a la izquierda). Si alguno sale por un borde, C50C dice cual (1 arriba, 2 abajo,
; 3 izquierda, 4 derecha) y vuelve con A = FFh.
; ----------------------------------------------------------------------
mueve_sprites:
	push bc			;4c77
	push de			;4c78
	push hl			;4c79
	ld (0c2b9h),a		;4c7a   ; C2B9 = cuantos sprites
	ld (0c2bch),bc		;4c7d   ; C2BC = BC (lo que se mueve)
	ld (0c2beh),hl		;4c81   ; C2BE = la tabla de sprites
	ld b,a			;4c84
	xor a			;4c85
	ld (0c50ch),a		;4c86   ; C50C = 0: sin borde
	ld a,c			;4c89   ; cuanto en Y
	cp 000h		;4c8a
	jp z,L_4CDA		;4c8c   ; 0: nada
	bit 7,a		;4c8f
	jr nz,L_4CB9		;4c91   ; bit 7: hacia arriba
	ld d,a			;4c93   ; D = cuanto
	ld a,(0c2b9h)		;4c94
	ld b,a			;4c97
	ld a,(hl)			;4c98   ; la Y del primero
	cp 0d8h		;4c99   ; D8h en Y: no hay sprite, nada
	jp z,L_4D32		;4c9b
	bit 7,a		;4c9e   ; abajo: pasa de la linea B0h
	jr z,L_4CAE		;4ca0
	and 07fh		;4ca2   ; Y >= 30h con el bit 7 (por debajo de B0h)...
	cp 030h		;4ca4
	jp c,L_4CAE		;4ca6
	ld a,002h		;4ca9   ; ...C50C = 2: abajo
	ld (0c50ch),a		;4cab
L_4CAE:
	ld a,(hl)			;4cae   ; Y += C en todos
	add a,d			;4caf   ; Y + D...
	ld (hl),a			;4cb0
	inc hl			;4cb1   ; ...al siguiente sprite
	inc hl			;4cb2
	inc hl			;4cb3
	inc hl			;4cb4
	djnz L_4CAE		;4cb5   ; todos
	jr L_4CDA		;4cb7
L_4CB9:
	and 07fh		;4cb9   ; arriba: Y por encima de 8
	ld d,a			;4cbb   ; D = cuanto
	ld a,(0c2b9h)		;4cbc
	ld b,a			;4cbf
	ld a,(hl)			;4cc0
	bit 7,a		;4cc1
	jr nz,L_4CD1		;4cc3
	and 07fh		;4cc5   ; Y < 8...
	cp 008h		;4cc7
	jp nc,L_4CD1		;4cc9
	ld a,001h		;4ccc   ; ...C50C = 1: arriba
	ld (0c50ch),a		;4cce
L_4CD1:
	ld a,(hl)			;4cd1   ; Y -= C
	sub d			;4cd2   ; Y - D
	ld (hl),a			;4cd3
	inc hl			;4cd4   ; al siguiente
	inc hl			;4cd5
	inc hl			;4cd6
	inc hl			;4cd7
	djnz L_4CD1		;4cd8
L_4CDA:
	ld bc,(0c2bch)		;4cda   ; ahora la X
	ld hl,(0c2beh)		;4cde
	inc hl			;4ce1   ; HL = la X del primero
	ld a,b			;4ce2   ; cuanto en X
	or a			;4ce3
	jp z,L_4D2A		;4ce4
	bit 7,a		;4ce7
	jr nz,L_4D0C		;4ce9   ; bit 7: a la izquierda
	ld d,a			;4ceb
	ld a,(0c2b9h)		;4cec
	ld b,a			;4cef
	ld a,(hl)			;4cf0   ; a la derecha: pasa de F0h
	bit 7,a		;4cf1
	jr z,L_4D01		;4cf3
	and 07fh		;4cf5   ; X >= F0h...
	cp 070h		;4cf7
	jp c,L_4D01		;4cf9
	ld a,004h		;4cfc   ; ...C50C = 4: derecha
	ld (0c50ch),a		;4cfe
L_4D01:
	ld a,(hl)			;4d01   ; X += B
	add a,d			;4d02   ; X + D
	ld (hl),a			;4d03
	inc hl			;4d04
	inc hl			;4d05
	inc hl			;4d06
	inc hl			;4d07
	djnz L_4D01		;4d08
	jr L_4D2A		;4d0a
L_4D0C:
	and 07fh		;4d0c   ; D = cuanto
	ld d,a			;4d0e
	ld a,(0c2b9h)		;4d0f
	ld b,a			;4d12
	ld a,(hl)			;4d13   ; a la izquierda: X por debajo de 4
	bit 7,a		;4d14
	jr nz,L_4D21		;4d16
	cp 004h		;4d18   ; X < 4...
	jr nc,L_4D21		;4d1a
	ld a,003h		;4d1c   ; ...C50C = 3: izquierda
	ld (0c50ch),a		;4d1e
L_4D21:
	ld a,(hl)			;4d21   ; X -= B
	sub d			;4d22   ; X - D
	ld (hl),a			;4d23
	inc hl			;4d24
	inc hl			;4d25
	inc hl			;4d26
	inc hl			;4d27
	djnz L_4D21		;4d28
L_4D2A:
	ld a,(0c50ch)		;4d2a   ; con borde, A = FFh
	or a			;4d2d
	jr z,L_4D32		;4d2e
	ld a,0ffh		;4d30
L_4D32:
	pop hl			;4d32
	pop de			;4d33
	pop bc			;4d34
	ret			;4d35

; ----------------------------------------------------------------------
; Rellena la tabla de sprites IX: A>>4 sprites en (E, D) = BC y A&15 en el DE de la llamada,
; cada uno con el patron H, H+4, H+8... (16x16: de 4 en 4).
; ----------------------------------------------------------------------
coloca_sprites:
	push af			;4d36
	push de			;4d37
	srl a		;4d38   ; A>>4: los de la primera fila
	srl a		;4d3a
	srl a		;4d3c
	srl a		;4d3e
	cp 000h		;4d40
	jr z,L_4D55		;4d42   ; ninguno
	push bc			;4d44   ; DE = BC: Y en E, X en D
	pop de			;4d45
	ld b,a			;4d46
L_4D47:
	ld (ix+000h),e		;4d47   ; Y
	ld (ix+001h),d		;4d4a   ; X
	ld (ix+002h),h		;4d4d   ; patron
	call siguiente_sprite		;4d50   ; el siguiente
	djnz L_4D47		;4d53
L_4D55:
	pop de			;4d55
	pop af			;4d56
	and 00fh		;4d57   ; A&15: los de la segunda fila, en el DE de la llamada
	or a			;4d59
	ret z			;4d5a
	ld b,a			;4d5b
L_4D5C:
	ld (ix+000h),e		;4d5c   ; Y
	ld (ix+001h),d		;4d5f   ; X
	ld (ix+002h),h		;4d62   ; patron
	call siguiente_sprite		;4d65   ; el siguiente
	djnz L_4D5C		;4d68
	ret			;4d6a
siguiente_sprite:
	inc ix		;4d6b   ; IX al sprite siguiente y H al patron siguiente (+4)
	inc ix		;4d6d   ; 4 bytes por sprite
	inc ix		;4d6f
	inc ix		;4d71
	inc h			;4d73   ; 4 patrones de 8x8 por sprite de 16x16
	inc h			;4d74
	inc h			;4d75
	inc h			;4d76
	ret			;4d77
sin_sprites:
	call con_interrupcion_vdp		;4d78   ; los 32 sprites fuera (Y = D8h) en las dos tablas, C22C y la copia C19C
	ld a,0d8h		;4d7b   ; D8h: el VDP no pinta sprites desde este
	ld b,020h		;4d7d   ; 32 sprites
	ld de,00004h		;4d7f
	ld ix,0c22ch		;4d82
	ld iy,0c19ch		;4d86
	jr L_4D9E		;4d8a
sin_sprites_menos_lupin:
	call con_interrupcion_vdp		;4d8c   ; los 28 sprites desde el 4 (C23C/C1B0) fuera: los de Lupin se quedan
	ld a,0d8h		;4d8f   ; D8h
	ld b,01ch		;4d91   ; 28 sprites (los 4 de Lupin no)
	ld de,00004h		;4d93
	ld ix,0c23ch		;4d96
	ld iy,0c1b0h		;4d9a
L_4D9E:
	ld (ix+000h),a		;4d9e   ; Y = D8h en las dos tablas
	ld (iy+000h),a		;4da1
	add iy,de		;4da4
	add ix,de		;4da6
	djnz L_4D9E		;4da8   ; todos
	call sin_interrupcion_vdp		;4daa   ; vuelve la interrupcion del VDP
	ret			;4dad

; ----------------------------------------------------------------------
; Lo hace la interrupcion si C50D: pasa la tabla de sprites de C22C a C19C (los ocultos, Y = D8h,
; como EFh) y la manda a la VRAM. Con E1CB o E1CC los 8 de Lupin parpadean: 4 cuadros de cada 8.
; ----------------------------------------------------------------------
copia_sprites:
	ld a,(0c50dh)		;4dae   ; C50D: copiar sprites
	or a			;4db1
	ret z			;4db2   ; no: nada
L_4DB3:
	ld b,008h		;4db3   ; los 8 sprites de Lupin
	ld ix,0c22ch		;4db5   ; la tabla de trabajo
	ld iy,0c19ch		;4db9   ; la copia que va a la VRAM
	ld a,(0e1cbh)		;4dbd   ; E1CB / E1CC: Lupin parpadea
	or a			;4dc0
	jr nz,L_4DC9		;4dc1
	ld a,(0e1cch)		;4dc3   ; o E1CC
	or a			;4dc6
	jr z,L_4DD8		;4dc7   ; sin parpadeo, C = 0
L_4DC9:
	ld a,(0c2afh)		;4dc9   ; C2AF: contador de 8 cuadros; C = 1 en la mitad
	inc a			;4dcc   ; cuenta 0-7...
	and 007h		;4dcd
	ld (0c2afh),a		;4dcf
	and 004h		;4dd2   ; ...y C = 1 en la mitad (4-7)
	srl a		;4dd4
	srl a		;4dd6
L_4DD8:
	ld c,a			;4dd8
	call copia_atributos		;4dd9   ; los de Lupin (escondidos si C)
	ld b,018h		;4ddc   ; los otros 24, siempre
	ld c,000h		;4dde
	call copia_atributos		;4de0   ; los demas, siempre visibles
	ld hl,(0c187h)		;4de3   ; la tabla de atributos de la VRAM (C187)
	call 00171h		;4de6   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld hl,0c19ch		;4de9   ; desde la copia
	ld b,080h		;4dec   ; 128 bytes de golpe
	ld a,(00007h)		;4dee
	ld c,a			;4df1
	otir		;4df2   ; 128 bytes a la VRAM
	ret			;4df4
copia_atributos:
	ld de,00004h		;4df5   ; Y, X y patron de cada uno; con C (o Y = D8h), Y = EFh: no se ve
L_4DF8:
	ld a,(ix+000h)		;4df8   ; la Y
	cp 0d8h		;4dfb
	jr z,L_4E12		;4dfd   ; sin sprite: oculto
	ld (iy+000h),a		;4dff   ; Y...
	ld a,(ix+001h)		;4e02
	ld (iy+001h),a		;4e05   ; ...X...
	ld a,(ix+002h)		;4e08
	ld (iy+002h),a		;4e0b   ; ...patron
	ld a,c			;4e0e
	or a			;4e0f   ; C: oculto (parpadeo)
	jr z,L_4E17		;4e10
L_4E12:
	ld a,0efh		;4e12   ; Y = EFh: debajo de la pantalla
	ld (iy+000h),a		;4e14
L_4E17:
	add iy,de		;4e17   ; al siguiente
	add ix,de		;4e19
	djnz L_4DF8		;4e1b
	ret			;4e1d

; ----------------------------------------------------------------------
; Entra en una habitacion. A dice por donde (tabla de detras): 0 al empezar la fase, 1 arriba,
; 2 abajo, 3 izquierda, 4 derecha (se mueve en la rejilla de la fase), 5 y 6 a habitaciones
; fijas. Con E1A3 va a la 1 de la fase 1. Encola las tareas de la habitacion (p01:674F, Lupin,
; y p00:4748, los choques) y deja la interrupcion solo con musica mientras pinta.
; ----------------------------------------------------------------------
entra_en_habitacion:
	push af			;4e1e
	ld a,(0e1a3h)		;4e1f   ; E1A3: a la habitacion 1 de la fase 1 (p00:4F52)
	or a			;4e22
	jp nz,habitacion_1_fase_1		;4e23   ; E1A3: la habitacion 1 de la fase 1
	call vacia_cola		;4e26   ; cola nueva con las dos tareas fijas
	di			;4e29
	ld hl,0674fh		;4e2a   ; la tarea de Lupin (p01:674F)
	call encola_tarea		;4e2d
	ld hl,04748h		;4e30   ; la de los choques (p00:4748)
	call encola_tarea		;4e33
	ei			;4e36
	xor a			;4e37   ; el color 0 = verde 7
	ld de,00700h		;4e38
	call pon_color		;4e3b
	call sin_sprites_menos_lupin		;4e3e   ; fuera los sprites menos los de Lupin
	ld a,0d8h		;4e41   ; y los dos de C2A4/C2A8
	ld (0c2a4h),a		;4e43   ; los sprites de C2A4 y C2A8 fuera
	ld (0c2a8h),a		;4e46
	call L_4DB3		;4e49   ; la tabla a la VRAM
	ld a,002h		;4e4c   ; C183 = 2: la interrupcion, solo musica
	ld (0c183h),a		;4e4e
	pop af			;4e51   ; A: por donde se entra
	call salta_por_tabla		;4e52   ; por la tabla de detras segun A

; ----------------------------------------------------------------------
; DATOS tabla_4E55: Tabla en linea de 7 saltos (call de p00:4E52): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x4e55..0x4e63  (14 bytes)
DATA_tabla_4E55:
	defb 063h,04eh,0d8h,04eh,0e4h,04eh,001h,04fh,00dh,04fh,027h,04fh,043h,04fh	; 4e55  cN.N.N.O.O'OCO

; ======================================================================
; CODIGO 0x4e63..0x51d2  (879 bytes)
; ======================================================================


empieza_fase:
	call pinta_fase		;4e63   ; el numero de la fase en el marcador (p00:599F)
	ld a,(0dab1h)		;4e66   ; la paleta de la fase: E590 + 32*(fase-1)
	ld hl,00000h		;4e69   ; (fase-1)*32
	ld de,00020h		;4e6c
	ld b,a			;4e6f
L_4E70:
	add hl,de			;4e70
	djnz L_4E70		;4e71
	xor a			;4e73
	sbc hl,de		;4e74
	push hl			;4e76
	pop de			;4e77
	ld hl,0e590h		;4e78   ; + E590
	add hl,de			;4e7b
	ld b,010h		;4e7c   ; 16 colores
	ld d,000h		;4e7e
L_4E80:
	ld a,(hl)			;4e80   ; RB
	inc hl			;4e81
	ld e,(hl)			;4e82   ; G
	inc hl			;4e83
	call pon_color		;4e84   ; SETPLT del color D
	inc d			;4e87
	djnz L_4E80		;4e88
	ld a,(0dab1h)		;4e8a   ; la ficha de la fase (tabla E4E0)
	dec a			;4e8d   ; (fase-1)*2
	add a,a			;4e8e
	ld b,000h		;4e8f
	ld c,a			;4e91
	ld hl,0e4e0h		;4e92   ; la tabla de fichas
	add hl,bc			;4e95
	ld c,(hl)			;4e96   ; HL = la ficha
	inc hl			;4e97
	ld b,(hl)			;4e98
	ld h,b			;4e99
	ld l,c			;4e9a
	ld a,(hl)			;4e9b   ; DAB4 = su banco
	ld (0dab4h),a		;4e9c
	inc hl			;4e9f   ; columnas<<4 | filas
	ld a,(hl)			;4ea0   ; DAB6 = filas de la rejilla
	and 00fh		;4ea1
	ld (0dab6h),a		;4ea3
	ld a,(hl)			;4ea6   ; DAB5 = columnas (15 quiere decir 1Dh)
	srl a		;4ea7
	srl a		;4ea9
	srl a		;4eab
	srl a		;4ead
	cp 00fh		;4eaf   ; 15 columnas quiere decir 29
	jr nz,L_4EB5		;4eb1
	ld a,01dh		;4eb3
L_4EB5:
	ld (0dab5h),a		;4eb5
	inc hl			;4eb8   ; columna<<4 | fila de salida
	ld a,(hl)			;4eb9   ; DAB8/DABB = fila de salida
	and 00fh		;4eba
	ld (0dab8h),a		;4ebc
	ld (0dabbh),a		;4ebf
	ld a,(hl)			;4ec2   ; DAB7/DABA = columna de salida
	srl a		;4ec3
	srl a		;4ec5
	srl a		;4ec7
	srl a		;4ec9
	ld (0dab7h),a		;4ecb
	ld (0dabah),a		;4ece
	inc hl			;4ed1   ; DAB2 = la rejilla de habitaciones
	ld (0dab2h),hl		;4ed2   ; DAB2 = la rejilla (detras)
	jp busca_habitacion		;4ed5
sube_habitacion:
	call guarda_columna		;4ed8   ; guarda la columna; la fila de arriba (si no es la 1)
	ld a,(0dab8h)		;4edb   ; la fila
	dec a			;4ede
	jp z,L_4FBD		;4edf   ; la 1: no se sube
	jr L_4EFB		;4ee2
baja_habitacion:
	ld a,(0dab7h)		;4ee4   ; la fila de abajo (si no es la ultima)
	ld (0dabah),a		;4ee7
	ld a,(0dab6h)		;4eea   ; cuantas filas
	ld b,a			;4eed
	ld a,(0dab8h)		;4eee
	ld (0dabbh),a		;4ef1
	inc a			;4ef4
	cp b			;4ef5   ; la ultima...
	jr z,L_4EFB		;4ef6
	jp nc,L_4FBD		;4ef8   ; ...pasada: no se baja
L_4EFB:
	ld (0dab8h),a		;4efb   ; DAB8 = la fila nueva
	jp busca_habitacion		;4efe
habitacion_izquierda:
	call guarda_columna		;4f01   ; la columna de la izquierda (si no es la 1)
	ld a,(0dab7h)		;4f04   ; la columna
	dec a			;4f07
	jp z,L_4FBD		;4f08   ; la 1: no se va
	jr L_4F21		;4f0b
habitacion_derecha:
	call guarda_fila		;4f0d   ; la columna de la derecha (si no es la ultima)
	ld a,(0dab5h)		;4f10   ; cuantas columnas
	ld b,a			;4f13
	ld a,(0dab7h)		;4f14
	ld (0dabah),a		;4f17
	inc a			;4f1a
	cp b			;4f1b
	jr z,L_4F21		;4f1c
	jp nc,L_4FBD		;4f1e   ; pasada: no se va
L_4F21:
	ld (0dab7h),a		;4f21   ; DAB7 = la columna nueva
	jp busca_habitacion		;4f24
habitacion_1F:
	call 09b71h		;4f27   ; calla y suena el 4; la habitacion 20h con E1A1, si no 1Fh + (E1CD & 1)
	ld a,004h		;4f2a   ; el sonido 4
	call suena		;4f2c
	ld a,(0e1a1h)		;4f2f   ; E1A1: la 20h
	or a			;4f32
	jr z,L_4F39		;4f33
	ld a,020h		;4f35
	jr L_4F4C		;4f37
L_4F39:
	ld b,01fh		;4f39   ; si no, 1Fh...
	ld a,(0e1cdh)		;4f3b
	and 001h		;4f3e   ; ...+ el bit 0 de E1CD
	add a,b			;4f40
	jr L_4F4C		;4f41
habitacion_7:
	call 09b71h		;4f43   ; calla, la musica 0 y la habitacion 7
	xor a			;4f46
	call suena		;4f47   ; la musica 0
	ld a,007h		;4f4a   ; la habitacion 7
L_4F4C:
	ld (0dab9h),a		;4f4c
	jp pinta_habitacion		;4f4f
habitacion_1_fase_1:
	pop af			;4f52
	ld a,001h		;4f53   ; la habitacion 1 del banco 6 (fase 1)...
	ld (0dab9h),a		;4f55   ; DAB9 = 1
	ld a,006h		;4f58   ; DAB4 = 6: el banco de la fase 1
	ld (0dab4h),a		;4f5a
	ld hl,0e590h		;4f5d   ; ...con la paleta de la fase 1
	ld b,010h		;4f60   ; 16 colores
	ld d,000h		;4f62
L_4F64:
	ld a,(hl)			;4f64
	inc hl			;4f65
	ld e,(hl)			;4f66
	inc hl			;4f67
	call pon_color		;4f68   ; SETPLT
	inc d			;4f6b
	djnz L_4F64		;4f6c
	jp pinta_habitacion		;4f6e

; ----------------------------------------------------------------------
; La habitacion de la fila DAB8 y columna DAB7 de la rejilla: FF es pared (no se mueve: vuelve
; lo de antes, p00:4FB1, A = 1); con el bit 7 es un paso: a la columna 5, habitacion 4 (bit 0 a 0)
; o a la columna 2, habitacion 1 (bit 0 a 1).
; ----------------------------------------------------------------------
busca_habitacion:
	ld a,(0dab8h)		;4f71   ; (fila-1) * columnas...
	dec a			;4f74   ; fila 1: sin filas de antes
	jr z,L_4F80		;4f75
	ld b,a			;4f77
	ld a,(0dab5h)		;4f78
	ld c,a			;4f7b
	xor a			;4f7c
L_4F7D:
	add a,c			;4f7d   ; (fila-1)*columnas
	djnz L_4F7D		;4f7e
L_4F80:
	ld b,a			;4f80
	ld a,(0dab7h)		;4f81   ; ...+ columna-1
	dec a			;4f84
	add a,b			;4f85   ; + columna-1
	ld b,000h		;4f86
	ld c,a			;4f88
	ld hl,(0dab2h)		;4f89   ; en la rejilla
	add hl,bc			;4f8c
	ld a,(hl)			;4f8d   ; la habitacion
	cp 0ffh		;4f8e   ; FF: pared
	jr z,no_se_mueve		;4f90   ; FF: pared
	bit 7,a		;4f92   ; bit 7: un paso
	jr z,L_4FAC		;4f94   ; sin el bit 7: una habitacion normal
	and 001h		;4f96
	bit 0,a		;4f98
	jr nz,L_4FA5		;4f9a
	ld a,005h		;4f9c   ; columna 5...
	ld (0dab7h),a		;4f9e
	ld a,004h		;4fa1   ; ...habitacion 4
	jr L_4FAC		;4fa3
L_4FA5:
	ld a,002h		;4fa5   ; columna 2...
	ld (0dab7h),a		;4fa7
	ld a,001h		;4faa   ; ...habitacion 1
L_4FAC:
	ld (0dab9h),a		;4fac   ; DAB9 = la habitacion, y a pintarla
	jr pinta_habitacion		;4faf
no_se_mueve:
	ld a,(0dabbh)		;4fb1   ; repone fila y columna y vuelve con A = 1
	ld (0dab8h),a		;4fb4   ; la fila de antes
	ld a,(0dabah)		;4fb7   ; la columna de antes
	ld (0dab7h),a		;4fba
L_4FBD:
	ld a,001h		;4fbd   ; A = 1: no se ha movido
	ret			;4fbf
guarda_columna:
	ld a,(0dab7h)		;4fc0
	ld (0dabah),a		;4fc3   ; DABA = la columna, por si hay que volver
guarda_fila:
	ld a,(0dab8h)		;4fc6
	ld (0dabbh),a		;4fc9   ; DABB = la fila
	ret			;4fcc
losetas_de_fase:
	ld hl,(0a000h)		;4fcd   ; DABC = (A000): las losetas del banco de la fase
	ld (0dabch),hl		;4fd0
	ret			;4fd3

; ----------------------------------------------------------------------
; Pinta la habitacion DAB9 del banco DAB4 (las de 1Fh en adelante: losetas del banco 11 y mapa
; del 10): descomprime el mapa a DB42 y lo pinta loseta a loseta; luego la lista de la
; habitacion (objetos a DA61 y el mapa de durezas encima de DB42). Formatos en tools/formatos.py.
; ----------------------------------------------------------------------
pinta_habitacion:
	ld a,(0dab9h)		;4fd4
	cp 01fh		;4fd7   ; desde 1Fh...
	jr c,L_4FEA		;4fd9
	ld a,00bh		;4fdb   ; las losetas del banco 11...
	call cambia_banco		;4fdd   ; ...el banco 11 (sus losetas)
	call losetas_de_fase		;4fe0
	ld a,00ah		;4fe3   ; ...y los mapas del 10
	call cambia_banco		;4fe5   ; y el banco 10 (sus mapas)
	jr L_4FF3		;4fe8
L_4FEA:
	ld a,(0dab4h)		;4fea
	call cambia_banco		;4fed   ; el banco de la fase
	call losetas_de_fase		;4ff0
L_4FF3:
	ld hl,(0a002h)		;4ff3   ; DA5D = la tabla de listas
	ld (0da5dh),hl		;4ff6   ; DA5D = la tabla de listas (A002)
	ld a,(0dab9h)		;4ff9   ; el mapa de la habitacion (A004 + 2*DAB9)
	add a,a			;4ffc   ; habitacion*2
	ld b,000h		;4ffd
	ld c,a			;4fff
	ld ix,0a004h		;5000
	add ix,bc		;5004
	ld l,(ix+000h)		;5006   ; el mapa
	ld h,(ix+001h)		;5009
	ld (0dabeh),hl		;500c   ; DABE = el mapa
	ld hl,0db42h		;500f   ; a DB42
	ld ix,(0dabeh)		;5012
L_5016:
	ld a,(ix+000h)		;5016   ; EF: se acabo
	cp 0efh		;5019   ; EF: fin
	jp z,L_505E		;501b
	bit 7,a		;501e   ; 00-7F: una loseta
	jr z,L_5037		;5020   ; bit 7 a 0: una loseta
	bit 6,a		;5022
	jr nz,L_503D		;5024   ; bit 6: secuencia
	and 03fh		;5026   ; 80-BF: (n&3F)+1 veces la siguiente
	ld b,a			;5028   ; n&3F + 1 veces...
	inc b			;5029
	inc ix		;502a
	ld a,(ix+000h)		;502c   ; ...la siguiente
L_502F:
	ld (hl),a			;502f
	inc hl			;5030
	djnz L_502F		;5031
	inc ix		;5033
	jr L_5016		;5035
L_5037:
	ld (hl),a			;5037   ; la loseta
	inc hl			;5038
	inc ix		;5039
	jr L_5016		;503b
L_503D:
	and 03fh		;503d   ; C0-FF: (n&3F)+1 veces la secuencia hasta FF
	ld b,a			;503f   ; n&3F + 1 veces...
	inc b			;5040
	inc ix		;5041
	push ix		;5043   ; ...desde aqui...
L_5045:
	pop ix		;5045
	push ix		;5047
L_5049:
	ld a,(ix+000h)		;5049   ; ...hasta FF
	cp 0ffh		;504c
	jr z,L_5056		;504e
	ld (hl),a			;5050
	inc ix		;5051
	inc hl			;5053
	jr L_5049		;5054
L_5056:
	djnz L_5045		;5056   ; otra vuelta
	pop bc			;5058
	inc ix		;5059   ; detras del FF
	jp L_5016		;505b
L_505E:
	ld a,(0dab9h)		;505e
	cp 01fh		;5061   ; desde 1Fh: el banco 11
	jr c,L_506A		;5063
	ld a,00bh		;5065
	call cambia_banco		;5067
L_506A:
	ld bc,00a08h		;506a   ; R10 = 8...
	call 00047h		;506d   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0e399h)		;5070   ; E399: el color 0 a negro
	or a			;5073   ; E399
	jr z,L_507D		;5074
	xor a			;5076
	ld de,00700h		;5077   ; el color 0 a negro
	call pon_color		;507a
L_507D:
	ld a,002h		;507d   ; C183 = 2: solo musica mientras pinta
	ld (0c183h),a		;507f   ; C183 = 2
	call apaga_pantalla		;5082   ; apaga mientras pinta
	ld b,016h		;5085   ; 22 filas de 32 losetas desde 1200h (la linea 36)
	ld hl,01200h		;5087   ; desde la linea 36 (1200h)
	ld iy,0db42h		;508a   ; el mapa de DB42
L_508E:
	ld c,020h		;508e   ; 32 losetas por fila
L_5090:
	ld a,(iy+000h)		;5090   ; la loseta
	bit 7,a		;5093   ; C0h-FFh (bits 7 y 6): losetas del banco 3 (33h + n & 3)
	jr z,L_50C4		;5095   ; bit 7 a 0: de la fase
	bit 6,a		;5097
	jr z,L_50C4		;5099   ; bit 6 a 0: de la fase
	and 003h		;509b   ; n & 3...
	add a,033h		;509d   ; ...las 33h-36h del banco 3
	push hl			;509f
	push af			;50a0
	ld a,003h		;50a1
	call cambia_banco		;50a3
	pop af			;50a6
	ld hl,(0dabch)		;50a7   ; guarda DABC
	ld (0df4fh),hl		;50aa
	call losetas_banco_3		;50ad   ; las losetas del banco 3
	pop hl			;50b0
	call pinta_loseta		;50b1   ; la pinta
	push hl			;50b4
	ld hl,(0df4fh)		;50b5   ; DABC como estaba
	ld (0dabch),hl		;50b8
	pop hl			;50bb
	ld a,(0dab4h)		;50bc
	call cambia_banco		;50bf   ; el banco de la fase
	jr L_50C7		;50c2
L_50C4:
	call pinta_loseta		;50c4   ; las demas, del banco de la fase
L_50C7:
	inc iy		;50c7   ; la loseta siguiente del mapa
	dec c			;50c9   ; 32 por fila
	jr nz,L_5090		;50ca
	ld de,00380h		;50cc   ; la fila siguiente
	add hl,de			;50cf   ; la fila siguiente de la VRAM
	djnz L_508E		;50d0   ; 22 filas
	ld a,(0e1a3h)		;50d2   ; E1A3: sin la lista
	or a			;50d5
	ret nz			;50d6   ; E1A3: sin lista, se acaba aqui
	call enciende_pantalla		;50d7   ; enciende la pantalla
	ld a,001h		;50da
	ld (0c183h),a		;50dc   ; C183 = 1
	ld bc,00808h		;50df   ; R8 = 8
	call 00047h		;50e2   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0dab9h)		;50e5
	cp 01fh		;50e8   ; desde 1Fh, el banco 10
	jr nc,L_50F1		;50ea
	ld a,(0dab4h)		;50ec
	jr L_50F3		;50ef
L_50F1:
	ld a,00ah		;50f1
L_50F3:
	call cambia_banco		;50f3
	ld a,(0dab9h)		;50f6   ; la lista de la habitacion
	add a,a			;50f9   ; habitacion*2
	ld e,a			;50fa
	ld d,000h		;50fb
	ld hl,(0a002h)		;50fd   ; en la tabla de listas
	add hl,de			;5100
	ld e,(hl)			;5101   ; la lista
	inc hl			;5102
	ld d,(hl)			;5103
	ld a,(de)			;5104   ; n objetos
	inc de			;5105   ; detras del numero
	ld h,d			;5106
	ld l,e			;5107
	ld (0da5fh),a		;5108   ; DA5F = cuantos objetos
	call lista_habitacion		;510b   ; a DA61 y el RLE a DB42 (p00:5115)
	ld a,001h		;510e
	ld (0c183h),a		;5110   ; C183 = 1
	xor a			;5113   ; A = 0: pintada
	ret			;5114
lista_habitacion:
	push hl			;5115   ; 3n bytes de objetos a DA61
	push af			;5116
	ld c,a			;5117   ; 3*n bytes
	add a,a			;5118
	add a,c			;5119
	ld c,a			;511a
	ld b,000h		;511b
	ld de,0da61h		;511d   ; a DA61
	ldir		;5120
	pop af			;5122
	pop hl			;5123
	ld e,a			;5124   ; detras, el RLE: 00-7F el byte, 80+n n veces el siguiente, FF fin
	add a,a			;5125   ; detras de las fichas
	add a,e			;5126
	ld d,000h		;5127
	ld e,a			;5129
	add hl,de			;512a
	ld de,0db42h		;512b   ; sobre el mapa de DB42
L_512E:
	ld a,(hl)			;512e   ; un byte
	cp 0ffh		;512f   ; FF: fin
	jr z,L_5148		;5131
	bit 7,a		;5133
	jr nz,L_513C		;5135   ; 80+n: racha
	ld (de),a			;5137   ; el byte tal cual
	inc hl			;5138
	inc de			;5139
	jr L_512E		;513a
L_513C:
	and 07fh		;513c   ; n veces...
	ld b,a			;513e
	inc hl			;513f
	ld a,(hl)			;5140   ; ...el siguiente
L_5141:
	ld (de),a			;5141
	inc de			;5142
	djnz L_5141		;5143
	inc hl			;5145
	jr L_512E		;5146
L_5148:
	ld hl,0da8eh		;5148   ; limpia DA8E-DAAD
	ld bc,00020h		;514b   ; 32 bytes
	call limpia		;514e   ; limpia DA8E-DAAD: las marcas de tareas en marcha
	ld hl,0e3e2h		;5151   ; E3E2-E3E9 (choques) y C2B1-C2B8 (casillas de enemigos) a 0
	ld bc,00008h		;5154   ; los 8 resultados de los choques
	call limpia		;5157
	ld hl,0c2b1h		;515a
	ld bc,00008h		;515d   ; las 8 casillas de enemigos
	call limpia		;5160
	xor a			;5163   ; a 0 las variables de los objetos de la habitacion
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
	ld a,001h		;5194   ; DABC = 1
	ld (0dabch),a		;5196   ; DABC = 1
	ld a,(0da5fh)		;5199   ; los DA5F objetos de la lista (3 bytes: tipo, D, E)...
	ld b,a			;519c   ; cuantos
	ld hl,0da61h		;519d   ; desde la primera ficha
L_51A0:
	ld a,(hl)			;51a0   ; el tipo...
	inc hl			;51a1
	ld d,(hl)			;51a2   ; ...D...
	inc hl			;51a3
	ld e,(hl)			;51a4   ; ...E
	inc hl			;51a5
	push hl			;51a6
	push bc			;51a7
	call pon_objeto		;51a8   ; ...cada uno por su tipo (p00:51CF)
	pop bc			;51ab
	pop hl			;51ac
	djnz L_51A0		;51ad   ; la siguiente
	ld a,(0dab9h)		;51af   ; habitaciones de menos de 1Fh: su marca en E289 + 8*hab...
	cp 01fh		;51b2   ; de 1Fh en adelante no
	jr nc,L_51C1		;51b4
	call marcas_habitacion		;51b6
	ld a,(hl)			;51b9   ; la marca de la habitacion
	cp 002h		;51ba   ; ...de 2 pasa a 1
	jr nz,L_51C1		;51bc
	ld a,001h		;51be
	ld (hl),a			;51c0
L_51C1:
	ld a,(0dab9h)		;51c1   ; la habitacion 11h: E312 = 0
	cp 011h		;51c4   ; la 11h
	jr nz,L_51CC		;51c6
	xor a			;51c8
	ld (0e312h),a		;51c9
L_51CC:
	jp tapa_cogidos		;51cc   ; tapa los objetos de E269 con su byte a 0 (p00:5558)

; ----------------------------------------------------------------------
; Pone en marcha el objeto de tipo A (0-29, tabla de detras) en DE (D y E de la lista): casi
; todos guardan DE en sus variables, marcan su casilla en DA8E-DAAD y encolan su tarea (la que
; lo mueve cada cuadro). Si la tarea ya esta en marcha solo guardan la segunda posicion.
; ----------------------------------------------------------------------
pon_objeto:
	call salta_por_tabla		;51cf   ; por el tipo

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


objeto_tipo_0:
	ld a,d			;520e   ; tipo 0: E1A2 = D; tarea p02:8E86
	ld (0e1a2h),a		;520f   ; E1A2 = D
	di			;5212   ; sin interrupciones mientras se toca la cola
	ld hl,08e86h		;5213   ; su tarea: p02:8E86
	call encola_tarea		;5216   ; a la cola
	ei			;5219
	ret			;521a
objeto_tipo_1:
	ld (0e1d8h),de		;521b   ; tipo 1: tarea p01:7661, DA8E
	di			;521f   ; sin interrupciones mientras se toca la cola
	ld hl,07661h		;5220   ; su tarea: p01:7661
	call encola_tarea		;5223   ; a la cola
	ei			;5226
	ld a,001h		;5227
	ld (0da8eh),a		;5229   ; DA8E = 1: la tarea en marcha
	ret			;522c
objeto_tipo_2:
	ld a,(0da90h)		;522d   ; tipo 2: tarea p01:78CE (DA90); si ya esta, la segunda posicion E1E9
	or a			;5230
	jr z,L_5238		;5231
	ld (0e1e9h),de		;5233   ; la posicion (D, E) en E1E9
	ret			;5237
L_5238:
	ld (0e1e7h),de		;5238   ; la posicion (D, E) en E1E7
	di			;523c   ; sin interrupciones mientras se toca la cola
	ld hl,078ceh		;523d   ; su tarea: p01:78CE
	call encola_tarea		;5240   ; a la cola
	ei			;5243
	ld a,001h		;5244
	ld (0da90h),a		;5246   ; DA90 = 1: la tarea en marcha
	ret			;5249
objeto_tipo_3:
	ld a,(0da92h)		;524a   ; tipo 3: tarea p01:7A86 (DA92); si ya esta, E1F9
	or a			;524d
	jr z,L_5255		;524e
	ld (0e1f9h),de		;5250   ; la posicion (D, E) en E1F9
	ret			;5254
L_5255:
	ld (0e1f7h),de		;5255   ; la posicion (D, E) en E1F7
	di			;5259   ; sin interrupciones mientras se toca la cola
	ld hl,07a86h		;525a   ; su tarea: p01:7A86
	call encola_tarea		;525d   ; a la cola
	ei			;5260
	ld a,001h		;5261
	ld (0da92h),a		;5263   ; DA92 = 1: la tarea en marcha
	ret			;5266
objeto_tipo_4:
	ld a,(0da94h)		;5267   ; tipo 4: tarea p01:7B98 (DA94); si ya esta, E224
	or a			;526a
	jr z,L_5272		;526b
	ld (0e224h),de		;526d   ; la posicion (D, E) en E224
	ret			;5271
L_5272:
	ld (0e222h),de		;5272   ; la posicion (D, E) en E222
	ld a,001h		;5276
	ld (0da94h),a		;5278   ; DA94 = 1: la tarea en marcha
	di			;527b   ; sin interrupciones mientras se toca la cola
	ld hl,07b98h		;527c   ; su tarea: p01:7B98
	call encola_tarea		;527f   ; a la cola
	ei			;5282
	ret			;5283
objeto_tipo_5:
	ld (0e238h),de		;5284   ; tipo 5: tarea p01:7D67 (DA96)
	ld a,001h		;5288
	ld (0da96h),a		;528a   ; DA96 = 1: la tarea en marcha
	di			;528d   ; sin interrupciones mientras se toca la cola
	ld hl,07d67h		;528e   ; su tarea: p01:7D67
	call encola_tarea		;5291   ; a la cola
	ei			;5294
	ret			;5295
objeto_tipo_29:
	ld (0e240h),de		;5296   ; tipo 29: tarea p01:7EF2 (DAA1)
	ld a,001h		;529a
	ld (0daa1h),a		;529c   ; DAA1 = 1: la tarea en marcha
	di			;529f   ; sin interrupciones mientras se toca la cola
	ld hl,07ef2h		;52a0   ; su tarea: p01:7EF2
	call encola_tarea		;52a3   ; a la cola
	ei			;52a6
	ret			;52a7
objeto_tipo_6:
	ld a,(0da98h)		;52a8   ; tipo 6: tarea p02:810E (DA98); si ya esta, E1F9
	or a			;52ab
	jr z,L_52B3		;52ac
	ld (0e1f9h),de		;52ae   ; la posicion (D, E) en E1F9
	ret			;52b2
L_52B3:
	ld (0e1f7h),de		;52b3   ; la posicion (D, E) en E1F7
	ld a,001h		;52b7
	ld (0da98h),a		;52b9   ; DA98 = 1: la tarea en marcha
	di			;52bc   ; sin interrupciones mientras se toca la cola
	ld hl,0810eh		;52bd   ; su tarea: p02:810E
	call encola_tarea		;52c0   ; a la cola
	ei			;52c3
	ret			;52c4
objeto_tipo_7:
	ld a,(0c22dh)		;52c5   ; tipo 7: segun hacia donde mire Lupin (C22D bit 7), D = E0h o 08h; tarea p02:83AF (DA99)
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
	ld (0e22eh),de		;52d8   ; la posicion (D, E) en E22E
	ld (0e234h),de		;52dc   ; la posicion (D, E) en E234
	ld a,001h		;52e0
	ld (0da99h),a		;52e2   ; DA99 = 1: la tarea en marcha
	di			;52e5   ; sin interrupciones mientras se toca la cola
	ld hl,083afh		;52e6   ; su tarea: p02:83AF
	call encola_tarea		;52e9   ; a la cola
	ei			;52ec
	ret			;52ed
objeto_tipo_8_10:
	ld a,(0da9bh)		;52ee   ; tipos 8 y 10: tarea p02:865A (DA9B); si ya esta, E20D
	or a			;52f1
	jr z,L_52F9		;52f2
	ld (0e20dh),de		;52f4   ; la posicion (D, E) en E20D
	ret			;52f8
L_52F9:
	ld (0e20bh),de		;52f9   ; la posicion (D, E) en E20B
	ld a,001h		;52fd
	ld (0da9bh),a		;52ff   ; DA9B = 1: la tarea en marcha
	di			;5302   ; sin interrupciones mientras se toca la cola
	ld hl,0865ah		;5303   ; su tarea: p02:865A
	call encola_tarea		;5306   ; a la cola
	ei			;5309
	ret			;530a
objeto_tipo_9:
	ld a,(0da9dh)		;530b   ; tipo 9: tarea p02:897B (DA9D); si ya esta, E21B
	or a			;530e
	jr z,L_5316		;530f
	ld (0e21bh),de		;5311   ; la posicion (D, E) en E21B
	ret			;5315
L_5316:
	ld (0e219h),de		;5316   ; la posicion (D, E) en E219
	ld a,001h		;531a
	ld (0da9dh),a		;531c   ; DA9D = 1: la tarea en marcha
	di			;531f   ; sin interrupciones mientras se toca la cola
	ld hl,0897bh		;5320   ; su tarea: p02:897B
	call encola_tarea		;5323   ; a la cola
	ei			;5326
	ret			;5327
objeto_tipo_11:
	ld a,001h		;5328   ; tipo 11: tarea p02:8B26 (DAA1)
	ld (0daa1h),a		;532a   ; DAA1 = 1: la tarea en marcha
	xor a			;532d
	ld (0e393h),a		;532e
	di			;5331   ; sin interrupciones mientras se toca la cola
	ld hl,08b26h		;5332   ; su tarea: p02:8B26
	call encola_tarea		;5335   ; a la cola
	ei			;5338
	ret			;5339
objeto_tipo_12:
	ld a,001h		;533a   ; tipo 12: dos tareas, p02:8BFF y p02:999C (DA95, DAA2)
	ld (0da95h),a		;533c   ; DA95 = 1: la tarea en marcha
	ld (0daa2h),a		;533f
	di			;5342   ; sin interrupciones mientras se toca la cola
	ld hl,08bffh		;5343   ; su tarea: p02:8BFF
	call encola_tarea		;5346   ; a la cola
	ld hl,0999ch		;5349   ; su tarea: p02:999C
	call encola_tarea		;534c   ; a la cola
	ei			;534f
	ret			;5350
objeto_tipo_13:
	ld (0e38dh),de		;5351   ; tipo 13: tarea p02:985C con E38D
	di			;5355   ; sin interrupciones mientras se toca la cola
	ld hl,0985ch		;5356   ; su tarea: p02:985C
	call encola_tarea		;5359   ; a la cola
	ei			;535c
	ret			;535d
objeto_tipo_14:
	ld a,001h		;535e   ; tipo 14: tarea p02:9589 (DAA7)
	ld (0daa7h),a		;5360   ; DAA7 = 1: la tarea en marcha
	di			;5363   ; sin interrupciones mientras se toca la cola
	ld hl,09589h		;5364   ; su tarea: p02:9589
	call encola_tarea		;5367   ; a la cola
	ei			;536a
	ret			;536b
objeto_tipo_15:
	ld a,(0dab9h)		;536c   ; tipo 15: si ya se cogio en esta habitacion (E3B4+hab), solo tapado; si no, tarea p02:9204 (DAAC): balas
	ld c,a			;536f
	ld b,000h		;5370
	ld hl,0e3b4h		;5372   ; los objetos ya cogidos por habitacion (E3B4)
	add hl,bc			;5375
	ld a,(hl)			;5376
	or a			;5377
	jp nz,tapa_objeto		;5378   ; ya cogido: solo se tapa
	ld (0e3b2h),de		;537b   ; la posicion (D, E) en E3B2
	ld a,001h		;537f
	ld (0daach),a		;5381   ; DAAC = 1: la tarea en marcha
	di			;5384   ; sin interrupciones mientras se toca la cola
	ld hl,09204h		;5385   ; su tarea: p02:9204
	call encola_tarea		;5388   ; a la cola
	ei			;538b
	ret			;538c
objeto_tipo_16:
	ld a,001h		;538d   ; tipo 16: tarea p02:93C7 (DAA6)
	ld (0daa6h),a		;538f   ; DAA6 = 1: la tarea en marcha
	di			;5392   ; sin interrupciones mientras se toca la cola
	ld hl,093c7h		;5393   ; su tarea: p02:93C7
	call encola_tarea		;5396   ; a la cola
	ei			;5399
	ret			;539a
objeto_tipo_17:
	ld a,(0daa7h)		;539b   ; tipo 17: tarea p02:8EBF una vez (DAA7); cada uno apunta su DE en la lista de E252
	or a			;539e
	jr nz,L_53AE		;539f
	di			;53a1   ; sin interrupciones mientras se toca la cola
	ld hl,08ebfh		;53a2   ; su tarea: p02:8EBF
	call encola_tarea		;53a5   ; a la cola
	ei			;53a8
	ld a,001h		;53a9
	ld (0daa7h),a		;53ab   ; DAA7 = 1: la tarea en marcha
L_53AE:
	ld a,(0e252h)		;53ae   ; uno mas en la lista E252...
	inc a			;53b1
	ld (0e252h),a		;53b2
	add a,a			;53b5   ; ...su sitio 2n-1...
	dec a			;53b6
	ld hl,0e252h		;53b7   ; la lista de sitios E252 (2 bytes cada uno)
	ld c,a			;53ba
	ld b,000h		;53bb
	add hl,bc			;53bd
	ld (hl),d			;53be   ; ...= D, E
	inc hl			;53bf
	ld (hl),e			;53c0
	ret			;53c1
objeto_tipo_18:
	ld a,(0e1a1h)		;53c2   ; tipo 18: si no E1A1 ni el bit 0 de E1CD, tarea p02:9143 (DAA8)
	or a			;53c5
	jp nz,tapa_objeto		;53c6   ; ya cogido: solo se tapa
	ld a,(0e1cdh)		;53c9
	bit 0,a		;53cc
	jp nz,tapa_objeto		;53ce   ; ya cogido: solo se tapa
	ld (0e389h),de		;53d1   ; la posicion (D, E) en E389
	ld a,001h		;53d5
	ld (0daa8h),a		;53d7   ; DAA8 = 1: la tarea en marcha
	di			;53da   ; sin interrupciones mientras se toca la cola
	ld hl,09143h		;53db   ; su tarea: p02:9143
	call encola_tarea		;53de   ; a la cola
	ei			;53e1
	ret			;53e2
objeto_tipo_19:
	ld a,(0e1a1h)		;53e3   ; tipo 19: si no E1A1 ni el bit 1 de E1CD, tarea p02:916C (DAA9)
	or a			;53e6
	jp nz,tapa_objeto		;53e7   ; ya cogido: solo se tapa
	ld a,(0e1cdh)		;53ea
	bit 1,a		;53ed
	jp nz,tapa_objeto		;53ef   ; ya cogido: solo se tapa
	ld (0e38bh),de		;53f2   ; la posicion (D, E) en E38B
	ld a,001h		;53f6
	ld (0daa9h),a		;53f8   ; DAA9 = 1: la tarea en marcha
	di			;53fb   ; sin interrupciones mientras se toca la cola
	ld hl,0916ch		;53fc   ; su tarea: p02:916C
	call encola_tarea		;53ff   ; a la cola
	ei			;5402
	ret			;5403
objeto_tipo_20:
	ld hl,0e39ch		;5404   ; tipo 20: si no se cogio (E39C+hab), tarea p02:91B9 (DAAA): la cuerda o la bomba
	call ya_cogido		;5407   ; cogido en esta habitacion?
	or a			;540a
	jp nz,tapa_objeto		;540b   ; ya cogido: solo se tapa
	ld (0e39ah),de		;540e   ; la posicion (D, E) en E39A
	ld a,001h		;5412
	ld (0daaah),a		;5414   ; DAAA = 1: la tarea en marcha
	di			;5417   ; sin interrupciones mientras se toca la cola
	ld hl,091b9h		;5418   ; su tarea: p02:91B9
	call encola_tarea		;541b   ; a la cola
	ei			;541e
	ret			;541f
objeto_tipo_21:
	ld (0e3cah),de		;5420   ; tipo 21: tarea p02:949A (DAA7)
	ld (0e3cch),de		;5424   ; la posicion (D, E) en E3CC
	ld a,001h		;5428
	ld (0daa7h),a		;542a   ; DAA7 = 1: la tarea en marcha
	di			;542d   ; sin interrupciones mientras se toca la cola
	ld hl,0949ah		;542e   ; su tarea: p02:949A
	call encola_tarea		;5431   ; a la cola
	ei			;5434
	ret			;5435
objeto_tipo_22:
	ld hl,0e3a8h		;5436   ; tipo 22: si no se cogio (E3A8+hab), tarea p02:91DE (DAAB): la CUP a la LIFE
	call ya_cogido		;5439   ; cogido en esta habitacion?
	or a			;543c
	jp nz,tapa_objeto		;543d   ; ya cogido: solo se tapa
	ld (0e3a6h),de		;5440   ; la posicion (D, E) en E3A6
	ld a,001h		;5444
	ld (0daabh),a		;5446   ; DAAB = 1: la tarea en marcha
	di			;5449   ; sin interrupciones mientras se toca la cola
	ld hl,091deh		;544a   ; su tarea: p02:91DE
	call encola_tarea		;544d   ; a la cola
	ei			;5450
	ret			;5451
objeto_tipo_23:
	ld a,001h		;5452   ; tipo 23: tarea p02:97E8 (DAA5)
	ld (0daa5h),a		;5454   ; DAA5 = 1: la tarea en marcha
	di			;5457   ; sin interrupciones mientras se toca la cola
	ld hl,097e8h		;5458   ; su tarea: p02:97E8
	call encola_tarea		;545b   ; a la cola
	ei			;545e
	ret			;545f
objeto_tipo_24:
	ld hl,0e3c0h		;5460   ; tipo 24: si no se cogio (E3C0+hab), tarea p02:922A (DAAD)
	call ya_cogido		;5463   ; cogido en esta habitacion?
	or a			;5466
	jp nz,tapa_objeto		;5467   ; ya cogido: solo se tapa
	ld (0e3beh),de		;546a   ; la posicion (D, E) en E3BE
	ld a,001h		;546e
	ld (0daadh),a		;5470   ; DAAD = 1: la tarea en marcha
	di			;5473   ; sin interrupciones mientras se toca la cola
	ld hl,0922ah		;5474   ; su tarea: p02:922A
	call encola_tarea		;5477   ; a la cola
	ei			;547a
	ret			;547b
objeto_tipo_25:
	ld a,001h		;547c   ; tipo 25: tarea p02:9007 (DAA4)
	ld (0daa4h),a		;547e   ; DAA4 = 1: la tarea en marcha
	di			;5481   ; sin interrupciones mientras se toca la cola
	ld hl,09007h		;5482   ; su tarea: p02:9007
	call encola_tarea		;5485   ; a la cola
	ei			;5488
	ret			;5489
objeto_tipo_26:
	ld a,(0da97h)		;548a   ; tipo 26: tarea p02:90B5 una vez (DA97); cada uno apunta su DE en la lista de E269 y su marca en E289+8*hab
	or a			;548d
	jr nz,L_549D		;548e
	di			;5490   ; sin interrupciones mientras se toca la cola
	ld hl,090b5h		;5491   ; su tarea: p02:90B5
	call encola_tarea		;5494   ; a la cola
	ei			;5497
	ld a,001h		;5498
	ld (0da97h),a		;549a   ; DA97 = 1: la tarea en marcha
L_549D:
	ld a,(0e269h)		;549d   ; uno mas en la lista E269
	inc a			;54a0
	ld (0e269h),a		;54a1
	push af			;54a4
	add a,a			;54a5   ; su sitio 2n-1
	dec a			;54a6
	ld hl,0e269h		;54a7   ; la lista de sitios E269 (2 bytes cada uno)
	ld c,a			;54aa
	ld b,000h		;54ab
	add hl,bc			;54ad
	ld (hl),d			;54ae   ; = D, E
	inc hl			;54af
	ld (hl),e			;54b0
	call marcas_habitacion		;54b1   ; su marca en la habitacion
	ld a,(hl)			;54b4
	cp 001h		;54b5   ; 1: cogido, nada
	jr z,L_54C5		;54b7
	ld a,002h		;54b9   ; la de la habitacion a 2...
	ld (hl),a			;54bb
	pop af			;54bc
	ld e,a			;54bd   ; ...y la del objeto n a 1
	ld d,000h		;54be
	add hl,de			;54c0
	ld a,001h		;54c1
	ld (hl),a			;54c3
	ret			;54c4
L_54C5:
	pop af			;54c5
	ret			;54c6
objeto_tipo_27:
	ld a,001h		;54c7   ; tipo 27: tarea p02:925E (DA9E); E1A1 de 3 pasa a 2
	ld (0da9eh),a		;54c9   ; DA9E = 1: la tarea en marcha
	ld a,(0e1a1h)		;54cc
	cp 003h		;54cf
	jr nz,L_54D8		;54d1
	ld a,002h		;54d3
	ld (0e1a1h),a		;54d5
L_54D8:
	di			;54d8   ; sin interrupciones mientras se toca la cola
	ld hl,0925eh		;54d9   ; su tarea: p02:925E
	call encola_tarea		;54dc   ; a la cola
	ei			;54df
	ret			;54e0
objeto_tipo_28:
	ld (0e250h),de		;54e1   ; tipo 28: tarea p02:8000 (DAA6) con E250
	ld a,001h		;54e5
	ld (0daa6h),a		;54e7   ; DAA6 = 1: la tarea en marcha
	di			;54ea   ; sin interrupciones mientras se toca la cola
	ld hl,08000h		;54eb   ; su tarea: p02:8000
	call encola_tarea		;54ee   ; a la cola
	ei			;54f1
	ret			;54f2
ya_cogido:
	ld a,(0dab9h)		;54f3   ; A = el byte de HL + habitacion: si el objeto de esta habitacion ya se cogio
	ld c,a			;54f6
	ld b,000h		;54f7
	add hl,bc			;54f9   ; + habitacion
	ld a,(hl)			;54fa
	ret			;54fb

; ----------------------------------------------------------------------
; Tapa en la pantalla un objeto ya cogido: cuatro losetas en su sitio (D = fila, E = X): las
; 37h-3Ah del banco 3, o en la fase 6 desde la habitacion 4, las 3Eh/61h/62h del banco 10.
; ----------------------------------------------------------------------
tapa_objeto:
	ld (0e267h),de		;54fc   ; E267 = (fila, X) del objeto
L_5500:
	ld a,(0e267h)		;5500   ; la posicion en la VRAM: D*80h + E/2
	ld b,a			;5503
	ld de,00080h		;5504   ; fila * 80h
	ld hl,00000h		;5507
L_550A:
	add hl,de			;550a
	djnz L_550A		;550b
	ld a,(0e268h)		;550d   ; + X/2
	srl a		;5510
	ld e,a			;5512
	ld d,000h		;5513
	add hl,de			;5515
	push hl			;5516
	ld a,(0dab1h)		;5517   ; la fase 6 tiene otras
	cp 006h		;551a   ; la fase 6...
	jp z,L_5538		;551c
L_551F:
	ld a,003h		;551f   ; las del banco 3
	call cambia_banco		;5521   ; el banco 3
	call losetas_banco_3		;5524
	pop hl			;5527
	push bc			;5528
	push de			;5529
	ld bc,03738h		;552a   ; las losetas 37h, 38h, 39h y 3Ah
	ld de,0393ah		;552d
	call 09987h		;5530   ; en 2x2 (p02:9987)
	pop de			;5533
	pop bc			;5534
	ld a,0ffh		;5535   ; vuelve con A = FFh
	ret			;5537
L_5538:
	ld a,(0dab9h)		;5538   ; ...desde la habitacion 4
	cp 004h		;553b
	jr c,L_551F		;553d
	ld a,00ah		;553f
	call cambia_banco		;5541   ; el banco 10 y sus losetas
	call losetas_de_fase		;5544
	pop hl			;5547
	push bc			;5548
	push de			;5549
	ld bc,03e3eh		;554a   ; las 3Eh, 3Eh, 61h y 62h
	ld de,06162h		;554d
	call 09987h		;5550
	pop de			;5553
	pop bc			;5554
	ld a,0ffh		;5555   ; A = FFh
	ret			;5557
tapa_cogidos:
	ld a,(0e269h)		;5558   ; los de la lista de E269 cuyo byte en E289+8*hab vale 0, tapados con p00:5500
	or a			;555b
	ret z			;555c   ; ninguno
	ld b,a			;555d
L_555E:
	call marcas_habitacion		;555e   ; la marca del objeto B
	ld e,b			;5561
	ld d,000h		;5562
	add hl,de			;5564
	ld (0e265h),hl		;5565   ; E265 = donde esta
	ld a,(hl)			;5568
	or a			;5569
	jp nz,L_5583		;556a   ; distinta de 0: se queda
	ld a,b			;556d
	add a,a			;556e   ; su posicion en la lista de E269 (2*B-1)
	dec a			;556f
	ld e,a			;5570
	ld d,000h		;5571
	ld hl,0e269h		;5573
	add hl,de			;5576
	ld d,(hl)			;5577
	inc hl			;5578
	ld e,(hl)			;5579
	ld (0e267h),de		;557a   ; E267 = la posicion
	push bc			;557e
	call L_5500		;557f   ; tapado
	pop bc			;5582
L_5583:
	djnz L_555E		;5583   ; el anterior
	ret			;5585
marcas_habitacion:
	ld hl,0e289h		;5586   ; HL = E289 + 8*habitacion
	ld a,(0dab9h)		;5589   ; habitacion*8
	add a,a			;558c
	add a,a			;558d
	add a,a			;558e
	ld e,a			;558f
	ld d,000h		;5590
	add hl,de			;5592
	ret			;5593

; ----------------------------------------------------------------------
; Pinta la imagen A (tools/formatos.py imagen): HL = donde en la VRAM y DE = (ancho-1, alto).
; Pone la paleta a negro, descomprime y funde la paleta de la imagen. 0 Clarisse (banco 12),
; 1 el logo (banco 4), 2 el lago (banco 5); de 3 en adelante la terraza del banco 13 y encima
; A-3 trozos (Lupin, Zenigata, Jigen, Goemon y Fujiko): la pantalla entre fases.
; ----------------------------------------------------------------------
pinta_imagen:
	ld (0df24h),de		;5594   ; DF24 = las medidas
	ld (0df2bh),a		;5598   ; DF2B = la imagen
	push hl			;559b
	push de			;559c
	ld b,000h		;559d   ; R23 = 0: sin desplazamiento
	ld c,017h		;559f   ; R23...
	call 00047h		;55a1   ; BIOS WRTVDP - Writes data in the VDP-register
	pop de			;55a4
	ld a,(0df2bh)		;55a5
	cp 003h		;55a8   ; de la 3 en adelante...
	jr nc,$+26		;55aa
	call salta_por_tabla		;55ac   ; 0-2, por la tabla de detras: su paleta

; ----------------------------------------------------------------------
; DATOS tabla_55AF: Tabla en linea de 3 saltos (call de p00:55AC): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x55af..0x55b5  (6 bytes)
DATA_tabla_55AF:
	defb 0b5h,055h,0bah,055h,0bfh,055h	; 55af

; ======================================================================
; CODIGO 0x55b5..0x55e5  (48 bytes)
; ======================================================================


paleta_imagen_0:
	ld hl,0e670h		;55b5   ; imagen 0: Clarisse
	jr L_55D5		;55b8
paleta_imagen_1:
	ld hl,0e690h		;55ba   ; imagen 1: el logo
	jr L_55D5		;55bd
paleta_imagen_2:
	ld hl,0e6d0h		;55bf   ; imagen 2: el lago
	jr L_55D5		;55c2
paleta_por_trozos:
	ld hl,0e6b0h		;55c4   ; las de trozos
	ld a,(0df2bh)		;55c7   ; DF2D = cuantos trozos (A-3), DF2E = 1 (el primero)
	dec a			;55ca   ; DF2D = imagen - 3
	dec a			;55cb
	dec a			;55cc
	ld (0df2dh),a		;55cd
	ld a,001h		;55d0
	ld (0df2eh),a		;55d2   ; DF2E = 1
L_55D5:
	call pon_paleta		;55d5   ; la paleta (p00:5865) y la pantalla apagada
	call apaga_pantalla		;55d8   ; apaga
	ld a,(0df2bh)		;55db
	cp 003h		;55de
	jr nc,$+31		;55e0
	call salta_por_tabla		;55e2   ; 0-2 por la tabla de detras; 3 en adelante, la terraza (p00:55FF)

; ----------------------------------------------------------------------
; DATOS tabla_55E5: Tabla en linea de 3 saltos (call de p00:55E2): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x55e5..0x55eb  (6 bytes)
DATA_tabla_55E5:
	defb 0ebh,055h,0efh,055h,0fbh,055h	; 55e5

; ======================================================================
; CODIGO 0x55eb..0x5691  (166 bytes)
; ======================================================================


imagen_0:
	ld a,00ch		;55eb   ; el banco 12, desde A000
	jr L_560B		;55ed
imagen_1:
	ld a,004h		;55ef   ; el banco 4, desde (A014)
	call cambia_banco		;55f1   ; el banco 4
	ld ix,(0a014h)		;55f4   ; IX = (A014)
	pop hl			;55f8
	jr descomprime		;55f9
imagen_2:
	ld a,005h		;55fb   ; el banco 5, desde A000
	jr L_560B		;55fd
imagen_terraza:
	ld a,00dh		;55ff   ; el banco 13, desde (A002)
	call cambia_banco		;5601   ; el banco 13
	ld ix,(0a002h)		;5604   ; IX = (A002): la terraza
	pop hl			;5608
	jr descomprime		;5609
L_560B:
	call cambia_banco		;560b   ; el banco de la imagen
	ld ix,0a000h		;560e   ; IX = A000
	pop hl			;5612

; ----------------------------------------------------------------------
; El RLE de las imagenes a la VRAM: un rectangulo de D+1 bytes por E lineas (80h por linea).
; F0 fin; E0/B0/A0 sigue en el banco 13/14/15 desde su (A000); 00 n v n veces v; 01-0F v tantas
; veces v; otro byte, el mismo una vez.
; ----------------------------------------------------------------------
descomprime:
	ld de,(0df24h)		;5613   ; D = ancho-1, E = alto
	inc d			;5617   ; DF26 = ancho (D+1)
	ld a,d			;5618
	ld (0df26h),a		;5619
	call 00171h		;561c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address) | NSTWRT: la esquina
L_561F:
	ld b,001h		;561f   ; por defecto, una vez
	ld a,(ix+000h)		;5621   ; el byte de la imagen
	cp 0f0h		;5624   ; F0: se acabo
	jp z,siguiente_trozo		;5626
	cp 0e0h		;5629   ; E0: sigue en el banco 13
	jp z,sigue_en_13		;562b
	cp 0a0h		;562e   ; A0: en el 15
	jp z,sigue_en_15		;5630
	cp 0b0h		;5633   ; B0: en el 14
	jp z,sigue_en_14		;5635
	or a			;5638   ; 00 n v
	jr z,L_5642		;5639
	cp 010h		;563b   ; 01-0F v
	jr nc,L_564C		;563d
	ld b,a			;563f
	jr L_5647		;5640
L_5642:
	inc ix		;5642   ; 00: la cuenta...
	ld b,(ix+000h)		;5644
L_5647:
	inc ix		;5647   ; ...y el byte
	ld a,(ix+000h)		;5649
L_564C:
	inc ix		;564c   ; el siguiente byte de la imagen
	push af			;564e
	ld a,(00007h)		;564f
	ld c,a			;5652
	pop af			;5653
L_5654:
	out (c),a		;5654   ; al VDP; cuenta el ancho...
	dec d			;5656   ; un byte menos en la linea
	jr nz,L_566D		;5657
	push af			;5659
	ld a,(0df26h)		;565a   ; ...y al acabar la linea, la siguiente (+80h); al acabar las lineas, fin
	ld d,a			;565d
	pop af			;565e
	dec e			;565f   ; una linea menos
	jr z,siguiente_trozo		;5660   ; rectangulo lleno: se acaba
	push de			;5662
	ld de,00080h		;5663   ; la linea de abajo
	add hl,de			;5666
	pop de			;5667
	push af			;5668
	call 00171h		;5669   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	pop af			;566c
L_566D:
	djnz L_5654		;566d   ; otra vez el mismo byte
	jp L_561F		;566f   ; el siguiente
siguiente_trozo:
	ld a,(0df2bh)		;5672   ; de la 3 en adelante: si quedan trozos (DF2E-1 < DF2D)...
	cp 003h		;5675
	jp c,fin_imagen		;5677   ; 0-2: no hay trozos
	ld a,(0df2dh)		;567a   ; trozos que tocan
	ld b,a			;567d
	ld a,(0df2eh)		;567e   ; el que va
	dec a			;5681
	cp b			;5682
	jp z,fin_imagen		;5683   ; el ultimo: se acabo
	ld a,(0df2eh)		;5686   ; ...el siguiente, por la tabla de detras
	inc a			;5689
	ld (0df2eh),a		;568a   ; el siguiente
	dec a			;568d
	call salta_por_tabla		;568e

; ----------------------------------------------------------------------
; DATOS tabla_5691: Tabla en linea de 6 saltos (call de p00:568E): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5691..0x569d  (12 bytes)
DATA_tabla_5691:
	defb 09dh,056h,0a0h,056h,0c8h,056h,0d8h,056h,0e8h,056h,0b7h,056h	; 5691  .V.V.V.V.V.V

; ======================================================================
; CODIGO 0x569d..0x5927  (650 bytes)
; ======================================================================


sin_mas_trozos:
	jp fin_imagen		;569d
trozo_lupin:
	ld a,00dh		;56a0   ; banco 13 (A004), en +1631h, 20x90h
	call cambia_banco		;56a2   ; el banco 13
	ld ix,(0a004h)		;56a5   ; el trozo de A004
	ld de,(0c185h)		;56a9   ; sobre la pagina de pintar
	ld hl,01631h		;56ad
	add hl,de			;56b0
	ld de,01390h		;56b1   ; 21 bytes x 90h lineas
	jp L_56F6		;56b4
trozo_zenigata:
	call banco_14		;56b7   ; banco 14 (A002), en +1557h, 21x90h
	ld ix,(0a002h)		;56ba   ; el trozo de A002
	ld hl,01557h		;56be
	add hl,de			;56c1
	ld de,02090h		;56c2   ; 33 x 90h
	jp L_56F6		;56c5
trozo_jigen:
	call banco_14		;56c8   ; banco 14 (A004), en +1B42h, 18x90h
	ld ix,(0a004h)		;56cb   ; el trozo de A004
	ld hl,01b42h		;56cf
	add hl,de			;56d2
	ld de,01790h		;56d3   ; 24 x 90h
	jr L_56F6		;56d6
trozo_goemon:
	call banco_14		;56d8   ; banco 14 (A006), en +321Bh, 19x90h
	ld ix,(0a006h)		;56db   ; el trozo de A006
	ld hl,0321bh		;56df
	add hl,de			;56e2
	ld de,01890h		;56e3   ; 25 x 90h
	jr L_56F6		;56e6
trozo_fujiko:
	call banco_14		;56e8   ; banco 14 (A008), en +1808h, 14x90h
	ld ix,(0a008h)		;56eb   ; el trozo de A008
	ld hl,01808h		;56ef
	add hl,de			;56f2
	ld de,01390h		;56f3   ; 20 x 90h
L_56F6:
	ld (0df24h),de		;56f6   ; DF24 = las medidas, y a descomprimir
	jp descomprime		;56fa
fin_imagen:
	call enciende_pantalla		;56fd   ; enciende la pantalla
	ret			;5700
banco_14:
	ld a,00eh		;5701   ; el banco 14 y DE = (C185), la pagina
	call cambia_banco		;5703   ; el banco 14
	ld de,(0c185h)		;5706   ; DE = la pagina
	ret			;570a
sigue_en_13:
	ld a,00dh		;570b   ; el 13
	jr L_5715		;570d
sigue_en_15:
	ld a,00fh		;570f   ; el 15
	jr L_5715		;5711
sigue_en_14:
	ld a,00eh		;5713   ; el 14
L_5715:
	call cambia_banco		;5715   ; el banco nuevo y su (A000): por donde sigue la imagen
	ld ix,(0a000h)		;5718   ; IX = su A000
	jp L_561F		;571c   ; y sigue con el mismo rectangulo

; ----------------------------------------------------------------------
; El logo (imagen 1) bajando: lo pinta y luego mueve R23 de 34h a 0 una linea cada vez; con
; espacio para y pone el logo en su sitio (p00:582B).
; El logo (imagen 1) subiendo: lo descomprime y, cada 80h bytes (una linea), sube R23 (el
; desplazamiento vertical) uno desde 34h; al acabar, 3Ah lineas mas. Pinta el copyright y espera
; 4 segundos o espacio; espacio a media subida la acaba de golpe. Vuelve con A = 0 si espacio.
; ----------------------------------------------------------------------
logo_que_baja:
	ld (0df24h),de		;571f
	push hl			;5723
	ld hl,0e690h		;5724   ; la paleta del logo (E690)
	call pon_paleta		;5727   ; la paleta
	ld a,004h		;572a   ; el logo: banco 4, desde (A014)
	call cambia_banco		;572c
	ld ix,(0a014h)		;572f   ; IX = (A014)
	pop hl			;5733
	ld b,034h		;5734   ; R23 = 34h
	ld c,017h		;5736   ; R23
	call 00047h		;5738   ; BIOS WRTVDP - Writes data in the VDP-register
	xor a			;573b   ; DF2C cuenta los bytes de la linea, DF2D = R23
	ld (0df2ch),a		;573c
	ld a,034h		;573f
	ld (0df2dh),a		;5741
	ld de,(0df24h)		;5744
	ld a,d			;5748
	ld (0df26h),a		;5749
	call 00171h		;574c   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
L_574F:
	ld b,001h		;574f   ; el mismo RLE que p00:5613, sin cambios de banco
	ld a,(ix+000h)		;5751   ; un byte de la imagen
	cp 0f0h		;5754   ; F0: fin
	jp z,L_579F		;5756
	or a			;5759
	jr z,L_5763		;575a   ; 00: cuenta y byte
	cp 010h		;575c   ; 01-0F: cuenta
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
	inc ix		;576d   ; el siguiente byte
	push af			;576f
	ld a,(00007h)		;5770   ; el puerto del VDP
	ld c,a			;5773
	pop af			;5774
	ld de,(0df24h)		;5775   ; los contadores del rectangulo
L_5779:
	out (c),a		;5779   ; al VDP
	push af			;577b
	ld a,(0df2ch)		;577c   ; cada 80h bytes, una linea mas de subida (p00:582B)
	inc a			;577f
	ld (0df2ch),a		;5780   ; bytes de esta linea
	cp 080h		;5783
	call z,sube_una_linea		;5785
	pop af			;5788
	dec d			;5789   ; una columna menos
	jr nz,L_5796		;578a
	push af			;578c
	ld a,(0df26h)		;578d   ; el ancho otra vez
	ld d,a			;5790
	inc d			;5791
	pop af			;5792
	dec e			;5793   ; una linea menos
	jr z,L_579F		;5794   ; lleno: fin
L_5796:
	djnz L_5779		;5796   ; otra vez el mismo
	ld (0df24h),de		;5798
	jp L_574F		;579c
L_579F:
	ld a,03ah		;579f   ; al acabar, 3Ah lineas mas
L_57A1:
	ld c,003h		;57a1   ; espera...
L_57A3:
	ld b,0ffh		;57a3
L_57A5:
	djnz L_57A5		;57a5
	dec c			;57a7
	jr nz,L_57A3		;57a8
	push af			;57aa
	call sube_una_linea		;57ab   ; ...y una linea mas de subida
	pop af			;57ae
	dec a			;57af   ; 3Ah veces
	jr nz,L_57A1		;57b0
	ld hl,03916h		;57b2   ; "(c)monki-panchi TMS YTV NTV" (EC68)
	ld de,0ec68h		;57b5
	ld b,014h		;57b8   ; 20 losetas
	call pinta_texto		;57ba
	call 09b47h		;57bd   ; espera 4 segundos o espacio (p02:9B47)
	push af			;57c0
	call funde_desde_E690		;57c1   ; funde a negro
	pop af			;57c4
	cpl			;57c5   ; A = 0 con espacio (FFh de p02:9B64 si no)
	ret			;57c6
funde_desde_E670:
	ld hl,0e670h		;57c7
	jr funde_a_negro		;57ca
funde_desde_E6B0:
	ld hl,0e6b0h		;57cc
	jr funde_a_negro		;57cf
funde_desde_ED28:
	ld hl,0ed28h		;57d1
	jr funde_a_negro		;57d4
funde_desde_E690:
	ld hl,0e690h		;57d6

; ----------------------------------------------------------------------
; Funde a negro la paleta HL: la copia a DF2E y, 8 veces, baja en uno cada componente (R, B y G)
; de los 16 colores y la pone, con una espera entre paso y paso.
; ----------------------------------------------------------------------
funde_a_negro:
	ld de,0df2eh		;57d9   ; la paleta a DF2E (32 bytes)
	ld bc,00020h		;57dc
	ldir		;57df
	xor a			;57e1
	ld (0df4eh),a		;57e2   ; DF4E = paso 0
L_57E5:
	ld bc,01000h		;57e5   ; 16 colores, desde el 0 (C)
	ld hl,0df2eh		;57e8
L_57EB:
	ld a,(hl)			;57eb   ; rojo (nibble alto) y azul (bajo) uno menos, sin bajar de 0
	and 0f0h		;57ec   ; rojo...
	jr z,L_57F2		;57ee
	sub 010h		;57f0   ; ...uno menos
L_57F2:
	ld d,a			;57f2
	ld a,(hl)			;57f3
	and 00fh		;57f4   ; azul...
	jr z,L_57F9		;57f6
	dec a			;57f8   ; ...uno menos
L_57F9:
	add a,d			;57f9
	ld d,a			;57fa
	ld (hl),a			;57fb   ; guardado
	inc hl			;57fc
	ld a,(hl)			;57fd   ; verde uno menos
	or a			;57fe   ; verde...
	jr z,L_5802		;57ff
	dec a			;5801   ; ...uno menos
L_5802:
	ld (hl),a			;5802
	ld e,a			;5803
	ld a,d			;5804
	ld d,c			;5805
	call pon_color		;5806   ; el color C
	inc c			;5809   ; el color siguiente
	inc hl			;580a
	djnz L_57EB		;580b
	call espera_10FF		;580d   ; la espera
	ld a,(0df4eh)		;5810   ; el paso siguiente
	inc a			;5813
	ld (0df4eh),a		;5814
	cp 008h		;5817   ; 8 pasos
	jr c,L_57E5		;5819
	xor a			;581b
	ret			;581c
espera_10FF:
	ld hl,010ffh		;581d
	jr L_5825		;5820
espera_FFFF:
	ld hl,0ffffh		;5822
L_5825:
	dec hl			;5825   ; cuenta HL hasta que H es 0
	ld a,h			;5826
	or a			;5827
	jr nz,L_5825		;5828
	ret			;582a
sube_una_linea:
	push af			;582b
	push bc			;582c
	ld a,(0c198h)		;582d   ; espacio: se acaba (p00:5854)
	bit 0,a		;5830   ; espacio...
	jr nz,logo_de_golpe		;5832   ; ...el logo de golpe
	ld a,(0df2dh)		;5834   ; R23 = DF2D, y DF2D uno mas
	ld b,a			;5837
	ld c,017h		;5838   ; R23 = la linea
	call 00047h		;583a   ; BIOS WRTVDP - Writes data in the VDP-register
	xor a			;583d
	ld (0df2ch),a		;583e   ; DF2C = 0: otra linea de 80h bytes
	ld a,(0df2dh)		;5841
	inc a			;5844   ; la siguiente subida
	ld (0df2dh),a		;5845
	ld a,010h		;5848   ; una espera
L_584A:
	ld b,0ffh		;584a   ; espera
L_584C:
	djnz L_584C		;584c
	dec a			;584e   ; 16 vueltas
	jr nz,L_584A		;584f
	pop bc			;5851
	pop af			;5852
	ret			;5853
logo_de_golpe:
	call funde_desde_E690		;5854   ; la paleta, R23 = 0 (el logo en su sitio) y fuera de la rutina de arriba con A = FFh
	ld b,000h		;5857   ; R23 = 0
	ld c,017h		;5859
	call 00047h		;585b   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,0ffh		;585e   ; A = FFh...
	pop bc			;5860   ; ...y fuera de p00:571F (y de su llamada a esta)
	pop bc			;5861
	pop bc			;5862
	pop bc			;5863
	ret			;5864
pon_paleta:
	ld b,010h		;5865   ; los 16 colores de HL (RB, G)
	ld d,000h		;5867   ; desde el color 0
L_5869:
	ld a,(hl)			;5869   ; RB
	inc hl			;586a
	ld e,(hl)			;586b   ; G
	inc hl			;586c
	call pon_color		;586d
	inc d			;5870   ; el siguiente
	djnz L_5869		;5871
	ret			;5873
pinta_texto:
	push hl			;5874   ; B losetas desde DE (un texto) en HL, con las losetas del marcador
	call losetas_marcador		;5875   ; con las losetas del marcador
	pop hl			;5878
L_5879:
	ld a,(de)			;5879   ; la loseta del texto
	inc de			;587a
	call pinta_loseta		;587b
	djnz L_5879		;587e   ; B losetas
	ret			;5880
texto_lento_96:
	ld a,096h		;5881
	jr L_5887		;5883
texto_lento_46:
	ld a,046h		;5885
L_5887:
	ld (0e3e0h),a		;5887   ; E3E0 = la espera entre letra y letra
	push hl			;588a
	call losetas_marcador		;588b   ; con las losetas del marcador
	pop hl			;588e
L_588F:
	ld a,(de)			;588f   ; como p00:5874, letra a letra con una espera
	inc de			;5890
	call pinta_loseta		;5891
	ld a,(0e3e0h)		;5894   ; la espera
L_5897:
	ld c,000h		;5897
L_5899:
	dec c			;5899
	jr nz,L_5899		;589a
	dec a			;589c
	jr nz,L_5897		;589d
	djnz L_588F		;589f   ; la letra siguiente
	ret			;58a1

; ----------------------------------------------------------------------
; Suma los puntos A (tabla de 5927: 1 = 50, 2 = 100, 3 = 200, 4 = 300, 5 = 500, 6 = 5000,
; 7 = 9000). La puntuacion son dos palabras: E163 las decenas de mil y E165 lo de debajo (0-9999).
; Luego el record, la vida extra y el marcador.
; ----------------------------------------------------------------------
suma_puntos:
	push bc			;58a2
	push de			;58a3
	push hl			;58a4
	push ix		;58a5
	push iy		;58a7
	ld iy,0e163h		;58a9   ; IY = la puntuacion
	ld l,(iy+002h)		;58ad   ; E165 + los puntos de la tabla (ix = 5925h + 2*A)
	ld h,(iy+003h)		;58b0   ; HL = E165
	ld b,a			;58b3
	ld ix,05925h		;58b4   ; la tabla de puntos (5927, desde A = 1)
L_58B8:
	inc ix		;58b8
	inc ix		;58ba
	djnz L_58B8		;58bc
	ld e,(ix+000h)		;58be   ; los puntos
	ld d,(ix+001h)		;58c1
	add hl,de			;58c4   ; sumados
	ld d,h			;58c5
	ld e,l			;58c6
	ld bc,02710h		;58c7   ; al pasar de 9999...
	xor a			;58ca
	sbc hl,bc		;58cb   ; 10000
	jr c,L_58E4		;58cd   ; no llega: se guarda
	ld (iy+002h),l		;58cf   ; ...le quita 10000 y E163 uno mas
	ld (iy+003h),h		;58d2   ; E165 = lo que sobra
	ld l,(iy+000h)		;58d5
	ld h,(iy+001h)		;58d8
	inc hl			;58db   ; E163 + 1
	ld (iy+000h),l		;58dc
	ld (iy+001h),h		;58df
	jr L_58EA		;58e2
L_58E4:
	ld (iy+002h),e		;58e4   ; E165 = la suma
	ld (iy+003h),d		;58e7
L_58EA:
	call record		;58ea   ; el record (p00:5AAE), la vida extra (p00:5935) y a pintarla
	call vida_extra		;58ed   ; la vida extra
	call pinta_puntos		;58f0   ; el marcador
	pop iy		;58f3
	pop ix		;58f5
	pop hl			;58f7
	pop de			;58f8
	pop bc			;58f9
	ret			;58fa
pinta_puntos:
	ld ix,0e176h		;58fb   ; las cifras de E165 a E176 y de E163 a E172 (p00:5AEA)
	ld hl,(0e165h)		;58ff   ; E165 a cifras (E176)
	call cifras		;5902
	ld ix,0e172h		;5905
	ld hl,(0e163h)		;5909   ; E163 a cifras (E172)
	call cifras		;590c
	ld a,003h		;590f
	call cambia_banco		;5911   ; el banco 3
	ld b,008h		;5914   ; 8 cifras
	call losetas_banco_3		;5916
	ld hl,00420h		;5919   ; las 8 cifras en 0420h
	ld de,0e172h		;591c   ; desde E172
L_591F:
	ld a,(de)			;591f
	inc de			;5920
	call pinta_loseta		;5921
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


vida_extra:
	ld hl,(0e163h)		;5935   ; si E163 (decenas de mil) llega a E167...
	ld bc,(0e167h)		;5938   ; E167: la siguiente vida extra
	xor a			;593c
	sbc hl,bc		;593d
	ret c			;593f   ; aun no
	inc bc			;5940   ; ...E167 += 4: una vida cada 40000 puntos (la primera a los 20000: E167 empieza en 2)
	inc bc			;5941   ; +4 (40000 puntos)
	inc bc			;5942
	inc bc			;5943
	ld (0e167h),bc		;5944
	ld a,011h		;5948   ; el sonido 11h
	call suena		;594a   ; el sonido 11h
una_vida_mas:
	ld a,(0e171h)		;594d   ; una vida mas, hasta 9
	inc a			;5950
	cp 00ah		;5951   ; hasta 9
	ret nc			;5953
	ld (0e171h),a		;5954   ; E171 = vidas + 1
pinta_vidas:
	ld a,003h		;5957
	call cambia_banco		;5959
	call losetas_banco_3		;595c
	ld hl,00040h		;595f   ; en 0040h
	ld a,(0e171h)		;5962   ; la cifra de las vidas (1Bh + E171) en 0040h
	add a,01bh		;5965   ; la cifra
	call pinta_loseta		;5967
	ret			;596a
suma_E16D:
	ld hl,(0e16dh)		;596b   ; E16D += 5
	inc hl			;596e   ; +5
	inc hl			;596f
	inc hl			;5970
	inc hl			;5971
	inc hl			;5972
	ld (0e16dh),hl		;5973
pinta_E16D:
	ld ix,0e182h		;5976   ; las cifras de E16D, las tres ultimas en 0C30h
	ld hl,(0e16dh)		;597a   ; E16D...
	call cifras		;597d   ; ...a cifras (E182)
	ld a,003h		;5980
	call cambia_banco		;5982
	ld b,003h		;5985   ; las 3 ultimas
	call losetas_banco_3		;5987
	ld hl,00c30h		;598a   ; en 0C30h
	ld de,0e183h		;598d   ; desde E183
L_5990:
	ld a,(de)			;5990
	inc de			;5991
	call pinta_loseta		;5992
	djnz L_5990		;5995
	ret			;5997
losetas_banco_3:
	ld hl,(0a014h)		;5998   ; DABC = (A014) del banco 3: las losetas del marcador
	ld (0dabch),hl		;599b   ; DABC = las losetas del marcador
	ret			;599e
pinta_fase:
	ld a,003h		;599f
	call cambia_banco		;59a1
	call losetas_banco_3		;59a4
	ld hl,00020h		;59a7   ; en 0020h
	ld a,(0dab1h)		;59aa   ; la cifra de la fase (1Bh + DAB1) en 0020h
	add a,01bh		;59ad   ; la cifra de la fase
	call pinta_loseta		;59af
	ret			;59b2
pinta_E16F:
	ld ix,0e186h		;59b3   ; las tres ultimas cifras de E16F en 0C14h
	ld hl,(0e16fh)		;59b7   ; E16F...
	call cifras		;59ba   ; ...a cifras (E186)
	ld a,003h		;59bd
	call cambia_banco		;59bf
	ld b,003h		;59c2   ; las 3 ultimas
	call losetas_banco_3		;59c4
	ld hl,00c14h		;59c7   ; en 0C14h
	ld de,0e187h		;59ca
L_59CD:
	ld a,(de)			;59cd
	inc de			;59ce
	call pinta_loseta		;59cf
	djnz L_59CD		;59d2
	ret			;59d4
barra_life_nueva:
	ld a,(0e18eh)		;59d5   ; la barra LIFE desde el principio (C185 + D9h) con E18E puntos
	ld c,a			;59d8   ; C = los puntos que tenia
	xor a			;59d9
	ld (0e18eh),a		;59da   ; desde 0
	ld hl,000d9h		;59dd   ; la barra en +D9h
	ld de,(0c185h)		;59e0
	add hl,de			;59e4
	ld (0e18fh),hl		;59e5
	jr L_59EC		;59e8
barra_life_llena:
	ld c,01eh		;59ea   ; la barra LIFE con 30 (1Eh) puntos
L_59EC:
	ld hl,(0e18fh)		;59ec   ; un punto mas en la barra (p00:5B14, E = 0)
	ld a,(0e18eh)		;59ef   ; los puntos de ahora
	ld b,a			;59f2
	xor a			;59f3
	ld e,000h		;59f4   ; la LIFE
	call punto_de_barra		;59f6   ; uno mas
	ld a,b			;59f9
	ld (0e18eh),a		;59fa
	ld (0e18fh),hl		;59fd
	dec c			;5a00   ; C puntos
	jr nz,L_59EC		;5a01
	ret			;5a03

; ----------------------------------------------------------------------
; Sube (A = 0) o baja (A = 1) un punto de la barra LIFE; al quedarse en 0 o menos, Lupin muere
; (DAAE = 1).
; ----------------------------------------------------------------------
quita_vida:
	push af			;5a04
	ld hl,(0e18fh)		;5a05
	ld a,(0e18eh)		;5a08
	ld b,a			;5a0b
	pop af			;5a0c
	ld e,000h		;5a0d   ; la LIFE
	call punto_de_barra		;5a0f   ; uno mas o uno menos
	ld a,b			;5a12
	ld (0e18eh),a		;5a13
	ld (0e18fh),hl		;5a16
	bit 7,a		;5a19   ; sin vida: muerte
	jr nz,L_5A20		;5a1b   ; negativo: muerte
	cp 000h		;5a1d
	ret nz			;5a1f   ; 0: muerte
L_5A20:
	ld a,001h		;5a20
	ld (0daaeh),a		;5a22   ; DAAE = 1
	ret			;5a25
barra_cup_nueva:
	ld a,(0e18bh)		;5a26   ; la barra CUP desde el principio (C185 + 4D9h) con E18B puntos
	or a			;5a29
	ret z			;5a2a   ; vacia: nada
	ld c,a			;5a2b
	xor a			;5a2c
	ld (0e18bh),a		;5a2d   ; desde 0
	ld hl,004d9h		;5a30   ; la barra en +4D9h
	ld de,(0c185h)		;5a33
	add hl,de			;5a37
	ld (0e18ch),hl		;5a38
	jr L_5A41		;5a3b
barra_cup:
	or a			;5a3d
	jr z,cup_a_life		;5a3e   ; 0: la CUP pasa a la LIFE
	ld c,a			;5a40   ; C = puntos a sumar
L_5A41:
	ld hl,(0e18ch)		;5a41
	ld a,(0e18bh)		;5a44
	ld b,a			;5a47
	xor a			;5a48
	ld e,001h		;5a49   ; la CUP
	call punto_de_barra		;5a4b   ; uno mas
	ld a,b			;5a4e
	ld (0e18bh),a		;5a4f
	ld (0e18ch),hl		;5a52
	dec c			;5a55   ; C puntos
	jr nz,L_5A41		;5a56
	ret			;5a58
baja_cup:
	ld a,(0e18bh)		;5a59   ; baja la barra CUP E18B puntos
	ld b,a			;5a5c
L_5A5D:
	push bc			;5a5d
	ld hl,(0e18ch)		;5a5e
	ld a,(0e18bh)		;5a61
	ld b,a			;5a64
	ld a,001h		;5a65   ; restar...
	ld e,001h		;5a67   ; ...de la CUP
	call punto_de_barra		;5a69
	ld a,b			;5a6c
	ld (0e18bh),a		;5a6d
	ld (0e18ch),hl		;5a70
	pop bc			;5a73
	djnz L_5A5D		;5a74   ; B veces
	ret			;5a76
cup_a_life:
	ld a,(0e18bh)		;5a77   ; pasa la barra CUP a la LIFE punto a punto (una espera entre cada uno)
	or a			;5a7a
	ret z			;5a7b   ; CUP vacia: nada
L_5A7C:
	ld hl,(0e18fh)		;5a7c
	ld a,(0e18eh)		;5a7f
	ld b,a			;5a82
	xor a			;5a83
	ld e,000h		;5a84   ; un punto mas de LIFE...
	call punto_de_barra		;5a86
	ld a,b			;5a89
	ld (0e18eh),a		;5a8a
	ld (0e18fh),hl		;5a8d
	ld hl,(0e18ch)		;5a90
	ld a,(0e18bh)		;5a93
	ld b,a			;5a96
	ld a,001h		;5a97   ; ...y uno menos de CUP
	ld e,001h		;5a99
	call punto_de_barra		;5a9b
	ld a,b			;5a9e
	ld (0e18bh),a		;5a9f
	ld (0e18ch),hl		;5aa2
	or a			;5aa5
	ret z			;5aa6   ; CUP vacia: fin
	ld b,0ffh		;5aa7   ; una espera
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


record:
	ld bc,(0e169h)		;5aae   ; si la puntuacion (E163, E165) pasa del record (E169, E16B), es el record
	ld hl,(0e163h)		;5ab2   ; decenas de mil de la puntuacion...
	xor a			;5ab5
	sbc hl,bc		;5ab6   ; ...contra las del record
	jr z,L_5ABD		;5ab8
	jr nc,L_5AC8		;5aba   ; mas: es record
	ret			;5abc
L_5ABD:
	ld bc,(0e16bh)		;5abd   ; iguales: los puntos
	ld hl,(0e165h)		;5ac1
	xor a			;5ac4
	sbc hl,bc		;5ac5
	ret c			;5ac7   ; menos: no
L_5AC8:
	ld hl,(0e163h)		;5ac8   ; el record = la puntuacion
	ld (0e169h),hl		;5acb
	ld hl,(0e165h)		;5ace
	ld (0e16bh),hl		;5ad1
	ret			;5ad4
cifras_record:
	ld ix,0e17ah		;5ad5   ; las cifras del record a E17A y E17E
	ld hl,(0e169h)		;5ad9   ; E169 a cifras (E17A)
	call cifras		;5adc
	ld ix,0e17eh		;5adf
	ld hl,(0e16bh)		;5ae3   ; E16B a cifras (E17E)
	call cifras		;5ae6
	ret			;5ae9
cifras:
	ld bc,003e8h		;5aea   ; las 4 cifras de HL (losetas 1Bh+cifra) en IX: millares, centenas, decenas...
	call una_cifra		;5aed   ; millares
	ld bc,00064h		;5af0   ; centenas
	call una_cifra		;5af3
	ld bc,0000ah		;5af6   ; decenas
	call una_cifra		;5af9
	ld a,l			;5afc   ; ...y unidades
	add a,01bh		;5afd   ; unidades
	ld (ix+000h),a		;5aff
	ret			;5b02
una_cifra:
	xor a			;5b03   ; cuantas veces cabe BC en HL
L_5B04:
	sbc hl,bc		;5b04   ; resta mientras quepa...
	jr c,L_5B0B		;5b06
	inc a			;5b08   ; ...contando
	jr L_5B04		;5b09
L_5B0B:
	add hl,bc			;5b0b   ; lo de mas, devuelto
	add a,01bh		;5b0c   ; la loseta de la cifra
	ld (ix+000h),a		;5b0e
	inc ix		;5b11
	ret			;5b13
punto_de_barra:
	call salta_por_tabla		;5b14   ; E = 0 LIFE, 1 CUP; A = 0 suma, 1 resta: por la tabla de detras

; ----------------------------------------------------------------------
; DATOS tabla_5B17: Tabla en linea de 2 saltos (call de p00:5B14): las
;   palabras son destinos de salto (las sigue el trazado)
;   0x5b17..0x5b1b  (4 bytes)
DATA_tabla_5B17:
	defb 01bh,05bh,04ah,05bh	; 5b17

; ======================================================================
; CODIGO 0x5b1b..0x5b8b  (112 bytes)
; ======================================================================


suma_punto_barra:
	ld a,b			;5b1b   ; como mucho 30 puntos
	cp 01eh		;5b1c
	jp nc,L_5B6D		;5b1e   ; 30: llena
	inc a			;5b21   ; un punto mas
	ld b,a			;5b22
	push bc			;5b23
	push hl			;5b24
	call con_interrupcion_vdp		;5b25   ; sin interrupcion del VDP
	ld b,006h		;5b28   ; una columna de 6 lineas: 33h (LIFE) o 44h (CUP)
L_5B2A:
	call 00171h		;5b2a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;5b2d
	ld c,a			;5b30
	ld a,e			;5b31   ; E: LIFE o CUP
	or a			;5b32
	jr z,L_5B39		;5b33
	ld a,044h		;5b35   ; CUP: 44h
	jr L_5B3B		;5b37
L_5B39:
	ld a,033h		;5b39   ; LIFE: 33h
L_5B3B:
	out (c),a		;5b3b   ; dos puntos de ese color
	push de			;5b3d
	ld de,00080h		;5b3e   ; la linea de abajo
	add hl,de			;5b41
	pop de			;5b42
	djnz L_5B2A		;5b43   ; 6 lineas
	pop hl			;5b45
	inc hl			;5b46   ; la columna siguiente
	jp L_5B6D		;5b47
resta_punto_barra:
	ld a,b			;5b4a
	or a			;5b4b
	jp z,L_5B6D		;5b4c   ; vacia
	dec hl			;5b4f   ; la columna anterior, borrada con 77h (6 lineas)
	dec a			;5b50   ; un punto menos
	ld b,a			;5b51
	push bc			;5b52
	push de			;5b53
	push hl			;5b54
	call con_interrupcion_vdp		;5b55
	ld b,006h		;5b58
L_5B5A:
	call 00171h		;5b5a   ; BIOS NSTWRT - Same function as SETWRT (with 16-bit VRAM-address)
	ld a,(00007h)		;5b5d
	ld c,a			;5b60
	ld a,077h		;5b61   ; 77h: el fondo
	out (c),a		;5b63
	ld de,00080h		;5b65
	add hl,de			;5b68
	djnz L_5B5A		;5b69   ; 6 lineas
	pop hl			;5b6b
	pop de			;5b6c
L_5B6D:
	call sin_interrupcion_vdp		;5b6d
	pop bc			;5b70
	ret			;5b71

; ----------------------------------------------------------------------
; Un enemigo suelta el objeto A (tabla de detras: la clase que sale), en la posicion IX: suena el
; 0Fh y se pone el sprite. La clase (E19B) decide que hace al cogerlo (p00:5D1E).
; ----------------------------------------------------------------------
suelta_objeto:
	push af			;5b72
	ld a,00fh		;5b73   ; el sonido 0Fh
	call suena		;5b75
	xor a			;5b78
	ld (0c193h),a		;5b79   ; C193 = 0 (segundos)
	ld (0e3d6h),a		;5b7c   ; E3D6 = 0, E19A = 0
	ld (0e19ah),a		;5b7f
	ld a,001h		;5b82
	ld (0e199h),a		;5b84   ; E199 = 1: hay objeto
	pop af			;5b87
	call salta_por_tabla		;5b88   ; la clase por la tabla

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



; ----------------------------------------------------------------------
; Como p00:5B72 pero al azar: la mitad de las veces nada (solo el destello de p00:5C08); si no,
; una de las 32 entradas de la tabla de detras (azar & 1Fh; la 33 de la tabla no se puede sacar).
; ----------------------------------------------------------------------
suelta_al_azar:
	ld a,023h		;5ba1   ; el sonido 23h
	call suena		;5ba3
	xor a			;5ba6
	ld (0e3d6h),a		;5ba7
	ld (0c193h),a		;5baa   ; C193 = 0
	ld a,001h		;5bad
	ld (0e199h),a		;5baf   ; E199 = 1
	call azar		;5bb2   ; azar par: nada
	and 001h		;5bb5
	jp z,sin_objeto		;5bb7   ; par: nada
	xor a			;5bba
	ld (0e19ah),a		;5bbb   ; E19A = 0
	call azar		;5bbe   ; una de 32
	and 01fh		;5bc1
	call salta_por_tabla		;5bc3   ; una de las 32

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


sin_objeto:
	ld (0e3d8h),ix		;5c08   ; E3D6 = 1: solo un destello en IX (cuadros 8 y 9 del juego 17)
	ld a,001h		;5c0c
	ld (0e3d6h),a		;5c0e   ; E3D6 = 1: destello
	ld (0e19ah),a		;5c11   ; E19A = 1
	ld bc,01108h		;5c14   ; juego 17, cuadro 8
	jp pon_objeto_suelto		;5c17
clase_0:
	xor a			;5c1a   ; clase 0
	jr L_5C60		;5c1b
clase_1:
	ld a,001h		;5c1d   ; clase 1
	jr L_5C60		;5c1f
clase_2:
	ld a,002h		;5c21   ; clase 2
	jr L_5C60		;5c23
clase_3:
	ld a,003h		;5c25   ; clase 3
	jr L_5C60		;5c27
clase_4:
	ld a,004h		;5c29   ; clase 4
	jr L_5C60		;5c2b
clase_5:
	ld a,005h		;5c2d   ; clase 5
	jr L_5C60		;5c2f
clase_8:
	ld a,008h		;5c31   ; clase 8
	jr L_5C60		;5c33
clase_9_o_3:
	call azar		;5c35   ; una vez de cada 16, la 9 (una vida); si no, la 3
	and 00fh		;5c38
	cp 003h		;5c3a
	jr nz,clase_3		;5c3c
	ld a,009h		;5c3e   ; clase 9
	jr L_5C60		;5c40
clase_10:
	ld a,00ah		;5c42   ; clase 10
	jr L_5C60		;5c44
clase_11_o_12:
	ld a,(0e1cah)		;5c46   ; la 11 si aun no se tiene (E1CA), si no la 12
	or a			;5c49
	jr nz,L_5C50		;5c4a
	ld a,00bh		;5c4c   ; clase 11
	jr L_5C60		;5c4e
L_5C50:
	ld a,00ch		;5c50   ; clase 12
	jr L_5C60		;5c52
clase_13_o_12:
	ld a,(0e1c2h)		;5c54   ; E1C2...
	or a			;5c57
	jr nz,L_5C50		;5c58
	ld a,00dh		;5c5a   ; clase 13
	jr L_5C60		;5c5c
clase_16:
	ld a,010h		;5c5e   ; clase 16
L_5C60:
	ld (0e19bh),a		;5c60   ; E19B = la clase; su cuadro (C = clase) del juego 16
	ld c,a			;5c63
	ld b,010h		;5c64   ; juego 16
pon_objeto_suelto:
	ld a,(ix+000h)		;5c66   ; dos sprites (C29C y C2A0) en la Y-1 y X de IX, patrones E0h y E4h
	dec a			;5c69   ; Y-1
	ld (0c29ch),a		;5c6a
	ld (0c2a0h),a		;5c6d
	ld a,(ix+001h)		;5c70   ; X
	ld (0c29dh),a		;5c73
	ld (0c2a1h),a		;5c76
	ld a,0e0h		;5c79   ; patron E0h...
	ld (0c29eh),a		;5c7b
	ld a,0e4h		;5c7e   ; ...y E4h
	ld (0c2a2h),a		;5c80
	ld de,0e01dh		;5c83   ; sus dibujos: juego B (16, o 17 el destello), cuadro C, desde el patron E0h
	ld a,002h		;5c86
	call pon_dibujos		;5c88
	ld a,001h		;5c8b   ; C2B7 = 1: la casilla 7 de los choques (p00:4820)
	ld (0c2b7h),a		;5c8d

; ----------------------------------------------------------------------
; Tarea del objeto suelto: si Lupin lo toca (E3E8 = 1) lo coge (sonido 0Eh y su efecto); si no,
; a los 4 segundos desaparece. El destello (E3D6) dura 1 segundo alternando dos cuadros.
; ----------------------------------------------------------------------
tarea_objeto:
	ld a,(0e3d6h)		;5c90   ; destello?
	or a			;5c93
	jp nz,L_5CD3		;5c94
	ld a,(0e199h)		;5c97   ; E199: hay objeto?
	or a			;5c9a
	ret z			;5c9b
	ld a,(0e19ah)		;5c9c   ; E19A: ya cogido o desapareciendo
	or a			;5c9f
	jr nz,L_5CD3		;5ca0
	ld a,(0e3e8h)		;5ca2   ; E3E8 = 1: lo toca Lupin
	cp 001h		;5ca5
	jr nz,L_5CD3		;5ca7
	ld a,00eh		;5ca9   ; el sonido 0Eh
	call suena		;5cab
	ld a,00fh		;5cae   ; los sprites a una esquina de la pantalla
	ld (0c29ch),a		;5cb0
	ld (0c2a0h),a		;5cb3
	ld a,090h		;5cb6   ; a X 90h, Y 0Fh
	ld (0c29dh),a		;5cb8
	ld (0c2a1h),a		;5cbb
	xor a			;5cbe
	ld (0c193h),a		;5cbf   ; C193 = 0
	ld a,001h		;5cc2
	ld (0e19ah),a		;5cc4   ; E19A = 1: cogido
	call efecto_objeto		;5cc7   ; su efecto (p00:5D1E)
L_5CCA:
	di			;5cca   ; se encola para el cuadro siguiente
	ld hl,tarea_objeto		;5ccb
	call encola_tarea		;5cce
	ei			;5cd1
	ret			;5cd2
L_5CD3:
	ld b,004h		;5cd3   ; 4 segundos
	ld a,(0e3d6h)		;5cd5
	or a			;5cd8
	jr z,L_5CF9		;5cd9
	call con_interrupcion_vdp		;5cdb
	ld a,(0e3d7h)		;5cde   ; el destello: cuadro 8 o 9 alternando
	inc a			;5ce1   ; cuadro 8 o 9...
	and 001h		;5ce2
	ld (0e3d7h),a		;5ce4
	add a,008h		;5ce7
	ld c,a			;5ce9
	ld b,011h		;5cea   ; ...del juego 17
	ld de,0e01dh		;5cec
	ld a,002h		;5cef
	call pon_dibujos		;5cf1
	call sin_interrupcion_vdp		;5cf4
	ld b,001h		;5cf7   ; 1 segundo
L_5CF9:
	ld a,(0c193h)		;5cf9   ; C193: los segundos (4, o 1 el destello)
	cp b			;5cfc
	jr c,L_5CCA		;5cfd   ; aun no: otro cuadro
	ld a,0d8h		;5cff   ; se acabo: fuera los sprites
	ld (0c29ch),a		;5d01   ; Y = D8h: fuera
	ld (0c2a0h),a		;5d04
	xor a			;5d07
	ld (0e3d6h),a		;5d08
	ld a,(0e198h)		;5d0b   ; E198: el bit 0 a 0
	and 00fh		;5d0e
	bit 0,a		;5d10
	jr z,L_5D16		;5d12
	res 0,a		;5d14
L_5D16:
	ld (0e198h),a		;5d16
	xor a			;5d19
	ld (0c2b7h),a		;5d1a   ; C2B7 = 0: casilla 7 libre
	ret			;5d1d
efecto_objeto:
	ld a,(0e19bh)		;5d1e   ; segun la clase E19B, por la tabla de detras
	call salta_por_tabla		;5d21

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


efecto_cup_2:
	ld a,002h		;5d46   ; clase 0: dos puntos de CUP
	jr L_5D4C		;5d48
efecto_cup_1:
	ld a,001h		;5d4a   ; clase 1: un punto de CUP
L_5D4C:
	call barra_cup		;5d4c   ; A puntos de CUP
	ret			;5d4f
efecto_cup_a_life:
	ld a,013h		;5d50   ; clase 2: el sonido 13h y la CUP pasa a la LIFE
	call suena		;5d52
	xor a			;5d55
	call barra_cup		;5d56
	ret			;5d59
efecto_E16D_5:
	call suma_E16D		;5d5a   ; clase 3: el contador del marcador de E16D, +5
	ret			;5d5d
efecto_E1C4:
	ld a,014h		;5d5e   ; clase 4: el sonido 14h, E1C4 = 1 (con su reloj C195 a 0): Lupin no se hiere (p00:4855)
	call suena		;5d60
	ld a,001h		;5d63
	ld (0e1c4h),a		;5d65
	xor a			;5d68
	ld (0c195h),a		;5d69
	ret			;5d6c
efecto_E16F_6:
	ld a,(0e16fh)		;5d6d   ; clases 5-7: el contador de E16F, +6
	add a,006h		;5d70
	ld (0e16fh),a		;5d72
	call pinta_E16F		;5d75
	ret			;5d78
efecto_E19F:
	ld a,012h		;5d79   ; clase 8: el sonido 12h, E19F = 1 (reloj C196)
	call suena		;5d7b
	ld a,001h		;5d7e
	ld (0e19fh),a		;5d80
	xor a			;5d83
	ld (0c196h),a		;5d84
	ret			;5d87
efecto_vida:
	ld a,011h		;5d88   ; clase 9: el sonido 11h y una vida
	call suena		;5d8a
	call una_vida_mas		;5d8d
	ret			;5d90
efecto_E1CF:
	ld a,001h		;5d91   ; clase 10: E1CF = 1 (reloj C194)
	ld (0e1cfh),a		;5d93
	xor a			;5d96
	ld (0c194h),a		;5d97
	ret			;5d9a
efecto_E1CA:
	ld a,001h		;5d9b   ; clase 11: E1CA = 1, 500 puntos y sus losetas 4E-51 en el marcador
	ld (0e1cah),a		;5d9d
	ld a,005h		;5da0
	call suma_puntos		;5da2
	call losetas_marcador		;5da5
	call pinta_E1CA		;5da8
	ret			;5dab
efecto_E1D4:
	ld a,001h		;5dac   ; clase 12: E1D4 = 1 y sus losetas 4A-4D en el marcador
	ld (0e1d4h),a		;5dae
	call losetas_marcador		;5db1
	call pinta_E1D4		;5db4
	ret			;5db7
efecto_E1C7:
	ld a,(0e1c2h)		;5db8   ; clase 13: con E1C2 como la 3; si no, E1C7 = 1
	or a			;5dbb
	jp nz,efecto_E16D_5		;5dbc
	ld a,001h		;5dbf
	ld (0e1c7h),a		;5dc1
	xor a			;5dc4
	ld (0e1c8h),a		;5dc5
	ret			;5dc8
efecto_parpadeo:
	ld a,001h		;5dc9   ; clases 14-16: E1CB = 1 (Lupin parpadea), el sonido 15h, reloj C194
	ld (0e1cbh),a		;5dcb
	ld a,015h		;5dce
	call suena		;5dd0
	xor a			;5dd3
	ld (0c194h),a		;5dd4
	ret			;5dd7

; ----------------------------------------------------------------------
; El titulo: "TOHO CINEFILE-SOFT LIBRARY PRESENTS" con su fundido (p00:4930); si no se pulsa espacio,
; el logo que sube (p00:571F) y Clarisse (imagen 0) con la musica 1, 50 segundos; sin tecla, otra vez
; desde el principio. Con espacio en cualquier punto, al menu.
; ----------------------------------------------------------------------
titulo:
	call 09b71h		;5dd8   ; calla la musica, R10 = 8
	ld bc,00a08h		;5ddb
	call 00047h		;5dde   ; BIOS WRTVDP - Writes data in the VDP-register
	call apaga_pantalla		;5de1
	ld hl,(0c185h)		;5de4   ; limpia la VRAM de la pagina
	ld bc,07fffh		;5de7
	xor a			;5dea
	call 0016bh		;5deb   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call 06742h		;5dee   ; p01:6742 y enciende la pantalla
	call enciende_pantalla		;5df1
	xor a			;5df4   ; el color 0 a negro
	ld de,00f00h		;5df5
	call pon_color		;5df8
	ld hl,02c0ch		;5dfb   ; "TOHO CINEFILE-SOFT LIBRARY"
	ld de,0eae0h		;5dfe
	ld b,01ah		;5e01
	call pinta_texto		;5e03
	ld hl,0332ch		;5e06   ; "PRESENTS"
	ld de,0eb00h		;5e09
	ld b,008h		;5e0c
	call pinta_texto		;5e0e
	call fundido_logo		;5e11   ; el fundido (sale con 0 si espacio)
	push af			;5e14
	ld a,077h		;5e15   ; el color 15 a 77h, 7
	ld de,00f07h		;5e17
	call pon_color		;5e1a
	pop af			;5e1d
	or a			;5e1e   ; espacio: al menu
	jr z,prepara_menu		;5e1f
	call borra_32k		;5e21   ; el logo que sube
	ld hl,08000h		;5e24
	ld de,07fd4h		;5e27
	call logo_que_baja		;5e2a
	or a			;5e2d
	jr nz,prepara_menu		;5e2e   ; espacio: al menu
	call borra_pagina		;5e30   ; Clarisse (imagen 0) en 8000h, pantalla entera
	ld hl,08000h		;5e33
	ld de,07fd4h		;5e36
	xor a			;5e39
	call pinta_imagen		;5e3a
	ld a,001h		;5e3d   ; la musica 1
	call suena		;5e3f
	call 09b3fh		;5e42   ; 50 segundos o espacio (p02:9B3F)
	push af			;5e45
	call funde_desde_E670		;5e46   ; funde a negro
	pop af			;5e49
	or a			;5e4a
	jp z,prepara_menu		;5e4b
	jp titulo		;5e4e   ; sin tecla, otra vuelta
prepara_menu:
	call 09b71h		;5e51   ; calla, borra la pagina con 77h y pinta el logo (imagen 1) en 9800h
	call borra_pagina_77		;5e54
	ld hl,08000h		;5e57
	ld de,01800h		;5e5a
	add hl,de			;5e5d
	ld de,07fd4h		;5e5e
	ld a,001h		;5e61
	call pinta_imagen		;5e63
	ld bc,00808h		;5e66   ; R8 = 8
	call 00047h		;5e69   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;5e6c

; ----------------------------------------------------------------------
; El menu: "PLEASE GAME SELECT", "GAME START", "PASS WORD START" y la flecha (loseta 32h); arriba y
; abajo la mueven (DEDB 0 o 1) y espacio elige: GAME START empieza la fase 1 (p01:649B); PASS WORD
; vuelve con DEDB = 1 (el bucle principal va a la pantalla de contrasena).
; ----------------------------------------------------------------------
menu:
	call losetas_marcador		;5e6d
	ld de,0eb18h		;5e70   ; "PLEASE GAME SELECT"
	ld hl,05498h		;5e73
	ld b,012h		;5e76
	call pinta_texto		;5e78
	ld de,0eb30h		;5e7b   ; "GAME START"
	ld hl,05920h		;5e7e
	ld b,00ah		;5e81
	call pinta_texto		;5e83
	ld de,0eb40h		;5e86   ; "PASS WORD START"
	ld hl,05e20h		;5e89
	ld b,00fh		;5e8c
	call pinta_texto		;5e8e
	call enciende_pantalla		;5e91
	call flecha_en_start		;5e94   ; la flecha en GAME START
L_5E97:
	ld a,(0c199h)		;5e97   ; C199: la direccion
	push af			;5e9a
	xor a			;5e9b
	ld (0c199h),a		;5e9c
	pop af			;5e9f
	or a			;5ea0
	jr z,L_5ED1		;5ea1
	bit 0,a		;5ea3   ; arriba: a GAME START
	jr z,L_5EB2		;5ea5
	ld a,(0dedbh)		;5ea7
	or a			;5eaa
	jr z,L_5E97		;5eab
	call flecha_en_start		;5ead
	jr L_5ED1		;5eb0
L_5EB2:
	bit 1,a		;5eb2   ; abajo: a PASS WORD START
	jr z,L_5ED1		;5eb4
	ld a,(0dedbh)		;5eb6
	cp 001h		;5eb9
	jr z,L_5E97		;5ebb
	ld a,001h		;5ebd
	ld (0dedbh),a		;5ebf
	ld hl,0591bh		;5ec2   ; la flecha de un sitio a otro
	xor a			;5ec5
	call pinta_loseta		;5ec6
	ld hl,05e1bh		;5ec9
	ld a,032h		;5ecc
	call pinta_loseta		;5ece
L_5ED1:
	ld a,(0c198h)		;5ed1   ; C198: espacio
	push af			;5ed4
	xor a			;5ed5
	ld (0c198h),a		;5ed6
	pop af			;5ed9
	or a			;5eda
	jp z,L_5E97		;5edb
	bit 0,a		;5ede
	jr z,L_5E97		;5ee0
	ld a,(0dedbh)		;5ee2   ; PASS WORD: vuelve
	or a			;5ee5
	ret nz			;5ee6
	call funde_desde_E690		;5ee7   ; GAME START: funde, la fase 1...
	ld a,001h		;5eea
	ld (0dab1h),a		;5eec
	jp 0649bh		;5eef   ; ...y a jugar
flecha_en_start:
	xor a			;5ef2
	ld (0dedbh),a		;5ef3   ; DEDB = 0: GAME START
	ld hl,0591bh		;5ef6   ; la flecha en GAME START...
	ld a,032h		;5ef9
	call pinta_loseta		;5efb
	ld hl,05e1bh		;5efe   ; ...y borrada en PASS WORD
	xor a			;5f01
	call pinta_loseta		;5f02
	ret			;5f05

; ----------------------------------------------------------------------
; La escena de la fase 3 (p01:7658, al salir de una habitacion llevado por la columna del tipo 17): en la habitacion 1 de la fase 1, con un dibujo de 12 losetas del
; banco 15 y otro de la fase 1, entran Lupin y Goemon; luego el dialogo de p01:6048 ("I WILL GIVE YOU
; MY ZANTETSUKEN...") y a la fase 3.
; ----------------------------------------------------------------------
escena_zantetsuken:
	call sin_sprites_menos_lupin		;5f06   ; fuera los sprites menos los de Lupin, y a la VRAM
	call L_4DB3		;5f09
	call apaga_pantalla		;5f0c
	ld a,002h		;5f0f   ; E1A3 = 2: la habitacion 1 de la fase 1 sin lista (p00:4F52)
	ld (0e1a3h),a		;5f11
	ld a,006h		;5f14
	call cambia_banco		;5f16
	call losetas_de_fase		;5f19
	call entra_en_habitacion		;5f1c
	ld a,00fh		;5f1f   ; 12 losetas del banco 15 (A002) en 4338h: 3 filas de 4
	call cambia_banco		;5f21
	ld hl,(0a002h)		;5f24
	ld (0dabch),hl		;5f27
	ld hl,04338h		;5f2a
	ld d,000h		;5f2d
	ld bc,00403h		;5f2f
L_5F32:
	push bc			;5f32
L_5F33:
	ld a,d			;5f33   ; la loseta D (0, 1, 2...)
	call pinta_loseta		;5f34
	inc d			;5f37   ; la siguiente
	djnz L_5F33		;5f38   ; 4 por fila
	push de			;5f3a
	ld de,003f0h		;5f3b   ; la fila de abajo
	add hl,de			;5f3e
	pop de			;5f3f
	pop bc			;5f40
	dec c			;5f41   ; 3 filas
	jr nz,L_5F32		;5f42
	ld a,006h		;5f44   ; 12 losetas de la fase 1 (sus numeros en (A014) del banco 6) en 5E38h
	call cambia_banco		;5f46
	ld hl,(0a000h)		;5f49   ; las losetas de la fase 1
	ld (0dabch),hl		;5f4c
	ld hl,05e38h		;5f4f
	ld de,(0a014h)		;5f52   ; los numeros de (A014)
	ld bc,00403h		;5f56
L_5F59:
	push bc			;5f59
L_5F5A:
	ld a,(de)			;5f5a   ; cada numero
	call pinta_loseta		;5f5b
	inc de			;5f5e
	djnz L_5F5A		;5f5f
	push de			;5f61
	ld de,003f0h		;5f62   ; la fila de abajo
	add hl,de			;5f65
	pop de			;5f66
	pop bc			;5f67
	dec c			;5f68
	jr nz,L_5F59		;5f69   ; 3 filas
	ld bc,00808h		;5f6b   ; R8 = 8 y enciende
	call 00047h		;5f6e   ; BIOS WRTVDP - Writes data in the VDP-register
	call enciende_pantalla		;5f71
	ld a,022h		;5f74   ; Lupin en (A4h, 90h)...
	ld bc,090a4h		;5f76
	ld de,090b4h		;5f79
	ld h,000h		;5f7c
	ld ix,0c22ch		;5f7e
	call coloca_sprites		;5f82
	ld a,004h		;5f85   ; ...cuatro sprites del juego 0, cuadro 80h (mirando a la izquierda)
	ld bc,00080h		;5f87
	ld de,00001h		;5f8a
	call pon_dibujos		;5f8d
	ld a,022h		;5f90   ; el otro en (A4h, D0h)
	ld bc,0d0a4h		;5f92
	ld de,0d0b4h		;5f95
	ld h,020h		;5f98
	ld ix,0c24ch		;5f9a
	call coloca_sprites		;5f9e
	ld a,004h		;5fa1   ; Goemon: cuatro sprites del juego 13, cuadro 0
	ld bc,00d00h		;5fa3
	ld de,02009h		;5fa6
	call pon_dibujos		;5fa9
	call vacia_cola		;5fac   ; cola nueva
	xor a			;5faf
	ld (0e252h),a		;5fb0
	ld (0e263h),a		;5fb3
	ld (0c2b3h),a		;5fb6
	ld (0daa7h),a		;5fb9
	ld de,09678h		;5fbc   ; dos objetos de tipo 17 en 9678h
	call objeto_tipo_17		;5fbf
	ld de,09678h		;5fc2
	call objeto_tipo_17		;5fc5
	ld hl,00102h		;5fc8   ; E3D2 = E3D4 = 0102h: la espera de cada paso
	ld (0e3d2h),hl		;5fcb
	ld (0e3d4h),hl		;5fce
	di			;5fd1   ; las tareas de la escena (p01:60D7) y del objeto (p02:8E86)
	ld hl,060d7h		;5fd2
	call encola_tarea		;5fd5
	ld hl,08e86h		;5fd8
	call encola_tarea		;5fdb
	ei			;5fde
	ld a,003h		;5fdf
	ld (0e1a2h),a		;5fe1
	ld a,001h		;5fe4
	ld (0c183h),a		;5fe6
L_5FE9:
	call siguiente_tarea		;5fe9   ; hasta que la X del sprite de C24D llega a A8h
	ld a,(0c24dh)		;5fec
	cp 0a8h		;5fef
	jr nc,L_5FE9		;5ff1
	call 09b71h		;5ff3   ; calla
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
