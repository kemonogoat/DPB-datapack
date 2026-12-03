# Ultimate v188 (huevo = block_display): fin de la parte 1: suena el intro theme parte 2 (246 ticks) y el dragon sale disparado al cielo / ejecutor: servidor (si/run, t 327) / forzar: automatico
execute as @a[predicate=dke:music_zone] at @s run playsound dke:music.si_p2 music @s ~ ~ ~ 1 1 1
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 6 0.8
execute as @e[type=minecraft:block_display,tag=dke.si.e] at @s run particle minecraft:cloud ~ ~-2 ~ 3 0.5 3 0.05 40 force
