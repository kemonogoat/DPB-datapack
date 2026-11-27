# Ultimate v132: vuelo del taladro hacia el punto sobre el jugador (1,6 por tick, maximo 60 ticks), con estela. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.sd.a,limit=1] feet run tp @s ^ ^ ^1.6
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:soul_fire_flame ~ ~-3 ~ 1.5 2 1.5 0.02 6 force @a[distance=..128]
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run particle minecraft:dust{color:[0.35,0.05,0.55],scale:2.0} ~ ~-3 ~ 1.5 2 1.5 0 6 force @a[distance=..128]
execute if score $t dke.sd matches 60.. run return run function dke:sd/to_fall
execute at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] if entity @e[type=minecraft:marker,tag=dke.sd.a,distance=..1.7] run function dke:sd/to_fall
