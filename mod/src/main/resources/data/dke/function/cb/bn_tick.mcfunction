# ejecutor: proyectil rebotante (dke.cb.bn). dke.cbi = vara destino (1..5) o 6 = jugador; 0,9 bloques/tick; cualquier jugador que cruce un tramo recibe el efecto/dano del blast
scoreboard players add @s dke.cba 1
execute if score @s dke.cba matches 600.. run return run kill @s
particle minecraft:flame ~ ~ ~ 0 0 0 0.01 2 force
particle minecraft:smoke ~ ~ ~ 0.05 0.05 0.05 0 1 force
execute positioned ~-0.9 ~-0.9 ~-0.9 as @a[gamemode=!spectator,dx=1.8,dy=1.8,dz=1.8] unless score @s dke.cbh matches 1.. at @s run function dke:cb/bn_hit
execute if score @s dke.cbi matches 1 run function dke:cb/bn_l1
execute if score @s dke.cbi matches 2 run function dke:cb/bn_l2
execute if score @s dke.cbi matches 3 run function dke:cb/bn_l3
execute if score @s dke.cbi matches 4 run function dke:cb/bn_l4
execute if score @s dke.cbi matches 5 run function dke:cb/bn_l5
execute if score @s dke.cbi matches 6 run function dke:cb/bn_l6
