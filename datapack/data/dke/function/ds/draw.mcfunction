execute as @e[type=minecraft:marker,tag=dke.ds.ca] at @s run particle dust{color:[1.000,1.000,1.000],scale:2} ~ ~15 ~ 0.2 15 0.2 0 3 force @a[distance=..250]
execute as @e[type=minecraft:marker,tag=dke.ds.cb] at @s run particle dust{color:[0.020,0.020,0.020],scale:2} ~ ~15 ~ 0.2 15 0.2 0 3 force @a[distance=..250]
execute as @e[type=minecraft:marker,tag=dke.ds.cx] at @s run particle dust{color:[1.000,1.000,1.000],scale:2} ~ ~15 ~ 0.2 15 0.2 0 3 force @a[distance=..250]
execute as @e[type=minecraft:marker,tag=dke.ds.sga] at @s run function dke:ds/line_a
execute as @e[type=minecraft:marker,tag=dke.ds.sgb] at @s run function dke:ds/line_b
