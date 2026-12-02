"""Sprites y textos contra el cartucho ejecutado (tools/lupin.py, con el guion de a_la_partida).

- Sprites: p00:41AB carga los 43h patrones del juego 0 (Lupin) a C50E con p00:4BFB, que guarda cada patron con
  la columna derecha primero y cada byte con los bits al reves (el patron espejado). Lo que hay en C50E al llegar
  a p00:41B4 (tras el menu y la partida nueva de p01:649B, que vuelve) es lo que da formatos.juego(0), espejado igual.
- Textos: cada vez que el programa entra en p00:5874 (pinta B losetas desde DE) se apunta DE y B; formatos.texto
  los lee de la copia del banco 13 y tienen que ser los mismos bytes que hay en la RAM y decir lo que dice la web.
"""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

import formatos as F  # noqa: E402
from lupin import Lupin, INIT, a_la_partida  # noqa: E402


def al_reves(b):
    return int("{:08b}".format(b)[::-1], 2)


class Mira(Lupin):
    def __init__(self, rom):
        super().__init__(rom)
        self.textos = []

    def paso(self):
        if self.pc == 0x5874:
            self.textos.append(((self.d << 8) | self.e, self.b))
        Lupin.paso(self)


class Ejecutado(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = F.carga_rom()
        cls.p = Mira(cls.rom)
        cls.p.arranca_cartucho(INIT)
        a_la_partida(cls.p)
        cls.p.hasta(0x41B4)            # p00:41B4: p01:649B ha vuelto y p00:41B1 ha cargado los patrones

    def test_patrones_de_lupin(self):
        banco, idx, ram, ficha, pat = F.juego(self.rom, 0)
        esperado = bytearray()
        for i in range(0x43):
            a = pat + 32 * i
            der = [F.byte(self.rom, banco, a + 16 + k) for k in range(16)]
            izq = [F.byte(self.rom, banco, a + k) for k in range(16)]
            esperado += bytes(al_reves(v) for v in der + izq)
        self.assertEqual(bytes(self.p.mem[0xC50E:0xC50E + 0x43 * 32]), bytes(esperado))

    def test_textos_pintados(self):
        dichos = []
        for de, b in self.p.textos:
            self.assertEqual(bytes(self.p.mem[de:de + b]),
                             bytes(F.ram13(self.rom, de + i) for i in range(b)), "%04X" % de)
            dichos.append(F.texto(self.rom, de, b))
        todo = " | ".join(dichos)
        for t in ("PLEASE GAME SELECT", "GAME START", "PASS WORD START", "TOHO CINEFILE-SOFT LIBRARY", "PRESENTS"):
            self.assertIn(t, todo)
        self.assertNotIn("[", todo)        # ninguna loseta sin su letra


if __name__ == "__main__":
    unittest.main()
