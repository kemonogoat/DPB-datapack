# DPB mod 1.0.69: parte de DODGE (Prime)
# DODGE pasivo (v195). Cada intervalo aleatorio de 6, 12 o 10 s (120/240/200 ticks, se vuelve a sortear tras cada dodge) el dragon real de Prime se mueve 200 % mas rapido durante 0,5 s (10 ticks) y suena dke:dodge. No se activa durante DEATHSTRIKE ni FISSION (queda quieto).
execute unless score $dgt dke.dg matches 0.. run scoreboard players set $dgt dke.dg 0
execute unless score $dgc dke.dg matches 0.. run scoreboard players set $dgc dke.dg 0
execute unless score $dgi dke.dg matches 1.. run scoreboard players set $dgi dke.dg 200
execute if score $p2dg dke.compat matches 0 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return 0
# bloqueos: deathstrike (kanji o ataque) y fission
scoreboard players set $dgb dke.dg 0
execute if score $act dke.ds matches 1 run scoreboard players set $dgb dke.dg 1
execute if score $dsp dke.sq matches 1.. run scoreboard players set $dgb dke.dg 1
execute if score $fa dke.fi matches 1.. run scoreboard players set $dgb dke.dg 1
execute if score $va dke.ev matches 1.. run scoreboard players set $dgb dke.dg 1
# Ultimate v110: sin dodge mientras el dragon va a posarse o esta posado (lo desviaba del centro)
function dke:p2/perch_chk
execute if score $prc dke.sq matches 1 run scoreboard players set $dgb dke.dg 1
# Ultimate v117: MODO TEST: sin dodge automatico. Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute if score $test dke.compat matches 1 run scoreboard players set $dgb dke.dg 1
execute if score $dgb dke.dg matches 1 run scoreboard players set $dgt dke.dg 0
execute if score $dgb dke.dg matches 0 run scoreboard players add $dgc dke.dg 1
execute if score $dgb dke.dg matches 0 if score $dgc dke.dg >= $dgi dke.dg as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run function dke:dg/go
execute if score $dgt dke.dg matches 1.. as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run function dke:dg/move
