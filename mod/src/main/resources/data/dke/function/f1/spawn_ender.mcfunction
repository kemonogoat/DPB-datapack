# Executor: jugador elegido. 2 endermen en circulo (opuestos), enfadados con el
function dke:f1/circ_start
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/ender_one
execute as @e[type=minecraft:marker,tag=dke.f1ang] run tp @s ~ ~ ~ ~180 ~
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/ender_one
execute as @e[type=minecraft:marker,tag=dke.f1ang] run tp @s ~ ~ ~ ~180 ~
kill @e[type=minecraft:marker,tag=dke.f1ang]
