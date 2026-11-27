# Ultimate v133: vuelo del taladro (ya inclinado) hacia el punto de lanzamiento (1,8 por tick, maximo 60 ticks). Ejecutor: global. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.sd.a,limit=1] feet run tp @s ^ ^ ^1.8
execute if score $t dke.sd matches 60.. run return run function dke:sd/to_fall
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] if entity @e[type=minecraft:marker,tag=dke.sd.a,distance=..1.9] run function dke:sd/to_fall
