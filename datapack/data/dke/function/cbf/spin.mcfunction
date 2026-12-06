# Ultimate v220: giro de la vara (60 grados cada 2 ticks, interpolado) segun su contador dke.cbf / ejecutor: item_display dke.cbf.or/bp / forzar: /function dke:force/chimera_fire
scoreboard players operation $k dke.cbf = @s dke.cbf
scoreboard players operation $k dke.cbf %= $c12 dke.cbf
execute if score $k dke.cbf matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.38268f,0.92388f]}}
execute if score $k dke.cbf matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.79335f,0.60876f]}}
execute if score $k dke.cbf matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.99144f,0.13053f]}}
execute if score $k dke.cbf matches 6 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.92388f,-0.38268f]}}
execute if score $k dke.cbf matches 8 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.60876f,-0.79335f]}}
execute if score $k dke.cbf matches 10 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.13053f,-0.99144f]}}
