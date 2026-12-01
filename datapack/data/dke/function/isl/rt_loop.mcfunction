# Ultimate v169: ISLA JARDIN: un intento de raiz / ejecutor: servidor / forzar: function dke:isl/roots
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 95..135
scoreboard players set #y dke.isl 0
function dke:isl/rt_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/rt_loop
