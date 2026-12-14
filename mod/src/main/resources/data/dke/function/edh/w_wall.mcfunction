# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.22: la rueda ya no se parte con los bloques: sigue la altura del suelo (sube o baja escalones de 1-2 bloques, edh/w_gr, mirando un poco por delante) y explota contra una pared de 3 o mas (edh/w_boom) / ejecutor: rueda dke.edh.w (en su centro y con su rotacion) / forzar: /function dke:force/eye_dash
execute if score @s dke.edhl matches 1 positioned ~ ~-3.1 ~ positioned ^ ^ ^2 run return run function dke:edh/w_gr
execute if score @s dke.edhl matches 2 positioned ~ ~-2.33 ~ positioned ^ ^ ^1.5 run return run function dke:edh/w_gr
execute if score @s dke.edhl matches 3 positioned ~ ~-0.78 ~ positioned ^ ^ ^0.5 run return run function dke:edh/w_gr
