# Ultimate v88 PRUEBA: para los modos all_a / all_t y corta los ataques en curso
scoreboard players set $cqa dke.f1 0
scoreboard players set $cqt dke.f1 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:f1/atk_end
function dke:f1/tower_end
tellraw @a {"text":"[Prueba] Detenido","color":"gold"}
