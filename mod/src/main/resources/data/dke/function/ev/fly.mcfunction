# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# tridente volando (2 b/tick en 8 sub-pasos de 0,25). Ejecutor: el tridente. Cae al chocar con un bloque.
scoreboard players add @s dke.evf 1
scoreboard players set $k dke.ev 0
function dke:ev/fly_step
# Ultimate v116: estela. Forzar: /function dke:force/evolved_vortex
execute at @s run function dke:ev/fly_fx with storage dke:ev fx
execute unless entity @s[tag=dke.ev.f] run return 0
execute if score @s dke.evf matches 150.. run return run function dke:ev/land
execute if entity @s[y=-64,dy=100] run return run function dke:ev/land
