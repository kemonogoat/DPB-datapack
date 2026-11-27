# Ultimate v99: efecto CHAOS PRISON "mine": mina armada: chispa de fuego. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: punto de la mina. Forzar: /function dke:fx/cp/mine
particle minecraft:flame ~ ~0.3 ~ 0.3 0.1 0.3 0.04 6 force @a[distance=..96]
particle minecraft:firework ~ ~0.5 ~ 0.2 0.2 0.2 0.08 4 force @a[distance=..96]
playsound minecraft:item.firecharge.use hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.5 1.3
playsound minecraft:block.note_block.basedrum hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
