# Ultimate v211: EYE DASH: ojo: posicion en centesimas (dke.fmx/fmy/fmz), velocidad horizontal 0.35/tick hacia el jugador mas cercano y un pequeno salto inicial / ejecutor: ojo dke.edh.e / forzar: /function dke:force/eye_dash
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run data get entity @s Pos[1] 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
scoreboard players set @s dke.fmvx 0
scoreboard players set @s dke.fmvz 0
scoreboard players set @s dke.fmvy 20
scoreboard players set @s dke.edh 0
scoreboard players set @s dke.edht 0
execute facing entity @p[gamemode=!spectator,gamemode=!creative] feet rotated ~ 0 positioned ^ ^ ^0.35 run summon minecraft:marker ~ ~ ~ {Tags:["dke.edh.tmp"]}
execute store result score @s dke.fmvx run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[0] 100
execute store result score @s dke.fmvz run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[2] 100
execute if entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] run scoreboard players operation @s dke.fmvx -= @s dke.fmx
execute if entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] run scoreboard players operation @s dke.fmvz -= @s dke.fmz
kill @e[type=minecraft:marker,tag=dke.edh.tmp]
