execute if entity @s[type=minecraft:ender_dragon,tag=!dke.started,tag=!trueEnding_mirrordragon] run function dke:dragons/ender_dragon_start
execute if entity @s[type=minecraft:end_crystal,predicate=dke:dragon_lair,nbt={ShowBottom:1b}] run function dke:tick_1s_entities/direct_end_crystal
execute if entity @s[type=minecraft:marker,tag=dke.crystal] unless entity @e[type=minecraft:end_crystal,distance=..2,limit=1] run function dke:crystals/end_crystal_1s
execute if entity @s[type=minecraft:enderman] run function dke:tick_1s_entities/enderman_behavior
execute if entity @s[tag=dke.igloo] run function dke:tick_1s_entities/igloo_behavior