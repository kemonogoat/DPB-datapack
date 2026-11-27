# ender_attacks:grid/fx/player   (as player, at player) Al aterrizar la cuadricula: destellos (particula flash) en celdas al azar alrededor del jugador
execute store result score #px ender_grid run data get entity @s Pos[0] 100
execute store result score #pz ender_grid run data get entity @s Pos[2] 100
scoreboard players operation #u ender_grid = #px ender_grid
scoreboard players operation #v ender_grid = #pz ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #u ender_grid += #pz ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #u ender_grid *= #7071 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #u ender_grid /= #10000 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #v ender_grid = #px ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #v ender_grid -= #pz ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #v ender_grid *= #7071 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #v ender_grid /= #10000 ender_grid
# nodo (esquina) de la celda donde esta el jugador + 2.5 bloques = centro de la celda
scoreboard players operation #nu ender_grid = #u ender_grid
scoreboard players operation #nu ender_grid -= #o1 ender_grid
scoreboard players operation #nu ender_grid /= #500 ender_grid
scoreboard players operation #nu ender_grid *= #500 ender_grid
scoreboard players operation #nu ender_grid += #o1 ender_grid
scoreboard players add #nu ender_grid 250
scoreboard players operation #nv ender_grid = #v ender_grid
scoreboard players operation #nv ender_grid -= #o2 ender_grid
scoreboard players operation #nv ender_grid /= #500 ender_grid
scoreboard players operation #nv ender_grid *= #500 ender_grid
scoreboard players operation #nv ender_grid += #o2 ender_grid
scoreboard players add #nv ender_grid 250
scoreboard players operation #fy ender_grid = #floor ender_grid
scoreboard players add #fy ender_grid 100
execute store result storage ender_attacks:grid/fx y double 0.01 run scoreboard players get #fy ender_grid
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
function ender_attacks:grid/fx/one
