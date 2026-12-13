# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v190: estela de la estrella y el eco mientras caen (ticks 1-40) y en el choque final (231-233) / ejecutor: servidor (s3) / forzar: automatico
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run dpbvfx shape soul 0.8 0 2EE6FF 0,0,0,0.2,0.2,0.2,0.01,2
execute as @e[type=minecraft:item_display,tag=dke.p1sh] at @s run dpbvfx shape glow 1.5 0 [0.25,0.6,1.0] 0,0,0,0.15,0.15,0.15,0,2
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.2,0.2,0.2,0.01,2
execute as @e[type=minecraft:item_display,tag=dke.p1ns] at @s run dpbvfx shape glow 1.5 0 [1.0,1.0,1.0] 0,0,0,0.15,0.15,0.15,0,2
