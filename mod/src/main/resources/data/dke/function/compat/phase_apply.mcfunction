execute if score @s dke.phase matches 1 unless score @s dke.lph = @s dke.phase run function dke:compat/phase_clean_soft
execute if score @s dke.phase matches 1 unless score @s dke.lph = @s dke.phase run kill @e[type=minecraft:item_display,tag=dke.sp.bm]
execute if score @s dke.phase matches 3..4 unless score @s dke.lph = @s dke.phase run function dke:compat/phase_clean
scoreboard players operation @s dke.lph = @s dke.phase
# Aplica la fase actual (dke.phase) al dragon: vida, nombre, barra de color.
# 3 fases (v28): Chaos Prison 1024 (id 1; v44, antes 500) | Ender Dragon Prime 1024 (id 3) | The Final Roar 1 HP (id 4). El id 2 ya no se usa.
# v177: fase 1 = "¿?" (id interno 0): dragon oculto, solo 4 cristales
execute if score @s dke.phase matches 0 run attribute @s minecraft:generic.max_health base set 1024
execute if score @s dke.phase matches 0 run data modify entity @s Health set value 1024.0f
execute if score @s dke.phase matches 0 run scoreboard players set dragonhealth trueEnding_settings 1024
# Ultimate v174: en Set of Fools la barra cuenta las torres activas (cristales dke.p1c, maximo 4; compat/phase_bar) / ejecutor: dragon / forzar: automatico
execute if score @s dke.phase matches 0 run bossbar set dke:phase max 4
execute if score @s dke.phase matches 0 run bossbar set dke:phase color white
execute if score @s dke.phase matches 0 run bossbar set dke:phase style progress
execute if score @s dke.phase matches 1 run attribute @s minecraft:generic.max_health base set 1024
execute if score @s dke.phase matches 1 run data modify entity @s Health set value 1024.0f
execute if score @s dke.phase matches 1 run scoreboard players set dragonhealth trueEnding_settings 1024
execute if score @s dke.phase matches 1 run bossbar set dke:phase max 1024
execute if score @s dke.phase matches 1 run bossbar set dke:phase color blue
execute if score @s dke.phase matches 1 run bossbar set dke:phase style notched_6


execute if score @s dke.phase matches 3 run function dke:p2/sq_reset
# v38: al empezar Ender Dragon Prime la primera lista termina con FURIOUS HYPERCHARGE
execute if score @s dke.phase matches 3 run scoreboard players set $hcpar dke.hc 0
execute if score @s dke.phase matches 3 run attribute @s minecraft:generic.max_health base set 1024
execute if score @s dke.phase matches 3 run data modify entity @s Health set value 1024.0f
execute if score @s dke.phase matches 3 run scoreboard players set dragonhealth trueEnding_settings 1024
execute if score @s dke.phase matches 3 run bossbar set dke:phase max 1024
execute if score @s dke.phase matches 3 run bossbar set dke:phase color purple
execute if score @s dke.phase matches 3 run bossbar set dke:phase style notched_12

execute if score @s dke.phase matches 4 run attribute @s minecraft:generic.max_health base set 1024
# v358: el dragon recupera TODA su vida en el Final Roar (antes 1 HP); sigue invulnerable los 100 s
execute if score @s dke.phase matches 4 run data modify entity @s Health set value 1024.0f
execute if score @s dke.phase matches 4 run scoreboard players set dragonhealth trueEnding_settings 1024
execute if score @s dke.phase matches 4 run bossbar set dke:phase max 1024
execute if score @s dke.phase matches 4 run bossbar set dke:phase color red
execute if score @s dke.phase matches 4 run bossbar set dke:phase style notched_20
function dke:compat/phase_name
