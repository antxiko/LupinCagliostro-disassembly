"""Lo que tools/cartucho.py necesita saber de ESTE cartucho, medido en la ROM.

Separado del trazador para que el trazador no lleve nada de ningun juego.
"""
N = None

# Copias en RAM de los registros del mapper. Solo la ranura 0xA000 tiene copia:
# p00:45DB la escribe junto con el registro y p00:45D3 la relee. Las otras tres
# no cambian nunca (tools/paginas.py): direcciones de relleno que nadie lee.
COPIA = (0x10000, 0x10001, 0x10002, 0xE1A4)

# (pc, bancos en 4000/6000/8000/A000, porque)
SEMILLAS = [
    (0x4048, (0, N, N, N), "INIT de la cabecera (p00:4002)"),
    (0x4010, (0, 1, 2, N), "interrupcion: p00:405E pone `jp 0x4010` en H.TIMI"),
]

# Rutinas que ponen en una ranura el banco que llega en A: dir -> ranura.
# p00:45DA guarda A en la copia 0xE1A4 y en 0x782F.
PONE_BANCO = {0x45DA: 3}

# Llamadas que vuelven con otros bancos puestos: dir -> {ranura: banco}.
# p00:45CF pone el banco 15 (el del sonido) en 0xA000 sin tocar la copia.
CAMBIA_BANCOS = {0x45CF: {3: 15}}

# Llamadas que vuelven con la ranura repuesta desde la copia: p00:45D3.
VUELVE_CON_COPIA = {0x45D3: (3,)}

# Rutinas que saltan por una tabla de palabras que va DETRAS del call: p00:447D
# saca la direccion de vuelta (`ex (sp),hl`), coge la palabra A y la deja en la
# pila en su lugar; el `ret` salta ahi. No vuelve detras del call.
TABLA_EN_LINEA = {0x447D}
# Donde hay codigo en este cartucho: los bancos 0, 1 y 2 (nadie salta a 0xA000).
CODIGO_EN = (0x4000, 0xA000)

# El planificador: p00:4A98 mete HL en la cola circular de tareas de 0xDF53
# (256 palabras, puntero de escritura 0xDA5B) y p00:419B saca la siguiente
# (p00:4A6E, puntero de lectura 0xDA59) y salta a ella con `jp (hl)`. Todas las
# tareas se encolan con `ld hl,tarea / call 4A98`: cada una es una entrada.
ENCOLA = {0x4A98}

def _tabla(banco, org, ini, n):
    """Las n palabras de una tabla de saltos del banco, leida en la ROM."""
    from os.path import dirname, join
    rom = open(join(dirname(dirname(__file__)), "cagliostro.rom"), "rb").read()
    o = banco * 0x2000 - org
    return sorted({rom[o + ini + 2 * i] | rom[o + ini + 2 * i + 1] << 8 for i in range(n)})


TABLAS = {
    # el motor de musica, p02:9C43: los 3 bits altos del byte de la voz (x2)
    # indexan las 8 palabras de p02:9D59 (p02:9F2D las lee) y `jp (iy)`
    (2, 0x9C52): _tabla(2, 0x8000, 0x9D59, 8),
    # p02:9DEA: las ordenes E0-FF, el nibble bajo (x2) en las 16 de p02:9DCA
    (2, 0x9DF6): _tabla(2, 0x8000, 0x9DCA, 16),
    # p00:41A0 es el `jp (hl)` del planificador: sus destinos son las tareas
    # de ENCOLA (y 0x4AB9, el `ret` con el que se rellena la cola vacia)
    (0, 0x41A0): [0x4AB9],
}
NO_VUELVE = set()
TEXTO_EN_LINEA = set()
VARIABLES = {}
ZONAS_TABLA = [
    (2, 0x9D59, 0x9D69, "tabla de 8 palabras que salta p02:9C52 (bytes de musica por sus 3 bits altos)"),
    (2, 0x9DCA, 0x9DEA, "tabla de 16 palabras que salta p02:9DF6 (ordenes de musica E0-FF)"),
]
