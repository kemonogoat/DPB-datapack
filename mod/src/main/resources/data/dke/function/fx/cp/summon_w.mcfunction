# Ultimate v99: efecto CHAOS PRISON "summon_w": invocacion de esqueletos wither: almas. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien invoca. Forzar: /function dke:fx/cp/summon_w
particle minecraft:soul ~ ~1 ~ 1 1 1 0.03 12 force @a[distance=..96]
particle minecraft:soul_fire_flame ~ ~1 ~ 1 1 1 0.03 8 force @a[distance=..96]
playsound minecraft:particle.soul_escape hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
playsound minecraft:block.soul_soil.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5
playsound minecraft:entity.wither.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.8 1.6
