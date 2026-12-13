scoreboard players set $p2 dke.f1 0
execute if score $big dke.f1 matches 1 run return 0
# DPB mod 1.0.35: se regeneran las torres preseleccionadas (dke.f1next, las que llevan la capa de TowerFx) / ejecutor: dragon / forzar: romper un cristal y esperar 20 s en Chaos Prison
function dke:f1/next_pick
execute as @e[type=minecraft:marker,tag=dke.f1next] at @s unless entity @e[type=minecraft:end_crystal,distance=..1.5,limit=1] run function dke:f1/regen_one
tag @e[type=minecraft:marker,tag=dke.f1next] remove dke.f1next
