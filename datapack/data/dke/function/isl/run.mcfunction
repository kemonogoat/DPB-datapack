# Ultimate v167: ISLA JARDIN: tick propio (tag minecraft:tick) para el cambio de suelo: va en su propia cadena de comandos, asi no se pasa del limite del tick principal (antes la isla quedaba a medias) / ejecutor: servidor / forzar: function dke:isl/green
execute if score $on dke.gate matches 1 if score $st dke.isl matches 1.. run function dke:isl/tick
