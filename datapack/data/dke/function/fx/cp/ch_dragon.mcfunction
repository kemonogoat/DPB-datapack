# Ultimate v99: efecto CHAOS PRISON "ch_dragon": carga del dragon al empezar un ataque (aliento + portal inverso). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: dragon. Forzar: /function dke:fx/cp/ch_dragon
particle minecraft:dragon_breath ~ ~1 ~ 3 1.5 3 0.02 18 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~1 ~ 3 2 3 0.15 25 force @a[distance=..96]
particle minecraft:flash ~ ~2 ~ 0 0 0 0 1 force @a[distance=..96]
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.7
playsound minecraft:block.end_portal_frame.fill hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.6
playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3.5 0.8
