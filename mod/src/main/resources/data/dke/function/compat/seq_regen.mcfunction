# Fase 2: todos los cristales se regeneran a la vez
execute as @e[type=minecraft:marker,tag=dke.crystal,predicate=dke:dragon_lair] at @s unless entity @e[type=minecraft:end_crystal,distance=..2,limit=1] run function dke:compat/seq_regen_one
playsound minecraft:block.end_portal.spawn hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 3 1.4
