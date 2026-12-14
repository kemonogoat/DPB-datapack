# DPB mod 1.0.69: parte de FURIOUS DISK (Prime)
# Ultimate v207: TRIANGULO: punta 0 (dke.fdk.v0) = torre mas cercana al jugador mas cercano al dragon; puntas 1 y 2 = torres a 120/240 grados alrededor de 0,0; el disco i va a la punta i-1 ($v1..$v3) / ejecutor: global (fdk/p_sum) / forzar: /function dke:force/furious_disk
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v0
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v1
tag @e[type=minecraft:marker,tag=dke.crystal] remove dke.fdk.v2
execute at @e[type=minecraft:marker,tag=dke.fdk.c1,limit=1] at @p[gamemode=!spectator] as @e[type=minecraft:marker,tag=dke.crystal,sort=nearest,limit=1] run tag @s add dke.fdk.v0
execute as @e[type=minecraft:marker,tag=dke.fdk.v0,limit=1] at @s positioned 0 ~ 0 facing entity @s feet rotated ~120 0 positioned ^ ^ ^64 as @e[type=minecraft:marker,tag=dke.crystal,tag=!dke.fdk.v0,sort=nearest,limit=1] run tag @s add dke.fdk.v1
execute as @e[type=minecraft:marker,tag=dke.fdk.v0,limit=1] at @s positioned 0 ~ 0 facing entity @s feet rotated ~240 0 positioned ^ ^ ^64 as @e[type=minecraft:marker,tag=dke.crystal,tag=!dke.fdk.v0,tag=!dke.fdk.v1,sort=nearest,limit=1] run tag @s add dke.fdk.v2
execute unless entity @e[type=minecraft:marker,tag=dke.fdk.v2,limit=1] run return run function dke:fdk/shatter
scoreboard players set $v1 dke.fdk 0
scoreboard players set $v2 dke.fdk 1
scoreboard players set $v3 dke.fdk 2
function dke:fdk/aim_s {i:1,tg:"ax",d:0}
function dke:fdk/aim_s {i:2,tg:"ax",d:0}
function dke:fdk/aim_s {i:3,tg:"ax",d:0}
function dke:fdk/go
