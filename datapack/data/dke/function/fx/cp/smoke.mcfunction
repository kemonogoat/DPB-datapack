# Ultimate v99: efecto CHAOS PRISON "smoke": creeper en humo: humareda negra. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: punto del creeper. Forzar: /function dke:fx/cp/smoke
particle minecraft:large_smoke ~ ~0.5 ~ 0.6 0.4 0.6 0.03 8 force @a[distance=..96]
particle minecraft:ash ~ ~1 ~ 1 1 1 0 10 force @a[distance=..96]
playsound minecraft:entity.creeper.hurt hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
playsound minecraft:entity.phantom.flap hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
