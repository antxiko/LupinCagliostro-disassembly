#!/usr/bin/env python3
"""Los formatos de tools/formatos.py, contra la ROM y contra el juego ejecutado
(tools/lupin.py). Necesitan la ROM de la raiz."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

import formatos as F  # noqa: E402


class Formatos(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.rom = F.carga_rom()

    def test_imagenes_0_y_2_llenan_la_pantalla(self):
        # 128 x 212 bytes justos, sin llegar al F0 (p00:5660 acaba al llenar)
        v, tr, fin = F.imagen(self.rom, 12, 0xA000, 128, 212)
        self.assertEqual((len(v), fin), (27136, "lleno"))
        self.assertEqual(tr, [(12, 0xA000, 0xBF31), (13, 0xA008, 0xA138)])
        v, tr, fin = F.imagen(self.rom, 5, 0xA000, 128, 212)
        self.assertEqual(tr[-1], (15, 0xA018, 0xACB4))
        # detras, el F0 de cierre que el juego no llega a leer
        self.assertEqual(F.byte(self.rom, 13, 0xA138), 0xF0)
        self.assertEqual(F.byte(self.rom, 15, 0xACB4), 0xF0)

    def test_imagen_1_acaba_en_f0(self):
        v, tr, fin = F.imagen(self.rom, 4, F.palabra(self.rom, 4, 0xA014), 128, 212)
        self.assertEqual((fin, tr), ("F0", [(4, 0xB1BC, 0xBF58)]))

    def test_siete_fases(self):
        # la ficha 8 de E4E0 ya no apunta a la copia de RAM: siete fases
        bancos = [F.fase(self.rom, n)[0] for n in range(1, 8)]
        self.assertEqual(bancos, [6, 7, 8, 8, 9, 10, 11])
        b, c, f, sal, rej, p = F.fase(self.rom, 1)
        self.assertEqual((c, f, sal), (5, 3, (3, 3)))
        self.assertEqual(rej[sal[1] - 1][sal[0] - 1], 1)

    def test_habitaciones_de_32x22(self):
        for h in range(8):
            self.assertEqual(len(F.mapa(self.rom, 6, h)[0]), 32 * 22)

    def test_habitacion_contra_el_juego(self):
        # el juego ejecutado con el guion de lupin.py: al llegar a la partida
        # (p01:649B) y pintar la primera habitacion, la VRAM de 0x9200 es la
        # habitacion 01 de la fase 1 decodificada
        from lupin import Lupin, INIT, a_la_partida
        p = Lupin(self.rom)
        p.arranca_cartucho(INIT)
        a_la_partida(p)
        p.hasta(0x50D2)                    # p00:50D2: la habitacion pintada
        vram = bytes(p.vdp.vram[0x9200:0x9200 + 128 * 176])
        self.assertEqual(vram, F.habitacion_vram(self.rom, 6, 1))


if __name__ == "__main__":
    unittest.main()
