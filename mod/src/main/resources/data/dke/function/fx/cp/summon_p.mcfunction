# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v99: efecto CHAOS PRISON "summon_p": invocacion de pillagers: humo y magia. Solo sonidos vanilla, particulas limitadas a 96 bloques. Ejecutor/posicion: quien invoca. Forzar: /function dke:fx/cp/summon_p
dpbvfx shape smoke 0.6 0 E0E0E0 0,1,0,1,1,1,0.05,12
dpbvfx shape glow 0.8 0 B050C0 0,1,0,1,1,1,0,8
playsound minecraft:entity.illusioner.mirror_move hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 0.8
playsound minecraft:entity.pillager.celebrate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7
