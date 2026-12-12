execute as @e[type=minecraft:marker,tag=dke.seqpos] at @s align y positioned ~ ~-1 ~ run setblock ~ ~ ~ minecraft:air
kill @e[type=minecraft:marker,tag=dke.seqpos]
kill @e[type=minecraft:block_display,tag=dke.egg]
kill @e[type=minecraft:marker,tag=dke.eggm]
kill @e[type=minecraft:marker,tag=dke.eggw]
scoreboard players set $seq dke.compat 0
scoreboard players set $seqst dke.compat 0
# v187: solo se quita de golpe si la secuencia se aborta antes de la pista intro; despues se desvanece sola
execute unless score $qt dke.compat matches 1549.. run effect clear @a minecraft:darkness
scoreboard players set $qt dke.compat 0
