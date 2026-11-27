# v68: mientras suena el ciclo de Chimera Blaze (intro/tema/Prime alternado) lo controla cb/mus_tick
execute if score $st dke.cb matches 2..3 if score $cmm dke.cb matches 1..3 run return 0
execute unless score @s dke.mf matches 0.. run return run function dke:music/final_start
scoreboard players operation @s dke.mt = $now dke.compat
scoreboard players operation @s dke.mt -= @s dke.mf
execute if score @s dke.mt matches 4053.. run function dke:music/final_start
