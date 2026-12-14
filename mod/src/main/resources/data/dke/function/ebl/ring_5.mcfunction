# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v106: anillo de aviso, fotograma 5/19: gira y se cierra hacia el centro (radio 2.71), dust $(rc) (storage dke:ebl fx). Ejecutor: marcador dke.ebl.c en el suelo. Forzar: /function dke:force/ender_blade
$dpbvfx shape glow 1.11 0 $(rc) 1.91,0.1,1.91 2.50,0.1,1.04 2.71,0.1,0.00 2.50,0.1,-1.04 1.91,0.1,-1.91 1.04,0.1,-2.50 0.00,0.1,-2.71 -1.04,0.1,-2.50 -1.91,0.1,-1.91 -2.50,0.1,-1.04 -2.71,0.1,-0.00 -2.50,0.1,1.04 -1.91,0.1,1.91 -1.04,0.1,2.50 -0.00,0.1,2.71 1.04,0.1,2.50
dpbvfx shape spark 1 0 00E5FF 0,0.1,0,0.25,0,0.25,0.03,1
