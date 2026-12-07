# DPB mod 1.0.2g: van al ojo despacio (22 ticks, desde t211) y chocan igual en t233. Ultimate v190: tras la pausa, la estrella y el eco van al ojo en 2 ticks; chocan en el tick 233 / ejecutor: servidor (s3 tick 231) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s teleport_duration set value 22
execute as @e[type=minecraft:item_display,tag=dke.p1orb] at @e[type=minecraft:marker,tag=dke.cpc,limit=1] run tp @s ~ ~ ~
