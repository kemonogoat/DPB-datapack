# v86: salta la Chaos Prison: el dragon se libera al instante (rompe el cubo, rugido, intro de la liberacion). Uso: /function dke:force/free_dragon
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1},limit=1] run return 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!dke.freed,scores={dke.phase=1},limit=1] at @s run function dke:compat/phase_free
scoreboard players set @e[type=minecraft:ender_dragon,tag=dke.freed,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.hp=513..}] dke.hp 512
