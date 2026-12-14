# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v211: EYE DASH: $vd 1 si no hay suelo en los 3 bloques bajo la parte baja de la rueda / ejecutor: rueda (en su posicion) / forzar: /function dke:force/eye_dash
scoreboard players set $vd dke.edh 0
execute if score @s dke.edhl matches 1 positioned ~ ~-3.1 ~ if block ~ ~-0.5 ~ #dke:osl_soft if block ~ ~-1.5 ~ #dke:osl_soft if block ~ ~-2.5 ~ #dke:osl_soft run scoreboard players set $vd dke.edh 1
execute if score @s dke.edhl matches 2 positioned ~ ~-2.33 ~ if block ~ ~-0.5 ~ #dke:osl_soft if block ~ ~-1.5 ~ #dke:osl_soft if block ~ ~-2.5 ~ #dke:osl_soft run scoreboard players set $vd dke.edh 1
execute if score @s dke.edhl matches 3 positioned ~ ~-0.78 ~ if block ~ ~-0.5 ~ #dke:osl_soft if block ~ ~-1.5 ~ #dke:osl_soft if block ~ ~-2.5 ~ #dke:osl_soft run scoreboard players set $vd dke.edh 1
