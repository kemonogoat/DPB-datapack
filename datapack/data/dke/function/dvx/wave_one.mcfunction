# Ultimate v111: un fotograma de una onda. Ejecutor: marcador dke.dvsw. Forzar: /function dke:force/dive_combo
execute store result storage dke:dvx w.k int 1 run scoreboard players get @s dke.dva
function dke:dvx/wave_go with storage dke:dvx w
scoreboard players add @s dke.dva 1
# Ultimate v114: onda pequena (dke.dvsw_s, aterrizaje de GRAVITY-SHOCK): solo 8 fotogramas
execute if entity @s[tag=dke.dvsw_s] if score @s dke.dva matches 8.. run kill @s
execute if score @s dke.dva matches 16.. run kill @s
