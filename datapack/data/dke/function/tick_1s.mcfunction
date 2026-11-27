execute if score $dke.regen_cd dke.compat matches 1.. run scoreboard players remove $dke.regen_cd dke.compat 1
execute in minecraft:the_end positioned 6.5 0 0 if loaded ~ ~ ~ positioned over motion_blocking if score $$dke.global dke.alive matches 1 unless entity @e[type=minecraft:ender_dragon,tag=dke.started] run function dke:ender_dragon_death
execute as @a at @s run function dke:tick_1s_player
execute as @e[type=#dke:entities_1s,tag=dke.ticking] at @s run function dke:tick_1s_entities
schedule function dke:tick_1s 1s replace