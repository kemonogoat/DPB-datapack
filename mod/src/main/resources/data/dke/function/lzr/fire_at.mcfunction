# 1) fuego morado del mod (si el mod no esta, el tag #dke:bm_fire_mod queda vacio; mismo mecanismo que los beacons)  2) respaldo: fuego normal (keep: si ya hay magic_fire el bloque esta ocupado y no hace nada)
function #dke:bm_fire_mod
setblock ~ ~ ~ minecraft:fire keep
