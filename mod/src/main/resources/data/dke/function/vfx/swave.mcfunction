# Ultimate v118: LIBRERIA: onda animada pequena (8 fotogramas, radio 1,5 a 8). Ejecutor: centro (en el suelo).
execute positioned over motion_blocking run summon minecraft:marker ~ ~ ~ {Tags:["dke.dvsw","dke.dvsw_s","dke.dvsw_n"]}
scoreboard players set @e[type=minecraft:marker,tag=dke.dvsw_n] dke.dva 0
tag @e[type=minecraft:marker,tag=dke.dvsw_n] remove dke.dvsw_n
