scoreboard players set $p2 dke.f1 0
execute if score $big dke.f1 matches 1 run return 0
tag @e[type=minecraft:marker,tag=dke.f1miss] remove dke.f1miss
execute as @e[type=minecraft:marker,tag=dke.f1pos] at @s unless entity @e[type=minecraft:end_crystal,distance=..1.5,limit=1] run tag @s add dke.f1miss
execute as @e[type=minecraft:marker,tag=dke.f1miss,sort=random,limit=2] at @s run function dke:f1/regen_one
tag @e[type=minecraft:marker,tag=dke.f1miss] remove dke.f1miss
