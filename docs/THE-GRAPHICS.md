# The graphics

Every drawing in the cartridge, **taken from the ROM** with the decoded formats (`tools/formatos.py`,
`tools/imagenes.py`, `tools/graficos.py`). None is a screenshot. Each one comes with the routine that draws or
loads it.

## The nine pictures

An RLE that writes straight into SCREEN 5 VRAM (p00:5613): F0 ends; E0, B0 and A0 continue in banks 13, 14 and
15; `00 n v` is v n times; `01-0F v`, v that many times; any other byte, itself. p00:5594 picks the picture.

| picture | bank | | who draws it |
|---|---|---|---|
| 0, Clarisse | 12 (and 13) | ![](imagenes/imagen_0.png) | p00:5E3A, on the title |
| 1, the logo | 4 | ![](imagenes/imagen_1.png) | p00:571F (rising) and p00:5E63 (in the menu) |
| 2, the lake | 5 (and 15) | ![](imagenes/imagen_2.png) | p01:625B, the ending |
| 3-8, the terrace and the gang | 13 and 14 | ![](imagenes/imagen_8.png) | p01:6480, between stages |

Pictures 0 and 2 fill the whole screen and carry an F0 after them that the game never reads: it stops when the
rectangle is full (p00:5660).

## The sprites

Nineteen sprite sets in table E6F0 (bank 13, B970), each with its bank and its record. The record holds a word
to the 16×16 patterns and one per pattern to its colours: an RLE of two flag bytes, where each flag set to 1
brings a new colour for its line (p00:4BC6). An MSX2 figure is several sprites on top of each other: the
outline, the skin, the clothes. Below, each pattern with its colour, enlarged ×3, with the palette of the stage
that uses it (each sheet links the real-resolution one, at 1:1):

| set | bank | patterns | what it is | who loads it |  |
|---|---|---|---|---|---|
| 0 | 3 | 67 | Lupin | p00:41AB (load, mirrored), p00:4ABA from all his routines | [![](imagenes/sprites_juego_0_x3.png)](imagenes/sprites_juego_0.png) |
| 1 | 3 | 21 | the guard (type 1) | stages 1 and 5 (p00:43D1) | [![](imagenes/sprites_juego_1_x3.png)](imagenes/sprites_juego_1.png) |
| 2 | 3 | 11 | the man in black (type 2) | stages 2 and 5 (p00:431A) | [![](imagenes/sprites_juego_2_x3.png)](imagenes/sprites_juego_2.png) |
| 3 | 3 | 5 | type 3 | stages 2 and 5 (p00:4324) | [![](imagenes/sprites_juego_3_x3.png)](imagenes/sprites_juego_3.png) |
| 4 | 3 | 17 | type 4 | stage 1 (p00:42BB) | [![](imagenes/sprites_juego_4_x3.png)](imagenes/sprites_juego_4.png) |
| 5 | 3 | 4 | the flyers (types 5 and 29) | p01:7DDB, p01:7F32 | [![](imagenes/sprites_juego_5_x3.png)](imagenes/sprites_juego_5.png) |
| 6 | 4 | 17 | type 6 and its shots | stage 4 (p00:42F5) | [![](imagenes/sprites_juego_6_x3.png)](imagenes/sprites_juego_6.png) |
| 7 | 3 | 6 | type 7 | stage 4 (p00:42FF) | [![](imagenes/sprites_juego_7_x3.png)](imagenes/sprites_juego_7.png) |
| 8 | 3 | 10 | types 8 and 10 and the Count's shot | stages 3, 6 and 7 (p00:43C6) | [![](imagenes/sprites_juego_8_x3.png)](imagenes/sprites_juego_8.png) |
| 9 | 3 | 8 | type 9 | stage 6 (p00:433F) | [![](imagenes/sprites_juego_9_x3.png)](imagenes/sprites_juego_9.png) |
| 10 | 4 | 8 | what falls from the ceiling (type 11) | p02:8B60 | [![](imagenes/sprites_juego_10_x3.png)](imagenes/sprites_juego_10.png) |
| 11 | 4 | 28 | the Count (type 12) | stage 7 (p00:4361) | [![](imagenes/sprites_juego_11_x3.png)](imagenes/sprites_juego_11.png) |
| 12 | 4 | 5 | Clarisse (type 13) | p02:9873 | [![](imagenes/sprites_juego_12_x3.png)](imagenes/sprites_juego_12.png) |
| 13 | 4 | 4 | Goemon | the Zantetsuken scene (p00:5FA1) | [![](imagenes/sprites_juego_13_x3.png)](imagenes/sprites_juego_13.png) |
| 14 | 4 | 10 | the money character (type 28); 15 is the same record | p02:8063 | [![](imagenes/sprites_juego_14_x3.png)](imagenes/sprites_juego_14.png) |
| 16 | 4 | 26 | the dropped items (one frame per class) and the pause sign | p00:5C64, p00:4252 | [![](imagenes/sprites_juego_16_x3.png)](imagenes/sprites_juego_16.png) |
| 17 | 4 | 21 | sparkles, columns, traps, the exit door... | p00:5C14, p02:8F3E, p02:937D... | [![](imagenes/sprites_juego_17_x3.png)](imagenes/sprites_juego_17.png) |
| 18 | 4 | 6 | the six sprites of the ending | p01:62B3 | [![](imagenes/sprites_juego_18_x3.png)](imagenes/sprites_juego_18.png) |

p00:4BFB copies the patterns to RAM **mirrored** (each byte reversed, and the right column first), to draw
facing the other way. With bit 7 of the frame, p00:4ABA takes the patterns from that copy.

### Lupin, put together

The 28 frames of Lupin's frame list (RAM E73C, 4 patterns per frame), assembled the way p00:43DC places them:
two patterns on top of each other above and two below.

[![Lupin's frames](imagenes/lupin_cuadros_x3.png)](imagenes/lupin_cuadros.png)

## The tiles

8×8 tiles (32 bytes, two dots per byte). Each stage has its own in its bank (A000); p00:4559 draws them.

| stage | bank | tiles |
|---|---|---|
| 1 | 6 | ![](imagenes/losetas_banco_6.png) |
| 2 | 7 | ![](imagenes/losetas_banco_7.png) |
| 3 and 4 | 8 | ![](imagenes/losetas_banco_8.png) |
| 5 | 9 | ![](imagenes/losetas_banco_9.png) |
| 6 | 10 | ![](imagenes/losetas_banco_10.png) |
| 7 | 11 | ![](imagenes/losetas_banco_11.png) |

**The 88 of the marker** (bank 3, from A014; p00:5998): letters, digits, signs, icons and frames. Every text is
written with them.

![The marker tiles](imagenes/losetas_marcador.png)

**The ones of the password screen** (bank 13, A006; p01:6623) and **the 12 of bank 15** (A002), a picture 3 rows
of 4 in the Zantetsuken scene (p00:5F24):

![The bank 13 ones](imagenes/losetas_EC90.png) ![The bank 15 ones](imagenes/losetas_5F24.png)
