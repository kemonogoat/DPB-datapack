# DPB mod 1.0.69: parte de DIVE COMBO (Prime)
# Ultimate v108: DIVE COMBO mejorado, cada tick con $dvc dke.sq = 1 (desde p2/sched). Se apaga solo al terminar el combo. Ejecutor: global. Forzar: /function dke:force/dive_combo
execute unless score $tsd dke.sq matches 1.. unless score $sd dke.sq matches 1.. unless entity @e[type=minecraft:ender_dragon,tag=dke.sdv,limit=1] run return run scoreboard players set $dvc dke.sq 0
scoreboard players add $dvk dke.sq 1
scoreboard players set $2 dke.sq 2
scoreboard players operation $dvm dke.sq = $dvk dke.sq
scoreboard players operation $dvm dke.sq %= $2 dke.sq
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run function dke:dvx/dragon
execute as @e[type=minecraft:ender_dragon,tag=trueEnding_mirrordragon] at @s run function dke:dvx/decoy
