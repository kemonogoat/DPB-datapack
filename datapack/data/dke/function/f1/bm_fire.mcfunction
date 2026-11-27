# v37: fuego en cada bloque por el que pasa un beacon de la rafaga (avanza 0,45/tick, sin huecos). Solo sobre suelo (no en el vacio).
# 1) fuego morado del mod Illager Invasion (si el mod no esta, la funcion bm_fire_mod no carga y el tag #dke:bm_fire_mod queda vacio)
# 2) respaldo: fire con keep (si ya hay fuego morado, el bloque esta ocupado y no hace nada)
execute positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:f1/bm_fire_at
