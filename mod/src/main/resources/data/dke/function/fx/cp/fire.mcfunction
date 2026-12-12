# Ultimate v99: efecto CHAOS PRISON "fire": disparo de cargas igneas: llamarada. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/fire
particle minecraft:flame ~ ~1 ~ 0.4 0.4 0.4 0.08 8 force @a[distance=..96]
particle minecraft:lava ~ ~1 ~ 0.3 0.3 0.3 0 2 force @a[distance=..96]
particle minecraft:smoke ~ ~1 ~ 0.4 0.4 0.4 0.03 3 force @a[distance=..96]
playsound minecraft:item.firecharge.use hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
playsound minecraft:entity.blaze.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.4
