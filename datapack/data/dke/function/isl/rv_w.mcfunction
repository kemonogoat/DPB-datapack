# Ultimate v172: RIO: una columna de agua del rio: quita suelo y plantas por encima, pone agua al nivel del centro (con tierra debajo si falta y hay suelo cerca) / ejecutor: servidor, en el aire sobre el nivel del agua / forzar: function dke:isl/river_new
execute unless loaded ~ ~ ~ run return 0
execute unless block ~ ~-1 ~ #dke:isl_rvclr unless block ~ ~-1 ~ #dke:isl_rvair unless block ~ ~-1 ~ minecraft:water run return 0
execute if block ~ ~-2 ~ #dke:isl_rvair if block ~ ~-3 ~ #dke:isl_rvair run return 0
fill ~ ~ ~ ~ ~3 ~ minecraft:air replace #dke:isl_rvclr
execute if block ~ ~-2 ~ #dke:isl_rvair run setblock ~ ~-2 ~ minecraft:dirt
setblock ~ ~-1 ~ minecraft:water
