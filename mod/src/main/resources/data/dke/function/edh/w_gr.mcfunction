# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.22: escalones de la rueda: pared de 3+ bloques = explota; 1-2 bloques = sube; hueco de 1-2 bloques = baja (solo rodando, estado 4; de 3+ cae con edh/vd) / ejecutor: rueda dke.edh.w, posicionada en su punto de apoyo un poco por delante / forzar: /function dke:force/eye_dash
execute unless block ~ ~0.5 ~ #dke:osl_soft unless block ~ ~1.5 ~ #dke:osl_soft unless block ~ ~2.5 ~ #dke:osl_soft run return run function dke:edh/w_boom
execute unless block ~ ~0.5 ~ #dke:osl_soft unless block ~ ~1.5 ~ #dke:osl_soft run return run execute at @s run tp @s ~ ~2 ~
execute unless block ~ ~0.5 ~ #dke:osl_soft run return run execute at @s run tp @s ~ ~1 ~
execute unless score @s dke.edh matches 4 run return 0
execute if block ~ ~-0.5 ~ #dke:osl_soft unless block ~ ~-1.5 ~ #dke:osl_soft run return run execute at @s run tp @s ~ ~-1 ~
execute if block ~ ~-0.5 ~ #dke:osl_soft if block ~ ~-1.5 ~ #dke:osl_soft unless block ~ ~-2.5 ~ #dke:osl_soft run execute at @s run tp @s ~ ~-2 ~
