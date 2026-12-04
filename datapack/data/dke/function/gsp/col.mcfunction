# Ultimate v122: columna de luz desde la lanza hasta el suelo (rastro de la caida, cada 1 bloque, max 40). Ejecutor: punto de la columna. Forzar: /function dke:force/golden_spear
particle minecraft:end_rod ~ ~ ~ 0.05 0.2 0.05 0 1 force @a[distance=..160]
particle minecraft:dust{color:[1.0,0.82,0.2],scale:1.5} ~ ~ ~ 0.1 0.2 0.1 0 1 force @a[distance=..160]
scoreboard players add $gc dke.gsp 1
execute unless block ~ ~-1 ~ #true_ending:air run return 0
execute if score $gc dke.gsp matches ..40 positioned ~ ~-1 ~ run function dke:gsp/col
