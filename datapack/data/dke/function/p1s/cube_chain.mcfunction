# Ultimate v95: un eslabon de cadena de energia y avanza 0,8 bloques hacia el centro (11 pasos). Ejecutor: marcador dke.p1cube, posicion = punto de la cadena mirando al centro. Forzar: /function dke:force/cp/all_a (con el dragon preso; el cubo sale en Chaos Prison)
execute if score $cch dke.p1s matches 0..10 run particle minecraft:dust_color_transition{from_color:[0.7,0.15,1.0],to_color:[1.0,0.6,1.0],scale:1.0} ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
execute if score $cch dke.p1s matches 4 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
execute if score $cch dke.p1s matches 8 run particle minecraft:end_rod ~ ~ ~ 0 0 0 0 1 force @a[distance=..110]
scoreboard players add $cch dke.p1s 1
execute if score $cch dke.p1s matches ..10 positioned ^ ^ ^0.8 run function dke:p1s/cube_chain
