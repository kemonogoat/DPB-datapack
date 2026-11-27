# Ejecutor: lanza en espera, en su posicion. 20 ticks (1 s) flotando y cae
scoreboard players add @s dke.gsp 1
execute if score @s dke.gsp matches 20.. run return run function dke:gsp/fall
execute if score $m2 dke.gsp matches 0 run function dke:gsp/full
