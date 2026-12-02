# Los textos

Los textos no son letras ASCII: son **números de loseta** de las 88 losetas del marcador (banco 3), que
p00:5874 pinta una a una. La 01h es la A y así hasta la 1Ah (Z), de la 1Bh a la 24h las cifras, y unas pocas
losetas más para signos y los cinco katakana del copyright. La tabla entera está en `tools/formatos.py`
(GLIFO), sacada de la hoja de losetas de [Los gráficos](LOS-GRAFICOS.html).

## En las pantallas

| texto | dónde | quién lo pinta |
|---|---|---|
| TOHO CINEFILE-SOFT LIBRARY / PRESENTS | RAM EAE0, EB00 (banco 13) | p00:5DFB, al encender |
| (c)モンキ-パンチ・TMS・YTV・NTV | EC68 | p00:57B2, bajo el logotipo |
| PLEASE GAME SELECT / GAME START / PASS WORD START | EB18, EB30, EB40 | p00:5E70, el menú |
| PASS WORD - | EBDE y EC38 | p01:6356 (escribirla) y p01:6651 (al acabar una fase) |
| MISS ! | p00:499B | p01:64B9, contraseña mala |
| GAME OVER / HI SCORE - / SCORE - | EB50, EC80 | p01:6176 |
| STAGE- LUPIN- LIFE / SCORE- CUP | E8B0 (el marcador entero, 32×4 losetas) | p00:46E3 |

El copyright dice モンキ-パンチ (Monkey Punch, el autor de Lupin), con la loseta del guion como vocal larga: esos
cinco katakana (モ ン キ パ チ) son los únicos de las losetas del marcador.

## Goemon y la Zantetsuken

En la fase 3, una vez de cada cuatro que Lupin sale de la habitación 04 llevado por la segunda de sus columnas
que suben (el tipo 17; p01:6E51 llama a p01:7637), aparece Goemon y le da a Lupin su espada. El texto (banco 15, A00E; seis líneas con su sitio en A016) sale letra a letra (p01:6048):

> I WILL GIVE YOU
> MY "ZANTETSUKEN"
> THIS IS MORE POWERFUL
> THAN YOUR SWORD.
> GO FIGHT, LUPIN !
> GOOD LUCK !

*«Te doy mi Zantetsuken. Es más poderosa que tu espada. ¡Ve a luchar, Lupin! ¡Buena suerte!»* Desde entonces
E1C7 = 3, el arma mejor.

## El final, en francés

Los textos del final (banco 15, A004; 6Ah bytes que p01:61D3 copia a DB42) salen de uno en uno, cada uno con
un fundido de color (p01:61C5):

| en la ROM | traducción |
|---|---|
| "MERCI BEAUCOUP, LUPIN" | «Muchas gracias, Lupin» |
| "RIEN DE SERVICE" | (francés de andar por casa: «de nada», «a su servicio») |
| "LUPIN, VOUS VOYEZ LE TRESOR DU CHATEAU CALIOSTRO" | «Lupin, ¿ve usted el tesoro del castillo de Cagliostro?» |
| "M,M,M ........" | «Mmm...» |

Detrás sale el lago (la imagen 2). **Cagliostro** está escrito **CALIOSTRO** en la ROM, sin la G (ver
[Curiosidades](CURIOSIDADES.html)).
