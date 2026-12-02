# The game

*Lupin III - Cagliostro no Shiro* is the 1979 film (*The Castle of Cagliostro*) turned into an action game for
the MSX2 by Toho, in its **Toho Cinefile-Soft Library**. Lupin breaks into Count Cagliostro's castle to rescue
Clarisse: seven stages, from the castle to the clock tower, where the Count is waiting.

![The title: Clarisse](imagenes/imagen_0.png) ![The logo](imagenes/imagen_1.png)

*The two title screens, drawn from the ROM: Clarisse (picture 0, bank 12) and the logo (picture 1, bank 4),
which rises up the screen while it is drawn by moving the VDP's vertical scroll (p00:571F).*

## How it plays

| key | what it does | where it is in the code |
|---|---|---|
| cursors or joystick | walk; up and down climb stairs | p00:49E1 reads the keyboard, p01:6E7C the stairs |
| **space** | hit with the weapon; with bullets, shoot | p01:732F, p01:74B4 |
| **GRAPH** | jump (twelve steps along an arc) | p01:707A |
| GRAPH + down | use the bomb, if you have it | p01:7549 |
| space in the right place | throw the hook and climb the rope | p01:6B09 |
| **F1** | pause (stops the clock and the music) | p00:4212 |

With a joystick, button A is space and B is GRAPH.

## The marker

![The marker](imagenes/marcador.png)

- **STAGE** is the stage (1-7) and **LUPIN** the lives. You start with two (p00:40D8). There is one more at
  20,000 points and then every 40,000 (p00:5935), up to 9.
- **LIFE**: health, 30 points (p00:59EA). When it reaches 0 Lupin dies (p00:5A04).
- **CUP**: points kept aside. An item moves them to LIFE (p00:5A77).
- **SCORE**: eight digits, kept as tens of thousands (E163) plus the rest (E165) (p00:58A2).
- The two yellow boxes on the right are **the two rings** of the stage. The white ones are **the bomb** and **the hook**.
- Below them, **the bullets** (6 to start with) and **the money**.

![The marker icons](imagenes/iconos.png)

*The two rings, the hook, the bomb and the empty box, each 2×2 tiles of bank 3 (p02:9143, p02:916C, p00:5D9B,
p00:5DAC).*

## What enemies drop

When it dies, an enemy sometimes drops an item, and half the time nothing (p00:5BA1). The fixed items in the
rooms and the money character also give them. Its class decides what it does (p00:5D24):

| class | what it does |
|---|---|
| 0 / 1 | two / one CUP point |
| 2 | moves the CUP into LIFE |
| 3 | +5 money |
| 4 | Lupin is not hurt for 5 seconds |
| 5-7 | +6 bullets |
| 8 | 9 seconds of E19F: the enemies stand still |
| 9 | one life |
| 10 | 4 seconds in which hits take less |
| 11 | the hook (and 500 points) |
| 12 | the bomb |
| 13 | the weapon back to its first level (with the Zantetsuken, +5 money) |
| 14-16 | Lupin blinks: nothing hurts him |

## How a stage is cleared

In each stage you have to find **the two rings** (objects of types 18 and 19). With both, the exit opens
(p02:925E) and you only have to reach it. In several stages the exit is high up: you get there by **throwing
the hook** in the right room. Between stages the game shows a password to continue (see
[Secrets](SECRETS.html)) and the terrace with Lupin's gang, which grows stage by stage:

![Stage 1](imagenes/imagen_3.png) ![With Lupin](imagenes/imagen_4.png) ![With Zenigata](imagenes/imagen_5.png)

![With Jigen](imagenes/imagen_6.png) ![With Goemon](imagenes/imagen_7.png) ![With Fujiko](imagenes/imagen_8.png)

*Pictures 3 to 8 (p00:5594): the terrace of bank 13 and on top of it, one by one, Lupin, Zenigata, Jigen,
Goemon and Fujiko (banks 13 and 14).*

In stage 3 Goemon may appear and give Lupin his sword, the **Zantetsuken** (see [The texts](THE-TEXTS.html)).
In stage 7, at the top of the clock tower, **the Count** is waiting. With the Count dead, Lupin reaches the
clock face, where **Clarisse** is: she gives him the rings and the exit opens.

## The ending

![The lake](imagenes/imagen_2.png)

Clarisse and Lupin say goodbye in French, and the picture of the lake (picture 2) stays on with the ending
music, twenty palette changes and six sprites slowly rising until space is pressed (p01:61C5). The texts are in
[The texts](THE-TEXTS.html).
