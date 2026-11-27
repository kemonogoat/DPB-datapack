function dke:f1/walls_off_big_b
fill ~-3 ~ ~-3 ~3 ~3 ~-3 minecraft:air replace minecraft:obsidian
fill ~-3 ~ ~3 ~3 ~3 ~3 minecraft:air replace minecraft:obsidian
fill ~3 ~ ~-2 ~3 ~3 ~2 minecraft:air replace minecraft:obsidian
fill ~-3 ~ ~-2 ~-3 ~3 ~2 minecraft:air replace minecraft:obsidian
playsound minecraft:block.stone.break hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 0.6
kill @s
