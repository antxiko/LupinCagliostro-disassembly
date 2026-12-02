#!/usr/bin/env python3
"""Las imagenes de la web, todas dibujadas desde la ROM con tools/formatos.py (nada de capturas).

- pantallas: las 9 imagenes del cartucho (p00:5594), imagen_N.png
- logotipo.png: el logo (imagen 1) recortado
- mapas: cada fase con sus habitaciones (p00:5016 + losetas) en su rejilla, a 1:1 (fase_N.png) y una
  reducida (fase_N_peq.png, Image.BOX); con los objetos de las listas marcados (tipo y posicion: E la Y,
  D la X, como las leen sus tareas, p02:911A)

Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

# Los trozos de las imagenes 3-8 (p00:56A0-56E8): (banco, palabra del directorio, desplazamiento, D<<8|E)
TROZOS = [(13, 0xA004, 0x1631, 0x1390), (14, 0xA002, 0x1557, 0x2090), (14, 0xA004, 0x1B42, 0x1790),
          (14, 0xA006, 0x321B, 0x1890), (14, 0xA008, 0x1808, 0x1390)]
PALETA_IMAGEN = {0: 0xE670, 1: 0xE690, 2: 0xE6D0}
# Lo que marca cada tipo de objeto en el mapa (color y rotulo); el resto, enemigos con su numero
MARCA = {18: ((255, 220, 0), "A"), 19: ((255, 220, 0), "B"),
         13: ((255, 120, 220), "13"), 28: ((120, 200, 255), "28")}
# Los tipos cuya tarea guarda D, E como su posicion (p00:520E-54E1): los demas no llevan sitio en la lista (el 0 es
# una espera, el 7 sale donde no esta Lupin, el 11 y el 12 tienen el suyo fijo, el 14 y el 23 sus columnas, el 16
# y el 25 su habitacion, el 27 el rectangulo de la tabla A008)
CON_SITIO = {1, 2, 3, 4, 5, 6, 8, 9, 10, 13, 15, 17, 18, 19, 20, 21, 22, 24, 26, 28, 29}


def pantalla(rom, n):
    """La imagen n como la deja p00:5594 (128x212 bytes, SCREEN 5)."""
    from PIL import Image
    pant = bytearray(128 * 212)

    def pon(b, ix, hl, de):
        an, al = (de >> 8) + 1, de & 255
        v, tr, fin = F.imagen(rom, b, ix, an, al)
        for i, c in enumerate(v):
            y, x = divmod(i, an)
            if hl + y * 128 + x < len(pant):
                pant[hl + y * 128 + x] = c

    if n == 0:
        pon(12, 0xA000, 0, 0x7FD4)
    elif n == 1:
        pon(4, F.palabra(rom, 4, 0xA014), 0, 0x7FD4)
    elif n == 2:
        pon(5, 0xA000, 0, 0x7FD4)
    else:
        pon(13, F.palabra(rom, 13, 0xA002), 0, 0x7FD4)
        for b, d, hl, de in TROZOS[:n - 3]:
            pon(b, F.palabra(rom, b, d), hl, de)
    cols = F.paleta(rom, PALETA_IMAGEN.get(n, 0xE6B0))
    im = Image.new("RGB", (256, 212))
    px = im.load()
    for y in range(212):
        for x in range(128):
            v = pant[y * 128 + x]
            for k, c in enumerate((v >> 4, v & 15)):
                r, g, b = cols[c]
                px[2 * x + k, y] = (r * 255 // 7, g * 255 // 7, b * 255 // 7)
    return im


def mapa_fase(rom, n):
    """La rejilla de la fase n con cada habitacion pintada (256x176) y sus objetos marcados."""
    from PIL import Image, ImageDraw
    banco, cols, filas, sal, rej, p = F.fase(rom, n)
    im = Image.new("RGB", (cols * 256, filas * 176), (24, 24, 24))
    d = ImageDraw.Draw(im)
    for y in range(filas):
        for x in range(cols):
            h = rej[y][x]
            if h == 0xFF:
                continue
            if h & 0x80:                       # un paso (p00:4F92): se rotula
                d.rectangle([x * 256, y * 176, x * 256 + 255, y * 176 + 175], outline=(255, 80, 80), width=3)
                d.text((x * 256 + 90, y * 176 + 80), "-> %s" % ("hab 4" if not h & 1 else "hab 1"),
                       fill=(255, 80, 80))
                continue
            hb = banco if h < 0x1F else banco
            im.paste(F.pinta_habitacion(rom, hb, h, n), (x * 256, y * 176))
            fichas, rle, tr = F.lista(rom, banco, h)
            for t, dx, ey in fichas:
                if t == 27:                    # la salida: su rectangulo de A008 (p02:9323)
                    a = F.palabra(rom, 15, 0xA008) + 8 * (n - 1)
                    x0, x1, y0, y1 = (F.byte(rom, 15, a + k) for k in range(4))
                    top = y * 176 + max(0, y0 - 36)
                    d.rectangle([x * 256 + x0, top, x * 256 + x1, max(top + 8, y * 176 + y1 - 36)],
                                outline=(80, 255, 80), width=3)
                    d.text((x * 256 + x0 - 10, top + 12), "SALIDA", fill=(80, 255, 80))
                    continue
                if t not in CON_SITIO:
                    continue
                c, txt = MARCA.get(t, ((255, 90, 90), "%d" % t))
                cx, cy = x * 256 + dx, y * 176 + ey - 36
                d.rectangle([cx, cy, cx + 15, cy + 15], outline=c, width=2)
                d.text((cx + 2, cy + 3), txt, fill=c)
            d.text((x * 256 + 4, y * 176 + 2), "%02X" % h, fill=(255, 255, 255))
            if (x + 1, y + 1) == sal:
                d.rectangle([x * 256 + 1, y * 176 + 1, x * 256 + 254, y * 176 + 174], outline=(80, 160, 255), width=2)
    return im


def main(argv):
    from PIL import Image
    dst = argv[1]
    os.makedirs(dst, exist_ok=True)
    rom = F.carga_rom()
    for n in range(9):
        pantalla(rom, n).save(os.path.join(dst, "imagen_%d.png" % n))
    logo = pantalla(rom, 1)
    logo.crop(logo.getbbox()).save(os.path.join(dst, "logotipo.png"))
    for n in range(1, 8):
        im = mapa_fase(rom, n)
        im.save(os.path.join(dst, "fase_%d.png" % n))
        if im.width > 8 * 256:
            # la fase 6 (29 habitaciones de ancho) en tres tiras de 10, 10 y 9 columnas
            for k, x0 in enumerate((0, 10, 20)):
                tira = im.crop((x0 * 256, 0, min(im.width, (x0 + 10) * 256), im.height))
                tira.resize((tira.width * 2 // 5, tira.height * 2 // 5), Image.BOX).save(
                    os.path.join(dst, "fase_%d_peq_%d.png" % (n, k + 1)))
            continue
        w = min(1024, im.width)
        im.resize((w, im.height * w // im.width), Image.BOX).save(os.path.join(dst, "fase_%d_peq.png" % n))
    print("imagenes en", dst)


if __name__ == "__main__":
    main(sys.argv)
