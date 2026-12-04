# Ultimate v164: ISLA JARDIN: una fila (x = #x, z -138..138) y avanza #x / ejecutor: servidor / forzar: function dke:isl/sweep_start
execute if score #x dke.isl matches 139.. run return run function dke:isl/done
execute store result storage dke:isl s.x int 1 run scoreboard players get #x dke.isl
scoreboard players set #z dke.isl -138
function dke:isl/sw_row with storage dke:isl s
scoreboard players add #x dke.isl 1
scoreboard players remove #k dke.isl 1
execute if score #k dke.isl matches 1.. run function dke:isl/sw_rows
