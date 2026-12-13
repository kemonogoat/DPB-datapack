# B: se lanza contra el punto objetivo a 2.3 bloques/tick (dive diagonal)
execute unless entity @e[type=minecraft:marker,tag=dke.mvg,limit=1] run return run scoreboard players set $mvs dke.mv 4
tp @e[type=minecraft:marker,tag=dke.mvp] ~ ~ ~
execute facing entity @e[type=minecraft:marker,tag=dke.mvg,limit=1] feet run tp @s ^ ^ ^2.3
particle minecraft:cloud ~ ~ ~ 3 1 3 0.05 10 force @a[distance=..140]
particle minecraft:dust{color:[0.6,0.2,1.0],scale:3} ~ ~ ~ 3 1.5 3 0 12 force @a[distance=..140]
execute if entity @e[type=minecraft:marker,tag=dke.mvg,distance=..8,limit=1] run function dke:mv/hit
execute if entity @e[type=minecraft:marker,tag=dke.mvg,distance=..4,limit=1] run scoreboard players set $mvs dke.mv 3
execute if entity @e[type=minecraft:marker,tag=dke.mvg,distance=..4,limit=1] run scoreboard players set $mvt dke.mv 0
execute if score $mvt dke.mv matches 40.. run scoreboard players set $mvs dke.mv 3
execute if score $mvt dke.mv matches 40.. run scoreboard players set $mvt dke.mv 0
