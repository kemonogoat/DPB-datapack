# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v145: un tramo del hacha lanzada: avanza 2 bloques, estela y comprueba dragon (9 bloques, ebl/x_hit) o bloque solido (ebl/x_break). Devuelve 1 si el hacha termina. Ejecutor: hacha dke.ebx.th. Forzar: /function dke:ebl/q_t_ok
execute at @s run tp @s ^ ^ ^2
execute at @s run dpbvfx shape glow 1.8 0 [0.0,0.898,1.0] 0,0,0,0.3,0.3,0.3,0,4
execute at @s run dpbvfx shape spark 1 0 FFA96A 0,0,0,0.1,0.1,0.1,0.01,1
execute at @s if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,distance=..9,limit=1] run return run function dke:ebl/x_hit
execute at @s unless block ~ ~ ~ #minecraft:replaceable run return run function dke:ebl/x_break
return 0
