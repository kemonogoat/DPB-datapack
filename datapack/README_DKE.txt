Dragon Prime Battle - Ultimate v196 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v196]
- Datapack movido al mundo "ender dragon test 2".
- La TNT de los ataques de Chaos Prison/Prime ya no rompe bloques: a 2 ticks de explotar se quita y hace una explosion falsa con dano por distancia (f1/tnt_chk, tnt_boom, desde compat/phase_tick).
- Jaula de obsidiana de la raid: se quita cada segundo alrededor de todos los cristales con el dragon en Chaos Prison/Prime/Final Roar (raid/cg_clear desde tick_1s); wave_skip en la oleada 7 tambien la quita (force/ws_crystals).
  Probar: /function dke:force/cp/all_a (TNT) y entrar en Chaos Prison (cristales sin obsidiana)

[Ultimate v195]
- Chaos Prison: los 12 rayos (beacons) que orbitan la isla nacen en el centro y se abren en ~3 s hasta su orbita, ya girando y sin dano mientras se abren (hazards/arm_grow, arm_tp; ids dke.hzid, radio dke.hzr).
- Rastro de los rayos: fuego (flame + algo de soul_fire_flame) en vez de witch (hazards/thunder).
- Llaves de la prision: la trial key (naranja) y la ominosa (celeste) orbitan al dragon dentro del cubo (p1s/pk_tick, pk_spawn). Al liberarse (512 HP) se ponen arriba a los lados del dragon y cortan en X hacia el (pk_free, pk_seq, pk/s1..s10 generados con kit/tools/gen_pk.py); el corte rompe el cubo (pk_cut -> cube_off).
- Intro de Chaos Prison: la estrella de 4 puntas del centro de la figura es ahora solo una X (p1s/cf/p4, gen_cpf.py).
  Probar: /function dke:force/cp_intro, y en Chaos Prison /function dke:force/free_dragon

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
