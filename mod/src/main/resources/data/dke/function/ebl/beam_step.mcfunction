# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# ejecutor/posicion: punto del rayo, orientado hacia la espada. Avanza 1 bloque hasta llegar a ~1 de ella (maximo 100 pasos).
dpbvfx shape glow 2.5 0 [1.0,0.663,0.416] 0,0,0,0.15,0.15,0.15,0,2
dpbvfx shape star 1 0 FFA96A 0,0,0
scoreboard players remove $bl dke.ebl 1
execute if score $bl dke.ebl matches 1.. unless entity @e[type=minecraft:marker,tag=dke.ebl.c,distance=..1.2,limit=1] positioned ^ ^ ^1 run function dke:ebl/beam_step
