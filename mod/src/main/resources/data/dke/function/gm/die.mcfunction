# DPB mod 1.0.69: parte de GHASTMINE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 3DFF6E, blanco -> FF3DCF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
particle minecraft:poof ~ ~1.5 ~ 1.5 1.5 1.5 0.1 40 force @a[distance=..128]
# Ultimate v119: estallido final del ghast. Forzar: /function dke:force/ghastmine
function dke:vfx/burst {r:3,c:"[0.239,1.0,0.431]"}
kill @s
