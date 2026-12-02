#!/usr/bin/env python3
"""Las zonas de datos de los bancos, sacadas de los decodificadores de
tools/formatos.py: cada tramo que un decodificador recorre entero, con lo que
es y la rutina del juego que lo lee. Se escriben como directivas D en un
bloque al final de cada src/pNN.notes (entre las dos marcas de abajo); lo
demas de las notas no se toca.

Uso: zonas.py escribe     reescribe el bloque de cada banco
     zonas.py lista       las imprime
"""
import os
import sys
from collections import defaultdict

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

RAIZ = os.path.dirname(AQUI)
INI = "# ---- zonas de datos: las escribe tools/zonas.py, no tocar a mano ----"
FIN = "# ---- fin de las zonas de tools/zonas.py ----"

# habitaciones de cada banco de fase: las palabras de A004 hasta el primer
# dato (el banco 6 tiene 8: su palabra de A014 es otra tabla, la de p00:5F52)
HABITACIONES = {6: 8, 7: 10, 8: 11, 9: 9, 10: 33, 11: 8}
# Lo de los bancos de codigo que no es ni codigo trazado ni tabla de saltos,
# leido a mano. "Sin referencia": ningun operando lo apunta y el trazado no
# tiene puntos ciegos (todos los saltos indirectos estan resueltos), asi que
# ningun camino del programa llega ahi.
SIN_REF = ("; sin referencia: ningun operando del codigo apunta aqui y el trazado no tiene "
           "puntos ciegos, asi que ningun camino llega")
SUELTOS = [
    (0, 0x45CC, 0x45CF, "resto_45CC", "`pop af / ei / ret` detras del `ret` de p00:45CB" + SIN_REF),
    (0, 0x4A46, 0x4A47, "resto_4A46", "Un `ret` detras del `jp 0093h` de p00:4A43" + SIN_REF),
    (0, 0x5AAD, 0x5AAE, "resto_5AAD", "Un `ret` detras del `jr` de p00:5AAB" + SIN_REF),
    (0, 0x5FFD, 0x6000, "ld_ix_partido", "`ld ix,0C29Ch` que empieza aqui y acaba en p01:6000: el codigo "
     "sigue de largo del banco 0 al 1 (es codigo; el trazado por bancos no puede verla entera)"),
    (1, 0x6000, 0x6001, "ld_ix_partido_fin", "Ultimo byte del `ld ix,0C29Ch` de p00:5FFD"),
    (1, 0x643B, 0x643E, "resto_643B", "`jp 649Bh` detras del `jp 0000h` de p01:6438" + SIN_REF),
    (1, 0x7D41, 0x7D47, "resto_7D41", "`push af / ld a,(0C26Dh) / jr 7D51h`: otra entrada como las de "
     "p01:7D47 y p01:7D4D, con el contador de animacion de C26D" + SIN_REF),
    (2, 0x890A, 0x8913, "resto_890A", "`ld a,(0DA9Bh) / cp 4 / jr z / jr`" + SIN_REF),
    (2, 0x9B3B, 0x9B3F, "resto_9B3B", "`ld b,5 / jr 9B49h`: otra espera de segundos como las de "
     "p02:9B3F (50), 9B43 (8) y 9B47 (4)" + SIN_REF),
    (2, 0x9B67, 0x9B68, "resto_9B67", "Un byte (45h) entre el `ret` de p02:9B66 y la rutina de p02:9B68"
     + SIN_REF),
    (2, 0x9FFE, 0xA000, "resto_9FFE", "`3A FF`: el principio de un `ld a,(nnnn)` cortado por el final "
     "del banco" + SIN_REF),
    (0, 0x499B, 0x49A1, "texto_499B", "Seis losetas del marcador que p01:64B9 pinta con p00:5874 en "
     "6228h (b = 6)"),
    (0, 0x49A1, 0x49A5, "cuadros_49A1", "Cuatro numeros de sprite: p01:7D47 coge el (C28D>>2)&3 "
     "(p02:8450 le da esta tabla) y se lo pasa a p00:4ABA"),
    (0, 0x49A5, 0x49B3, "cuadros_49A5", "Numeros de sprite como los de 49A1, para p01:7D4D con el "
     "contador C24D (p02:8B91 le da esta tabla); de los 14 bytes la rutina solo puede leer los 4 "
     "primeros ((n>>2)&3)"),
    (0, 0x5927, 0x5935, "tabla_5927", "Palabras que p00:58B4 recorre con ix = 5925h + 2*b (b >= 1): "
     "se suman a HL"),
    (1, 0x78CA, 0x78CE, "tabla_78CA", "Cuatro bytes que p01:784F indexa con A"),
    (1, 0x7C66, 0x7C6A, "tabla_7C66", "Cuatro bytes que p01:7C4F pasa a p00:4ABA (b = 4)"),
    (2, 0x896E, 0x897B, "tabla_896E", "Bytes que p02:87FF indexa con A y suma a E203 (p02:88DA lee "
     "desde 8972h)"),
    (2, 0x9B22, 0x9B2A, "tabla_9B22", "Ocho bytes que p02:99DB recorre con el contador E3D0 (0-7)"),
    (2, 0x9EE0, 0x9EE8, "musica_canales", "Musica: el bit de cada canal (p02:9BB3, iy = 9EE0h + canal)"),
    (2, 0x9EE8, 0x9F00, "musica_notas", "Musica: los periodos del PSG de las 12 notas de la octava "
     "mas grave (p02:9D84; cada octava mas, un `srl b / rr c`)"),
]
NOMBRE_FASE = {6: "1", 7: "2", 8: "3 y 4", 9: "5", 10: "6", 11: "7"}


