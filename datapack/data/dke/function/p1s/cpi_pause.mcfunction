# Ultimate v190: pausa antes de Chaos Prison (como la intro vieja): al acabar el tema la estrella y el eco se quedan quietos junto al ojo con glow y suena el golpe de siempre (dke:music.cp_intro, 1,09 s); 22 ticks despues chocan (orb_go, cpi_end) / ejecutor: servidor (s3 tick 211) / forzar: automatico
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.cp_intro music @s ~ ~ ~ 1 1 1
execute as @e[type=minecraft:item_display,tag=dke.p1orb] run data modify entity @s Glowing set value 1b
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run particle minecraft:dust{color:[0.25,0.60,1.0],scale:3.0} ~ ~ ~ 1 1 1 0 25 force @a[distance=..200]
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run particle minecraft:end_rod ~ ~ ~ 1 1 1 0.05 15 force @a[distance=..200]
