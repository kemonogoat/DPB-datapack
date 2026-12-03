# Ultimate v180: tras la explosion caen chispas moradas y amarillas (t 342-440) / ejecutor: servidor (si/run) / forzar: automatico
scoreboard players operation #m dke.si = $t dke.si
scoreboard players operation #m dke.si %= #4 dke.si
execute unless score #m dke.si matches 0 run return 0
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:falling_dust{block_state:"minecraft:magenta_concrete"} ~ ~ ~ 12 3 12 0 14 force
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:falling_dust{block_state:"minecraft:yellow_concrete"} ~ ~ ~ 9 3 9 0 6 force
execute as @e[type=minecraft:marker,tag=dke.si.x] at @s run particle minecraft:end_rod ~ ~ ~ 10 3 10 0.02 4 force
