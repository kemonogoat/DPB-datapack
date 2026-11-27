scoreboard players operation $m2 dke.f1 = $tt dke.f1
scoreboard players operation $m2 dke.f1 %= $2 dke.f1
execute if score $m2 dke.f1 matches 0 as @e[type=minecraft:marker,tag=dke.f1mark] positioned ~ ~0.5 ~ facing entity @s feet run function dke:f1/line_go
