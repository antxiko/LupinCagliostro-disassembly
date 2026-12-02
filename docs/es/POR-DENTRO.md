# Por dentro

## Rehacer la ROM

Dieciséis listados, uno por banco de 8 KB (`src/cagliostro_p00.asm` ... `p15`), que `make verify` ensambla con
pasmo y compara byte a byte con la ROM. Cada byte es código trazado o está en un rango de datos con nombre
(`make sanity`: 0 sin explicar). Las notas a mano están en `src/pNN.notes`; `tools/zonas.py` añade los rangos de
datos que salen de las tablas del propio cartucho (directorios de los bancos, listas, mapas, imágenes).

## El mapper

MegaROM de 128 KB con mapper **ASCII de 8 KB**: cuatro ventanas, en 4000h, 6000h, 8000h y A000h. INIT (p00:4048)
pone los bancos 0, 1 y 2 en las tres primeras y ahí se quedan: es todo el código. Los otros trece son datos y se
turnan en A000h (p00:45DA, que guarda el banco puesto en E1A4); p00:45CF pone el 15, el de las tablas comunes, y
p00:45D3 devuelve el que había.

## La interrupción

INIT engancha la rutina de p00:4010 en H.TIMI. C183 dice lo que hace en cada cuadro: 0 nada, 1 todo (música,
reloj, teclado y sprites) y 2 solo la música, que es lo que pone mientras pinta una habitación (p00:507D) para que
la música no se pare.

## La cola de tareas

Todo lo que se mueve es una **tarea**: una dirección en una cola de 256 palabras en DF53, con su puntero de
lectura en DA59 y el de escritura en DA5B. p00:4A98 encola una; p00:419B saca la siguiente y salta a ella
(`jp (hl)`). Cada tarea da un paso y, si sigue viva, se vuelve a poner en la cola (la del tipo 0 lo hace en p02:8EB7). Los 30 tipos de objeto de
las habitaciones son tareas así (ver [Personajes y enemigos](LOS-ENEMIGOS.html)).

## Los formatos

Las imágenes en RLE (p00:5613) con sus paletas, los juegos de sprites (tabla E6F0), las fichas de las siete fases
(E4E0), los mapas de las habitaciones en RLE con sus losetas (p00:4FD4), las listas de objetos (p00:50F3), los
textos en números de loseta y la música (tabla de canciones en B008): todos en `tools/formatos.py` y
`tools/musica.py`, cotejados con el juego ejecutado:

- la habitación de salida de la fase 1, dibujada desde la ROM, es **byte a byte** la VRAM que deja el juego en
  p00:50D2 (`tests/test_formatos.py`);
- los 67 patrones de Lupin que p00:4BFB deja en la RAM (espejados) y los textos que pinta p00:5874 son los que
  leen los decodificadores (`tests/test_ejecutado.py`);
- las contraseñas que genera `tools/contrasena.py` las acepta la rutina del juego (p01:64CD) ejecutada: 49 de
  49, y una letra cambiada da error (`tests/test_contrasena.py`);
- el PSG de las 8 músicas, cuadro a cuadro, es el de openMSX (Sony HB-F900): **0 escrituras distintas**
  (`tests/test_musica.py`).

## Las herramientas

`tools/lupin.py` ejecuta el cartucho (Z80, V9938, interrupción y BIOS en Python) con el mapper ASCII8, y llega a
la partida siguiendo el código del menú (p00:493E, p00:5E97), no a base de pulsar teclas a ciegas. Con él se
graban los GIF (`gif_juego.py`) y la música (`musica.py`), cotejada con openMSX (`lanza_psg.ps1`,
`coteja_psg.py`). Las imágenes y las hojas de gráficos se dibujan desde la ROM (`imagenes.py`, `graficos.py`).

    make            # listado, verify, sanity y tests
    make imagenes   # las imágenes, los GIF y las MP3 de la web
    make web        # la web, construida con Jekyll y con los enlaces comprobados
