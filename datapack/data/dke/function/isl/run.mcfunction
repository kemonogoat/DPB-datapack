# Ultimate v167: ISLA JARDIN: tick propio (tag minecraft:tick) para el cambio de suelo: va en su propia cadena de comandos, asi no se pasa del limite del tick principal (antes la isla quedaba a medias) / ejecutor: servidor / forzar: function dke:isl/green
execute if score $on dke.gate matches 1 if score $st dke.isl matches 1.. run function dke:isl/tick
# Ultimate v172: RIO: dibujo por ticks (rv_tick) y espera de river_new (rv_q) / ejecutor: servidor / forzar: function dke:isl/river_new
execute if score $on dke.gate matches 1 if score $rv dke.isl matches 1 run function dke:isl/rv_tick
execute if score $on dke.gate matches 1 if score $rvq dke.isl matches 1.. run function dke:isl/rv_q
