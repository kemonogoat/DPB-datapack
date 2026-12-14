# DPB mod 1.0.69: parte de METEOR BURST (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF7A1A, blanco -> 00E5FF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v90: ahora son item_display (magical fire charge de Illager Invasion). Ejecutor: igual que abajo. Forzar: /function dke:force/meteor_burst
# Ultimate v89 METEOR BURST (Prime, antes a23 de Chaos Prison): el bloque gira alrededor del dragon (radio 10); su Rotation[0] es su angulo. Ejecutor: bloque dke.mbfrag sin lanzar. Forzar: /function dke:force/meteor_burst
execute at @e[type=minecraft:ender_dragon,tag=dke.mb.mark,limit=1] rotated as @s rotated ~6 0 positioned ^ ^ ^10 run tp @s ~ ~ ~ ~ ~
# Ultimate v120: estela de la orbita. Forzar: /function dke:force/meteor_burst
dpbvfx shape portal 1 0 FF7A1A 0,0,0,0.5,0.5,0.5,0,3
dpbvfx shape glow 1.6 0 [0.902,0.431,0.0902] 0,0,0,0.15,0.15,0.15,0,2
dpbvfx shape soul 1 0 3FD0FF 0,0,0,0.1,0.1,0.1,0.01,1
