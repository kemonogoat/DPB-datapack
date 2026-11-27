# ender_attacks:grid/draw/node_b   red girada 45: se trabaja en coordenadas (u,v) = ((x+z)/r2, (x-z)/r2), se busca el nodo y se vuelve a x,z
scoreboard players operation #u ender_grid = #px ender_grid
scoreboard players operation #u ender_grid += #pz ender_grid
scoreboard players operation #u ender_grid *= #7071 ender_grid
scoreboard players operation #u ender_grid /= #10000 ender_grid
scoreboard players operation #v ender_grid = #px ender_grid
scoreboard players operation #v ender_grid -= #pz ender_grid
scoreboard players operation #v ender_grid *= #7071 ender_grid
scoreboard players operation #v ender_grid /= #10000 ender_grid
scoreboard players operation #nu ender_grid = #u ender_grid
scoreboard players operation #nu ender_grid -= #o1 ender_grid
scoreboard players operation #nu ender_grid /= #500 ender_grid
scoreboard players operation #nu ender_grid *= #500 ender_grid
scoreboard players operation #nu ender_grid += #o1 ender_grid
scoreboard players operation #nv ender_grid = #v ender_grid
scoreboard players operation #nv ender_grid -= #o2 ender_grid
scoreboard players operation #nv ender_grid /= #500 ender_grid
scoreboard players operation #nv ender_grid *= #500 ender_grid
scoreboard players operation #nv ender_grid += #o2 ender_grid
scoreboard players operation #nx ender_grid = #nu ender_grid
scoreboard players operation #nx ender_grid += #nv ender_grid
scoreboard players operation #nx ender_grid *= #7071 ender_grid
scoreboard players operation #nx ender_grid /= #10000 ender_grid
scoreboard players operation #nz ender_grid = #nu ender_grid
scoreboard players operation #nz ender_grid -= #nv ender_grid
scoreboard players operation #nz ender_grid *= #7071 ender_grid
scoreboard players operation #nz ender_grid /= #10000 ender_grid
execute store result storage ender_attacks:grid/tmp x double 0.01 run scoreboard players get #nx ender_grid
execute store result storage ender_attacks:grid/tmp z double 0.01 run scoreboard players get #nz ender_grid
execute if score #draw ender_grid matches 2 run function ender_attacks:grid/draw/both_b
execute if score #draw ender_grid matches 1 run function ender_attacks:grid/draw/one_b
