# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# Ultimate v211: EYE DASH: mueve los 4 cuadrados de la rueda a su centro y les pone el fotograma de giro / ejecutor: rueda (posicion y rotacion de la rueda) / forzar: /function dke:force/eye_dash
scoreboard players operation $i dke.edh = @s dke.edhi
scoreboard players operation $k dke.edh = @s dke.edhk
execute store result storage dke:edh a.l int 1 run scoreboard players get @s dke.edhl
execute as @e[type=minecraft:block_display,tag=dke.edh.d] if score @s dke.edhi = $i dke.edh run function dke:edh/d_one
