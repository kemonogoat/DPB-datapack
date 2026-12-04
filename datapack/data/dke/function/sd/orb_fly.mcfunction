# Ultimate v137: arreglado el selector de la linea 6 (no cargaba la funcion). Antes v136: la esfera vuela de la boca del dragon al punto del taladro (2 por tick, maximo 60 ticks) con estela. Al llegar empieza a formarse el taladro. Ejecutor: global. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.s,limit=1] at @s facing entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] feet run tp @s ^ ^ ^2
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run function dke:sd/orb
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] run particle minecraft:soul_fire_flame ~ ~ ~ 0.2 0.2 0.2 0.01 3 force @a[distance=..128]
execute if score $t dke.sd matches 60.. run return run function dke:sd/form_go
execute at @e[type=minecraft:marker,tag=dke.sd.s,limit=1] if entity @e[type=minecraft:marker,tag=dke.sd.c,distance=..2.1,limit=1] run function dke:sd/form_go
