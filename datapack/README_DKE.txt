Dragon Prime Battle - Ultimate v185 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v185]
- Musica de la raid otra vez con la barra de Musica: volumen 1 en vez de 10000 (music/p1m_start, force/test_r13).

[Ultimate v184]
- Parte 2 del intro theme con fade out de 2 s. En ese silencio aparecen el dragon y los cristales (si/finish en t 549, una explosion) y al acabar la parte 2 empiezan a la vez la oleada 1 y el tema 1-3 ($rt 24 en si/sof -> raid/next -> music/rm_set), ya separados del tick en que aparece el dragon.
  Probar: /function dke:force/summon_intro (F3+T por el audio nuevo).

[Ultimate v183]
- Tema 1-3 de la raid: empieza en el mismo instante en que empieza la raid tras la invocacion (si/sof -> music/rm_go); music/p1m_start marca el inicio del jugador despues del playsound (si el tick se corta, se reintenta).
- Prueba: /function dke:force/test_r13 (hace sonar el tema 1-3 solo a ti).

[Ultimate v182]
- Invocacion: parte 1 del intro theme sin fade out; parte 2 con fade in de 1,5 s.
- Al empezar Set of Fools suena UNA sola explosion (si/finish; si/cr_fx solo particulas, si/skip sin sonido; mod BEI 3.1.2-dpb10: dpb_summon sin explosiones).
- Tema 1-3 de la raid: ya no se lanza welcome un tick antes (si/sof); los temas de la raid usan volumen 10000 para no apagarse al alejarse (music/p1m_start).
  Probar: /function dke:force/summon_intro (reiniciar el juego por el mod dpb10).

[Ultimate v181]
- Invocacion: parte 1 del intro theme con fade out de 2 s; espiral con 8 brazos y estelas mas largas (sp/*); chispas de end rod en el bloom (fig/b_*);
  dragon un poco mas alto y alas mucho mas anchas (fig/*); el ojo y el dragon suben mas (~24 bloques antes del disparo);
  al explotar, onda expansiva enorme en el aire (anillos blanco/dorado/morado/naranja con destellos, radio 108: si/sw, sw_go, sw/w0..w31).
- La raid empieza nada mas acabar la parte 2, sin espera ni titulos (si/sof, raid/start).
  Probar: /function dke:force/summon_intro
