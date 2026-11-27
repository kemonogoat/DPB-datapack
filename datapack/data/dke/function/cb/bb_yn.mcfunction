# rebote en la cara yn
scoreboard players set $bpy dke.cb 6000
scoreboard players operation $bdy dke.cb *= $m1 dke.cb
execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] at @s run particle minecraft:end_rod ~ ~1 ~ 0.6 0.6 0.6 0.15 12 force
