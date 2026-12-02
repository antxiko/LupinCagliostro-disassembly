# El mapa

Cada fase es una **rejilla de habitaciones** del tamaño de una pantalla (256×176 puntos, 32×22 losetas de 8×8).
Al salir por un borde, Lupin pasa a la habitación de al lado en la rejilla (p00:4E1E, p01:7291). Si al otro lado
de la rejilla no hay habitación, muere (p01:72C1).

Los mapas de abajo están **dibujados desde la ROM**: cada habitación descomprimida y pintada con sus losetas como
lo hace el juego (p00:4FD4; `tools/formatos.py`). La habitación con la que se empieza cada fase es byte a byte la
VRAM que deja el juego ejecutado (`tests/test_formatos.py`). Encima de cada habitación va su número y sus objetos,
tal como los pone su lista (p00:50F3):

- **A** y **B** (amarillo): los dos anillos de la fase (tipos 18 y 19).
- **SALIDA** (verde): el rectángulo por el que se sale cuando ya se tienen los dos (tabla A008 del banco 15,
  p02:9323).
- Rojo, con su número: los demás tipos de objeto, que se cuentan en [Personajes y enemigos](LOS-ENEMIGOS.html).
- Azul: la habitación de salida de la fase.

Cada imagen pequeña enlaza la de **resolución real**, a 1:1.

## Las siete fases

| fase | banco | rejilla | sale en | anillo A | anillo B | salida | gancho |
|---|---|---|---|---|---|---|---|
| 1 | 6 | 5×3 | hab. 01 | hab. 02 | hab. 00 | hab. 07 | hab. 07 (X 18h-58h) |
| 2 | 7 | 6×2 | hab. 00 | hab. 04 | hab. 07 | hab. 09 | hab. 09 (X 8Ch-ACh) |
| 3 | 8 | 6×1 | hab. 01 | hab. 04 | hab. 02 | hab. 04 | hab. 04 (X 58h-74h) |
| 4 | 8 | 6×1 | hab. 05 | hab. 09 | hab. 05 | hab. 0A | hab. 02 (X 08h-28h) |
| 5 | 9 | 5×3 | hab. 00 | hab. 03 | hab. 05 | hab. 08 | hab. 08 (X A8h-C0h) y hab. 06 (X 08h-3Fh) |
| 6 | 10 | 29×2 | hab. 00 | hab. 11 | hab. 03 | hab. 1E | no hay |
| 7 | 11 | 3×5 | hab. 00 | (los da Clarisse) | | hab. 1F/20 | hab. 07 (X 08h-58h) |

*Sacado de las fichas de fase (tabla E4E0, p00:4E8A), de las listas de las habitaciones y de las tablas E494 y
E49B (dónde se puede lanzar el gancho, p01:6B29).*

Las fases 3 y 4 comparten banco: son dos rejillas sobre las mismas habitaciones del banco 8. La rejilla de la
fase 3 empieza y acaba en dos **pasos** (F0h y F1h, con el bit 7): salir por la izquierda de la habitación 01
lleva a la columna 5, habitación 04, y por la derecha de la 04 a la columna 2, habitación 01 (p00:4F92). La fase
da la vuelta sobre sí misma.

### Fase 1

[![Fase 1](../imagenes/fase_1_peq.png)](../imagenes/fase_1.png)

### Fase 2

[![Fase 2](../imagenes/fase_2_peq.png)](../imagenes/fase_2.png)

### Fase 3

[![Fase 3](../imagenes/fase_3_peq.png)](../imagenes/fase_3.png)

### Fase 4

[![Fase 4](../imagenes/fase_4_peq.png)](../imagenes/fase_4.png)

### Fase 5

[![Fase 5](../imagenes/fase_5_peq.png)](../imagenes/fase_5.png)

### Fase 6

Veintinueve habitaciones de ancho, en tres tiras (la real, entera):

[![Fase 6, columnas 1-10](../imagenes/fase_6_peq_1.png)](../imagenes/fase_6.png)

[![Fase 6, columnas 11-20](../imagenes/fase_6_peq_2.png)](../imagenes/fase_6.png)

[![Fase 6, columnas 21-29](../imagenes/fase_6_peq_3.png)](../imagenes/fase_6.png)

### Fase 7

[![Fase 7](../imagenes/fase_7_peq.png)](../imagenes/fase_7.png)

La fase 7 es la torre del reloj. En la habitación 07 está el Conde. Desde arriba a la derecha de esa habitación (X D4h o más, p01:6BC8)
se sale a la esfera del reloj, que no está en la rejilla: son las habitaciones 1Fh y 20h, cuyas losetas son del
banco 11 y sus mapas del 10 (p00:4FD4). p00:4F27 elige la 20h con el Conde ya muerto y la 1Fh si no; en las dos
está Clarisse y suena la música 4. Al volver, Lupin entra en la habitación 07 por arriba a la derecha (p01:6BFC).

## Cómo se avanza

1. Los dos anillos están en dos habitaciones de la fase. Al tocarlos van al marcador (p02:9143, p02:916C).
2. Con los dos, al entrar en la habitación de la salida se oye la puerta (sonido 20h), el rectángulo de la
   salida parpadea (p02:935A) y se abre (p02:92B0).
3. Entrando en la salida se acaba la fase (sonido 1Ah, DAB0, p02:9303). Si está en lo alto, se llega con el
   gancho: se lanza con espacio en la franja de X de la tabla y Lupin sube por la cuerda hasta que toca algo
   (p01:69F4).
4. En la fase 7 no hay anillos que buscar. Muerto el Conde, Clarisse da los dos (p02:9883) y luego se sale por la
   esfera del reloj.
