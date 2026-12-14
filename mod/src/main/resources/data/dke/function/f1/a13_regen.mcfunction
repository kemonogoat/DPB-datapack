# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
tag @e[type=minecraft:marker,tag=dke.f1miss] remove dke.f1miss
execute as @e[type=minecraft:marker,tag=dke.f1pos] at @s unless entity @e[type=minecraft:end_crystal,distance=..1.5,limit=1] run tag @s add dke.f1miss
execute as @e[type=minecraft:marker,tag=dke.f1miss,sort=random,limit=1] at @s run function dke:f1/a13_regen_one
tag @e[type=minecraft:marker,tag=dke.f1miss] remove dke.f1miss
