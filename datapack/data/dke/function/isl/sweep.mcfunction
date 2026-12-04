# Ultimate v167: ISLA JARDIN: 3 filas por tick (2 en el reinicio); al pasar x=138 termina (isl/done) / ejecutor: servidor / forzar: function dke:isl/sweep_start
scoreboard players set #k dke.isl 3
execute if score $rs dke.isl matches 1 run scoreboard players set #k dke.isl 2
function dke:isl/sw_rows
