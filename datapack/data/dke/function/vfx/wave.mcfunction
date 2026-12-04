# Ultimate v118: LIBRERIA: lanza la onda animada de DIVE COMBO (dvx/wave_*) con los colores que haya en dke:dvx fx. Ejecutor: centro (en el suelo).
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n
