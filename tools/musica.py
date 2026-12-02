#!/usr/bin/env python3
"""Las musicas del cartucho, EJECUTANDO su propio motor (tools/motor_musica.py, generico).

El motor esta en el banco 2 (p02:9B87 pide, p02:9C13 es el paso de cada cuadro, que la interrupcion llama con
el banco 15 en 0xA000) y lee sus canciones del banco 15. Como en el arranque del juego (p00:40B0), antes se
copia el directorio de B000 a F200 (p02:9B68 con HL = B000) y se calla todo (p02:9B71). El motor escribe el PSG
por la BIOS (WRTPSG, 0x0093): motor_musica.py apunta esas escrituras cuadro a cuadro.

Solo las musicas (0-9); los efectos (10-37) no se publican. Donde suena cada una, leido en el codigo: las
llamadas a p00:45BE con A fijo y la musica de cada fase (p00:42AF-4372, A en p00:436F).

Uso:  musica.py mp3 <n> <fichero>     el MP3 de la musica n
      musica.py todas <carpeta>       los MP3 de PIEZAS
      musica.py registros <n> [cuadros]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import motor_musica as M  # noqa: E402

# (numero, fichero, es, en, donde)
PIEZAS = [
    (0x00, "00-fase-7", "La fase 7", "Stage 7", "p00:436E (la fase 7)"),
    (0x01, "01-titulo", "El titulo", "Title", "p00:5E3D (Clarisse, en el titulo)"),
    (0x02, "02-fases-3-y-4", "Las fases 3 y 4", "Stages 3 and 4",
     "p00:42E7 y p00:4309 (fases 3 y 4), p01:765B (tras la Zantetsuken)"),
    (0x03, "03-fases-1-2-5-6", "Las fases 1, 2, 5 y 6", "Stages 1, 2, 5 and 6",
     "p00:42CA, p00:432E, p00:4353 (fases 1, 2, 5 y 6)"),
    (0x04, "04-habitacion-1F", "La habitacion 1Fh", "Room 1Fh", "p00:4F2A (al entrar en la 1Fh/20h)"),
    (0x05, "05-final", "El final", "The ending", "p01:6261 (el lago, al final)"),
    (0x06, "06-entre-fases", "Entre fases", "Between stages",
     "p01:6483 (la pantalla de la fase al empezar con contrasena)"),
    (0x07, "07-game-over", "GAME OVER", "GAME OVER", "p01:61AF"),
]

CFG = dict(
    rom="cagliostro.rom",
    org=0x4000,
    mapper="ascii8",
    bancos0=((0x4000, 0), (0x6000, 1), (0x8000, 2), (0xA000, 15)),
    init=[(0x9B68, {"h": 0xB0, "l": 0x00}), (0x9B71, {})],
    frame=0x9C13,
    pide=0x9B87,
    ram=(0xF20B, 0xF320),
    hz=60,
    # La 4 no repite nunca entera: su voz 5 da la vuelta cada 2880 cuadros y las voces 1 y 3 cada 2890, asi que
    # se van desfasando 10 cuadros por vuelta (medido con el estado de cada voz). Se publica una vuelta.
    bucle={0x04: (2890, 0)},
    piezas=[(n, f + ".mp3", es) for n, f, es, en, d in PIEZAS],
)

if __name__ == "__main__":
    M.main(CFG, sys.argv[1:])
