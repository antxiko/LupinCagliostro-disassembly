# Lupin III - Cagliostro no Shiro - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Lupin III - Cagliostro no Shiro** (ルパン三世 カリオストロの城, «El castillo de
Cagliostro», Toho, 1987) para MSX2: un MegaROM de 128 KB con mapper ASCII de 8 KB.

- `src/cagliostro_p00.asm` ... `p15.asm`: los dieciséis bancos, comentados, que reensamblan byte a byte la ROM
  (`make verify`). Cada byte explicado: 23.395 bytes de código y 107.677 de datos, el 44,2 % de las instrucciones
  comentadas, ninguna rutina por debajo del 10 %.
- Las 7 fases montadas habitación a habitación por las propias rutinas del juego; sus enemigos, el Conde y
  Clarisse jugados en GIF; las 8 músicas de su motor, idénticas a openMSX cuadro a cuadro; los textos y el final en
  francés traducidos; todos los gráficos de la ROM.
- Los secretos sacados del código: las contraseñas fijas (dos reinician el ordenador, una hace invencible a Lupin)
  y cómo se fabrica cada contraseña.

La web: **https://antxiko.github.io/LupinCagliostro-disassembly/es/**

## Volver a montarlo

La imagen del cartucho no se distribuye. Pon la tuya en la raíz como `cagliostro.rom` (sha1 `e89fc743...`) y
ejecuta `make`. El detalle, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Toho y de sus titulares; Lupin III, de Monkey Punch. La licencia de `LICENSE` cubre solo las
herramientas, los comentarios, el análisis y la documentación de este repositorio. Ver
[AVISO-LEGAL](AVISO-LEGAL.md).
