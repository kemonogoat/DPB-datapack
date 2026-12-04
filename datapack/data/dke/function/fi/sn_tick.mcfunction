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
execute if entity @s[tag=dke.snc0] run particle minecraft:dust{color:[1.00,0.15,0.10],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc1] run particle minecraft:dust{color:[1.00,0.55,0.10],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc2] run particle minecraft:dust{color:[1.00,0.95,0.30],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc3] run particle minecraft:dust{color:[0.30,0.60,1.00],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc4] run particle minecraft:dust{color:[0.80,0.30,1.00],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc5] run particle minecraft:dust{color:[0.30,1.00,0.90],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snc6] run particle minecraft:dust{color:[1.00,1.00,1.00],scale:2.2} ~ ~ ~ 0.25 0.25 0.25 0 3 force @a[distance=..170]
execute if entity @s[tag=dke.snw] run particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.02 1 force @a[distance=..170]
execute if entity @s[tag=dke.snr] run particle minecraft:end_rod ~ ~ ~ 0.15 0.15 0.15 0.01 1 force @a[distance=..170]
execute if entity @s[tag=dke.snj] run particle minecraft:dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.3,0.6,1.0],scale:4} ~ ~ ~ 0.5 0.5 0.5 0 8 force @a[distance=..170]
execute if entity @s[tag=dke.snj] run particle minecraft:dragon_breath ~ ~ ~ 0.3 0.3 0.3 0.05 3 force @a[distance=..170]
execute if entity @s[tag=dke.sns] if score @s dke.fi matches 6 run particle minecraft:witch ~ ~ ~ 0 0 0 0.05 1 force @a[distance=..170]
execute if entity @s[tag=dke.sns,tag=dke.snc3] if score @s dke.fi matches 30 run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a[distance=..170]
# nucleo: bola de fuego que crece, cambia de blanco a naranja, destellos y explosiones vanilla (solo textura) en pulsos
execute if entity @s[tag=dke.snk] if score @s dke.fi matches ..10 run particle minecraft:dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[1.0,0.6,0.1],scale:4} ~ ~ ~ 3 3 3 0 40 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 11..25 run particle minecraft:dust_color_transition{from_color:[1.0,0.8,0.2],to_color:[0.8,0.2,0.1],scale:4} ~ ~ ~ 6 6 6 0 50 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 26..46 run particle minecraft:dust_color_transition{from_color:[0.8,0.3,1.0],to_color:[0.2,0.4,1.0],scale:4} ~ ~ ~ 9 9 9 0 50 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 1 run particle minecraft:flash ~ ~ ~ 4 4 4 0 25 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 6 run particle minecraft:flash ~ ~ ~ 8 8 8 0 15 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 8 run playsound minecraft:entity.generic.explode hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 16 run playsound minecraft:entity.firework_rocket.large_blast hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 4 run playsound minecraft:block.beacon.deactivate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.5
execute if entity @s[tag=dke.snk] if score @s dke.fi matches ..30 run particle minecraft:end_rod ~ ~ ~ 5 5 5 0.3 25 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run particle minecraft:dragon_breath ~ ~ ~ 8 8 8 0.02 25 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run particle minecraft:dragon_breath ~ ~ ~ 8 8 8 0.03 4 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run particle minecraft:witch ~ ~ ~ 8 8 8 0.03 3 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run particle minecraft:end_rod ~ ~ ~ 8 8 8 0.03 3 force @a[distance=..170]
execute if entity @s[tag=dke.snk] if score @s dke.fi matches 20..46 run particle minecraft:squid_ink ~ ~ ~ 8 8 8 0.03 2 force @a[distance=..170]
