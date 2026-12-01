# Ultimate v163: ISLA JARDIN: una fila (z -138..138) y avanza el marcador 1 en x / ejecutor: marcador dke.isl.sw / forzar: function dke:isl/sweep_start
execute store result score #x dke.isl run data get entity @s Pos[0]
execute if score #x dke.isl matches 139.. run return run function dke:isl/done
scoreboard players set #z dke.isl -138
execute at @s run function dke:isl/sw_z
tp @s ~1 ~ ~
scoreboard players remove #k dke.isl 1
execute if score #k dke.isl matches 1.. run function dke:isl/sw_rows
