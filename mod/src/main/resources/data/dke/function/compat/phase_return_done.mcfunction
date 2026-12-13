execute as @e[type=minecraft:marker,tag=dke.retm,limit=1] at @s run tp @e[type=minecraft:ender_dragon,tag=dke.ret,limit=1] ~ ~ ~
kill @e[type=minecraft:marker,tag=dke.retm]
tag @s remove dke.ret
execute at @s run function dke:compat/seq_start
