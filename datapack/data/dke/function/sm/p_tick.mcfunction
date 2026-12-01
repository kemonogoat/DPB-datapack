# Ultimate v177: INVOCACION DE CRISTALES: la perla avanza 2,2 bloques por tick hacia el cristal (estela de end rod); al llegar estalla / ejecutor: marcador dke.smp / forzar: automatico
scoreboard players add @s dke.sm 1
execute if entity @e[type=minecraft:marker,tag=dke.smt,distance=..2.2] run return run function dke:sm/p_hit
execute if score @s dke.sm matches 40.. run return run function dke:sm/p_hit
execute facing entity @e[type=minecraft:marker,tag=dke.smt,limit=1] feet run tp @s ^ ^ ^2.2 ~ ~
execute at @s run tp @e[type=minecraft:item_display,tag=dke.smpd] ~ ~ ~
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.05 0.05 0.05 0.01 3 force
execute at @s positioned ^ ^ ^-1.1 run particle minecraft:end_rod ~ ~ ~ 0.05 0.05 0.05 0.01 2 force
