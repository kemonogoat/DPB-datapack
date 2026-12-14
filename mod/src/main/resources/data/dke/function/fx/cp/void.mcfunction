# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "void": proyectiles del vacio (balas de shulker / ojos). Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/void
dpbvfx shape spark 1 0 FFFFFF 0,1,0,1,1,1,0.15,12
dpbvfx shape portal 1 0 C060FF 0,1,0,1.5,1.5,1.5,0.2,18
dpbvfx shape glow 0.8 0 B050C0 0,1,0,1,1,1,0,6
playsound minecraft:entity.shulker.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.amethyst_cluster.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 1.2
playsound minecraft:entity.illusioner.cast_spell hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.5 0.8
