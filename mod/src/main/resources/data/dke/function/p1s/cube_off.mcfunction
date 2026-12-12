# Ultimate v195: (antes dentro de p1s/free) el cubo de la prision se rompe con sonido de cristal / ejecutor: cualquiera / forzar: function dke:force/free_dragon en Chaos Prison
# el cubo se rompe
execute as @e[type=minecraft:marker,tag=dke.p1cube] at @s run function dke:p1s/cube_break
kill @e[type=minecraft:marker,tag=dke.p1cube]
# DPB 1.0: quita la jaula del mod
execute in minecraft:the_end as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run dpbvfx cage @s 10 3 0.5 b04cff 0
# v45: sonido de cristal rompiendose (capas) para todos los jugadores de la arena
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 4 0.7
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 4 1.1
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.amethyst_cluster.break master @s ~ ~ ~ 4 0.8
