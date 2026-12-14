# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v106: anillo de aviso, fotograma 0/19: gira y se cierra hacia el centro (radio 3.20), dust $(rc) (storage dke:ebl fx). Ejecutor: marcador dke.ebl.c en el suelo. Forzar: /function dke:force/ender_blade
$dpbvfx shape glow 1.00 0 $(rc) 0.00,0.1,3.20 1.22,0.1,2.96 2.26,0.1,2.26 2.96,0.1,1.22 3.20,0.1,0.00 2.96,0.1,-1.22 2.26,0.1,-2.26 1.22,0.1,-2.96 0.00,0.1,-3.20 -1.22,0.1,-2.96 -2.26,0.1,-2.26 -2.96,0.1,-1.22 -3.20,0.1,-0.00 -2.96,0.1,1.22 -2.26,0.1,2.26 -1.22,0.1,2.96
dpbvfx shape spark 1 0 00E5FF 0,0.1,0,0.25,0,0.25,0.03,1
