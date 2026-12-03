# Ultimate v189: estela de la estrella y el eco mientras caen (ticks 1-40) y en el choque final (200-211) / ejecutor: servidor (s3) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run particle minecraft:sculk_soul ~ ~ ~ 0.2 0.2 0.2 0.01 2 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run particle minecraft:dust{color:[0.25,0.6,1.0],scale:1.5} ~ ~ ~ 0.15 0.15 0.15 0 2 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.01 2 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.5} ~ ~ ~ 0.15 0.15 0.15 0 2 force @a[distance=..200]
