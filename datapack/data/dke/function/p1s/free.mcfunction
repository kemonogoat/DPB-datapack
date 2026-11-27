# Llamado desde compat/phase_free: el dragon se libera de la Chaos Prison (misma fase). Suena la intro de la liberacion y despues su bucle
# el cubo se rompe
execute as @e[type=minecraft:marker,tag=dke.p1cube] at @s run function dke:p1s/cube_break
kill @e[type=minecraft:marker,tag=dke.p1cube]
# v45: sonido de cristal rompiendose (capas) para todos los jugadores de la arena
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 4 0.7
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 4 1.1
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.amethyst_cluster.break master @s ~ ~ ~ 4 0.8
execute unless score $p1on dke.compat matches 1 run return 0
execute unless score $pmn dke.compat matches 2 run return 0
stopsound @a * dke:music.chaos_prison
scoreboard players reset @a dke.pmh
scoreboard players set $pmt dke.compat 0
scoreboard players set $pmn dke.compat 3
function dke:pz/start
