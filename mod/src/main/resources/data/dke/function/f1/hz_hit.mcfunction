# DPB mod 1.0.43: golpe del rayo de la jaula sin creeper ni nube de explosion: dano de explosion, empujon hacia arriba, estallido del mod (lines blast) y sonido; cooldown 20 ticks por jugador / ejecutor: jugador alcanzado por un rayo (thunder/lightning_damage) / forzar: tocar un rayo en Chaos Prison
execute if score @s dke.hzx matches 1.. run return 0
scoreboard players set @s dke.hzx 20
damage @s 8.0 minecraft:explosion by @e[type=minecraft:ender_dragon,tag=dke.started,limit=1]
dpbvfx lines blast ~ ~0.5 ~ 0.45 0 d45cff 16
playsound minecraft:entity.generic.explode hostile @a[distance=..40] ~ ~ ~ 1.2 1.3
