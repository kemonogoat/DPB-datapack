# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# v351: un tick de cada marcador de la supernova (ejecutor: el marcador, en su posicion). Vive 46 ticks
scoreboard players add @s dke.fi 1
execute if score @s dke.fi matches 47.. run return run kill @s
# fragmentos: salen rapido y frenan
execute if entity @s[tag=dke.sns] if score @s dke.fi matches ..8 run tp @s ^ ^ ^3.2
execute if entity @s[tag=dke.sns] if score @s dke.fi matches 9..22 run tp @s ^ ^ ^1.6
execute if entity @s[tag=dke.sns] if score @s dke.fi matches 23.. run tp @s ^ ^ ^0.6
# anillos de choque y chorros: velocidad constante
execute if entity @s[tag=dke.snr] run tp @s ^ ^ ^2.6
execute if entity @s[tag=dke.snj] run tp @s ^ ^ ^3.5
execute if entity @s[tag=dke.snc0] run dpbvfx shape glow 2.2 0 [1.00,0.15,0.10] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc1] run dpbvfx shape glow 2.2 0 [1.00,0.55,0.10] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc2] run dpbvfx shape glow 2.2 0 [1.00,0.95,0.30] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc3] run dpbvfx shape glow 2.2 0 [0.30,0.60,1.00] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc4] run dpbvfx shape glow 2.2 0 [0.80,0.30,1.00] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc5] run dpbvfx shape glow 2.2 0 [0.30,1.00,0.90] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snc6] run dpbvfx shape glow 2.2 0 [1.00,1.00,1.00] 0,0,0,0.25,0.25,0.25,0,3
execute if entity @s[tag=dke.snw] run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.1,0.1,0.1,0.02,1
execute if entity @s[tag=dke.snr] run dpbvfx shape spark 1 0 FFFFFF 0,0,0,0.15,0.15,0.15,0.01,1
execute if entity @s[tag=dke.snj] run dpbvfx shape glow 4 0 [1.0,1.0,1.0] 0,0,0,0.5,0.5,0.5,0,8
execute if entity @s[tag=dke.snj] run dpbvfx shape portal 1.2 0 E060FF 0,0,0,0.3,0.3,0.3,0.05,3
execute if entity @s[tag=dke.sns] if score @s dke.fi matches 6 run dpbvfx shape glow 0.8 0 B050C0 0,0,0,0,0,0,0.05,1
execute if entity @s[tag=dke.sns,tag=dke.snc3] if score @s dke.fi matches 30 run dpbvfx puff flash ~ ~ ~ 0 0 0 0 1 1 FFFFFF
# nucleo: bola de fuego que crece, cambia de blanco a naranja, destellos y explosiones vanilla (solo textura) en pulsos
execute if entity @s[tag=dke.snk] if score @s dke.fi matches ..10 run dpbvfx shape glow 4 0 [1.0,1.0,1.0] 0,0,0,3,3,3,0,40
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 11..25 run dpbvfx shape glow 4 0 [1.0,0.8,0.2] 0,0,0,6,6,6,0,50
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 26..46 run dpbvfx shape glow 4 0 [0.8,0.3,1.0] 0,0,0,9,9,9,0,50
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 1 run dpbvfx puff flash ~ ~ ~ 4 4 4 0 25 1 FFFFFF
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 6 run dpbvfx puff flash ~ ~ ~ 8 8 8 0 15 1 FFFFFF
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 8 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 16 run playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 4 run playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches ..30 run dpbvfx shape spark 1 0 FFFFFF 0,0,0,5,5,5,0.3,25
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run dpbvfx shape portal 1.2 0 E060FF 0,0,0,8,8,8,0.02,25 0,0,0,8,8,8,0.03,4
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run dpbvfx shape glow 0.8 0 B050C0 0,0,0,8,8,8,0.03,3
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run dpbvfx shape spark 1 0 FFFFFF 0,0,0,8,8,8,0.03,3
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run dpbvfx shape smoke 0.8 0 101010 0,0,0,8,8,8,0.03,2
