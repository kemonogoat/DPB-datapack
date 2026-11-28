# Ultimate v139: caida con aceleracion (+0,08 por tick, tope 1,5); al llegar a suelo+0,4 se clava (punta 1 bloque bajo tierra). Ejecutor: espada dke.qs.f. Forzar: /function dke:qte/test_sword
scoreboard players add $v dke.qs 8
execute if score $v dke.qs matches 151.. run scoreboard players set $v dke.qs 150
scoreboard players operation $y dke.qs -= $v dke.qs
scoreboard players operation $t dke.qs = $gy dke.qs
scoreboard players add $t dke.qs 40
execute if score $y dke.qs <= $t dke.qs run return run function dke:qte/sword_land
execute store result entity @s Pos[1] double 0.01 run scoreboard players get $y dke.qs
particle minecraft:end_rod ~ ~1.2 ~ 0.05 0.4 0.05 0 2 force
