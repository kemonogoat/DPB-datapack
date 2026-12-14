# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v106: carga del hacha (121..159, cada 2 ticks): particulas que convergen hacia la cabeza del hacha y brillo que crece. Ejecutor: marcador C. Forzar: /function dke:force/ender_blade
dpbvfx shape portal 1 0 00E5FF 0,4.5,0,1.6,1.6,1.6,0.6,6
dpbvfx shape portal 1 0 00E5FF 0,4.5,0,0.4,0.4,0.4,0.02,2
execute if score $t dke.ebl matches 140.. run dpbvfx shape spark 1 0 FFA96A 0,4.5,0,0.5,0.5,0.5,0.02,2
execute if score $t dke.ebl matches 150.. run dpbvfx shape spark 1 0 A0E8FF 0,4.5,0,0.6,0.6,0.6,0.3,4
