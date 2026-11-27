execute if entity @s[tag=dke.f1twb] run return run function dke:f1/walls_off_big
function dke:f1/walls_off_b
fill ~-2 ~ ~-2 ~2 ~3 ~-2 minecraft:air replace minecraft:obsidian
fill ~-2 ~ ~2 ~2 ~3 ~2 minecraft:air replace minecraft:obsidian
fill ~2 ~ ~-1 ~2 ~3 ~1 minecraft:air replace minecraft:obsidian
fill ~-2 ~ ~-1 ~-2 ~3 ~1 minecraft:air replace minecraft:obsidian
playsound minecraft:block.stone.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
kill @s
