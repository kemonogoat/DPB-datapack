# DPB mod 1.0.33: colores complementarios (morado -> 2EFF9B, blanco -> FF2E92; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v121: brillo en un cruce de la rejilla: end_rod, dust y chispa. Ejecutor: suelo del cruce. Se llama desde grd/*_cross.
particle minecraft:end_rod ~ ~0.5 ~ 0.2 0.6 0.2 0.02 3 force @a[distance=..160]
particle minecraft:dust{color:[0.18,1.0,0.608],scale:2.5} ~ ~0.4 ~ 0.3 0.3 0.3 0 3 force @a[distance=..160]
particle minecraft:electric_spark ~ ~0.5 ~ 0.3 0.3 0.3 0.1 3 force @a[distance=..160]
