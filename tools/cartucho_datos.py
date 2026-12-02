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

# El planificador: p00:4A98 mete HL en la cola circular de tareas de 0xDF53
# (256 palabras, puntero de escritura 0xDA5B) y p00:419B saca la siguiente
# (p00:4A6E, puntero de lectura 0xDA59) y salta a ella con `jp (hl)`. Todas las
# tareas se encolan con `ld hl,tarea / call 4A98`: cada una es una entrada.
ENCOLA = {0x4A98}

TABLAS = {
    # p00:41A0 es el `jp (hl)` del planificador: sus destinos son las tareas
    # de ENCOLA (y 0x4AB9, el `ret` con el que se rellena la cola vacia)
    (0, 0x41A0): [0x4AB9],
}
NO_VUELVE = set()
TEXTO_EN_LINEA = set()
VARIABLES = {}
ZONAS_TABLA = []
