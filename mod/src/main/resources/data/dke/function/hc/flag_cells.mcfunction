# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# ejecutor: jugador. Cada una de las 9 celdas (la suya y las 8 vecinas, red de 5x5) se marca con 30 % de probabilidad
execute store result score #px ender_grid run data get entity @s Pos[0] 100
execute store result score #pz ender_grid run data get entity @s Pos[2] 100
execute if score #variant ender_grid matches 0 run function dke:hc/fc_pa
execute if score #variant ender_grid matches 1 run function dke:hc/fc_pb
scoreboard players set #di ender_grid -1
scoreboard players set #dj ender_grid -1
function dke:hc/fc_cell
scoreboard players set #di ender_grid -1
scoreboard players set #dj ender_grid 0
function dke:hc/fc_cell
scoreboard players set #di ender_grid -1
scoreboard players set #dj ender_grid 1
function dke:hc/fc_cell
scoreboard players set #di ender_grid 0
scoreboard players set #dj ender_grid -1
function dke:hc/fc_cell
scoreboard players set #di ender_grid 0
scoreboard players set #dj ender_grid 0
function dke:hc/fc_cell
scoreboard players set #di ender_grid 0
scoreboard players set #dj ender_grid 1
function dke:hc/fc_cell
scoreboard players set #di ender_grid 1
scoreboard players set #dj ender_grid -1
function dke:hc/fc_cell
scoreboard players set #di ender_grid 1
scoreboard players set #dj ender_grid 0
function dke:hc/fc_cell
scoreboard players set #di ender_grid 1
scoreboard players set #dj ender_grid 1
function dke:hc/fc_cell
