#!/usr/bin/env python3
"""Los formatos de los datos del cartucho, leidos en el codigo que los usa.

Cada decodificador sigue byte a byte a la rutina del juego que lee ese dato,
y dice donde empieza y donde acaba lo que ha leido: eso es lo que luego se
declara en las notas como datos explicados.

IMAGENES (p00:5594 elige, p00:5613-5672 descomprime a la VRAM de SCREEN 5)
    Un rectangulo de D+1 bytes (2 puntos cada uno) por E lineas, de 0x80 en
    0x80 en la VRAM. Los bytes de la imagen:
        F0           se acabo
        E0 / B0 / A0 sigue en el banco 13 / 14 / 15, desde la palabra de su A000
        00 n v       n veces el byte v
        01-0F v      tantas veces el byte v
        otro         ese byte, una vez
    La imagen A de p00:5594: 0 en el banco 12 desde A000, 1 en el banco 4 desde
    (A014), 2 en el banco 5 desde A000; de 3 en adelante, por partes (p00:5691).

PALETAS (p00:5865): 16 colores de 2 bytes, RB (rojo en el nibble alto, azul en
    el bajo) y G, para SETPLT. Estan en la copia de RAM E480-ED7F que p00:45E3
    hace del banco 13 (B700-BFFF).
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAM = 0x2000
CAMBIO = {0xE0: 13, 0xB0: 14, 0xA0: 15}   # p00:5629/5633/562E -> 570B/5713/570F


def carga_rom():
    return open(os.path.join(RAIZ, "cagliostro.rom"), "rb").read()


def byte(rom, banco, a):
    return rom[banco * TAM + (a - 0xA000)]


def palabra(rom, banco, a):
    return byte(rom, banco, a) | byte(rom, banco, a + 1) << 8


def imagen(rom, banco, ix, ancho, alto):
    """Descomprime como p00:561F. ancho en bytes (D+1), alto en lineas (E).
    Devuelve (bytes de la VRAM fila a fila, [(banco, ini, fin) leidos], motivo
    del final: 'F0' o 'lleno' si se acaba el rectangulo antes)."""
    out = bytearray()
    tramos = []
    ini = ix
    total = ancho * alto
    while True:
        v = byte(rom, banco, ix)
        if v == 0xF0:
            tramos.append((banco, ini, ix + 1))
            return bytes(out), tramos, "F0"
        if v in CAMBIO:
            tramos.append((banco, ini, ix + 1))
            banco = CAMBIO[v]
            ix = ini = palabra(rom, banco, 0xA000)
            continue
        if v == 0:
            n, c = byte(rom, banco, ix + 1), byte(rom, banco, ix + 2)
            ix += 3
            n = n or 256                # `djnz` con b = 0: 256 vueltas
        elif v < 0x10:
            n, c = v, byte(rom, banco, ix + 1)
            ix += 2
        else:
            n, c = 1, v
            ix += 1
        for _ in range(n):
            out.append(c)
            if len(out) == total:
                # p00:5660: al acabar la ultima linea salta a p00:5672 sin
                # leer mas (lo que quede de la racha se pierde)
                tramos.append((banco, ini, ix))
                return bytes(out), tramos, "lleno"


def paleta(rom, dir_ram):
    """Los 16 colores (r, g, b) de 0-7 de la paleta que esta en dir_ram de la
    copia E480-ED7F (banco 13, B700-BFFF)."""
    a = 0xB700 + (dir_ram - 0xE480)
    cols = []
    for i in range(16):
        rb, g = byte(rom, 13, a + 2 * i), byte(rom, 13, a + 2 * i + 1)
        cols.append(((rb >> 4) & 7, g & 7, rb & 7))
    return cols


def a_png(vram, ancho, alto, cols, ruta):
    """El rectangulo en SCREEN 5 (2 puntos por byte, el de la izquierda en el
    nibble alto), con la paleta cols."""
    from PIL import Image
    im = Image.new("RGB", (ancho * 2, alto))
    px = im.load()
    for y in range(alto):
        for x in range(ancho):
            b = vram[y * ancho + x]
            for k, c in enumerate((b >> 4, b & 15)):
                r, g, bb = cols[c]
                px[2 * x + k, y] = (r * 255 // 7, g * 255 // 7, bb * 255 // 7)
    im.save(ruta)
