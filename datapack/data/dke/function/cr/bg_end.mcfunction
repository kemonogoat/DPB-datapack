kill @e[type=minecraft:item_display,tag=dke.cr.h,distance=..4]
scoreboard players set @a dke.cgc 0
execute unless entity @s[tag=dke.st] run scoreboard players set $crcd dke.cr 40
kill @s
