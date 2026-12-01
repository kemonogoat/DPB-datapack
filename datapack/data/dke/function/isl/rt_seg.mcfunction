# Ultimate v169: ISLA JARDIN: un tronco de la raiz y sigue: 1 de cada 3 veces se tuerce a un lado, si no baja / ejecutor: servidor / forzar: function dke:isl/roots
execute unless block ~ ~ ~ minecraft:air run return 0
execute if score #w dke.isl matches 0 run setblock ~ ~ ~ minecraft:oak_log
execute if score #w dke.isl matches 1 run setblock ~ ~ ~ minecraft:dark_oak_log
scoreboard players remove #l dke.isl 1
execute if score #l dke.isl matches ..0 run return run function dke:isl/rt_tip
execute store result score #d dke.isl run random value 0..11
execute if score #d dke.isl matches 0 positioned ~1 ~ ~ run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 1 positioned ~-1 ~ ~ run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 2 positioned ~ ~ ~1 run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 3 positioned ~ ~ ~-1 run return run function dke:isl/rt_seg
execute positioned ~ ~-1 ~ run function dke:isl/rt_seg
