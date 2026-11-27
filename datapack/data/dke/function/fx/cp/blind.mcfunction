# Ultimate v99: efecto CHAOS PRISON "blind": bola cegadora: tinta y almas. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: dragon. Forzar: /function dke:fx/cp/blind
particle minecraft:squid_ink ~ ~1 ~ 0.8 0.8 0.8 0.05 10 force @a[distance=..96]
particle minecraft:sculk_soul ~ ~1 ~ 0.8 0.8 0.8 0.03 4 force @a[distance=..96]
playsound minecraft:entity.illusioner.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.7
playsound minecraft:entity.illusioner.prepare_blindness hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.sculk_shrieker.shriek hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1 1.6
