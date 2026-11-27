particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
scoreboard players add $l dke.f1 1
execute if score $l dke.f1 matches ..9 positioned ^ ^ ^1.5 run function dke:compat/egg_ray
