# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v134: marca donde esta el jugador (dke.sd.pt) para medir el largo. Antes v133: la grieta vuelve al taladro y fija su direccion hacia el jugador mas cercano (ya no lo persigue). Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tp @e[type=minecraft:marker,tag=dke.sd.k,limit=1] ~ ~ ~
scoreboard players set $kl dke.sd 0
scoreboard players set $kt dke.sd 0
scoreboard players set $kmax dke.sd 999
kill @e[type=minecraft:marker,tag=dke.sd.pt]
tag @a remove dke.sd.t
execute at @e[type=minecraft:marker,tag=dke.sd.g,limit=1] run tag @p[gamemode=!spectator,distance=..96] add dke.sd.t
execute at @a[tag=dke.sd.t,limit=1] positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.sd.pt"]}
execute as @e[type=minecraft:marker,tag=dke.sd.k,limit=1] at @s facing entity @a[tag=dke.sd.t,limit=1] feet run tp @s ~ ~ ~ ~ 0
execute store result score $ky dke.sd run data get entity @e[type=minecraft:marker,tag=dke.sd.k,limit=1] Rotation[0]
