# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FFE14D, blanco -> 4D6BFF; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v122: explosion de transicion al terminar la carga: estallido morado, anillos y onda. Ejecutor: mutante. Forzar: /function dke:force/furious_hypercharge
function dke:vfx/burst {r:4,c:"[1.0,0.882,0.302]"}
execute positioned ~ ~1 ~ run function dke:vfx/ar_8 {c:"[0.545,0.624,1.0]",s:2.2}
execute positioned over motion_blocking run function dke:vfx/swave
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 3 0.6
