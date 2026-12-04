# Ultimate v176: ISLA JARDIN: un intento de cerezo al azar / ejecutor: servidor / forzar: function dke:isl/cherry
execute store result storage dke:isl t.a int 1 run random value 0..359
execute store result storage dke:isl t.r int 1 run random value 78..122
data modify storage dke:isl t.f set value "minecraft:cherry"
function dke:isl/tr_at with storage dke:isl t
scoreboard players remove #i dke.isl 1
execute if score #i dke.isl matches 1.. run function dke:isl/ch_loop
