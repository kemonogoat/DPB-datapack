summon minecraft:marker ~ ~ ~ {Tags:["dke.f1rm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1rm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1rm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1rm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1rm"]}
spreadplayers ~ ~ 4 10 false @e[type=minecraft:marker,tag=dke.f1rm]
execute as @e[type=minecraft:marker,tag=dke.f1rm,distance=..2.5] run spreadplayers ~ ~ 4 10 false @s
execute as @e[type=minecraft:marker,tag=dke.f1rm,distance=..2.5] run spreadplayers ~ ~ 4 10 false @s
execute as @e[type=minecraft:marker,tag=dke.f1rm,distance=..2.5] run spreadplayers ~ ~ 4 10 false @s
kill @e[type=minecraft:marker,tag=dke.f1rm,distance=..1.5]
