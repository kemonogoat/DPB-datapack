# DPB mod 1.0.35: particulas vanilla de las torres cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
dpbvfx puff boom ^ ^ ^ 0.5 0.5 0.5 0 10 1 FFD0A0
playsound entity.generic.explode block @a[predicate=dke:dragon_lair] ^ ^ ^ 1.4 1.2
execute as @a[distance=..4,predicate=dke:on_ground] run damage @s 5.0 minecraft:mob_projectile by @n[tag=dke.firing]
tag @s remove dke.firing
tag @s remove dke.charging
scoreboard players reset @s dke.time