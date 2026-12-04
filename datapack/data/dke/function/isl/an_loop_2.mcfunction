# Ultimate v166: ISLA JARDIN: pone el animal elegido y sigue con el siguiente / ejecutor: servidor / forzar: function dke:isl/animals
function dke:isl/an_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/an_loop
