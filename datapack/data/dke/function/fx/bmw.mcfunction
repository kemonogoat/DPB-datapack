# un paso de un rayo BLANCO (ENDER FISSION). $k = paso, $bl = largo
scoreboard players add $k dke.fx 1
particle minecraft:dust{color:[1.0,1.0,1.0],scale:0.7} ~ ~ ~ 0 0 0 0 1 force
execute if score $k dke.fx matches 2 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force
execute if score $k dke.fx < $bl dke.fx positioned ^ ^ ^1 run function dke:fx/bmw
