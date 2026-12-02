# Lupin III - Cagliostro no Shiro - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **Lupin III - Cagliostro no Shiro** (ルパン三世 カリオストロの城, "The Castle of
Cagliostro", Toho, 1987) for the MSX2: a 128 KB MegaROM with an 8 KB ASCII mapper.

- `src/cagliostro_p00.asm` ... `p15.asm`: the sixteen banks, commented, rebuilding the ROM byte for byte
  (`make verify`). Every byte explained: 23,395 bytes of code and 107,677 of data, 44.2 % of the instructions
  commented, no routine below 10 %.
- The 7 stages built room by room by the game's own routines; its enemies, the Count and Clarisse played in GIF;
  the 8 songs from its engine, identical to openMSX frame by frame; the texts and the French ending translated;
  every graphic in the ROM.
- The secrets taken from the code: the fixed passwords (two reboot the computer, one makes Lupin invincible) and
  how every password is made.

The website: **https://antxiko.github.io/LupinCagliostro-disassembly/**

## Building it again

The cartridge image is not distributed. Put yours in the root as `cagliostro.rom` (sha1 `e89fc743...`) and run
`make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Toho and its rights holders; Lupin III, to Monkey Punch. The licence in `LICENSE` covers only
the tools, comments, analysis and documentation in this repository. See [LEGAL-NOTICE](LEGAL-NOTICE.md).
