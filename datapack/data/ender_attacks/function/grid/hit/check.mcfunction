# ender_attacks:grid/hit/check   (as player vivo en la arena, at player, mientras cae). Impacto si el plano cruza su cuerpo en este tick y esta sobre una linea.
execute store result score #py ender_grid run data get entity @s Pos[1] 100
scoreboard players operation #a ender_grid = #py ender_grid
scoreboard players operation #a ender_grid -= #gy ender_grid
scoreboard players operation #b ender_grid = #py ender_grid
scoreboard players operation #b ender_grid -= #gyp ender_grid
# el plano recorre [gy, gyp] este tick; cuerpo del jugador = [pies-0.5, pies+2.3] -> pies-gy >= -230 y pies-gyp <= 50
execute unless score #a ender_grid matches -230.. run return 0
execute unless score #b ender_grid matches ..50 run return 0
execute store result score #px ender_grid run data get entity @s Pos[0] 100
execute store result score #pz ender_grid run data get entity @s Pos[2] 100
scoreboard players set #hit ender_grid 0
execute if score #variant ender_grid matches 0 run function ender_attacks:grid/hit/lat_a
execute if score #variant ender_grid matches 1 run function ender_attacks:grid/hit/lat_b
execute if score #hit ender_grid matches 1 run function ender_attacks:grid/hit/damage
