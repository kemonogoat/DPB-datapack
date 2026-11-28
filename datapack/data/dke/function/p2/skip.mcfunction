# /function dke:p2/skip : salta directamente a la fase 2 (Ender Dragon Prime), sin fase 1, sin sus intros (caida del dragon, musica), sin huevo ni dialogo
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return run tellraw @s {"text":"[DKE] No hay dragon: espera a que aparezca (o terminen los cristales de la animacion) y repite el comando.","color":"red"}
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:p2/skip_do
tellraw @s {"text":"[DKE] Saltado a la fase 3 (Ender Dragon Prime). Todos los ataques activos (DKE, TRUE ENDING y propios).","color":"light_purple"}
