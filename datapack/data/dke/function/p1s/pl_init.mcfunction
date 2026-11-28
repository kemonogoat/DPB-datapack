# Ultimate v155: datos de vuelo de la perla: inicio = su posicion; final = 3 bloques desde el centro (dke.p1tgt) hacia su torre / ejecutor: la perla nueva (dke.rpi) / forzar: automatico (pl_launch)
execute store result score @s dke.rsx run data get entity @s Pos[0] 100
execute store result score @s dke.rsy run data get entity @s Pos[1] 100
execute store result score @s dke.rsz run data get entity @s Pos[2] 100
scoreboard players set @s dke.rpt 0
scoreboard players set @s dke.rpa 0
execute at @e[type=minecraft:marker,tag=dke.p1tgt,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.rpm"]}
execute as @e[type=minecraft:marker,tag=dke.rpm,limit=1] at @s facing entity @e[type=minecraft:item_display,tag=dke.rpi,limit=1] feet run tp @s ^ ^ ^3
execute store result score @s dke.rex run data get entity @e[type=minecraft:marker,tag=dke.rpm,limit=1] Pos[0] 100
execute store result score @s dke.rey run data get entity @e[type=minecraft:marker,tag=dke.rpm,limit=1] Pos[1] 100
execute store result score @s dke.rez run data get entity @e[type=minecraft:marker,tag=dke.rpm,limit=1] Pos[2] 100
kill @e[type=minecraft:marker,tag=dke.rpm]
tag @s remove dke.rpi
