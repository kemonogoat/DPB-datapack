# Ultimate v99: efecto CHAOS PRISON "wind": rafaga de viento. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: dragon. Forzar: /function dke:fx/cp/wind
particle minecraft:small_gust ~ ~1 ~ 1 1 1 0 3 force @a[distance=..96]
particle minecraft:white_smoke ~ ~1 ~ 1 1 1 0.05 8 force @a[distance=..96]
playsound minecraft:entity.breeze.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.9
playsound minecraft:entity.breeze.wind_burst hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.2
playsound minecraft:entity.wind_charge.throw hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.7
