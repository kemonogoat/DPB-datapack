# Ultimate v170: ISLA JARDIN: un tramo de la raiz (2x2 mientras #k > 0, luego 1x1) y sigue: 1 de cada 4 veces se tuerce a un lado, si no baja / ejecutor: servidor / forzar: function dke:isl/roots
execute unless block ~ ~ ~ minecraft:air run return 0
execute if score #w dke.isl matches 0 run setblock ~ ~ ~ minecraft:oak_log
execute if score #w dke.isl matches 1 run setblock ~ ~ ~ minecraft:dark_oak_log
execute if score #k dke.isl matches 1.. if score #w dke.isl matches 0 run fill ~ ~ ~ ~1 ~ ~1 minecraft:oak_log replace minecraft:air
execute if score #k dke.isl matches 1.. if score #w dke.isl matches 1 run fill ~ ~ ~ ~1 ~ ~1 minecraft:dark_oak_log replace minecraft:air
scoreboard players remove #k dke.isl 1
scoreboard players remove #l dke.isl 1
execute if score #l dke.isl matches ..0 run return run function dke:isl/rt_tip
execute store result score #d dke.isl run random value 0..15
execute if score #d dke.isl matches 0 positioned ~1 ~ ~ run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 1 positioned ~-1 ~ ~ run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 2 positioned ~ ~ ~1 run return run function dke:isl/rt_seg
execute if score #d dke.isl matches 3 positioned ~ ~ ~-1 run return run function dke:isl/rt_seg
execute positioned ~ ~-1 ~ run function dke:isl/rt_seg
