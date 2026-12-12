# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:trilinear/telegraph (as marcador) DPB 1.0: aviso en el suelo del cubo (1 s): cuadro que se llena hasta la erupcion y su contorno
execute unless score #t ender_tri matches 0 run return 0
dpbvfx zonerect ~ ~ ~ 40 40 ffe14d 20
dpbvfx frame ~-40 ~ ~-40 ~40 ~ ~40 ffe14d 20
