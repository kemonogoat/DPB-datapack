# Ultimate v139: temblor de la espada clavada (alterna -130/-140 grados y vuelve a -135). Ejecutor: espada dke.qs. Forzar: /function dke:qte/test_sword
scoreboard players remove $w dke.qs 1
data merge entity @s {start_interpolation:0,interpolation_duration:1}
execute if score $w dke.qs matches 1 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9063f,0.4226f]}}
execute if score $w dke.qs matches 3 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9063f,0.4226f]}}
execute if score $w dke.qs matches 5 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9063f,0.4226f]}}
execute if score $w dke.qs matches 7 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9063f,0.4226f]}}
execute if score $w dke.qs matches 2 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9397f,0.3420f]}}
execute if score $w dke.qs matches 4 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9397f,0.3420f]}}
execute if score $w dke.qs matches 6 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9397f,0.3420f]}}
execute if score $w dke.qs matches 0 run data merge entity @s {transformation:{left_rotation:[0f,0f,-0.9239f,0.3827f]}}
