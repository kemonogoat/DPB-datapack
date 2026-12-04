# Ultimate v163: ISLA JARDIN: color de oveja al azar (blanca la mayoria; gris, gris claro, negra, marron, rosa) / ejecutor: oveja dke.isl.an / forzar: execute as @e[type=sheep,tag=dke.isl.an] run function dke:isl/sheep_col
execute store result score #f dke.isl run random value 0..9
execute if score #f dke.isl matches 5 run data modify entity @s Color set value 8b
execute if score #f dke.isl matches 6 run data modify entity @s Color set value 7b
execute if score #f dke.isl matches 7 run data modify entity @s Color set value 15b
execute if score #f dke.isl matches 8 run data modify entity @s Color set value 12b
execute if score #f dke.isl matches 9 run data modify entity @s Color set value 6b
