# tridente volando (2 b/tick en 8 sub-pasos de 0,25). Ejecutor: el tridente. Cae al chocar con un bloque.
scoreboard players add @s dke.evf 1
scoreboard players set $k dke.ev 0
function dke:ev/fly_step
execute unless entity @s[tag=dke.ev.f] run return 0
execute if score @s dke.evf matches 150.. run return run function dke:ev/land
execute if entity @s[y=-64,dy=100] run return run function dke:ev/land
