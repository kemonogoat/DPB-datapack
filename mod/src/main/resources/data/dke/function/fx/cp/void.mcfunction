# Ultimate v99: efecto CHAOS PRISON "void": proyectiles del vacio (balas de shulker / ojos). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/void
particle minecraft:end_rod ~ ~1 ~ 1 1 1 0.15 12 force @a[distance=..96]
particle minecraft:reverse_portal ~ ~1 ~ 1.5 1.5 1.5 0.2 18 force @a[distance=..96]
particle minecraft:witch ~ ~1 ~ 1 1 1 0 6 force @a[distance=..96]
playsound minecraft:entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.amethyst_cluster.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.2
playsound minecraft:entity.illusioner.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
