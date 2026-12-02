# Los gráficos

Todos los dibujos del cartucho, **sacados de la ROM** con los formatos descifrados (`tools/formatos.py`,
`tools/imagenes.py`, `tools/graficos.py`). Ninguno es una captura. Cada uno va con la rutina que lo pinta o lo
carga.

## Las nueve imágenes

Un RLE que escribe directamente en la VRAM de SCREEN 5 (p00:5613): F0 acaba; E0, B0 y A0 siguen en los bancos
13, 14 y 15; `00 n v` es n veces v; `01-0F v`, tantas veces v; cualquier otro byte, él mismo. p00:5594 elige la
imagen.

| imagen | banco | | quién la pinta |
|---|---|---|---|
| 0, Clarisse | 12 (y 13) | ![](../imagenes/imagen_0.png) | p00:5E3A, en el título |
| 1, el logotipo | 4 | ![](../imagenes/imagen_1.png) | p00:571F (subiendo) y p00:5E63 (en el menú) |
| 2, el lago | 5 (y 15) | ![](../imagenes/imagen_2.png) | p01:625B, el final |
| 3-8, la terraza y la banda | 13 y 14 | ![](../imagenes/imagen_8.png) | p01:6480, entre fases |

Las imágenes 0 y 2 llenan la pantalla entera y llevan detrás un F0 que el juego no llega a leer: acaba al llenar
el rectángulo (p00:5660).

## Los sprites

Diecinueve juegos de sprites en la tabla E6F0 (banco 13, B970), con su banco y su ficha. La ficha lleva una
palabra a los patrones de 16×16 y una por patrón a sus colores: un RLE de dos bytes de banderas, en el que cada
bandera a 1 trae un color nuevo para su línea (p00:4BC6). Un dibujo del MSX2 son varios sprites superpuestos: el
contorno, la piel, la ropa. Abajo, cada patrón con su color, ampliado ×3, con la paleta de la fase que lo usa
(cada hoja enlaza la de resolución real, a 1:1):

