# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# DPB mod 1.0.23: particulas vanilla cambiadas por VFX del mod (dpbvfx puff, misma dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v133: estela en la punta inclinada. Antes v132: caida recta acelerada (1 a 4 pasos de 0,5 por tick) hasta que la punta toca el suelo. Ejecutor: global. Forzar: /function dke:force/soul_drill
scoreboard players set $ok dke.sd 0
# Ultimate v135: espiral y silbido grave que sube de tono. Forzar: /function dke:force/soul_drill
scoreboard players operation $m dke.sd = $t dke.sd
scoreboard players operation $m dke.sd %= $12 dke.sd
execute if score $m dke.sd matches 0 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_0
execute if score $m dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_1
execute if score $m dke.sd matches 2 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_2
execute if score $m dke.sd matches 3 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_3
execute if score $m dke.sd matches 4 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_4
execute if score $m dke.sd matches 5 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_5
execute if score $m dke.sd matches 6 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_6
execute if score $m dke.sd matches 7 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_7
execute if score $m dke.sd matches 8 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_8
execute if score $m dke.sd matches 9 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_9
execute if score $m dke.sd matches 10 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_10
execute if score $m dke.sd matches 11 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/sp_11
execute if score $t dke.sd matches 1 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.50
execute if score $t dke.sd matches 4 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.56
execute if score $t dke.sd matches 7 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.62
execute if score $t dke.sd matches 10 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.68
execute if score $t dke.sd matches 13 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.74
execute if score $t dke.sd matches 16 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.80
execute if score $t dke.sd matches 19 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.86
execute if score $t dke.sd matches 22 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.92
execute if score $t dke.sd matches 25 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 0.98
execute if score $t dke.sd matches 28 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 1.04
execute if score $t dke.sd matches 31 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 1.10
execute if score $t dke.sd matches 34 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 1.16
execute if score $t dke.sd matches 37 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run playsound minecraft:entity.phantom.swoop hostile @a[distance=..128] ~ ~ ~ 3 1.22
function dke:sd/fall_step
execute if score $t dke.sd matches 4.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute if score $t dke.sd matches 8.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute if score $t dke.sd matches 12.. if score $ok dke.sd matches 0 run function dke:sd/fall_step
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^12.9 run dpbvfx puff soul ~ ~ ~ 0.3 1 0.3 0.02 4 1 3FD0FF
execute if score $t dke.sd matches 80.. if score $ok dke.sd matches 0 run function dke:sd/impact
