Dragon Prime Battle - Ultimate v169 (1.21.1 NeoForge)
LOG DE CAMBIOS (ultimos 5)

[Ultimate v169]
- ISLA JARDIN: 12 postes de luz de parque (muro de piedra negra, poste de roble oscuro, 2 faroles colgando y uno arriba) y 10 bancos (2 escaleras de roble + letreros a los lados) dentro de los pilares (isl/deco_new, lp_build, bn0..bn3; marcadores dke.isl.dc). Se quitan en Chaos Prison (deco_clear) y vuelven con el pasto (deco_build).
- Raices colgantes de roble y roble oscuro bajo el borde de la isla, nada sobre la superficie (isl/roots, rt_*). 25 % menos hierba y flores (isl/g_top).
- Mod BEI DPB 3.1.2-dpb5: llegada al End en (180, 110, 0), por encima de los cristales; la plataforma es 4 bloques mas ancha, larga y alta (11x26x11); el pasillo baja con escaleras hasta la isla. El puente y la plataforma viejos se quitan solos.
- Todo sale con /function dke:isl/reset y en la primera entrada al End.

[Ultimate v168]
- REINICIO DE LA ISLA unido: /function dke:isl/reset hace /end_island reset (mod BEI DPB: pilares, pincho, portal; reinicia la pelea) y despues la isla jardin completa (isl/bei_reset).
- La primera vez que se entra al End se crea sola la isla modificada completa (isl/init -> isl/reset; $init dke.isl 4). En mundos de v167 o antes se hace una vez mas al entrar.

[Ultimate v167]
- ISLA JARDIN: el cambio de suelo va en su propio tick (dke:isl/run en el tag minecraft:tick), 1 anillo por tick y 3 filas de barrido: antes se pasaba del limite de comandos del tick principal y la isla quedaba a medias.
- REINICIO DE LA ISLA: /function dke:isl/reset (unos 9 s). Quita animales, arboles, plantas, pasto, tierra, glowstone y lana, y crea la isla jardin completa: pasto, flores de 1 bloque, glowstone, 2 estanques con ranas, arboles y animales con gallinas (isl/rs_col, $rs dke.isl).
- Mod BEI DPB 3.1.2-dpb4: al poner o limpiar pilares y la torre (/end_island reset, respawn del dragon) ya no borra pasto, tierra, flores, glowstone, lana, agua ni arboles, y la explosion de cada pilar ya no rompe bloques. Esto era lo que seguia rompiendo el suelo del centro y de las torres.

[Ultimate v166]
- ISLA JARDIN: solo plantas de 1 bloque (sin girasol, lila, rosal, peonia ni hierba alta; las que habia se quitan, tag dke:isl_tall); 5 gallinas; segundo estanque en (-30, -22) (isl/pond, marcadores dke.isl.p1/p2; ambos pasan a lana en Set of Fools). En mundos de v164 se aplica solo una vez ($init dke.isl 3, isl/up166: gallinas y ranas sin repetir los demas animales).
- El dragon ya no rompe el pasto, la tierra, el glowstone, la lana, las flores, el agua ni los arboles (tag minecraft:dragon_immune): eso era lo que se rompia en el centro y junto a las torres al empezar Set of Fools.
- MODO AVENTURA: el jugador en supervivencia pasa a aventura la primera vez que esta en el End (isl/adv, tag dke.adv).
- Mod BEI DPB 3.1.2-dpb3: sin el anillo alto de ladrillo de las torres (queda el de la base). Hacer /end_island reset.

[Ultimate v165]
- PROTECCION DE CAIDA (isl/fall_save, fall_tp): el jugador que cae de la isla (y < 10 en el End, a menos de 300 bloques del centro) vuelve a un punto al azar de la isla central (radio 15-45), 10 bloques sobre el suelo, y recibe el dano de caida normal. Activa hasta que muere el dragon ($fpo dke.isl 1 en ender_dragon_death); se reactiva al empezar cada pelea (p1s/begin).
- Mod YUNG's Better End Island DPB edition 3.1.2-dpb2: llegada al End en (180, 56, 0), fuera de la isla, con puente de ladrillo de end stone de 3 de ancho hasta la isla (muros y end rods); sin spawn natural de endermans ni mutant endermans en la isla central (InControl ya no hace falta).
