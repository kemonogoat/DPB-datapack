# Ultimate v192: las llaves recien aparecidas bajan 2 bloques lentamente (48 ticks) / ejecutor: servidor (s3 tick 101) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.cpk] run data modify entity @s teleport_duration set value 48
execute as @e[type=minecraft:item_display,tag=dke.cpk] at @s run tp @s ~ ~-2 ~
