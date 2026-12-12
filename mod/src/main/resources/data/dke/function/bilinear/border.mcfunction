# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# dke:bilinear/border (as marcador) DPB 1.0: borde de los dos planos (X y Z) con un marco de luz del mod; se refresca cada 30 ticks
execute if score #m ender_bil matches 0 run dpbvfx frame ~-100 ~-15 ~ ~100 ~44 ~ 00e5ff 34
execute if score #m ender_bil matches 0 run dpbvfx frame ~ ~-15 ~-100 ~ ~44 ~100 00e5ff 34
