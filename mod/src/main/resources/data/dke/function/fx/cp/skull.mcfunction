# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "skull": disparo de calaveras: llama de alma y humo. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien dispara. Forzar: /function dke:fx/cp/skull
dpbvfx shape soul 1 0 3FD0FF 0,1,0,0.6,0.6,0.6,0.06,8
dpbvfx shape smoke 1.2 0 2A2A2A 0,1,0,0.5,0.5,0.5,0.03,4
dpbvfx shape soul 0.8 0 2EE6FF 0,1,0,0.5,0.5,0.5,0.04,3
playsound minecraft:entity.wither_skeleton.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
playsound minecraft:particle.soul_escape hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:block.soul_sand.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6
