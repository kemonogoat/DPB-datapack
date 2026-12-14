# DPB mod 1.0.69: parte de ENDER GRID (Prime)
# dke:grid/wave/diag_b   red girada 45: un desplazamiento mundial de (+-2, +-2) equivale a 2.83 bloques a lo largo de UNO de los ejes (u o v) de la red girada
execute store result score #ax ender_grid run random value 0..1
execute store result score #s1 ender_grid run random value 0..1
execute if score #ax ender_grid matches 0 if score #s1 ender_grid matches 1 run scoreboard players add #o1 ender_grid 283
execute if score #ax ender_grid matches 0 if score #s1 ender_grid matches 0 run scoreboard players remove #o1 ender_grid 283
execute if score #ax ender_grid matches 1 if score #s1 ender_grid matches 1 run scoreboard players add #o2 ender_grid 283
execute if score #ax ender_grid matches 1 if score #s1 ender_grid matches 0 run scoreboard players remove #o2 ender_grid 283
scoreboard players operation #o1 ender_grid %= #500 ender_grid
scoreboard players operation #o2 ender_grid %= #500 ender_grid
