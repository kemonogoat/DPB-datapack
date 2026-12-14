# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/wave/diag_a   red alineada: 2 bloques en X y 2 en Z (signos aleatorios) = 2.83 bloques en diagonal
execute store result score #s1 ender_grid run random value 0..1
execute if score #s1 ender_grid matches 1 run scoreboard players add #o1 ender_grid 200
execute if score #s1 ender_grid matches 0 run scoreboard players remove #o1 ender_grid 200
execute store result score #s2 ender_grid run random value 0..1
execute if score #s2 ender_grid matches 1 run scoreboard players add #o2 ender_grid 200
execute if score #s2 ender_grid matches 0 run scoreboard players remove #o2 ender_grid 200
scoreboard players operation #o1 ender_grid %= #500 ender_grid
scoreboard players operation #o2 ender_grid %= #500 ender_grid
