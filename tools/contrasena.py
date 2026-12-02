#!/usr/bin/env python3
"""Las contrasenas generadas: lo que hace p01:65EE (al acabar una fase) y lo que comprueba p01:64CD (al
escribirla), en Python, y su cotejo con la rutina del cartucho ejecutada (tests/test_web.py).

Una contrasena son 10 letras. La letra 8 es la clave: I + k (k = 0-6). La clave elige la permutacion k de la
tabla de RAM EBF0 (7 x 10 bytes, banco 13): para cada posicion, que campo lleva (p01:666D): 0 relleno al azar
(A + r), 1 la fase (P + fase), 2 la comprobacion, 3 y 4 los nibbles bajo y alto del dinero (A + n, D + n), 5 el
byte E16E (F + n), 6 el arma E1C7 (U + n), 7 la clave, 8 nada. La letra 3 es la comprobacion: I + la suma de
los valores de los campos, mod 16 (p01:66DD).

Uso: contrasena.py <fase> [dinero] [arma] [clave]   (dinero 0-4095, arma 0-3, clave 0-6)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402


def permutacion(rom, k):
    return [F.ram13(rom, 0xEBF0 + 10 * k + i) for i in range(10)]


def genera(rom, fase, dinero=0, e16e=0, arma=1, clave=0, azar=0):
    """Las 10 letras ASCII que pide el juego para empezar en `fase`, como las ensena p01:65EE (que pone la
    fase siguiente a la que acaba: aqui ya es la fase en la que se empieza)."""
    vals, letras = [], []
    for campo in permutacion(rom, clave):
        v, base = {0: (azar & 15, 0x41), 1: (fase, 0x50), 2: (10, 0x43), 3: (dinero & 15, 0x41),
                   4: (dinero >> 4 & 15, 0x44), 5: (e16e & 15, 0x46), 6: (arma, 0x55), 7: (clave, 0x49),
                   8: (0, 0)}[campo]
        vals.append(v)
        letras.append(base + v)
    suma = sum(vals) & 15
    letras[2] = 0x49 + suma
    return bytes(letras).decode("ascii")


if __name__ == "__main__":
    a = [int(x) for x in sys.argv[1:]] + [0, 1, 0][len(sys.argv) - 2:]
    rom = F.carga_rom()
    print(genera(rom, a[0], dinero=a[1] & 0xFF, e16e=a[1] >> 8, arma=a[2], clave=a[3]))
