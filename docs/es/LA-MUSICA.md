# La música

Las ocho músicas, **tocadas por el motor del propio cartucho**: `tools/musica.py` ejecuta su código (el banco 2,
con las canciones del banco 15) en nuestro emulador y apunta lo que escribe en el PSG cuadro a cuadro.
`tools/lanza_psg.ps1` graba lo mismo en openMSX con el juego de verdad y `tools/coteja_psg.py` lo compara:
**0 cuadros distintos en las ocho** (25.734 cuadros; `tests/test_musica.py`).

| | música | dónde suena | duración |
|---|---|---|---|
| <audio controls src="../musica/00-fase-7.mp3"></audio> | La fase 7 | p00:436E | 9,6 s y vuelve a empezar |
| <audio controls src="../musica/01-titulo.mp3"></audio> | El título | p00:5E3D, con Clarisse | 48,2 s, una vez |
| <audio controls src="../musica/02-fases-3-y-4.mp3"></audio> | Las fases 3 y 4 | p00:42E7, p00:4309; y tras la Zantetsuken (p01:765B) | 52,7 s, vuelve al 3,4 s |
| <audio controls src="../musica/03-fases-1-2-5-6.mp3"></audio> | Las fases 1, 2, 5 y 6 | p00:42CA, p00:432E, p00:4353 | 31,8 s, vuelve al 1,9 s |
| <audio controls src="../musica/04-habitacion-1F.mp3"></audio> | La esfera del reloj | p00:4F2A, al entrar con Clarisse | 48,2 s (no se repite entera: ver abajo) |
| <audio controls src="../musica/05-final.mp3"></audio> | El final | p01:6261, el lago | 219 s |
| <audio controls src="../musica/06-entre-fases.mp3"></audio> | Entre fases | p01:6483, al empezar con contraseña | 12,8 s, una vez |
| <audio controls src="../musica/07-game-over.mp3"></audio> | GAME OVER | p01:61AF | 6,4 s, una vez |

Las músicas de las fases salen de la tabla de cada fase (p00:42AF-4372, A en p00:436F). Las demás, de las
llamadas a p00:45BE con A fija.

## El motor

- **Ocho voces** de 22h bytes (desde F20F), dos por canal del PSG. Las voces impares son la música (los canales
  80h-82h de las canciones) y las pares los efectos (p02:9F27). Los efectos se atienden antes y tapan a la
  música en su canal mientras suenan (F20E: el canal ya escrito en ese cuadro). El cuarto canal de los efectos es
  el ruido, sobre el canal C del PSG.
- Cada byte de una voz se despacha por sus tres bits altos (p02:9C43, tabla p02:9D59): **00-7F nota** (octava en
  los bits 4-6, nota 0-11 en el nibble bajo, 12-15 silencio), **80-DF duración** (32 duraciones en B054), **E0-FF
  orden** (16, tabla p02:9DCA). Las órdenes: envolvente de volumen y de tono (E0, E1), bajar volumen (E2),
  envolvente del PSG (E3, E4), periodo y duración a mano (E5, E6), portamento (E7), bucles (E8, E9), llamada y
  vuelta (EA, EB), salto (EC), desafinación (ED), transposición (EE) y fin (EF).
- 38 entradas en la tabla de canciones (banco 15, B008): las 0-9 son músicas y las 10-37 efectos. Las 8 y 9
  tienen la misma lista que la 7, y ningún `ld a,N / call 45BE` las pide (ver [Curiosidades](CURIOSIDADES.html)).
- 16 envolventes (BDF6-BF36): parejas (cuenta, valor) que acaban en `FF 00`.

El formato entero está en `tools/formatos.py` (`cancion` y `voz` recorren cada voz como el motor) y comentado
en el listado del banco 2 (p02:9B87-9FFD).
