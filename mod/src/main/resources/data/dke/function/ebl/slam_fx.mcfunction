# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v106: impacto del hacha: onda de end_rod y humo que se aleja, trozos de end stone, chispas + sonido fx.ebl.slam (acompana al axe_impact original). Ejecutor: marcador C. Forzar: /function dke:force/ender_blade
dpbvfx shape spark 1 0 FFA96A 0,0.3,0,0.000,0,1.000,1.1,0 0,0.3,0,0.259,0,0.966,1.1,0 0,0.3,0,0.500,0,0.866,1.1,0 0,0.3,0,0.707,0,0.707,1.1,0 0,0.3,0,0.866,0,0.500,1.1,0 0,0.3,0,0.966,0,0.259,1.1,0 0,0.3,0,1.000,0,0.000,1.1,0 0,0.3,0,0.966,0,-0.259,1.1,0 0,0.3,0,0.866,0,-0.500,1.1,0 0,0.3,0,0.707,0,-0.707,1.1,0 0,0.3,0,0.500,0,-0.866,1.1,0 0,0.3,0,0.259,0,-0.966,1.1,0 0,0.3,0,0.000,0,-1.000,1.1,0 0,0.3,0,-0.259,0,-0.966,1.1,0 0,0.3,0,-0.500,0,-0.866,1.1,0 0,0.3,0,-0.707,0,-0.707,1.1,0 0,0.3,0,-0.866,0,-0.500,1.1,0 0,0.3,0,-0.966,0,-0.259,1.1,0 0,0.3,0,-1.000,0,-0.000,1.1,0 0,0.3,0,-0.966,0,0.259,1.1,0 0,0.3,0,-0.866,0,0.500,1.1,0 0,0.3,0,-0.707,0,0.707,1.1,0 0,0.3,0,-0.500,0,0.866,1.1,0 0,0.3,0,-0.259,0,0.966,1.1,0
dpbvfx shape smoke 2 0 505050 0,0.3,0,0.259,0.05,0.966,0.25,0 0,0.3,0,0.707,0.05,0.707,0.25,0 0,0.3,0,0.966,0.05,0.259,0.25,0 0,0.3,0,0.966,0.05,-0.259,0.25,0 0,0.3,0,0.707,0.05,-0.707,0.25,0 0,0.3,0,0.259,0.05,-0.966,0.25,0 0,0.3,0,-0.259,0.05,-0.966,0.25,0 0,0.3,0,-0.707,0.05,-0.707,0.25,0 0,0.3,0,-0.966,0.05,-0.259,0.25,0 0,0.3,0,-0.966,0.05,0.259,0.25,0 0,0.3,0,-0.707,0.05,0.707,0.25,0 0,0.3,0,-0.259,0.05,0.966,0.25,0
dpbvfx shape shard 1 0 FFA96A 0,0.5,0,2,0.3,2,1,60
dpbvfx puff boom ~ ~0.5 ~ 1.5 0.2 1.5 0 4 1 FFD0A0
dpbvfx shape spark 1 0 A0E8FF 0,0.5,0,1,0.5,1,0.8,25
playsound dke:fx.ebl.slam hostile @a[distance=..128] ~ ~ ~ 5 1
