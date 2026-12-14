# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0: el shulker de FURIOUS SHOT se rompe con una explosion del mod (sin particulas vanilla) / ejecutor: shulker / forzar: /function dke:force/furious_shot
function dke:dv/c {c:"burst ~ ~0.5 ~ ff2e4d 1.2"}
kill @e[type=minecraft:item_display,tag=dke.fs.h,distance=..4]
kill @s
