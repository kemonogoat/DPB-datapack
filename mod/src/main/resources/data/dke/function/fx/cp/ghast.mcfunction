# Ultimate v99: efecto CHAOS PRISON "ghast": hiper carga: ghast en llamas. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: dragon. Forzar: /function dke:fx/cp/ghast
particle minecraft:flame ~ ~6 ~ 1.5 1.5 1.5 0.05 15 force @a[distance=..96]
particle minecraft:large_smoke ~ ~6 ~ 1.5 1.5 1.5 0.03 8 force @a[distance=..96]
playsound minecraft:entity.ghast.scream hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.6
playsound minecraft:block.respawn_anchor.charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
