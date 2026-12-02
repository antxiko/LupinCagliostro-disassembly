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
    (0, 0x499B, 0x49A1, "texto_499B", "El texto \"MISS !\" (seis losetas del marcador) que p01:64B9 pinta con p00:5874 en "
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
# La copia de RAM E480-ED7F (banco 13, B700-BFFF; p00:45E3 la copia en el
# arranque). Cada tabla con su lector; los huecos de ceros entre ellas, aparte.
CEROS = "Ceros entre dos tablas; ninguna rutina los lee (las de al lado tienen su tamano medido)"
RAM13 = [
    (0xE480, 0xE488, "ram_E480", "Cuatro palabras: p01:6894, 689D, 68D2 y 68DB ponen una en HL"),
    (0xE488, 0xE490, "ram_E488", "Ocho bytes indexados 0-7 (p01:6FF0: E1AC & 7; p01:6CCD y 6FE6) a E1BF"),
    (0xE490, 0xE494, "ram_E490", "Cuatro bytes que indexa p01:6DBE"),
    (0xE494, 0xE49B, "ram_E494", "Un byte por fase: la habitacion que p01:6B30 compara con DAB9"),
    (0xE49B, 0xE4A9, "ram_E49B", "Dos bytes por fase (p01:6B43, (fase-1)*2): el primero se compara con C22D"),
    (0xE4A9, 0xE4B0, "ceros_E4A9", CEROS),
    (0xE4B0, 0xE4B4, "ram_E4B0", "Cuatro bytes indexados con un contador & 3 (p01:7A25, p02:8A83)"),
    (0xE4B4, 0xE4C4, "ram_E4B4", "Dieciseis bytes que p02:8A21 recorre con E215 (0-0F)"),
    (0xE4C4, 0xE4D4, "ram_E4C4", "Dieciseis bytes que p02:8B00 recorre con E215 (hasta 10h)"),
    (0xE4D4, 0xE4E0, "ceros_E4D4", CEROS),
    (0xE4E0, 0xE4EE, "fases_punteros", "Las fichas de las 7 fases (p00:4E92, (fase-1)*2; tools/formatos.py fase)"),
    (0xE4EE, 0xE582, "fases_fichas", "Fichas de las 7 fases: banco, columnas/filas, salida y rejilla de habitaciones (p00:4E9B)"),
    (0xE582, 0xE590, "ceros_E582", CEROS),
    (0xE590, 0xE670, "paletas_fase", "Paletas de las 7 fases, 16 colores RB,G (p00:4E78 y p01:671D: E590+32*(fase-1))"),
    (0xE670, 0xE6F0, "paletas_imagenes", "Paletas de las imagenes: E670 la 0, E690 la 1, E6B0 las 3-8, E6D0 la 2 (p00:55B5-55C4)"),
    (0xE6F0, 0xE73C, "juegos_sprites", "Los 19 juegos de sprites: banco, indice del directorio, puntero a su lista de cuadros (p00:4AD1, p00:4C10)"),
    (0xE73C, 0xE8B0, "cuadros_sprites", "Listas de cuadros de los juegos de sprites: los numeros de patron de cada cuadro (p00:4B5E), desde los punteros de E6F0"),
    (0xE8B0, 0xE930, "marcador_E8B0", "El marcador: 32x4 losetas (STAGE, LUPIN, LIFE, SCORE, CUP...) que p00:46E3 pinta"),
    (0xE930, 0xE960, "fundido_titulo", "24 colores (RB,G) del fundido del logo: p00:4985 coge el (E1BF-1), con tope 18h"),
    (0xE960, 0xE964, "fundido_titulo_mas", "Dos colores mas como los de E930 (77 07): el tope de 18h de p00:497A no deja leerlos"),
    (0xE964, 0xE970, "ceros_E964", CEROS),
    (0xE970, 0xEAD8, "paletas_E970", "20 pasos de 9 colores (18 bytes): p01:627F los pone uno a uno (p01:62DB, colores 2-10)"),
    (0xEAD8, 0xEAE0, "ceros_EAD8", CEROS),
    (0xEAE0, 0xEAFA, "texto_toho", "Texto \"TOHO CINEFILE-SOFT LIBRARY\" (26 losetas, p00:5DFE)"),
    (0xEAFA, 0xEB00, "ceros_EAFA", CEROS),
    (0xEB00, 0xEB08, "texto_presents", "Texto \"PRESENTS\" (p00:5E09)"),
    (0xEB08, 0xEB18, "ceros_EB08", CEROS),
    (0xEB18, 0xEB2A, "texto_select", "Texto \"PLEASE GAME SELECT\" (p00:5E70)"),
    (0xEB2A, 0xEB30, "ceros_EB2A", CEROS),
    (0xEB30, 0xEB3A, "texto_start", "Texto \"GAME START\" (p00:5E7B)"),
    (0xEB3A, 0xEB40, "ceros_EB3A", CEROS),
    (0xEB40, 0xEB4F, "texto_password", "Texto \"PASS WORD START\" (p00:5E86)"),
    (0xEB4F, 0xEB50, "ceros_EB4F", CEROS),
    (0xEB50, 0xEB59, "texto_gameover", "Texto \"GAME OVER\" (p01:6179)"),
    (0xEB59, 0xEB70, "ceros_EB59", CEROS),
    (0xEB70, 0xEBDE, "contrasenas", "Las 11 contrasenas, 10 bytes ASCII acabados en 0 (p01:63E6): AHO y BAKA reinician (p01:6438 `jp 0000h`), SQRAIQOMGO pone E1A7 (vidas sin fin, p00:41D4), YPJPMPPMR pone E1A6, y SQRPMRGO ... SQRDRBRMGO empiezan en las fases 1-7"),
    (0xEBDE, 0xEBE9, "texto_password_2", "Texto \"PASS WORD -\" (p01:6356)"),
    (0xEBE9, 0xEBF0, "ceros_EBE9", CEROS),
    (0xEBF0, 0xEC36, "ram_EBF0", "Siete fichas de 10 bytes (p01:6731: EBF0 + 10*A)"),
    (0xEC36, 0xEC38, "ceros_EC36", CEROS),
    (0xEC38, 0xEC44, "texto_password_3", "Texto \"PASS WORD - \" (p01:6651)"),
    (0xEC44, 0xEC48, "ceros_EC44", CEROS),
    (0xEC48, 0xEC68, "ram_EC48", "16 parejas de bytes que p01:7E61 y p01:7F87 recorren con un contador & 0Fh"),
    (0xEC68, 0xEC7C, "texto_copyright", "Texto \"(c)monki-panchi TMS YTV NTV\" en las losetas 43-49 (p00:57B5)"),
    (0xEC7C, 0xEC80, "ceros_EC7C", CEROS),
    (0xEC80, 0xEC8B, "texto_hiscore", "Texto \"HI SCORE - \" (p01:6184); p01:619C pinta desde EC83 \"SCORE - \""),
    (0xEC8B, 0xEC90, "ceros_EC8B", CEROS),
    (0xEC90, 0xED10, "pantalla_EC90", "Pantalla de 32x4 losetas que p01:6629 pinta con las del banco 13 (A006); desde ECF8 es a la vez la lista de cuadros del juego 11 (E6F0)"),
    (0xED10, 0xED28, "cuadros_11_18", "Sigue la lista de cuadros del juego 11 y desde ED1C la del 18 (punteros de E6F0)"),
    (0xED28, 0xED48, "paleta_ED28", "Paleta de 16 colores que p00:57D1 funde (p00:57D9)"),
    (0xED48, 0xED80, "relleno_ED48", "Un CD y FF hasta el final de la copia: relleno, ninguna rutina llega"),
]
NOMBRE_FASE = {6: "1", 7: "2", 8: "3 y 4", 9: "5", 10: "6", 11: "7"}


def zonas(rom):
    z = defaultdict(list)          # banco -> [(ini, fin, nombre, texto)]

    def pon(b, i, f, nom, txt):
        if i >= f:
            return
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

    # --- banco 13: directorio, losetas de la pantalla de EC90 y la copia de RAM
    pon(13, 0xA000, 0xA008, "directorio_13",
        "Directorio del banco 13: A000 donde sigue una imagen tras E0 (p00:5718), A002 la terraza "
        "(p00:5604), A004 el trozo de Lupin (p00:56A5), A006 las losetas de la pantalla de EC90 (p01:6623)")
    a = F.palabra(rom, 13, 0xA006)
    n = (0xB700 - a) // 32
    pon(13, a, a + 32 * n, "losetas_EC90",
        "%d losetas de 8x8 (32 bytes) que p01:6623 pone en DABC para pintar la pantalla de 32x4 de EC90 "
        "(p01:6632)" % n)
    if a + 32 * n < 0xB700:
        pon(13, a + 32 * n, 0xB700, "losetas_EC90_resto",
            "%d bytes detras de la ultima loseta entera, hasta la copia de RAM: medio dibujo que "
            "p00:4559 solo leeria con un numero de loseta que no aparece en EC90" % (0xB700 - a - 32 * n))
    for r0, r1, nom, txt in RAM13:
        pon(13, 0xB700 + r0 - 0xE480, 0xB700 + r1 - 0xE480, nom,
            "[RAM %04X-%04X, copia de p00:45E3] %s" % (r0, r1, txt))

    # --- banco 15: directorio, tablas del final y la musica
    w = lambda i: F.palabra(rom, 15, 0xA000 + 2 * i)          # noqa: E731
    pon(15, 0xA000, 0xA018, "directorio_15",
        "Directorio del banco 15: A000 donde sigue una imagen tras A0 (p00:5718), A002 losetas (p00:5F24), "
        "A004/A006 texto del final y su largo (p01:61D3), A008/A00A tablas por fase (p02:9279, p02:92E7), "
        "A00C sprites del final (p01:62A0), A00E/A010 texto y su largo (p01:604E), A012 direcciones de VRAM "
        "(p00:4464), A014 registros del VDP (p00:444E), A016 (p01:605F)")
    pon(15, w(1), w(1) + 12 * 32, "losetas_5F24",
        "12 losetas de 8x8 que p00:5F24 pone en DABC y p00:5F33 pinta en 3 filas de 4")
    pon(15, w(1) + 12 * 32, w(2), "resto_tras_losetas_5F24",
        "Bytes entre las 12 losetas de p00:5F33 y el texto de A004: ningun lector llega (p00:5F2F pinta 12)")
    pon(15, w(2), w(2) + w(3), "texto_final",
        "Texto del final, %d bytes que p01:61D3 copia a DB42 y p01:61EC.. pinta por trozos: \"MERCI BEAUCOUP, "
        "LUPIN\", \"RIEN DE SERVICE\", \"LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO\", \"M,M,M ...\"" % w(3))
    pon(15, w(4), w(5), "tabla_fase_A008",
        "Ocho bytes por fase (p02:934E: (fase-1)*8): dos rangos (C22D y C22C, p02:9323) y una direccion "
        "(byte alto primero)")
    pon(15, w(5), w(6), "tabla_fase_A00A",
        "Fichas de 8 bytes como las de A008 para p02:92E7; caben %d antes de la tabla de A00C" % ((w(6) - w(5)) // 8))
    pon(15, w(6), w(6) + 0x18, "sprites_final",
        "24 bytes que p01:62A0 copia a C26C: seis sprites (Y, X, patron, color)")
    pon(15, w(7), w(7) + w(8), "texto_EE00",
        "Texto de %d losetas que p01:604E copia a EE00" % w(8))
    pon(15, w(9), w(9) + 10, "vram_C185",
        "Cinco direcciones de VRAM que p00:4464 copia a C185 (la pagina de pintar es la primera)")
    a = w(10)
    while F.byte(rom, 15, a) != 0xFF:
        a += 2
    pon(15, w(10), a + 1, "registros_vdp",
        "Parejas registro, valor del VDP que p00:4451 escribe hasta el FF: SCREEN 5 de 212 lineas")
    pon(15, w(11), w(11) + 0x12, "tabla_EF80",
        "18 bytes que p01:605F copia a EF80 (p01:606A los recorre con IX)")
    pon(15, w(11) + 0x12, 0xB000, "resto_AFB8",
        "Bytes hasta la musica que no lee ninguna de las tablas de arriba (ni operando del codigo apunta aqui)")
    pon(15, 0xB000, 0xB008, "musica_directorio",
        "Directorio de la musica: INIT lo copia a F200 (p00:40B3 -> p02:9B68): canciones, duraciones y "
        "las dos tablas de envolventes")
    tc = F.palabra(rom, 15, 0xB000)
    pon(15, tc, tc + 2 * 38, "musica_canciones",
        "Las 38 entradas (p02:9B94): 0-9 musicas de tres voces (canales 80h-82h), 10-37 efectos")
    pon(15, F.palabra(rom, 15, 0xB002), F.palabra(rom, 15, 0xB002) + 32, "musica_duraciones",
        "Las 32 duraciones de los bytes 80-DF de las voces (p02:9DAD: indice n-80h)")
    for k, q in ((4, "p02:9F6D, orden E1"), (6, "p02:9F56, orden E0")):
        t = F.palabra(rom, 15, 0xB000 + k)
        pon(15, t, t + 16, "musica_envolventes_%d" % k,
            "Ocho punteros a envolventes (%s): parejas (cuenta, valor) que recorre p02:9F84/9F9F" % q)
    env = sorted({F.palabra(rom, 15, F.palabra(rom, 15, 0xB000 + k) + 2 * i) for k in (4, 6) for i in range(8)})
    fin_env = env[-1] + 2
    pon(15, env[0], fin_env, "musica_envolventes",
        "Las 16 envolventes, parejas (cuenta, valor) sin fin: cada una acaba en `FF 00` (255 cuadros con "
        "el ultimo valor) y la siguiente empieza detras")
    cov = set()
    for n in range(38):
        fichas, (i, e) = F.cancion(rom, n)
        cov |= set(range(i, e))
        for ch, p in fichas:
            cov |= F.voz(rom, p)[0]
    tramos, ini = [], None
    for x in range(min(cov), max(cov) + 2):
        if x in cov and ini is None:
            ini = x
        elif x not in cov and ini is not None:
            tramos.append((ini, x))
            ini = None
    for i, f in tramos:
        pon(15, i, f, "musica_voces_%04X" % i,
            "Listas de voces de las canciones y sus voces: notas, duraciones y ordenes E0-EF "
            "(tools/formatos.py cancion y voz recorren cada una como p02:9BA8 y p02:9C43)")
    for (i, f), (i2, f2) in zip(tramos, tramos[1:]):
        if f < i2:
            pon(15, f, i2, "musica_sin_leer_%04X" % f,
                "%d byte(s) FF entre dos voces: la de delante acaba en EF antes" % (i2 - f))
    pon(15, fin_env, 0xC000, "relleno_final",
        "Un C6 y FF hasta el final del banco: relleno, ninguna tabla llega aqui")

    # --- lo que queda de los bancos de datos, mirado uno a uno
    a = F.palabra(rom, 6, 0xA014)
    pon(6, 0xA014, 0xA016, "directorio_fase_A014",
        "Palabra 10 del directorio del banco 6: las 12 losetas que p00:5F52 pinta en 3 filas de 4")
    pon(6, a, a + 12, "losetas_5F52",
        "12 numeros de loseta de la fase 1 que p00:5F5A pinta en 3 filas de 4 (p00:5F56: bc = 0403h)")
    pon(14, 0xA000, 0xA00A, "directorio_14",
        "Directorio del banco 14: A000 donde sigue el trozo de Lupin tras B0 (p00:5718) y los trozos de "
        "Zenigata, Jigen, Goemon y Fujiko (A002-A008, p00:56BA-56EB)")
    pon(11, 0xBC44, 0xC000, "copia_del_banco_10",
        "Copia de lo que hay en el banco 10 en estas mismas direcciones (955 de 956 bytes iguales: las "
        "listas de sus habitaciones 05-1F y su relleno): el banco 11 se monto sobre la imagen del 10 y esto "
        "quedo detras de lo suyo. Ninguna palabra del directorio del 11 ni operando del codigo apunta aqui")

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


RESTOS = {5: ("resto_imagen", "un final de imagen RLE (rachas 01-0F y un F0)"),
          7: ("resto_listas", "el RLE de una lista de habitacion (80+n, n)"),
          14: ("resto_imagen", "bytes de imagen RLE que acaban en `EF FF E0 00 00`, sin F0")}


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
        if b in RESTOS:
            nom, forma = RESTOS[b]
            z[b].append((fin, 0xC000, nom,
                         "Resto detras de lo ultimo del banco, con la forma de %s y despues FF: no lo "
                         "apunta ninguna palabra del directorio ni operando del codigo, y no es copia de "
                         "otro banco" % forma))
        elif set(cola) <= {0x00, 0xFF}:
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
