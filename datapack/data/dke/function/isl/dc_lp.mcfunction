# Ultimate v169: ISLA JARDIN: poste de luz si hay sitio (aire hasta 5 bloques) / ejecutor: servidor, en el suelo / forzar: function dke:isl/lp_build
execute unless block ~ ~1 ~ minecraft:air run return 0
execute unless block ~ ~4 ~ minecraft:air run return 0
execute unless block ~1 ~3 ~ minecraft:air run return 0
execute unless block ~-1 ~3 ~ minecraft:air run return 0
summon minecraft:marker ~ ~ ~ {Tags:["dke.isl.dc","dke.isl.lp"]}
scoreboard players add #ok dke.isl 1
function dke:isl/lp_build
