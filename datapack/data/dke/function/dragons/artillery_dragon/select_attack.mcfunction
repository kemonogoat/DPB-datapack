scoreboard players reset @s dke.time
execute unless score @s dke.phase matches 2.. unless entity @e[type=minecraft:item_display,tag=dke.landmine,predicate=dke:dragon_lair,limit=1] run function dke:dragons/artillery_dragon/select_attack/place_landmines
execute if entity @e[type=minecraft:item_display,tag=dke.landmine,predicate=dke:dragon_lair,limit=1] run tag @s add dke.attack.missiles