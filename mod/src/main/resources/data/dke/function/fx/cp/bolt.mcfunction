# Ultimate v99: efecto CHAOS PRISON "bolt": marca electrica sobre el jugador. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: jugador. Forzar: /function dke:fx/cp/bolt
particle minecraft:electric_spark ~ ~0.2 ~ 0.8 0.2 0.8 0.3 12 force @a[distance=..96]
particle minecraft:end_rod ~ ~3 ~ 0.2 1.5 0.2 0.01 4 force @a[distance=..96]
playsound minecraft:block.copper_bulb.turn_on hostile @s ~ ~ ~ 1.5 1.5
playsound minecraft:entity.firework_rocket.twinkle_far hostile @s ~ ~ ~ 1.2 1.2
