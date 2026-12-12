# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v128: onda expansiva rosa mas pequena y suave: 20 fotogramas (1 por tick), radio 0,5 a 10 (igual que el area de aviso), anillo a la altura de la X y otro en el suelo. Ejecutor: marcador dke.ui.wave (p2/tick). Forzar: /function dke:force/ugly_impact
scoreboard players add @s dke.ui 1
execute if score @s dke.ui matches 1 run function dke:ui/wf_1
execute if score @s dke.ui matches 2 run function dke:ui/wf_2
execute if score @s dke.ui matches 3 run function dke:ui/wf_3
execute if score @s dke.ui matches 4 run function dke:ui/wf_4
execute if score @s dke.ui matches 5 run function dke:ui/wf_5
execute if score @s dke.ui matches 6 run function dke:ui/wf_6
execute if score @s dke.ui matches 7 run function dke:ui/wf_7
execute if score @s dke.ui matches 8 run function dke:ui/wf_8
execute if score @s dke.ui matches 9 run function dke:ui/wf_9
execute if score @s dke.ui matches 10 run function dke:ui/wf_10
execute if score @s dke.ui matches 11 run function dke:ui/wf_11
execute if score @s dke.ui matches 12 run function dke:ui/wf_12
execute if score @s dke.ui matches 13 run function dke:ui/wf_13
execute if score @s dke.ui matches 14 run function dke:ui/wf_14
execute if score @s dke.ui matches 15 run function dke:ui/wf_15
execute if score @s dke.ui matches 16 run function dke:ui/wf_16
execute if score @s dke.ui matches 17 run function dke:ui/wf_17
execute if score @s dke.ui matches 18 run function dke:ui/wf_18
execute if score @s dke.ui matches 19 run function dke:ui/wf_19
execute if score @s dke.ui matches 20 run function dke:ui/wf_20
execute if score @s dke.ui matches 1 run dpbvfx shape shard 0.8 0 FFB7D5 0,0.5,0,3,0.3,3,0,40
execute if score @s dke.ui matches 1 run dpbvfx shape shard 1 0 E8E6B0 0,0.3,0,3,0.2,3,0,40
execute if score @s dke.ui matches 1 run playsound minecraft:entity.warden.sonic_boom hostile @a[distance=..64] ~ ~ ~ 0.8 1.8
execute if score @s dke.ui matches 20.. run kill @s
