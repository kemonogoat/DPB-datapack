# Ultimate v220: vara enterrada: sale del suelo (tick 2, 8 ticks); con 1000 se hunde (18 ticks) y desaparece; seguridad 45 s / ejecutor: item_display dke.cbf.rd / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
execute if score @s dke.cbf matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,0f,0f]}}
execute if score @s dke.cbf matches 900 run kill @s
execute if score @s dke.cbf matches 1002 run data merge entity @s {start_interpolation:0,interpolation_duration:18,transformation:{translation:[0f,-3.4f,0f]}}
execute if score @s dke.cbf matches 1022.. run kill @s
