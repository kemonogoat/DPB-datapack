# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "summon_w": invocacion de esqueletos wither: almas. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien invoca. Forzar: /function dke:fx/cp/summon_w
dpbvfx shape soul 0.8 0 3FD0FF 0,1,0,1,1,1,0.03,12
dpbvfx shape soul 1 0 3FD0FF 0,1,0,1,1,1,0.03,8
playsound minecraft:particle.soul_escape hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.6
playsound minecraft:block.soul_soil.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.5
playsound minecraft:entity.wither.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 0.8 1.6
