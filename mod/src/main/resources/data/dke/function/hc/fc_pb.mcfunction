# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# indice de celda del jugador, red girada 45 (u=(x+z)/r2, v=(x-z)/r2)
scoreboard players operation #u ender_grid = #px ender_grid
scoreboard players operation #u ender_grid += #pz ender_grid
scoreboard players operation #u ender_grid *= #7071 ender_grid
scoreboard players operation #u ender_grid /= #10000 ender_grid
scoreboard players operation #v ender_grid = #px ender_grid
scoreboard players operation #v ender_grid -= #pz ender_grid
scoreboard players operation #v ender_grid *= #7071 ender_grid
scoreboard players operation #v ender_grid /= #10000 ender_grid
scoreboard players operation #ca ender_grid = #u ender_grid
scoreboard players operation #ca ender_grid -= #o1 ender_grid
scoreboard players operation #ca ender_grid /= #500 ender_grid
scoreboard players operation #cb ender_grid = #v ender_grid
scoreboard players operation #cb ender_grid -= #o2 ender_grid
scoreboard players operation #cb ender_grid /= #500 ender_grid
