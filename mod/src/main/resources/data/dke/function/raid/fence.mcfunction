# v306: barrera invisible de la raid. Area cilindrica centrada en (0, 60, 0): radio 70 (horizontal) y altura de y=0 a y=120. Los mobs de la raid que la sobrepasan vuelven al centro de la isla (los que van montados no se tocan: se mueve su montura)
execute in minecraft:the_end as @e[type=!minecraft:player,tag=dke.raider,predicate=!dke:raid_riding] at @s positioned 0.0 ~ 0.0 if entity @s[distance=70..] run tag @s add dke.rout
execute in minecraft:the_end as @e[type=!minecraft:player,tag=dke.raider,predicate=!dke:raid_riding,y=-1000,dy=999.9] run tag @s add dke.rout
execute in minecraft:the_end as @e[type=!minecraft:player,tag=dke.raider,predicate=!dke:raid_riding,y=120,dy=1000] run tag @s add dke.rout
execute as @e[type=!minecraft:player,tag=dke.rout] run function dke:raid/fence_tp
function dke:raid/fence_p
