# Ultimate v145: un tramo del hacha lanzada: avanza 2 bloques, estela y comprueba dragon (9 bloques, ebl/x_hit) o bloque solido (ebl/x_break). Devuelve 1 si el hacha termina. Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
execute at @s run tp @s ^ ^ ^2
execute at @s run particle minecraft:dust{color:[0.85,0.3,1.0],scale:1.8} ~ ~ ~ 0.3 0.3 0.3 0 4 force @a[distance=..128]
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.01 1 force @a[distance=..128]
execute at @s if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..9,limit=1] run return run function dke:ebl/x_hit
execute at @s unless block ~ ~ ~ #minecraft:replaceable run return run function dke:ebl/x_break
return 0
