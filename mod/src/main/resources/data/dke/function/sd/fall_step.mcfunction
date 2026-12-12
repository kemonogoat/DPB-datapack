# Ultimate v133: un paso de caida en diagonal (0,5 a lo largo del eje); si la punta toca bloque, impacto. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] positioned ^ ^ ^12.9 unless block ~ ~ ~ #minecraft:air run return run function dke:sd/impact
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s run tp @s ^ ^ ^0.5
