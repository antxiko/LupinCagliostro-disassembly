; ==========================================================================
; LUPIN III - CAGLIOSTRO NO SHIRO - Toho (1987) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 15 (en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS directorio_15: Directorio del banco 15: A000 donde sigue una imagen
;   tras A0 (p00:5718), A002 losetas (p00:5F24), A004/A006 texto del final y
;   su largo (p01:61D3), A008/A00A tablas por fase (p02:9279, p02:92E7), A00C
;   sprites del final (p01:62A0), A00E/A010 texto y su largo (p01:604E), A012
;   direcciones de VRAM (p00:4464), A014 registros del VDP (p00:444E), A016
;   (p01:605F)
;   0xa000..0xa018  (24 bytes)
DATA_directorio_15:
	defb 018h,0a0h,0b5h,0ach,035h,0aeh,06ah,000h,09fh,0aeh,0d7h,0aeh,003h,0afh,01bh,0afh	; a000  ....5.j.........
	defb 06ch,000h,087h,0afh,091h,0afh,0a6h,0afh	; a010  l.......

; ----------------------------------------------------------------------
; DATOS imagen2_lago_sigue: Imagen 2 (el lago y el castillo), de p00:560E, RLE
;   de p00:5613; viene de otro banco por E0/B0/A0 (p00:5629); el F0 del final
;   no se lee: p00:5660 acaba al llenar el rectangulo
;   0xa018..0xacb5  (3229 bytes)
DATA_imagen2_lago_sigue:
	defb 005h,066h,034h,044h,002h,099h,096h,002h,033h,043h,042h,038h,0a8h,098h,043h,003h	; a018  .f4D....3CB8..C.
	defb 033h,034h,032h,08ah,088h,073h,043h,003h,033h,032h,08ah,088h,073h,002h,043h,033h	; a028  342..sC.32..s.C3
	defb 002h,043h,038h,0a8h,088h,083h,0a4h,034h,044h,033h,08ah,002h,088h,03ah,002h,033h	; a038  .C8....4D3...:.3
	defb 038h,0a8h,089h,00ah,066h,004h,033h,055h,003h,066h,003h,033h,002h,066h,063h,033h	; a048  8...f.3U.f.3.fc3
	defb 036h,005h,066h,068h,003h,088h,046h,007h,066h,063h,033h,063h,056h,064h,002h,088h	; a058  6.fh..F.fc3cVd..
	defb 089h,099h,063h,002h,033h,035h,066h,063h,033h,063h,055h,002h,063h,033h,036h,066h	; a068  ..c.35fc3cU.c36f
	defb 064h,04ah,0a4h,077h,097h,096h,005h,066h,033h,043h,002h,099h,096h,044h,002h,033h	; a078  dJ.w...f3C...D.3
	defb 032h,038h,0a8h,077h,043h,004h,033h,032h,002h,088h,074h,034h,003h,033h,032h,002h	; a088  28.wC.32..t4.32.
	defb 088h,073h,004h,033h,034h,038h,002h,088h,083h,004h,033h,003h,088h,003h,033h,038h	; a098  .s.348....3...38
	defb 088h,089h,00ah,066h,033h,063h,002h,033h,055h,004h,066h,003h,033h,002h,066h,063h	; a0a8  ...f3c.3U.f.3.fc
	defb 033h,004h,066h,068h,004h,088h,046h,007h,066h,063h,033h,063h,056h,064h,002h,088h	; a0b8  3.fh..F.fc3cVd..
	defb 086h,002h,099h,096h,033h,065h,066h,063h,033h,063h,055h,002h,036h,033h,063h,066h	; a0c8  ....3efc3cU.63cf
	defb 064h,002h,0a4h,077h,099h,046h,005h,066h,033h,043h,049h,002h,099h,066h,033h,043h	; a0d8  d..w.F.f3CI..f3C
	defb 032h,038h,088h,077h,002h,043h,002h,033h,034h,032h,08ah,088h,074h,043h,003h,033h	; a0e8  28.w.C.342..tC.3
	defb 032h,08ah,088h,073h,005h,033h,038h,0a8h,088h,083h,0a3h,003h,033h,08ah,002h,088h	; a0f8  2..s.38.....3...
	defb 03ah,002h,033h,038h,0a8h,088h,00ah,066h,004h,033h,055h,066h,033h,002h,066h,063h	; a108  :.38...f.3Uf3.fc
	defb 003h,033h,002h,066h,063h,004h,066h,068h,088h,086h,048h,088h,008h,066h,063h,033h	; a118  .3.fc.fh..H..fc3
	defb 063h,056h,066h,068h,003h,088h,003h,099h,096h,066h,063h,033h,063h,055h,003h,066h	; a128  cVfh.....fc3cU.f
	defb 002h,036h,044h,0aah,044h,077h,099h,046h,005h,066h,033h,044h,039h,002h,099h,066h	; a138  .6D.Dw.F.f3D9..f
	defb 002h,033h,032h,038h,0a8h,077h,043h,004h,033h,032h,08ah,088h,074h,004h,033h,042h	; a148  .328.wC.32..t.3B
	defb 08ah,088h,073h,005h,033h,038h,0a8h,089h,005h,033h,08ah,088h,093h,003h,033h,038h	; a158  ..s.38...3....38
	defb 0a8h,089h,00ah,066h,004h,033h,055h,066h,002h,033h,002h,066h,063h,003h,033h,006h	; a168  ...f.3Uf.3.fc.3.
	defb 066h,068h,088h,086h,046h,009h,066h,063h,033h,065h,056h,066h,068h,003h,088h,005h	; a178  fh..F.fc3eVfh...
	defb 099h,063h,033h,063h,055h,002h,036h,033h,002h,066h,043h,0aah,044h,077h,099h,046h	; a188  .c3cU.63.fC.Dw.F
	defb 005h,066h,033h,002h,034h,002h,099h,066h,043h,033h,032h,038h,0a8h,077h,043h,004h	; a198  .f3.4..fC328.wC.
	defb 033h,042h,08ah,088h,074h,043h,003h,033h,032h,08ah,088h,073h,005h,033h,038h,0a8h	; a1a8  3B..tC.32..s.38.
	defb 089h,005h,033h,08ah,088h,093h,003h,033h,038h,0a8h,089h,00ah,066h,036h,063h,002h	; a1b8  ..3....38...f6c.
	defb 033h,055h,066h,063h,033h,036h,002h,066h,063h,003h,033h,005h,066h,068h,088h,086h	; a1c8  3Ufc36.fc.3.fh..
	defb 088h,009h,066h,063h,033h,065h,056h,066h,068h,004h,088h,003h,099h,066h,096h,033h	; a1d8  ..fc3eVfh....f.3
	defb 063h,055h,002h,063h,033h,002h,036h,04ah,0a3h,044h,079h,099h,046h,005h,066h,033h	; a1e8  cU.c3.6J.Dy.F.f3
	defb 002h,034h,002h,099h,066h,034h,033h,032h,038h,0a8h,077h,043h,004h,033h,042h,084h	; a1f8  .4..f4328.wC.3B.
	defb 088h,073h,004h,033h,032h,084h,088h,073h,005h,033h,038h,048h,079h,005h,033h,084h	; a208  .s.32..s.38Hy.3.
	defb 087h,093h,003h,033h,038h,048h,089h,00ah,066h,036h,003h,033h,055h,002h,066h,063h	; a218  ...38H..f6.3U.fc
	defb 033h,036h,002h,066h,004h,033h,004h,066h,068h,088h,086h,088h,00ah,066h,033h,065h	; a228  36.f.3.fh....f3e
	defb 056h,066h,064h,005h,088h,049h,096h,099h,096h,033h,063h,055h,036h,063h,002h,033h	; a238  Vfd..I...3cU6c.3
	defb 066h,044h,0aah,047h,079h,094h,006h,066h,033h,002h,034h,002h,099h,044h,002h,033h	; a248  fD.Gy..f3.4..D.3
	defb 034h,038h,0a8h,077h,043h,004h,033h,042h,08ah,088h,073h,004h,033h,042h,08ah,088h	; a258  48.wC.3B..s.3B..
	defb 073h,005h,033h,038h,0a8h,079h,063h,004h,033h,08ah,087h,096h,002h,033h,036h,038h	; a268  s.38.yc.3....368
	defb 0a8h,089h,00ah,066h,036h,003h,033h,055h,003h,066h,002h,033h,003h,066h,033h,036h	; a278  ...f6.3U.f.3.f36
	defb 033h,004h,066h,068h,088h,086h,088h,00ah,066h,033h,065h,056h,066h,064h,006h,088h	; a288  3.fh....f3eVfd..
	defb 049h,099h,066h,033h,063h,055h,023h,036h,033h,036h,064h,002h,044h,047h,074h,094h	; a298  I.f3cU#636d.DGt.
	defb 002h,066h,002h,063h,002h,066h,033h,034h,033h,099h,096h,044h,002h,033h,032h,048h	; a2a8  .f.c.f343..D.32H
	defb 0a8h,047h,043h,004h,033h,042h,08ah,088h,073h,004h,033h,062h,08ah,088h,073h,005h	; a2b8  .GC.3B..s.3b..s.
	defb 033h,038h,0a8h,079h,002h,063h,003h,033h,08ah,087h,096h,036h,033h,036h,038h,0a8h	; a2c8  38.y.c.3...6368.
	defb 089h,00bh,066h,063h,036h,033h,055h,004h,066h,002h,033h,002h,066h,063h,033h,036h	; a2d8  ..fc63U.f.3.fc36
	defb 004h,066h,068h,088h,086h,088h,009h,066h,063h,033h,065h,056h,002h,066h,048h,005h	; a2e8  .fh....fc3eV.fH.
	defb 088h,002h,099h,063h,033h,063h,055h,026h,033h,063h,066h,064h,002h,044h,047h,074h	; a2f8  ...c3cU&3cfd.DGt
	defb 094h,002h,063h,003h,036h,066h,033h,034h,033h,049h,002h,044h,043h,002h,033h,038h	; a308  ..c.6f343I.DC.38
	defb 0a8h,077h,043h,004h,033h,042h,08ah,088h,073h,004h,033h,032h,08ah,088h,073h,005h	; a318  .wC.3B..s.32..s.
	defb 033h,038h,0a8h,079h,005h,033h,08ah,087h,093h,003h,033h,038h,0a8h,089h,00bh,066h	; a328  38.y.3....38...f
	defb 003h,033h,055h,005h,066h,033h,036h,002h,066h,063h,033h,004h,066h,068h,088h,086h	; a338  .3U.f36.fc3.fh..
	defb 088h,009h,066h,063h,033h,065h,056h,002h,066h,064h,048h,088h,066h,002h,088h,099h	; a348  ..fc3eV.fdH.f...
	defb 096h,063h,033h,063h,055h,023h,063h,036h,066h,064h,002h,044h,047h,099h,096h,036h	; a358  .c3cU#c6fd.DG..6
	defb 002h,033h,002h,063h,066h,033h,034h,033h,044h,099h,044h,046h,002h,033h,038h,0a8h	; a368  .3.cf343D.DF.38.
	defb 077h,043h,004h,033h,042h,08ah,084h,073h,004h,033h,032h,08ah,088h,073h,005h,033h	; a378  wC.3B..s.32..s.3
	defb 038h,0a8h,079h,033h,063h,003h,033h,08ah,087h,093h,036h,002h,033h,038h,0a8h,089h	; a388  8.y3c.3...6.38..
	defb 00bh,066h,063h,002h,033h,055h,005h,066h,063h,033h,036h,002h,066h,063h,004h,066h	; a398  .fc.3U.fc36.fc.f
	defb 068h,088h,086h,088h,009h,066h,063h,033h,065h,056h,002h,066h,063h,002h,044h,049h	; a3a8  h....fc3eV.fc.DI
	defb 088h,066h,099h,096h,063h,033h,063h,055h,026h,002h,036h,002h,066h,002h,044h,047h	; a3b8  .f..c3cU&.6.f.DG
	defb 099h,096h,002h,063h,033h,036h,033h,003h,063h,034h,047h,099h,044h,043h,063h,032h	; a3c8  ...c363.c4G.DCc2
	defb 038h,0a8h,077h,043h,004h,033h,032h,08ah,088h,073h,004h,033h,032h,08ah,088h,073h	; a3d8  8.wC.32..s.32..s
	defb 005h,033h,038h,0a8h,079h,005h,033h,08ah,087h,093h,003h,033h,038h,0a8h,089h,00ch	; a3e8  .38.y.3....38...
	defb 066h,033h,063h,055h,006h,066h,063h,033h,007h,066h,068h,088h,086h,088h,00ah,066h	; a3f8  f3cU.fc3.fh....f
	defb 033h,065h,056h,002h,066h,063h,083h,086h,069h,068h,088h,044h,066h,063h,033h,063h	; a408  3eV.fc..ih.Dfc3c
	defb 055h,023h,033h,036h,002h,066h,064h,034h,002h,044h,066h,036h,002h,033h,004h,066h	; a418  U#36.fd4.Df6.3.f
	defb 033h,034h,047h,003h,044h,036h,062h,038h,0a8h,087h,043h,004h,033h,062h,08ah,088h	; a428  34G.D6b8..C.3b..
	defb 074h,033h,034h,002h,033h,062h,08ah,088h,043h,005h,033h,038h,0a8h,079h,063h,004h	; a438  t34.3b..C.38.yc.
	defb 033h,08ah,087h,096h,003h,033h,038h,0a8h,089h,00ch,066h,002h,033h,055h,007h,066h	; a448  3....38...f.3U.f
	defb 002h,033h,006h,066h,068h,088h,086h,088h,00ah,066h,033h,065h,056h,002h,066h,063h	; a458  .3.fh....f3eV.fc
	defb 083h,087h,096h,063h,033h,056h,066h,063h,002h,033h,055h,023h,033h,036h,003h,066h	; a468  ...c3Vfc.3U#36.f
	defb 033h,068h,089h,036h,066h,002h,036h,033h,063h,002h,033h,036h,033h,034h,079h,002h	; a478  3h.6f.63c.3634y.
	defb 033h,036h,032h,038h,0a8h,087h,043h,004h,033h,032h,084h,088h,074h,004h,033h,032h	; a488  3628..C.32..t.32
	defb 08ah,088h,073h,005h,033h,038h,028h,079h,005h,033h,082h,087h,093h,003h,033h,038h	; a498  ..s.38(y.3....38
	defb 028h,089h,00ah,066h,063h,003h,033h,065h,008h,066h,033h,036h,005h,066h,068h,088h	; a4a8  (..fc.3e.f36.fh.
	defb 086h,088h,00ah,066h,063h,035h,056h,002h,066h,063h,083h,087h,096h,063h,033h,056h	; a4b8  ...fc5V.fc...c3V
	defb 066h,063h,002h,033h,055h,026h,033h,036h,003h,066h,033h,068h,089h,036h,066h,002h	; a4c8  fc.3U&36.f3h.6f.
	defb 036h,033h,063h,002h,033h,036h,033h,034h,079h,033h,002h,034h,032h,033h,036h,032h	; a4d8  63c.3634y3.42362
	defb 022h,004h,033h,062h,02ah,088h,074h,004h,033h,062h,02ah,088h,073h,005h,033h,032h	; a4e8  ".3b*.t.3b*.s.32
	defb 0a8h,079h,063h,023h,033h,063h,033h,02ah,087h,096h,032h,002h,033h,022h,0a8h,089h	; a4f8  .yc#3c3*..2.3"..
	defb 065h,056h,00ch,066h,033h,009h,066h,033h,036h,004h,066h,068h,088h,086h,088h,00ah	; a508  eV.f3.f36.fh....
	defb 066h,063h,035h,056h,002h,066h,063h,083h,087h,096h,063h,023h,056h,066h,023h,002h	; a518  fc5V.fc...c#Vf#.
	defb 033h,055h,022h,002h,033h,002h,036h,066h,033h,067h,089h,036h,003h,063h,005h,033h	; a528  3U".3.6f3g.6.c.3
	defb 063h,048h,089h,033h,036h,034h,002h,033h,036h,062h,004h,033h,063h,032h,0a3h,066h	; a538  cH.364.36b.3c2.f
	defb 002h,022h,003h,033h,032h,0a3h,066h,002h,022h,023h,003h,033h,036h,063h,066h,002h	; a548  .".32.f."#.36cf.
	defb 022h,026h,023h,063h,066h,036h,062h,002h,022h,066h,063h,032h,002h,022h,002h,026h	; a558  "&#cf6b."fc2.".&
	defb 007h,066h,005h,055h,056h,008h,066h,063h,033h,004h,066h,068h,088h,086h,088h,00ah	; a568  .f.UV.fc3.fh....
	defb 066h,033h,035h,003h,066h,063h,073h,087h,096h,063h,023h,056h,062h,063h,002h,033h	; a578  f35.fcs..c#Vbc.3
	defb 055h,002h,023h,002h,033h,002h,066h,034h,002h,044h,036h,066h,002h,036h,006h,033h	; a588  U.#.3.f4.D6f.6.3
	defb 048h,089h,002h,033h,034h,002h,033h,063h,068h,003h,033h,036h,063h,032h,0a3h,066h	; a598  H..34.3ch.36c2.f
	defb 033h,023h,003h,033h,063h,0a3h,068h,062h,023h,004h,033h,03ah,063h,028h,062h,066h	; a5a8  3#.3c.hb#.3:c(bf
	defb 023h,033h,0a3h,036h,032h,022h,032h,066h,033h,063h,062h,028h,009h,066h,063h,005h	; a5b8  #3.62"2f3cb(.fc.
	defb 033h,056h,009h,066h,063h,004h,066h,068h,088h,086h,088h,00ah,066h,033h,035h,003h	; a5c8  3V.fc.fh....f35.
	defb 066h,063h,073h,087h,096h,063h,023h,056h,026h,023h,002h,033h,055h,032h,003h,033h	; a5d8  fcs..c#V&#.3U2.3
	defb 036h,066h,033h,067h,089h,036h,002h,066h,002h,063h,004h,033h,063h,048h,089h,005h	; a5e8  6f3g.6.f.c.3cH..
	defb 033h,063h,068h,003h,033h,003h,063h,0a3h,068h,004h,033h,036h,063h,0a3h,068h,063h	; a5f8  3ch.3.c.h.36c.hc
	defb 005h,033h,03ah,063h,068h,002h,066h,036h,033h,0a3h,036h,032h,083h,033h,002h,066h	; a608  .3:ch.f63.62.3.f
	defb 002h,063h,068h,009h,066h,063h,005h,033h,056h,00eh,066h,068h,088h,086h,088h,00ah	; a618  .ch.fc.3V.fh....
	defb 066h,063h,035h,003h,066h,063h,073h,087h,096h,063h,026h,056h,062h,063h,002h,033h	; a628  fc5.fcs..c&Vbc.3
	defb 055h,026h,023h,002h,033h,066h,046h,033h,067h,089h,036h,066h,036h,003h,066h,063h	; a638  U&#.3fF3g.6f6.fc
	defb 003h,033h,048h,089h,002h,033h,034h,002h,033h,063h,068h,033h,063h,002h,036h,03ah	; a648  .3H..34.3ch3c.6:
	defb 063h,0a3h,068h,004h,033h,003h,063h,068h,023h,005h,033h,03ah,063h,068h,002h,066h	; a658  c.h.3.ch#.3:ch.f
	defb 002h,063h,0a3h,002h,036h,083h,033h,002h,066h,002h,063h,068h,009h,066h,063h,005h	; a668  .c..6.3.f.ch.fc.
	defb 033h,056h,00eh,066h,068h,088h,086h,088h,00ah,066h,063h,036h,003h,066h,064h,083h	; a678  3V.fh....fc6.fd.
	defb 087h,096h,063h,026h,056h,002h,026h,033h,063h,055h,032h,066h,033h,036h,066h,046h	; a688  ..c&V.&3cU2f36fF
	defb 033h,067h,089h,036h,005h,063h,036h,066h,063h,033h,048h,089h,005h,033h,063h,068h	; a698  3g.6.c6fc3H..3ch
	defb 033h,036h,002h,063h,06ah,033h,063h,068h,002h,033h,063h,002h,036h,033h,063h,068h	; a6a8  36.cj3ch.3c.63ch
	defb 063h,005h,033h,03ah,063h,068h,003h,066h,036h,0a3h,002h,036h,083h,033h,002h,066h	; a6b8  c.3:ch.f6..6.3.f
	defb 002h,063h,068h,009h,066h,063h,005h,033h,056h,007h,066h,063h,002h,033h,004h,066h	; a6c8  .ch.fc.3V.fc.3.f
	defb 068h,088h,086h,088h,00bh,066h,036h,003h,066h,064h,083h,087h,096h,066h,026h,056h	; a6d8  h....f6.fd...f&V
	defb 062h,063h,033h,063h,055h,026h,004h,066h,046h,033h,067h,089h,036h,002h,066h,003h	; a6e8  bc3cU&.fF3g.6.f.
	defb 036h,004h,033h,048h,089h,002h,033h,034h,002h,033h,063h,068h,033h,063h,002h,036h	; a6f8  6.3H..34.3ch3c.6
	defb 06ah,002h,063h,068h,002h,033h,036h,004h,063h,068h,063h,005h,033h,03ah,063h,068h	; a708  j.ch.36.chc.3:ch
	defb 004h,066h,033h,002h,036h,083h,063h,002h,066h,002h,063h,068h,009h,066h,063h,005h	; a718  .f3.6.c.f.ch.fc.
	defb 033h,056h,002h,066h,063h,007h,033h,004h,066h,068h,088h,086h,088h,00bh,066h,036h	; a728  3V.fc.3.fh....f6
	defb 003h,066h,064h,083h,087h,096h,066h,026h,056h,066h,023h,033h,066h,055h,006h,066h	; a738  .fd...f&Vf#3fU.f
	defb 033h,067h,089h,036h,063h,003h,066h,002h,063h,002h,066h,033h,048h,089h,005h,033h	; a748  3g.6c.f.c.f3H..3
	defb 063h,068h,003h,033h,063h,06ah,002h,063h,068h,002h,033h,063h,002h,036h,002h,063h	; a758  ch.3cj.ch.3c.6.c
	defb 068h,063h,005h,033h,03ah,063h,068h,004h,066h,0a3h,002h,036h,083h,033h,002h,066h	; a768  hc.3:ch.f..6.3.f
	defb 002h,063h,068h,000h,012h,066h,008h,033h,004h,066h,068h,088h,086h,088h,00fh,066h	; a778  .ch..f.3.fh....f
	defb 064h,083h,087h,096h,066h,026h,056h,066h,063h,033h,063h,055h,006h,066h,033h,067h	; a788  d...f&Vfc3cU.f3g
	defb 079h,036h,008h,066h,063h,048h,089h,099h,033h,034h,002h,033h,063h,068h,004h,033h	; a798  y6.fcH..34.3ch.3
	defb 06ah,002h,063h,068h,004h,033h,003h,063h,068h,063h,005h,033h,03ah,063h,068h,004h	; a7a8  j.ch.3.chc.3:ch.
	defb 066h,0a3h,002h,036h,083h,063h,002h,066h,002h,063h,068h,000h,012h,066h,063h,007h	; a7b8  f..6.c.f.ch..fc.
	defb 033h,004h,066h,068h,088h,086h,088h,00fh,066h,063h,047h,087h,096h,066h,026h,002h	; a7c8  3.fh....fcG..f&.
	defb 066h,063h,033h,063h,055h,006h,066h,033h,068h,079h,036h,009h,066h,003h,022h,023h	; a7d8  fc3cU.f3hy6.f."#
	defb 003h,033h,063h,068h,003h,033h,036h,03ah,002h,063h,068h,005h,033h,002h,063h,068h	; a7e8  .3ch.36:.ch.3.ch
	defb 063h,005h,033h,03ah,063h,068h,004h,066h,03ah,002h,036h,083h,033h,002h,066h,002h	; a7f8  c.3:ch.f:.6.3.f.
	defb 063h,068h,000h,013h,066h,063h,006h,033h,003h,066h,062h,028h,088h,086h,088h,066h	; a808  ch..fc.3.fb(...f
	defb 062h,00dh,066h,063h,002h,087h,096h,066h,026h,002h,066h,063h,033h,063h,055h,006h	; a818  b.fc...f&.fc3cU.
	defb 066h,033h,066h,049h,036h,008h,066h,063h,033h,065h,005h,033h,063h,068h,004h,033h	; a828  f3fI6.fc3e.3ch.3
	defb 06ah,033h,063h,068h,004h,033h,036h,033h,063h,068h,063h,005h,033h,03ah,063h,068h	; a838  j3ch.363chc.3:ch
	defb 004h,066h,03ah,002h,036h,083h,033h,002h,066h,002h,063h,068h,000h,014h,066h,006h	; a848  .f:.6.3.f.ch..f.
	defb 033h,004h,066h,063h,038h,086h,089h,096h,022h,00bh,066h,062h,066h,063h,002h,087h	; a858  3.fc8...".fbfc..
	defb 096h,066h,026h,002h,066h,063h,033h,063h,055h,006h,066h,033h,068h,089h,036h,008h	; a868  .f&.fc3cU.f3h.6.
	defb 066h,063h,033h,065h,005h,033h,063h,068h,033h,063h,002h,033h,0a3h,002h,063h,068h	; a878  fc3e.3ch3c.3..ch
	defb 003h,033h,004h,063h,068h,063h,005h,033h,03ah,063h,068h,004h,066h,03ah,002h,036h	; a888  .3.chc.3:ch.f:.6
	defb 083h,033h,002h,066h,002h,063h,068h,000h,015h,066h,005h,033h,004h,066h,063h,003h	; a898  .3.f.ch..f.3.fc.
	defb 032h,066h,022h,00ch,066h,026h,063h,002h,047h,096h,066h,026h,002h,066h,063h,033h	; a8a8  2f".f&c.G.f&.fc3
	defb 063h,055h,006h,066h,033h,067h,089h,036h,008h,066h,063h,033h,065h,005h,033h,063h	; a8b8  cU.f3g.6.fc3e.3c
	defb 068h,002h,033h,036h,002h,033h,0a3h,063h,068h,002h,033h,066h,002h,036h,0a3h,063h	; a8c8  h.36.3.ch.3f.6.c
	defb 068h,063h,005h,033h,03ah,063h,068h,004h,066h,03ah,002h,036h,083h,033h,002h,066h	; a8d8  hc.3:ch.f:.6.3.f
	defb 002h,063h,068h,000h,015h,066h,063h,004h,033h,004h,066h,063h,003h,033h,00dh,066h	; a8e8  .ch..fc.3.fc.3.f
	defb 062h,066h,063h,002h,047h,096h,066h,026h,002h,066h,063h,033h,063h,055h,006h,066h	; a8f8  bfc.G.f&.fc3cU.f
	defb 033h,067h,089h,036h,008h,066h,063h,033h,065h,053h,004h,033h,063h,068h,005h,033h	; a908  3g.6.fc3eS.3ch.3
	defb 0a3h,063h,068h,003h,033h,036h,063h,0a3h,063h,068h,063h,005h,033h,03ah,063h,068h	; a918  .ch.36c.chc.3:ch
	defb 004h,066h,03ah,002h,036h,083h,063h,002h,066h,002h,063h,068h,000h,016h,066h,004h	; a928  .f:.6.c.f.ch..f.
	defb 033h,004h,066h,063h,003h,033h,00eh,066h,026h,063h,002h,047h,096h,066h,026h,056h	; a938  3.fc.3.f&c.G.f&V
	defb 066h,063h,033h,063h,055h,006h,066h,033h,067h,089h,036h,008h,066h,063h,033h,065h	; a948  fc3cU.f3g.6.fc3e
	defb 053h,004h,033h,063h,068h,033h,036h,003h,033h,0a3h,063h,068h,003h,033h,002h,036h	; a958  S.3ch36.3.ch.3.6
	defb 0a3h,063h,068h,063h,005h,033h,03ah,063h,068h,004h,066h,033h,002h,036h,083h,033h	; a968  .chc.3:ch.f3.6.3
	defb 002h,066h,002h,063h,068h,000h,017h,066h,003h,033h,004h,066h,063h,033h,036h,033h	; a978  .f.ch..f.3.fc363
	defb 00dh,066h,062h,066h,063h,047h,087h,096h,066h,026h,052h,066h,063h,033h,063h,055h	; a988  .fbfcG..f&Rfc3cU
	defb 006h,066h,033h,067h,089h,036h,008h,066h,063h,033h,065h,053h,004h,033h,063h,068h	; a998  .f3g.6.fc3eS.3ch
	defb 036h,063h,002h,033h,036h,033h,063h,068h,002h,033h,003h,063h,0a3h,063h,068h,063h	; a9a8  6c.363ch.3.c.chc
	defb 005h,033h,03ah,063h,068h,004h,066h,033h,002h,036h,083h,033h,002h,066h,002h,063h	; a9b8  .3:ch.f3.6.3.f.c
	defb 068h,000h,017h,066h,063h,002h,033h,004h,066h,063h,002h,036h,033h,00fh,066h,063h	; a9c8  h..fc.3.fc.63.fc
	defb 047h,087h,096h,066h,026h,056h,002h,066h,033h,063h,055h,006h,066h,033h,067h,089h	; a9d8  G..f&V.f3cU.f3g.
	defb 036h,008h,066h,063h,033h,065h,053h,004h,033h,063h,068h,004h,033h,003h,063h,068h	; a9e8  6.fc3eS.3ch.3.ch
	defb 033h,004h,036h,033h,063h,068h,063h,005h,033h,03ah,063h,068h,004h,066h,033h,002h	; a9f8  3.63chc.3:ch.f3.
	defb 036h,083h,036h,002h,066h,002h,063h,068h,000h,018h,066h,002h,033h,004h,066h,063h	; aa08  6.6.f.ch..f.3.fc
	defb 002h,036h,033h,00fh,066h,063h,047h,087h,096h,066h,026h,056h,002h,066h,033h,063h	; aa18  .63.fcG..f&V.f3c
	defb 056h,006h,066h,033h,067h,089h,036h,008h,066h,063h,033h,065h,053h,004h,033h,063h	; aa28  V.f3g.6.fc3eS.3c
	defb 068h,003h,033h,036h,03ah,033h,063h,068h,005h,033h,002h,063h,068h,063h,005h,033h	; aa38  h.36:3ch.3.chc.3
	defb 03ah,063h,068h,004h,066h,033h,002h,036h,086h,063h,002h,066h,002h,063h,068h,000h	; aa48  :ch.f3.6.c.f.ch.
	defb 019h,066h,033h,004h,066h,063h,002h,036h,033h,00fh,066h,063h,047h,087h,096h,002h	; aa58  .f3.fc.63.fcG...
	defb 066h,056h,066h,063h,033h,063h,056h,006h,066h,033h,067h,089h,036h,009h,066h,033h	; aa68  fVfc3cV.f3g.6.f3
	defb 065h,053h,004h,033h,063h,068h,002h,033h,003h,063h,033h,063h,068h,004h,033h,036h	; aa78  eS.3ch.3.c3ch.36
	defb 033h,063h,068h,063h,005h,033h,03ah,063h,068h,004h,066h,003h,036h,083h,033h,002h	; aa88  3chc.3:ch.f.6.3.
	defb 066h,002h,063h,068h,000h,019h,066h,063h,003h,0eeh,000h,014h,066h,063h,044h,047h	; aa98  f.ch..fc....fcDG
	defb 096h,069h,066h,056h,066h,063h,033h,063h,056h,006h,066h,033h,067h,079h,036h,009h	; aaa8  .ifVfc3cV.f3gy6.
	defb 066h,033h,065h,053h,033h,002h,063h,033h,063h,068h,033h,066h,002h,036h,033h,002h	; aab8  f3eS3.c3ch3f.63.
	defb 063h,068h,003h,033h,004h,063h,068h,063h,005h,033h,03ah,063h,068h,003h,066h,063h	; aac8  ch.3.chc.3:ch.fc
	defb 03ah,002h,036h,083h,033h,002h,066h,002h,063h,068h,000h,01ah,066h,007h,0eeh,0e6h	; aad8  :.6.3.f.ch..f...
	defb 00fh,066h,063h,002h,033h,036h,002h,066h,056h,066h,063h,033h,063h,007h,066h,033h	; aae8  .fc.36.fVfc3c.f3
	defb 068h,079h,036h,009h,066h,033h,065h,056h,003h,066h,033h,063h,068h,002h,033h,036h	; aaf8  hy6.f3eV.f3ch.36
	defb 063h,002h,0a3h,063h,068h,002h,033h,066h,002h,036h,0a3h,063h,068h,063h,005h,033h	; ab08  c..ch.3f.6.chc.3
	defb 03ah,063h,068h,003h,066h,063h,03ah,002h,036h,086h,003h,066h,002h,063h,068h,005h	; ab18  :ch.fc:.6..f.ch.
	defb 066h,063h,000h,014h,033h,00ch,0eeh,0e6h,00ah,066h,063h,002h,033h,036h,002h,066h	; ab28  fc..3....fc.36.f
	defb 056h,002h,066h,033h,063h,007h,066h,032h,002h,022h,029h,026h,008h,066h,033h,065h	; ab38  V.f3c.f2.")&.f3e
	defb 056h,003h,066h,033h,063h,068h,002h,033h,036h,066h,002h,0a3h,063h,068h,003h,033h	; ab48  V.f3ch.36f..ch.3
	defb 036h,063h,0a3h,063h,068h,063h,005h,033h,03ah,063h,068h,003h,066h,063h,03ah,002h	; ab58  6c.chc.3:ch.fc:.
	defb 036h,086h,003h,066h,002h,063h,068h,005h,066h,063h,000h,014h,033h,000h,011h,0eeh	; ab68  6..f.ch.fc..3...
	defb 006h,066h,063h,036h,033h,036h,002h,066h,056h,002h,066h,033h,023h,007h,066h,063h	; ab78  .fc636.fV.f3#.fc
	defb 002h,033h,056h,008h,066h,063h,033h,065h,056h,002h,066h,063h,003h,066h,063h,004h	; ab88  .3V.fc3eV.fc.fc.
	defb 066h,036h,003h,066h,036h,002h,066h,063h,004h,066h,036h,003h,066h,036h,006h,066h	; ab98  f6.f6.fc.f6.f6.f
	defb 063h,006h,066h,063h,009h,066h,000h,014h,033h,004h,0eeh,0deh,000h,011h,0eeh,00ah	; aba8  c.fc.f..3.......
	defb 066h,033h,023h,007h,066h,063h,002h,033h,056h,008h,066h,063h,033h,065h,056h,002h	; abb8  f3#.fc.3V.fc3eV.
	defb 066h,063h,000h,02ah,033h,036h,005h,066h,00bh,033h,036h,06eh,000h,023h,0eeh,008h	; abc8  fc.*36.f.36n.#..
	defb 066h,06eh,00ah,0eeh,006h,066h,063h,033h,065h,056h,002h,066h,063h,000h,02ah,033h	; abd8  fn...fc3eV.fc.*3
	defb 036h,006h,066h,006h,033h,06eh,000h,03fh,0eeh,004h,066h,065h,003h,066h,063h,004h	; abe8  6.f.3n.?..fe.fc.
	defb 033h,004h,066h,063h,003h,033h,036h,003h,066h,004h,033h,036h,003h,066h,063h,003h	; abf8  3.fc.36.f.36.fc.
	defb 033h,036h,002h,066h,063h,004h,033h,002h,066h,063h,004h,033h,006h,066h,004h,033h	; ac08  36.fc.3.fc.3.f.3
	defb 000h,046h,0eeh,004h,066h,063h,000h,02bh,033h,005h,066h,06eh,000h,04dh,0eeh,066h	; ac18  .F..fc.+3.fn.M.f
	defb 063h,000h,02bh,033h,002h,066h,000h,052h,0eeh,0e3h,004h,033h,004h,066h,063h,003h	; ac28  c.+3.f.R...3.fc.
	defb 033h,036h,003h,066h,004h,033h,036h,003h,066h,063h,003h,033h,036h,003h,066h,004h	; ac38  36.f.36.fc.36.f.
	defb 033h,002h,066h,063h,003h,033h,03eh,000h,018h,0eeh,0edh,000h,03dh,0eeh,003h,033h	; ac48  3.fc.3>.....=..3
	defb 004h,066h,063h,003h,033h,036h,003h,066h,004h,033h,036h,003h,066h,063h,003h,033h	; ac58  .fc.36.f.36.fc.3
	defb 036h,003h,066h,004h,033h,002h,066h,06eh,000h,05bh,0eeh,0e6h,000h,021h,066h,000h	; ac68  6.f.3.fn.[...!f.
	defb 060h,0eeh,0e6h,000h,01dh,066h,06eh,000h,063h,0eeh,000h,01bh,066h,000h,066h,0eeh	; ac78  `....fn.c...f.f.
	defb 0e6h,000h,017h,066h,000h,06ah,0eeh,0e6h,000h,012h,066h,000h,072h,0eeh,000h,0ffh	; ac88  ...f.j....f.r...
	defb 0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh	; ac98  ................
	defb 000h,0ffh,0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh,000h,0ffh,0eeh,0f0h	; aca8  .............

; ----------------------------------------------------------------------
; DATOS losetas_5F24: 12 losetas de 8x8 que p00:5F24 pone en DABC y p00:5F33
;   pinta en 3 filas de 4
;   0xacb5..0xae35  (384 bytes)
DATA_losetas_5F24:
	defb 07ch,0cch,07ch,0cch,0cch,0c7h,077h,077h,0c7h,077h,099h,077h,0c7h,079h,0cch,077h	; acb5  |.|...ww.w.w.y.w
	defb 077h,07ch,0c7h,07ch,077h,077h,077h,0c7h,079h,099h,07ch,07ch,079h,077h,077h,0cch	; acc5  w|.|www.y.||yww.
	defb 077h,07ch,077h,07ch,077h,077h,07ch,077h,07ch,0c9h,0cch,0c7h,0cch,07ch,09ch,07ch	; acd5  w|w|ww|w|....|.|
	defb 07ah,0c7h,0c7h,0cch,077h,077h,079h,0c7h,075h,047h,07ch,0cch,0c7h,077h,077h,077h	; ace5  z...wwy.uG|..www
	defb 0c7h,077h,0c7h,077h,077h,0c7h,077h,0c7h,079h,0cch,09ch,077h,07ch,079h,0cch,0cch	; acf5  .w.ww.w.y..w|y..
	defb 07ch,0c7h,0cch,0a7h,079h,0c7h,077h,077h,077h,0c7h,075h,047h,077h,077h,077h,07ch	; ad05  |...y.www.uGwww|
	defb 077h,0cch,0cch,0cch,077h,077h,077h,0c7h,079h,09ch,077h,07ch,077h,079h,0cch,077h	; ad15  w...www.y.w|wy.w
	defb 0c7h,077h,0c7h,077h,0c7h,077h,077h,0c7h,079h,077h,0c9h,077h,0cch,0c7h,079h,0c7h	; ad25  .w.w.ww.yw.w..y.
	defb 077h,09ch,0c7h,0cch,077h,09ch,077h,077h,07ch,079h,077h,077h,077h,079h,0c7h,07ch	; ad35  w...w.ww|ywwwy.|
	defb 077h,079h,097h,077h,079h,077h,077h,077h,079h,077h,097h,077h,0c7h,077h,097h,0c7h	; ad45  wy.wywwwyw.w.w..
	defb 0cch,0cch,079h,099h,0cch,0cch,07ch,0aeh,0cch,079h,0c7h,0cch,07ch,07ch,09ch,077h	; ad55  ..y...|..y..||.w
	defb 09ch,09ch,099h,097h,0c9h,09eh,0eeh,097h,077h,077h,077h,077h,07eh,0c7h,077h,077h	; ad65  ........wwww~.ww
	defb 09ah,0c7h,0cch,0cch,0ach,0c7h,0cch,0cch,0cch,079h,0cch,0cch,077h,0cch,09ch,0cch	; ad75  .........y..w...
	defb 079h,099h,0c9h,0c9h,079h,0eeh,0e9h,097h,077h,077h,077h,077h,077h,077h,07eh,0c7h	; ad85  y...y...wwwwww~.
	defb 0cch,077h,077h,0c7h,077h,077h,0c7h,077h,077h,077h,09ch,077h,0c7h,07ch,09ch,0c7h	; ad95  .ww.ww.www.w.|..
	defb 077h,079h,07ch,0c7h,077h,0c9h,079h,0c7h,077h,07ch,0c7h,077h,079h,077h,077h,077h	; ada5  wy|.w.y.w|.wywww
	defb 0c7h,097h,097h,097h,0c7h,097h,0c7h,0c7h,0c7h,097h,077h,097h,0cch,077h,079h,077h	; adb5  ..........w..wyw
	defb 0cch,07ch,079h,077h,0cch,077h,077h,0cch,0cch,0cch,0c7h,077h,0cch,0cch,0cch,0c7h	; adc5  .|yw.ww....w....
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h	; add5  wwwwwwwwwwwwwwww
	defb 077h,077h,077h,077h,077h,07eh,077h,077h,077h,0c9h,0ceh,0eeh,077h,077h,077h,077h	; ade5  wwwww~www...wwww
	defb 077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,077h,0c7h	; adf5  wwwwwwwwwwwwwww.
	defb 077h,077h,077h,077h,077h,077h,0e7h,0c7h,0eeh,0ech,09ch,077h,077h,077h,077h,077h	; ae05  wwwwww.....wwwww
	defb 09ch,0c7h,077h,0cch,09ch,0c7h,097h,0cch,09ch,079h,077h,0cch,0c7h,07ch,07ch,0cch	; ae15  ..w......yw..||.
	defb 077h,097h,07ch,0cch,077h,077h,0c9h,0c9h,0c7h,07ch,0cch,09ch,077h,0cch,0cch,0cch	; ae25  w.|.ww...|..w...

; ----------------------------------------------------------------------
; DATOS texto_final: Texto del final, 106 bytes que p01:61D3 copia a DB42 y
;   p01:61EC.. pinta por trozos: "MERCI BEAUCOUP, LUPIN", "RIEN DE SERVICE",
;   "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO", "M,M,M ..."
;   0xae35..0xae9f  (106 bytes)
DATA_texto_final:
	defb 056h,00dh,005h,012h,003h,009h,000h,002h,005h,001h,015h,003h,00fh,015h,010h,031h	; ae35  V..............1
	defb 000h,00ch,015h,010h,009h,00eh,02fh,056h,012h,009h,005h,00eh,000h,004h,005h,000h	; ae45  ....../V........
	defb 013h,005h,012h,016h,009h,003h,005h,02fh,056h,00ch,015h,010h,009h,00eh,031h,000h	; ae55  ......./V.....1.
	defb 016h,00fh,015h,013h,000h,016h,00fh,019h,005h,01ah,000h,00ch,005h,000h,014h,012h	; ae65  ................
	defb 005h,013h,00fh,012h,000h,004h,015h,000h,003h,008h,001h,014h,005h,001h,015h,000h	; ae75  ................
	defb 003h,001h,00ch,009h,00fh,013h,014h,012h,00fh,02fh,056h,00dh,031h,00dh,031h,00dh	; ae85  ........./V.1.1.
	defb 000h,049h,049h,049h,049h,049h,049h,049h,049h,02fh	; ae95  .IIIIIIII/

; ----------------------------------------------------------------------
; DATOS tabla_fase_A008: Ocho bytes por fase (p02:934E: (fase-1)*8): dos
;   rangos (C22D y C22C, p02:9323) y una direccion (byte alto primero)
;   0xae9f..0xaed7  (56 bytes)
DATA_tabla_fase_A008:
	defb 090h,0a0h,020h,028h,026h,060h,098h,035h,090h,0a0h,088h,098h,05ah,060h,098h,08dh	; ae9f  .. (&`.5....Z`..
	defb 058h,068h,038h,048h,032h,01ch,060h,045h,098h,0a8h,090h,0a0h,05ah,064h,0a0h,09dh	; aeaf  Xh8H2.`E....Zd..
	defb 070h,080h,034h,044h,032h,064h,078h,045h,0b0h,0c0h,050h,060h,03eh,0f0h,0b8h,05dh	; aebf  p.4D2dxE..P`>..]
	defb 070h,080h,058h,068h,000h,079h,078h,05dh	; aecf  p.Xh.yx]

; ----------------------------------------------------------------------
; DATOS tabla_fase_A00A: Fichas de 8 bytes como las de A008 para p02:92E7;
;   caben 5 antes de la tabla de A00C
;   0xaed7..0xaf03  (44 bytes)
DATA_tabla_fase_A00A:
	defb 0c0h,0d0h,034h,054h,000h,000h,000h,000h,0c0h,0d0h,09ch,0bch,000h,000h,000h,000h	; aed7  ..4T............
	defb 038h,048h,04ch,06ch,000h,000h,000h,000h,0c8h,0d8h,09ch,0bch,000h,000h,000h,000h	; aee7  8HLl............
	defb 0c8h,0d8h,044h,064h,000h,000h,000h,000h,0cch,0dch,064h,084h	; aef7  ..Dd......d.

; ----------------------------------------------------------------------
; DATOS sprites_final: 24 bytes que p01:62A0 copia a C26C: seis sprites (Y, X,
;   patron, color)
;   0xaf03..0xaf1b  (24 bytes)
DATA_sprites_final:
	defb 0cfh,068h,040h,000h,0cfh,078h,044h,000h,0cfh,088h,048h,000h,0dfh,068h,04ch,000h	; af03  .h@..xD...H..hL.
	defb 0dfh,078h,050h,000h,0dfh,088h,054h,000h	; af13  .xP...T.

; ----------------------------------------------------------------------
; DATOS texto_EE00: Texto de 108 losetas que p01:604E copia a EE00
;   0xaf1b..0xaf87  (108 bytes)
DATA_texto_EE00:
	defb 000h,000h,009h,000h,017h,009h,00ch,00ch,000h,007h,009h,016h,005h,000h,019h,00fh	; af1b  ................
	defb 015h,000h,00dh,019h,000h,056h,01ah,001h,00eh,014h,005h,014h,013h,015h,00bh,005h	; af2b  .....V..........
	defb 00eh,02fh,000h,000h,000h,014h,008h,009h,013h,000h,009h,013h,000h,00dh,00fh,012h	; af3b  ./..............
	defb 005h,000h,010h,00fh,017h,005h,012h,006h,015h,00ch,000h,014h,008h,001h,00eh,000h	; af4b  ................
	defb 019h,00fh,015h,012h,000h,013h,017h,00fh,012h,004h,026h,000h,000h,007h,00fh,000h	; af5b  ..........&.....
	defb 006h,009h,007h,008h,014h,031h,000h,00ch,015h,010h,009h,00eh,000h,057h,000h,000h	; af6b  .....1.......W..
	defb 007h,00fh,00fh,004h,000h,00ch,015h,003h,00bh,000h,057h,000h	; af7b  ..........W.

; ----------------------------------------------------------------------
; DATOS vram_C185: Cinco direcciones de VRAM que p00:4464 copia a C185 (la
;   pagina de pintar es la primera)
;   0xaf87..0xaf91  (10 bytes)
DATA_vram_C185:
	defb 000h,080h,000h,0f6h,000h,0f8h,000h,0f4h,080h,0f6h	; af87  ..........

; ----------------------------------------------------------------------
; DATOS registros_vdp: Parejas registro, valor del VDP que p00:4451 escribe
;   hasta el FF: SCREEN 5 de 212 lineas
;   0xaf91..0xafa6  (21 bytes)
DATA_registros_vdp:
	defb 000h,006h,001h,042h,002h,03fh,005h,0efh,006h,01fh,007h,077h,008h,008h,009h,080h	; af91  ...B.?.....w....
	defb 00bh,001h,00ch,077h,0ffh	; afa1

; ----------------------------------------------------------------------
; DATOS tabla_EF80: 18 bytes que p01:605F copia a EF80 (p01:606A los recorre
;   con IX)
;   0xafa6..0xafb8  (18 bytes)
DATA_tabla_EF80:
	defb 012h,014h,011h,012h,01ch,013h,012h,024h,016h,012h,02ch,011h,012h,034h,013h,012h	; afa6  .......$..,..4..
	defb 03ch,00dh	; afb6

; ----------------------------------------------------------------------
; DATOS resto_AFB8: Bytes hasta la musica que no lee ninguna de las tablas de
;   arriba (ni operando del codigo apunta aqui)
;   0xafb8..0xb000  (72 bytes)
DATA_resto_AFB8:
	defb 0c3h,0eeh,0e2h,005h,022h,0eeh,0dch,014h,01dh,002h,0eeh,0edh,0ech,012h,003h,022h	; afb8  ....".........."
	defb 0edh,0ech,014h,01eh,0edh,0eeh,0e2h,005h,022h,0edh,0ech,014h,01eh,0edh,0eeh,002h	; afc8  ........".......
	defb 011h,042h,003h,022h,021h,011h,044h,041h,002h,011h,012h,005h,022h,002h,011h,044h	; afd8  .B."!.DA...."..D
	defb 041h,002h,011h,0ech,0c4h,044h,003h,022h,02ch,0c4h,044h,041h,002h,0eeh,0ech,005h	; afe8  A....D.",.DA....
	defb 022h,0ech,0c4h,044h,041h,002h,0eeh,0cch	; aff8  "..DA...

; ----------------------------------------------------------------------
; DATOS musica_directorio: Directorio de la musica: INIT lo copia a F200
;   (p00:40B3 -> p02:9B68): canciones, duraciones y las dos tablas de
;   envolventes
;   0xb000..0xb008  (8 bytes)
DATA_musica_directorio:
	defb 008h,0b0h,054h,0b0h,074h,0b0h,084h,0b0h	; b000  ..T.t...

; ----------------------------------------------------------------------
; DATOS musica_canciones: Las 38 entradas (p02:9B94): 0-9 musicas de tres
;   voces (canales 80h-82h), 10-37 efectos
;   0xb008..0xb054  (76 bytes)
DATA_musica_canciones:
	defb 094h,0b0h,09eh,0b0h,0a8h,0b0h,0b2h,0b0h,0bch,0b0h,0c6h,0b0h,0d0h,0b0h,0dah,0b0h	; b008  ................
	defb 0dah,0b0h,0dah,0b0h,0e4h,0b0h,0e8h,0b0h,0ech,0b0h,0f0h,0b0h,0f7h,0b0h,0fbh,0b0h	; b018  ................
	defb 002h,0b1h,006h,0b1h,00ah,0b1h,011h,0b1h,015h,0b1h,01ch,0b1h,026h,0b1h,02ah,0b1h	; b028  ............&.*.
	defb 02eh,0b1h,032h,0b1h,03ch,0b1h,046h,0b1h,04ah,0b1h,04eh,0b1h,052h,0b1h,056h,0b1h	; b038  ..2.<.F.J.N.R.V.
	defb 05ah,0b1h,05eh,0b1h,062h,0b1h,066h,0b1h,070h,0b1h,077h,0b1h	; b048  Z.^.b.f.p.w.

; ----------------------------------------------------------------------
; DATOS musica_duraciones: Las 32 duraciones de los bytes 80-DF de las voces
;   (p02:9DAD: indice n-80h)
;   0xb054..0xb074  (32 bytes)
DATA_musica_duraciones:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; b054  ................
	defb 014h,018h,020h,028h,030h,038h,03ch,040h,048h,050h,05ah,060h,064h,070h,078h,0f0h	; b064  .. (08<@HPZ`dpx.

; ----------------------------------------------------------------------
; DATOS musica_envolventes_4: Ocho punteros a envolventes (p02:9F6D, orden
;   E1): parejas (cuenta, valor) que recorre p02:9F84/9F9F
;   0xb074..0xb084  (16 bytes)
DATA_musica_envolventes_4:
	defb 0b0h,0beh,0dah,0beh,004h,0bfh,02ch,0bfh,02eh,0bfh,030h,0bfh,032h,0bfh,034h,0bfh	; b074  ......,...0.2.4.

; ----------------------------------------------------------------------
; DATOS musica_envolventes_6: Ocho punteros a envolventes (p02:9F56, orden
;   E0): parejas (cuenta, valor) que recorre p02:9F84/9F9F
;   0xb084..0xb094  (16 bytes)
DATA_musica_envolventes_6:
	defb 0f6h,0bdh,016h,0beh,01eh,0beh,03eh,0beh,05eh,0beh,082h,0beh,08eh,0beh,0aeh,0beh	; b084  ......>.^.......

; ----------------------------------------------------------------------
; DATOS musica_voces_B094: Listas de voces de las canciones y sus voces:
;   notas, duraciones y ordenes E0-EF (tools/formatos.py cancion y voz
;   recorren cada una como p02:9BA8 y p02:9C43)
;   0xb094..0xbb1e  (2698 bytes)
DATA_musica_voces_B094:
	defb 080h,08eh,0b1h,081h,07eh,0b1h,082h,0aah,0b1h,0ffh,080h,010h,0b2h,081h,024h,0b2h	; b094  ....~.........$.
	defb 082h,08eh,0b2h,0ffh,080h,01ch,0b3h,081h,02ch,0b3h,082h,09eh,0b4h,0ffh,080h,0beh	; b0a4  ........,.......
	defb 0b4h,081h,061h,0b5h,082h,040h,0b6h,0ffh,080h,051h,0b6h,081h,069h,0b6h,082h,083h	; b0b4  ..a..@...Q..i...
	defb 0b6h,0ffh,080h,08dh,0b6h,081h,0c7h,0b6h,082h,018h,0b7h,0ffh,080h,0beh,0b7h,081h	; b0c4  ................
	defb 0d6h,0b7h,082h,00dh,0b8h,0ffh,080h,019h,0b8h,081h,038h,0b8h,082h,046h,0b8h,0ffh	; b0d4  ..........8..F..
	defb 003h,0e8h,0b9h,0ffh,003h,00dh,0bah,0ffh,003h,02ch,0bah,0ffh,003h,074h,0bah,001h	; b0e4  .........,...t..
	defb 075h,0bah,0ffh,002h,076h,0bah,0ffh,003h,08ah,0bah,001h,099h,0bah,0ffh,002h,0bfh	; b0f4  u...v...........
	defb 0bah,0ffh,002h,0cfh,0bah,0ffh,000h,0dah,0bah,001h,0e7h,0bah,0ffh,002h,009h,0bbh	; b104  ................
	defb 0ffh,000h,015h,0bbh,001h,01fh,0bbh,0ffh,000h,038h,0bbh,001h,070h,0bbh,002h,07dh	; b114  .........8..p..}
	defb 0bbh,0ffh,003h,08ch,0bbh,0ffh,003h,0c4h,0bbh,0ffh,003h,0e0h,0bbh,0ffh,080h,00eh	; b124  ................
	defb 0bch,081h,018h,0bch,082h,026h,0bch,0ffh,080h,044h,0bch,081h,057h,0bch,082h,065h	; b134  .....&...D..W..e
	defb 0bch,0ffh,003h,081h,0bch,0ffh,003h,0d0h,0bch,0ffh,002h,012h,0bdh,0ffh,003h,042h	; b144  ...............B
	defb 0bdh,0ffh,002h,04dh,0bdh,0ffh,002h,071h,0bdh,0ffh,002h,07fh,0bdh,0ffh,003h,093h	; b154  ...M...q........
	defb 0bdh,0ffh,000h,0a4h,0bdh,001h,0ach,0bdh,002h,0b8h,0bdh,0ffh,000h,068h,0b8h,001h	; b164  .............h..
	defb 07fh,0b8h,0ffh,003h,0abh,0b9h,001h,095h,0b9h,0ffh,0f0h,005h,0f1h,000h,0f2h,004h	; b174  ................
	defb 0feh,005h,0fdh,004h,0fah,02dh,000h,0fch,0fah,0ffh,0f0h,001h,0f1h,002h,0f2h,002h	; b184  .....-..........
	defb 0feh,005h,085h,014h,015h,017h,019h,017h,018h,019h,016h,014h,015h,017h,019h,018h	; b194  ................
	defb 016h,018h,015h,0fch,0edh,0ffh,0f0h,002h,0f1h,002h,0f2h,003h,0feh,005h,0fah,003h	; b1a4  ................
	defb 000h,0fch,0fah,0ffh,085h,033h,034h,035h,036h,030h,033h,036h,039h,035h,036h,038h	; b1b4  .....34560369568
	defb 039h,035h,036h,038h,039h,033h,034h,039h,040h,035h,038h,03bh,040h,030h,034h,035h	; b1c4  95689349@58;@045
	defb 038h,032h,033h,034h,035h,031h,034h,035h,037h,030h,034h,035h,039h,091h,040h,085h	; b1d4  8234514570459.@.
	defb 030h,034h,035h,039h,091h,040h,094h,043h,091h,046h,085h,049h,048h,047h,046h,049h	; b1e4  0459.@.C.F.IHGFI
	defb 048h,047h,046h,048h,045h,041h,042h,045h,046h,047h,045h,046h,00ch,046h,00ch,046h	; b1f4  HGFHEABEFGEF.F.F
	defb 047h,046h,045h,045h,046h,044h,046h,043h,044h,043h,042h,0fbh,0f0h,004h,0f1h,000h	; b204  GFEEFDFCDCB.....
	defb 0fah,025h,000h,0fah,036h,000h,0fah,056h,000h,0fah,030h,000h,0fah,05dh,000h,0ffh	; b214  .%..6..V..0..]..
	defb 0f0h,004h,0f1h,000h,0feh,00ch,089h,00ch,0fah,00dh,000h,0fah,01eh,000h,0fah,03eh	; b224  ...............>
	defb 000h,0fah,018h,000h,0fah,045h,000h,0ffh,0f2h,004h,09eh,050h,040h,042h,047h,0f2h	; b234  .....E.....P@BG.
	defb 005h,044h,0f2h,006h,047h,0f2h,007h,040h,0f2h,008h,044h,0fbh,0f0h,003h,0f2h,004h	; b244  .D..G..@..D.....
	defb 090h,040h,042h,045h,044h,042h,044h,042h,040h,099h,037h,090h,040h,042h,045h,044h	; b254  .@BEDBDB@.7.@BED
	defb 042h,044h,042h,040h,099h,047h,090h,047h,045h,099h,040h,090h,045h,044h,0fbh,093h	; b264  BDB@.G.GE.@.ED..
	defb 040h,042h,0f0h,004h,09eh,0f2h,005h,044h,0f2h,006h,042h,0fbh,093h,0f2h,005h,038h	; b274  @B.....D..B....8
	defb 0f2h,006h,03ah,0f0h,004h,0f2h,007h,09fh,040h,0fbh,0f0h,004h,0f1h,002h,0fah,001h	; b284  ..:.....@.......
	defb 000h,0ffh,0f8h,002h,0f2h,005h,090h,018h,023h,099h,028h,0f9h,0f8h,002h,090h,017h	; b294  ........#.(.....
	defb 022h,099h,027h,0f9h,090h,019h,020h,099h,029h,0f2h,006h,090h,017h,020h,099h,027h	; b2a4  ".'... .).... .'
	defb 0f2h,007h,090h,019h,020h,099h,029h,0f2h,008h,090h,017h,020h,099h,027h,0f0h,003h	; b2b4  .... .).... .'..
	defb 0f2h,004h,090h,0f8h,002h,020h,027h,030h,027h,020h,027h,01ah,025h,027h,025h,01ah	; b2c4  ..... '0' '.%'%.
	defb 025h,0f9h,019h,020h,029h,027h,025h,020h,012h,017h,027h,022h,017h,01bh,020h,024h	; b2d4  %.. )'% ..'".. $
	defb 022h,027h,029h,032h,018h,022h,020h,022h,025h,027h,0f8h,002h,020h,027h,030h,027h	; b2e4  "')2." "%'.. '0'
	defb 020h,027h,01ah,025h,027h,025h,01ah,025h,0f9h,019h,020h,025h,020h,019h,020h,018h	; b2f4   '.%'%.%.. % . .
	defb 020h,025h,020h,017h,022h,0f2h,005h,020h,024h,0f2h,006h,022h,027h,0f2h,007h,029h	; b304   % .".. $.."'..)
	defb 032h,0f0h,004h,09eh,0f2h,009h,034h,0fbh,0f0h,001h,0f1h,000h,0f2h,002h,0feh,006h	; b314  2.....4.........
	defb 089h,015h,014h,010h,012h,0fch,0f9h,0ffh,0f1h,002h,0feh,006h,099h,00ch,00ch,0fah	; b324  ................
	defb 00ch,000h,0fah,0f1h,000h,0fah,0f8h,000h,0fah,0fdh,000h,0fch,0f1h,0ffh,0f0h,002h	; b334  ................
	defb 0f2h,003h,089h,029h,022h,025h,029h,0f0h,006h,0f8h,008h,028h,0f9h,0f8h,002h,0f0h	; b344  ...)"%)....(....
	defb 002h,08fh,0f2h,003h,028h,083h,0f2h,009h,028h,089h,0f0h,006h,0f2h,003h,028h,028h	; b354  ....(...(.....((
	defb 0f9h,023h,023h,026h,028h,0f8h,002h,029h,028h,0f9h,0f0h,002h,0f8h,003h,08fh,0f2h	; b364  .##&(..)(.......
	defb 003h,029h,083h,0f2h,009h,029h,0f9h,0f0h,006h,0f2h,003h,089h,0f8h,008h,029h,0f9h	; b374  .)...)........).
	defb 0f0h,002h,089h,028h,026h,0f0h,004h,09eh,023h,0f8h,002h,089h,0f0h,002h,0f2h,003h	; b384  ...(&...#.......
	defb 029h,022h,025h,029h,028h,028h,00ch,0f0h,004h,0f2h,004h,09ah,029h,0f9h,0f0h,002h	; b394  )"%)((......)...
	defb 0f2h,003h,089h,030h,00ch,02bh,00ch,02ah,029h,028h,027h,02ah,029h,028h,027h,028h	; b3a4  ...0.+.*)('*)('(
	defb 027h,025h,022h,029h,022h,025h,029h,0f0h,006h,021h,021h,024h,026h,021h,021h,024h	; b3b4  '%")"%)..!!$&!!$
	defb 026h,0f0h,003h,0f2h,004h,090h,028h,0f0h,006h,0f2h,003h,089h,028h,028h,0f0h,002h	; b3c4  &.....(.....((..
	defb 08fh,0f2h,003h,028h,083h,0f2h,009h,028h,0f0h,006h,0f2h,003h,089h,0f8h,008h,028h	; b3d4  ...(...(.......(
	defb 0f9h,0f0h,002h,089h,027h,025h,0f0h,004h,099h,022h,0f0h,002h,089h,022h,019h,01bh	; b3e4  ....'%..."..."..
	defb 020h,022h,020h,01bh,019h,0f0h,006h,018h,018h,01bh,020h,0f0h,003h,0f2h,004h,090h	; b3f4   " ....... .....
	defb 01bh,096h,024h,0f0h,002h,0f2h,003h,089h,022h,019h,01bh,020h,022h,020h,01bh,019h	; b404  ..$.....".. " ..
	defb 0f0h,006h,0f8h,002h,018h,018h,01bh,020h,0f9h,019h,019h,023h,024h,0f0h,003h,0f2h	; b414  ....... ...#$...
	defb 004h,090h,020h,09ch,021h,0fbh,0f0h,002h,0f2h,003h,089h,034h,029h,030h,034h,0fbh	; b424  .. .!......4)04.
	defb 093h,0f0h,004h,0f8h,004h,033h,0f9h,0fbh,0f0h,006h,0f2h,003h,089h,0f8h,008h,033h	; b434  .....3.........3
	defb 0f9h,0f0h,002h,032h,090h,030h,0f0h,004h,0f2h,004h,09ah,029h,0f0h,002h,0f2h,003h	; b444  ...2.0.....)....
	defb 089h,034h,029h,030h,034h,0f0h,006h,033h,033h,00ch,0f0h,004h,0f2h,004h,09ah,034h	; b454  .4)04..33......4
	defb 0f0h,002h,0f2h,003h,089h,034h,029h,030h,034h,0f0h,006h,033h,032h,030h,0f0h,004h	; b464  .....4)04..320..
	defb 0f2h,004h,09ah,033h,0f0h,002h,0f2h,003h,089h,03bh,039h,034h,039h,037h,034h,032h	; b474  ...3.....;949742
	defb 030h,032h,028h,02bh,034h,032h,030h,02bh,030h,029h,022h,025h,029h,0f0h,004h,0f2h	; b484  02(+420+0)"%)...
	defb 004h,0f6h,000h,01eh,028h,0f2h,005h,09ah,029h,0fbh,0f1h,003h,0fdh,005h,0feh,006h	; b494  ....(...).......
	defb 099h,00ch,00ch,0fdh,004h,0fah,096h,0feh,0fdh,003h,0fah,079h,0ffh,0fdh,000h,0fah	; b4a4  ...........y....
	defb 07eh,0ffh,0fdh,004h,0fah,081h,0ffh,0fch,0e9h,0ffh,0f0h,005h,0f1h,000h,0f2h,003h	; b4b4  ~...............
	defb 086h,034h,029h,02bh,031h,034h,029h,026h,00ch,095h,00ch,0f8h,002h,087h,019h,024h	; b4c4  .4)+14)&.......$
	defb 029h,080h,034h,033h,032h,031h,030h,02bh,02ah,029h,028h,027h,026h,025h,024h,023h	; b4d4  ).43210+*)('&%$#
	defb 022h,021h,087h,024h,029h,024h,017h,022h,027h,080h,032h,031h,030h,02bh,02ah,029h	; b4e4  "!.$)$."'.210+*)
	defb 028h,027h,026h,025h,024h,023h,022h,021h,020h,01bh,087h,022h,027h,022h,0f9h,0f8h	; b4f4  ('&%$#"! .."'"..
	defb 004h,019h,019h,024h,029h,027h,026h,027h,029h,027h,026h,027h,029h,027h,026h,027h	; b504  ...$)'&')'&')'&'
	defb 02bh,017h,017h,022h,027h,025h,024h,025h,027h,025h,024h,025h,027h,025h,024h,025h	; b514  +.."'%$%'%$%'%$%
	defb 029h,0f9h,015h,015h,020h,025h,0f8h,003h,023h,022h,023h,025h,0f9h,017h,017h,022h	; b524  )... %..#"#%..."
	defb 027h,022h,022h,025h,024h,022h,022h,024h,025h,027h,026h,029h,028h,0f8h,002h,021h	; b534  '""%$""$%'&)(..!
	defb 021h,024h,029h,0f9h,0f8h,002h,01bh,01bh,022h,027h,0f9h,0f8h,002h,020h,020h,024h	; b544  !$)....."'...  $
	defb 030h,0f9h,015h,015h,020h,025h,017h,017h,022h,027h,0fch,06eh,0ffh,0f0h,007h,0f1h	; b554  0... %.."'.n....
	defb 000h,0f2h,004h,0fah,006h,000h,0fah,00fh,000h,0fch,0fah,0ffh,086h,039h,031h,032h	; b564  .............912
	defb 034h,037h,040h,042h,00ch,095h,00ch,0fbh,0f0h,007h,08fh,031h,087h,032h,031h,08fh	; b574  47@B.......1.21.
	defb 034h,087h,036h,034h,037h,036h,034h,037h,08fh,00ch,00ch,08fh,031h,087h,032h,031h	; b584  4.647647....1.21
	defb 08fh,034h,087h,036h,034h,035h,034h,032h,030h,00ch,030h,02bh,029h,0f0h,004h,09dh	; b594  .4.645420.0+)...
	defb 031h,0f0h,007h,087h,029h,031h,0f0h,004h,098h,032h,0f0h,007h,087h,02bh,031h,032h	; b5a4  1...)1...2...+12
	defb 035h,034h,035h,034h,08fh,034h,087h,034h,039h,037h,036h,037h,039h,08fh,040h,087h	; b5b4  5454.4.497679.@.
	defb 03bh,037h,039h,037h,036h,037h,039h,032h,034h,08fh,00ch,00ch,083h,032h,034h,087h	; b5c4  ;79767924....24.
	defb 035h,034h,032h,030h,08fh,00ch,00ch,0f0h,004h,09dh,031h,0f0h,007h,087h,029h,031h	; b5d4  5420......1...)1
	defb 0f0h,004h,098h,032h,0f0h,007h,087h,02bh,031h,032h,035h,034h,035h,034h,08fh,034h	; b5e4  ...2...+125454.4
	defb 087h,034h,039h,037h,036h,037h,039h,08fh,040h,087h,03bh,037h,039h,037h,036h,037h	; b5f4  .497679.@.;79767
	defb 039h,032h,034h,08fh,00ch,00ch,083h,02bh,031h,087h,032h,031h,02bh,027h,08fh,00ch	; b604  924....+1.21+'..
	defb 00ch,087h,029h,029h,02bh,030h,032h,030h,039h,035h,029h,029h,02bh,030h,032h,030h	; b614  ..))+02095))+020
	defb 035h,034h,032h,032h,034h,035h,037h,035h,039h,037h,035h,035h,037h,039h,040h,03bh	; b624  54224575975579@;
	defb 045h,044h,0f0h,004h,097h,039h,032h,037h,092h,030h,032h,0fbh,0f0h,007h,0f1h,000h	; b634  ED...927.02.....
	defb 0f2h,004h,0fdh,005h,0fah,025h,0ffh,0fah,02eh,0ffh,0fch,0fah,0ffh,0f0h,004h,0f1h	; b644  .....%..........
	defb 000h,0fah,0e4h,0fbh,0fah,0f5h,0fbh,0fah,015h,0fch,0fah,0efh,0fbh,0fah,01ch,0fch	; b654  ................
	defb 089h,00ch,0fch,0e8h,0ffh,0f0h,004h,0f1h,000h,0feh,00ch,089h,00ch,0fah,0c8h,0fbh	; b664  ................
	defb 0fah,0d9h,0fbh,0fah,0f9h,0fbh,0fah,0d3h,0fbh,0fah,000h,0fch,0fch,0e6h,0ffh,0f0h	; b674  ................
	defb 004h,0f1h,002h,0fah,00ch,0fch,0fch,0f6h,0ffh,0f0h,001h,0f1h,000h,0f2h,006h,085h	; b684  ................
	defb 054h,059h,05bh,057h,054h,052h,054h,05bh,059h,054h,057h,056h,054h,052h,054h,059h	; b694  TY[WTRT[YTWVTRTY
	defb 057h,060h,05bh,057h,056h,054h,053h,054h,059h,052h,057h,056h,052h,050h,052h,054h	; b6a4  W`[WVTSTYRWVRPRT
	defb 057h,05bh,060h,05bh,057h,056h,059h,057h,056h,054h,052h,054h,056h,054h,05bh,059h	; b6b4  W[`[WVYWVTRTVT[Y
	defb 0fch,0c6h,0ffh,0f0h,004h,0f1h,002h,0f2h,004h,09bh,00ch,00ch,024h,02bh,032h,029h	; b6c4  ............$+2)
	defb 027h,024h,026h,022h,024h,027h,029h,022h,02bh,029h,027h,026h,022h,022h,024h,024h	; b6d4  '$&"$')"+)'&""$$
	defb 0fah,01fh,000h,0f2h,005h,0fah,01ah,000h,0f2h,006h,0fah,015h,000h,0f2h,007h,0fah	; b6e4  ................
	defb 010h,000h,0f2h,008h,0fah,00bh,000h,0f2h,009h,0fah,006h,000h,0f2h,00ah,0fah,001h	; b6f4  ................
	defb 000h,0ffh,09bh,027h,029h,024h,01bh,022h,024h,022h,024h,027h,029h,024h,01bh,024h	; b704  ...')$."$"$')$.$
	defb 022h,024h,024h,0fbh,0f0h,004h,0f1h,002h,0fdh,001h,0f2h,006h,09bh,00ch,00ch,034h	; b714  "$$............4
	defb 0f2h,004h,094h,034h,09bh,034h,091h,02bh,032h,08bh,037h,036h,091h,032h,094h,034h	; b724  ...4.4.+2.76.2.4
	defb 09bh,034h,091h,037h,039h,094h,03bh,091h,039h,037h,094h,039h,091h,036h,032h,094h	; b734  .4.79.;.97.9.62.
	defb 036h,09bh,034h,091h,037h,039h,03bh,042h,041h,03bh,094h,039h,09bh,03bh,094h,044h	; b744  6.4.79;BA;.9.;.D
	defb 091h,03bh,044h,094h,046h,091h,03bh,046h,094h,047h,091h,044h,047h,094h,049h,091h	; b754  .;D.F.;F.G.DG.I.
	defb 04bh,049h,094h,047h,091h,046h,044h,094h,042h,03bh,09bh,044h,00ch,0fah,01fh,000h	; b764  KI.G.FD.B;.D....
	defb 0f2h,005h,0fah,01ah,000h,0f2h,006h,0fah,015h,000h,0f2h,007h,0fah,010h,000h,0f2h	; b774  ................
	defb 008h,0fah,00bh,000h,0f2h,009h,0fah,006h,000h,0f2h,00ah,0fah,001h,000h,0ffh,094h	; b784  ................
	defb 04bh,04bh,049h,091h,047h,046h,09bh,047h,00ch,094h,044h,046h,091h,047h,046h,044h	; b794  KKI.GF.G..DF.GFD
	defb 042h,09bh,03bh,044h,094h,04bh,047h,049h,091h,047h,046h,09bh,044h,03bh,094h,047h	; b7a4  B.;D.KGI.GF.D;.G
	defb 091h,046h,044h,094h,042h,03bh,09bh,044h,00ch,0fbh,0f0h,005h,0f1h,002h,0f2h,002h	; b7b4  .FD.B;.D........
	defb 094h,019h,024h,019h,025h,019h,024h,019h,020h,019h,024h,019h,025h,019h,024h,019h	; b7c4  ..$.%.$. .$.%.$.
	defb 019h,0ffh,0f0h,005h,0f1h,000h,0f2h,003h,0fah,001h,000h,0ffh,091h,035h,032h,08bh	; b7d4  .............52.
	defb 034h,035h,091h,032h,034h,030h,094h,032h,091h,039h,035h,08bh,034h,035h,091h,037h	; b7e4  45.240.2.95.45.7
	defb 035h,032h,094h,034h,039h,039h,091h,038h,039h,08bh,03bh,040h,091h,039h,03bh,040h	; b7f4  52.499.89.;@.9;@
	defb 08bh,042h,03bh,038h,03bh,094h,039h,039h,0fbh,0f0h,004h,0f1h,000h,0f2h,008h,0fdh	; b804  .B;8;.99........
	defb 002h,0fah,0c8h,0ffh,0ffh,0f0h,003h,0f1h,000h,0f2h,005h,0fah,001h,000h,0ffh,092h	; b814  ................
	defb 03ah,08fh,037h,03ah,037h,03ah,092h,040h,097h,039h,092h,03ah,08fh,037h,03ah,037h	; b824  :.7:7:.@.9.:.7:7
	defb 03ah,09bh,039h,0fbh,0f0h,003h,0f1h,000h,0f2h,006h,0feh,00ch,0fdh,001h,0fah,0deh	; b834  :.9.............
	defb 0ffh,0ffh,0f0h,003h,0f1h,000h,0f2h,005h,08fh,018h,023h,02ah,023h,018h,023h,01ah	; b844  ..........#*#.#.
	defb 025h,02ah,025h,01ah,025h,018h,023h,02ah,023h,018h,023h,0f2h,006h,02ah,0f2h,007h	; b854  %*%.%.#*#.#..*..
	defb 035h,097h,032h,0ffh,0f0h,000h,0f1h,000h,080h,0feh,0f5h,0fah,024h,000h,0feh,0f0h	; b864  5.2.........$...
	defb 0fah,0c3h,000h,0feh,0feh,0fah,01ah,000h,0fch,0eeh,0ffh,0f0h,000h,0f1h,000h,080h	; b874  ................
	defb 0feh,0f4h,0fah,00dh,000h,0feh,0e8h,0fah,0ach,000h,0feh,0edh,0fah,003h,000h,0fch	; b884  ................
	defb 0eeh,0ffh,0f2h,009h,054h,056h,055h,055h,056h,057h,0f2h,008h,056h,057h,058h,057h	; b894  ....TVUUVW..VWXW
	defb 058h,059h,0f2h,007h,058h,059h,05ah,059h,05ah,05bh,0f2h,006h,05ah,05bh,060h,05bh	; b8a4  XY..XYZYZ[..Z[`[
	defb 060h,061h,0f2h,005h,060h,061h,062h,062h,063h,064h,0f2h,004h,061h,062h,063h,060h	; b8b4  `a..`abbcd..abc`
	defb 061h,062h,0f2h,005h,05bh,05ah,059h,05ah,059h,058h,0f2h,009h,059h,058h,057h,058h	; b8c4  ab..[ZYZYX..YXWX
	defb 057h,056h,0f2h,00ch,057h,056h,055h,056h,055h,054h,0f2h,00eh,055h,054h,053h,054h	; b8d4  WV..WVUVUT..UTST
	defb 053h,052h,0f2h,00dh,053h,052h,051h,052h,051h,050h,0f2h,00eh,051h,050h,04bh,050h	; b8e4  SR..SRQRQP..QPKP
	defb 04bh,04ah,0f2h,00fh,04bh,04ah,049h,04ah,049h,048h,0f2h,00bh,049h,048h,047h,048h	; b8f4  KJ..KJIJIH..IHGH
	defb 047h,046h,0f2h,00ah,047h,046h,045h,046h,045h,044h,0f2h,009h,045h,044h,043h,044h	; b904  GF..GFEFED..EDCD
	defb 043h,042h,0f2h,00bh,043h,042h,041h,042h,041h,040h,0f2h,00ch,041h,040h,03bh,040h	; b914  CB..CBABA@..A@;@
	defb 03bh,03ah,0f2h,00dh,03bh,03ah,039h,03ah,039h,038h,0f2h,00eh,03ah,039h,038h,039h	; b924  ;:..;:9:98..:989
	defb 038h,037h,09dh,00ch,080h,0fbh,0f2h,00eh,057h,056h,055h,0f2h,00dh,05ah,059h,058h	; b934  87......WVU..ZYX
	defb 0f2h,00ch,061h,060h,05bh,0f2h,00bh,064h,063h,062h,0f2h,00ah,067h,066h,065h,0f2h	; b944  ..a`[..dcb..gfe.
	defb 009h,066h,065h,064h,0f2h,008h,065h,064h,063h,0f2h,007h,064h,063h,062h,0f2h,006h	; b954  .fed..edc..dcb..
	defb 063h,062h,061h,0f2h,005h,062h,061h,060h,0f2h,008h,061h,060h,05bh,0f2h,009h,060h	; b964  cba..ba`..a`[..`
	defb 05bh,05ah,0f2h,00ah,05bh,05ah,059h,0f2h,00bh,05ah,059h,058h,0f2h,00ch,059h,058h	; b974  [Z..[ZY..ZYX..YX
	defb 057h,0f2h,00dh,058h,057h,056h,0f2h,00eh,057h,056h,055h,0f2h,00fh,056h,055h,054h	; b984  W..XWV..WVU..VUT
	defb 0fbh,0f0h,000h,0f1h,000h,081h,0f2h,002h,064h,078h,0f2h,000h,062h,076h,0f2h,002h	; b994  ........dx..bv..
	defb 052h,066h,0f2h,003h,063h,077h,0ffh,0f0h,000h,0f1h,000h,080h,0f2h,000h,0f5h,000h	; b9a4  Rf..cw..........
	defb 01fh,0f5h,000h,01eh,0f5h,000h,01dh,0f2h,002h,0f5h,000h,01bh,0f5h,000h,01ah,0f5h	; b9b4  ................
	defb 000h,019h,0f2h,004h,0f5h,000h,017h,0f5h,000h,016h,0f5h,000h,015h,0f2h,006h,0f5h	; b9c4  ................
	defb 000h,013h,0f5h,000h,012h,0f5h,000h,011h,0f2h,008h,0f5h,000h,00fh,0f5h,000h,00eh	; b9d4  ................
	defb 0f5h,000h,00dh,0ffh,0f0h,001h,0f1h,000h,080h,0f2h,005h,0f5h,000h,003h,0f2h,004h	; b9e4  ................
	defb 0f5h,000h,003h,0f2h,003h,0f5h,000h,003h,0f2h,002h,0f5h,000h,003h,0f2h,001h,0f5h	; b9f4  ................
	defb 000h,003h,08fh,0f2h,000h,0f5h,000h,003h,0ffh,0f0h,001h,0f1h,000h,080h,0f2h,005h	; ba04  ................
	defb 0f5h,000h,004h,0f2h,004h,0f5h,000h,004h,0f2h,003h,0f5h,000h,004h,0f2h,002h,0f5h	; ba14  ................
	defb 000h,004h,0f2h,001h,0f5h,000h,004h,0ffh,0f0h,007h,0f1h,000h,081h,0f2h,000h,0f5h	; ba24  ................
	defb 000h,01fh,0f5h,000h,01dh,0f5h,000h,01bh,0f2h,002h,0f5h,000h,019h,0f5h,000h,017h	; ba34  ................
	defb 0f5h,000h,015h,0f2h,004h,0f5h,000h,013h,0f5h,000h,011h,0f5h,000h,00bh,0f2h,006h	; ba44  ................
	defb 0f5h,000h,009h,0f5h,000h,007h,0f5h,000h,005h,0f2h,008h,0f5h,000h,004h,0f5h,000h	; ba54  ................
	defb 003h,0f5h,000h,002h,0f2h,00ah,0f5h,000h,003h,0f5h,000h,002h,0f5h,000h,001h,0ffh	; ba64  ................
	defb 0ffh,0ffh,0f0h,004h,0f1h,000h,0f2h,002h,080h,042h,044h,046h,048h,04ah,050h,052h	; ba74  .........BDFHJPR
	defb 054h,0f0h,003h,092h,056h,0ffh,0f0h,001h,0f1h,000h,0f2h,000h,081h,0f5h,000h,00eh	; ba84  T...V...........
	defb 089h,0f5h,000h,00fh,0ffh,0f0h,001h,0f1h,000h,080h,0f2h,000h,031h,032h,0f2h,002h	; ba94  ............12..
	defb 030h,031h,0f2h,004h,02bh,030h,0f2h,006h,02ah,02bh,0f2h,008h,029h,02ah,0f2h,00ah	; baa4  01..+0..*+..)*..
	defb 028h,029h,0f2h,00ch,027h,028h,0f2h,00eh,029h,02ah,0ffh,0f0h,003h,0f1h,000h,080h	; bab4  ()..'(..)*......
	defb 0f2h,002h,052h,053h,054h,053h,052h,051h,092h,061h,0ffh,0f0h,003h,0f1h,002h,0f2h	; bac4  ..RSTSRQ.a......
	defb 002h,087h,049h,092h,046h,0ffh,0f0h,003h,0f1h,002h,0f2h,003h,0f8h,006h,0fah,011h	; bad4  ..I.F...........
	defb 000h,0f9h,0ffh,0f0h,003h,0f1h,002h,0f2h,003h,0fdh,008h,0f8h,006h,0fah,002h,000h	; bae4  ................
	defb 0f9h,0ffh,0f0h,001h,089h,019h,024h,0f0h,003h,090h,024h,0f0h,001h,089h,019h,022h	; baf4  ......$...$...."
	defb 0f0h,003h,090h,022h,0fbh,0f0h,000h,0f1h,002h,0f2h,001h,085h,040h,042h,044h,045h	; bb04  ..."........@BDE
	defb 0ffh,0f0h,007h,0f1h,002h,0f2h,008h,0fah,00dh,000h	; bb14  ..........

; ----------------------------------------------------------------------
; DATOS musica_sin_leer_BB1E: 1 byte(s) FF entre dos voces: la de delante
;   acaba en EF antes
;   0xbb1e..0xbb1f  (1 bytes)
DATA_musica_sin_leer_BB1E:
	defb 0ffh	; bb1e

; ----------------------------------------------------------------------
; DATOS musica_voces_BB1F: Listas de voces de las canciones y sus voces:
;   notas, duraciones y ordenes E0-EF (tools/formatos.py cancion y voz
;   recorren cada una como p02:9BA8 y p02:9C43)
;   0xbb1f..0xbb2a  (11 bytes)
DATA_musica_voces_BB1F:
	defb 0f0h,007h,0f1h,002h,0f2h,008h,0fdh,001h,0fah,001h,000h	; bb1f  ...........

; ----------------------------------------------------------------------
; DATOS musica_sin_leer_BB2A: 1 byte(s) FF entre dos voces: la de delante
;   acaba en EF antes
;   0xbb2a..0xbb2b  (1 bytes)
DATA_musica_sin_leer_BB2A:
	defb 0ffh	; bb2a

; ----------------------------------------------------------------------
; DATOS musica_voces_BB2B: Listas de voces de las canciones y sus voces:
;   notas, duraciones y ordenes E0-EF (tools/formatos.py cancion y voz
;   recorren cada una como p02:9BA8 y p02:9C43)
;   0xbb2b..0xbdf6  (715 bytes)
DATA_musica_voces_BB2B:
	defb 080h,0f8h,020h,060h,061h,062h,063h,062h,061h,060h,05bh,0f9h,0ffh,0f0h,006h,0f1h	; bb2b  .. `abcba`[.....
	defb 000h,0f2h,003h,0feh,000h,0fah,001h,000h,0ffh,0f8h,002h,08bh,020h,085h,017h,020h	; bb3b  ............ ..
	defb 08bh,024h,085h,020h,024h,08bh,025h,085h,020h,025h,08bh,028h,085h,025h,028h,08bh	; bb4b  .$. $.%. %.(.%(.
	defb 02ah,085h,027h,02ah,08bh,028h,085h,025h,021h,08bh,027h,085h,024h,020h,08bh,01ah	; bb5b  *.'*.(.%!.'.$ ..
	defb 085h,022h,025h,0f9h,0fbh,0f0h,006h,0f1h,000h,0f2h,004h,0feh,00ch,089h,0fah,0c8h	; bb6b  ."%.............
	defb 0ffh,0ffh,0f0h,006h,0f1h,002h,0f2h,004h,0fdh,008h,0feh,00ch,089h,0fah,0b9h,0ffh	; bb7b  ................
	defb 0ffh,0f0h,007h,0f1h,002h,0f2h,000h,0fah,024h,000h,0f2h,002h,0fah,01fh,000h,0f2h	; bb8b  ........$.......
	defb 004h,0fah,01ah,000h,0f2h,006h,0fah,015h,000h,0f2h,008h,0fah,010h,000h,0f2h,00ah	; bb9b  ................
	defb 0fah,00bh,000h,0f2h,00ch,0fah,006h,000h,0f2h,00eh,0fah,001h,000h,0ffh,080h,0f8h	; bbab  ................
	defb 005h,0f5h,000h,008h,0f5h,000h,007h,0f9h,0fbh,0f0h,007h,0f1h,000h,080h,0f2h,002h	; bbbb  ................
	defb 0f5h,000h,014h,0f5h,000h,010h,0f5h,000h,000h,0f2h,008h,0f5h,000h,002h,0f5h,000h	; bbcb  ................
	defb 001h,0f5h,000h,000h,0ffh,0f0h,007h,0f1h,000h,080h,0f2h,000h,0f5h,000h,00fh,0f5h	; bbdb  ................
	defb 000h,00ah,0f5h,000h,00eh,0f5h,000h,009h,0f5h,000h,00dh,0f5h,000h,008h,0f2h,008h	; bbeb  ................
	defb 0f5h,000h,00ch,0f5h,000h,007h,0f5h,000h,00bh,0f5h,000h,006h,0f5h,000h,00ah,0f5h	; bbfb  ................
	defb 000h,005h,0ffh,0f0h,003h,0f1h,000h,0f2h,003h,0fah,01dh,000h,0ffh,0f0h,003h,0f1h	; bc0b  ................
	defb 000h,0f2h,004h,0feh,00ch,0fdh,002h,0fah,00fh,000h,0ffh,0f0h,003h,0f1h,000h,0f2h	; bc1b  ................
	defb 005h,0feh,018h,0fdh,001h,0fah,001h,000h,0ffh,086h,025h,023h,025h,023h,00ch,025h	; bc2b  ..........%#%#.%
	defb 00ch,020h,00ch,023h,00ch,024h,08dh,025h,0fbh,0f0h,003h,0f1h,000h,0f2h,002h,0feh	; bc3b  . .#.$.%........
	defb 0feh,0f6h,000h,018h,027h,02bh,085h,030h,00ch,02bh,030h,0ffh,0f0h,003h,0f1h,000h	; bc4b  ....'+.0.+0.....
	defb 0f2h,003h,0fdh,002h,0feh,0feh,0fah,00fh,000h,0ffh,0f0h,003h,0f1h,000h,0f2h,004h	; bc5b  ................
	defb 0fdh,001h,0feh,016h,0fah,001h,000h,0ffh,085h,037h,00ch,039h,03bh,037h,039h,00ch	; bc6b  .........7.9;79.
	defb 03bh,040h,00ch,03bh,040h,0fbh,0f0h,004h,0f1h,000h,0f2h,003h,081h,0f2h,008h,0f5h	; bc7b  ;@.;@...........
	defb 000h,002h,0f2h,007h,0f5h,000h,003h,0f2h,006h,0f5h,000h,004h,0f2h,005h,0f5h,000h	; bc8b  ................
	defb 005h,0f2h,004h,0f5h,000h,006h,0f2h,003h,0f5h,000h,007h,087h,0f2h,002h,0f5h,000h	; bc9b  ................
	defb 008h,0f2h,003h,0f5h,000h,007h,0f2h,004h,0f5h,000h,006h,0f2h,005h,0f5h,000h,005h	; bcab  ................
	defb 0f2h,006h,0f5h,000h,004h,0f2h,007h,0f5h,000h,003h,0f2h,008h,0f5h,000h,002h,0f2h	; bcbb  ................
	defb 009h,0f5h,000h,001h,0ffh,0f0h,004h,0f1h,000h,081h,0f2h,004h,0fah,02eh,000h,0f2h	; bccb  ................
	defb 002h,0fah,029h,000h,0f2h,000h,0fah,024h,000h,0f2h,002h,0fah,01fh,000h,0f2h,004h	; bcdb  ..)....$........
	defb 0fah,01ah,000h,0f2h,006h,0fah,015h,000h,0f2h,008h,0fah,010h,000h,0f2h,00ah,0fah	; bceb  ................
	defb 00bh,000h,0f2h,00ch,0fah,006h,000h,0f2h,00eh,0fah,001h,000h,0ffh,0f5h,000h,001h	; bcfb  ................
	defb 0f5h,000h,002h,0f5h,000h,003h,0fbh,0f0h,007h,0f1h,000h,082h,0f2h,002h,049h,047h	; bd0b  ..............IG
	defb 045h,043h,0f2h,004h,041h,03bh,039h,037h,0f2h,006h,035h,033h,031h,02bh,0f2h,008h	; bd1b  EC..A;97..531+..
	defb 029h,027h,025h,023h,0f2h,00ah,021h,01bh,019h,017h,0f2h,00ch,015h,013h,011h,00bh	; bd2b  )'%#..!.........
	defb 0f2h,00eh,009h,007h,005h,003h,0ffh,0f0h,007h,0f1h,000h,08fh,0f2h,002h,0f5h,000h	; bd3b  ................
	defb 003h,0ffh,0f0h,007h,0f1h,000h,080h,0f1h,000h,037h,036h,035h,0f2h,001h,034h,044h	; bd4b  .........765..4D
	defb 054h,0f2h,002h,064h,063h,062h,0f2h,003h,061h,060h,05bh,0f2h,004h,04bh,03bh,02bh	; bd5b  T..dcb..a`[..K;+
	defb 0f2h,008h,02ah,029h,028h,0ffh,0f0h,004h,0f1h,000h,083h,0f2h,002h,020h,027h,032h	; bd6b  ..*)(........ '2
	defb 039h,044h,04bh,0ffh,0f0h,007h,0f1h,000h,080h,0f2h,002h,010h,011h,012h,013h,014h	; bd7b  9DK.............
	defb 015h,016h,017h,018h,019h,01ah,01bh,0ffh,0f0h,000h,0f1h,000h,080h,0f2h,000h,0f8h	; bd8b  ................
	defb 004h,0f5h,000h,01fh,0f5h,000h,01eh,0f9h,0ffh,0f0h,000h,0f1h,000h,0fah,019h,000h	; bd9b  ................
	defb 0ffh,0f0h,000h,0f1h,000h,0fdh,002h,0feh,005h,0fah,00dh,000h,0ffh,0f0h,000h,0f1h	; bdab  ................
	defb 000h,0fdh,001h,0feh,007h,0fah,001h,000h,0ffh,080h,0f2h,000h,023h,034h,023h,034h	; bdbb  ............#4#4
	defb 044h,054h,0f2h,002h,044h,040h,0f2h,004h,038h,034h,0f2h,005h,030h,028h,0f2h,006h	; bdcb  DT..D@..84..0(..
	defb 024h,020h,0f2h,007h,020h,01bh,0f2h,008h,01ah,019h,0f2h,009h,018h,017h,0f2h,00ah	; bddb  $ .. ...........
	defb 016h,015h,0f2h,00bh,014h,013h,0f2h,00ch,012h,011h,0fbh	; bdeb  ...........

; ----------------------------------------------------------------------
; DATOS musica_envolventes: Las 16 envolventes, parejas (cuenta, valor) sin
;   fin: cada una acaba en `FF 00` (255 cuadros con el ultimo valor) y la
;   siguiente empieza detras
;   0xbdf6..0xbf36  (320 bytes)
DATA_musica_envolventes:
	defb 001h,00fh,001h,00eh,001h,00dh,001h,00ch,001h,00bh,001h,00ah,001h,009h,001h,008h	; bdf6  ................
	defb 001h,007h,001h,006h,001h,005h,001h,004h,001h,003h,001h,002h,001h,001h,0ffh,000h	; be06  ................
	defb 001h,00ch,001h,00dh,001h,00eh,0ffh,00fh,004h,00fh,004h,00eh,004h,00dh,004h,00ch	; be16  ................
	defb 005h,00bh,005h,00ah,005h,009h,005h,008h,006h,007h,006h,006h,006h,005h,006h,004h	; be26  ................
	defb 007h,003h,008h,002h,009h,001h,0ffh,000h,00ah,00fh,00ah,00eh,00ah,00dh,00ah,00ch	; be36  ................
	defb 00ah,00bh,00ah,00ah,00ah,009h,00ah,008h,00ah,007h,00ah,006h,00ah,005h,00ah,004h	; be46  ................
	defb 00ah,003h,00ah,002h,00ah,001h,0ffh,000h,001h,00dh,001h,00eh,001h,00fh,001h,00eh	; be56  ................
	defb 002h,00dh,002h,00ch,002h,00bh,002h,00ah,002h,009h,002h,008h,002h,007h,002h,006h	; be66  ................
	defb 002h,005h,002h,004h,002h,003h,002h,002h,002h,001h,0ffh,000h,001h,00dh,001h,00eh	; be76  ................
	defb 001h,00fh,001h,00eh,0ffh,008h,0ffh,000h,002h,00fh,002h,00eh,002h,00dh,002h,00ch	; be86  ................
	defb 002h,00bh,002h,00ah,002h,009h,002h,008h,002h,007h,002h,006h,002h,005h,002h,004h	; be96  ................
	defb 002h,003h,002h,002h,002h,001h,0ffh,000h,0ffh,000h,001h,004h,001h,003h,001h,002h	; bea6  ................
	defb 001h,001h,004h,000h,004h,001h,004h,000h,004h,001h,005h,000h,005h,002h,005h,000h	; beb6  ................
	defb 005h,002h,006h,000h,006h,003h,006h,000h,006h,003h,010h,002h,010h,001h,010h,000h	; bec6  ................
	defb 010h,001h,0ffh,000h,006h,001h,006h,002h,006h,001h,006h,000h,006h,001h,006h,002h	; bed6  ................
	defb 006h,001h,006h,000h,006h,001h,006h,002h,006h,001h,006h,000h,006h,001h,006h,002h	; bee6  ................
	defb 006h,001h,006h,000h,006h,001h,006h,002h,006h,001h,006h,000h,0ffh,000h,00ah,000h	; bef6  ................
	defb 00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h	; bf06  ................
	defb 00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h,00ah,0ffh,00ah,000h	; bf16  ................
	defb 00ah,0ffh,00ah,000h,0ffh,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf26  ................

; ----------------------------------------------------------------------
; DATOS relleno_final: Un C6 y FF hasta el final del banco: relleno, ninguna
;   tabla llega aqui
;   0xbf36..0xc000  (202 bytes)
DATA_relleno_final:
	defb 0c6h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf36  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf46  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf56  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf66  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf76  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf86  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf96  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe6  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff6  ..........
