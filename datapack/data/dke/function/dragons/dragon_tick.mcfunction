execute if score @s dke.seq matches 1 run return 0
execute if entity @s[tag=dke.ret] run return 0
# v177: fase 1 "¿?": sin comportamientos ni ataques del dragon
execute if score @s dke.phase matches 0 run return 0
execute positioned ~ ~15 ~ run fill ~-6 ~-20 ~-6 ~6 ~-5 ~6 air replace minecraft:water[level=8]
execute store success score @s dke.success run fill ~-5 ~-5 ~-5 ~5 ~ ~5 air replace #dke:explosives
execute if score @s dke.success matches 1.. run function dke:dragons/bed_destroyed
scoreboard players operation $$dke.global dke.difficulty = @s dke.difficulty
execute store success score $$dke.global dke.has_end_crystals if entity @e[type=minecraft:end_crystal,tag=dke.entity,predicate=dke:dragon_lair]
execute store result score @s dke.health run data get entity @s Health
execute if score $$dke.global dke.has_end_crystals matches 1.. if predicate dke:chance/05 store result entity @s Health float 1.002 run scoreboard players operation @s dke.health += @s dke.difficulty
# v63: modo prueba de la fase 2 ($p2off=1): sin comportamientos/ataques propios del tipo de dragon
execute if score $p2off dke.compat matches 1 if score @s dke.phase matches 3 run return 0
execute unless score @s dke.phase matches 1 run function dke:dragons/shared_behavior
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.zombie] run function dke:dragons/zombie_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.moss] run function dke:dragons/moss_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.warped] run function dke:dragons/warped_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.sculk] run function dke:dragons/sculk_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.frost] run function dke:dragons/frost_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.tyrant] run function dke:dragons/tyrant_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.skeletal] run function dke:dragons/skeletal_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.nether] run function dke:dragons/nether_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.elder] run function dke:dragons/elder_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.wight] run function dke:dragons/wight_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.beacon] run function dke:dragons/beacon_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.desert] run function dke:dragons/desert_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.thunder] run function dke:dragons/thunder_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.artillery] run function dke:dragons/artillery_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.last] run function dke:dragons/last_dragon
execute unless score @s dke.phase matches 1 if entity @s[tag=dke.type.10k] run function dke:dragons/10k_dragon