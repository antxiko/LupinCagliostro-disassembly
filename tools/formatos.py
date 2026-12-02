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


# SPRITES. La tabla de juegos E6F0 (copia de RAM del banco 13, B970): 4 bytes
# por juego, banco, indice en el directorio de ese banco (palabras desde A000)
# y un puntero de RAM. La palabra del directorio apunta a la ficha del juego,
# cuya primera palabra es donde empiezan sus patrones de 16x16 (32 bytes: las
# dos columnas de 8 una tras otra, como el VDP). p00:4BFB carga N patrones y
# los guarda ESPEJADOS. Los N de cada juego, de las llamadas a p00:4BFB
# (A = juego, B = N); vale el mayor.
PATRONES = {0: 0x43, 1: 0x15, 2: 0x0B, 3: 0x05, 4: 0x11, 6: 0x11, 7: 0x06,
            8: 0x0D, 9: 0x08, 11: 0x1E}
TABLA_JUEGOS = 0xE6F0


def juego(rom, n):
    """(banco, indice, puntero RAM, ficha, inicio de los patrones)."""
    a = 0xB700 + (TABLA_JUEGOS + 4 * n - 0xE480)
    banco, idx = byte(rom, 13, a), byte(rom, 13, a + 1)
    ram = byte(rom, 13, a + 2) | byte(rom, 13, a + 3) << 8
    ficha = palabra(rom, banco, 0xA000 + 2 * idx)
    return banco, idx, ram, ficha, palabra(rom, banco, ficha)


def patron(rom, banco, a):
    """Un patron de 16x16 como 16 filas de 16 bits (columna izquierda, los 16
    bytes primeros; la derecha, los 16 siguientes)."""
    return [byte(rom, banco, a + y) << 8 | byte(rom, banco, a + 16 + y) for y in range(16)]


# FASES Y HABITACIONES. La tabla E4E0 (banco 13, B760) da, por fase (DAB1-1),
# la ficha (p00:4E8A): banco de la fase, columnas<<4|filas (15 columnas = 0x1D),
# columna<<4|fila de salida, y la rejilla de habitaciones fila a fila (FF muro;
# con el bit 7, paso especial de p00:4F92). Paleta: E590 + 32*(fase-1).
# Directorio del banco de fase (p00:4FD4): A000 losetas, A002 listas de cada
# habitacion, A004+2*h el mapa de la habitacion h. Mapa (p00:5016): EF fin,
# 00-7F loseta, 80-BF ((n&3F)+1) veces la siguiente, C0-FF (n&3F)+1 veces la
# secuencia que sigue hasta FF. 32x22 losetas de 8x8 (32 bytes, 4 por linea),
# pintadas desde la linea 36 (p00:5085). Las losetas C0h-FFh (bits 7 y 6) se pintan
# con las del banco 3 desde su (A014), la 0x33+(n&3) (p00:509B).
def ram13(rom, a):
    return byte(rom, 13, 0xB700 + (a - 0xE480))


def fase(rom, n):
    """La ficha de la fase n (1-7): (banco, columnas, filas, (col, fila) de
    salida, rejilla, direccion de la ficha en RAM)."""
    p = ram13(rom, 0xE4E0 + 2 * (n - 1)) | ram13(rom, 0xE4E1 + 2 * (n - 1)) << 8
    banco = ram13(rom, p)
    cols, filas = ram13(rom, p + 1) >> 4, ram13(rom, p + 1) & 15
    cols = 0x1D if cols == 15 else cols
    sal = (ram13(rom, p + 2) >> 4, ram13(rom, p + 2) & 15)
    rej = [[ram13(rom, p + 3 + y * cols + x) for x in range(cols)] for y in range(filas)]
    return banco, cols, filas, sal, rej, p


def mapa(rom, banco, h):
    """Las 32x22 losetas de la habitacion h y el tramo leido (ini, fin)."""
    ini = ix = palabra(rom, banco, 0xA004 + 2 * h)
    out = []
    while True:
        v = byte(rom, banco, ix)
        if v == 0xEF:
            return out, (ini, ix + 1)
        if v < 0x80:
            out.append(v)
            ix += 1
        elif v < 0xC0:
            out += [byte(rom, banco, ix + 1)] * ((v & 0x3F) + 1)
            ix += 2
        else:
            ix += 1
            sec = []
            while byte(rom, banco, ix) != 0xFF:
                sec.append(byte(rom, banco, ix))
                ix += 1
            out += sec * ((v & 0x3F) + 1)
            ix += 1


