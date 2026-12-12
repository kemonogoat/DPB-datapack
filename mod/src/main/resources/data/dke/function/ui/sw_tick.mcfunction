# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v128: la hoja hace dano durante TODO el giro hacia el impacto (t=11..50). Antes v127: espadas 50% mas grandes: llegan a ^1.8 ^3.9, hoja con radio 3. Antes v126: espada que se acerca: avanza hacia el centro (t=11..50), gira 45 grados/tick (un paso de 90 cada 2 ticks interpolado) y deja estela rosa; t=40..50 su hoja ya hace dano. Ejecutor: item_display dke.ui.sw (ui/tick). Forzar: /function dke:force/ugly_impact
execute if score $t dke.ui matches 11..50 if entity @s[tag=dke.ui.swr] run tp @s ^-0.455 ^-0.0775 ^
execute if score $t dke.ui matches 11..50 if entity @s[tag=dke.ui.swl] run tp @s ^0.455 ^-0.0775 ^
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 0 if entity @s[tag=dke.ui.swr] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 0 if entity @s[tag=dke.ui.swl] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.7071f,0.7071f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 1 if entity @s[tag=dke.ui.swr] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.7071f,0.7071f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 1 if entity @s[tag=dke.ui.swl] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0f,1f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 2 if entity @s[tag=dke.ui.swr] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,1f,0f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 2 if entity @s[tag=dke.ui.swl] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.7071f,-0.7071f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 3 if entity @s[tag=dke.ui.swr] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,0.7071f,-0.7071f]}}
execute if score $q2 dke.ui matches 0 if score $k dke.ui matches 3 if entity @s[tag=dke.ui.swl] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:[0f,0f,1f,0f]}}
dpbvfx shape glow 1.8 0 [1.0,0.55,0.85] 0,0,0,0.35,0.35,0.35,0,5
dpbvfx shape glow 1.3 0 [1.0,0.75,0.92] 0,0,0,0.6,0.6,0.6,0,4
execute if score $q2 dke.ui matches 0 run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.4,0.4,0.4,0.01,1
execute if score $q6 dke.ui matches 0 run playsound minecraft:entity.player.attack.sweep hostile @a[distance=..40] ~ ~ ~ 1 1.5
execute if score $t dke.ui matches 11..50 as @a[distance=..3.0,gamemode=!spectator,tag=!dke.ui.hit] run function dke:ui/hit
