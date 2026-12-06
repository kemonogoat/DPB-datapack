# rayo visual del laser (end_rod + polvo blanco) hasta el pecho del objetivo
scoreboard players add $bgn dke.cr 1
execute if entity @e[type=minecraft:marker,tag=dke.cr.t,distance=..0.7,limit=1] run return 0
execute if score $bgn dke.cr matches 140.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cr/bg_beam
