# Ultimate v143: hacha lanzada: avanza 1,8 bloques por tick hacia donde miraba el jugador. Si pasa a 9 bloques del dragon: ebl/x_hit (40 HP). Choca con un bloque o tras 40 ticks: se rompe. Ejecutor: hacha dke.ebx.th, en su posicion. Forzar: /function dke:ebl/q_t_ok
tp @s ^ ^ ^1.8
execute at @s run particle minecraft:dust{color:[0.85,0.3,1.0],scale:1.8} ~ ~ ~ 0.3 0.3 0.3 0 6 force @a[distance=..128]
execute at @s run particle minecraft:end_rod ~ ~ ~ 0.2 0.2 0.2 0.02 2 force @a[distance=..128]
execute at @s if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..9,limit=1] run return run function dke:ebl/x_hit
execute at @s unless block ~ ~ ~ #minecraft:replaceable run return run function dke:ebl/x_break
execute if score @s dke.ebx matches 140.. run function dke:ebl/x_break
