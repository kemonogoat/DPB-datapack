# Ultimate v122: caida de la lanza: rastro de luz y chispas doradas al clavarse. Ejecutor: marcador de la lanza (antes de bajar). Forzar: /function dke:force/golden_spear
scoreboard players set $gc dke.gsp 0
function dke:gsp/col
execute positioned over motion_blocking run function dke:vfx/burst {r:2,c:"[1.0,0.82,0.2]"}
execute positioned over motion_blocking run particle minecraft:wax_on ~ ~0.5 ~ 0.8 0.4 0.8 1 20 force @a[distance=..160]
execute positioned over motion_blocking run particle minecraft:firework ~ ~0.5 ~ 0 0 0 0.25 12 force @a[distance=..160]
