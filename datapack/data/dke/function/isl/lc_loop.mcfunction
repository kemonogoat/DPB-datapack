# Ultimate v163: ISLA JARDIN: pone un centro de luz al azar (radio 10..125) / ejecutor: servidor / forzar: function dke:isl/green
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 10..125
function dke:isl/lc_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/lc_loop
