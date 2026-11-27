# Ultimate v99: efecto CHAOS PRISON "tnt": lanzamiento de TNT: mecha y chispas. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien lanza. Forzar: /function dke:fx/cp/tnt
particle minecraft:smoke ~ ~1 ~ 0.4 0.4 0.4 0.05 10 force @a[distance=..96]
particle minecraft:flame ~ ~1 ~ 0.3 0.3 0.3 0.05 5 force @a[distance=..96]
particle minecraft:firework ~ ~1 ~ 0.3 0.3 0.3 0.1 4 force @a[distance=..96]
playsound minecraft:entity.creeper.primed hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.7
playsound minecraft:block.fire.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 1.4
