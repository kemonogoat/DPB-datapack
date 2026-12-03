# Ultimate v189: las llaves vuelan al ojo del centro (26 ticks) / ejecutor: servidor (s3 tick 104) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.cpk] run data modify entity @s teleport_duration set value 26
execute as @e[type=minecraft:item_display,tag=dke.cpk] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
