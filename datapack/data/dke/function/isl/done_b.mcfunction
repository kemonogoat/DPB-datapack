# Ultimate v172: ISLA JARDIN: segunda parte del fin del cambio (antes en isl/done), despues del rio: estanques, postes/bancos, arboles, raices, animales y quita la carga de chunks / ejecutor: servidor (isl/rv_end o isl/done) / forzar: function dke:isl/done_b
execute if score $md dke.isl matches 1 run function dke:isl/pond
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/deco_new
execute if score $md dke.isl matches 1 unless score $first dke.isl matches 1 run function dke:isl/deco_build
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/trees
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/roots
execute if score $md dke.isl matches 1 if score $first dke.isl matches 1 run function dke:isl/animals
execute if score $md dke.isl matches 1 if score $up dke.isl matches 1 run function dke:isl/up166
scoreboard players set $first dke.isl 0
scoreboard players set $rs dke.isl 0
execute in minecraft:the_end run forceload remove -144 -144 -1 143
execute in minecraft:the_end run forceload remove 0 -144 143 143
