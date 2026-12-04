# Ultimate v169: ISLA JARDIN: 1 si caben los 4 bloques del banco a lo largo de z (pasto debajo, aire o plantas encima) / ejecutor: en el suelo / forzar: execute if function dke:isl/bn_okz
execute unless block ~ ~-1 ~-1 minecraft:grass_block run return 0
execute unless block ~ ~-1 ~ minecraft:grass_block run return 0
execute unless block ~ ~-1 ~1 minecraft:grass_block run return 0
execute unless block ~ ~-1 ~2 minecraft:grass_block run return 0
execute unless block ~ ~ ~-1 #dke:isl_open run return 0
execute unless block ~ ~ ~ #dke:isl_open run return 0
execute unless block ~ ~ ~1 #dke:isl_open run return 0
execute unless block ~ ~ ~2 #dke:isl_open run return 0
return 1
