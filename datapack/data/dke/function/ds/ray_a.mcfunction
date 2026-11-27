scoreboard players add $n dke.ds 1
particle dust{color:[1.000,1.000,1.000],scale:1.2} ~ ~0.3 ~ 0.05 0.05 0.05 0 1 force @a[distance=..200]
execute as @e[type=minecraft:marker,tag=dke.ds.gp,distance=..1.6] if score @s dke.ds = $dst dke.ds run return 1
execute unless score $n dke.ds matches 60.. positioned ^ ^ ^2 run function dke:ds/ray_a
