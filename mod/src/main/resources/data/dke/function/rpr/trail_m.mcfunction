# DPB mod 1.0.69: parte de REAPER (Prime)
# Ultimate v115: dibuja el fotograma $(f) de la estela (reusa dke:ebl/tr_l_N / tr_r_N con los colores de REAPER). Ejecutor: jugador objetivo (C+1). Forzar: /function dke:force/reaper
$execute if score $k dke.sq matches 1 run function dke:ebl/tr_l_$(f) with storage dke:rpr fx
$execute if score $k dke.sq matches 0 run function dke:ebl/tr_r_$(f) with storage dke:rpr fx
$execute if score $rs dke.sq matches 40..47 if score $k dke.sq matches 1 run function dke:ebl/tr_r_$(f) with storage dke:rpr fx
