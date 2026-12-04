# /function dke:force/monologue : salta directo al monologo (secuencia del huevo/dialogo, despues Prime). Limpia raid, prision, barras y musica de antes.
# Ultimate v171: quita tambien el ojo del inicio (tag dke.gsh)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return run tellraw @s {"text":"[DKE] No hay dragon: espera a que aparezca.","color":"red"}
function dke:force/raid_skip
function dke:raid/stop
kill @e[tag=dke.gsh]
scoreboard players set $p1w dke.compat 0
scoreboard players set $p1s dke.compat 0
function dke:compat/phase_clean
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run tag @s remove dke.p1pre
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run scoreboard players set @s dke.phase 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run scoreboard players set @s dke.seq 0
execute in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:compat/seq_start
tellraw @s {"text":"[DKE] Saltado al monologo.","color":"light_purple"}
