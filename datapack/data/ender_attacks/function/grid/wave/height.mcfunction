# ender_attacks:grid/wave/height   altura del plano (#gy, centibloques): quieto arriba y luego cae con aceleracion (cuadratica)
scoreboard players operation #k ender_grid = #t ender_grid
scoreboard players operation #k ender_grid -= #hold ender_grid
execute if score #t ender_grid <= #hold ender_grid run scoreboard players operation #gy ender_grid = #top ender_grid
execute if score #t ender_grid > #hold ender_grid run function ender_attacks:grid/wave/height_fall
