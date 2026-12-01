# Ultimate v169: ISLA JARDIN: un intento de decoracion (d.k: lp poste / bn banco) hasta poner 12 (postes) o 10 (bancos: #ok empieza en 2) / ejecutor: servidor / forzar: function dke:isl/deco_new
execute store result storage dke:isl d.a int 1 run random value 0..359
execute store result storage dke:isl d.r int 1 run random value 14..56
function dke:isl/dc_at with storage dke:isl d
scoreboard players remove #i dke.isl 1
execute if score #ok dke.isl matches ..11 if score #i dke.isl matches 1.. run function dke:isl/dc_loop
