#!/usr/bin/env python3
"""Las contrasenas: las 11 fijas de la tabla EB70 y las generadas por tools/contrasena.py (lo que hace
p01:65EE), comprobadas con la rutina del propio cartucho (p01:63E6 / p01:64CD) ejecutada en tools/lupin.py."""
import copy
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import contrasena as C  # noqa: E402
from lupin import Lupin, INIT  # noqa: E402

FIJAS = ["AHO", "BAKA", "SQRAIQOMGO", "YPJPMPPMR", "SQRPMRGO", "SQRYEPGO", "SQRYJTRRGO", "SQRGPITGO",
         "SQRGOBRGO", "SQRDOCGO", "SQRDRBRMGO"]


class Contrasenas(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.rom = F.carga_rom()
        p = Lupin(cls.rom)
        p.arranca_cartucho(INIT)
        p.hasta(0x5DD8)                         # el titulo: la RAM de E480 ya copiada
        cls.p = p

    def descifra(self, pw):
        q = copy.deepcopy(self.p)
        q.mem[0xDEFA:0xDEFA + 10] = pw.encode()
        q.mem[0xDEF9] = 10
        q.llama(0x64CD)
        return q

    def test_las_fijas(self):
        leidas = []
        for i in range(11):
            b = bytes(F.ram13(self.rom, 0xEB70 + 10 * i + k) for k in range(10))
            leidas.append(b.split(b"\0")[0].decode("ascii"))
        self.assertEqual(leidas, FIJAS)

    def test_las_generadas_las_acepta_el_juego(self):
        for fase in range(1, 8):
            for clave in range(7):
                q = self.descifra(C.genera(self.rom, fase, dinero=0x5A, e16e=1, arma=2, clave=clave, azar=fase))
                self.assertEqual((q.a, q.mem[0xDAB1], q.mem[0xE16D], q.mem[0xE16E], q.mem[0xE1C7]),
                                 (0, fase, 0x5A, 1, 2), (fase, clave))

    def test_con_la_zantetsuken(self):
        q = self.descifra(C.genera(self.rom, 7, dinero=0xE7, e16e=3, arma=3))
        self.assertEqual((q.a, q.mem[0xDAB1], q.mem[0xE16D] | q.mem[0xE16E] << 8, q.mem[0xE1C7],
                          q.mem[0xE1C2]), (0, 7, 999, 3, 1))

    def test_una_letra_cambiada_no_vale(self):
        pw = C.genera(self.rom, 3)
        mala = pw[:5] + chr(ord(pw[5]) ^ 1) + pw[6:]
        self.assertEqual(self.descifra(mala).a, 0xFF)


if __name__ == "__main__":
    unittest.main()
