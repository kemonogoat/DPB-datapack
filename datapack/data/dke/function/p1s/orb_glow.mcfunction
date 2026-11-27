# v233: al sonar la intro de Chaos Prison dejan de rotar y brillan (azul / blanco)
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s Glowing set value 1b
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run particle minecraft:dust{color:[0.25,0.60,1.0],scale:3.0} ~ ~ ~ 1 1 1 0 25 force @a[distance=..110]
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run particle minecraft:end_rod ~ ~ ~ 1 1 1 0.05 15 force @a[distance=..110]
