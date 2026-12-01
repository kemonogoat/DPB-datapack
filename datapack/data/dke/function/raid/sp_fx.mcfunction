# Ultimate v170: aparicion de un mob de la raid: rayo de particulas que cae del cielo (marcador dke.rsb, sp_tick) + sonido en capas (inicio) / ejecutor: el mob nuevo, en su posicion / forzar: execute as @n[tag=dke.raider] at @s run function dke:raid/sp_fx (v170: destello flash donde empieza el rayo)
tag @s add dke.rfx
summon minecraft:marker ~ ~24 ~ {Tags:["dke.rsb","dke.rsbn"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.rsbn] dke.rpt 0
tag @e[type=minecraft:marker,tag=dke.rsbn] remove dke.rsbn
particle minecraft:flash ~ ~24 ~ 0 0 0 0 1 force @a[distance=..160]
particle minecraft:end_rod ~ ~24 ~ 0.3 0.3 0.3 0.05 12 force @a[distance=..160]
playsound minecraft:entity.illusioner.prepare_mirror hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.7 0.15
playsound minecraft:block.beacon.power_select hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.6 1.8 0.1
playsound minecraft:entity.warden.sonic_charge hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.2 1.9 0.08