| juego | banco | patrones | qué es | quién lo carga |  |
|---|---|---|---|---|---|
| 0 | 3 | 67 | Lupin | p00:41AB (carga, espejados), p00:4ABA desde todas sus rutinas | [![](../imagenes/sprites_juego_0_x3.png)](../imagenes/sprites_juego_0.png) |
| 1 | 3 | 21 | el guardia (tipo 1) | fases 1 y 5 (p00:43D1) | [![](../imagenes/sprites_juego_1_x3.png)](../imagenes/sprites_juego_1.png) |
| 2 | 3 | 11 | el hombre de negro (tipo 2) | fases 2 y 5 (p00:431A) | [![](../imagenes/sprites_juego_2_x3.png)](../imagenes/sprites_juego_2.png) |
| 3 | 3 | 5 | tipo 3 | fases 2 y 5 (p00:4324) | [![](../imagenes/sprites_juego_3_x3.png)](../imagenes/sprites_juego_3.png) |
| 4 | 3 | 17 | tipo 4 | fase 1 (p00:42BB) | [![](../imagenes/sprites_juego_4_x3.png)](../imagenes/sprites_juego_4.png) |
| 5 | 3 | 4 | los que vuelan (tipos 5 y 29) | p01:7DDB, p01:7F32 | [![](../imagenes/sprites_juego_5_x3.png)](../imagenes/sprites_juego_5.png) |
| 6 | 4 | 17 | tipo 6 y sus disparos | fase 4 (p00:42F5) | [![](../imagenes/sprites_juego_6_x3.png)](../imagenes/sprites_juego_6.png) |
| 7 | 3 | 6 | tipo 7 | fase 4 (p00:42FF) | [![](../imagenes/sprites_juego_7_x3.png)](../imagenes/sprites_juego_7.png) |
| 8 | 3 | 10 | tipos 8 y 10 y el disparo del Conde | fases 3, 6 y 7 (p00:43C6) | [![](../imagenes/sprites_juego_8_x3.png)](../imagenes/sprites_juego_8.png) |
| 9 | 3 | 8 | tipo 9 | fase 6 (p00:433F) | [![](../imagenes/sprites_juego_9_x3.png)](../imagenes/sprites_juego_9.png) |
| 10 | 4 | 8 | lo que cae del techo (tipo 11) | p02:8B60 | [![](../imagenes/sprites_juego_10_x3.png)](../imagenes/sprites_juego_10.png) |
| 11 | 4 | 28 | el Conde (tipo 12) | fase 7 (p00:4361) | [![](../imagenes/sprites_juego_11_x3.png)](../imagenes/sprites_juego_11.png) |
| 12 | 4 | 5 | Clarisse (tipo 13) | p02:9873 | [![](../imagenes/sprites_juego_12_x3.png)](../imagenes/sprites_juego_12.png) |
| 13 | 4 | 4 | Goemon | la escena de la Zantetsuken (p00:5FA1) | [![](../imagenes/sprites_juego_13_x3.png)](../imagenes/sprites_juego_13.png) |
| 14 | 4 | 10 | el personaje del dinero (tipo 28); el 15 es la misma ficha | p02:8063 | [![](../imagenes/sprites_juego_14_x3.png)](../imagenes/sprites_juego_14.png) |
| 16 | 4 | 26 | los objetos sueltos (un cuadro por clase) y el cartel de la pausa | p00:5C64, p00:4252 | [![](../imagenes/sprites_juego_16_x3.png)](../imagenes/sprites_juego_16.png) |
| 17 | 4 | 21 | destellos, columnas, trampas, la puerta de salida... | p00:5C14, p02:8F3E, p02:937D... | [![](../imagenes/sprites_juego_17_x3.png)](../imagenes/sprites_juego_17.png) |
| 18 | 4 | 6 | los seis sprites del final | p01:62B3 | [![](../imagenes/sprites_juego_18_x3.png)](../imagenes/sprites_juego_18.png) |

p00:4BFB copia los patrones a la RAM **espejados** (cada byte al revés, y primero la columna derecha), para
dibujar mirando al otro lado. Con el bit 7 del cuadro, p00:4ABA toma los patrones de esa copia.

### Lupin, compuesto

Los 28 cuadros de la lista de cuadros de Lupin (RAM E73C, 4 patrones por cuadro), montados como los coloca
p00:43DC: dos patrones superpuestos arriba y dos abajo.

[![Los cuadros de Lupin](../imagenes/lupin_cuadros_x3.png)](../imagenes/lupin_cuadros.png)

## Las losetas

Losetas de 8×8 (32 bytes, dos puntos por byte). Cada fase tiene las suyas en su banco (A000); p00:4559 las pinta.

| fase | banco | losetas |
|---|---|---|
| 1 | 6 | ![](../imagenes/losetas_banco_6.png) |
| 2 | 7 | ![](../imagenes/losetas_banco_7.png) |
| 3 y 4 | 8 | ![](../imagenes/losetas_banco_8.png) |
| 5 | 9 | ![](../imagenes/losetas_banco_9.png) |
| 6 | 10 | ![](../imagenes/losetas_banco_10.png) |
| 7 | 11 | ![](../imagenes/losetas_banco_11.png) |

**Las 88 del marcador** (banco 3, desde A014; p00:5998): las letras, las cifras, los signos, los iconos y los
marcos. Con ellas se escriben todos los textos.

![Las losetas del marcador](../imagenes/losetas_marcador.png)

**Las de la pantalla de contraseña** (banco 13, A006; p01:6623) y **las 12 del banco 15** (A002), un dibujo de
3 filas de 4 en la escena de la Zantetsuken (p00:5F24):

![Las del banco 13](../imagenes/losetas_EC90.png) ![Las del banco 15](../imagenes/losetas_5F24.png)
