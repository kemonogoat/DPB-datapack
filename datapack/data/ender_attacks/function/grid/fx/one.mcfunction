# ender_attacks:grid/fx/one   una celda al azar (-3..3 celdas del jugador) -> destello
execute store result score #ci ender_grid run random value -3..3
execute store result score #cj ender_grid run random value -3..3
scoreboard players operation #cu ender_grid = #ci ender_grid
scoreboard players operation #cu ender_grid *= #500 ender_grid
scoreboard players operation #cu ender_grid += #nu ender_grid
scoreboard players operation #cv ender_grid = #cj ender_grid
scoreboard players operation #cv ender_grid *= #500 ender_grid
scoreboard players operation #cv ender_grid += #nv ender_grid
scoreboard players operation #cx ender_grid = #cu ender_grid
scoreboard players operation #cz ender_grid = #cv ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cx ender_grid += #cv ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cx ender_grid *= #7071 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cx ender_grid /= #10000 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cz ender_grid = #cu ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cz ender_grid -= #cv ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cz ender_grid *= #7071 ender_grid
execute if score #variant ender_grid matches 1 run scoreboard players operation #cz ender_grid /= #10000 ender_grid
execute store result storage ender_attacks:grid/fx x double 0.01 run scoreboard players get #cx ender_grid
execute store result storage ender_attacks:grid/fx z double 0.01 run scoreboard players get #cz ender_grid
function ender_attacks:grid/fx/emit with storage ender_attacks:grid/fx
