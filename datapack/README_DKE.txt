Dragon Prime Battle - Ultimate v200 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v200]
- SOUL DRILL: la obsidiana de las grietas ya no lanza llamas ni lava (queda el brillo morado) (sd/fb_tick).
- NUEVO FURIOUS DRILL (Prime, id 32, dke:fdr/*, interruptor $p2fdr dke.compat, usado $ufdr dke.sq): SOUL DRILL con $fur dke.sd 1.
  Grietas al doble de velocidad y seguidas (15 ticks entre grietas; rayo cada 5 bloques).
  Cada 3 grietas: explosion de creeper cargado en el taladro (fdr/boom, sin romper bloques) y salto en arco hasta el jugador (fdr/jump, jump_tick, $ph 5) que se vuelve a clavar; 2 saltos, tras 3 grietas en el 3er sitio termina.
  Al terminar queda un volcan de obsidiana 5x4 con crater de magma (fdr/vol_*): cada 3 s una carga magica que sube, apunta a un jugador y explota en 4x4 con magic fire (fdr/mc_*); a los 20 s se desmorona y sus bloques se quitan.
  Probar: /function dke:force/furious_drill

[Ultimate v199]
- Ciclo de ataques: cada lista ejecuta TODOS sus ataques antes de rellenarse.
  Chaos Prison: si solo faltan a11/a13 y una torre esta atacando, el dragon espera y las torres no empiezan otro ataque (f1/pick_wait, $wbig); f1/init reinicia tambien a20-a25.
  Prime: sorteo directo entre los ataques que quedan (p2/sq_cnt, sq_walk, sq_rnd), marcados como usados al lanzarse (sq_mark); la lista ya no se acorta con los cristales rotos ni se borra a los 20 s; se reinicia solo al completarse (sq_end_chk). FURIOUS HYPERCHARGE (cada 2 listas) sale menos seguido.
  Probar: pelear en Chaos Prison / Prime y ver que salen todos los ataques antes de repetir.

[Ultimate v198]
- Chaos Prison: 6 ataques nuevos del dragon en la bolsa (dke:cpn/*, ids a20-a25):
  a20 SHULKERS: 6 balas de shulker vanilla en anillo alrededor del dragon.
  a21 LLUVIA DE FLECHAS: 20 flechas Poder 5 con dispersion hacia el jugador.
  a22 ESPADAS DEL SUELO: 20 veces se marca el suelo bajo cada jugador y 1 s despues sale una espada (dano 10).
  a23 LASER: el laser de TRU.E de la torre t31, disparado por el dragon en recto y barriendo 140 grados de lado a lado.
  a24 HUEVO DE CREEPER: al caer sale un creeper que tira 5 TNT encendidas al jugador y desaparece.
  a25 BEBE JINETE: zombie bebe con creeper cargado encima que explota a los 10 s.
  Ninguna explosion rompe bloques (TNT dke.fxt con la explosion falsa de v196; creepers con ExplosionRadius 0 y explosion falsa).
  Probar: /function dke:force/cp/a20 ... a25, o todos en orden con /function dke:force/cp/all_a

[Ultimate v197]
- Arreglo: en Chaos Prison y Prime solo aparecian/atacaban 4 cristales. si/finish quitaba los 6 cristales extra en el mismo tick en que el mod los creaba y no quedaba guardada la posicion de esos pilares (marcadores dke.crystal). Ahora si/mk_pos guarda las 10 posiciones antes de quitarlos, y seq_regen / f1/init regeneran y activan los 10.
  Probar: rehacer la invocacion (/function dke:force/summon_intro) y llegar a Chaos Prison: deben salir 10 cristales.

[Ultimate v196]
- Datapack movido al mundo "ender dragon test 2".
- La TNT de los ataques de Chaos Prison/Prime ya no rompe bloques: a 2 ticks de explotar se quita y hace una explosion falsa con dano por distancia (f1/tnt_chk, tnt_boom, desde compat/phase_tick).
- Jaula de obsidiana de la raid: se quita cada segundo alrededor de todos los cristales con el dragon en Chaos Prison/Prime/Final Roar (raid/cg_clear desde tick_1s); wave_skip en la oleada 7 tambien la quita (force/ws_crystals).
  Probar: /function dke:force/cp/all_a (TNT) y entrar en Chaos Prison (cristales sin obsidiana)
