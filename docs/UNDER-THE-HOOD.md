# Under the hood

## Rebuilding the ROM

Sixteen listings, one per 8 KB bank (`src/cagliostro_p00.asm` ... `p15`), which `make verify` assembles with
pasmo and compares byte for byte with the ROM. Every byte is traced code or lies in a named data range
(`make sanity`: 0 unexplained). The hand-written notes are in `src/pNN.notes`; `tools/zonas.py` adds the data
ranges that come from the cartridge's own tables (bank directories, lists, maps, pictures).

## The mapper

128 KB MegaROM with an **8 KB ASCII** mapper: four windows, at 4000h, 6000h, 8000h and A000h. INIT (p00:4048)
puts banks 0, 1 and 2 in the first three and there they stay: that is all the code. The other thirteen are data
and take turns at A000h (p00:45DA, which keeps the bank in E1A4); p00:45CF puts in bank 15, the one with the
common tables, and p00:45D3 restores the previous one.

## The interrupt

INIT hooks the routine at p00:4010 into H.TIMI. C183 says what it does each frame: 0 nothing, 1 everything
(music, clock, keyboard and sprites) and 2 only the music, which is what it sets while drawing a room
(p00:507D) so that the music does not stop.

## The task queue

Everything that moves is a **task**: an address in a 256-word queue at DF53, with its read pointer at DA59 and
its write pointer at DA5B. p00:4A98 queues one; p00:419B takes the next one and jumps to it (`jp (hl)`). Each task
takes one step and, if still alive, puts itself back in the queue (type 0's does so at p02:8EB7). The 30 object types of the rooms are
tasks like that (see [Characters and enemies](THE-ENEMIES.html)).

## The formats

The RLE pictures (p00:5613) with their palettes, the sprite sets (table E6F0), the records of the seven stages
(E4E0), the RLE room maps with their tiles (p00:4FD4), the object lists (p00:50F3), the texts as tile numbers and
the music (song table at B008): all in `tools/formatos.py` and `tools/musica.py`, checked against the running
game:

- stage 1's starting room, drawn from the ROM, is **byte for byte** the VRAM the game leaves at p00:50D2
  (`tests/test_formatos.py`);
- Lupin's 67 patterns that p00:4BFB leaves in RAM (mirrored) and the texts p00:5874 paints are what the decoders
  read (`tests/test_ejecutado.py`);
- the passwords `tools/contrasena.py` generates are accepted by the game's own routine (p01:64CD) run: 49 of
  49, and one changed letter gives an error (`tests/test_contrasena.py`);
- the PSG of the 8 songs, frame by frame, is openMSX's (Sony HB-F900): **0 different writes**
  (`tests/test_musica.py`).

## The tools

`tools/lupin.py` runs the cartridge (Z80, V9938, interrupt and BIOS in Python) with the ASCII8 mapper, and
reaches the game by following the menu code (p00:493E, p00:5E97), not by pressing keys blindly. With it the GIFs
(`gif_juego.py`) and the music (`musica.py`) are recorded, the latter checked against openMSX
(`lanza_psg.ps1`, `coteja_psg.py`). The pictures and graphics sheets are drawn from the ROM (`imagenes.py`,
`graficos.py`).

    make            # listing, verify, sanity and tests
    make imagenes   # the web's pictures, GIFs and MP3s
    make web        # the web, built with Jekyll and its links checked
