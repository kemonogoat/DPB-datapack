# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# cada tick mientras $gta>=1 (desde p2/sched)
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.gm.mark,limit=1] run return run function dke:gm/end
execute if score $gta dke.gm matches 1 run scoreboard players set $gi dke.gm 1
execute if score $gta dke.gm matches 61 run scoreboard players set $gi dke.gm 2
execute if score $gta dke.gm matches 121 run scoreboard players set $gi dke.gm 3
execute if score $gta dke.gm matches 1 as @e[type=minecraft:ender_dragon,tag=dke.gm.mark,limit=1] at @s run function dke:gm/drop
execute if score $gta dke.gm matches 61 as @e[type=minecraft:ender_dragon,tag=dke.gm.mark,limit=1] at @s run function dke:gm/drop
execute if score $gta dke.gm matches 121 as @e[type=minecraft:ender_dragon,tag=dke.gm.mark,limit=1] at @s run function dke:gm/drop
scoreboard players add $gta dke.gm 1
execute if score $gta dke.gm matches 123.. run function dke:gm/end
