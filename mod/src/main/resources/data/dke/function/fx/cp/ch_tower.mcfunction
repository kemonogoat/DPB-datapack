# Ultimate v99: efecto CHAOS PRISON "ch_tower": carga de la torre al empezar su ataque (destello en el cristal). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/ch_tower
particle minecraft:end_rod ~ ~1 ~ 0.3 0.6 0.3 0.08 10 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~1 ~ 1 1.5 1 0.12 18 force @a[distance=..96]
particle minecraft:dust{color:[0.75,0.25,1.0],scale:1.4} ~ ~1 ~ 0.8 0.8 0.8 0 8 force @a[distance=..96]
playsound minecraft:block.amethyst_block.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.4
playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.4
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.8
