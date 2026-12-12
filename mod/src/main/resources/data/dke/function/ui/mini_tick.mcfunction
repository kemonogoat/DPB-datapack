# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v126: vuelo de una espada diminuta: rapida 6 ticks, luego frena, encoge a los 10 y desaparece a los 14. Sin dano. Ejecutor: item_display dke.ui.mini (p2/tick). Forzar: /function dke:force/ugly_impact
scoreboard players add @s dke.ui 1
execute if score @s dke.ui matches ..6 run tp @s ^ ^ ^0.75
execute if score @s dke.ui matches 7.. run tp @s ^ ^-0.04 ^0.3
dpbvfx shape glow 0.9 0 [1.0,0.55,0.85] 0,0,0,0.05,0.05,0.05,0,2
execute if score @s dke.ui matches 10 run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{scale:[0f,0f,0f]}}
execute if score @s dke.ui matches 14.. run kill @s