def habitacion_vram(rom, banco, h):
    """Los bytes que p00:5085 deja en la VRAM (desde 0x9200, 0x80 por linea):
    176 lineas de 128 bytes."""
    los, _ = mapa(rom, banco, h)
    base = palabra(rom, 11 if h >= 0x1F else banco, 0xA000)
    out = bytearray(128 * 176)
    for k, t in enumerate(los[:32 * 22]):
        ty, tx = divmod(k, 32)
        if t & 0xC0 == 0xC0:
            b, a = 3, palabra(rom, 3, 0xA014) + 32 * (0x33 + (t & 3))
        else:
            b, a = (11 if h >= 0x1F else banco), base + 32 * t
        for y in range(8):
            for x in range(4):
                out[(ty * 8 + y) * 128 + tx * 4 + x] = byte(rom, b, a + 4 * y + x)
    return bytes(out)


def pinta_habitacion(rom, banco, h, n_fase):
    """La habitacion como la deja p00:5085 en la VRAM: 256x176 puntos."""
    from PIL import Image
    los, _ = mapa(rom, banco, h)
    base = palabra(rom, 11 if h >= 0x1F else banco, 0xA000)
    cols = [ram13(rom, 0xE590 + 32 * (n_fase - 1) + i) for i in range(32)]
    pal = [((cols[2 * i] >> 4) & 7, cols[2 * i + 1] & 7, cols[2 * i] & 7) for i in range(16)]
    im = Image.new("RGB", (256, 176))
    px = im.load()
    for k, t in enumerate(los[:32 * 22]):
        ty, tx = divmod(k, 32)
        if t & 0xC0 == 0xC0:
            b, a = 3, palabra(rom, 3, 0xA014) + 32 * (0x33 + (t & 3))
        else:
            b, a = (11 if h >= 0x1F else banco), base + 32 * t
        for y in range(8):
            for x in range(4):
                v = byte(rom, b, a + 4 * y + x)
                for j, c in enumerate((v >> 4, v & 15)):
                    r, g, bb = pal[c]
                    px[tx * 8 + 2 * x + j, ty * 8 + y] = (r * 255 // 7, g * 255 // 7, bb * 255 // 7)
    return im


def lista(rom, banco, h):
    """La lista de la habitacion h (p00:50F3): n, n fichas de 3 bytes (a DA61) y
    un RLE sobre DB42 (00-7F el byte, 80+n n veces el siguiente, FF fin).
    Devuelve (fichas, bytes del RLE, (ini, fin))."""
    tabla = palabra(rom, banco, 0xA002)
    ini = ix = palabra(rom, banco, tabla + 2 * h)
    n = byte(rom, banco, ix)
    fichas = [tuple(byte(rom, banco, ix + 1 + 3 * i + k) for k in range(3)) for i in range(n)]
    ix += 1 + 3 * n
    out = []
    while True:
        v = byte(rom, banco, ix)
        if v == 0xFF:
            return fichas, out, (ini, ix + 1)
        if v < 0x80:
            out.append(v)
            ix += 1
        else:
            out += [byte(rom, banco, ix + 1)] * (v & 0x7F)
            ix += 2


def colores_sprite(rom, banco, a):
    """Los 16 bytes de color de un sprite (p00:4BC6): dos grupos de 8, cada uno
    con su byte de banderas; bandera a 1 = byte nuevo, a 0 = se repite el
    anterior (el primero de todos arranca de lo que hubiera en D). Devuelve
    (colores, fin)."""
    out, d = [], 0
    for _ in range(2):
        m = byte(rom, banco, a)
        a += 1
        for k in range(8):
            if m & (0x80 >> k):
                d = byte(rom, banco, a)
                a += 1
            out.append(d)
    return out, a


def ficha_juego(rom, n):
    """La ficha del juego n: (banco, ficha, patrones, cuantos, [(ini, fin) de
    los colores de cada patron]). Cuantos = las palabras entre la 0 y los
    patrones, una por patron (p00:4BB8 lee la del patron i en ficha+2+2i)."""
    banco, idx, ram, ficha, pat = juego(rom, n)
    cuantos = (pat - ficha - 2) // 2
    cols = []
    for i in range(cuantos):
        a = palabra(rom, banco, ficha + 2 + 2 * i)
        cols.append((a, colores_sprite(rom, banco, a)[1]))
    return banco, ficha, pat, cuantos, cols


def palabra16(rom, banco, a):
    """Una palabra de un banco de codigo (0-2), por su direccion de ejecucion."""
    o = banco * TAM + (a - (0x4000, 0x6000, 0x8000)[banco])
    return rom[o] | rom[o + 1] << 8


# TEXTOS: cadenas de numeros de loseta del marcador (banco 3, A014), que
# p00:5874 pinta de una en una con p00:4559 (B = cuantas). Lo que dibuja cada
# loseta, mirado en la hoja (work/fuente.png):
GLIFO = {0x00: " ", 0x25: "-", 0x26: ".", 0x31: ",", 0x43: "モ", 0x44: "ン", 0x45: "キ",
         0x46: "パ", 0x47: "チ", 0x48: "©", 0x49: "・", 0x56: "\"", 0x57: "!"}
GLIFO.update({0x01 + i: chr(65 + i) for i in range(26)})
GLIFO.update({0x1B + i: str(i) for i in range(10)})


def texto(rom, dir_ram, n):
    """Las n losetas de la cadena que esta en dir_ram de la copia del banco 13."""
    return "".join(GLIFO.get(ram13(rom, dir_ram + i), "[%02X]" % ram13(rom, dir_ram + i))
                   for i in range(n))


# MUSICA (motor de p02:9B87 / 9C13; directorio en el banco 15, B000, que INIT
# copia a F200-F207 en p00:40B3: F200 canciones, F202 duraciones, F204 y F206
# para p02:9F56 y p02:9F6D). Cancion n: palabra F200+2n -> fichas de 3 bytes
# (canal, puntero) hasta un byte con los bits 2-3 puestos (p02:9BAA). Voz: cada
# byte por sus 3 bits altos (p02:9C43): 00-7F nota, 80-DF duracion (indice
# n-80h en F202), E0-FF orden (nibble bajo; p02:9DCA). Bytes de cada orden,
# contando ella, leidos en sus rutinas (p02:9DF8-9EC0):
LARGO_ORDEN = {0x0: 2, 0x1: 2, 0x2: 2, 0x3: 4, 0x4: 1, 0x5: 3, 0x6: 3, 0x7: 5,
               0x8: 2, 0x9: 1, 0xA: 3, 0xB: 1, 0xC: 3, 0xD: 2, 0xE: 2, 0xF: 1}
# EA llama y EC salta a (direccion del byte que sigue al parametro) + palabra
# del parametro (p02:9F3C: `add hl,bc`); EB vuelve de la llamada; E8 n abre
# un bucle de n vueltas que cierra E9; EF acaba la voz.


def _rel(rom, a):
    return (a + 3 + palabra(rom, 15, a + 1)) & 0xFFFF


def voz(rom, a):
    """Recorre la voz que empieza en a como el motor, siguiendo llamadas y
    saltos. Devuelve el conjunto de bytes leidos y como acaba ('EF' o 'vuelta':
    un EC a algo ya recorrido, la voz se repite sin fin)."""
    leidos, pila, visto = set(), [], set()
    while True:
        if a in visto and byte(rom, 15, a) & 0xF0 in (0xE0, 0xF0) and byte(rom, 15, a) & 15 == 0xC:
            return leidos, "vuelta"
        visto.add(a)
        v = byte(rom, 15, a)
        if v < 0xE0:
            leidos.add(a)
            a += 1
            continue
        o = v & 15
        leidos.update(range(a, a + LARGO_ORDEN[o]))
        if o == 0xF:
            return leidos, "EF"
        if o == 0xA:
            pila.append(a + 3)
            a = _rel(rom, a)
        elif o == 0xB:
            a = pila.pop() if pila else a + 1
        elif o == 0xC:
            t = _rel(rom, a)
            if t in visto:
                return leidos, "vuelta"
            a = t
        else:
            a += LARGO_ORDEN[o]


def cancion(rom, n):
    """Las fichas (canal, puntero) de la cancion n y el tramo de su lista."""
    ini = a = palabra(rom, 15, palabra(rom, 15, 0xB000) + 2 * n)
    fichas = []
    while not byte(rom, 15, a) & 0x0C:
        fichas.append((byte(rom, 15, a), palabra(rom, 15, a + 1)))
        a += 3
    return fichas, (ini, a + 1)
