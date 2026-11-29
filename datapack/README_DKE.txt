Dragon Prime Battle - Ultimate v160 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v160]
- Set of Fools, musica nueva: welcome sustituye al tema de Set of Fools (antes de la raid). Oleadas 1-3: raid 1-3 theme (tambien en sus descansos). Oleada 4: intro 4-6 + 4-5 raid theme; la 5 empieza sin descanso al acabar la 4. Descanso tras la 5: break before final waves. Oleada 6: intro 4-6 + finals raids theme; la 7 sin descanso; sigue con las torres. Al destruirlas: outro nuevo (raid end) y silencio. music/rm_go, rm_keep nuevas; rm_set, rm_rest, rm_len, rm_set9, rm_stop, p1m_start cambiadas. Borrados los temas/intros v154 de las oleadas 3-7.
- Intro de la Chaos Prison rehecha: sin perlas. Ojo de ender en el centro (p1s/eye_*): hay que golpearlo o dispararle (interaccion + shulker invisible, advancement dke:p1s_eye_hit). Aparecen un warden (torre este) y un wither (torre oeste) que flotan; se les sacan el fragmento de eco y la estrella (p1s/mb_*, ex_*), que hacen una espiral larga (unas 7 vueltas, de 30 a 1,5 bloques) alrededor del ojo mientras sube y crece (sp_*); se funden, el ojo se rompe y se abre el gateway (to_s4, s4). Sonidos warden.listening/roar y wither.ambient mantenidos.

[Ultimate v159]
- Set of Fools: en cada descanso (tras las oleadas 2-6, con el shulker) suena en bucle la intro de la oleada siguiente y se corta al empezar la oleada, que entra directo con su tema (music/rm_rest generico, rm_set siempre al tema). Oleadas 1-2 siguen con el tema de Set of Fools.

[Ultimate v158]
- Set of Fools: la intro de la oleada 3 ya no suena al empezar la oleada 3: suena en bucle en el descanso tras la oleada 2 (con el shulker) hasta que se le golpea; la oleada 3 empieza directo con su tema (music/rm_rest, rm_len, $pmn 7). El shulker del descanso acepta cualquier golpe de un jugador, cuerpo a cuerpo o a distancia (advancement dke:raid_fb_hit sin filtro de dano).

[Ultimate v157]
- Set of Fools: el descanso entre oleadas usa un shulker brillante en el centro (como el del inicio, "Siguiente oleada") en vez de la bola de fuego de ghast: acepta flechas (advancement dke:raid_fb_hit) y golpes cuerpo a cuerpo (fb_tick, jugador a 7 bloques o menos). La 1a oleada vuelve a empezar sola a los 5 s. Nueva: raid/fb_go; cambiadas fb_spawn, fb_tick, fb_hit, fb_kill, start.

[Ultimate v156]
- Nuevo comando /function dke:force/wave_skip: salta la oleada actual de Set of Fools (quita sus mobs sin botin y la cola; en un descanso empieza ya la siguiente). En la oleada 7, o con la raid superada, ademas rompe los 4 cristales: outro, perlas, portal e intro de la Chaos Prison. Nuevas: force/ws_rest, ws_last, ws_crystals.
