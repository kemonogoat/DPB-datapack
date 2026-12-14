# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# tridente volando (2 b/tick en 8 sub-pasos de 0,25, como OMNI-TRIDENT). Ejecutor: el tridente.
scoreboard players add @s dke.ttf 1
scoreboard players set $k dke.tt 0
function dke:tt/fly_step
# Ultimate v119: estela. Forzar: /function dke:force/towertrident
execute at @s run function dke:tt/fly_fx with storage dke:tt fx
execute unless entity @s[tag=dke.tt.f] run return 0
execute if score @s dke.ttf matches 100.. run return run function dke:tt/stick
execute if entity @s[y=-64,dy=100] run return run function dke:tt/stick
