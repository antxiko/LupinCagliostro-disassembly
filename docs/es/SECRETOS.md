# Secretos

## Las contraseñas de la ROM

En el menú, **PASS WORD START** lleva a escribir una contraseña de hasta 10 letras (RETURN acaba, BS borra;
p02:9A01). El juego la busca primero entre las **11 fijas** de la tabla de RAM EB70 (banco 13; p01:63E6):

| contraseña | qué hace |
|---|---|
| **AHO** | **reinicia el ordenador** (`jp 0000h`, p01:6438) |
| **BAKA** | también **reinicia el ordenador** |
| **SQRAIQOMGO** | **vidas sin fin**: E1A7 = 1 y p00:41D4 no resta vidas al morir |
| **YPJPMPPMR** | **invencible**: E1A6 = 1 y p02:9916 no quita nunca LIFE |
| SQRPMRGO | empieza en la fase 1 |
| SQRYEPGO | fase 2 |
| SQRYJTRRGO | fase 3 |
| SQRGPITGO | fase 4 |
| SQRGOBRGO | fase 5 |
| SQRDOCGO | fase 6 |
| SQRDRBRMGO | fase 7 |

*Aho* y *baka* son los dos insultos más corrientes del japonés: «tonto», «idiota». Escribirlos reinicia el MSX.
Las dos de los trucos llevan a la pantalla de contraseña otra vez, así que se pueden juntar con una de fase.
`tests/test_contrasena.py` lee la tabla de la ROM.

## Cómo se fabrica una contraseña

Si la contraseña no está en la tabla, el juego la descifra como **contraseña generada** (p01:64CD), la misma que
enseña al acabar cada fase (p01:65EE):

- La **letra 8** es la clave, de I a O (k = 0-6). Elige una de las 7 permutaciones de la tabla EBF0, que dice qué
  campo lleva cada posición.
- Los campos: la **fase** (P + fase), el **dinero** (doce bits: A + el nibble bajo, D + el siguiente, F + el
  alto), el **arma** (U + nivel; el nivel 3 es la Zantetsuken, y ya cuenta como dada), relleno al azar y la clave.
- La **letra 3** es la comprobación: I más la suma de los campos, módulo 16. Si no cuadra, «MISS !».

`tools/contrasena.py` hace lo mismo que el juego, y `tests/test_contrasena.py` comprueba que la rutina del propio
cartucho, ejecutada, acepta las 49 combinaciones de fase y clave. Por ejemplo, para empezar con **la Zantetsuken y
999 de dinero**:

| fase | contraseña |
|---|---|
| 1 | QHOARMIIXA |
| 2 | RHPARMIIXA |
| 3 | SHQARMIIXA |
| 4 | THRARMIIXA |
| 5 | UHSARMIIXA |
| 6 | VHTARMIIXA |
| 7 | WHUARMIIXA |

## Otros

- **F1** pausa el juego: para el reloj (DE4C), guarda los sprites y calla el PSG hasta otro F1 (p00:4212).
- **La Zantetsuken no sale siempre.** En la fase 3, Goemon solo aparece una vez de cada cuatro (p01:7637).
- **No hieras a Clarisse.** Si el arma de Lupin la toca, la partida acaba en el acto (p02:98C6: DAAF y DAAE).
- **La vida extra** llega a los 20.000 puntos y después cada 40.000 (p00:5935).
