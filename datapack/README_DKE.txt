Dragon Prime Battle - Ultimate v166 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v166]
- ISLA JARDIN: solo plantas de 1 bloque (sin girasol, lila, rosal, peonia ni hierba alta; las que habia se quitan, tag dke:isl_tall); 5 gallinas; segundo estanque en (-30, -22) (isl/pond, marcadores dke.isl.p1/p2; ambos pasan a lana en Set of Fools). En mundos de v164 se aplica solo una vez ($init dke.isl 3, isl/up166: gallinas y ranas sin repetir los demas animales).
- El dragon ya no rompe el pasto, la tierra, el glowstone, la lana, las flores, el agua ni los arboles (tag minecraft:dragon_immune): eso era lo que se rompia en el centro y junto a las torres al empezar Set of Fools.
- MODO AVENTURA: el jugador en supervivencia pasa a aventura la primera vez que esta en el End (isl/adv, tag dke.adv).
- Mod BEI DPB 3.1.2-dpb3: sin el anillo alto de ladrillo de las torres (queda el de la base). Hacer /end_island reset.

[Ultimate v165]
- PROTECCION DE CAIDA (isl/fall_save, fall_tp): el jugador que cae de la isla (y < 10 en el End, a menos de 300 bloques del centro) vuelve a un punto al azar de la isla central (radio 15-45), 10 bloques sobre el suelo, y recibe el dano de caida normal. Activa hasta que muere el dragon ($fpo dke.isl 1 en ender_dragon_death); se reactiva al empezar cada pelea (p1s/begin).
- Mod YUNG's Better End Island DPB edition 3.1.2-dpb2: llegada al End en (180, 56, 0), fuera de la isla, con puente de ladrillo de end stone de 3 de ancho hasta la isla (muros y end rods); sin spawn natural de endermans ni mutant endermans en la isla central (InControl ya no hace falta).

[Ultimate v164]
- Arreglo ISLA JARDIN: el pasto no aparecia. El anillo no giraba (el marcador se giraba relativo a una rotacion fija: 1 columna por anillo); ahora gira con rotated en el contexto (isl/ring, ring_go). El barrido final se atascaba (tp sin at @s sacaba el marcador de la isla); ahora va sin marcador (isl/sweep_start, sweep, sw_rows, sw_row nueva, sw_z). $init dke.isl pasa a 2: la isla jardin se crea otra vez sola en los mundos donde v163 fallo. isl/cull ya no se salta si hay un dragon fuera de la pelea.

[Ultimate v163]
- ISLA JARDIN (dke:isl/*): la primera vez que se enciende el datapack, la isla central (radio ~139) se cubre de pasto con 2 capas de tierra, hierba corta, flores de todo tipo (pequenas y altas) y glowstone a ras del suelo al azar (zonas claras y oscuras). Estanque 9x7 con nenufares y 4 ranas en (26,18); arboles de roble y abeto (normales y grandes) mas alla de los pilares; vacas, cerdos, conejos y ovejas. Sin endermans/mutant endermans naturales en la isla mientras no hay dragon (isl/cull).
- Set of Fools (p1s/begin -> isl/sof): los animales desaparecen y el agua del estanque pasa a lana azul claro. Chaos Prison (chaos_begin -> isl/barren): pasto, tierra, flores, glowstone y lana desaparecen desde el centro y queda end stone. Al morir el dragon (ender_dragon_death, 200 ticks) vuelven pasto, flores y estanque (isl/green), sin animales. Forzar: dke:isl/garden | green | barren | sof.

[Ultimate v162]
- Musica ambiente del End (fuera de la pelea): welcome sustituye a ascent (borrados ascent y ascent_in del resourcepack). Al empezar la pelea welcome sigue sin cortarse ni reiniciarse (el ambiente pasa su inicio a la musica de Set of Fools) y suena hasta que empieza la oleada 1, donde entra el tema 1-3. Cambiadas: music/amb_start, amb_in, amb_player, amb_leave, ambient_off, p1s/begin, compat/phase_clean_soft.
