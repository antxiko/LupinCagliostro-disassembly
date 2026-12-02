# El juego

*Lupin III - Cagliostro no Shiro* es la película de 1979 (*El castillo de Cagliostro*) hecha juego de acción
para MSX2 por Toho, en su colección **Toho Cinefile-Soft Library**. Lupin entra en el castillo del Conde
Cagliostro a rescatar a Clarisse: siete fases, del castillo a la torre del reloj, donde espera el Conde.

![El título: Clarisse](../imagenes/imagen_0.png) ![El logotipo](../imagenes/imagen_1.png)

*Las dos pantallas del título, dibujadas desde la ROM: Clarisse (imagen 0, banco 12) y el logotipo (imagen 1,
banco 4), que sube por la pantalla mientras se pinta moviendo el desplazamiento vertical del VDP (p00:571F).*

## Cómo se juega

| tecla | qué hace | dónde está en el código |
|---|---|---|
| cursores o mando | andar; arriba y abajo suben y bajan escaleras | p00:49E1 lee el teclado, p01:6E7C las escaleras |
| **espacio** | golpear con el arma; con balas, disparar | p01:732F, p01:74B4 |
| **GRAPH** | saltar (doce pasos con su arco) | p01:707A |
| GRAPH + abajo | usar la bomba, si se tiene | p01:7549 |
| espacio en el sitio justo | lanzar el gancho y subir por la cuerda | p01:6B09 |
| **F1** | pausa (para el reloj y calla la música) | p00:4212 |

Con mando, el botón A es el espacio y el B, GRAPH.

## El marcador

![El marcador](../imagenes/marcador.png)

- **STAGE** la fase (1-7) y **LUPIN** las vidas. Se empieza con dos (p00:40D8). Hay una más a los 20.000
  puntos y luego cada 40.000 (p00:5935), hasta 9.
- **LIFE**: la vida, 30 puntos (p00:59EA). Al llegar a 0, Lupin muere (p00:5A04).
- **CUP**: puntos que se guardan aparte. Un objeto los pasa a la LIFE (p00:5A77).
- **SCORE**: ocho cifras, guardadas como decenas de mil (E163) más el resto (E165) (p00:58A2).
- Las dos casillas amarillas de la derecha son **los dos anillos** de la fase. Las blancas son **la bomba** y **el gancho**.
- Abajo, **las balas** (empiezan en 6) y **el dinero**.

![Los iconos del marcador](../imagenes/iconos.png)

*Los dos anillos, el gancho, la bomba y la casilla vacía, cada uno de 2×2 losetas del banco 3 (p02:9143,
p02:916C, p00:5D9B, p00:5DAC).*

## Lo que suelta un enemigo

Al morir, un enemigo suelta a veces un objeto, la mitad de las veces nada (p00:5BA1). También lo dan los
objetos fijos de las habitaciones y el personaje del dinero. Lo que hace cada uno lo decide su clase (p00:5D24):

| clase | qué hace |
|---|---|
| 0 / 1 | dos / un punto de CUP |
| 2 | pasa la CUP a la LIFE |
| 3 | +5 de dinero |
| 4 | Lupin no se hiere 5 segundos |
| 5-7 | +6 balas |
| 8 | 9 segundos de E19F: los enemigos se quedan quietos |
| 9 | una vida |
| 10 | 4 segundos en los que los golpes quitan menos |
| 11 | el gancho (y 500 puntos) |
| 12 | la bomba |
| 13 | el arma de nuevo a su primer nivel (con la Zantetsuken, +5 de dinero) |
| 14-16 | Lupin parpadea: no le pasa nada |

## Cómo se pasa una fase

En cada fase hay que encontrar **los dos anillos** (objetos de tipos 18 y 19). Con los dos, la puerta de salida
se abre (p02:925E) y basta llegar a ella. En varias fases la salida está en lo alto: se sube **lanzando el
gancho** en la habitación justa. Entre fase y fase, el juego enseña una contraseña para seguir (ver
[Secretos](SECRETOS.html)) y la terraza con la banda de Lupin, que crece fase a fase:

![Fase 1](../imagenes/imagen_3.png) ![Con Lupin](../imagenes/imagen_4.png) ![Con Zenigata](../imagenes/imagen_5.png)

![Con Jigen](../imagenes/imagen_6.png) ![Con Goemon](../imagenes/imagen_7.png) ![Con Fujiko](../imagenes/imagen_8.png)

*Las imágenes 3 a 8 (p00:5594): la terraza del banco 13 y encima, uno a uno, Lupin, Zenigata, Jigen, Goemon y
Fujiko (bancos 13 y 14).*

En la fase 3, Goemon puede aparecer y darle a Lupin su espada, la **Zantetsuken** (ver
[Los textos](LOS-TEXTOS.html)). En la fase 7, en lo alto de la torre del reloj, espera **el Conde**. Muerto el
Conde, Lupin llega a la esfera del reloj, donde está **Clarisse**: ella le da los anillos y se abre la salida.

## El final

![El lago](../imagenes/imagen_2.png)

Clarisse y Lupin se despiden en francés y la imagen del lago (imagen 2) queda con la música del final, veinte
cambios de paleta y seis sprites que suben despacio hasta que se pulsa espacio (p01:61C5). Los textos están en
[Los textos](LOS-TEXTOS.html).
