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


def main(argv):
    rom = F.carga_rom()
    z = zonas(rom)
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
