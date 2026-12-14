# DPB mod 1.0.69: parte de EVOLVED VORTEX (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2EFFD9, blanco -> FF2E4D; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v116: destello al soltar los brazos. Ejecutor: marcador dke.ev.c. Forzar: /function dke:force/evolved_vortex
dpbvfx puff flash ~ ~1 ~ 0 0 0 0 1 1 FF778B
dpbvfx shape spark 1 0 FF778B 0,1,0,0,0,0,0.45,30
$dpbvfx shape glow 2.5 0 $(vc) 0,1,0,1.5,1,1.5,0,40
