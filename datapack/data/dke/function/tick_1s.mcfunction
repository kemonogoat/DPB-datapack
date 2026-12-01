# Ultimate v138: mientras el datapack este apagado (nadie ha entrado al End) solo se vuelve a agendar. Ejecutor: servidor. Forzar: /function dke:gate/on
execute unless score $on dke.gate matches 1 run return run schedule function dke:tick_1s 1s replace
# Ultimate v163: sin endermans naturales en la isla central mientras no hay dragon
function dke:isl/cull
execute if score $dke.regen_cd dke.compat matches 1.. run scoreboard players remove $dke.regen_cd dke.compat 1
execute in minecraft:the_end positioned 6.5 0 0 if loaded ~ ~ ~ positioned over motion_blocking if score $$dke.global dke.alive matches 1 unless entity @e[type=minecraft:ender_dragon,tag=dke.started,limit=1] run function dke:ender_dragon_death
execute as @a at @s run function dke:tick_1s_player
execute as @e[type=#dke:entities_1s,tag=dke.ticking] at @s run function dke:tick_1s_entities
schedule function dke:tick_1s 1s replace