# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): vuela en linea recta segun su rotacion (1,4 b/tick) y explota al tocar un jugador, un bloque o a los 70 ticks. Ejecutor: bloque lanzado. Forzar: /function dke:force/meteor_burst
scoreboard players add @s dke.mb 1
# Ultimate v120: cola del meteorito. Forzar: /function dke:force/meteor_burst
dpbvfx shape soul 1 0 3FD0FF 0,0,0,0.3,0.3,0.3,0.02,4
dpbvfx shape portal 1 0 FF7A1A 0,0,0,0.3,0.3,0.3,0.02,4
dpbvfx puff glow ^ ^ ^-0.7 0.2 0.2 0.2 0 3 2.2 [0.902,0.431,0.0902]
dpbvfx puff flame ^ ^ ^-1.2 0.15 0.15 0.15 0.01 2 1 FF8A2A
dpbvfx puff smoke ^ ^ ^-1.8 0.2 0.2 0.2 0.01 1 1.2 2A2A2A
execute if entity @a[gamemode=!spectator,distance=..2.2,limit=1] run return run function dke:mb/boom
execute unless block ^ ^ ^1.4 #minecraft:air run return run function dke:mb/boom
execute if score @s dke.mb matches 70.. run return run function dke:mb/boom
tp @s ^ ^ ^1.4
