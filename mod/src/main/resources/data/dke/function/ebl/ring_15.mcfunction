# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v106: anillo de aviso, fotograma 15/19: gira y se cierra hacia el centro (radio 1.14), dust $(rc) (storage dke:ebl fx). Ejecutor: marcador dke.ebl.c en el suelo. Forzar: /function dke:force/ender_blade
$dpbvfx shape glow 1.32 0 $(rc) 0.81,0.1,-0.81 0.44,0.1,-1.05 0.00,0.1,-1.14 -0.44,0.1,-1.05 -0.81,0.1,-0.81 -1.05,0.1,-0.44 -1.14,0.1,-0.00 -1.05,0.1,0.44 -0.81,0.1,0.81 -0.44,0.1,1.05 -0.00,0.1,1.14 0.44,0.1,1.05 0.81,0.1,0.81 1.05,0.1,0.44 1.14,0.1,0.00 1.05,0.1,-0.44
dpbvfx shape spark 1 0 00E5FF 0,0.1,0,0.25,0,0.25,0.03,3
