# Ultimate v221: rayo del mod (dke:dv/c beam) al empezar, sin particulas por paso; ejecutor: vara del blaze / forzar: Crystal Raid o Chimera
# rayo de 0,5 bloques por paso (100 bloques), atraviesa bloques; hitbox = esfera de 0,5 de radio en el pecho. Rastro: fuego (llama) o hielo (polvo azul claro) segun $cv
scoreboard players add $n dke.cr 1
execute if score $n dke.cr matches 1 if score $cv dke.cr matches 0 run function dke:dv/c {c:"beam ~ ~ ~ ^ ^ ^100 ffa020 0.5 8"}
execute if score $n dke.cr matches 1 if score $cv dke.cr matches 1 run function dke:dv/c {c:"beam ~ ~ ~ ^ ^ ^100 8fd8ff 0.4 8"}
execute positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/hit_ray
execute if score $n dke.cr matches 200.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cr/ray
