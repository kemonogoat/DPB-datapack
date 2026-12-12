# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:bilinear/telegraph (as marcador) DPB 1.0: aviso en el suelo de por donde saldran los dos planos (1 s): franjas que se llenan hasta la erupcion
execute unless score #t ender_bil matches 0 run return 0
dpbvfx zonerect ~ ~ ~ 100 0.8 00e5ff 20
dpbvfx zonerect ~ ~ ~ 0.8 100 00e5ff 20
