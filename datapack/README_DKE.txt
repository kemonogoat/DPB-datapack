Dragon Prime Battle - Ultimate v162 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v162]
- Musica ambiente del End (fuera de la pelea): welcome sustituye a ascent (borrados ascent y ascent_in del resourcepack). Al empezar la pelea welcome sigue sin cortarse ni reiniciarse (el ambiente pasa su inicio a la musica de Set of Fools) y suena hasta que empieza la oleada 1, donde entra el tema 1-3. Cambiadas: music/amb_start, amb_in, amb_player, amb_leave, ambient_off, p1s/begin, compat/phase_clean_soft.

[Ultimate v161]
- Arreglo: el tema de las oleadas 1-3 (y break before final waves) no sonaba: music/rm_go paraba con stopsound el mismo tema que lanzaba en ese tick. Ahora solo para los demas.

[Ultimate v160]
- Set of Fools, musica nueva: welcome sustituye al tema de Set of Fools (antes de la raid). Oleadas 1-3: raid 1-3 theme (tambien en sus descansos). Oleada 4: intro 4-6 + 4-5 raid theme; la 5 empieza sin descanso al acabar la 4. Descanso tras la 5: break before final waves. Oleada 6: intro 4-6 + finals raids theme; la 7 sin descanso; sigue con las torres. Al destruirlas: outro nuevo (raid end) y silencio. music/rm_go, rm_keep nuevas; rm_set, rm_rest, rm_len, rm_set9, rm_stop, p1m_start cambiadas. Borrados los temas/intros v154 de las oleadas 3-7.
- Intro de la Chaos Prison rehecha: sin perlas. Ojo de ender en el centro (p1s/eye_*): hay que golpearlo o dispararle (interaccion + shulker invisible, advancement dke:p1s_eye_hit). Aparecen un warden (torre este) y un wither (torre oeste) que flotan; se les sacan el fragmento de eco y la estrella (p1s/mb_*, ex_*), que hacen una espiral larga (unas 7 vueltas, de 30 a 1,5 bloques) alrededor del ojo mientras sube y crece (sp_*); se funden, el ojo se rompe y se abre el gateway (to_s4, s4). Sonidos warden.listening/roar y wither.ambient mantenidos.

[Ultimate v159]
- Set of Fools: en cada descanso (tras las oleadas 2-6, con el shulker) suena en bucle la intro de la oleada siguiente y se corta al empezar la oleada, que entra directo con su tema (music/rm_rest generico, rm_set siempre al tema). Oleadas 1-2 siguen con el tema de Set of Fools.

[Ultimate v158]
- Set of Fools: la intro de la oleada 3 ya no suena al empezar la oleada 3: suena en bucle en el descanso tras la oleada 2 (con el shulker) hasta que se le golpea; la oleada 3 empieza directo con su tema (music/rm_rest, rm_len, $pmn 7). El shulker del descanso acepta cualquier golpe de un jugador, cuerpo a cuerpo o a distancia (advancement dke:raid_fb_hit sin filtro de dano).
