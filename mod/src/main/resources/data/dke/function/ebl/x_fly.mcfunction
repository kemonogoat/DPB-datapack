# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v145: hacha lanzada: 6 bloques por tick en 3 tramos de 2 (ebl/x_step comprueba el golpe en cada tramo), giro rapido de punta a mango (90 grados por tick, una vuelta cada 4 ticks). Se rompe a los 20 ticks. Ejecutor: hacha dke.ebx.th, en su posicion. Forzar: /function dke:ebl/q_t_ok
# Ultimate v143: antes 1,8 bloques por tick y 40 ticks
scoreboard players operation $m dke.ebx = @s dke.ebx
scoreboard players set $4 dke.ebx 4
scoreboard players operation $m dke.ebx %= $4 dke.ebx
execute if score $m dke.ebx matches 0 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:0f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 1 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:1.5708f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:3.1416f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 3 run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{left_rotation:{angle:4.7124f,axis:[1f,0f,0f]},right_rotation:{angle:1.5708f,axis:[0f,1f,0f]},scale:[4f,4f,4f],translation:[0f,0f,0f]}}
execute if score $m dke.ebx matches 0 run playsound minecraft:entity.player.attack.sweep player @a[distance=..48] ~ ~ ~ 1 0.5
execute if function dke:ebl/x_step run return 1
execute if function dke:ebl/x_step run return 1
execute if function dke:ebl/x_step run return 1
execute if score @s dke.ebx matches 120.. run function dke:ebl/x_break
