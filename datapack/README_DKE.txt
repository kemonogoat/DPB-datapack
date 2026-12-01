Dragon Prime Battle - Ultimate v164 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v164]
- Arreglo ISLA JARDIN: el pasto no aparecia. El anillo no giraba (el marcador se giraba relativo a una rotacion fija: 1 columna por anillo); ahora gira con rotated en el contexto (isl/ring, ring_go). El barrido final se atascaba (tp sin at @s sacaba el marcador de la isla); ahora va sin marcador (isl/sweep_start, sweep, sw_rows, sw_row nueva, sw_z). $init dke.isl pasa a 2: la isla jardin se crea otra vez sola en los mundos donde v163 fallo. isl/cull ya no se salta si hay un dragon fuera de la pelea.

[Ultimate v163]
- ISLA JARDIN (dke:isl/*): la primera vez que se enciende el datapack, la isla central (radio ~139) se cubre de pasto con 2 capas de tierra, hierba corta, flores de todo tipo (pequenas y altas) y glowstone a ras del suelo al azar (zonas claras y oscuras). Estanque 9x7 con nenufares y 4 ranas en (26,18); arboles de roble y abeto (normales y grandes) mas alla de los pilares; vacas, cerdos, conejos y ovejas. Sin endermans/mutant endermans naturales en la isla mientras no hay dragon (isl/cull).
- Set of Fools (p1s/begin -> isl/sof): los animales desaparecen y el agua del estanque pasa a lana azul claro. Chaos Prison (chaos_begin -> isl/barren): pasto, tierra, flores, glowstone y lana desaparecen desde el centro y queda end stone. Al morir el dragon (ender_dragon_death, 200 ticks) vuelven pasto, flores y estanque (isl/green), sin animales. Forzar: dke:isl/garden | green | barren | sof.

[Ultimate v162]
- Musica ambiente del End (fuera de la pelea): welcome sustituye a ascent (borrados ascent y ascent_in del resourcepack). Al empezar la pelea welcome sigue sin cortarse ni reiniciarse (el ambiente pasa su inicio a la musica de Set of Fools) y suena hasta que empieza la oleada 1, donde entra el tema 1-3. Cambiadas: music/amb_start, amb_in, amb_player, amb_leave, ambient_off, p1s/begin, compat/phase_clean_soft.

[Ultimate v161]
- Arreglo: el tema de las oleadas 1-3 (y break before final waves) no sonaba: music/rm_go paraba con stopsound el mismo tema que lanzaba en ese tick. Ahora solo para los demas.

[Ultimate v160]
- Set of Fools, musica nueva: welcome sustituye al tema de Set of Fools (antes de la raid). Oleadas 1-3: raid 1-3 theme (tambien en sus descansos). Oleada 4: intro 4-6 + 4-5 raid theme; la 5 empieza sin descanso al acabar la 4. Descanso tras la 5: break before final waves. Oleada 6: intro 4-6 + finals raids theme; la 7 sin descanso; sigue con las torres. Al destruirlas: outro nuevo (raid end) y silencio. music/rm_go, rm_keep nuevas; rm_set, rm_rest, rm_len, rm_set9, rm_stop, p1m_start cambiadas. Borrados los temas/intros v154 de las oleadas 3-7.
- Intro de la Chaos Prison rehecha: sin perlas. Ojo de ender en el centro (p1s/eye_*): hay que golpearlo o dispararle (interaccion + shulker invisible, advancement dke:p1s_eye_hit). Aparecen un warden (torre este) y un wither (torre oeste) que flotan; se les sacan el fragmento de eco y la estrella (p1s/mb_*, ex_*), que hacen una espiral larga (unas 7 vueltas, de 30 a 1,5 bloques) alrededor del ojo mientras sube y crece (sp_*); se funden, el ojo se rompe y se abre el gateway (to_s4, s4). Sonidos warden.listening/roar y wither.ambient mantenidos.
