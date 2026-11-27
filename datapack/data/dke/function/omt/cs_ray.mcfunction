# recta de 1 bloque por paso hasta el extremo con id $id (max 100). Blanco / azul
scoreboard players add $n dke.omt 1
execute if score $pr dke.omt matches 1 if entity @s[tag=dke.omt.cw] run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.2} ~ ~ ~ 0.05 0.05 0.05 0 2 force @a[distance=..96]
execute if score $pr dke.omt matches 1 if entity @s[tag=dke.omt.cbl] run particle minecraft:dust{color:[0.3,0.65,1.0],scale:1.2} ~ ~ ~ 0.05 0.05 0.05 0 2 force @a[distance=..96]
execute if score $lethal dke.omt matches 1 as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.omt matches 1.. run function dke:omt/zap
execute as @e[type=minecraft:marker,tag=dke.omt.cpt,distance=..0.9] if score @s dke.omc = $id dke.omt run return 0
execute unless score $n dke.omt matches 100.. positioned ^ ^ ^1 run function dke:omt/cs_ray
