# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# Ultimate v221: sin particulas (la linea la dibuja cr/bg_mark con el mod); ejecutor: breeze guardian / forzar: Crystal Raid o Chimera
# rayo de 0,5 bloques por paso hasta el marcador del pecho. Un bloque solido (no aire ni reemplazable) corta la linea: $bgv = 0
scoreboard players add $bgn dke.cr 1
execute if entity @e[type=minecraft:marker,tag=dke.cr.t,distance=..0.7,limit=1] run return 0
execute unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:replaceable run return run scoreboard players set $bgv dke.cr 0
execute if score $bgn dke.cr matches 140.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cr/bg_ray
