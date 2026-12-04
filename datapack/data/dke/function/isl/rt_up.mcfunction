# Ultimate v169: ISLA JARDIN: sube por el aire hasta el end stone de abajo de la isla (max. y 76) y empieza la raiz justo debajo / ejecutor: servidor / forzar: function dke:isl/roots
execute if block ~ ~ ~ minecraft:end_stone run return run function dke:isl/rt_go
execute unless block ~ ~ ~ minecraft:air run return 0
scoreboard players add #y dke.isl 1
execute if score #y dke.isl matches 76.. run return 0
execute positioned ~ ~1 ~ run function dke:isl/rt_up
