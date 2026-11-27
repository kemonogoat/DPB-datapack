# Ultimate v133: la grieta vuelve al taladro y fija su direccion hacia el jugador mas cercano (ya no lo persigue). Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tp @e[type=minecraft:marker,tag=dke.sd.k,limit=1] ~ ~ ~
scoreboard players set $kl dke.sd 0
tag @a remove dke.sd.t
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tag @p[gamemode=!spectator,distance=..96] add dke.sd.t
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s facing entity @a[tag=dke.sd.t,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score $ky dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.k,limit=1] Rotation[0]
