# Characters and enemies

Everything in a room apart from the scenery comes from its **list** (p00:50F3): one 3-byte record per object,
each with its **type** (0-29) and two bytes, usually its position (E the Y, D the X). On entering, p00:51CF
dispatches each record through the 30-type table at p00:51D2. Almost all of them queue their **task**, which
moves it frame by frame from the task queue (see [Under the hood](UNDER-THE-HOOD.html)).

## Played

The GIFs are the cartridge **run in our emulator** (`tools/gif_juego.py`): the stage is entered the way the game
itself does it, with the starting room swapped for the one we want to see (the stage record in RAM), and with
E1A6 = 1, the same thing the invincibility password sets, so that Lupin can stand still. Six seconds of each
room, one frame in three.

| | |
|---|---|
| ![](imagenes/sala_f1_h7.gif) | **Stage 1, room 07**: a guard (type 1) comes out of the door. The stage exit is here. |
| ![](imagenes/sala_f1_h4.gif) | **Stage 1, room 04**: type 4, and type 22, a fixed item. |
| ![](imagenes/sala_f1_h5.gif) | **Stage 1, room 05**: the money character (type 28), who comes out when Lupin stands still on the ground. |
| ![](imagenes/sala_f2_h1.gif) | **Stage 2, room 01**: type 2, a man in black who walks; the ceiling traps (type 14). |
| ![](imagenes/sala_f2_h0.gif) | **Stage 2, room 00**: type 3, who does not fall off edges and turns towards Lupin. |
| ![](imagenes/sala_f2_h7.gif) | **Stage 2, room 07**: the zigzag flyers (types 5 and 29). |
| ![](imagenes/sala_f3_h1.gif) | **Stage 3, room 01**: the rising column (type 17), which carries Lupin off if it touches him. |
| ![](imagenes/sala_f3_h3.gif) | **Stage 3, room 03**: type 8, who jumps at Lupin. |
| ![](imagenes/sala_f4_h6.gif) | **Stage 4, room 06**: the ones that run over floors and walls (type 7) and types 6 and 21. |
| ![](imagenes/sala_f4_h7.gif) | **Stage 4, room 07**: type 23, who peeps out now and then. |
| ![](imagenes/sala_f4_h5.gif) | **Stage 4, room 05**: type 16. |
| ![](imagenes/sala_f6_h4.gif) | **Stage 6, room 04**: type 9, who rises from below and walks. |
| ![](imagenes/sala_f6_h9.gif) | **Stage 6, room 09**: what falls from the ceiling (type 11), and after it the big one (type 10). |
| ![](imagenes/sala_f7_h6.gif) | **Stage 7, room 06**: the clock tower, with type 10. |
| ![](imagenes/sala_f7_h7.gif) | **Stage 7, room 07**: **the Count** (type 12). |
| ![](imagenes/sala_f7_h20.gif) | **Stage 7, room 20h**: **Clarisse** (type 13) on the clock face. |

## The 30 types

| type | task | what it is, what it does | takes, points |
|---|---|---|---|
| 0 | p02:8E86 | not visible: a wait every frame, longer the higher byte D (the room runs slower) | |
| 1 | p01:7661 | a guard who comes out of a door, stands still and then walks | 12 damage, 300 |
| 2 | p01:78CE | walks on the ground; comes out of one of its two places if Lupin is far | 4 damage, 200 |
| 3 | p01:7A86 | walks and does not fall off edges; sometimes turns towards Lupin | 4 damage, 200 |
| 4 | p01:7B98 | walks over floors and walls; level with Lupin it waves its arms | 5 hits, 200 |
| 5 | p01:7D67 | flies in a zigzag towards Lupin; in stage 3 it comes out of a hole in the wall | 1 hit, 100 |
| 6 | p02:810E | walks and shoots | 4 damage, 200 |
| 7 | p02:83AF | runs over floors and walls with little hops | 1 hit, 100 |
| 8 | p02:865A | walks towards Lupin and jumps; in stage 7 it shoots | 300 |
| 9 | p02:897B | rises from below and walks | 3 damage, 100 |
| 10 | p02:865A | the big one: like 8, it takes more | 8 damage, 300 |
| 11 | p02:8B26 | something falls from the ceiling at a random X; when it lands the big one appears | |
| 12 | p02:8BFF | **the Count**: 12 sprites, walks, stops, shoots | 36 hits, 5,000 |
| 13 | p02:985C | **Clarisse**: gives the two rings; hurting her ends the game | |
| 14 | p02:9589 | the ceiling traps: passing certain columns, something falls and splits in two | |
| 15, 20, 22, 24 | p02:9204, 91B9, 91DE, 922A | fixed items: touching them drops bullets, the hook or the bomb, CUP into LIFE... | 50 |
| 16 | p02:93C7 | crosses the room at a varying speed | |
| 17 | p02:8EBF | a five-piece column that rises; if it touches Lupin it carries him off | |
| 18, 19 | p02:9143, 916C | **the two rings** of the stage | |
| 21 | p02:949A | two pieces that walk and fall when the ground ends | |
| 23 | p02:97E8 | peeps out now and then in two fixed places | |
| 25 | p02:9007 | marks in five rooms of stage 2: with all five, E1C9 | |
| 26 | p02:90B5 | the room's points (the F0h tiles of the map): CUP | 50 |
| 27 | p02:925E | the stage exit | |
| 28 | p02:8000 | the money character: with 30, gives an item; with no money, takes CUP | |
| 29 | p01:7EF2 | like 5, but only with E1CD set (a ring picked up or the Count dead) | 1 hit, 100 |

*The damage each one takes: every hit adds 1, 2, 3 or 4 depending on the weapon (p01:7A3A, p01:786B) and the
bomb kills them. The hits and points, from their tasks (the calls to p00:58A2 with their A: 1 = 50, 2 = 100,
3 = 200, 4 = 300, 6 = 5,000). Lupin's bullet (p02:85CB) and the enemies' shots (p02:81CA, p02:84F0) are separate
tasks.*
