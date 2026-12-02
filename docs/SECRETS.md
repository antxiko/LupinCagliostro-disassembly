# Secrets

## The passwords in the ROM

In the menu, **PASS WORD START** lets you type a password of up to 10 letters (RETURN ends, BS deletes;
p02:9A01). The game first looks for it among the **11 fixed ones** of the RAM table EB70 (bank 13; p01:63E6):

| password | what it does |
|---|---|
| **AHO** | **reboots the computer** (`jp 0000h`, p01:6438) |
| **BAKA** | also **reboots the computer** |
| **SQRAIQOMGO** | **endless lives**: E1A7 = 1 and p00:41D4 does not take a life away |
| **YPJPMPPMR** | **invincible**: E1A6 = 1 and p02:9916 never takes LIFE |
| SQRPMRGO | start at stage 1 |
| SQRYEPGO | stage 2 |
| SQRYJTRRGO | stage 3 |
| SQRGPITGO | stage 4 |
| SQRGOBRGO | stage 5 |
| SQRDOCGO | stage 6 |
| SQRDRBRMGO | stage 7 |

*Aho* and *baka* are the two commonest Japanese insults: "dummy", "idiot". Typing them reboots the MSX. The two
cheat passwords take you back to the password screen, so they can be combined with a stage one.
`tests/test_contrasena.py` reads the table from the ROM.

## How a password is made

If the password is not in the table, the game decodes it as a **generated password** (p01:64CD), the same kind
it shows after each stage (p01:65EE):

- **Letter 8** is the key, I to O (k = 0-6). It picks one of the 7 permutations in table EBF0, which says which
  field each position holds.
- The fields: the **stage** (P + stage), the **money** (twelve bits: A + the low nibble, D + the next one, F +
  the top one), the **weapon** (U + level; level 3 is the Zantetsuken, already counted as given), random filler
  and the key.
- **Letter 3** is the checksum: I plus the sum of the fields, modulo 16. If it does not match, "MISS !".

`tools/contrasena.py` does the same as the game, and `tests/test_contrasena.py` checks that the cartridge's own
routine, executed, accepts all 49 combinations of stage and key. For instance, to start with **the Zantetsuken
and 999 money**:

| stage | password |
|---|---|
| 1 | QHOARMIIXA |
| 2 | RHPARMIIXA |
| 3 | SHQARMIIXA |
| 4 | THRARMIIXA |
| 5 | UHSARMIIXA |
| 6 | VHTARMIIXA |
| 7 | WHUARMIIXA |

## Others

- **F1** pauses the game: it stops the clock (DE4C), saves the sprites and silences the PSG until F1 again
  (p00:4212).
- **The Zantetsuken does not always appear.** In stage 3 Goemon only shows up one time in four (p01:7637).
- **Do not hurt Clarisse.** If Lupin's weapon touches her, the game is over at once (p02:98C6: DAAF and DAAE).
- **The extra life** comes at 20,000 points and then every 40,000 (p00:5935).
