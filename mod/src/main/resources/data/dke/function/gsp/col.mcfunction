# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v122: columna de luz desde la lanza hasta el suelo (rastro de la caida, cada 1 bloque, max 40). Ejecutor: punto de la columna. Forzar: /function dke:force/golden_spear
dpbvfx shape star 1 0 FFFFFF 0,0,0,0.05,0.2,0.05,0,1
dpbvfx shape glow 1.5 0 [1.0,0.82,0.2] 0,0,0,0.1,0.2,0.1,0,1
scoreboard players add $gc dke.gsp 1
execute unless block ~ ~-1 ~ #true_ending:air run return 0
execute if score $gc dke.gsp matches ..40 positioned ~ ~-1 ~ run function dke:gsp/col
