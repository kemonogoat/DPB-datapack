Dragon Prime Battle - Ultimate v159 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v159]
- Set of Fools: en cada descanso (tras las oleadas 2-6, con el shulker) suena en bucle la intro de la oleada siguiente y se corta al empezar la oleada, que entra directo con su tema (music/rm_rest generico, rm_set siempre al tema). Oleadas 1-2 siguen con el tema de Set of Fools.

[Ultimate v158]
- Set of Fools: la intro de la oleada 3 ya no suena al empezar la oleada 3: suena en bucle en el descanso tras la oleada 2 (con el shulker) hasta que se le golpea; la oleada 3 empieza directo con su tema (music/rm_rest, rm_len, $pmn 7). El shulker del descanso acepta cualquier golpe de un jugador, cuerpo a cuerpo o a distancia (advancement dke:raid_fb_hit sin filtro de dano).

[Ultimate v157]
- Set of Fools: el descanso entre oleadas usa un shulker brillante en el centro (como el del inicio, "Siguiente oleada") en vez de la bola de fuego de ghast: acepta flechas (advancement dke:raid_fb_hit) y golpes cuerpo a cuerpo (fb_tick, jugador a 7 bloques o menos). La 1a oleada vuelve a empezar sola a los 5 s. Nueva: raid/fb_go; cambiadas fb_spawn, fb_tick, fb_hit, fb_kill, start.

[Ultimate v156]
- Nuevo comando /function dke:force/wave_skip: salta la oleada actual de Set of Fools (quita sus mobs sin botin y la cola; en un descanso empieza ya la siguiente). En la oleada 7, o con la raid superada, ademas rompe los 4 cristales: outro, perlas, portal e intro de la Chaos Prison. Nuevas: force/ws_rest, ws_last, ws_crystals.

[Ultimate v155]
- Set of Fools, oleadas: los mobs salen de 1 en 1 cada 0,5 s (cola raid/put -> q_tick -> put_now); cada uno con rayo de particulas que cae del cielo y sonido vanilla en capas (sp_fx, sp_tick, sp_hit). Descansos (tambien antes de la oleada 1): bola de fuego de ghast en el centro; al dispararle empieza la siguiente oleada, si no, espera indefinida (fb_*, advancement dke:raid_fb_hit). Tras la oleada 7 los 4 cristales brillan en blanco y la barra los cuenta; sigue el tema de la oleada 7. Al romperlos: outro + cada torre lanza una perla de ender (sprite 2D girando, p1s/pl_*) que flota en el centro y explota con el ojo; se abre un portal morado y el dragon baja por el hasta empezar la Chaos Prison (p1s/s4, gw_*, dsc_*). Torres de Set of Fools cada 17 s ($tcv 340).
