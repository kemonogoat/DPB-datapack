# Ultimate v172: RIO: espera de carga de chunks de river_new / ejecutor: servidor (isl/run) / forzar: function dke:isl/river_new
scoreboard players remove $rvq dke.isl 1
execute if score $rvq dke.isl matches 0 run function dke:isl/rv_new2
