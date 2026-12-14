# DPB mod 1.0.69: parte de BLAST y FURIOUS BLAST (Prime)
# v71: fuego morado (magic_fire de Illager Invasion; sin el mod, fuego normal) en 3x3 bloques sobre el suelo bajo la explosion. Ejecutor: zona. Se lanza 2 ticks despues de la explosion para que esta no lo borre.
execute positioned ~-1 ~ ~-1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~-1 ~ ~0 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~-1 ~ ~1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~0 ~ ~-1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~0 ~ ~0 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~0 ~ ~1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~1 ~ ~-1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~1 ~ ~0 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
execute positioned ~1 ~ ~1 positioned over motion_blocking unless block ~ ~-1 ~ minecraft:air run function dke:lzr/fire_at
