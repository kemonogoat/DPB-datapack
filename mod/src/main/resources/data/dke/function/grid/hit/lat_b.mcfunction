# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/hit/lat_b   red girada 45: u=(x+z)/r2, v=(x-z)/r2; impacto si u o v esta a <= 0.8 bloques de una linea (u=o1+5k, v=o2+5k)
scoreboard players operation #u ender_grid = #px ender_grid
scoreboard players operation #u ender_grid += #pz ender_grid
scoreboard players operation #u ender_grid *= #7071 ender_grid
scoreboard players operation #u ender_grid /= #10000 ender_grid
scoreboard players operation #v ender_grid = #px ender_grid
scoreboard players operation #v ender_grid -= #pz ender_grid
scoreboard players operation #v ender_grid *= #7071 ender_grid
scoreboard players operation #v ender_grid /= #10000 ender_grid
scoreboard players operation #r ender_grid = #u ender_grid
scoreboard players operation #r ender_grid -= #o1 ender_grid
scoreboard players operation #r ender_grid %= #500 ender_grid
execute if score #r ender_grid matches ..80 run scoreboard players set #hit ender_grid 1
execute if score #r ender_grid matches 420.. run scoreboard players set #hit ender_grid 1
scoreboard players operation #r ender_grid = #v ender_grid
scoreboard players operation #r ender_grid -= #o2 ender_grid
scoreboard players operation #r ender_grid %= #500 ender_grid
execute if score #r ender_grid matches ..80 run scoreboard players set #hit ender_grid 1
execute if score #r ender_grid matches 420.. run scoreboard players set #hit ender_grid 1
