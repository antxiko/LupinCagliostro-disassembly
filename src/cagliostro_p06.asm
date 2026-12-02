; ==========================================================================
; LUPIN III - CAGLIOSTRO NO SHIRO - Toho (1987) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 06 (en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS directorio_fase: Directorio del banco de la fase 1 (p00:4FD4): losetas
;   (A000, p00:4FCD), tabla de listas (A002, p00:4FF3) y los mapas de las 8
;   habitaciones (A004+2*h, p00:5000)
;   0xa000..0xa014  (20 bytes)
DATA_directorio_fase:
	defb 022h,0a0h,030h,0bdh,0e2h,0aeh,0e0h,0b0h,078h,0b2h,068h,0b4h,04fh,0b6h,009h,0b8h	; a000  ".0.....x.h.O...
	defb 093h,0b9h,060h,0bbh	; a010

; ----------------------------------------------------------------------
; DATOS directorio_fase_A014: Palabra 10 del directorio del banco 6: las 12
;   losetas que p00:5F52 pinta en 3 filas de 4
;   0xa014..0xa016  (2 bytes)
DATA_directorio_fase_A014:
	defb 016h,0a0h	; a014

; ----------------------------------------------------------------------
; DATOS losetas_5F52: 12 numeros de loseta de la fase 1 que p00:5F5A pinta en
;   3 filas de 4 (p00:5F56: bc = 0403h)
;   0xa016..0xa022  (12 bytes)
DATA_losetas_5F52:
	defb 01bh,01ch,01dh,01eh,03dh,018h,019h,01ah,01bh,01ch,01dh,01eh	; a016  ....=.......

; ----------------------------------------------------------------------
; DATOS losetas_fase: Losetas de 8x8 de la fase 1, 32 bytes cada una (4 por
;   linea, 2 puntos por byte): 118. p00:4559 pinta la que pide el mapa desde
;   (DABC)
;   0xa022..0xaee2  (3776 bytes)
DATA_losetas_fase:
	defb 077h,077h,077h,077h,077h,077h,077h,077h,0e9h,0e9h,0e9h,0ech,0cch,0cch,0cch,0cch	; a022  wwwwwwww........
	defb 077h,077h,077h,077h,07ch,099h,09ch,0c7h,07ch,09eh,09ch,0c7h,077h,0ceh,09ch,077h	; a032  wwww|...|...w..w
	defb 077h,077h,077h,077h,077h,07dh,077h,077h,077h,0a9h,0cch,077h,077h,09dh,0cch,077h	; a042  wwwww}www..ww..w
	defb 077h,0deh,07ch,077h,077h,0d9h,09ch,077h,077h,0deh,0cch,077h,077h,09eh,0cch,077h	; a052  w.|ww..ww..ww..w
	defb 077h,0a9h,0cch,077h,077h,099h,0cch,077h,077h,0d9h,09ch,077h,077h,0d9h,07ch,077h	; a062  w..ww..ww..ww.|w
	defb 077h,099h,0cch,077h,077h,0ddh,0cch,077h,077h,07dh,0c7h,077h,077h,07dh,0c7h,077h	; a072  w..ww..ww}.ww}.w
	defb 07eh,0cdh,0ech,0dch,07eh,0edh,0eeh,0deh,07eh,0cdh,0ech,0dch,07eh,0edh,0eeh,0deh	; a082  ~...~...~...~...
	defb 07eh,0cdh,0ech,0dch,07eh,0edh,0eeh,0deh,07eh,0cdh,0ech,0dch,07eh,0edh,0eeh,0deh	; a092  ~...~...~...~...
	defb 0e7h,0dch,0ech,07ch,0c7h,0deh,0cch,077h,0e7h,0dch,0ech,07ch,0c7h,0deh,0cch,077h	; a0a2  ...|...w...|...w
	defb 0e7h,0dch,0ech,07ch,0c7h,0deh,0cch,077h,0e7h,0dch,0ech,07ch,0c7h,0deh,0cch,077h	; a0b2  ...|...w...|...w
	defb 0eeh,0cch,07ch,0c7h,0e7h,07ch,07ch,0c7h,0eeh,0cch,07ch,0c7h,0e7h,07ch,07ch,0c7h	; a0c2  ..|..||...|..||.
	defb 0eeh,0cch,07ch,0c7h,0e7h,07ch,07ch,0c7h,0eeh,0cch,07ch,0c7h,0e7h,07ch,07ch,0c7h	; a0d2  ..|..||...|..||.
	defb 077h,0ebh,0deh,0edh,07bh,0deh,0ech,0eeh,07eh,0deh,07eh,0bbh,07eh,0ech,0cch,0eeh	; a0e2  w...{...~.~.~...
	defb 07eh,0cch,0ceh,0e7h,07eh,0eeh,0e7h,0cch,07eh,0ech,0eeh,07ch,07eh,0ceh,0eeh,0cch	; a0f2  ~...~...~..|~...
	defb 0ech,0cbh,0cch,077h,0ech,0cch,0cch,0c7h,0eeh,07ch,0cch,0c7h,0cch,0c7h,0c7h,0c7h	; a102  ...w.....|......
	defb 07eh,0cch,07ch,077h,077h,0e7h,0c7h,0c7h,0eeh,0e7h,07ch,0c7h,0eeh,07ch,07ch,077h	; a112  ~.|ww.....|..||w
	defb 077h,077h,077h,077h,077h,077h,077h,077h,07ah,07ah,0a7h,07ah,077h,077h,077h,077h	; a122  wwwwwwwwzz.zwwww
	defb 077h,07ah,077h,077h,0a7h,0aeh,0aah,07ah,0a7h,077h,077h,077h,077h,0a7h,077h,0a7h	; a132  wzww...z.wwww.w.
	defb 07eh,0cdh,0ech,0dch,07eh,0ceh,0deh,0deh,07eh,0cdh,0cdh,0dch,07eh,0edh,0ech,0deh	; a142  ~...~...~...~...
	defb 07eh,0cdh,0e7h,0c7h,07eh,0edh,0cch,0dch,07eh,0cch,0ech,0dch,07eh,0edh,0eeh,0deh	; a152  ~...~...~...~...
	defb 0eeh,0cch,077h,0c7h,0e7h,07ch,077h,0c7h,0eeh,0cch,077h,077h,077h,07ch,077h,0c7h	; a162  ..w..|w...www|w.
	defb 0eeh,077h,077h,0c7h,0e7h,07ch,077h,0c7h,0eeh,0cch,077h,0c7h,0e7h,07ch,077h,0c7h	; a172  .ww..|w...w..|w.
	defb 077h,077h,07ch,07ch,07ch,077h,077h,077h,077h,07ch,0c7h,0c7h,077h,077h,077h,07ch	; a182  ww|||wwww|..www|
	defb 077h,0c7h,0c7h,077h,077h,077h,077h,07ch,07ch,0c7h,07ch,077h,077h,077h,077h,077h	; a192  w..wwww||.|wwwww
	defb 0aah,07ah,07eh,0eeh,077h,077h,077h,077h,0aah,0aah,0eah,0a7h,0eeh,0eah,0aah,0aah	; a1a2  .z~.wwww........
	defb 0eah,077h,0a7h,0aah,077h,077h,077h,077h,077h,07eh,0eeh,0eeh,07dh,0ddh,0ddh,0ddh	; a1b2  .w..wwwww~..}...
	defb 077h,077h,07bh,0bbh,077h,077h,0bbh,0bch,077h,077h,0bbh,0c7h,077h,077h,0eeh,0ebh	; a1c2  ww{.ww..ww..ww..
	defb 077h,077h,0eeh,0ceh,077h,07eh,0eeh,0bdh,077h,07ch,0c7h,0cdh,077h,07ch,0cch,0ddh	; a1d2  ww..w~..w|..w|..
	defb 0ffh,0cch,0ddh,0ddh,0cbh,0fdh,0ddh,0ddh,07ch,0bfh,0deh,0ddh,0b7h,07ch,0ceh,0edh	; a1e2  ........|....|..
	defb 0ceh,0bdh,0fch,0eeh,0beh,0eeh,0ceh,0eeh,0bch,0c7h,0edh,0ddh,0dch,07eh,0eeh,0edh	; a1f2  .............~..
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ebh,0d9h,0ddh,0ddh,0dch,0ddh,0ddh	; a202  ................
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0dch,0ddh,0ddh,0ddh,0bbh,09ch,0cdh,0ddh,0ddh,0c9h,0ddh	; a212  ................
	defb 0ddh,0ddh,0dch,0ffh,0ddh,0ddh,0dfh,0bch,0ddh,0ddh,0fbh,0c7h,0ddh,0dch,0c7h,07bh	; a222  ...............{
	defb 0ddh,0efh,0dbh,0ech,0ddh,0deh,0eeh,0ebh,0ddh,0ddh,0dch,0cbh,0ddh,0ddh,0d7h,0cdh	; a232  ................
	defb 0bbh,0b7h,077h,077h,0cbh,0bbh,077h,077h,07ch,0bbh,077h,077h,0beh,0eeh,077h,077h	; a242  ..ww..ww|.ww..ww
	defb 0ech,0eeh,077h,077h,0dbh,0eeh,0e7h,077h,0dch,07ch,0c7h,077h,0ddh,0cch,0c7h,077h	; a252  ..ww...w.|.w...w
	defb 077h,07eh,0edh,0bbh,077h,07eh,0edh,0deh,077h,07eh,0bdh,0bch,077h,07eh,0edh,0ech	; a262  w~..w~..w~..w~..
	defb 077h,07ch,0cdh,0cdh,077h,077h,0ceh,07eh,077h,077h,077h,0fbh,077h,077h,077h,0feh	; a272  w|..ww.~www.www.
	defb 0feh,07eh,0eeh,0ddh,0e7h,0ceh,0edh,0ddh,0cch,0ceh,0edh,0ddh,0e7h,0eeh,0eeh,0ddh	; a282  .~..............
	defb 0beh,0cch,0edh,0ddh,0feh,0cch,0edh,0ddh,0ech,0ceh,0ddh,0ddh,0c7h,07eh,0e7h,099h	; a292  .............~..
	defb 0dbh,0ddh,0ddh,0ddh,0dch,0ddh,0ddh,0cdh,0cdh,0ddh,0ddh,0ddh,0ddh,0ddh,0bbh,0cdh	; a2a2  ................
	defb 0ddh,0ddh,0dch,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0edh,097h,079h,099h,077h	; a2b2  .............y.w
	defb 0ddh,0ddh,0deh,0efh,0ddh,0ddh,0dch,0ceh,0ddh,0ddh,0ddh,0ech,0dch,0ddh,0ddh,0ceh	; a2c2  ................
	defb 0ddh,0cdh,0ddh,0ebh,0eeh,07eh,0ddh,0efh,0e7h,077h,0edh,0ceh,099h,099h,077h,077h	; a2d2  .....~...w....ww
	defb 0bbh,0deh,0e7h,077h,0edh,0deh,0e7h,077h,0cbh,0dbh,0e7h,077h,0ceh,0deh,0e7h,077h	; a2e2  ...w...w...w...w
	defb 0dch,0dch,0c7h,077h,0e7h,0ech,077h,077h,0bfh,077h,077h,077h,0efh,077h,077h,077h	; a2f2  ...w..ww.www.www
	defb 0cch,0cch,0c7h,0cch,077h,077h,077h,07ch,0cch,077h,077h,07ch,0c7h,0c7h,077h,077h	; a302  ....www|.ww|..ww
	defb 0cch,077h,0c9h,099h,0cch,079h,099h,097h,07ch,079h,07ch,09ch,0cch,07ch,09ch,0cch	; a312  .w...y..|y|..|..
	defb 0c7h,0c7h,077h,07ch,07ch,077h,077h,099h,0cch,07ch,099h,077h,077h,0cch,0c9h,0cch	; a322  ..w||ww..|.ww...
	defb 099h,097h,0c7h,077h,099h,099h,07ch,0c7h,0c7h,097h,077h,0cch,0cch,077h,077h,077h	; a332  ...w..|...w..www
	defb 0cch,0cch,0c7h,0c7h,099h,097h,0cch,0cch,09ch,079h,07ch,07ch,0c7h,077h,07ch,0cch	; a342  .........y||.w|.
	defb 077h,077h,077h,099h,077h,077h,079h,09ch,0c7h,077h,079h,0cch,0cch,07ch,0cch,07ch	; a352  www.wwy..wy..|.|
	defb 07ch,0cch,07ch,0c7h,077h,077h,077h,0cch,0cch,077h,077h,0c7h,077h,077h,0cch,0cch	; a362  |.|.www..ww.ww..
	defb 099h,099h,09ch,07ch,099h,0c9h,09ch,0cch,0cch,09ch,077h,0c7h,0cch,0c7h,077h,07ch	; a372  ...|......w...w|
	defb 077h,077h,077h,077h,099h,099h,097h,0c7h,099h,099h,099h,07ch,099h,0c9h,079h,097h	; a382  wwww.......|..y.
	defb 079h,09ch,0c9h,0c7h,099h,07ch,0cch,0c7h,0cch,0cch,0c7h,077h,077h,077h,077h,077h	; a392  y....|.....wwwww
	defb 077h,077h,099h,099h,077h,099h,099h,099h,0c7h,099h,07ch,09ch,0c7h,099h,0c9h,0cch	; a3a2  ww..w.....|.....
	defb 0c7h,079h,0cch,07ch,0c7h,077h,0cch,0cch,0c7h,077h,077h,077h,07ch,07ch,0c7h,0c7h	; a3b2  .y.|.w...www||..
	defb 097h,077h,0cch,0c7h,0c9h,099h,07ch,07ch,07ch,09ch,07ch,0c7h,0cch,0cch,07ch,07ch	; a3c2  .w....|||.|...||
	defb 0cch,077h,077h,077h,077h,077h,077h,099h,077h,077h,079h,099h,077h,079h,099h,097h	; a3d2  .wwwwww.wwy.wy..
	defb 077h,077h,077h,077h,0c7h,077h,077h,07ch,0cch,077h,077h,07ch,0cch,0cch,07ch,07ch	; a3e2  wwww.ww|.ww|..||
	defb 077h,07ch,0cch,07ch,099h,097h,0cch,077h,09ch,09ch,07ch,07ch,097h,077h,07ch,0cch	; a3f2  w|.|...w..||.w|.
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,079h,0cch,0cch,0cch,07ch,09ch,0cch	; a402  .........y...|..
	defb 0cch,09ch,0cch,0cch,0cch,0cch,0c9h,0c9h,0cch,0cch,0cch,09ch,0cch,0cch,0cch,0cch	; a412  ................
	defb 0cch,0c7h,077h,0ech,0cch,07eh,0eeh,07eh,0c7h,0eeh,07ch,0e7h,07eh,0ech,0cch,0ceh	; a422  ..w..~.~..|.~...
	defb 07eh,07ch,0c7h,099h,07eh,0cch,0c9h,079h,07eh,0cch,079h,0c9h,077h,077h,07ch,07ch	; a432  ~|..~..y~.y.ww||
	defb 0cch,0cch,097h,0cch,0cch,0cch,0c9h,07ch,0c9h,07ch,0cch,0cch,0cch,097h,0cch,0c7h	; a442  .......|.|......
	defb 0cch,097h,07ch,077h,0c7h,0cch,0c7h,07eh,0cch,0cch,077h,0e7h,0cch,0c7h,077h,0ech	; a452  ..|w...~..w...w.
	defb 0cch,0c9h,077h,077h,0c7h,097h,077h,077h,0cch,0c7h,077h,077h,077h,077h,077h,077h	; a462  ..ww..ww..wwwwww
	defb 097h,077h,077h,077h,0c7h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; a472  .www.wwwwwwwwwww
	defb 0cch,0cch,077h,07eh,0cch,077h,077h,0ceh,0c7h,07eh,0ech,07eh,07eh,0ech,0cch,07ch	; a482  ..w~.ww..~.~~..|
	defb 0ech,07ch,07ch,097h,0cch,0cch,099h,09ch,0c7h,097h,0cch,097h,0cch,0c9h,0c9h,077h	; a492  .||............w
	defb 0c7h,0c9h,0c9h,097h,0cch,097h,0c9h,0c7h,0cch,0c9h,0c7h,077h,079h,0c7h,077h,077h	; a4a2  ...........wy.ww
	defb 0cch,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; a4b2  .wwwwwwwwwwwwwww
	defb 0cch,0cch,0cch,0cch,0cch,07ch,0c7h,0cch,0cch,0cch,0c7h,0c7h,0c7h,0cch,0cch,077h	; a4c2  .....|.........w
	defb 0cch,077h,077h,077h,077h,0ech,0ech,0c7h,0eeh,0c7h,0cch,0e7h,0ech,0cch,097h,0c7h	; a4d2  .wwww...........
	defb 0cch,0c7h,077h,0cch,077h,0eeh,0ech,07ch,0eeh,0cch,079h,0c7h,0e7h,0cch,0cch,097h	; a4e2  ..w.w..|..y.....
	defb 0ech,0cch,0cch,0c7h,0cch,0c9h,079h,097h,07eh,0cch,099h,0c7h,077h,077h,0c7h,077h	; a4f2  ......y.~...ww.w
	defb 0c7h,077h,077h,077h,07eh,0eeh,0ceh,0c7h,0e9h,09ch,0cch,097h,0ech,0c7h,07ch,097h	; a502  .www~.........|.
	defb 07ch,0cch,09ch,097h,077h,0c9h,099h,0c7h,077h,0cch,077h,077h,077h,077h,077h,077h	; a512  |...w...w.wwwwww
	defb 077h,077h,0cch,0cch,077h,077h,07ch,079h,077h,077h,07ch,09ch,077h,077h,077h,077h	; a522  ww..ww|yww|.wwww
	defb 077h,077h,077h,07eh,077h,077h,077h,07ch,077h,077h,077h,077h,077h,077h,077h,077h	; a532  www~www|wwwwwwww
	defb 09ch,077h,07ch,0cch,0c7h,0eeh,0e7h,0cch,07eh,0c7h,0cch,07ch,0ech,0cch,07ch,0c7h	; a542  .w|.....~..|..|.
	defb 0cch,07ch,077h,0c7h,0c7h,0cch,0c7h,097h,0c7h,0c7h,0cch,097h,0c9h,0c7h,079h,077h	; a552  .|w...........yw
	defb 07eh,09ch,09ch,07ch,07ch,09ch,079h,0cch,077h,07ch,09ch,0cch,077h,077h,07ch,097h	; a562  ~..||.y.w|..ww|.
	defb 077h,077h,077h,0cch,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; a572  www.wwwwwwwwwwww
	defb 0c7h,077h,0cch,0cch,0cch,077h,077h,0cch,0c7h,0eeh,0e7h,07ch,0c7h,0ech,0cch,0c7h	; a582  .w...ww....|....
	defb 07eh,0c7h,0c7h,0cch,0ech,07ch,0cch,07ch,07ch,0cch,07ch,07ch,077h,0cch,0c7h,0cch	; a592  ~....|.||.||w...
	defb 0cch,07ch,0cch,0cch,0c7h,09ch,0cch,0cch,0cch,0cch,0cch,0cch,07ch,0cch,079h,0cch	; a5a2  .|..........|.y.
	defb 077h,0cch,0cch,0cch,0c7h,07ch,0cch,07ch,07ch,077h,0cch,0cch,0cch,077h,07ch,0cch	; a5b2  w....|.||w...w|.
	defb 0cch,0cch,0cch,0cch,0cch,07ch,0c7h,0cch,07ch,07ch,0cch,0cch,077h,0cch,0cch,07ch	; a5c2  .....|..||..w..|
	defb 077h,077h,077h,0cch,077h,07eh,0eeh,077h,077h,0ech,07ch,0ech,07eh,0e9h,0cch,0cch	; a5d2  www.w~.ww.|.~...
	defb 0cch,0c7h,0c7h,0cch,07ch,0cch,0cch,0cch,0cch,07ch,077h,0cch,0c7h,0cch,0cch,07ch	; a5e2  ....|....|w....|
	defb 0cch,0cch,07ch,0cch,07ch,07ch,0c7h,0cch,07ch,0cch,0cch,0cch,0c7h,0cch,07ch,0c7h	; a5f2  ..|.||..|.....|.
	defb 0c7h,0c7h,0cch,0cch,077h,0cch,0c7h,0c7h,0cch,0cch,097h,07ch,0c9h,07ch,0cch,09ch	; a602  ....w......|.|..
	defb 0cch,0c7h,0cch,0c7h,0c7h,0c9h,0c7h,0cch,079h,0cch,0c9h,079h,0cch,0cch,07ch,0cch	; a612  ........y..y..|.
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,0c7h	; a622  wwwwwwwwwwwwwww.
	defb 0c7h,0cch,0cch,0cch,0cch,09ch,09ch,09ch,077h,077h,09ch,077h,077h,077h,09ch,077h	; a632  ........ww.www.w
	defb 077h,077h,07ch,077h,077h,077h,07ch,077h,077h,077h,07eh,077h,077h,0c7h,0ceh,077h	; a642  ww|www|www~ww..w
	defb 077h,077h,07ch,077h,09eh,09ch,0ech,07eh,077h,077h,077h,077h,077h,077h,077h,077h	; a652  ww|w...~wwwwwwww
	defb 077h,077h,077h,0c7h,077h,077h,07ch,0cch,077h,077h,07ch,0c7h,0c7h,0c7h,0cch,0c7h	; a662  www.ww|.ww|.....
	defb 07ch,0cch,077h,09ch,0ceh,0e7h,09ch,09eh,077h,0c7h,077h,077h,077h,0c7h,077h,077h	; a672  |.w.....w.www.ww
	defb 077h,077h,097h,0c7h,0cch,077h,077h,077h,09ch,09ch,07ch,0cch,077h,077h,077h,077h	; a682  ww...www..|.wwww
	defb 077h,077h,077h,077h,077h,0c7h,077h,07ch,0eeh,0cch,07ch,0cch,077h,07ch,07ch,0cch	; a692  wwwww.w|..|.w||.
	defb 07ch,077h,077h,0c7h,077h,0c7h,077h,0c7h,0cch,0eeh,0cch,0cch,077h,0cch,077h,077h	; a6a2  |ww.w.w.....w.ww
	defb 077h,09ch,077h,077h,077h,09ch,077h,077h,09eh,079h,09ch,0c9h,077h,077h,077h,0cch	; a6b2  w.www.ww.y..www.
	defb 077h,0c7h,077h,077h,077h,0c7h,077h,0c7h,0cch,0cch,0cch,0cch,077h,07ch,0c7h,0cch	; a6c2  w.www.w.....w|..
	defb 077h,077h,077h,077h,0cch,0c7h,0cch,0cch,0e9h,0ech,099h,0c9h,07ch,07ch,077h,0c7h	; a6d2  wwww........||w.
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0c7h,09ch,0cch,0cch,0cch,079h	; a6e2  ...............y
	defb 0cch,0cch,0cch,0c7h,0cch,0cch,0cch,077h,0cch,0cch,0cch,079h,0cch,0cch,0cch,079h	; a6f2  .......w...y...y
	defb 0cch,0cch,0c7h,07ch,0cch,0cch,077h,077h,0cch,0cch,077h,077h,0cch,0c7h,077h,077h	; a702  ...|..ww..ww..ww
	defb 0cch,077h,077h,077h,0c7h,077h,077h,077h,077h,077h,077h,077h,077h,07ch,0c9h,0c7h	; a712  .www.wwwwwwww|..
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,07ch,0cch,0cch,0cch,079h,0cch,0cch,0cch	; a722  ........|...y...
	defb 077h,09ch,0cch,0cch,077h,09ch,0cch,0cch,077h,079h,0cch,0cch,077h,077h,079h,0cch	; a732  w...w...wy..wwy.
	defb 0cch,0cch,0c9h,077h,0cch,0c9h,099h,077h,0c9h,077h,077h,077h,0c7h,077h,077h,077h	; a742  ...w...w.www.www
	defb 0c7h,077h,077h,077h,0c7h,077h,077h,07ch,077h,077h,077h,0cch,077h,077h,077h,07ch	; a752  .www.ww|www.www|
	defb 077h,077h,07ch,0cch,077h,07ch,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; a762  ww|.w|wwwwwwwwww
	defb 077h,07ch,077h,0cch,077h,077h,077h,077h,077h,0c7h,07ch,077h,077h,07ch,0cch,077h	; a772  w|w.wwwww.|ww|.w
	defb 077h,077h,07ch,0cch,0c9h,077h,07ch,0cch,0c7h,097h,079h,0cch,077h,077h,079h,0cch	; a782  ww|..w|...y.wwy.
	defb 077h,077h,077h,09ch,077h,077h,077h,09ch,0c9h,0c7h,077h,079h,0cch,079h,077h,077h	; a792  www.www...wy.yww
	defb 0cch,0cch,0cch,0cch,0cch,079h,0cch,0cch,0cch,077h,0c9h,09ch,0cch,097h,077h,079h	; a7a2  .....y...w....wy
	defb 0cch,0c7h,077h,077h,0cch,077h,077h,077h,0c9h,077h,077h,077h,0c7h,077h,077h,07ch	; a7b2  ..ww.www.www.ww|
	defb 0c7h,077h,0cch,077h,0c7h,077h,077h,077h,0c7h,07ch,077h,0cch,077h,07ch,0cch,0c7h	; a7c2  .w.w.www.|w.w|..
	defb 077h,077h,077h,07ch,077h,077h,099h,09ch,077h,077h,09ch,0cch,0cch,079h,0cch,0cch	; a7d2  www|ww..ww...y..
	defb 0cch,0cch,0c7h,0c7h,099h,097h,0cch,0cch,09ch,079h,07ch,07ch,0c7h,077h,09ch,0cch	; a7e2  .........y||.w..
	defb 077h,077h,097h,0cch,077h,077h,07ch,07ch,0c7h,077h,07ch,07ch,0cch,07ch,0cch,077h	; a7f2  ww..ww||.w||.|.w
	defb 0cch,0cch,0cch,0cch,07ch,0cch,0c9h,0cch,07ch,0cch,0cch,07ch,07ch,0cch,0cch,0cch	; a802  ....|...|..||...
	defb 07ch,0cch,0cch,0c7h,077h,0cch,09ch,0c7h,077h,0cch,079h,0cch,077h,07ch,0c7h,09ch	; a812  |...w...w.y.w|..
	defb 0c7h,077h,07ch,077h,077h,077h,0cch,0c7h,077h,077h,077h,07ch,0c7h,07ch,0cch,077h	; a822  .w|www..www|.|.w
	defb 0c7h,07ch,0c7h,07ch,07ch,077h,077h,0cch,0cch,077h,0cch,0cch,0cch,0c7h,07ch,0cch	; a832  .|.||ww..w....|.
	defb 077h,07ch,0c7h,0cch,077h,077h,0c7h,07ch,077h,077h,077h,07ch,0c7h,077h,077h,077h	; a842  w|..ww.|www|.www
	defb 0c7h,077h,077h,077h,0c9h,07ch,097h,077h,0cch,09ch,0cch,097h,0cch,0cch,0cch,099h	; a852  .www.|.w........
	defb 0cch,0cch,07ch,0cch,0cch,0cch,07ch,0cch,0cch,077h,0cch,0cch,077h,0c7h,09ch,0cch	; a862  ..|...|..w..w...
	defb 079h,097h,09ch,0cch,077h,077h,099h,0cch,077h,077h,07ch,0cch,077h,077h,07ch,0cch	; a872  y...ww..ww|.ww|.
	defb 07eh,0cdh,0ech,0dch,07eh,0edh,0eeh,0deh,0e7h,0ech,0cch,0dch,0c7h,0c7h,077h,0cch	; a882  ~...~.........w.
	defb 077h,077h,077h,077h,0eeh,07ch,07ch,07ch,0c7h,0c7h,0cch,07ch,07ch,07ch,0cch,0cch	; a892  wwww.|||...|||..
	defb 0e7h,0dch,0ech,07ch,0c7h,0deh,0cch,07ch,0e7h,0dch,0ech,07ch,0c7h,07eh,0cch,07ch	; a8a2  ...|...|...|.~.|
	defb 077h,077h,077h,077h,0cch,07ch,07eh,07eh,0ech,0cch,0cch,07ch,0eeh,0cch,077h,0cch	; a8b2  wwww.|~~...|..w.
	defb 0eeh,0cch,07ch,0c7h,0e7h,0cch,07ch,0c7h,0eeh,09ch,07ch,077h,0c7h,0c7h,077h,077h	; a8c2  ..|...|...|w..ww
	defb 077h,077h,077h,077h,0cch,07ch,07ch,0cch,0eeh,0c7h,0cch,07ch,0c7h,0cch,077h,0cch	; a8d2  wwww.||....|..w.
	defb 077h,077h,077h,077h,077h,077h,077h,077h,0aah,077h,0a7h,0a7h,0a7h,077h,077h,077h	; a8e2  wwwwwwww.w...www
	defb 077h,077h,0a7h,0a7h,077h,0aah,0eah,07ah,077h,077h,077h,0a7h,0a7h,0aah,077h,077h	; a8f2  ww..w..zwww...ww
	defb 077h,077h,077h,077h,077h,077h,077h,077h,0c9h,09ch,09ch,0c9h,0cch,07ch,07ch,07ch	; a902  wwwwwwww.....|||
	defb 077h,077h,077h,077h,07ch,077h,077h,0c7h,07ch,0cch,09ch,0a7h,077h,0cch,09ah,077h	; a912  wwww|ww.|...w..w
	defb 077h,077h,077h,077h,077h,07ch,077h,077h,077h,0c9h,07ah,077h,077h,0cch,0aah,077h	; a922  wwwww|www.zww..w
	defb 077h,0cch,07ah,077h,077h,0cch,0cah,077h,077h,0cch,07ah,077h,077h,0cch,0aah,077h	; a932  w.zww..ww.zww..w
	defb 077h,0ach,07ah,077h,077h,0cch,07ah,077h,077h,0ach,0cah,077h,077h,0cch,07ah,077h	; a942  w.zww.zww..ww.zw
	defb 077h,0cch,0aah,077h,077h,0cch,0aah,077h,077h,07ch,0a7h,077h,077h,07ch,0a7h,077h	; a952  w..ww..ww|.ww|.w
	defb 0aeh,0aeh,0aah,077h,0eeh,0e7h,077h,077h,077h,077h,0aah,0aah,0a7h,07ah,0edh,0eeh	; a962  ...w..wwww...z..
	defb 0a7h,07eh,07eh,0aah,077h,077h,077h,0aah,0eeh,0eeh,0e7h,077h,0d7h,0e7h,07eh,077h	; a972  .~~.www....w..~w
	defb 0aah,0cah,0cah,0cah,0aah,0aah,0ach,0aah,0cah,0cah,0aah,0aah,0aah,0aah,0aah,0aah	; a982  ................
	defb 0cah,0cah,099h,0aah,0ach,09ah,0ach,0ach,0cah,0aah,0aah,0cah,0aah,0ach,0aah,0aah	; a992  ................
	defb 0cah,0aah,0cah,0cah,0ach,0ach,0ach,0a9h,0cah,0aah,0aah,0cah,0aah,0ach,09ch,0aah	; a9a2  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0cah,0ach,0aah,0aah,0aah	; a9b2  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0ach,0ach,0cah,0cah,0aah,0cah,0ach,0ach,0aah,0a9h	; a9c2  ................
	defb 0aah,0aah,0cah,0cah,0aah,0aah,0aah,0aah,0aah,0c9h,0aah,0aah,0ach,0ach,0aah,0aah	; a9d2  ................
	defb 0cah,0aah,0aah,0cah,0ach,0aah,0ach,0ach,0aah,0aah,0aah,0aah,0ach,0aah,0aah,0aah	; a9e2  ................
	defb 0aah,0aah,0cah,0cah,0aah,0a9h,0cah,0aah,09ah,0cah,0cah,0cah,0ach,0aah,0aah,0aah	; a9f2  ................
	defb 0cch,07ah,07eh,0eeh,0c7h,077h,077h,077h,0c7h,0aah,0eah,0a7h,07eh,0eah,0aah,0aah	; aa02  .z~..www....~...
	defb 07ah,077h,0a7h,0aah,077h,077h,077h,077h,077h,07eh,0eeh,0eeh,07dh,0ddh,0ddh,0ddh	; aa12  zw..wwwww~..}...
	defb 0cah,0cah,0aah,077h,0aah,0aah,0a7h,077h,0aah,0cah,0a7h,07ah,0ach,0aah,0a7h,077h	; aa22  ...w...w...z...w
	defb 0aah,0a7h,077h,077h,0aah,0a7h,0aah,07ah,0aah,0a7h,077h,077h,0cah,077h,077h,0a7h	; aa32  ..ww...z..ww.ww.
	defb 0aah,07ah,07eh,0eeh,0a7h,077h,077h,077h,0a7h,0aah,0eah,0a7h,07eh,0eah,0aah,0aah	; aa42  .z~..www....~...
	defb 07ah,077h,0a7h,0aah,077h,077h,077h,077h,077h,07eh,0eeh,0eeh,07dh,0ddh,0ddh,0ddh	; aa52  zw..wwwww~..}...
	defb 077h,0aah,0aah,0aah,077h,07ah,0cah,0cah,0aah,07ah,0aah,0ach,0a7h,07ah,0aah,0aah	; aa62  w...wz...z...z..
	defb 077h,077h,07ah,0cah,077h,0aah,07ah,0aah,077h,077h,07ah,0ach,0a7h,0aah,077h,0aah	; aa72  wwz.w.z.wwz...w.
	defb 077h,077h,077h,077h,07ah,07ah,07ah,07ah,07ah,0aah,0aah,0aah,07ah,07bh,0a7h,0b7h	; aa82  wwwwzzzzz...z{..
	defb 07fh,0ffh,0ffh,0ffh,07bh,0bbh,0bbh,0bbh,07bh,0bbh,0bbh,0bbh,077h,077h,077h,077h	; aa92  ....{...{...wwww
	defb 07eh,0eeh,0eeh,0eeh,07eh,0eeh,0eeh,0eeh,07eh,0eeh,0eeh,0eeh,07ch,0eeh,0eeh,0ceh	; aaa2  ~...~...~...|...
	defb 07ch,0cch,0c7h,0cch,077h,0cch,0cch,0cch,077h,077h,07ch,0cch,077h,077h,077h,077h	; aab2  |...w...ww|.wwww
	defb 0eeh,0ech,07ch,077h,0ech,0e7h,0cch,0c7h,07eh,0cch,0cch,077h,0ech,0cch,07ch,0c7h	; aac2  ..|w....~..w..|.
	defb 0cch,0cch,0cch,077h,0c7h,0cch,0cch,077h,0cch,0cch,077h,077h,077h,077h,077h,077h	; aad2  ...w...w..wwwwww
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; aae2  wwwwwwwwwwwwwwww
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; aaf2  wwwwwwwwwwwwwwww
	defb 0aeh,0aeh,0a7h,0aah,0eeh,0e7h,077h,07ah,077h,077h,0aah,07ah,0a7h,07ah,0edh,0e7h	; ab02  ......wzww.z.z..
	defb 0a7h,07eh,07eh,0a7h,077h,077h,077h,0a7h,0eeh,0eeh,0e7h,077h,0d7h,0eeh,07eh,077h	; ab12  .~~.www....w..~w
	defb 0cch,077h,077h,077h,07ch,0c7h,077h,077h,0cch,0c7h,0c7h,077h,0c7h,0cch,0cch,077h	; ab22  .www|.ww...w...w
	defb 0cch,0cch,07ch,0c7h,07ch,07ch,0cch,0cch,07ch,0cch,0c7h,0c7h,0c7h,0cch,07ch,0cch	; ab32  ..|.||..|.....|.
	defb 0c9h,077h,077h,077h,0ach,0a7h,077h,077h,0cah,0c9h,0c7h,077h,0ach,0ach,0ach,077h	; ab42  .www..ww...w...w
	defb 07ah,0cah,0cah,0cah,0a9h,0ach,0a9h,09ch,0cah,0cah,0cah,07ah,0ach,0a9h,0ach,0ach	; ab52  z..........z....
	defb 077h,077h,07dh,0eah,077h,077h,07dh,0eah,077h,077h,07dh,0eah,077h,077h,07dh,0eah	; ab62  ww}.ww}.ww}.ww}.
	defb 077h,077h,07dh,0eah,0ddh,0ddh,0ddh,0eah,0eeh,0eeh,0edh,0eah,0aah,0aah,0adh,0eah	; ab72  ww}.............
	defb 077h,0cch,0cch,07ch,077h,07ch,0cch,0cch,0aah,07ch,0c7h,0cch,0a7h,07ch,0cch,0cch	; ab82  w..|w|...|...|..
	defb 077h,077h,07ch,0c7h,077h,0aah,07ch,0cch,077h,077h,07ch,0cch,0a7h,0aah,077h,0c7h	; ab92  ww|.w.|.ww|...w.
	defb 0cah,0aah,0aah,0cah,0aah,0ach,0aah,0aah,0cah,0cah,0cah,0cah,07ch,0ach,0aah,0ach	; aba2  ............|...
	defb 077h,0cah,0aah,0aah,0c7h,07ch,0aah,0ach,07ch,077h,0cah,0cah,0cch,077h,07ch,0ach	; abb2  w....|..|w...w|.
	defb 0cah,0cah,0cah,0aah,0ach,0aah,0aah,0ach,07ah,0aah,0aah,0cah,077h,0ach,0a9h,0aah	; abc2  ........z...w...
	defb 077h,077h,077h,0aah,077h,07eh,0eeh,077h,077h,0e9h,07ch,0ech,07eh,0e9h,0cch,0cch	; abd2  www.w~.ww.|.~...
	defb 0cah,0cah,0cah,0aah,0a9h,0aah,0ach,0aah,0aah,0aah,0c9h,0cah,0a9h,0aah,0ach,0a7h	; abe2  ................
	defb 0cah,0cah,0aah,077h,0aah,0aah,0a7h,07eh,0aah,0cah,077h,0e7h,0ach,0a7h,077h,0ech	; abf2  ...w...~..w...w.
	defb 0cah,0aah,0cah,09ah,0ach,0ach,0aah,0aah,0aah,0aah,0aah,0a7h,0aah,0aah,0aah,077h	; ac02  ...............w
	defb 0aah,077h,077h,077h,077h,0ech,0ech,0c7h,0eeh,0c7h,0cch,0e7h,0ech,0cch,097h,0c7h	; ac12  .wwww...........
	defb 0c9h,0cah,0cah,077h,0ach,0ach,077h,07bh,0cah,077h,0bbh,0a7h,0a7h,077h,07ah,0a7h	; ac22  ...w..w{.w...wz.
	defb 077h,0bbh,07ah,077h,07bh,0aah,077h,07ah,07bh,0aah,077h,077h,077h,077h,07ch,0a7h	; ac32  w.zw{.wz{.wwww|.
	defb 077h,0cah,0c9h,0cah,0b7h,077h,077h,0ach,0bah,07bh,077h,079h,0aah,0bbh,0aah,077h	; ac42  w....ww..{wy...w
	defb 0abh,0b7h,0a7h,0a7h,07bh,077h,07bh,0b7h,077h,077h,077h,0cah,0a7h,0bbh,0bbh,07ch	; ac52  ....{w{.www....|
	defb 0ach,09ch,077h,077h,0cah,077h,07bh,0bah,097h,0bbh,077h,0bah,07bh,0bah,0a7h,0aah	; ac62  ..ww.w{...w.{...
	defb 07bh,07bh,0aah,07ah,07ah,097h,0aah,077h,0ach,077h,077h,077h,0c7h,07bh,0bbh,0a7h	; ac72  {{.zz..w.www.{..
	defb 077h,07ch,0ach,09ch,077h,0b7h,0cah,0cah,07bh,0aah,077h,0ach,07bh,097h,077h,07ah	; ac82  w|..w...{.w.{.wz
	defb 07ah,097h,0abh,077h,077h,077h,0bah,097h,077h,07ah,0a9h,097h,07ah,077h,0a7h,077h	; ac92  z..www..wz..zw.w
	defb 07bh,0a7h,07ah,0cah,07bh,0a7h,0a9h,0ach,077h,077h,07ah,0cah,0a7h,0bah,077h,0ach	; aca2  {.z.{...wwz...w.
	defb 0c7h,07bh,0a7h,07ah,0a9h,077h,077h,0a7h,0cah,0c7h,07ah,0a7h,0ach,0a9h,0a7h,077h	; acb2  .{.z.ww...z....w
	defb 077h,07ah,0abh,0abh,0a7h,07ah,0aah,0bbh,0aah,077h,0bbh,0bbh,0aah,07bh,0aah,0bbh	; acc2  wz...z...w...{..
	defb 09ah,077h,07eh,07bh,0ach,0a7h,07eh,07bh,0aah,0aah,077h,07bh,0ach,0aah,07ah,0bbh	; acd2  .w~{..~{..w{..z.
	defb 09ah,0aah,0a9h,097h,0bbh,077h,097h,07ah,0bbh,0aah,077h,0aah,0bbh,07ah,0a7h,0aah	; ace2  .....w.z..w..z..
	defb 0b7h,0e7h,077h,0a9h,0b7h,0e7h,07ah,0cah,0b7h,077h,0aah,0aah,0bah,0a7h,0aah,0cah	; acf2  ..w...z..w......
	defb 0ach,0a7h,077h,0a7h,0cah,09ah,079h,097h,0ach,0a7h,077h,077h,0cah,077h,0aah,07ah	; ad02  ..w...y...ww.w.z
	defb 0a7h,079h,097h,07ch,07ah,077h,077h,09ah,07ah,0a7h,07ch,0ach,077h,07ah,09ah,0cah	; ad12  .y.|zww.z.|.wz..
	defb 09ah,0a7h,07ah,0abh,0aah,07eh,0a7h,0bbh,0cah,07bh,0c7h,0abh,0ach,077h,0b7h,0bah	; ad22  ..z..~...{...w..
	defb 0cah,0c7h,0b7h,07ah,0a9h,0a7h,0b7h,0a7h,0cah,0cah,077h,079h,0ach,0a9h,0a7h,077h	; ad32  ...z......wy...w
	defb 0bah,077h,07ah,0a9h,0bah,079h,077h,0aah,0bah,079h,097h,0ach,0aah,07ah,077h,0cah	; ad42  .wz..yw..y...zw.
	defb 0a7h,07ah,07ch,0ach,07ah,079h,07ah,09ah,097h,077h,0ach,0ach,077h,07ah,09ah,0cah	; ad52  .z|.zyz..w..wz..
	defb 077h,0ebh,0deh,0edh,07bh,0deh,0ech,0eeh,07eh,0deh,07eh,0bbh,07eh,0ech,0cch,0cch	; ad62  w...{...~.~.~...
	defb 07eh,0cch,0cch,0c7h,07eh,0eeh,0c7h,0cch,077h,0ech,0cch,07ch,077h,077h,077h,077h	; ad72  ~...~...w..|wwww
	defb 0eeh,0ebh,0ech,077h,0ech,0eeh,0cch,0c7h,0eeh,07ch,0cch,0c7h,0cch,0c7h,0c7h,0c7h	; ad82  ...w.....|......
	defb 07eh,0cch,07ch,077h,077h,0c7h,0c7h,0c7h,0cch,0c7h,07ch,077h,077h,077h,077h,077h	; ad92  ~.|ww.....|wwwww
	defb 0aeh,0aeh,0a7h,0cch,0eeh,0e7h,077h,07ch,077h,077h,0aah,07ch,0a7h,07ah,0edh,0e7h	; ada2  ......w|ww.|.z..
	defb 0a7h,07eh,07eh,0a7h,077h,077h,077h,0a7h,0eeh,0eeh,0e7h,077h,0d7h,0e7h,07eh,077h	; adb2  .~~.www....w..~w
	defb 0cch,0c7h,0cch,077h,07ch,0cch,0c7h,077h,0c7h,0c7h,0c7h,07ah,07ch,0cch,0c7h,077h	; adc2  ...w|..w...z|..w
	defb 0cch,0c7h,077h,077h,0cch,0c7h,0aah,07ah,07ch,0c7h,077h,077h,0cch,077h,077h,0a7h	; add2  ..ww...z|.ww.ww.
	defb 077h,0ebh,0deh,0edh,07bh,0deh,0ech,0eeh,07eh,0deh,07eh,0bbh,07eh,0ech,0cch,0cch	; ade2  w...{...~.~.~...
	defb 07eh,0cch,0cch,0c7h,07eh,0ech,0c7h,0cch,07bh,0ech,0cch,0eeh,07eh,0ceh,0cch,0eeh	; adf2  ~...~...{...~...
	defb 0eeh,0ebh,0ech,077h,0eeh,0eeh,0eeh,0c7h,0eeh,07ch,0eeh,0c7h,0cch,0c7h,0e7h,0c7h	; ae02  ...w.....|......
	defb 07ch,0cch,07eh,077h,077h,0edh,0e7h,0c7h,0eeh,0edh,07eh,0c7h,0eeh,07dh,07eh,077h	; ae12  |.~ww.....~..}~w
	defb 07bh,0eeh,0cch,0eeh,07eh,0eeh,0cch,0eeh,07eh,0eeh,0cch,0eeh,07eh,0eeh,0cch,0ceh	; ae22  {...~...~...~...
	defb 07eh,0eeh,0edh,0ddh,07eh,0ceh,0edh,0ddh,07bh,0eeh,0ceh,0eeh,07eh,0eeh,0eeh,0eeh	; ae32  ~...~...{...~...
	defb 0eeh,0edh,07eh,0e7h,0ech,0edh,0ceh,0c7h,07eh,0edh,0eeh,077h,0ech,0edh,07eh,0c7h	; ae42  ..~.....~..w..~.
	defb 0edh,0deh,0eeh,077h,0ddh,0deh,0ech,0c7h,0eeh,0ceh,0eeh,0c7h,0eeh,0eeh,0e7h,0c7h	; ae52  ...w............
	defb 07eh,0eeh,0eeh,0eeh,07eh,0eeh,0ech,0eeh,07bh,0eeh,07ch,0cch,07eh,0ech,0cch,0ech	; ae62  ~...~...{.|.~...
	defb 07eh,0cch,0cch,0e7h,07eh,0eeh,0c7h,0ceh,07eh,0ech,0cch,07eh,07eh,0ceh,0cch,0ceh	; ae72  ~...~...~..~~...
	defb 07eh,0ceh,0ech,0c7h,0ech,0eeh,0eeh,0c7h,0c7h,07ch,0ech,0c7h,0ech,0ech,0e7h,0c7h	; ae82  ~........|......
	defb 0eeh,0edh,0ech,077h,077h,0edh,0e7h,0c7h,0eeh,0edh,0eeh,0c7h,0eeh,07dh,0eeh,077h	; ae92  ...ww........}.w
	defb 07eh,0eeh,0cch,0eeh,07bh,0eeh,0cch,0deh,07ch,0eeh,0cdh,0ddh,07eh,0ceh,0eeh,0ceh	; aea2  ~...{...|...~...
	defb 07ch,0eeh,0e7h,0eeh,07ch,0ceh,0ech,0ceh,077h,0cch,0cch,0cch,077h,077h,077h,077h	; aeb2  |...|...w...wwww
	defb 0eeh,0edh,07eh,0c7h,0ech,0ddh,0eeh,0c7h,0ddh,0ddh,0ech,0c7h,0eeh,0eeh,07eh,0c7h	; aec2  ..~...........~.
	defb 0eeh,0eeh,0ech,0c7h,0e7h,0cch,0cch,0c7h,0cch,0cch,0cch,077h,077h,077h,077h,077h	; aed2  ...........wwwww

; ----------------------------------------------------------------------
; DATOS mapa_hab_00: Mapa de la habitacion 00 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xaee2..0xb0e0  (510 bytes)
DATA_mapa_hab_00:
	defb 004h,005h,0c1h,02fh,01fh,02eh,02eh,0ffh,02fh,053h,02fh,01fh,081h,02eh,081h,02fh	; aee2  .../..../S/..../
	defb 01fh,025h,0c1h,026h,027h,0ffh,02dh,0c2h,02eh,02fh,0ffh,02eh,004h,005h,0c1h,02eh	; aef2  .%.&'.-../......
	defb 02fh,01fh,0ffh,081h,02eh,053h,058h,02eh,02fh,01fh,081h,02eh,021h,023h,024h,083h	; af02  /....SX./...!#$.
	defb 056h,02ah,02bh,02ch,01fh,02eh,01fh,021h,023h,004h,005h,082h,02fh,081h,02eh,01fh	; af12  V*+,...!#.../...
	defb 02fh,053h,058h,081h,02fh,081h,02eh,01fh,02fh,020h,022h,056h,030h,031h,032h,030h	; af22  /SX./.../ "V0120
	defb 056h,028h,029h,02eh,01fh,02eh,020h,022h,004h,005h,080h,0f0h,080h,0f1h,0c1h,02eh	; af32  V()... "........
	defb 02fh,0ffh,053h,058h,02fh,02eh,020h,027h,029h,02fh,02eh,027h,056h,0c1h,035h,033h	; af42  /.SX/. ')/.'V.53
	defb 034h,0ffh,056h,00dh,00eh,00fh,010h,011h,056h,004h,005h,080h,0f2h,080h,0f3h,02fh	; af52  4.V.....V....../
	defb 081h,02eh,053h,058h,02fh,02eh,027h,082h,056h,027h,02eh,026h,056h,0c1h,031h,032h	; af62  ..SX/.'.V'.&V.12
	defb 030h,0ffh,056h,012h,013h,014h,015h,016h,056h,004h,005h,02fh,01fh,081h,02eh,053h	; af72  0.V.....V../...S
	defb 058h,01fh,081h,02eh,026h,056h,034h,035h,026h,02fh,027h,056h,0c1h,034h,035h,033h	; af82  X...&V45&/'V.453
	defb 0ffh,034h,056h,003h,004h,005h,056h,033h,004h,005h,008h,046h,008h,053h,008h,05bh	; af92  .4V...V3...F.S.[
	defb 02fh,01fh,02eh,027h,056h,030h,031h,027h,02eh,026h,047h,087h,000h,003h,004h,005h	; afa2  /..'V01'.&G.....
	defb 081h,047h,004h,005h,0c1h,00ch,04ah,0ffh,00ch,06ch,081h,02eh,01fh,026h,056h,033h	; afb2  .G....J..l...&V3
	defb 034h,026h,02fh,027h,048h,087h,001h,009h,004h,005h,081h,048h,004h,005h,0c2h,06ah	; afc2  4&/'H......H...j
	defb 06bh,0ffh,01fh,02eh,02fh,027h,056h,032h,030h,027h,02eh,026h,049h,087h,002h,003h	; afd2  k.../'V20'.&I...
	defb 004h,005h,081h,049h,004h,005h,081h,02eh,02fh,02eh,06ah,06bh,0c8h,008h,046h,0ffh	; afe2  ...I..../.jk..F.
	defb 008h,043h,044h,045h,008h,046h,004h,005h,02fh,01fh,081h,02eh,06ah,06bh,0cbh,00ch	; aff2  .CDE.F../...jk..
	defb 04ah,0ffh,004h,005h,02eh,02fh,01fh,02eh,0c6h,06ah,06bh,0ffh,06ah,053h,0c4h,06ah	; b002  J..../...jk.jS.j
	defb 06bh,0ffh,004h,005h,080h,0f0h,080h,0f1h,081h,02fh,081h,02eh,0c1h,01fh,02fh,02fh	; b012  k......../....//
	defb 02eh,02eh,0ffh,01fh,02fh,053h,058h,0c1h,02fh,02eh,02eh,01fh,02fh,0ffh,004h,005h	; b022  ..../SX./.../...
	defb 080h,0f2h,080h,0f3h,02fh,0c1h,02eh,02fh,01fh,0ffh,0c1h,02eh,02fh,0ffh,01fh,02eh	; b032  ..../../..../...
	defb 02fh,02eh,053h,058h,0c1h,02eh,02fh,01fh,02eh,02fh,0ffh,02eh,004h,005h,081h,02eh	; b042  /.SX../../......
	defb 02fh,084h,02eh,02fh,083h,02eh,02fh,081h,02eh,053h,058h,083h,02eh,02fh,083h,02eh	; b052  /../../..SX../..
	defb 02fh,081h,02eh,004h,005h,02eh,081h,02fh,01fh,081h,02eh,081h,02fh,06dh,081h,046h	; b062  /....../..../m.F
	defb 0c1h,008h,046h,0ffh,05bh,058h,081h,02eh,081h,02fh,01fh,081h,02eh,081h,02fh,01fh	; b072  ..F.[X.../..../.
	defb 081h,02eh,02fh,004h,005h,082h,02eh,02fh,01fh,02eh,06dh,046h,0c3h,006h,007h,0ffh	; b082  ../..../..mF....
	defb 0c1h,02fh,01fh,02eh,02eh,02eh,0ffh,02fh,01fh,081h,02eh,004h,005h,01fh,081h,02fh	; b092  ./...../......./
	defb 081h,02eh,01fh,06ah,06bh,0c3h,054h,055h,0ffh,081h,02eh,0c1h,01fh,02fh,02fh,02eh	; b0a2  ...jk.TU.....//.
	defb 02eh,0ffh,01fh,02fh,004h,005h,02fh,0c1h,02eh,02fh,01fh,02eh,0ffh,0c1h,02fh,02eh	; b0b2  .../../../..../.
	defb 02fh,01fh,02eh,01fh,02eh,0ffh,02fh,02eh,02fh,01fh,02eh,02fh,02eh,004h,005h,0ceh	; b0c2  /....././../....
	defb 008h,046h,0ffh,004h,005h,0ceh,00ch,04ah,0ffh,0cfh,06ah,06bh,0ffh,0efh	; b0d2  .F.....J..jk..

; ----------------------------------------------------------------------
; DATOS mapa_hab_01: Mapa de la habitacion 01 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb0e0..0xb278  (408 bytes)
DATA_mapa_hab_01:
	defb 0c1h,025h,026h,027h,026h,027h,02dh,02eh,02fh,02eh,02fh,02eh,02fh,02fh,0ffh,025h	; b0e0  .%&'&'-./././/.%
	defb 0c1h,026h,027h,0ffh,02dh,0c1h,024h,056h,056h,056h,056h,02ah,02bh,02ch,01fh,02eh	; b0f0  .&'.-.$VVVV*+,..
	defb 01fh,021h,026h,0ffh,024h,083h,056h,02ah,056h,030h,031h,032h,030h,0c1h,056h,028h	; b100  .!&.$.V*V0120.V(
	defb 029h,02eh,01fh,02eh,020h,022h,056h,030h,031h,032h,031h,0ffh,081h,056h,0c1h,033h	; b110  )... "V0121..V.3
	defb 034h,035h,033h,034h,056h,00dh,00eh,00fh,010h,011h,056h,056h,0ffh,033h,034h,035h	; b120  4534V.....VV.345
	defb 033h,034h,0c1h,031h,032h,030h,0ffh,0c1h,056h,012h,013h,014h,015h,016h,056h,031h	; b130  34.120..V.....V1
	defb 032h,030h,031h,032h,030h,0ffh,0c1h,034h,035h,033h,0ffh,0c1h,034h,056h,003h,004h	; b140  20120..453..4V..
	defb 005h,056h,056h,034h,035h,033h,034h,035h,033h,0ffh,087h,000h,009h,004h,005h,081h	; b150  .VV453453.......
	defb 047h,087h,000h,003h,004h,005h,081h,047h,085h,000h,087h,001h,003h,004h,005h,081h	; b160  G......G........
	defb 048h,087h,001h,003h,004h,00ah,081h,048h,085h,001h,087h,002h,003h,004h,005h,081h	; b170  H......H........
	defb 049h,087h,002h,003h,004h,005h,081h,049h,085h,002h,0c3h,008h,046h,0ffh,043h,044h	; b180  I......I....F.CD
	defb 045h,0c4h,046h,008h,0ffh,043h,044h,045h,0c3h,008h,046h,0ffh,0cfh,00ch,04ah,0ffh	; b190  E.F..CDE..F...J.
	defb 0cfh,06ah,06bh,0ffh,02eh,01fh,081h,02fh,081h,02eh,01fh,0c1h,02fh,02eh,02eh,0f0h	; b1a0  .jk..../..../...
	defb 0f1h,02fh,02eh,02eh,01fh,02fh,0ffh,02fh,081h,02eh,01fh,081h,02fh,02eh,02fh,01fh	; b1b0  ./..././...././.
	defb 020h,027h,029h,02fh,01fh,02eh,080h,0f2h,080h,0f3h,081h,02fh,01fh,081h,02eh,081h	; b1c0   ')/......./....
	defb 02fh,01fh,080h,0f2h,080h,0f3h,0c1h,02fh,01fh,02eh,02eh,02fh,0ffh,082h,02eh,027h	; b1d0  /....../.../...'
	defb 082h,056h,027h,02eh,02fh,083h,02eh,0c1h,02fh,01fh,02eh,02eh,02eh,0ffh,02fh,082h	; b1e0  .V'./.../...../.
	defb 02eh,02fh,01fh,082h,02eh,02fh,01fh,026h,056h,034h,035h,026h,01fh,081h,02eh,02fh	; b1f0  ./.../.&V45&.../
	defb 01fh,02fh,081h,02eh,01fh,037h,038h,081h,02eh,081h,02fh,01fh,02eh,01fh,081h,02fh	; b200  ./...78.../..../
	defb 081h,02eh,01fh,02fh,082h,02eh,027h,056h,030h,031h,027h,02fh,01fh,082h,02eh,02fh	; b210  .../..'V01'/.../
	defb 01fh,081h,039h,03ah,03bh,038h,082h,02eh,02fh,01fh,02fh,02eh,02fh,01fh,02eh,02fh	; b220  ..9:;8../././../
	defb 02eh,01fh,02fh,02eh,026h,056h,033h,034h,026h,081h,02eh,01fh,02fh,081h,02eh,03ch	; b230  ../.&V34&.../..<
	defb 03dh,01bh,01ch,01dh,03bh,082h,02fh,085h,02eh,02fh,081h,02eh,02fh,02eh,02fh,027h	; b240  =...;./../.././'
	defb 056h,032h,030h,027h,01fh,0c1h,02eh,02fh,0ffh,017h,040h,019h,01ah,017h,018h,03eh	; b250  V20'.../..@....>
	defb 03fh,02eh,02fh,01fh,082h,02eh,02fh,02eh,081h,02fh,037h,0cfh,008h,046h,0ffh,0cfh	; b260  ?./.../../7..F..
	defb 00ch,04ah,0ffh,0cfh,06ah,06bh,0ffh,0efh	; b270  .J..jk..

; ----------------------------------------------------------------------
; DATOS mapa_hab_02: Mapa de la habitacion 02 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb278..0xb468  (496 bytes)
DATA_mapa_hab_02:
	defb 082h,02eh,081h,02fh,081h,02eh,081h,02fh,081h,02eh,081h,02fh,053h,081h,02eh,081h	; b278  .../.../.../S...
	defb 02fh,003h,004h,005h,04ch,04dh,04eh,04bh,020h,027h,029h,04bh,04ch,04dh,04eh,02bh	; b288  /...LMNK ')KLMN+
	defb 02ch,02eh,02fh,0c1h,01fh,02eh,02eh,02eh,0ffh,053h,058h,01fh,082h,02eh,003h,004h	; b298  ,./......SX.....
	defb 005h,080h,0f0h,080h,0f1h,04ch,027h,082h,056h,027h,04eh,04bh,04ch,028h,029h,02fh	; b2a8  .....L'.V'NKL()/
	defb 081h,02eh,01fh,081h,02eh,01fh,081h,02fh,053h,058h,081h,02eh,01fh,081h,02fh,003h	; b2b8  ......./SX..../.
	defb 004h,005h,080h,0f2h,080h,0f3h,04eh,026h,056h,034h,035h,026h,04ch,04dh,04eh,056h	; b2c8  ......N&V45&LMNV
	defb 027h,02fh,081h,01fh,0c1h,02eh,02fh,0ffh,02eh,053h,058h,02fh,01fh,0c1h,02eh,02fh	; b2d8  '/..../..SX/.../
	defb 0ffh,003h,004h,00ah,04eh,04bh,04ch,027h,056h,030h,031h,027h,04eh,04bh,04ch,056h	; b2e8  ....NKL'V01'NKLV
	defb 026h,082h,02eh,02fh,082h,02eh,053h,058h,082h,02eh,02fh,082h,02eh,003h,004h,005h	; b2f8  &../..SX../.....
	defb 04ch,04dh,04eh,026h,056h,033h,034h,026h,04ch,04dh,04eh,056h,027h,02eh,081h,02fh	; b308  LMN&V34&LMNV'../
	defb 01fh,081h,02eh,053h,058h,02eh,081h,02fh,01fh,081h,02eh,081h,02fh,003h,004h,005h	; b318  ...SX../..../...
	defb 04eh,04bh,04ch,027h,056h,032h,030h,027h,04eh,04bh,04ch,000h,026h,01fh,082h,02eh	; b328  NKL'V20'NKL.&...
	defb 02fh,053h,058h,01fh,082h,02eh,02fh,01fh,082h,02eh,003h,004h,005h,0c4h,046h,008h	; b338  /SX.../.......F.
	defb 0ffh,046h,001h,027h,02fh,081h,02eh,01fh,053h,058h,0c1h,02fh,02eh,02eh,01fh,0ffh	; b348  .F.'/...SX./....
	defb 081h,02fh,0c6h,06ah,06bh,0ffh,002h,026h,02fh,01fh,02eh,053h,058h,0c2h,02fh,01fh	; b358  ./.jk..&/..SX./.
	defb 02eh,0ffh,0c2h,02eh,02fh,01fh,02eh,02fh,0ffh,02eh,0c1h,008h,046h,0ffh,053h,0c4h	; b368  ..../../....F.S.
	defb 046h,008h,0ffh,05bh,082h,02eh,0c1h,02fh,02eh,02eh,02eh,02eh,0ffh,02fh,081h,02eh	; b378  F..[.../...../..
	defb 0c6h,00ch,04ah,0ffh,00ch,06ch,081h,02fh,0c1h,01fh,02eh,02eh,02fh,02fh,0ffh,01fh	; b388  ..J..l./....//..
	defb 081h,02eh,02fh,0c3h,06ah,06bh,0ffh,053h,0c2h,06bh,06ah,0ffh,06bh,081h,02eh,0c1h	; b398  ../.jk.S.kj.k...
	defb 02fh,01fh,02eh,02eh,02eh,0ffh,02fh,01fh,081h,02eh,01fh,02fh,080h,0f0h,080h,0f1h	; b3a8  /...../..../....
	defb 02eh,01fh,080h,0f0h,080h,0f1h,058h,053h,01fh,02fh,081h,02eh,06ah,06bh,0c7h,008h	; b3b8  ......XS./..jk..
	defb 046h,0ffh,02fh,02eh,080h,0f2h,080h,0f3h,02eh,02fh,080h,0f2h,080h,0f3h,01fh,058h	; b3c8  F./....../.....X
	defb 053h,082h,02eh,06ah,06bh,0c7h,00ch,04ah,0ffh,083h,02eh,02fh,083h,02eh,02fh,058h	; b3d8  S..jk..J.../../X
	defb 053h,081h,02eh,0c8h,06ah,06bh,0ffh,0c1h,02eh,02fh,02fh,01fh,02eh,0ffh,02eh,058h	; b3e8  S...jk...//....X
	defb 053h,0c1h,02eh,02fh,02fh,01fh,02eh,0ffh,082h,02eh,081h,02fh,01fh,080h,0f0h,080h	; b3f8  S..//....../....
	defb 0f1h,02fh,082h,02eh,02fh,01fh,082h,02eh,02fh,01fh,081h,02eh,058h,053h,082h,02eh	; b408  ./../.../...XS..
	defb 0c1h,02fh,01fh,02eh,02eh,02eh,0ffh,02eh,02fh,080h,0f2h,080h,0f3h,0c1h,02eh,01fh	; b418  ./....../.......
	defb 02fh,02fh,02eh,0ffh,02eh,01fh,081h,02fh,058h,053h,0c2h,01fh,02fh,02fh,02eh,02eh	; b428  //...../XS..//..
	defb 0ffh,01fh,081h,02fh,0c1h,02eh,02fh,01fh,02eh,02fh,0ffh,02eh,02fh,01fh,058h,053h	; b438  .../../../../.XS
	defb 0c1h,02fh,02eh,02fh,01fh,02eh,0ffh,02fh,02eh,02fh,01fh,02fh,02eh,0c7h,008h,046h	; b448  ././.../././...F
	defb 0ffh,053h,0c6h,046h,008h,0ffh,046h,0cfh,00ch,04ah,0ffh,0cfh,06ah,06bh,0ffh,0efh	; b458  .S.F..F..J..jk..

; ----------------------------------------------------------------------
; DATOS mapa_hab_03: Mapa de la habitacion 03 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb468..0xb64f  (487 bytes)
DATA_mapa_hab_03:
	defb 0c1h,04bh,04ch,0ffh,04dh,04eh,04bh,003h,004h,005h,01fh,081h,02eh,081h,02fh,01fh	; b468  .KL.MNK......./.
	defb 003h,004h,005h,01fh,02eh,02fh,081h,01fh,081h,02eh,081h,02fh,01fh,003h,004h,005h	; b478  ...../...../....
	defb 0c1h,04dh,04eh,0ffh,080h,0f0h,080h,0f1h,04dh,003h,004h,005h,02fh,01fh,082h,02eh	; b488  .MN.....M.../...
	defb 02fh,003h,004h,005h,02fh,01fh,02eh,081h,02fh,01fh,082h,02eh,02fh,003h,004h,005h	; b498  /.../.../.../...
	defb 0c1h,04bh,04ch,0ffh,080h,0f2h,080h,0f3h,04bh,003h,004h,005h,081h,02eh,01fh,081h	; b4a8  .KL.....K.......
	defb 02fh,02eh,003h,004h,005h,081h,02eh,02fh,082h,02eh,01fh,081h,02fh,02eh,003h,004h	; b4b8  /....../..../...
	defb 005h,0c1h,04dh,04eh,0ffh,04bh,04ch,04dh,003h,004h,005h,01fh,0c1h,02eh,02fh,0ffh	; b4c8  ..MN.KLM....../.
	defb 01fh,003h,004h,005h,01fh,02eh,02fh,081h,01fh,0c1h,02eh,02fh,0ffh,01fh,003h,004h	; b4d8  ....../..../....
	defb 005h,0c1h,04bh,04ch,0ffh,04dh,04eh,04bh,003h,004h,005h,02eh,02fh,083h,02eh,003h	; b4e8  ..KL.MNK..../...
	defb 004h,005h,0c1h,02eh,02fh,02eh,02eh,0ffh,081h,02eh,003h,004h,005h,0c1h,04dh,04eh	; b4f8  ..../.........MN
	defb 0ffh,04bh,04ch,04dh,003h,004h,005h,01fh,081h,02eh,081h,02fh,06dh,043h,044h,045h	; b508  .KLM......./mCDE
	defb 0c1h,02eh,02fh,0ffh,01fh,081h,02eh,081h,02fh,01fh,003h,004h,005h,0c2h,008h,046h	; b518  ../...../......F
	defb 0ffh,008h,003h,004h,005h,02fh,01fh,020h,027h,029h,0c1h,006h,007h,0ffh,083h,02eh	; b528  ...../. ')......
	defb 02fh,082h,02eh,081h,02fh,003h,004h,005h,0c1h,06ah,06bh,0ffh,06ah,053h,0c1h,06ah	; b538  /.../....jk.jS.j
	defb 06bh,0ffh,02eh,027h,082h,056h,0c1h,054h,055h,0ffh,008h,05bh,081h,02fh,02eh,082h	; b548  k..'.V.TU..[./..
	defb 02fh,02eh,02fh,003h,004h,005h,0c1h,02fh,02eh,0ffh,02fh,058h,053h,02fh,02eh,02fh	; b558  /./..../../XS/./
	defb 01fh,026h,056h,034h,035h,026h,003h,004h,005h,006h,007h,0c1h,02eh,02fh,01fh,0ffh	; b568  .&V45&......./..
	defb 02eh,01fh,003h,004h,005h,085h,02eh,058h,053h,082h,02eh,027h,056h,030h,031h,027h	; b578  .......XS..'V01'
	defb 009h,004h,005h,054h,055h,008h,05bh,081h,02eh,02fh,082h,02eh,009h,004h,005h,0c2h	; b588  ...TU.[../......
	defb 02eh,02fh,0ffh,02eh,058h,053h,02eh,02fh,026h,056h,033h,034h,026h,003h,004h,005h	; b598  ./..XS./&V34&...
	defb 02fh,01fh,006h,007h,02eh,02fh,01fh,081h,02eh,02fh,003h,004h,005h,084h,02eh,02fh	; b5a8  /..../.../...../
	defb 01fh,02eh,058h,053h,02fh,027h,056h,032h,030h,027h,003h,004h,005h,02eh,02fh,054h	; b5b8  ..XS/'V20'..../T
	defb 055h,081h,02eh,01fh,082h,02eh,003h,004h,005h,0c4h,008h,046h,0ffh,053h,0c1h,046h	; b5c8  U..........F.S.F
	defb 008h,0ffh,046h,043h,044h,045h,0c4h,046h,008h,0ffh,003h,004h,005h,0cdh,00ch,04ah	; b5d8  ..FCDE.F.......J
	defb 0ffh,00ch,003h,004h,005h,0cdh,06ah,06bh,0ffh,06ah,003h,004h,005h,0c4h,02eh,02fh	; b5e8  ......jk.j...../
	defb 02fh,01fh,02eh,0ffh,02eh,081h,02fh,01fh,003h,004h,005h,082h,02eh,0c2h,02fh,01fh	; b5f8  /...../......./.
	defb 02eh,02eh,02eh,0ffh,0c1h,02fh,0f0h,0f1h,02eh,02eh,0ffh,02fh,003h,004h,005h,0c2h	; b608  ...../...../....
	defb 01fh,02fh,02fh,02eh,02eh,0ffh,01fh,081h,02fh,0c1h,02eh,0f2h,0f3h,02fh,02fh,0ffh	; b618  .//...../....//.
	defb 02eh,003h,004h,005h,0c4h,02fh,02eh,02fh,01fh,02eh,0ffh,02fh,02eh,02fh,01fh,003h	; b628  ....././..././..
	defb 004h,005h,0cdh,008h,046h,0ffh,008h,003h,004h,005h,0cdh,00ch,04ah,0ffh,00ch,003h	; b638  ....F.......J...
	defb 004h,005h,0cfh,06ah,06bh,0ffh,0efh	; b648

; ----------------------------------------------------------------------
; DATOS mapa_hab_04: Mapa de la habitacion 04 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb64f..0xb809  (442 bytes)
DATA_mapa_hab_04:
	defb 004h,081h,005h,04bh,05fh,0c1h,026h,027h,0ffh,05dh,04dh,0c1h,04eh,04bh,04ch,04dh	; b64f  ...K_.&'.]M.NKLM
	defb 04eh,04bh,0ffh,04ch,04eh,04bh,04ch,04dh,04eh,04bh,003h,081h,004h,081h,005h,023h	; b65f  NK.LNKLMNK.....#
	defb 024h,083h,056h,02ah,02bh,05ch,0c3h,04dh,04eh,04bh,04ch,0ffh,04dh,04eh,003h,081h	; b66f  $.V*+\.MNKL.MN..
	defb 004h,005h,00ah,022h,085h,056h,028h,029h,0c1h,04bh,04ch,04dh,04eh,0ffh,04bh,04ch	; b67f  ...".V().KLMN.KL
	defb 081h,04dh,04eh,04bh,04ch,04dh,04eh,04bh,003h,081h,004h,081h,005h,087h,056h,027h	; b68f  .MNKLMNK......V'
	defb 0c1h,04dh,04eh,04bh,04ch,0ffh,0c1h,04dh,04eh,0ffh,04bh,04ch,04dh,04eh,04bh,04ch	; b69f  .MNKL..MN.KLMNKL
	defb 003h,081h,004h,081h,005h,087h,056h,026h,0c1h,04bh,04ch,04dh,04eh,0ffh,04bh,04ch	; b6af  ......V&.KLMN.KL
	defb 020h,027h,029h,04dh,04eh,04bh,04ch,04dh,003h,081h,004h,081h,005h,087h,056h,027h	; b6bf   ')MNKLM......V'
	defb 0c1h,04dh,04eh,04bh,04ch,0ffh,04dh,027h,082h,056h,027h,04bh,04ch,04dh,04eh,003h	; b6cf  .MNKL.M'.V'KLMN.
	defb 081h,004h,081h,005h,087h,056h,026h,0c1h,04bh,04ch,04dh,04eh,0ffh,04bh,026h,056h	; b6df  .....V&.KLMN.K&V
	defb 034h,035h,026h,04dh,050h,046h,008h,043h,044h,004h,081h,005h,081h,047h,085h,000h	; b6ef  45&MPF.CD....G..
	defb 027h,04dh,04eh,04bh,04ch,04dh,081h,04eh,04bh,04ch,027h,056h,030h,031h,027h,04bh	; b6ff  'MNKLM.NKL'V01'K
	defb 051h,0c1h,04ah,00ch,0ffh,004h,081h,005h,081h,048h,085h,001h,026h,04bh,04ch,04dh	; b70f  Q.J......H..&KLM
	defb 04eh,081h,04bh,04ch,04dh,04bh,026h,056h,033h,034h,026h,04dh,0c1h,06ah,06bh,0ffh	; b71f  N.KLMK&V34&M.jk.
	defb 06ah,004h,081h,005h,081h,049h,085h,002h,027h,04dh,04eh,04bh,04ch,0c1h,04dh,04eh	; b72f  j....I..'MNKL.MN
	defb 0ffh,04dh,027h,056h,032h,030h,027h,04bh,06ah,06bh,036h,081h,02eh,004h,081h,005h	; b73f  .M'V20'Kjk6.....
	defb 0cbh,008h,046h,0ffh,06ah,06bh,02eh,038h,02fh,004h,081h,005h,0cbh,00ch,04ah,0ffh	; b74f  ..F.jk.8/.....J.
	defb 06ah,06bh,01fh,03bh,02eh,004h,005h,0c9h,06bh,06ah,0ffh,06bh,053h,0c1h,06bh,06ah	; b75f  jk.;....kj.kS.kj
	defb 0ffh,06bh,02eh,03eh,02fh,004h,005h,0c4h,01ah,017h,018h,019h,0ffh,053h,058h,017h	; b76f  .k.>/........SX.
	defb 018h,019h,01ah,017h,018h,019h,02eh,004h,005h,0c1h,01eh,01bh,0f0h,0f1h,0ffh,0c1h	; b77f  ................
	defb 01eh,01bh,01ch,01dh,0ffh,01eh,01bh,01ch,053h,058h,0c1h,01bh,01ch,01dh,01eh,0ffh	; b78f  ........SX......
	defb 02eh,004h,005h,0c1h,018h,019h,0f2h,0f3h,0ffh,0c1h,018h,019h,01ah,017h,0ffh,018h	; b79f  ................
	defb 019h,053h,058h,0c1h,019h,01ah,017h,018h,019h,0ffh,004h,005h,0c3h,01ch,01dh,01eh	; b7af  .SX.............
	defb 01bh,0ffh,01ch,053h,058h,0c1h,01dh,01eh,01bh,01ch,0ffh,01bh,01ch,01dh,004h,005h	; b7bf  ...SX...........
	defb 0c3h,01ah,017h,018h,019h,0ffh,053h,058h,0c1h,017h,018h,019h,0ffh,01ah,017h,018h	; b7cf  ......SX........
	defb 019h,01ah,017h,004h,005h,0c6h,008h,046h,0ffh,008h,053h,0c6h,008h,046h,0ffh,004h	; b7df  .......F..S..F..
	defb 005h,0ceh,00ch,04ah,0ffh,0c5h,006h,007h,0ffh,006h,053h,0c8h,006h,007h,0ffh,0c5h	; b7ef  ...J......S.....
	defb 054h,055h,0ffh,053h,0c8h,055h,054h,0ffh,055h,0efh	; b7ff  TU.S.UT.U.

; ----------------------------------------------------------------------
; DATOS mapa_hab_05: Mapa de la habitacion 05 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb809..0xb993  (394 bytes)
DATA_mapa_hab_05:
	defb 0c1h,005h,056h,056h,056h,056h,056h,056h,056h,056h,056h,056h,003h,004h,0ffh,0c1h	; b809  ..VVVVVVVVVV....
	defb 005h,056h,056h,056h,056h,056h,0ffh,084h,056h,003h,004h,0c1h,005h,056h,056h,056h	; b819  .VVVVV..V....VVV
	defb 056h,056h,056h,056h,056h,056h,056h,003h,004h,005h,056h,056h,056h,056h,056h,0ffh	; b829  VVVVVVV...VVVVV.
	defb 084h,056h,003h,004h,005h,084h,056h,0c1h,005h,047h,047h,000h,000h,000h,000h,000h	; b839  .V....V..GG.....
	defb 000h,000h,000h,003h,004h,0ffh,005h,081h,047h,082h,000h,0c1h,005h,048h,048h,001h	; b849  ........G....HH.
	defb 001h,001h,001h,001h,001h,001h,001h,003h,004h,0ffh,005h,081h,048h,082h,001h,0c1h	; b859  ............H...
	defb 005h,049h,049h,002h,002h,002h,002h,002h,002h,002h,002h,003h,004h,0ffh,005h,081h	; b869  .II.............
	defb 049h,082h,002h,045h,0c4h,008h,046h,0ffh,043h,044h,045h,0c4h,046h,008h,0ffh,043h	; b879  I..E..F.CDE.F..C
	defb 044h,045h,0c1h,008h,046h,0ffh,008h,0cfh,04ah,00ch,0ffh,0cah,06bh,06ah,0ffh,06bh	; b889  DE..F...J...kj.k
	defb 053h,0c3h,06bh,06ah,0ffh,083h,02eh,0c1h,02fh,02eh,0ffh,082h,02eh,0c1h,02fh,02eh	; b899  S.kj..../...../.
	defb 02eh,0ffh,081h,02eh,02fh,081h,02eh,053h,058h,02fh,083h,02eh,02fh,082h,02eh,081h	; b8a9  ..../..SX/../...
	defb 02fh,0c1h,01fh,02eh,02eh,02fh,02fh,01fh,02eh,02eh,02fh,0ffh,053h,058h,01fh,081h	; b8b9  /....//.../.SX..
	defb 02eh,081h,02fh,01fh,081h,02eh,02fh,0c3h,02eh,02fh,01fh,02eh,02eh,0ffh,053h,058h	; b8c9  ../.../../....SX
	defb 0c1h,02eh,02fh,01fh,02eh,02eh,0ffh,01fh,081h,02fh,081h,02eh,06dh,046h,008h,05bh	; b8d9  ../....../..mF.[
	defb 0c1h,02eh,01fh,02fh,02fh,02eh,0ffh,053h,058h,081h,02fh,081h,02eh,01fh,020h,027h	; b8e9  ...//..SX./... '
	defb 029h,02eh,01fh,02fh,036h,02eh,080h,0f0h,080h,0f1h,02eh,0c1h,006h,007h,0ffh,0c1h	; b8f9  )../6...........
	defb 02eh,02fh,0ffh,06dh,0c1h,046h,008h,0ffh,05bh,058h,02fh,02eh,080h,0f0h,080h,0f1h	; b909  ./.m.F..[X/.....
	defb 02eh,027h,082h,056h,027h,02fh,02eh,037h,038h,080h,0f2h,080h,0f3h,02fh,0c1h,054h	; b919  .'.V'/.78..../.T
	defb 055h,0ffh,02fh,082h,02eh,0c2h,006h,007h,0ffh,02fh,081h,02eh,080h,0f2h,080h,0f3h	; b929  U./....../......
	defb 02fh,026h,056h,034h,035h,026h,081h,02eh,03ah,03bh,0c1h,02fh,01fh,02eh,02eh,02fh	; b939  /&V45&..:;./.../
	defb 0ffh,02fh,0c2h,054h,055h,0ffh,081h,02eh,081h,02fh,01fh,02eh,027h,056h,030h,031h	; b949  ./.TU..../..'V01
	defb 027h,02eh,02fh,017h,03eh,03fh,0c3h,02fh,01fh,02eh,02eh,02eh,0ffh,02fh,01fh,026h	; b959  './.>?./...../.&
	defb 056h,033h,034h,026h,081h,02eh,01bh,01ch,041h,042h,0c3h,02eh,01fh,02fh,02fh,02eh	; b969  V34&....AB...//.
	defb 0ffh,02eh,027h,056h,032h,030h,027h,01fh,02fh,0cfh,008h,046h,0ffh,0cfh,00ch,04ah	; b979  ..'V20'./..F...J
	defb 0ffh,0cfh,006h,007h,0ffh,0cfh,054h,055h,0ffh,0efh	; b989  ......TU..

; ----------------------------------------------------------------------
; DATOS mapa_hab_06: Mapa de la habitacion 06 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xb993..0xbb60  (461 bytes)
DATA_mapa_hab_06:
	defb 083h,056h,026h,04ch,04dh,04eh,04bh,04ch,04dh,053h,04ch,04dh,04eh,04bh,04ch,081h	; b993  .V&LMNKLMSLMNKL.
	defb 04dh,04eh,04bh,04ch,05fh,0c1h,026h,027h,0ffh,05dh,04ch,081h,003h,004h,083h,056h	; b9a3  MNKL_.&'.]L....V
	defb 027h,04eh,04bh,04ch,04dh,04eh,053h,059h,04eh,04bh,04ch,04dh,081h,04eh,04bh,04ch	; b9b3  'NKLMNSYNKLM.NKL
	defb 04dh,023h,024h,083h,056h,02ah,02bh,081h,003h,004h,083h,056h,026h,04ch,04dh,04eh	; b9c3  M#$.V*+....V&LMN
	defb 04bh,053h,059h,0c1h,04ch,04dh,04eh,04bh,0ffh,04eh,020h,022h,085h,056h,028h,081h	; b9d3  KSY.LMNK.N ".V(.
	defb 003h,004h,083h,000h,027h,04eh,04bh,04ch,053h,059h,0c2h,04eh,04bh,04ch,0ffh,04ch	; b9e3  ....'NKLSY.NKL.L
	defb 027h,087h,056h,081h,003h,004h,083h,001h,026h,04ch,04dh,053h,059h,0c4h,04ch,04dh	; b9f3  '.V.....&LMSY.LM
	defb 0ffh,04eh,026h,087h,056h,081h,003h,004h,083h,002h,027h,04eh,053h,059h,04dh,04eh	; ba03  .N&.V.....'NSYMN
	defb 04bh,04ch,04dh,04eh,04bh,080h,0f0h,080h,0f1h,04eh,04bh,04ch,027h,087h,056h,081h	; ba13  KLMNK....NKL'.V.
	defb 003h,004h,0c1h,008h,046h,0ffh,008h,053h,0c2h,008h,046h,0ffh,008h,052h,04dh,080h	; ba23  ....F..S..F..RM.
	defb 0f2h,080h,0f3h,04ch,04dh,04eh,026h,087h,056h,081h,003h,004h,0c5h,00ch,04ah,0ffh	; ba33  ...LMN&.V.....J.
	defb 00ch,057h,04bh,04ch,04dh,04eh,04bh,04ch,027h,047h,086h,000h,081h,003h,004h,0c6h	; ba43  .WKLMNKL'G......
	defb 06ah,06bh,0ffh,04dh,04eh,04bh,04ch,04dh,04eh,026h,048h,086h,001h,081h,003h,004h	; ba53  jk.MNKLMN&H.....
	defb 083h,02eh,02fh,083h,02eh,081h,02fh,02eh,06ah,06bh,04bh,04ch,04dh,04eh,04bh,04ch	; ba63  ../.../.jkKLMNKL
	defb 027h,049h,086h,002h,081h,003h,004h,0c1h,02eh,02fh,02fh,01fh,02eh,0ffh,02eh,02fh	; ba73  'I.......//..../
	defb 06ah,06bh,0c6h,008h,046h,0ffh,008h,081h,003h,004h,082h,02eh,02fh,01fh,083h,02eh	; ba83  jk..F......./...
	defb 01fh,081h,02eh,06ah,06bh,0c7h,00ch,04ah,0ffh,003h,004h,01fh,081h,02fh,081h,02eh	; ba93  ...jk..J...../..
	defb 01fh,020h,027h,029h,02eh,01fh,02fh,0c8h,06ah,06bh,0ffh,003h,004h,02fh,02eh,080h	; baa3  . ')../.jk.../..
	defb 0f0h,080h,0f1h,02eh,027h,082h,056h,027h,0c1h,02fh,02eh,02fh,01fh,02eh,02fh,02eh	; bab3  ....'.V'././../.
	defb 0f0h,0f1h,02eh,0ffh,003h,004h,081h,02eh,080h,0f2h,080h,0f3h,02fh,026h,056h,034h	; bac3  ............/&V4
	defb 035h,026h,083h,02eh,02fh,081h,02eh,080h,0f2h,080h,0f3h,02fh,083h,02eh,02fh,081h	; bad3  5&../....../../.
	defb 02eh,080h,0f2h,080h,0f3h,02fh,003h,004h,02eh,081h,02fh,01fh,02eh,027h,056h,030h	; bae3  ...../..../..'V0
	defb 031h,027h,0c1h,02eh,02fh,02fh,01fh,02eh,0ffh,02eh,036h,02fh,01fh,081h,02eh,081h	; baf3  1'..//....6/....
	defb 02fh,01fh,02eh,003h,004h,082h,02eh,02fh,01fh,026h,056h,033h,034h,026h,082h,02eh	; bb03  /....../.&V34&..
	defb 02fh,01fh,082h,02eh,02fh,01fh,02eh,037h,038h,02fh,01fh,082h,02eh,02fh,01fh,003h	; bb13  /.../..78/.../..
	defb 004h,01fh,081h,02fh,081h,02eh,027h,056h,032h,030h,027h,0c1h,01fh,02fh,02fh,02eh	; bb23  .../..'V20'..//.
	defb 02eh,0ffh,039h,03ah,03bh,081h,02eh,01fh,081h,02fh,081h,02eh,003h,004h,0ceh,008h	; bb33  ..9:;..../......
	defb 046h,0ffh,003h,004h,0cfh,00ch,04ah,0ffh,0c6h,006h,007h,0ffh,006h,053h,0c7h,006h	; bb43  F.....J......S..
	defb 007h,0ffh,0c6h,054h,055h,0ffh,053h,0c7h,055h,054h,0ffh,055h,0efh	; bb53  ...TU.S.UT.U.

; ----------------------------------------------------------------------
; DATOS mapa_hab_07: Mapa de la habitacion 07 de la fase 1: RLE de p00:5016
;   (EF fin, 80-BF racha, C0-FF secuencia hasta FF) a DB42, 32x22 losetas
;   0xbb60..0xbd30  (464 bytes)
DATA_mapa_hab_07:
	defb 003h,004h,005h,0c5h,04eh,04bh,04ch,04dh,0ffh,04eh,04bh,0c1h,003h,004h,005h,0ffh	; bb60  ....NKLM.NK.....
	defb 0c2h,04ch,04dh,04eh,04bh,0ffh,04ch,04dh,04eh,060h,061h,062h,063h,04bh,0c1h,027h	; bb70  .LMNK.LMN`abcK.'
	defb 026h,0ffh,027h,04dh,0c1h,003h,004h,005h,0ffh,0c2h,04eh,04bh,04ch,04dh,0ffh,04eh	; bb80  &.'M......NKLM.N
	defb 04bh,04ch,064h,065h,066h,067h,04dh,026h,082h,05ah,026h,04bh,0c1h,003h,004h,005h	; bb90  KLdefgM&.Z&K....
	defb 0ffh,04ch,04dh,020h,027h,029h,04ch,04eh,04bh,04ch,04dh,080h,0f0h,080h,0f1h,04ch	; bba0  .LM ')LNKLM....L
	defb 04dh,04eh,04bh,068h,069h,04eh,04bh,027h,082h,05ah,027h,04dh,0c1h,003h,004h,005h	; bbb0  MNKhiNK'.Z'M....
	defb 0ffh,04eh,027h,082h,056h,027h,04ch,04dh,04eh,04bh,080h,0f2h,080h,0f3h,0c1h,04eh	; bbc0  .N'.V'LMNK.....N
	defb 04bh,04ch,04dh,0ffh,026h,082h,05ah,026h,04bh,0c1h,003h,004h,005h,0ffh,04ch,026h	; bbd0  KLM.&.Z&K.....L&
	defb 056h,034h,035h,026h,0c2h,04eh,04bh,04ch,04dh,0ffh,04eh,04bh,027h,082h,05ah,027h	; bbe0  V45&.NKLM.NK'.Z'
	defb 04dh,0c1h,003h,004h,005h,0ffh,04eh,027h,056h,030h,031h,027h,0c1h,04ch,04dh,04eh	; bbf0  M.....N'V01'.LMN
	defb 04bh,0ffh,050h,0c3h,046h,008h,0ffh,008h,046h,008h,0c1h,003h,004h,005h,0ffh,04ch	; bc00  K.P.F...F......L
	defb 026h,056h,033h,034h,026h,0c1h,04eh,04bh,04ch,04dh,0ffh,051h,0c4h,04ah,00ch,0ffh	; bc10  &V34&.NKLM.Q.J..
	defb 04ah,0c1h,003h,004h,005h,0ffh,04eh,027h,056h,032h,030h,027h,0c1h,04ch,04dh,04eh	; bc20  J.....N'V20'.LMN
	defb 04bh,0ffh,0c5h,06ah,06bh,0ffh,0c1h,003h,004h,005h,0ffh,0c6h,008h,046h,0ffh,06ah	; bc30  K..jk........F.j
	defb 06bh,0c1h,02fh,02eh,02eh,02eh,02eh,0ffh,0c1h,003h,004h,005h,0ffh,0c6h,00ch,04ah	; bc40  k./............J
	defb 0ffh,06ah,06bh,081h,02eh,081h,02fh,01fh,081h,02eh,081h,02fh,01fh,0c1h,003h,004h	; bc50  .jk.../..../....
	defb 005h,0ffh,0c7h,06ah,06bh,0ffh,0c1h,01fh,02eh,02eh,02eh,02fh,0ffh,0c1h,003h,004h	; bc60  ...jk....../....
	defb 005h,0ffh,081h,02eh,0c2h,01fh,02fh,02fh,02eh,02eh,0ffh,020h,027h,029h,081h,02eh	; bc70  ......//... ')..
	defb 01fh,081h,02fh,02eh,0c1h,003h,004h,005h,0ffh,0c1h,01fh,02eh,0f0h,0f1h,02fh,0ffh	; bc80  ../.........../.
	defb 01fh,0c1h,02eh,02fh,0ffh,01fh,027h,082h,056h,027h,02eh,080h,0f0h,080h,0f1h,02fh	; bc90  .../..'.V'...../
	defb 01fh,0c1h,003h,004h,005h,0ffh,0c1h,02eh,02fh,0f2h,0f3h,02eh,0ffh,02eh,02fh,083h	; bca0  ......../...../.
	defb 02eh,026h,056h,034h,035h,026h,02fh,080h,0f2h,080h,0f3h,081h,02eh,0c1h,003h,004h	; bcb0  .&V45&/.........
	defb 005h,0ffh,0c2h,01fh,02eh,02eh,02fh,02fh,0ffh,01fh,027h,056h,030h,031h,027h,081h	; bcc0  ......//..'V01'.
	defb 02eh,081h,02fh,01fh,0c1h,003h,004h,005h,0ffh,0c2h,02fh,01fh,02eh,02eh,02eh,0ffh	; bcd0  ../......./.....
	defb 02fh,026h,056h,033h,034h,026h,01fh,082h,02eh,02fh,0c1h,003h,004h,005h,0ffh,081h	; bce0  /&V34&.../......
	defb 02eh,0c1h,01fh,02fh,02fh,02eh,02eh,0ffh,01fh,081h,02fh,02eh,027h,056h,032h,030h	; bcf0  ...//...../.'V20
	defb 027h,02eh,01fh,081h,02fh,02eh,0c1h,003h,004h,005h,0ffh,0cch,046h,008h,0ffh,0c1h	; bd00  '.../.......F...
	defb 003h,004h,005h,0ffh,0cch,04ah,00ch,0ffh,003h,004h,005h,0c5h,006h,007h,0ffh,006h	; bd10  .....J..........
	defb 053h,0c8h,006h,007h,0ffh,0c5h,054h,055h,0ffh,053h,0c8h,055h,054h,0ffh,055h,0efh	; bd20  S.....TU.S.UT.U.

; ----------------------------------------------------------------------
; DATOS tabla_listas: Tabla de las listas de las 8 habitaciones de la fase 1
;   (p00:50FD: (A002)+2*h)
;   0xbd30..0xbd40  (16 bytes)
DATA_tabla_listas:
	defb 040h,0bdh,0a2h,0bdh,0c6h,0bdh,01eh,0beh,097h,0beh,0eeh,0beh,01fh,0bfh,080h,0bfh	; bd30  @...............

; ----------------------------------------------------------------------
; DATOS lista_hab_00: Lista de la habitacion 00 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbd40..0xbda2  (98 bytes)
DATA_lista_hab_00:
	defb 006h,000h,002h,000h,001h,064h,04bh,004h,010h,0a4h,004h,0e8h,054h,013h,010h,084h	; bd40  .....dK.....T...
	defb 01ah,010h,03ch,082h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h	; bd50  ..<.............
	defb 002h,09fh,000h,002h,09fh,000h,002h,09eh,000h,084h,002h,005h,083h,002h,099h,000h	; bd60  ................
	defb 087h,002h,099h,000h,087h,002h,0a0h,000h,08eh,001h,004h,089h,001h,0c1h,000h,002h	; bd70  ................
	defb 09fh,000h,002h,09fh,000h,002h,088h,000h,087h,002h,005h,08fh,000h,002h,086h,000h	; bd80  ................
	defb 082h,002h,097h,000h,002h,09fh,000h,002h,09fh,000h,002h,09eh,000h,0a0h,002h,0a0h	; bd90  ................
	defb 000h,0ffh	; bda0

; ----------------------------------------------------------------------
; DATOS lista_hab_01: Lista de la habitacion 01 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbda2..0xbdc6  (36 bytes)
DATA_lista_hab_01:
	defb 006h,000h,002h,000h,001h,024h,09ch,004h,004h,054h,004h,0f0h,054h,01ah,050h,084h	; bda2  .....$...T..T.P.
	defb 01ah,0a0h,084h,0feh,000h,0feh,000h,0c4h,000h,0a0h,001h,0feh,000h,0feh,000h,0a4h	; bdb2  ................
	defb 000h,0c0h,001h,0ffh	; bdc2

; ----------------------------------------------------------------------
; DATOS lista_hab_02: Lista de la habitacion 02 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbdc6..0xbe1e  (88 bytes)
DATA_lista_hab_02:
	defb 009h,000h,002h,000h,001h,0cch,033h,004h,0e8h,0a4h,004h,0e8h,06ch,00fh,010h,084h	; bdc6  ......3.....l...
	defb 012h,0a8h,02ch,01ah,030h,084h,01ah,0e8h,09ch,01ch,0f0h,0a4h,092h,000h,083h,002h	; bdd6  ..,.0...........
	defb 09dh,000h,083h,002h,09dh,000h,083h,002h,09dh,000h,083h,002h,09dh,000h,083h,002h	; bde6  ................
	defb 09dh,000h,083h,002h,0a0h,000h,08bh,001h,0e0h,000h,083h,002h,005h,083h,002h,006h	; bdf6  ................
	defb 088h,002h,09fh,000h,002h,09fh,000h,002h,0a0h,000h,090h,002h,0feh,000h,0c2h,000h	; be06  ................
	defb 091h,002h,003h,08eh,002h,0a0h,000h,0ffh	; be16  ........

; ----------------------------------------------------------------------
; DATOS lista_hab_03: Lista de la habitacion 03 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbe1e..0xbe97  (121 bytes)
DATA_lista_hab_03:
	defb 009h,000h,002h,000h,001h,064h,063h,004h,0d8h,0a4h,004h,008h,06ch,00fh,058h,034h	; be1e  .....dc.....l.X4
	defb 014h,0b0h,02ch,016h,0c0h,0a4h,01ah,020h,02ch,01ah,098h,0a4h,087h,000h,002h,09fh	; be2e  ..,.... ,.......
	defb 000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,098h,000h	; be3e  ................
	defb 084h,001h,006h,083h,001h,087h,000h,083h,002h,08bh,000h,002h,094h,000h,082h,002h	; be4e  ................
	defb 089h,000h,002h,095h,000h,002h,089h,000h,002h,096h,000h,082h,002h,087h,000h,002h	; be5e  ................
	defb 09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,082h,000h,08bh,001h,003h,094h,001h	; be6e  ................
	defb 09dh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh	; be7e  ................
	defb 000h,002h,082h,000h,0a0h,001h,0a0h,000h,0ffh	; be8e  .........

; ----------------------------------------------------------------------
; DATOS lista_hab_04: Lista de la habitacion 04 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbe97..0xbeee  (87 bytes)
DATA_lista_hab_04:
	defb 006h,000h,002h,000h,001h,0b4h,053h,004h,0e8h,09ch,004h,0e8h,09ch,016h,020h,094h	; be97  ......S....... .
	defb 01ah,040h,094h,0e1h,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh	; bea7  .@..............
	defb 000h,002h,099h,000h,087h,002h,099h,000h,087h,002h,099h,000h,087h,002h,099h,000h	; beb7  ................
	defb 002h,09ch,001h,004h,082h,001h,085h,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh	; bec7  ................
	defb 000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,08eh,002h,004h	; bed7  ................
	defb 001h,005h,08fh,001h,0c0h,000h,0ffh	; bee7

; ----------------------------------------------------------------------
; DATOS lista_hab_05: Lista de la habitacion 05 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbeee..0xbf1f  (49 bytes)
DATA_lista_hab_05:
	defb 007h,000h,002h,000h,001h,0d4h,093h,004h,008h,09ch,004h,0e8h,03ch,00fh,010h,08ch	; beee  ............<...
	defb 01ah,0b0h,08ch,01ch,0f0h,09ch,0feh,000h,0e2h,000h,098h,001h,004h,087h,001h,0feh	; befe  ................
	defb 000h,087h,000h,084h,001h,0a4h,000h,085h,001h,005h,0feh,000h,0afh,000h,0e0h,001h	; bf0e  ................
	defb 0ffh	; bf1e

; ----------------------------------------------------------------------
; DATOS lista_hab_06: Lista de la habitacion 06 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbf1f..0xbf80  (97 bytes)
DATA_lista_hab_06:
	defb 008h,000h,002h,000h,001h,034h,093h,004h,004h,09ch,004h,008h,09ch,018h,010h,08ch	; bf1f  .....4..........
	defb 01ah,078h,04ch,01ah,088h,08ch,01ah,0d8h,08ch,0feh,000h,09fh,000h,002h,09fh,000h	; bf2f  .xL.............
	defb 002h,09fh,000h,002h,082h,000h,084h,002h,005h,088h,002h,090h,000h,002h,08eh,000h	; bf3f  ................
	defb 002h,090h,000h,002h,08eh,000h,002h,090h,000h,002h,08eh,000h,002h,090h,000h,002h	; bf4f  ................
	defb 08eh,000h,094h,002h,09eh,000h,002h,09fh,000h,002h,09fh,000h,002h,09fh,000h,002h	; bf5f  ................
	defb 09fh,000h,002h,09fh,000h,002h,09fh,000h,002h,091h,001h,004h,08fh,002h,0c0h,000h	; bf6f  ................
	defb 0ffh	; bf7f

; ----------------------------------------------------------------------
; DATOS lista_hab_07: Lista de la habitacion 07 de la fase 1 (p00:5104): n, n
;   fichas de 3 bytes a DA61 y un RLE (80+n racha, FF fin) sobre DB42
;   0xbf80..0xbff4  (116 bytes)
DATA_lista_hab_07:
	defb 007h,000h,002h,000h,001h,0a4h,093h,00fh,0c8h,08ch,018h,050h,08ch,01ah,068h,03ch	; bf80  ...........P..h<
	defb 01ah,028h,08ch,01bh,000h,000h,082h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h	; bf90  .(..............
	defb 09bh,000h,085h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h	; bfa0  ................
	defb 09bh,000h,085h,002h,08fh,000h,091h,002h,08fh,000h,002h,08bh,000h,085h,002h,08fh	; bfb0  ................
	defb 000h,002h,08bh,000h,095h,002h,08bh,000h,085h,002h,09bh,000h,085h,002h,09bh,000h	; bfc0  ................
	defb 085h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h,09bh,000h	; bfd0  ................
	defb 085h,002h,09bh,000h,085h,002h,09bh,000h,085h,002h,08ch,001h,004h,08eh,001h,083h	; bfe0  ................
	defb 002h,0c0h,000h,0ffh	; bff0

; ----------------------------------------------------------------------
; DATOS relleno_final: Relleno hasta el final del banco: 12 bytes, solo 00 y
;   FF; nada lo lee (ninguna zona de las de arriba llega aqui)
;   0xbff4..0xc000  (12 bytes)
DATA_relleno_final:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff4  ............
