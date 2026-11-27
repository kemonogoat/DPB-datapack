# rayo de 0,5 bloques por paso (100 bloques), atraviesa bloques; hitbox = esfera de 0,5 de radio en el pecho. Rastro: fuego (llama) o hielo (polvo azul claro) segun $cv
scoreboard players add $n dke.cr 1
execute if score $cv dke.cr matches 0 run particle minecraft:flame ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $cv dke.cr matches 0 run particle minecraft:flame ^ ^ ^0.25 0 0 0 0 1 force @a[distance=..128]
execute if score $cv dke.cr matches 1 run particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.0} ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute if score $cv dke.cr matches 1 run particle minecraft:dust{color:[0.55,0.85,1.0],scale:1.0} ^ ^ ^0.25 0 0 0 0 1 force @a[distance=..128]
execute positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/hit_ray
execute if score $n dke.cr matches 200.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cr/ray
