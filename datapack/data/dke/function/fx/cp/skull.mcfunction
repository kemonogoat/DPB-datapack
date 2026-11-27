# Ultimate v99: efecto CHAOS PRISON "skull": disparo de calaveras: llama de alma y humo. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/skull
particle minecraft:soul_fire_flame ~ ~1 ~ 0.6 0.6 0.6 0.06 8 force @a[distance=..96]
particle minecraft:large_smoke ~ ~1 ~ 0.5 0.5 0.5 0.03 4 force @a[distance=..96]
particle minecraft:sculk_soul ~ ~1 ~ 0.5 0.5 0.5 0.04 3 force @a[distance=..96]
playsound minecraft:entity.wither_skeleton.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
playsound minecraft:particle.soul_escape hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.soul_sand.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
