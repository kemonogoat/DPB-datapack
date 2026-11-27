kill @e[type=minecraft:item_display,tag=dke.cr.nc,distance=..8]
particle minecraft:explosion ~ ~0.9 ~ 0.6 0.6 0.6 0 8 force
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 40
kill @s
