execute if score $big dke.f1 matches 1 run return 0
summon minecraft:end_crystal ~ ~ ~ {ShowBottom:1b,Tags:[dke.end_crystal,dke.entity,dke.ticking,smithed.entity,smithed.strict]}
execute as @e[type=minecraft:end_crystal,tag=dke.end_crystal,sort=nearest,limit=1,distance=..2] run function dke:crystals/regenerate/set_type
execute as @a[predicate=dke:dragon_lair] at @s run function dke:crystals/regenerate/end_crystal_effects
particle minecraft:explosion ~ ~1.5 ~ 3 3 3 0 10 normal
