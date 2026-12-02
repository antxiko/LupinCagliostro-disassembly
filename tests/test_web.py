"""La web (docs/): las cifras de la portada son las medidas, cada pagina tiene su pareja, lo enlazado existe, no hay
nombres de otros juegos de la serie, y lo que cuentan Curiosidades lo dice la ROM."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def paginas():
    out = []
    for base in (DOCS, os.path.join(DOCS, "es")):
        for f in sorted(os.listdir(base)):
            if f.endswith(".md"):
                out.append(os.path.join(base, f))
    return out


def dir_rom(rom, banco, a):
    return rom[banco * 0x2000 + (a & 0x1FFF)]


class LaWeb(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import formatos as F
        cls.rom = F.carga_rom()

    def test_las_cifras_son_las_medidas(self):
        import contenido_web as W
        code = data = 0
        for b in range(16):
            with open(os.path.join(RAIZ, "work", "p%02d.trace.json" % b)) as f:
                t = json.load(f)
            for k, a, z in t["blocks"]:
                if k == "c":
                    code += z - a
                else:
                    data += z - a
        self.assertEqual((W.CODIGO, W.DATOS), (code, data))
        self.assertEqual(code + data, 131072)
        ins = com = rut = 0
        for b in range(16):
            for ln in open(os.path.join(RAIZ, "src", "cagliostro_p%02d.asm" % b), encoding="utf-8"):
                if re.match(r"^[A-Za-z_]\w*:", ln) and not ln.startswith("DATA_"):
                    rut += 1
                if b > 2:
                    continue
                m = re.match(r"^\t.*;([0-9a-f]{4})(.*)$", ln)
                if m and not ln.startswith(("\tdefb", "\tdefw")):
                    ins += 1
                    com += ";" in m.group(2)
        self.assertEqual((W.RUTINAS, W.INSTRUCCIONES, W.COMENTARIOS), (rut, ins, com))
        self.assertGreaterEqual(100.0 * com / ins, 40.0)

    def test_cada_pagina_tiene_pareja(self):
        import contenido_web as W
        for bloque in W.PAGINAS:
            for en, es, *_ in bloque:
                self.assertTrue(os.path.exists(os.path.join(DOCS, en.replace(".html", ".md"))), en)
                self.assertTrue(os.path.exists(os.path.join(DOCS, "es", es.replace(".html", ".md"))), es)

    def test_lo_enlazado_existe(self):
        for ruta in paginas():
            texto = open(ruta, encoding="utf-8").read()
            for m in re.finditer(r"\]\(([^)#]+\.(?:png|gif|mp3))\)", texto):
                destino = os.path.normpath(os.path.join(os.path.dirname(ruta), m.group(1)))
                self.assertTrue(os.path.exists(destino), "%s -> %s" % (ruta, m.group(1)))

    def test_sin_nombres_de_otros_juegos(self):
        prohibidos = ("Konami", "Malaya", "Pony Canyon", "Higemaru", "Capcom", "Golvellius", "Compile", "Alcazar",
                      "Activision", "Snatcher", "Rastan", "Taito", "consola", "console")
        extra = [os.path.join(RAIZ, f) for f in ("README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md",
                                                 "LICENSE")]
        extra += [os.path.join(RAIZ, "tools", f) for f in ("contenido_web.py", "make_web.py", "jekyll.py")]
        extra += [os.path.join(DOCS, "index.html"), os.path.join(DOCS, "es", "index.html")]
        for ruta in paginas() + [x for x in extra if os.path.exists(x)]:
            texto = open(ruta, encoding="utf-8").read()
            for p in prohibidos:
                self.assertNotIn(p, texto, "%s: %s" % (ruta, p))

    def test_lo_que_dicen_las_curiosidades(self):
        r = self.rom
        # el final del banco 11 es la copia del banco 10: 955 de 956 bytes
        self.assertEqual(sum(dir_rom(r, 11, a) == dir_rom(r, 10, a) for a in range(0xBC44, 0xC000)), 955)
        # las canciones 7, 8 y 9 apuntan a la misma lista (B0DA)
        t = [dir_rom(r, 15, 0xB008 + 2 * i) | dir_rom(r, 15, 0xB009 + 2 * i) << 8 for i in range(10)]
        self.assertEqual(t[7:10], [0xB0DA] * 3)
        # CALIOSTRO, en numeros de loseta, en el banco 15
        b15 = r[15 * 0x2000:16 * 0x2000]
        self.assertIn(bytes((0x03, 0x01, 0x0C, 0x09, 0x0F, 0x13, 0x14, 0x12, 0x0F)), b15)
        # los F0 que no se leen
        self.assertEqual((dir_rom(r, 13, 0xA138), dir_rom(r, 15, 0xACB4)), (0xF0, 0xF0))
        # jp 0000h y detras jp 649Bh
        self.assertEqual(bytes(dir_rom(r, 1, a) for a in range(0x6438, 0x643E)), bytes.fromhex("c30000c39b64"))


if __name__ == "__main__":
    unittest.main()
