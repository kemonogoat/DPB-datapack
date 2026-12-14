# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/wave/height_fall   gy = floor + (top-floor) * (T^2 - k^2) / T^2     (k = ticks de caida, T = #fall)
scoreboard players operation #k2 ender_grid = #k ender_grid
scoreboard players operation #k2 ender_grid *= #k ender_grid
scoreboard players operation #f2 ender_grid = #fall ender_grid
scoreboard players operation #f2 ender_grid *= #fall ender_grid
scoreboard players operation #g ender_grid = #f2 ender_grid
scoreboard players operation #g ender_grid -= #k2 ender_grid
scoreboard players operation #g ender_grid *= #range ender_grid
scoreboard players operation #g ender_grid /= #f2 ender_grid
scoreboard players operation #gy ender_grid = #g ender_grid
scoreboard players operation #gy ender_grid += #floor ender_grid
