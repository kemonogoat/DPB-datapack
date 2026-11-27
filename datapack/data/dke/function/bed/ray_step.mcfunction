# raycast desde los ojos (0,1 bloques/paso, 7 de alcance) hasta tocar el bloque colocado
execute if block ~ ~ ~ #dke:bed_blocks run return run function dke:bed/found
scoreboard players add $k dke.bed 1
execute if score $k dke.bed matches ..70 positioned ^ ^ ^0.1 run function dke:bed/ray_step
