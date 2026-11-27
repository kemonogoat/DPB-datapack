execute if score $sb dke.sfx matches 1.. run scoreboard players remove $sb dke.sfx 1
execute as @e[type=#dke:untagged_entities,predicate=dke:dragon_lair,tag=!dke.entity,tag=!trueEnding_mirrordragon,tag=!smithed.entity,tag=!smithed.strict] at @s run function dke:tag_entities
execute as @a at @s run function dke:tick_player
execute as @e[type=#dke:entities,tag=dke.ticking] at @s run function dke:tick_entities
function dke:compat/no_grief
execute as @e[type=minecraft:area_effect_cloud,tag=!dke.cc7,predicate=dke:dragon_lair] run function dke:compat/cloud_cap
