# Ultimate v220: paso del rayo (0,5 bloques, 200 pasos, sin particulas); golpe = esfera de 0,5 en el pecho -> cr/hit_ray / ejecutor: Chimera (posicion del rayo) / forzar: /function dke:force/chimera_fire
scoreboard players add $n dke.cr 1
execute positioned ~ ~-0.9 ~ as @a[gamemode=!spectator,distance=..0.5,limit=1] run return run function dke:cr/hit_ray
execute if score $n dke.cr matches 200.. run return 0
execute positioned ^ ^ ^0.5 run function dke:cbf/ray
