kill @e[type=minecraft:item_display,tag=dke.landmine,predicate=dke:dragon_lair]
execute unless score @s dke.phase matches 2.. run function dke:dragons/artillery_dragon/select_attack/place_landmines
tag @s add dke.attack.missiles
scoreboard players reset @s dke.time