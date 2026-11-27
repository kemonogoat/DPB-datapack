# ender_attacks:grid/draw/node_a   nodo de la red alineada que queda abajo-izquierda del jugador (floor, en centibloques)
scoreboard players operation #nx ender_grid = #px ender_grid
scoreboard players operation #nx ender_grid -= #o1 ender_grid
scoreboard players operation #nx ender_grid /= #500 ender_grid
scoreboard players operation #nx ender_grid *= #500 ender_grid
scoreboard players operation #nx ender_grid += #o1 ender_grid
scoreboard players operation #nz ender_grid = #pz ender_grid
scoreboard players operation #nz ender_grid -= #o2 ender_grid
scoreboard players operation #nz ender_grid /= #500 ender_grid
scoreboard players operation #nz ender_grid *= #500 ender_grid
scoreboard players operation #nz ender_grid += #o2 ender_grid
execute store result storage ender_attacks:grid/tmp x double 0.01 run scoreboard players get #nx ender_grid
execute store result storage ender_attacks:grid/tmp z double 0.01 run scoreboard players get #nz ender_grid
execute if score #draw ender_grid matches 2 run function ender_attacks:grid/draw/both_a
execute if score #draw ender_grid matches 1 run function ender_attacks:grid/draw/one_a
