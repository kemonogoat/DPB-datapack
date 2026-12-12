# Ultimate v99: efecto CHAOS PRISON "beacon": rayo de beacon: luz y resonancia. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/beacon
particle minecraft:end_rod ~ ~1 ~ 0.5 1 0.5 0.15 14 force @a[distance=..96]
particle minecraft:electric_spark ~ ~1 ~ 0.8 0.8 0.8 0.2 6 force @a[distance=..96]
playsound minecraft:block.conduit.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.4
playsound minecraft:block.amethyst_block.chime hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
