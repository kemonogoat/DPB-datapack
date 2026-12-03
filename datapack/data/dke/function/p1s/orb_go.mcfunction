# Ultimate v189: la estrella y el eco dejan la orbita y van al ojo; chocan en el tick 211 (al acabar el tema) / ejecutor: servidor (s3 tick 200) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 11
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
