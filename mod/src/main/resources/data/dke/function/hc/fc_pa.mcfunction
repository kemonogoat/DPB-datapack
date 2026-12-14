# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# indice de celda del jugador, red alineada: celda = floor((pos - offset)/500)
scoreboard players operation #ca ender_grid = #px ender_grid
scoreboard players operation #ca ender_grid -= #o1 ender_grid
scoreboard players operation #ca ender_grid /= #500 ender_grid
scoreboard players operation #cb ender_grid = #pz ender_grid
scoreboard players operation #cb ender_grid -= #o2 ender_grid
scoreboard players operation #cb ender_grid /= #500 ender_grid
