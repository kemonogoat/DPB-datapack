# v315: f1/off solo cuando f1 estaba activo ($dke.f1 o $init); antes corria cada tick en fase 3 y habria borrado los marcadores de los ataques de torre de Ender Dragon Prime
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=0..1},limit=1] if score $dke.f1 dke.compat matches 1 run return run function dke:f1/off
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=0..1},limit=1] if score $init dke.f1 matches 1 run return run function dke:f1/off
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=0..1},limit=1] run return 0
scoreboard players set $dke.f1 dke.compat 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!trueEnding_mirrordragon,scores={dke.phase=0..1},limit=1] at @s run function dke:f1/run
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,trueEnding_bosstime=..2189}] run function dke:f1/mute
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,trueEnding_bosstime=2601..}] run function dke:f1/mute
# v207: durante el laser TE de Chaos Prison (bosstime 2190..2600) el dragon NO esta silenciado
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,trueEnding_bosstime=2190..2600}] run data modify entity @s Silent set value 0b
