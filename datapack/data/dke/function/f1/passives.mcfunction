# Durante el ataque a11 ($big=1) todos los temporizadores pasivos (mutante, regeneracion, endermen, zombies, proyectil) estan congelados
execute if score $big dke.f1 matches 1 run return 0
scoreboard players add $p1 dke.f1 1
scoreboard players add $p2 dke.f1 1
scoreboard players add $p3 dke.f1 1
scoreboard players add $p4 dke.f1 1
scoreboard players add $p5 dke.f1 1
execute if score $p1 dke.f1 matches 1200.. run function dke:f1/p1
execute if score $p2 dke.f1 matches 400.. run function dke:f1/p2
execute if score $p3 dke.f1 matches 800.. run function dke:f1/p3
execute if score $p4 dke.f1 matches 800.. run function dke:f1/p4
execute if score $p5 dke.f1 matches 40.. run function dke:f1/p5
