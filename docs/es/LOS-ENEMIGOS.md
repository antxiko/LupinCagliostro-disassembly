# Personajes y enemigos

Todo lo que hay en una habitación además del decorado sale de su **lista** (p00:50F3): tantas fichas de 3 bytes
como objetos, cada una con su **tipo** (0-29) y dos bytes, normalmente la posición (E la Y, D la X). Al entrar,
p00:51CF despacha cada ficha por la tabla de 30 tipos de p00:51D2. Casi todos encolan su **tarea**, que lo mueve
cuadro a cuadro desde la cola de tareas (ver [Por dentro](POR-DENTRO.html)).

## Jugados

Los GIF son el cartucho **ejecutado en nuestro emulador** (`tools/gif_juego.py`): se entra en la fase como el
propio juego, con la habitación de salida cambiada por la que se quiere ver (la ficha de la fase en RAM), y con
E1A6 = 1, lo mismo que pone la contraseña de ser invencible, para que Lupin aguante quieto. Seis segundos de
cada habitación, un cuadro de cada tres.

| | |
|---|---|
| ![](../imagenes/sala_f1_h7.gif) | **Fase 1, hab. 07**: un guardia (tipo 1) sale por la puerta. Aquí está la salida de la fase. |
| ![](../imagenes/sala_f1_h4.gif) | **Fase 1, hab. 04**: tipo 4, y el tipo 22, un objeto fijo. |
| ![](../imagenes/sala_f1_h5.gif) | **Fase 1, hab. 05**: el personaje del dinero (tipo 28), que sale cuando Lupin está quieto en el suelo. |
| ![](../imagenes/sala_f2_h1.gif) | **Fase 2, hab. 01**: tipo 2, un hombre de negro que anda; las trampas del techo (tipo 14). |
| ![](../imagenes/sala_f2_h0.gif) | **Fase 2, hab. 00**: tipo 3, que no se cae de los bordes y se vuelve hacia Lupin. |
| ![](../imagenes/sala_f2_h7.gif) | **Fase 2, hab. 07**: los bichos que vuelan en zigzag (tipos 5 y 29). |
| ![](../imagenes/sala_f3_h1.gif) | **Fase 3, hab. 01**: la columna que sube (tipo 17) y se lleva a Lupin si lo toca. |
| ![](../imagenes/sala_f3_h3.gif) | **Fase 3, hab. 03**: tipo 8, que salta hacia Lupin. |
| ![](../imagenes/sala_f4_h6.gif) | **Fase 4, hab. 06**: los que corren por suelos y paredes (tipo 7) y los tipos 6 y 21. |
| ![](../imagenes/sala_f4_h7.gif) | **Fase 4, hab. 07**: tipo 23, que asoma a ratos. |
| ![](../imagenes/sala_f4_h5.gif) | **Fase 4, hab. 05**: tipo 16. |
| ![](../imagenes/sala_f6_h4.gif) | **Fase 6, hab. 04**: tipo 9, que sube de abajo y anda. |
| ![](../imagenes/sala_f6_h9.gif) | **Fase 6, hab. 09**: lo que cae del techo (tipo 11), y tras él el grande (tipo 10). |
| ![](../imagenes/sala_f7_h6.gif) | **Fase 7, hab. 06**: la torre del reloj, con el tipo 10. |
| ![](../imagenes/sala_f7_h7.gif) | **Fase 7, hab. 07**: **el Conde** (tipo 12). |
| ![](../imagenes/sala_f7_h20.gif) | **Fase 7, hab. 20h**: **Clarisse** (tipo 13) en la esfera del reloj. |

## Los 30 tipos

| tipo | tarea | qué es, qué hace | aguanta, puntos |
|---|---|---|---|
| 0 | p02:8E86 | no se ve: una espera en cada cuadro, mayor cuanto más alto el byte D (la habitación va más despacio) | |
| 1 | p01:7661 | un guardia que sale por una puerta, se queda quieto y luego anda | 12 de daño, 300 |
| 2 | p01:78CE | anda por el suelo; sale de uno de sus dos sitios si Lupin está lejos | 4 de daño, 200 |
| 3 | p01:7A86 | anda y no se cae de los bordes; a veces se vuelve hacia Lupin | 4 de daño, 200 |
| 4 | p01:7B98 | anda por suelos y paredes; a la altura de Lupin agita los brazos | 5 golpes, 200 |
| 5 | p01:7D67 | vuela en zigzag hacia Lupin; en la fase 3 sale de un agujero en la pared | 1 golpe, 100 |
| 6 | p02:810E | anda y dispara | 4 de daño, 200 |
| 7 | p02:83AF | corre por suelos y paredes dando saltitos | 1 golpe, 100 |
| 8 | p02:865A | anda hacia Lupin y salta; en la fase 7 dispara | 300 |
| 9 | p02:897B | sube de abajo y anda | 3 de daño, 100 |
| 10 | p02:865A | el grande: como el 8, aguanta más | 8 de daño, 300 |
| 11 | p02:8B26 | algo cae del techo en una X al azar; al llegar abajo sale el grande | |
| 12 | p02:8BFF | **el Conde**: 12 sprites, anda, se para, dispara | 36 golpes, 5.000 |
| 13 | p02:985C | **Clarisse**: da los dos anillos; si se la hiere, la partida acaba | |
| 14 | p02:9589 | las trampas del techo: al pasar por ciertas columnas cae algo que se parte en dos | |
| 15, 20, 22, 24 | p02:9204, 91B9, 91DE, 922A | objetos fijos: al tocarlos sueltan balas, el gancho o la bomba, la CUP a la LIFE... | 50 |
| 16 | p02:93C7 | cruza la habitación a velocidad variable | |
| 17 | p02:8EBF | una columna de cinco piezas que sube; si toca a Lupin, se lo lleva | |
| 18, 19 | p02:9143, 916C | **los dos anillos** de la fase | |
| 21 | p02:949A | dos piezas que andan y caen al acabarse el suelo | |
| 23 | p02:97E8 | asoma a ratos en dos sitios fijos | |
| 25 | p02:9007 | marcas en cinco habitaciones de la fase 2: con las cinco, E1C9 | |
| 26 | p02:90B5 | los puntos de la habitación (las losetas F0h del mapa): CUP | 50 |
| 27 | p02:925E | la salida de la fase | |
| 28 | p02:8000 | el personaje del dinero: con 30, da un objeto; sin dinero, quita CUP | |
| 29 | p01:7EF2 | como el 5, pero solo con E1CD (un anillo cogido o el Conde muerto) | 1 golpe, 100 |

*El daño que aguanta cada uno: cada golpe suma 1, 2, 3 o 4 según el arma (p01:7A3A, p01:786B) y la bomba
los mata. Los golpes y los puntos, de sus tareas (las llamadas a p00:58A2 con su A: 1 = 50, 2 = 100, 3 = 200, 4 = 300,
6 = 5.000). La bala de Lupin (p02:85CB) y los disparos de los enemigos (p02:81CA, p02:84F0) son tareas aparte.*
