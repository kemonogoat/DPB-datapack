# Ultimate v132: un paso de caida; si la punta toca bloque, impacto. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] unless block ~ ~-6.6 ~ #minecraft:air run return run function dke:sd/impact
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s run tp @s ~ ~-0.5 ~
