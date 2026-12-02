# Curiosities

## The bugs

What the cartridge gets wrong, measured.

### Extra patterns, read from whatever follows

Two stages load into RAM more patterns than their sprite set has. p00:43C6 asks for 13 of set 8, which has 10,
and p00:4361 asks for 30 of set 11, which has 28. The extra ones are the first bytes of whatever follows in the
ROM.

### A song that drifts

Song 4, the clock-face one, has three voices that loop at different rates: voice 5 every **2,880** frames and
voices 1 and 3 every **2,890** (measured with each voice's state in `tools/musica.py`). Each loop they drift ten
more frames apart, and the whole song never lines up again. The MP3 holds one loop.

### CALIOSTRO, without the G

The ending reads "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU **CALIOSTRO**": the G is missing. And "RIEN DE SERVICE"
is not real French: it mixes *de rien* ("you're welcome") with *à votre service* ("at your service").

## Two songs nobody asks for

The song table has 38 entries. Songs 8 and 9 point to the same list as 7 (GAME OVER, B0DA), and no call to
p00:45BE asks for them: those with a fixed A do not, and the stage music only ever sets 0, 2 or 3 (p00:436F). Nor
are effects 13, 30, 34 and 36 asked for that way.

## A bank written over another

The last 956 bytes of bank 11 (BC44-BFFF) are **a copy of what bank 10 holds at the same addresses**: 955 of 956
bytes equal. They are the lists of its rooms 05-1F and its padding. Bank 11 was built on top of bank 10's image
and this stayed behind its own data. No word of its directory and no operand in the code points there.

Banks 5, 7 and 14 also carry something after the last thing they use: pieces shaped like the RLE of a picture or
of a list. They are not a copy of any other bank and nothing points to them.

## The F0s that are never read

Pictures end in F0. But the ones that fill the whole screen (Clarisse and the lake) never reach it: the
decompressor stops when the rectangle is full (p00:5660). The F0 is there, at p13:A138 and p15:ACB4.

## A box nobody fills

The marker has five boxes. The two yellow ones on the right are the rings and the two white ones the bomb and
the hook. The yellow one on the left (0848h) is drawn by none of the marker routines: no operand points to it.

## Leftover code

After the `jp 0000h` with which AHO and BAKA reboot the computer (p01:6438) there is a `jp 649Bh`, the start of
the game, that nothing reaches. There are eight more leftovers like that in the three code banks (one more entry into an animation, another
wait, an `ld a,(nnnn)` cut off by the end of bank 2...): the cartridge trace has no unresolved
jumps, so no path of the program goes through them (the `resto_*` zones of the listing).

## The BIOS font

All texts are drawn with the cartridge's own tiles, except one: **the letters of the password**. Those it copies
from the MSX BIOS font (CGPNT, F920) and draws dot by dot (p02:9AAF).

## Clarisse off the map

The two clock-face rooms (1Fh and 20h), where Clarisse is, are in no grid: you get there through a jump written
in Lupin's code (p01:6BC8, p00:4F27). Their maps are in bank 10 (stage 6's) and their tiles in bank 11 (stage
7's).
