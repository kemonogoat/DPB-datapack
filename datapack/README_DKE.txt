Dragon Prime Battle - Ultimate v207 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v207]
- OBSIDIAN DISK: +20 % de velocidad (10.8 / 21.6 bloques/s) y +10 % de tamano (9.6 bloques).
- NUEVO FURIOUS DISK (dke:fdk/*, id 34 en Prime, $p2fdk dke.compat): 3 discos, uno en cada punta del triangulo de torres; si alguien cruza una de las 3 lineas se mueven los 3 a la torre siguiente (nunca 2 en la misma), 3 saltos, dano 40. Al terminar (o a los 30 s sin cruce) estallan en bloques de magma que caen en parabola: quitan el bloque del suelo y dejan lava; el bloque vuelve a los 20 s (guardado en y=2 de su columna, fdk/m_hole, rb_tick).
  Probar: /function dke:force/furious_disk y /function dke:force/obsidian_disk

[Ultimate v206]
- OBSIDIAN DISK un 25 % mas grande: 8.75 bloques (choque con la torre, dano y chispas ajustados).
- FURIOUS DRILL: el volcan lanza las cargas magicas con fisica de parabola, como las minas de FURIOUS BLAST: suben y caen con gravedad (0.06 por tick, maximo 1.2) calculadas para caer sobre un jugador al azar (fdr/mc_aim, mc_sim, mc_tick; marcadores de puntuacion dke.fmx/fmy/fmz/fmvx/fmvy/fmvz).
  Probar: /function dke:force/obsidian_disk y /function dke:force/furious_drill

[Ultimate v205]
- OBSIDIAN SLASH se llama ahora OBSIDIAN DISK (probar: /function dke:force/obsidian_disk; funciones siguen en dke:osl/*).
- Invocacion: el disco nace donde vuela el dragon y baja recto al suelo (osl/p_sum, marcador dke.osl.ds); luego va a la torre mas cercana al jugador.
- TRIANGULO: la primera torre es la punta A (dke.osl.a); las siguientes son las mas cercanas a 120 y 240 grados de A alrededor del centro, y vuelve a A (A-B-C-A, 4 paradas; osl/next). Cada salto sigue necesitando cruzar la linea en 30 s.

[Ultimate v204]
- OBSIDIAN DISK el triple de rapido: 9 bloques/s el primer viaje y 18 bloques/s entre torres (osl/p_mv).
- FURIOUS DRILL: al acabar las 3 grietas guarda donde esta el jugador (marca roja en el suelo, fdr/rt_mark) y 3 s despues salta alli (antes punto al azar tras 4 s).
  Probar: /function dke:force/obsidian_disk y /function dke:force/furious_drill

[Ultimate v203]
- OBSIDIAN DISK:
  El disco son 2 cuadrados de 7x7 (obsidiana + obsidiana llorosa girada 45 grados).
  Sigue la altura del suelo (1 bloque por encima; si el suelo cambia mas de 3 bloques, como en el pincho o el vacio, mantiene la altura) (osl/mv, osl/gnd).
  La linea sigue el suelo y llega hasta la pared de la otra torre (osl/ln_next).
  Entre torres va a 6 bloques/s (el primer viaje sigue a 3).
- FURIOUS DRILL:
  Tras clavarse, la primera grieta sale a los 3 s ($kw dke.sd).
  El salto va a un punto al azar de la isla, a 15-55 bloques del centro, sin pilares/pincho/agua (fdr/rt_pick, rt_try).
  Probar: /function dke:force/obsidian_disk y /function dke:force/furious_drill
