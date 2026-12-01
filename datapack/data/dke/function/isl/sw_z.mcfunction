# Ultimate v163: ISLA JARDIN: recorre una fila columna a columna / ejecutor: marcador dke.isl.sw, en la columna / forzar: function dke:isl/sweep_start
function dke:isl/col
scoreboard players add #z dke.isl 1
execute if score #z dke.isl matches ..138 positioned ~ ~ ~1 run function dke:isl/sw_z
