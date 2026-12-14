# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
# Fin de la hiper carga: sin obsidiana; descanso de 10 s (torres, dragon y pasivos quietos)
execute as @e[type=minecraft:marker,tag=dke.f1twb] at @s run function dke:f1/walls_off
kill @e[type=minecraft:marker,tag=dke.f1bpos]
kill @e[type=minecraft:marker,tag=dke.f1drm]
function dke:f1/a13_tower_off
scoreboard players set $h dke.f1 0
function dke:f1/atk_end
scoreboard players set $big dke.f1 1
scoreboard players set $hr dke.f1 200
scoreboard players set $c dke.f1 0
