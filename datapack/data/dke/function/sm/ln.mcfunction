# Ultimate v177: INVOCACION DE CRISTALES: un paso de 0,5 bloques de la linea (recursivo, #k pasos; para al llegar) / ejecutor: marcador dke.smlast, mirando a la torre siguiente / forzar: automatico
execute if entity @e[type=minecraft:marker,tag=dke.smt,distance=..1] run return 0
particle minecraft:dust{color:[0.85,0.8,1.0],scale:1.1} ~ ~ ~ 0 0 0 0 1 force
execute if predicate dke:chance40 run particle minecraft:end_rod ~ ~ ~ 0.02 0.02 0.02 0 1 force
scoreboard players remove #k dke.sm 1
execute if score #k dke.sm matches 1.. positioned ^ ^ ^0.5 run function dke:sm/ln
