execute unless entity @n[type=minecraft:marker,tag=dke.cb.pb] run return run kill @s
execute facing entity @n[type=minecraft:marker,tag=dke.cb.pb] feet run tp @s ^ ^ ^0.9
execute at @n[type=minecraft:marker,tag=dke.cb.pb] if entity @s[distance=..1.5] run kill @s
