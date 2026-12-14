# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# centro de celda girada: (u,v) -> (x,z) = ((u+v)/r2, (u-v)/r2)
scoreboard players operation #wx ender_grid = #wa ender_grid
scoreboard players operation #wx ender_grid += #wb ender_grid
scoreboard players operation #wx ender_grid *= #7071 ender_grid
scoreboard players operation #wx ender_grid /= #10000 ender_grid
scoreboard players operation #wz ender_grid = #wa ender_grid
scoreboard players operation #wz ender_grid -= #wb ender_grid
scoreboard players operation #wz ender_grid *= #7071 ender_grid
scoreboard players operation #wz ender_grid /= #10000 ender_grid
