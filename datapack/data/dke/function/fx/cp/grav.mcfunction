# Ultimate v99: efecto CHAOS PRISON "grav": antigravedad: viento ascendente. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/grav
particle minecraft:end_rod ~ ~-6 ~ 3 1 3 0.1 12 force @a[distance=..96]
particle minecraft:cloud ~ ~-6 ~ 3 1 3 0.05 8 force @a[distance=..96]
playsound minecraft:entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.4
playsound minecraft:block.beacon.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.6
playsound minecraft:entity.breeze.idle_air hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
