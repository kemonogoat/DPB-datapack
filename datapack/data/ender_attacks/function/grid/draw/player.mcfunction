# ender_attacks:grid/draw/player   (as player en la arena, at player)  Dibuja la cuadricula SOLO alrededor de este jugador (ventana de 28 bloques).
# Si ya hay otro jugador a menos de 8 bloques que dibujo este tick, se salta (evita particulas duplicadas).
execute if entity @a[tag=eg_drew,distance=..8] run return 0
tag @s add eg_drew
execute store result score #px ender_grid run data get entity @s Pos[0] 100
execute store result score #pz ender_grid run data get entity @s Pos[2] 100
execute store result storage ender_attacks:grid/tmp y double 0.01 run scoreboard players get #gy ender_grid
execute if score #variant ender_grid matches 0 run function ender_attacks:grid/draw/node_a
execute if score #variant ender_grid matches 1 run function ender_attacks:grid/draw/node_b
