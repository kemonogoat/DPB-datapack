# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 00E5FF, blanco -> FF7A1A; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v152: ticks 9..17 la espada del tajo sorpresa crece girando (ebl/x_sgt). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v148: tick 8 QTE del tajo sorpresa al dueno (ebl/x_sq); tick 18 el tajo (ebl/x_slash); tick 26 QTE de lanzar solo si lo bloqueo (ebl/x_q). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
# Ultimate v145: el hacha va de canto (right_rotation 90 grados en Y) y gira de punta a mango en el plano del vuelo; lanzada gira 90 grados por tick (ebl/x_fly). Ejecutor: hacha dke.ebx. Forzar: /function dke:force/ender_blade
# Ultimate v143: un hacha voladora: giro (4 pasos de 90 grados cada 2 ticks), sube 16 ticks (6 bloques), cae hasta el suelo; en el tick 26 sale el QTE de lanzar al dueno (ebl/x_q). Clavada (dke.ebx.st): no hace dano y desaparece. Lanzada (dke.ebx.th): ebl/x_fly. Ejecutor: hacha dke.ebx, en su posicion. Forzar: /function dke:ebl/x_tick
scoreboard players add @s dke.ebx 1
scoreboard players operation $m dke.ebx = @s dke.ebx
scoreboard players operation $m dke.ebx %= $8 dke.ebx
execute unless entity @s[tag=dke.ebx.st] unless entity @s[tag=dke.ebx.th] if score $m dke.ebx matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute unless entity @s[tag=dke.ebx.st] unless entity @s[tag=dke.ebx.th] if score $m dke.ebx matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:1.5708f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute unless entity @s[tag=dke.ebx.st] unless entity @s[tag=dke.ebx.th] if score $m dke.ebx matches 4 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:3.1416f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute unless entity @s[tag=dke.ebx.st] unless entity @s[tag=dke.ebx.th] if score $m dke.ebx matches 6 run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{left_rotation:{angle:4.7124f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute if entity @s[tag=dke.ebx.th] run return run function dke:ebl/x_fly
execute if score @s dke.ebx matches 8 run function dke:ebl/x_sq
execute if score @s dke.ebx matches 9..17 run function dke:ebl/x_sgt
execute if score @s dke.ebx matches 18 run function dke:ebl/x_slash
execute if score @s dke.ebx matches 26 unless entity @s[tag=dke.ebx.nt] run function dke:ebl/x_q
execute if entity @s[tag=dke.ebx.st] run return run function dke:ebl/x_stuck
execute if score @s dke.ebx matches 1..16 run tp @s ~ ~0.375 ~
execute if score @s dke.ebx matches 17.. run tp @s ~ ~-0.45 ~
execute if score $m dke.ebx matches 0 run playsound minecraft:entity.player.attack.sweep hostile @a[distance=..32] ~ ~ ~ 0.8 0.6
dpbvfx shape glow 1.4 0 [0.0,0.898,1.0] 0,0,0,0.5,0.5,0.5,0,4
dpbvfx shape portal 1 0 00E5FF 0,0,0,0.3,0.3,0.3,0.02,2
execute if score @s dke.ebx matches 17.. at @s unless block ~ ~-0.6 ~ #minecraft:replaceable run function dke:ebl/x_land
execute if score @s dke.ebx matches 60.. run function dke:ebl/x_land
