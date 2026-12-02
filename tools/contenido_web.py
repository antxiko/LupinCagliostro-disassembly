#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas sobre este cartucho: CODIGO y DATOS son los bloques del trazado (work/pNN.trace.json,
que suman los 131.072 bytes; tools/presupuesto.py comprueba que cada byte de datos esta explicado), RUTINAS las
etiquetas de codigo de los 16 listados (sin las DATA_), INSTRUCCIONES y COMENTARIOS los de los tres bancos de codigo. tests/test_web.py las
vuelve a medir.
"""

NOMBRE = "Lupin III - Cagliostro no Shiro"
EMPRESA = "Toho"
ANIO = 1987
REPOSITORIO = "https://github.com/antxiko/LupinCagliostro-disassembly"

CODIGO = 23395
DATOS = 107677
RUTINAS = 1410
INSTRUCCIONES = 10667
COMENTARIOS = 4712


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Lupin III - Cagliostro no Shiro</em> (ルパン三世 カリオストロの城, &laquo;El castillo de "
          "Cagliostro&raquo;) lo public&oacute; Toho para MSX2 en 1987: un MegaROM de 128 KB. Lupin III es de Monkey "
          "Punch; la pel&iacute;cula, de TMS. Todos los derechos sobre el juego siguen siendo de sus titulares. Este "
          "trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del cartucho no se "
          "distribuye.",
    "en": "<em>Lupin III - Cagliostro no Shiro</em> (ルパン三世 カリオストロの城, &ldquo;The Castle of "
          "Cagliostro&rdquo;) was published by Toho for the MSX2 in 1987: a 128 KB MegaROM. Lupin III belongs to "
          "Monkey Punch; the film, to TMS. All rights in the game remain with their holders. This is preservation, "
          "study and documentation work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Lupin III - Cagliostro no Shiro - desensamblado comentado",
        claim="Lupin entra en el castillo de Cagliostro a rescatar a Clarisse: siete fases, del castillo a la torre "
              "del reloj, con el Conde esperando arriba. Las 7 fases montadas habitaci&oacute;n a habitaci&oacute;n "
              "por las rutinas del juego, sus enemigos jugados en GIF, las 8 m&uacute;sicas id&eacute;nticas a "
              "openMSX cuadro a cuadro, los textos (el final, en franc&eacute;s) y los secretos: las contrase&ntilde;as "
              "<b>AHO</b> y <b>BAKA</b> que reinician el ordenador, la de ser invencible y c&oacute;mo se fabrica "
              "cada contrase&ntilde;a.",
        ficha=["Toho Cinefile-Soft Library - <b>(c) Monkey Punch, TMS, YTV, NTV</b>",
               "MegaROM de <b>128 KB</b> (mapper ASCII de 8 KB)", "<b>MSX2</b>", "Volcado <b>e89fc743...</b> [FERPECT]"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes y los GIF son el cartucho "
              "<b>ejecutado por un emulador propio</b> (<code>tools/lupin.py</code>) o dibujado desde la ROM con los "
              "formatos descifrados (<code>tools/formatos.py</code>); la habitaci&oacute;n de salida es byte a byte "
              "la VRAM del juego y la m&uacute;sica es la de su motor, cotejada con openMSX (ver Por dentro).",
    ),
    "en": dict(
        titulo="Lupin III - Cagliostro no Shiro - commented disassembly",
        claim="Lupin breaks into Cagliostro's castle to rescue Clarisse: seven stages, from the castle to the clock "
              "tower, with the Count waiting at the top. The 7 stages built room by room by the game's own routines, "
              "its enemies played in GIF, the 8 songs identical to openMSX frame by frame, the texts (the ending, in "
              "French) and the secrets: the <b>AHO</b> and <b>BAKA</b> passwords that reboot the computer, the one "
              "that makes you invincible and how every password is made.",
        ficha=["Toho Cinefile-Soft Library - <b>(c) Monkey Punch, TMS, YTV, NTV</b>",
               "<b>128 KB</b> MegaROM (8 KB ASCII mapper)", "<b>MSX2</b>", "Dump <b>e89fc743...</b> [FERPECT]"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures and GIFs are the cartridge <b>run by "
              "our own emulator</b> (<code>tools/lupin.py</code>) or drawn from the ROM with the decoded formats "
              "(<code>tools/formatos.py</code>); the first room is byte for byte the game's VRAM and the music is its "
              "engine's, checked against openMSX (see Under the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
# (en, es, titulo en, titulo es, que hay en, que hay es)
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the story, Lupin's moves, the marker, the items and the pictures",
      "la historia, los movimientos de Lupin, el marcador, los objetos y las im&aacute;genes"),
     ("THE-MAP.html", "EL-MAPA.html", "The map", "El mapa",
      "the 7 stages room by room: the start, the two rings, the exit",
      "las 7 fases habitaci&oacute;n a habitaci&oacute;n: d&oacute;nde se empieza, los dos anillos, la salida"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "Characters and enemies", "Personajes y enemigos",
      "the 30 kinds of object of the rooms, the Count and Clarisse, played in GIF",
      "los 30 tipos de objeto de las habitaciones, el Conde y Clarisse, jugados en GIF"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text in the ROM, Goemon's speech and the ending in French, translated",
      "todos los textos de la ROM, lo que dice Goemon y el final en franc&eacute;s, traducidos"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the 8 songs from its own engine, identical to openMSX",
      "las 8 m&uacute;sicas de su propio motor, id&eacute;nticas a openMSX"),
     ("THE-GRAPHICS.html", "LOS-GRAFICOS.html", "The graphics", "Los gr&aacute;ficos",
      "every graphic in the ROM: the pictures, the sprites, the tiles, and who draws them",
      "todos los gr&aacute;ficos de la ROM: las im&aacute;genes, los sprites, las losetas, y qui&eacute;n los pinta")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "the passwords (two reboot the computer), invincibility, and how passwords are made",
      "las contrase&ntilde;as (dos reinician el ordenador), ser invencible y c&oacute;mo se fabrican"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the bugs (patterns read from beyond their set, a song that drifts, a typo), a bank copied over another, leftovers",
      "los fallos (patrones le&iacute;dos de m&aacute;s, una m&uacute;sica que se desfasa, una errata), un banco copiado encima de otro, restos")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM, the mapper, the task queue, the formats, the tools",
      "rehacer la ROM, el mapper, la cola de tareas, los formatos, las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
