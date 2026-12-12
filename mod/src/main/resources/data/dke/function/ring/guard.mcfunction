# macro: Ri, Ro. Mobs de la raid que han estado dentro del anillo (etiqueta dke.rin) y salen de el vuelven hacia el centro
$execute in minecraft:the_end as @e[type=!minecraft:player,tag=dke.raider,predicate=!dke:raid_riding] at @s positioned 0.0 ~ 0.0 if entity @s[distance=..$(Ri)] run tag @s add dke.rin
$execute in minecraft:the_end as @e[type=!minecraft:player,tag=dke.raider,tag=dke.rin,predicate=!dke:raid_riding] at @s positioned 0.0 ~ 0.0 if entity @s[distance=$(Ro)..] run function dke:ring/push
