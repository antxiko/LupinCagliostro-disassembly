#!/usr/bin/env python3
"""Las hojas de graficos de la web, desde la ROM (tools/formatos.py): todos los dibujos del cartucho.

- sprites_juego_N.png: los patrones de cada juego de sprites (tabla E6F0) con sus colores (cada patron i con
  el RLE de colores de ficha+2+2i, p00:4BC6: 16 lineas, el nibble bajo es el color), a 1:1 y x3 (_x3)
- losetas_fase_N.png: las losetas de 8x8 de cada fase, con la paleta de la fase
- losetas_marcador.png: las 88 losetas del marcador y los textos (banco 3), con su numero
- losetas_EC90.png y losetas_5F24.png: las de la pantalla de contrasenas (banco 13) y las 12 del banco 15

Uso: graficos.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

# La fase con cuya paleta se ve cada juego (la que lo carga: p00:42AF-4368); los demas, la 1
FASE_JUEGO = {0: 1, 1: 1, 2: 2, 3: 2, 4: 1, 6: 4, 7: 4, 8: 3, 9: 6, 11: 7}


def paleta_fase(rom, n):
    c = [F.ram13(rom, 0xE590 + 32 * (n - 1) + i) for i in range(32)]
    return [(((c[2 * i] >> 4) & 7) * 255 // 7, (c[2 * i + 1] & 7) * 255 // 7, (c[2 * i] & 7) * 255 // 7)
            for i in range(16)]


def losetas(rom, banco, inicio, n, pal, por_fila=16, numeros=False):
    from PIL import Image, ImageDraw
    filas = (n + por_fila - 1) // por_fila
    paso = 12 if numeros else 9
    im = Image.new("RGB", (por_fila * paso, filas * (paso + (8 if numeros else 0))), (40, 0, 40))
    d = ImageDraw.Draw(im)
    px = im.load()
    for t in range(n):
        gx, gy = (t % por_fila) * paso, (t // por_fila) * (paso + (8 if numeros else 0))
        if numeros:
            d.text((gx, gy), "%02X" % t, fill=(255, 255, 0))
            gy += 9
        for y in range(8):
            for x in range(4):
                v = F.byte(rom, banco, inicio + 32 * t + 4 * y + x)
                px[gx + 2 * x, gy + y] = pal[v >> 4]
                px[gx + 2 * x + 1, gy + y] = pal[v & 15]
    return im


def sprites(rom, n, pal):
    from PIL import Image
    b, ficha, pat, c, cols = F.ficha_juego(rom, n)
    por_fila = 16
    filas = (c + por_fila - 1) // por_fila
    im = Image.new("RGB", (por_fila * 18, max(1, filas) * 18), (60, 60, 60))
    px = im.load()
    for i in range(c):
        colores, _ = F.colores_sprite(rom, b, cols[i][0])
        filas_p = F.patron(rom, b, pat + 32 * i)
        gx, gy = (i % por_fila) * 18 + 1, (i // por_fila) * 18 + 1
        for y in range(16):
            for x in range(16):
                if filas_p[y] >> (15 - x) & 1:
                    px[gx + x, gy + y] = pal[colores[y] & 15]
    return im


def cuadros_lupin(rom, pal):
    """Los cuadros de Lupin compuestos: su lista de cuadros (juego 0, RAM E73C hasta E7AC, la del juego 1) da 4
    numeros de patron por cuadro (p00:4B37: cuadro * 4); p00:43DC los coloca con p00:4D36 (A = 22h): los dos
    primeros superpuestos arriba y los dos ultimos 16 lineas mas abajo."""
    from PIL import Image
    b, ficha, pat, c, cols = F.ficha_juego(rom, 0)
    lista = [F.ram13(rom, a) for a in range(0xE73C, 0xE7AC)]
    n = len(lista) // 4
    im = Image.new("RGB", (n * 20, 36), (60, 60, 60))
    px = im.load()
    for f in range(n):
        for k, num in enumerate(lista[4 * f:4 * f + 4]):
            if not num:
                continue
            colores, _ = F.colores_sprite(rom, b, cols[num - 1][0])
            filas_p = F.patron(rom, b, pat + 32 * (num - 1))
            gx, gy = f * 20 + 2, 2 + (16 if k >= 2 else 0)
            for y in range(16):
                for x in range(16):
                    if filas_p[y] >> (15 - x) & 1:
                        px[gx + x, gy + y] = pal[colores[y] & 15]
    return im, n


def main(argv):
    from PIL import Image
    dst = argv[1]
    os.makedirs(dst, exist_ok=True)
    rom = F.carga_rom()
    hechos = []
    for n in range(19):
        if n == 15:                          # el 15 es la misma ficha que el 14
            continue
        im = sprites(rom, n, paleta_fase(rom, FASE_JUEGO.get(n, 1)))
        im.save(os.path.join(dst, "sprites_juego_%d.png" % n))
        im.resize((im.width * 3, im.height * 3), Image.NEAREST).save(os.path.join(dst, "sprites_juego_%d_x3.png" % n))
        hechos.append(n)
    im, n = cuadros_lupin(rom, paleta_fase(rom, 1))
    im.resize((im.width * 3, im.height * 3), Image.NEAREST).save(os.path.join(dst, "lupin_cuadros_x3.png"))
    im.save(os.path.join(dst, "lupin_cuadros.png"))
    import zonas
    for banco, fa in ((6, 1), (7, 2), (8, 3), (9, 5), (10, 6), (11, 7)):
        los = F.palabra(rom, banco, 0xA000)
        primero = min(F.mapa(rom, banco, h)[1][0] for h in range(zonas.HABITACIONES[banco]))
        im = losetas(rom, banco, los, (primero - los) // 32, paleta_fase(rom, fa))
        im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(dst, "losetas_banco_%d.png" % banco))
    marc = losetas(rom, 3, F.palabra(rom, 3, 0xA014), 88, paleta_fase(rom, 1), numeros=True)
    marc.resize((marc.width * 2, marc.height * 2), Image.NEAREST).save(os.path.join(dst, "losetas_marcador.png"))
    a = F.palabra(rom, 13, 0xA006)
    im = losetas(rom, 13, a, (0xB700 - a) // 32, paleta_fase(rom, 1), numeros=True)
    im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(dst, "losetas_EC90.png"))
    im = losetas(rom, 15, F.palabra(rom, 15, 0xA002), 12, paleta_fase(rom, 1), por_fila=12, numeros=True)
    im.resize((im.width * 2, im.height * 2), Image.NEAREST).save(os.path.join(dst, "losetas_5F24.png"))
    print("juegos:", hechos)


if __name__ == "__main__":
    main(sys.argv)
