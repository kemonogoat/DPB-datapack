Dragon Prime Battle - Ultimate v194 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v194]
- Invocacion: la figura de alas + ojo ya no gira hacia cada jugador: orientacion fija mirando al este (hacia la llegada al End), centrada en el huevo (si/view).
  Probar: /function dke:force/summon_intro

[Ultimate v193]
- Invocacion: figura nueva del dibujo capturas/nuevo.png (alas negras con borde en picos, venas magenta y ojo verde azulado en el centro) en vez del dragon: transicion, estirado, aleteo y subida (si/fig/m*, s*, i*, up; generada con kit/tools/gen_si.py).
- Sonido nuevo dke:fx.earthquake (EPB Resources sfx/fx/quake/earthquake.ogg): suena cuando el suelo empieza a volverse end stone en Chaos Prison (isl/barren) y, mas agudo (pitch 1.4, cada 160 ticks), mientras SOUL DRILL taladra (sd/drill; sd/stop lo corta).
  Probar: /function dke:force/summon_intro y /function dke:force/soul_drill

[Ultimate v192]
- Intro de Chaos Prison: las llaves aparecen con flash (tick 100), bajan 2 bloques lentamente con un remolino de particulas a su alrededor (101-149, p1s/key_down, key_sw), luego se juntan en el ojo (150-169, key_go) y desaparecen (170, key_end).
  Probar: /function dke:force/cp_intro

[Ultimate v191]
- Intro de Chaos Prison: la estrella, el eco y el ojo tiemblan cada vez mas fuerte antes de chocar (p1s/cpi_shake + shk, ticks 211-232).
- Figura un 25 % mas grande (hexagono de radio 15, centro 1 bloque mas alto; trims y llaves mas grandes, llaves a +-21).
- Al empezar Chaos Prison, explosion de particulas que se alejan: rafagas (p1s/cpx_burst) y anillos que crecen 25 ticks (cpx_tick, cpx_ring; marcador dke.cpx).
  Probar: /function dke:force/cp_intro

[Ultimate v190]
- Intro de Chaos Prison: vuelve la pausa antes de Chaos Prison: al acabar el tema la estrella y el eco se quedan quietos junto al ojo con glow y suena el golpe cp_intro (p1s/cpi_pause, tick 211); 22 ticks despues chocan (orb_go 231, cpi_end 233).
- Figura el doble de grande (hexagono de radio 12; trims y llaves mas grandes; p1s/cf/* regenerado con kit/tools/gen_cpf.py).
  Probar: /function dke:force/cp_intro
