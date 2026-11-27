execute facing entity @n[type=minecraft:item_display,tag=dke.cb.rod,scores={dke.cbi=3}] feet run tp @s ^ ^ ^0.9
execute at @n[type=minecraft:item_display,tag=dke.cb.rod,scores={dke.cbi=3}] if entity @s[distance=..1.5] run function dke:cb/bn_arr
