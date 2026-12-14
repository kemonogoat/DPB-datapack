# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/hit/lat_a   red alineada: impacto si x o z esta a <= 0.8 bloques de una linea (x=o1+5k, z=o2+5k)
scoreboard players operation #r ender_grid = #px ender_grid
scoreboard players operation #r ender_grid -= #o1 ender_grid
scoreboard players operation #r ender_grid %= #500 ender_grid
execute if score #r ender_grid matches ..80 run scoreboard players set #hit ender_grid 1
execute if score #r ender_grid matches 420.. run scoreboard players set #hit ender_grid 1
scoreboard players operation #r ender_grid = #pz ender_grid
scoreboard players operation #r ender_grid -= #o2 ender_grid
scoreboard players operation #r ender_grid %= #500 ender_grid
execute if score #r ender_grid matches ..80 run scoreboard players set #hit ender_grid 1
execute if score #r ender_grid matches 420.. run scoreboard players set #hit ender_grid 1
