# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v191: inicio de la intro de Chaos Prison: marcador dke.cpc (centro de la figura, 15 sobre el pincho para que la figura de radio 15 no lo toque, mirando al jugador mas cercano); el ojo sube por encima del centro y la estrella y el eco caen a la orbita (rl_fall) / ejecutor: servidor (s3 tick 1) / forzar: automatico
kill @e[type=minecraft:marker,tag=dke.cpc]
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~3 ~ {Tags:["dke.p1s","dke.cpc"]}
execute unless entity @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run summon minecraft:marker ~ ~12 ~ {Tags:["dke.p1s","dke.cpc"]}
execute as @e[type=minecraft:marker,tag=dke.cpc,limit=1] at @s facing entity @p[gamemode=!spectator] feet run tp @s ~ ~ ~ ~ 0
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run data modify entity @s teleport_duration set value 39
# DPB mod 1.0.2j: el ojo va directo al centro del pentagrama (antes subia 5 bloques mas y luego bajaba)
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.3,0.3,0.3,0.2,30
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:block.beacon.activate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 8 0.5 0.5
function dke:p1s/rl_fall
