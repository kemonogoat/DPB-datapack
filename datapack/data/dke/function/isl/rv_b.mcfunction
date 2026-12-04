# Ultimate v172: RIO: orilla del rio: pasto al nivel del agua si falta suelo y, donde el rio baja un escalon (#hp > #h), un bloque mas para que el agua no se salga / ejecutor: servidor, en el aire sobre el nivel del agua / forzar: function dke:isl/river_new
execute unless loaded ~ ~ ~ run return 0
execute if block ~ ~-1 ~ #dke:isl_rvair unless block ~ ~-2 ~ #dke:isl_rvair run setblock ~ ~-1 ~ minecraft:grass_block
execute if score #hp dke.isl > #h dke.isl if block ~ ~ ~ #dke:isl_rvair unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ #dke:isl_rvair run setblock ~ ~ ~ minecraft:grass_block
