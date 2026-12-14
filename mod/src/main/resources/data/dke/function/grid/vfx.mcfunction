# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/vfx   manda la oleada al mod: desfase de la red (#o1 #o2), alturas, variante (1 = girada 45), espera y caida
execute store result storage dke:grid/tmp vo1 double 0.01 run scoreboard players get #o1 ender_grid
execute store result storage dke:grid/tmp vo2 double 0.01 run scoreboard players get #o2 ender_grid
execute store result storage dke:grid/tmp vtop double 0.01 run scoreboard players get #top ender_grid
execute store result storage dke:grid/tmp vfl double 0.01 run scoreboard players get #floor ender_grid
execute store result storage dke:grid/tmp vvar int 1 run scoreboard players get #variant ender_grid
execute store result storage dke:grid/tmp vhold int 1 run scoreboard players get #hold ender_grid
execute store result storage dke:grid/tmp vfall int 1 run scoreboard players get #fall ender_grid
# DPB mod 1.0: vlast 1 en la ultima oleada (#wave = #waves - 1): su huella en el suelo dura 2 s + 2 s (las demas 1 s + 1 s) / forzar: /function dke:force/ender_grid
scoreboard players operation #wl ender_grid = #waves ender_grid
scoreboard players remove #wl ender_grid 1
execute store result storage dke:grid/tmp vlast int 1 if score #wave ender_grid = #wl ender_grid
function dke:grid/vfx_go with storage dke:grid/tmp
