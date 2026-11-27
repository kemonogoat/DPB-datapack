# Los 2 lasers se encuentran en el centro. Ejecutor: global.
scoreboard players set $mt dke.ds 100
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.mark,limit=1] at @s run function dke:ds/meet_do
