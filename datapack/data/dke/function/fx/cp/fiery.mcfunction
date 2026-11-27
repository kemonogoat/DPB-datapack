# Ultimate v99: efecto CHAOS PRISON "fiery": aura de fuego: llamarada en anillo. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/fiery
particle minecraft:flame ~ ~1 ~ 3 0.5 3 0.05 18 force @a[distance=..96]
particle minecraft:lava ~ ~1 ~ 1 0.5 1 0 3 force @a[distance=..96]
playsound minecraft:entity.blaze.burn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:item.firecharge.use hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.7
playsound minecraft:block.fire.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
