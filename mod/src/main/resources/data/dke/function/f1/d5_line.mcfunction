scoreboard players operation $m2 dke.f1 = $t dke.f1
scoreboard players operation $m2 dke.f1 %= $4 dke.f1
execute if score $m2 dke.f1 matches 0 as @e[type=minecraft:marker,tag=dke.f1drm] positioned ~ ~2 ~ facing entity @s feet run function dke:f1/line_go
