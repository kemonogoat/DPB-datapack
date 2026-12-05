Dragon Prime Battle - Ultimate v204 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v204]
- OBSIDIAN SLASH el triple de rapido: 9 bloques/s el primer viaje y 18 bloques/s entre torres (osl/p_mv).
- FURIOUS DRILL: al acabar las 3 grietas guarda donde esta el jugador (marca roja en el suelo, fdr/rt_mark) y 3 s despues salta alli (antes punto al azar tras 4 s).
  Probar: /function dke:force/obsidian_slash y /function dke:force/furious_drill

[Ultimate v203]
- OBSIDIAN SLASH:
  El disco son 2 cuadrados de 7x7 (obsidiana + obsidiana llorosa girada 45 grados).
  Sigue la altura del suelo (1 bloque por encima; si el suelo cambia mas de 3 bloques, como en el pincho o el vacio, mantiene la altura) (osl/mv, osl/gnd).
  La linea sigue el suelo y llega hasta la pared de la otra torre (osl/ln_next).
  Entre torres va a 6 bloques/s (el primer viaje sigue a 3).
- FURIOUS DRILL:
  Tras clavarse, la primera grieta sale a los 3 s ($kw dke.sd).
  El salto va a un punto al azar de la isla, a 15-55 bloques del centro, sin pilares/pincho/agua (fdr/rt_pick, rt_try).
  Probar: /function dke:force/obsidian_slash y /function dke:force/furious_drill

[Ultimate v202]
- NUEVO OBSIDIAN SLASH (Prime, id 33, dke:osl/*, interruptor $p2osl dke.compat, usado $uosl dke.sq).
  El dragon invoca un disco de obsidiana giratorio de 7 bloques a 1 bloque del suelo (30 ticks; despues su ataque termina y el disco sigue solo).
  El disco va a 3 bloques/s a la torre mas cercana al jugador y la corta 30 s (sin romper bloques).
  Marca una linea roja hacia la torre mas lejana (zigzag); si un jugador la cruza, el disco la recorre y corta esa torre otros 30 s. Quien este en su camino recibe 40 de dano (player_attack).
  3 torres en total; sin cruce en 30 s, o tras la 3a, desaparece.
  Probar: /function dke:force/obsidian_slash

[Ultimate v201]
- SOUL DRILL y FURIOUS DRILL: los rayos de las grietas de obsidiana ya no sueltan particulas de soul fire (quitado sd/gw_ring).
- FURIOUS DRILL: tras las 3 grietas espera 4 s antes del salto del taladro (sin grietas nuevas; fdr/jw_tick, $jw dke.sd).
  Probar: /function dke:force/furious_drill y /function dke:force/soul_drill

[Ultimate v200]
- SOUL DRILL: la obsidiana de las grietas ya no lanza llamas ni lava (queda el brillo morado) (sd/fb_tick).
- NUEVO FURIOUS DRILL (Prime, id 32, dke:fdr/*, interruptor $p2fdr dke.compat, usado $ufdr dke.sq): SOUL DRILL con $fur dke.sd 1.
  Grietas al doble de velocidad y seguidas (15 ticks entre grietas; rayo cada 5 bloques).
  Cada 3 grietas: explosion de creeper cargado en el taladro (fdr/boom, sin romper bloques) y salto en arco hasta el jugador (fdr/jump, jump_tick, $ph 5) que se vuelve a clavar; 2 saltos, tras 3 grietas en el 3er sitio termina.
  Al terminar queda un volcan de obsidiana 5x4 con crater de magma (fdr/vol_*): cada 3 s una carga magica que sube, apunta a un jugador y explota en 4x4 con magic fire (fdr/mc_*); a los 20 s se desmorona y sus bloques se quitan.
  Probar: /function dke:force/furious_drill
