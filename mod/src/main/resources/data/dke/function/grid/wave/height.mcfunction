# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/wave/height   altura del plano (#gy, centibloques): quieto arriba y luego cae con aceleracion (cuadratica)
scoreboard players operation #k ender_grid = #t ender_grid
scoreboard players operation #k ender_grid -= #hold ender_grid
execute if score #t ender_grid <= #hold ender_grid run scoreboard players operation #gy ender_grid = #top ender_grid
execute if score #t ender_grid > #hold ender_grid run function dke:grid/wave/height_fall
