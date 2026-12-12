# /function dke:force/monologue : salta directo al monologo (secuencia del huevo/dialogo, despues Prime). Limpia raid, prision, barras y musica de antes.
# Ultimate v171: quita tambien el ojo del inicio (tag dke.gsh)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run return 0
# DPB mod 1.0.26: raid_clear (sin musica) en vez de raid_skip / ejecutor: jugador / forzar: /dpb skip monologue
function dke:force/raid_clear
function dke:raid/stop
kill @e[tag=dke.gsh]
scoreboard players set $p1w dke.compat 0
scoreboard players set $p1s dke.compat 0
function dke:compat/phase_clean
# DPB mod 1.0.26: isla yerma como tras la Chaos Prison / ejecutor: jugador / forzar: /dpb skip monologue
function dke:isl/to_barren
kill @e[type=minecraft:item_display,tag=dke.sp.bm]
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run function dke:force/mono_dragon
execute in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves positioned ~ ~12 ~ run tp @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] ~ ~ ~
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] at @s run function dke:compat/seq_start
