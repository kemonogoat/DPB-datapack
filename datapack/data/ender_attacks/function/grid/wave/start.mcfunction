# ender_attacks:grid/wave/start   Nueva oleada: variante (cuadrados / girada 45 = X) y posicion distintas de la anterior
tag @a remove eg_hit
scoreboard players operation #oldvar ender_grid = #variant ender_grid
execute store result score #r ender_grid run random value 0..99
# 70 % de probabilidad de cambiar de variante
execute if score #r ender_grid matches ..69 if score #oldvar ender_grid matches 0 run scoreboard players set #variant ender_grid 1
execute if score #r ender_grid matches ..69 if score #oldvar ender_grid matches 1 run scoreboard players set #variant ender_grid 0
# posicion: la 1a oleada al azar; las siguientes SIEMPRE se desplazan 2 bloques en diagonal (signos aleatorios) respecto a la anterior,
# asi quien estaba a salvo en el centro de una celda queda sobre una linea y tiene que moverse
execute if score #wave ender_grid matches 0 run function ender_attacks:grid/wave/rand
execute if score #wave ender_grid matches 1.. if score #variant ender_grid matches 0 run function ender_attacks:grid/wave/diag_a
execute if score #wave ender_grid matches 1.. if score #variant ender_grid matches 1 run function ender_attacks:grid/wave/diag_b
function #ender_attacks:grid/wave_start
