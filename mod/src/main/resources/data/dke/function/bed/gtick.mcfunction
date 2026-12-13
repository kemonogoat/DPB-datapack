# global (desde p2/tick): rayos de camas (duran 8 ticks), castigos en curso y martillos
scoreboard players add @e[type=minecraft:item_display,tag=dke.bed.ray] dke.bed 1
kill @e[type=minecraft:item_display,tag=dke.bed.ray,scores={dke.bed=8..}]
execute as @a[scores={dke.bdt=1..}] at @s run function dke:bed/ptick
execute as @e[type=minecraft:marker,tag=dke.bed.m] at @s run function dke:bed/mtick
