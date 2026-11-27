# Executor: jugador elegido. 3 zombies en circulo (120 grados entre si)
function dke:f1/circ_start
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/zombie_one
execute as @e[type=minecraft:marker,tag=dke.f1ang] run tp @s ~ ~ ~ ~120 ~
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/zombie_one
execute as @e[type=minecraft:marker,tag=dke.f1ang] run tp @s ~ ~ ~ ~120 ~
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/zombie_one
execute as @e[type=minecraft:marker,tag=dke.f1ang] run tp @s ~ ~ ~ ~120 ~
kill @e[type=minecraft:marker,tag=dke.f1ang]
