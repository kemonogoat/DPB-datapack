# Ultimate v211: EYE DASH: un paso de 0.5 en linea recta (atraviesa torres y paredes); choque con jugadores (w_hit); si no hay suelo en 3 bloques bajo la rueda empieza a caer (estado 5) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute at @s rotated as @s run tp @s ^ ^ ^0.5
execute at @s run function dke:edh/w_hit
execute if entity @s[tag=dke.edh.x] run return 0
execute at @s run function dke:edh/vd
execute if score $vd dke.edh matches 1 run scoreboard players set @s dke.edh 5