def zonas(rom):
    z = defaultdict(list)          # banco -> [(ini, fin, nombre, texto)]

    def pon(b, i, f, nom, txt):
        z[b].append((i, f, nom, txt))

    # --- imagenes (p00:5594 elige, p00:5613 descomprime; tools/formatos.py)
    def img(b, ix, nom, que, alto=212):
        v, tr, fin = F.imagen(rom, b, ix, 128, alto)
        for k, (bb, i, f) in enumerate(tr):
            ultimo = k == len(tr) - 1
            if ultimo and fin == "lleno":
                f += 1                 # el F0 de cierre, que no se llega a leer
            pon(bb, i, f, nom + ("_sigue" if k else ""),
                "%s, RLE de p00:5613%s%s" % (
                    que, "; viene de otro banco por E0/B0/A0 (p00:5629)" if k else "",
                    "; el F0 del final no se lee: p00:5660 acaba al llenar el rectangulo"
                    if ultimo and fin == "lleno" else "; acaba en F0"))

    img(12, 0xA000, "imagen0_clarisse", "Imagen 0 (Clarisse, la del titulo), de p00:560E")
    img(4, F.palabra(rom, 4, 0xA014), "imagen1_logo", "Imagen 1 (el logo), de p00:55F4 y p00:572F")
    img(5, 0xA000, "imagen2_lago", "Imagen 2 (el lago y el castillo), de p00:560E")
    for b, d, nom, que in (
            (13, 0xA002, "imagen3_terraza", "Imagenes 3-8, la base: la terraza (p00:5604)"),
            (13, 0xA004, "trozo_lupin", "Imagenes 4-8, trozo 1: Lupin (p00:56A5)"),
            (14, 0xA002, "trozo_zenigata", "Imagenes 5-8, trozo 2: Zenigata (p00:56BA)"),
            (14, 0xA004, "trozo_jigen", "Imagenes 6-8, trozo 3: Jigen (p00:56CB)"),
            (14, 0xA006, "trozo_goemon", "Imagenes 7-8, trozo 4: Goemon (p00:56DB)"),
            (14, 0xA008, "trozo_fujiko", "Imagen 8, trozo 5: Fujiko (p00:56EB)")):
        img(b, F.palabra(rom, b, d), nom, que, alto=255)

    # --- sprites (tabla E6F0; p00:4BFB patrones, p00:4BB8 colores)
    fichas = defaultdict(dict)
    for n in range(19):
        b, ficha, pat, c, cols = F.ficha_juego(rom, n)
        fichas[b].setdefault(ficha, []).append((n, pat, c, cols))
    for b, fs in fichas.items():
        orden = sorted(fs)
        n_dir = (orden[0] - 0xA000) // 2
        pon(b, 0xA000, orden[0], "directorio_sprites",
            "Directorio del banco %d: %d palabras, las fichas de los juegos de sprites (indice de la "
            "tabla E6F0, p00:4AEA y p00:4C1C)%s" % (
                b, n_dir, "; la de A014 son las losetas del marcador (p00:5998)" if b == 3 else
                "; la de A014 es la imagen 1 (p00:55F4)"))
        for k, ficha in enumerate(orden):
            n, pat, c, cols = fs[ficha][0]
            juegos = ", ".join(str(x[0]) for x in fs[ficha])
            sig = orden[k + 1] if k + 1 < len(orden) else None
            propios = sorted((i, f) for i, f in cols if pat <= i and (sig is None or i < sig))
            fin_pat = propios[0][0] if propios else (sig if sig else pat + 32 * c)
            pon(b, ficha, pat, "ficha_juego_%s" % juegos.replace(", ", "_"),
                "Ficha del juego de sprites %s: la palabra 0 apunta a los patrones y una palabra por "
                "patron con sus colores (p00:4BB8)" % juegos)
            pon(b, pat, fin_pat, "patrones_juego_%s" % juegos.replace(", ", "_"),
                "Patrones de 16x16 del juego %s (32 bytes, columna izquierda y derecha), %d; p00:4BFB "
                "los copia espejados a RAM" % (juegos, (fin_pat - pat) // 32))
            if propios:
                pon(b, propios[0][0], max(f for i, f in propios), "colores_juego_%s" % juegos.replace(", ", "_"),
                    "Colores de los sprites del juego %s: por sprite dos bytes de banderas y los bytes "
                    "nuevos (p00:4BC6, 16 lineas)" % juegos)

    # --- bancos de codigo: la cabecera y las tablas de saltos (src/pNN.nocode)
    pon(0, 0x4000, 0x4010, "cabecera",
        "Cabecera del cartucho: \"AB\", INIT = 0x%04X y STATEMENT, DEVICE, TEXT y reservado a 0"
        % F.palabra16(rom, 0, 0x4002))
    for b in range(3):
        for ln in open(os.path.join(RAIZ, "src", "p%02d.nocode" % b), encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                i, f, txt = ln.split(None, 2)
                pon(b, int(i, 16), int(f, 16), "tabla_%s" % i[2:].upper(),
                    txt[0].upper() + txt[1:] + ": las palabras son destinos de salto (las sigue el trazado)")

    # --- tablas pequenas y restos de los bancos de codigo, leidos uno a uno
    for b, i, f, nom, txt in SUELTOS:
        pon(b, i, f, nom, txt)

    # --- las losetas del marcador (banco 3 desde A014, p00:5998 / p00:4559)
    a = F.palabra(rom, 3, 0xA014)
    n = (0xC000 - a) // 32
    pon(3, a, a + 32 * n, "losetas_marcador",
        "Losetas de 8x8 del marcador y de los textos (%d, 32 bytes cada una): p00:5998 pone su "
        "principio en DABC y p00:4559 pinta la que toca (la 0x1B+fase en p00:59AD, las 0x33-0x36 "
        "de los mapas en p00:509D)" % n)

    # --- bancos de fase (p00:4FD4): directorio, losetas, mapas, listas
    for b, n in HABITACIONES.items():
        fa = NOMBRE_FASE[b]
        los, tab = F.palabra(rom, b, 0xA000), F.palabra(rom, b, 0xA002)
        pon(b, 0xA000, 0xA004 + 2 * n, "directorio_fase",
            "Directorio del banco de la fase %s (p00:4FD4): losetas (A000, p00:4FCD), tabla de listas "
            "(A002, p00:4FF3) y los mapas de las %d habitaciones (A004+2*h, p00:5000)" % (fa, n))
        mapas = sorted({F.mapa(rom, b, h)[1] for h in range(n)})
        pon(b, los, mapas[0][0], "losetas_fase",
            "Losetas de 8x8 de la fase %s, 32 bytes cada una (4 por linea, 2 puntos por byte): %d. "
            "p00:4559 pinta la que pide el mapa desde (DABC)" % (fa, (mapas[0][0] - los) // 32))
        for i, f in mapas:
            hs = [h for h in range(n) if F.mapa(rom, b, h)[1] == (i, f)]
            pon(b, i, f, "mapa_hab_%s" % "_".join("%02X" % h for h in hs),
                "Mapa de la habitacion %s de la fase %s: RLE de p00:5016 (EF fin, 80-BF racha, C0-FF "
                "secuencia hasta FF) a DB42, 32x22 losetas" % (", ".join("%02X" % h for h in hs), fa))
        pon(b, tab, tab + 2 * n, "tabla_listas",
            "Tabla de las listas de las %d habitaciones de la fase %s (p00:50FD: (A002)+2*h)" % (n, fa))
        listas = sorted({F.lista(rom, b, h)[2] for h in range(n)})
        for i, f in listas:
            hs = [h for h in range(n) if F.lista(rom, b, h)[2] == (i, f)]
            pon(b, i, f, "lista_hab_%s" % "_".join("%02X" % h for h in hs),
                "Lista de la habitacion %s de la fase %s (p00:5104): n, n fichas de 3 bytes a DA61 y un "
                "RLE (80+n racha, FF fin) sobre DB42" % (", ".join("%02X" % h for h in hs), fa))
    return z


def colas(rom, z):
    """Lo que queda al final de cada banco de datos detras de la ultima zona:
    si son solo 00 y FF, el relleno con el que se grabo la EPROM."""
    for b in range(3, 16):
        if not z.get(b):
            continue
        fin = max(f for i, f, n, t in z[b])
        if fin >= 0xC000:
            continue
        cola = bytes(F.byte(rom, b, x) for x in range(fin, 0xC000))
        if set(cola) <= {0x00, 0xFF}:
            z[b].append((fin, 0xC000, "relleno_final",
                         "Relleno hasta el final del banco: %d bytes, solo 00 y FF; nada lo lee "
                         "(ninguna zona de las de arriba llega aqui)" % len(cola)))


def main(argv):
    rom = F.carga_rom()
    z = zonas(rom)
    colas(rom, z)
    if argv[1:] == ["lista"]:
        for b in sorted(z):
            for i, f, nom, txt in sorted(z[b]):
                print("p%02d %04X-%04X %s" % (b, i, f, nom))
        return
    for b in range(16):
        p = os.path.join(RAIZ, "src", "p%02d.notes" % b)
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if INI in txt:
            txt = txt[:txt.index(INI)].rstrip("\n") + "\n"
        if z.get(b):
            txt += "\n" + INI + "\n"
            for i, f, nom, t in sorted(z[b]):
                txt += "D %#06x %#06x %s  %s\n" % (i, f, nom, t)
            txt += FIN + "\n"
        open(p, "w", encoding="utf-8", newline="\n").write(txt)


if __name__ == "__main__":
    main(sys.argv)
