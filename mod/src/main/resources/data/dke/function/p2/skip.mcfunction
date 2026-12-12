# /function dke:p2/skip : salta directamente a la fase 2 (Ender Dragon Prime), sin fase 1, sin sus intros (caida del dragon, musica), sin huevo ni dialogo
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/skip_do
