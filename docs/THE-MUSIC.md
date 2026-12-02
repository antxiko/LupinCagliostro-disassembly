# The music

The eight songs, **played by the cartridge's own engine**: `tools/musica.py` runs its code (bank 2, with the
songs of bank 15) in our emulator and records what it writes to the PSG frame by frame. `tools/lanza_psg.ps1`
records the same thing in openMSX with the real game and `tools/coteja_psg.py` compares them: **0 different
frames in all eight** (25,734 frames; `tests/test_musica.py`).

| | song | where it plays | length |
|---|---|---|---|
| <audio controls src="musica/00-fase-7.mp3"></audio> | Stage 7 | p00:436E | 9.6 s and starts again |
| <audio controls src="musica/01-titulo.mp3"></audio> | Title | p00:5E3D, with Clarisse | 48.2 s, once |
| <audio controls src="musica/02-fases-3-y-4.mp3"></audio> | Stages 3 and 4 | p00:42E7, p00:4309; and after the Zantetsuken (p01:765B) | 52.7 s, loops back to 3.4 s |
| <audio controls src="musica/03-fases-1-2-5-6.mp3"></audio> | Stages 1, 2, 5 and 6 | p00:42CA, p00:432E, p00:4353 | 31.8 s, loops back to 1.9 s |
| <audio controls src="musica/04-habitacion-1F.mp3"></audio> | The clock face | p00:4F2A, entering where Clarisse is | 48.2 s (never repeats whole: see below) |
| <audio controls src="musica/05-final.mp3"></audio> | The ending | p01:6261, the lake | 219 s |
| <audio controls src="musica/06-entre-fases.mp3"></audio> | Between stages | p01:6483, starting from a password | 12.8 s, once |
| <audio controls src="musica/07-game-over.mp3"></audio> | GAME OVER | p01:61AF | 6.4 s, once |

The stage songs come from each stage's table (p00:42AF-4372, A at p00:436F). The others, from the calls to
p00:45BE with a fixed A.

## The engine

- **Eight voices** of 22h bytes (from F20F), two per PSG channel. The odd voices are the music (channels 80h-82h
  of the songs) and the even ones the sound effects (p02:9F27). Effects are served first and cover the music on
  their channel while they sound (F20E: the channel already written in that frame). The fourth effects channel
  is the noise, on the PSG's channel C.
- Each byte of a voice is dispatched by its three top bits (p02:9C43, table p02:9D59): **00-7F note** (octave in
  bits 4-6, note 0-11 in the low nibble, 12-15 rest), **80-DF length** (32 lengths at B054), **E0-FF command**
  (16, table p02:9DCA). The commands: volume and pitch envelope (E0, E1), lower volume (E2), PSG envelope (E3,
  E4), period and length by hand (E5, E6), portamento (E7), loops (E8, E9), call and return (EA, EB), jump (EC),
  detune (ED), transpose (EE) and end (EF).
- 38 entries in the song table (bank 15, B008): 0-9 are music and 10-37 sound effects. Songs 8 and 9 have the
  same list as 7, and no `ld a,N / call 45BE` asks for them (see [Curiosities](CURIOSITIES.html)).
- 16 envelopes (BDF6-BF36): (count, value) pairs that end in `FF 00`.

The whole format is in `tools/formatos.py` (`cancion` and `voz` walk each voice like the engine) and commented in
the bank 2 listing (p02:9B87-9FFD).
