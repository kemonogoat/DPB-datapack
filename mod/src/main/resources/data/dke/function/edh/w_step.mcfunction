# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.22: tras cada paso la rueda sigue el suelo y solo explota contra paredes de 3+ bloques (edh/w_wall) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# DPB mod 1.0.16: tras cada paso mira si ha chocado con un muro (edh/w_wall) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
# Ultimate v216: tras un choque furioso no sigue; la rueda furiosa deja un rastro de magma de 1 bloque (edh/mg_try) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/furious_eye_dash
# Ultimate v211: EYE DASH: un paso de 0.5 en linea recta (atraviesa torres y paredes); choque con jugadores (w_hit); si no hay suelo en 3 bloques bajo la rueda empieza a caer (estado 5) / ejecutor: rueda dke.edh.w / forzar: /function dke:force/eye_dash
execute at @s rotated as @s run tp @s ^ ^ ^0.5
execute at @s run function dke:edh/w_hit
execute if entity @s[tag=dke.edh.x] run return 0
execute unless score @s dke.edh matches 4 run return 0
execute at @s rotated as @s run function dke:edh/w_wall
execute if entity @s[tag=dke.edh.x] run return 0
execute unless score @s dke.edh matches 4 run return 0
execute at @s run function dke:edh/vd
execute if score $vd dke.edh matches 1 run scoreboard players set @s dke.edh 5
execute if score $vd dke.edh matches 0 if entity @s[tag=dke.edh.f] at @s run function dke:edh/mg_try
