summon minecraft:marker ~ ~ ~ {Tags:["dke.f1drm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1drm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1drm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1drm"]}
summon minecraft:marker ~ ~ ~ {Tags:["dke.f1drm"]}
spreadplayers ~ ~ 3 9 false @e[type=minecraft:marker,tag=dke.f1drm]
execute as @e[type=minecraft:marker,tag=dke.f1drm,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
execute as @e[type=minecraft:marker,tag=dke.f1drm,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
execute as @e[type=minecraft:marker,tag=dke.f1drm,distance=..2.5] run spreadplayers ~ ~ 3 9 false @s
kill @e[type=minecraft:marker,tag=dke.f1drm,distance=..1.5]
