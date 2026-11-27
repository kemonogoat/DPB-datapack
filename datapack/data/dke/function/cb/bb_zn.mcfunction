# rebote en la cara zn
scoreboard players set $bpz dke.cb -7000
scoreboard players operation $bdz dke.cb *= $m1 dke.cb
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 0.6 0.6 0.15 12 force
