execute if entity @s[tag=dke.cleanup_crew] if loaded ~ ~ ~ if score @s dke.cooldown matches 1.. run function dke:tick_entities/clean_island
execute if entity @s[type=minecraft:end_crystal,tag=dke.end_crystal,predicate=dke:dragon_lair] run function dke:crystals/end_crystal_tick
execute if entity @s[type=minecraft:item_display,tag=dke.hat,predicate=dke:dragon_lair] unless predicate dke:has_vehicle run kill @s
execute if entity @s[type=minecraft:ender_dragon,predicate=dke:dragon_lair,tag=dke.started,tag=!trueEnding_mirrordragon] run function dke:dragons/dragon_tick
execute if entity @s[tag=dke.evoker_fang.origin] run function dke:tick_entities/evoker_fang_origin
execute if entity @s[tag=dke.end_rod.origin] run function dke:tick_entities/end_rod_origin
execute if entity @s[tag=dke.end_rod] run function dke:tick_entities/end_rod_movement
execute if entity @s[tag=dke.projectile] run function dke:tick_entities/projectile_behavior
execute if entity @s[tag=dke.landmine] run function dke:tick_entities/landmine
execute if entity @s[tag=dke.shockwave.active] if score @s dke.cooldown matches 1.. run function dke:tick_entities/shockwave_active
execute if entity @s[tag=dke.hazard] run function dke:tick_entities/hazards
execute if entity @s[tag=dke.hz_arm] run function dke:tick_entities/hazards/arm
execute if entity @s[tag=dke.exhalation_arrow] run function dke:items/exhalation_arrows
execute if entity @s[tag=dke.scan] run function dke:tick_entities/scan_removal
execute if entity @s[tag=dke.anchor_marker] if predicate dke:in_end run function dke:items/anchor_summon
execute if entity @s[tag=dke.anchor_marker] unless predicate dke:in_end run function dke:items/anchor_fail
execute if entity @s[tag=dke.anchor] run function dke:items/anchor_behavior
execute if entity @s[tag=dke.cloud,tag=!dke.cloud_copy] run function dke:tick_entities/breath_cloud_behavior
execute if entity @s[tag=dke.cloud_copy] in the_end if blocks ~-1 ~-1 ~-1 ~1 ~-1 ~1 -1 3 -1 all run tp @s ~ ~-1 ~