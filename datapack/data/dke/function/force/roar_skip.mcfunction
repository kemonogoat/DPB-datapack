# DPB mod 1.0: salta a THE FINAL ROAR: si el dragon aun no esta en Prime pasa antes por p2/skip_do; corta los ataques en curso y pasa de Prime a la fase 4 como al perder el totem (compat/phase_next) / ejecutor: jugador / forzar: /dpb skip roar o /function dke:force/roar_skip
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return run tellraw @s {"text":"[DKE] No hay dragon: espera a que aparezca.","color":"red"}
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=4..},limit=1] run return run tellraw @s {"text":"[DKE] Ya esta en The Final Roar.","color":"red"}
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=..2},limit=1] at @s run function dke:p2/skip_do
function dke:force/stop
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run scoreboard players set @s dke.phase 3
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:compat/phase_next
tellraw @s {"text":"[DKE] Saltado a The Final Roar.","color":"light_purple"}
