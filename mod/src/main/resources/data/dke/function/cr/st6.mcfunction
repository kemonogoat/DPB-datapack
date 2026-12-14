kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 40
kill @s
