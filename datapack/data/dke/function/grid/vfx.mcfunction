# dke:grid/vfx   manda la oleada al mod: desfase de la red (#o1 #o2), alturas, variante (1 = girada 45), espera y caida
execute store result storage dke:grid/tmp vo1 double 0.01 run scoreboard players get #o1 ender_grid
execute store result storage dke:grid/tmp vo2 double 0.01 run scoreboard players get #o2 ender_grid
execute store result storage dke:grid/tmp vtop double 0.01 run scoreboard players get #top ender_grid
execute store result storage dke:grid/tmp vfl double 0.01 run scoreboard players get #floor ender_grid
execute store result storage dke:grid/tmp vvar int 1 run scoreboard players get #variant ender_grid
execute store result storage dke:grid/tmp vhold int 1 run scoreboard players get #hold ender_grid
execute store result storage dke:grid/tmp vfall int 1 run scoreboard players get #fall ender_grid
function dke:grid/vfx_go with storage dke:grid/tmp
