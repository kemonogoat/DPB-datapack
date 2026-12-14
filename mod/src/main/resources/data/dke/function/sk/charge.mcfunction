# DPB mod 1.0.69: parte de SHOCKTRAIN (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v120: carga en el origen del rayo los ultimos 14 ticks antes de disparar. Ejecutor: marcador dke.sk.o. Forzar: /function dke:force/shocktrain
function dke:vfx/conv {c:"[0.18,1.0,0.608]"}
dpbvfx shape spark 1 0 A0E8FF 0,0,0,0.8,0.8,0.8,0.2,4
execute if score $skr dke.sk matches 1 if score $skc dke.sk matches 30 run playsound minecraft:block.beacon.activate hostile @a[distance=..96] ~ ~ ~ 2 1.6
