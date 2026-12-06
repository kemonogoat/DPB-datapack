# Ultimate v211: EYE DASH: dibuja la ruta en el suelo (ancho = rueda) desde la rueda hacia delante hasta 80 bloques o hasta que no haya suelo / ejecutor: rueda (rotacion = direccion) / forzar: /function dke:force/eye_dash
scoreboard players set $n dke.edh 0
execute if score @s dke.edhl matches 1 positioned ~ ~-3.1 ~ run function dke:edh/rt_step
execute if score @s dke.edhl matches 2 positioned ~ ~-2.33 ~ run function dke:edh/rt_step
execute if score @s dke.edhl matches 3 positioned ~ ~-0.78 ~ run function dke:edh/rt_step
