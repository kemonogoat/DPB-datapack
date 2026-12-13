# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
dpbvfx shape shard 1 0 8A8A8A 0,0,0,3,3,3,0.4,150
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
dpbvfx puff boom ~ ~ ~ 0 0 0 0 1 2.5 FFB070
dpbvfx shape spark 1 0 FFFFFF 0,0,0,4,4,4,0.3,120
playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.6
playsound minecraft:block.glass.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5
