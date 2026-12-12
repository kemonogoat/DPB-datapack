# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v122: caida de la lanza: rastro de luz y chispas doradas al clavarse. Ejecutor: marcador de la lanza (antes de bajar). Forzar: /function dke:force/golden_spear
scoreboard players set $gc dke.gsp 0
function dke:gsp/col
execute positioned over motion_blocking run function dke:vfx/burst {r:2,c:"[1.0,0.82,0.2]"}
dpbvfx shape spark 1 1 FFC040 0,0.5,0,0.8,0.4,0.8,1,20
dpbvfx shape spark 1 1 FFFFFF 0,0.5,0,0,0,0,0.25,12
