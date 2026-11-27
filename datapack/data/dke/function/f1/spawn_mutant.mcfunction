# Executor: jugador elegido. Mutante en el circulo
function dke:f1/circ_start
execute at @e[type=minecraft:marker,tag=dke.f1ang,limit=1] rotated as @e[type=minecraft:marker,tag=dke.f1ang,limit=1] positioned ^ ^ ^22 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ #minecraft:air run function dke:f1/mutant_one
kill @e[type=minecraft:marker,tag=dke.f1ang]
