# Curiosidades

## Los fallos

Lo que el cartucho hace mal, medido.

### Patrones de más, leídos de lo que viene detrás

Dos fases cargan a la RAM más patrones de los que tiene su juego de sprites. p00:43C6 pide 13 del juego 8, que
tiene 10, y p00:4361 pide 30 del juego 11, que tiene 28. Los que sobran son los primeros bytes de lo que viene
detrás en la ROM.

### Una música que se desfasa

La música 4, la de la esfera del reloj, tiene tres voces que dan la vuelta a ritmos distintos: la voz 5 cada
**2.880** cuadros y las voces 1 y 3 cada **2.890** (medido con el estado de cada voz en `tools/musica.py`). Cada
vuelta se desfasan diez cuadros más, y la canción entera no vuelve a coincidir nunca. La MP3 lleva una vuelta.

### CALIOSTRO, sin la G

El final dice "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU **CALIOSTRO**": falta la G. Y el "RIEN DE SERVICE" no es
francés de verdad: mezcla *de rien* («de nada») con *à votre service* («a su servicio»).

## Dos músicas que nadie pide

La tabla de canciones tiene 38 entradas. Las 8 y 9 apuntan a la misma lista que la 7 (GAME OVER, B0DA), y ninguna
llamada a p00:45BE las pide: las que llevan A fija no lo hacen, y la música de las fases solo pone 0, 2 o 3
(p00:436F). Tampoco se piden así los efectos 13, 30, 34 y 36.

## Un banco escrito sobre otro

Los últimos 956 bytes del banco 11 (BC44-BFFF) son **la copia de lo que hay en el banco 10 en las mismas
direcciones**: 955 de 956 bytes iguales. Son las listas de sus habitaciones 05-1F y su relleno. El banco 11 se
montó sobre la imagen del 10 y esto se quedó detrás de lo suyo. Ninguna palabra de su directorio ni ningún
operando del código apunta ahí.

Los bancos 5, 7 y 14 también llevan algo detrás de lo último que usan: trozos con la forma del RLE de una imagen
o de una lista. No son copia de ningún otro banco y nadie los apunta.

## Los F0 que no se leen

Las imágenes acaban en F0. Pero las que llenan la pantalla entera (Clarisse y el lago) no llegan a leerlo: el
descompresor acaba cuando el rectángulo está lleno (p00:5660). El F0 está, en p13:A138 y p15:ACB4.

## Una casilla que nadie rellena

En el marcador hay cinco casillas. Las dos amarillas de la derecha son los anillos y las dos blancas la bomba y el
gancho. La amarilla de la izquierda (0848h) no la pinta ninguna de las rutinas del marcador: ningún operando la
apunta.

## Restos de código

Detrás del `jp 0000h` con el que AHO y BAKA reinician el ordenador (p01:6438) hay un `jp 649Bh`, el comienzo de la
partida, al que nadie llega. Hay otros ocho restos así en los tres bancos de código (una entrada de más a una animación, otra
espera, un `ld a,(nnnn)` cortado por el final del banco 2...): el trazado del cartucho no tiene
saltos sin resolver, así que se sabe que ningún camino del programa pasa por ellos (las zonas `resto_*` del listado).

## La fuente de la BIOS

Todos los textos se pintan con las losetas propias del cartucho, menos uno: **las letras de la contraseña**.
Esas las copia de la fuente de la BIOS del MSX (CGPNT, F920) y las pinta punto a punto (p02:9AAF).

## Clarisse fuera del mapa

Las dos habitaciones de la esfera del reloj (1Fh y 20h), donde está Clarisse, no están en ninguna rejilla: se
entra por un salto escrito en el código de Lupin (p01:6BC8, p00:4F27). Sus mapas están en el banco 10 (el de la
fase 6) y sus losetas en el 11 (el de la fase 7).
