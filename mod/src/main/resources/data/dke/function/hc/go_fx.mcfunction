# Ultimate v122: explosion de transicion al terminar la carga: estallido morado, anillos y onda. Ejecutor: mutante. Forzar: /function dke:force/furious_hypercharge
function dke:vfx/burst {r:4,c:"[0.85,0.2,1.0]"}
execute positioned ~ ~1 ~ run function dke:vfx/ar_8 {c:"[1.0,1.0,1.0]",s:2.2}
execute positioned over motion_blocking run function dke:vfx/swave
playsound minecraft:entity.generic.explode hostile @a[distance=..96] ~ ~ ~ 3 0.6
