particle effect ~ ~-2 ~ 2 2 2 1 6 force @a[distance=..32]
execute positioned ~ ~-2 ~ run effect give @a[distance=..5] levitation 9 1
execute positioned ~ ~-2 ~ run effect give @a[distance=..5] slow_falling 16 0
execute unless entity @e[distance=..256,type=ender_dragon,limit=1] run kill @s