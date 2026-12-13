# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v155: sonido y destello al abrirse el portal / ejecutor: marcador dke.p1gw / forzar: execute as @e[tag=dke.p1gw] at @s run function dke:p1s/gw_open
dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
playsound minecraft:block.end_portal.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.7 0.5
playsound minecraft:block.end_gateway.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 6 0.6 0.5
playsound minecraft:block.portal.trigger hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 4 0.8 0.3
