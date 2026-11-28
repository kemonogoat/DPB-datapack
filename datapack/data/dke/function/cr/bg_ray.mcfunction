# rayo de 0,5 bloques por paso hasta el marcador del pecho. Un bloque solido (no aire ni reemplazable) corta la linea: $bgv = 0
scoreboard players add $bgn dke.cr 1
execute if entity @e[type=minecraft:marker,tag=dke.cr.t,distance=..0.7,limit=1] run return 0
execute unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:replaceable run return run scoreboard players set $bgv dke.cr 0
particle minecraft:dust{color:[1.0,1.0,1.0],scale:0.8} ~ ~ ~ 0 0 0 0 1 force @a[distance=..96]
execute if score $bgn dke.cr matches 140.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cr/bg_ray
