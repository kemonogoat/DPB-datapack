# Ultimate v99: efecto CHAOS PRISON "laser": laser del cristal: carga roja. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: cristal. Forzar: /function dke:fx/cp/laser
particle minecraft:dust{color:[1.0,0.1,0.1],scale:1.6} ~ ~1 ~ 0.6 0.6 0.6 0 10 force @a[distance=..96]
particle minecraft:end_rod ~ ~1 ~ 0.4 0.4 0.4 0.08 6 force @a[distance=..96]
playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.8
playsound minecraft:entity.elder_guardian.curse hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.6 1.6
