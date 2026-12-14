# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# #ca/#cb = celda del jugador, #di/#dj = desplazamiento. 30 % de marcarla
execute store result score #r ender_grid run random value 0..99
execute unless score #r ender_grid matches ..29 run return 0
scoreboard players operation #wa ender_grid = #ca ender_grid
scoreboard players operation #wa ender_grid += #di ender_grid
scoreboard players operation #wa ender_grid *= #500 ender_grid
scoreboard players operation #wa ender_grid += #o1 ender_grid
scoreboard players add #wa ender_grid 250
scoreboard players operation #wb ender_grid = #cb ender_grid
scoreboard players operation #wb ender_grid += #dj ender_grid
scoreboard players operation #wb ender_grid *= #500 ender_grid
scoreboard players operation #wb ender_grid += #o2 ender_grid
scoreboard players add #wb ender_grid 250
scoreboard players operation #wx ender_grid = #wa ender_grid
scoreboard players operation #wz ender_grid = #wb ender_grid
execute if score #variant ender_grid matches 1 run function dke:hc/fc_wb
execute store result storage dke:hc x double 0.01 run scoreboard players get #wx ender_grid
execute store result storage dke:hc z double 0.01 run scoreboard players get #wz ender_grid
execute store result storage dke:hc y double 1 run scoreboard players get #top_y ender_grid
function dke:hc/fc_mk with storage dke:hc
