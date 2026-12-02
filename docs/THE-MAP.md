# The map

Each stage is a **grid of rooms**, each the size of one screen (256×176 dots, 32×22 tiles of 8×8). Leaving
through an edge takes Lupin to the next room in the grid (p00:4E1E, p01:7291). If the grid has no room on
the other side, he dies (p01:72C1).

The maps below are **drawn from the ROM**: every room decompressed and painted with its tiles the way the game
does it (p00:4FD4; `tools/formatos.py`). The room each stage starts in is byte for byte the VRAM the running
game leaves behind (`tests/test_formatos.py`). On each room go its number and its objects, as its list places
them (p00:50F3):

- **A** and **B** (yellow): the two rings of the stage (types 18 and 19).
- **SALIDA** (green): the exit rectangle, used once you have both rings (table A008 of bank 15, p02:9323).
- Red, with its number: the other kinds of object, counted in [Characters and enemies](THE-ENEMIES.html).
- Blue: the room the stage starts in.

Each small picture links to the **real-resolution** one, at 1:1.

## The seven stages

| stage | bank | grid | starts in | ring A | ring B | exit | hook |
|---|---|---|---|---|---|---|---|
| 1 | 6 | 5×3 | room 01 | room 02 | room 00 | room 07 | room 07 (X 18h-58h) |
| 2 | 7 | 6×2 | room 00 | room 04 | room 07 | room 09 | room 09 (X 8Ch-ACh) |
| 3 | 8 | 6×1 | room 01 | room 04 | room 02 | room 04 | room 04 (X 58h-74h) |
| 4 | 8 | 6×1 | room 05 | room 09 | room 05 | room 0A | room 02 (X 08h-28h) |
| 5 | 9 | 5×3 | room 00 | room 03 | room 05 | room 08 | room 08 (X A8h-C0h) and room 06 (X 08h-3Fh) |
| 6 | 10 | 29×2 | room 00 | room 11 | room 03 | room 1E | none |
| 7 | 11 | 3×5 | room 00 | (Clarisse gives them) | | room 1F/20 | room 07 (X 08h-58h) |

*Taken from the stage records (table E4E0, p00:4E8A), the room lists and tables E494 and E49B (where the hook can
be thrown, p01:6B29).*

Stages 3 and 4 share a bank: they are two grids over the same rooms of bank 8. The stage 3 grid begins and ends
with two **passages** (F0h and F1h, with bit 7 set): leaving room 01 through the left takes you to column 5, room
04, and leaving room 04 through the right to column 2, room 01 (p00:4F92). The stage wraps around.

### Stage 1

[![Stage 1](imagenes/fase_1_peq.png)](imagenes/fase_1.png)

### Stage 2

[![Stage 2](imagenes/fase_2_peq.png)](imagenes/fase_2.png)

### Stage 3

[![Stage 3](imagenes/fase_3_peq.png)](imagenes/fase_3.png)

### Stage 4

[![Stage 4](imagenes/fase_4_peq.png)](imagenes/fase_4.png)

### Stage 5

[![Stage 5](imagenes/fase_5_peq.png)](imagenes/fase_5.png)

### Stage 6

Twenty-nine rooms wide, in three strips (the real one, whole):

[![Stage 6, columns 1-10](imagenes/fase_6_peq_1.png)](imagenes/fase_6.png)

[![Stage 6, columns 11-20](imagenes/fase_6_peq_2.png)](imagenes/fase_6.png)

[![Stage 6, columns 21-29](imagenes/fase_6_peq_3.png)](imagenes/fase_6.png)

### Stage 7

[![Stage 7](imagenes/fase_7_peq.png)](imagenes/fase_7.png)

Stage 7 is the clock tower. The Count is in room 07. From the top right of that room (X D4h or more, p01:6BC8) you get out onto the clock
face, which is not in the grid: rooms 1Fh and 20h, whose tiles come from bank 11 and their maps from bank 10
(p00:4FD4). p00:4F27 picks room 20h with the Count already dead and 1Fh otherwise; Clarisse is in both, and music
4 plays. Going back, Lupin enters room 07 at the top right (p01:6BFC).

## How you move on

1. The two rings are in two rooms of the stage. Touching them puts them in the marker (p02:9143, p02:916C).
2. With both, entering the exit room you hear the door (sound 20h), the exit rectangle blinks (p02:935A) and
   opens (p02:92B0).
3. Walking into the exit ends the stage (sound 1Ah, DAB0, p02:9303). If it is high up you reach it with the
   hook: throw it with space within the table's X range and Lupin climbs the rope until he touches something
   (p01:69F4).
4. Stage 7 has no rings to look for. With the Count dead, Clarisse gives you both (p02:9883), and then you leave
   through the clock face.
