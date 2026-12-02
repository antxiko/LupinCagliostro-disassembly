# The texts

The texts are not ASCII letters: they are **tile numbers** into the 88 tiles of the marker (bank 3), which
p00:5874 paints one by one. Tile 01h is A and so on up to 1Ah (Z), 1Bh to 24h are the digits, and a few more
tiles hold punctuation and the five katakana of the copyright. The whole table is in `tools/formatos.py`
(GLIFO), taken from the tile sheet in [The graphics](THE-GRAPHICS.html).

## On the screens

| text | where | who paints it |
|---|---|---|
| TOHO CINEFILE-SOFT LIBRARY / PRESENTS | RAM EAE0, EB00 (bank 13) | p00:5DFB, at power-on |
| (c)モンキ-パンチ・TMS・YTV・NTV | EC68 | p00:57B2, under the logo |
| PLEASE GAME SELECT / GAME START / PASS WORD START | EB18, EB30, EB40 | p00:5E70, the menu |
| PASS WORD - | EBDE and EC38 | p01:6356 (typing it) and p01:6651 (after a stage) |
| MISS ! | p00:499B | p01:64B9, wrong password |
| GAME OVER / HI SCORE - / SCORE - | EB50, EC80 | p01:6176 |
| STAGE- LUPIN- LIFE / SCORE- CUP | E8B0 (the whole marker, 32×4 tiles) | p00:46E3 |

The copyright reads モンキ-パンチ (Monkey Punch, Lupin's creator), with the dash tile as the long vowel: those five
katakana (モ ン キ パ チ) are the only ones among the marker tiles.

## Goemon and the Zantetsuken

In stage 3, one time in four when Lupin leaves room 04 carried by the second of its rising columns (type 17;
p01:6E51 calls p01:7637), Goemon appears and gives Lupin his sword.
The text (bank 15, A00E; six lines with their place in A016) comes out letter by letter (p01:6048):

> I WILL GIVE YOU
> MY "ZANTETSUKEN"
> THIS IS MORE POWERFUL
> THAN YOUR SWORD.
> GO FIGHT, LUPIN !
> GOOD LUCK !

From then on E1C7 = 3, the best weapon.

## The ending, in French

The ending texts (bank 15, A004; 6Ah bytes that p01:61D3 copies to DB42) come out one at a time, each with a
colour fade (p01:61C5):

| in the ROM | translation |
|---|---|
| "MERCI BEAUCOUP, LUPIN" | "Thank you very much, Lupin" |
| "RIEN DE SERVICE" | (home-made French for "you're welcome", "at your service") |
| "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO" | "Lupin, do you see the treasure of Cagliostro's castle?" |
| "M,M,M ........" | "Mmm..." |

The lake (picture 2) follows. **Cagliostro** is spelt **CALIOSTRO** in the ROM, without the G (see
[Curiosities](CURIOSITIES.html)).
