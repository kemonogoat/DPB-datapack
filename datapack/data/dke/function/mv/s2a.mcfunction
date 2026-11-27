# A: picada con dash, 18 ticks (~38 bloques abajo); dano de contacto en los ultimos ticks
tp @e[type=minecraft:marker,tag=dke.mvp] ~ ~ ~
tp @s ^ ^-2.1 ^0.9
particle minecraft:cloud ~ ~ ~ 3 1 3 0.05 10 force @a[distance=..140]
execute if score $mvt dke.mv matches 10.. run function dke:mv/hit
execute if score $mvt dke.mv matches 18 run scoreboard players set $mvs dke.mv 4
execute if score $mvt dke.mv matches 18 run scoreboard players set $mvt dke.mv 0
