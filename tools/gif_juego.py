#!/usr/bin/env python3
"""GIF jugados: el cartucho ejecutado en nuestro emulador (tools/lupin.py) en una habitacion, unos segundos.

Para ir a una habitacion se hace lo mismo que el juego al empezar una fase: al llegar a p01:649B (la partida,
con el guion de lupin.a_la_partida) se pone la fase en DAB1 y su habitacion de salida en el byte 2 de la ficha
de la fase (la copia de RAM de E4E0, p00:4EB9 la lee); y E1A6 = 1, lo mismo que pone la contrasena YPJPMPPMR
(p01:6456): Lupin no se hiere (p02:9916) y la grabacion no se corta. Lupin se queda quieto o hace lo que diga
`teclas` (fila 8 del teclado: {cuadro: valor}).

Uso como modulo: graba(fase, col, fila, ruta, cuadros=240, cada=4, teclas=None)
Uso: gif_juego.py <carpeta>          los de la web (SALAS)
     gif_juego.py <fase> <col> <fila> <gif> [cuadros]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from lupin import Lupin, INIT, a_la_partida  # noqa: E402


def a_la_habitacion(rom, fase, col, fila, hab=None, lupin=None):
    """hab: otra habitacion en esa casilla de la rejilla (la 1Fh/20h, que no estan en ninguna: p00:4FAC
    pone en DAB9 lo que lee); lupin: (X, Y) donde ponerlo, como lo pone p00:4D36 (4 sprites, patrones
    0-12), cuando su sitio de salida de la fase no vale en esa habitacion."""
    p = Lupin(rom)
    p.arranca_cartucho(INIT)
    a_la_partida(p)
    ficha = p.mem[0xE4E0 + 2 * (fase - 1)] | p.mem[0xE4E1 + 2 * (fase - 1)] << 8
    p.mem[ficha + 2] = col << 4 | fila
    if hab is not None:
        cols = p.mem[ficha + 1] >> 4
        cols = 0x1D if cols == 15 else cols
        p.mem[ficha + 3 + (fila - 1) * cols + col - 1] = hab
    p.mem[0xDAB1] = fase
    p.mem[0xE1A6] = 1
    p.hasta(0x4375)                 # p00:4375: la fase corriendo
    if lupin:
        x, y = lupin
        for k, (yy, pat) in enumerate(((y, 0), (y, 4), (y + 16, 8), (y + 16, 12))):
            p.mem[0xC22C + 4 * k:0xC22C + 4 * k + 3] = bytes((yy, x, pat))
    return p


def graba(fase, col, fila, ruta, cuadros=240, cada=4, teclas=None, recorte=None, hab=None, lupin=None):
    rom = F.carga_rom()
    p = a_la_habitacion(rom, fase, col, fila, hab, lupin)
    fotos = []
    for k in range(cuadros):
        if teclas and k in teclas:
            v = teclas[k]
            if v is None:
                p.teclas.pop(8, None)
            else:
                p.teclas[8] = v
        p.cuadros(1)
        if k % cada == 0:
            im = p.foto()
            fotos.append(im.crop(recorte) if recorte else im)
    fotos[0].save(ruta, save_all=True, append_images=fotos[1:], duration=int(1000 * cada / 60), loop=0)
    return len(fotos)


# Los de la web (docs/imagenes/sala_*.gif): nombre, fase, columna y fila de la rejilla, y lo que haga falta.
SALAS = [("f1_h7", 1, 4, 1, {}), ("f1_h4", 1, 2, 2, {}), ("f1_h5", 1, 3, 2, {}), ("f2_h1", 2, 2, 1, {}),
         ("f2_h0", 2, 1, 1, {}), ("f2_h7", 2, 4, 2, {}), ("f4_h6", 4, 2, 1, {}), ("f3_h3", 3, 4, 1, {}),
         ("f3_h1", 3, 2, 1, {}), ("f6_h4", 6, 3, 2, {}), ("f6_h9", 6, 8, 2, {}), ("f7_h6", 7, 1, 1, {}),
         ("f4_h7", 4, 3, 1, {}), ("f4_h5", 4, 1, 1, {}),
         # el Conde: Lupin donde lo deja p01:6C17 al volver de la esfera; 8 segundos
         ("f7_h7", 7, 3, 1, {"cuadros": 480, "lupin": (0xD8, 0x34)}),
         # la esfera del reloj, que no esta en la rejilla (p00:4F27)
         ("f7_h20", 7, 3, 1, {"hab": 0x20, "lupin": (0xB8, 0x84)})]


def todos(carpeta):
    for nom, fase, col, fila, mas in SALAS:
        mas = dict(mas)
        n = graba(fase, col, fila, os.path.join(carpeta, "sala_%s.gif" % nom), mas.pop("cuadros", 360), 3, **mas)
        print(nom, n, "cuadros")


if __name__ == "__main__":
    a = sys.argv
    if len(a) == 2:
        todos(a[1])
        sys.exit()
    print(graba(int(a[1]), int(a[2]), int(a[3]), a[4], int(a[5]) if len(a) > 5 else 240), "cuadros")
