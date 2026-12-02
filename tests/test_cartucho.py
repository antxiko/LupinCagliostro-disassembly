#!/usr/bin/env python3
"""Lo que se ha MEDIDO del cartucho, clavado para que no se deshaga solo.

Estas comprobaciones necesitan la ROM. Si no esta, NO se saltan: se hacen
sobre la ROM que sale de reensamblar el listado publicado (src/*.asm) con
pasmo, que es la misma byte a byte (make verify lo comprueba). Un test que se
salta no comprueba nada.

Cada una corresponde a una afirmacion de las notas o de la web, y todas leen
el binario: ninguna compara una constante contra si misma.
"""
import hashlib
import os
import re
import subprocess
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

from paginas import ORG, TAM_PAGINA, N_PAGINAS, ESCRITURAS, NO_ES_CODIGO, mide  # noqa: E402

ROM = os.path.join(RAIZ, "cagliostro.rom")
SHA = "91d7dac4fe0c08052b77f0800d39a7f1e09ab0d5b4fce5b9becb4e081be5b53c"


def carga_rom():
    """La ROM de la raiz o, si no esta, la del listado reensamblado."""
    if os.path.exists(ROM):
        return open(ROM, "rb").read()
    trozos = []
    with tempfile.TemporaryDirectory() as tmp:
        for p in range(N_PAGINAS):
            asm = os.path.join(RAIZ, "src", "cagliostro_p%02d.asm" % p)
            out = os.path.join(tmp, "p%02d.bin" % p)
            subprocess.run(["pasmo", "--bin", asm, out], check=True,
                           capture_output=True)
            trozos.append(open(out, "rb").read())
    return b"".join(trozos)


class Cartucho(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.rom = carga_rom()

    def pb(self, banco, addr, n):
        """n bytes del banco leidos por su direccion de ejecucion."""
        o = banco * TAM_PAGINA + (addr - ORG[banco])
        return self.rom[o:o + n]

    def w(self, banco, addr):
        b = self.pb(banco, addr, 2)
        return b[0] | b[1] << 8

    def test_rom_entera(self):
        self.assertEqual(len(self.rom), 16 * 8192)
        self.assertEqual(hashlib.sha256(self.rom).hexdigest(), SHA)

    def test_cabecera_e_init(self):
        # "AB" e INIT en 0x4048
        self.assertEqual(self.pb(0, 0x4000, 4), b"AB\x48\x40")

    def test_init_fija_los_bancos_1_y_2(self):
        # p00:4094 ld a,1 / ld (687Fh),a / ld a,2 / ld (707Fh),a
        self.assertEqual(self.pb(0, 0x4094, 10), bytes.fromhex("3e01327f683e02327f70"))

    def test_ascii8_y_regla_de_org(self):
        # en los bancos de codigo solo hay las cuatro escrituras al mapper que
        # dice paginas.py (y el falso de p00:5927, que es datos)
        vistas = mide(self.rom)
        pcs = sorted(pc for pc, _ in vistas)
        self.assertEqual(pcs, sorted(set(ESCRITURAS) | set(NO_ES_CODIGO)))
        # ni una escritura a los registros de Konami (0x5000/0x9000/0xB000)
        for b in range(3):
            trozo = self.rom[b * TAM_PAGINA:(b + 1) * TAM_PAGINA]
            for reg in (b"\x32\x00\x50", b"\x32\x00\x90", b"\x32\x00\xb0"):
                self.assertNotIn(reg, trozo)

    def test_cambia_banco_a000(self):
        # p00:45DA di / ld (E1A4),a / ld (782F),a / ei / ret; p00:45CF pone el
        # 15 y p00:45D3 repone la copia
        self.assertEqual(self.pb(0, 0x45DA, 9), bytes.fromhex("f332a4e1322f78fbc9"))
        self.assertEqual(self.pb(0, 0x45CF, 11), bytes.fromhex("3e0f18033aa4e1322f78c9"))

    def test_interrupcion_en_h_timi(self):
        # p00:405E ld a,C3h / ld (FD9Fh),a / ld hl,4010h / ld (FDA0h),hl
        self.assertEqual(self.pb(0, 0x405E, 11), bytes.fromhex("3ec3329ffd21104022a0fd"))

    def test_llamada_con_el_banco_15(self):
        # p00:45BE di / push af / call 45CF (banco 15) / pop af / call 9B87 /
        # call 45D3 (repone el banco) / ei / ret
        self.assertEqual(self.pb(0, 0x45BE, 14), bytes.fromhex("f3f5cdcf45f1cd879bcdd345fbc9"))

    def test_makefile_y_paginas_dicen_lo_mismo(self):
        mk = open(os.path.join(RAIZ, "Makefile"), encoding="utf-8").read()
        for p in range(N_PAGINAS):
            m = re.search(r"^ORG_%02d = (0x[0-9a-f]+)$" % p, mk, re.M)
            self.assertEqual(int(m.group(1), 16), ORG[p], "banco %d" % p)

    def test_tabla_en_linea(self):
        # p00:447D di / ex (sp),hl / push af / push de / add a,a / add a,l ...
        # ex de,hl / pop de / pop af / ex (sp),hl / ei / ret
        self.assertEqual(self.pb(0, 0x447D, 5), bytes.fromhex("f3e3f5d587"))
        self.assertEqual(self.pb(0, 0x448A, 6), bytes.fromhex("ebd1f1e3fbc9"))
        # la de p00:4158: ocho palabras y el primer destino justo detras
        t = [self.w(0, 0x415B + 2 * i) for i in range(8)]
        self.assertEqual(t[0], 0x416B)
        self.assertTrue(all(0x4000 <= x < 0x6000 for x in t))

    def test_planificador(self):
        # p00:4A98 mete HL en la cola de 0xDF53 (puntero 0xDA5B); p00:4A6E la
        # saca (puntero 0xDA59); p00:419B salta con jp (hl)
        self.assertEqual(self.pb(0, 0x4A99, 4), bytes.fromhex("dd2153df"))
        self.assertEqual(self.pb(0, 0x4A9D, 4), bytes.fromhex("ed5b5bda"))
        self.assertEqual(self.pb(0, 0x4A6E, 4), bytes.fromhex("dd2153df"))
        self.assertEqual(self.pb(0, 0x419B, 6), bytes.fromhex("f3cd6e4afbe9"))
        # las tareas encoladas: 78 `ld hl,nn / call 4A98` en los bancos 0-2
        n = len(re.findall(rb"\x21..\xcd\x98\x4a", self.rom[:3 * TAM_PAGINA], re.S))
        self.assertEqual(n, 78)


if __name__ == "__main__":
    unittest.main()
