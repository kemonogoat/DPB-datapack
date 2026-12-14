# Ultimate v99: efecto CHAOS PRISON "te": ataque de TRU.E: rugido y remolino de aliento. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: dragon. Forzar: /function dke:fx/cp/te
particle minecraft:dragon_breath ~ ~ ~ 4 2 4 0.04 25 force @a[distance=..96]
particle minecraft:end_rod ~ ~ ~ 2 2 2 0.2 10 force @a[distance=..96]
playsound minecraft:entity.ender_dragon.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.6
playsound minecraft:block.end_gateway.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.6
